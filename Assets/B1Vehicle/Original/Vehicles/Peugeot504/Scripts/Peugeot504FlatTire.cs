using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>
    /// An optional front-right puncture layered over the unchanged healthy vehicle.
    /// Only runtime WheelCollider values are changed; source vehicle tuning stays intact.
    /// </summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(100)]
    public sealed class Peugeot504FlatTire : MonoBehaviour
    {
        [Header("References")]
        public Peugeot504VehicleController vehicle;

        [Header("Puncture state")]
        [SerializeField] bool frontRightFlat = true;
        [Min(.05f)] public float deflationDuration = .75f;

        [Header("Deflated tire")]
        [Tooltip("Loaded radius keeps a thin layer of rubber below the original metal rim.")]
        [Range(.76f, .95f)] public float loadedRadiusFactor = .79f;
        [Range(.2f, 1f)] public float sidewaysGripFactor = .65f;
        [Range(.2f, 1f)] public float forwardGripFactor = .85f;
        [Min(1f)] public float dampingFactor = 1.4f;

        [Header("Rolling on the flat")]
        [Tooltip("A repeating, balanced force at the damaged wheel, as a fraction of its supported weight.")]
        [Range(0f, .5f)] public float thumpLoadFraction = .40f;
        [Tooltip("Additional resistance at the right wheel, in newtons at normal driving speed.")]
        [Min(0f)] public float rollingDragNewtons = 200f;
        [Min(.05f)] public float minimumRollingSpeed = .25f;
        [Min(.1f)] public float fullEffectSpeed = 1.6f;

        [Header("Careful driving on the flat")]
        [Min(5f)] public float flatMaxSpeedKph = 8f;
        [Tooltip("Small occupant movement relative to the cabin, in world metres.")]
        [Range(0f, .025f)] public float cabinBounceAmplitude = .014f;

        WheelCollider capturedWheel;
        Rigidbody body;
        float healthyRadius;
        float healthyDamping;
        WheelFrictionCurve healthyForward;
        WheelFrictionCurve healthySideways;
        bool settingsApplied;
        float deflation;
        float rotationPhase;
        float previousRotationPhase;
        float rotationStep;
        float cabinTarget;
        float cabinBlend;
        VehicleBlowoutSequence blowoutSequence;
        bool cabinRolling;

        public bool IsFrontRightFlat => frontRightFlat;
        public float Deflation01 => deflation;
        public WheelCollider FrontRightCollider => capturedWheel
            ? capturedWheel : vehicle ? vehicle.frontRightCollider : null;
        public float HealthyRadius => healthyRadius;
        public float LastBumpForce { get; private set; }
        public float LastDragForce { get; private set; }
        public float RotationPhaseRadians => rotationPhase;
        public Vector3 CabinRideOffsetWorld { get; private set; }

        void Awake() => ResolveAndCapture();

        void OnEnable() => ResolveAndCapture();

        void Start()
        {
            if (frontRightFlat) RequestSuspensionSettle();
        }

        bool ResolveAndCapture()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!body) body = vehicle && vehicle.body ? vehicle.body : GetComponent<Rigidbody>();
            if (capturedWheel) return true;
            if (!vehicle || !vehicle.frontRightCollider) return false;

            // Capture once from the authored, healthy wheel. Never capture our own flat values.
            capturedWheel = vehicle.frontRightCollider;
            healthyRadius = capturedWheel.radius;
            healthyDamping = capturedWheel.wheelDampingRate;
            healthyForward = capturedWheel.forwardFriction;
            healthySideways = capturedWheel.sidewaysFriction;
            return true;
        }

        void FixedUpdate()
        {
            LastBumpForce = 0f;
            LastDragForce = 0f;
            cabinRolling = false;
            cabinTarget = 0f;
            previousRotationPhase = rotationPhase;
            rotationStep = 0f;
            if (!ResolveAndCapture()) return;

            deflation = Mathf.MoveTowards(deflation, frontRightFlat ? 1f : 0f,
                Time.fixedDeltaTime / Mathf.Max(.05f, deflationDuration));

            if (deflation <= 0f)
            {
                RestoreHealthySettings();
                rotationPhase = 0f;
                return;
            }

            ApplyFlatSettings();

            // A parked or airborne car must not shake, wake itself, or receive artificial forces.
            if (!body || body.isKinematic || body.IsSleeping() || !capturedWheel.enabled
                || !capturedWheel.GetGroundHit(out var hit)) return;

            Vector3 forward = Vector3.ProjectOnPlane(hit.forwardDir, hit.normal).normalized;
            if (forward.sqrMagnitude < .5f) return;
            float signedSpeed = Vector3.Dot(body.GetPointVelocity(hit.point), forward);
            float speed = Mathf.Abs(signedSpeed);
            if (speed <= minimumRollingSpeed) return;

            // Use distance rolled, not engine RPM: wheelspin and standing still cannot cause thumps.
            rotationStep = signedSpeed / Mathf.Max(.05f, capturedWheel.radius) * Time.fixedDeltaTime;
            rotationPhase = Mathf.Repeat(rotationPhase + rotationStep, 2f * Mathf.PI);
            float rollingBlend = Mathf.SmoothStep(0f, 1f,
                Mathf.InverseLerp(minimumRollingSpeed,
                    Mathf.Max(minimumRollingSpeed + .05f, fullEffectSpeed), speed));
            cabinRolling = true;
            cabinTarget = rollingBlend * deflation;

            float quarterWeight = body.mass * Physics.gravity.magnitude * .25f;
            float supportedWeight = Mathf.Clamp(hit.force, quarterWeight * .35f, quarterWeight * 1.5f);
            float wave = .8f * Mathf.Sin(rotationPhase) + .2f * Mathf.Sin(2f * rotationPhase);
            if (!blowoutSequence) TryGetComponent(out blowoutSequence);
            float thumpScale = blowoutSequence && blowoutSequence.isActiveAndEnabled ? blowoutSequence.ThumpScale : 1f;
            LastBumpForce = wave * supportedWeight * thumpLoadFraction * rollingBlend * deflation * thumpScale;

            // Resistance at just this contact naturally pulls toward the damaged side.
            // Cap it by the momentum available this step so it cannot reverse a crawling car.
            float availableDrag = body.mass * speed * .20f / Mathf.Max(.001f, Time.fixedDeltaTime);
            LastDragForce = Mathf.Min(rollingDragNewtons * rollingBlend * deflation, availableDrag);
            Vector3 force = hit.normal * LastBumpForce
                - forward * (Mathf.Sign(signedSpeed) * LastDragForce);
            body.AddForceAtPosition(force, hit.point, ForceMode.Force);
        }

        void LateUpdate()
        {
            // Interpolate the distance-driven phase like the Rigidbody, instead of
            // smoothing away faster thumps. Driver and passengers use this same sample.
            cabinBlend = Mathf.MoveTowards(cabinBlend, cabinTarget, Time.deltaTime / .14f);
            CabinRideOffsetWorld = Vector3.zero;
            if (!cabinRolling || deflation <= 0f || !body || body.isKinematic || body.IsSleeping())
                return;
            float alpha = Mathf.Clamp01((Time.time - Time.fixedTime) / Mathf.Max(.001f, Time.fixedDeltaTime));
            float phase = previousRotationPhase + rotationStep * alpha;
            float wave = .9f * Mathf.Sin(phase) + .1f * Mathf.Sin(phase * 2f);
            CabinRideOffsetWorld = Vector3.up * (wave * cabinBounceAmplitude * cabinBlend);
        }

        void ApplyFlatSettings()
        {
            capturedWheel.radius = healthyRadius * Mathf.Lerp(1f, loadedRadiusFactor, deflation);
            capturedWheel.wheelDampingRate = healthyDamping * Mathf.Lerp(1f, dampingFactor, deflation);
            var forward = healthyForward;
            forward.stiffness = healthyForward.stiffness * Mathf.Lerp(1f, forwardGripFactor, deflation);
            capturedWheel.forwardFriction = forward;
            var sideways = healthySideways;
            sideways.stiffness = healthySideways.stiffness * Mathf.Lerp(1f, sidewaysGripFactor, deflation);
            capturedWheel.sidewaysFriction = sideways;
            settingsApplied = true;
        }

        void RestoreHealthySettings()
        {
            if (!settingsApplied || !capturedWheel) return;
            capturedWheel.radius = healthyRadius;
            capturedWheel.wheelDampingRate = healthyDamping;
            capturedWheel.forwardFriction = healthyForward;
            capturedWheel.sidewaysFriction = healthySideways;
            settingsApplied = false;
        }

        public void SetFrontRightFlat(bool flat)
        {
            if (frontRightFlat == flat) return;
            frontRightFlat = flat;
            if (Application.isPlaying && isActiveAndEnabled) RequestSuspensionSettle();
        }

        /// <summary>A replacement wheel brings its own completed tire state, without an inflation animation.</summary>
        public void SetMountedWheelPunctured(bool flat)
        {
            frontRightFlat = flat;
            if (!Application.isPlaying || !isActiveAndEnabled || !ResolveAndCapture()) return;
            deflation = flat ? 1f : 0f;
            if (flat) ApplyFlatSettings();
            else RestoreHealthySettings();
            rotationPhase = previousRotationPhase = rotationStep = cabinTarget = cabinBlend = 0f;
            cabinRolling = false;
            CabinRideOffsetWorld = Vector3.zero;
            LastBumpForce = LastDragForce = 0f;
            RequestSuspensionSettle();
        }

        void RequestSuspensionSettle()
        {
            var parked = GetComponent<Peugeot504ParkedStability>();
            if (parked) parked.RequestSuspensionSettle(Mathf.Max(.05f, deflationDuration) + 1f);
        }

        [ContextMenu("Pinchar rueda delantera derecha")]
        void PunctureFrontRight() => SetFrontRightFlat(true);

        [ContextMenu("Restaurar rueda delantera derecha")]
        void RepairFrontRight() => SetFrontRightFlat(false);

        void OnDisable()
        {
            RestoreHealthySettings();
            deflation = 0f;
            rotationPhase = 0f;
            previousRotationPhase = rotationStep = cabinTarget = cabinBlend = 0f;
            cabinRolling = false;
            CabinRideOffsetWorld = Vector3.zero;
            LastBumpForce = LastDragForce = 0f;
        }

        void OnDestroy() => RestoreHealthySettings();
    }
}
