using HorrorGame.Online;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Host-owned story event. The existing controller still drives all four wheels.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(-40)]
    public sealed class VehicleBlowoutSequence : MonoBehaviour
    {
        public Peugeot504VehicleController vehicle;
        public Peugeot504FlatTire flatTire;
        [Header("Story road point")]
        public bool armOnStart = true;
        [Tooltip("Trigger when the front-right wheel crosses the configured road point toward the forest.")]
        public bool useRoadPointTrigger = true;
        public Vector3 roadTriggerCenter = new Vector3(-1.4508f, 3.75f, 109f);
        public Vector3 roadTriggerForward = new Vector3(.0562f, 0f, .9984f);
        [Min(.5f)] public float roadTriggerHalfWidth = 4.5f;
        [Header("Optional legacy speed-distance trigger")]
        [Range(20, 90)] public float cruiseSpeedKph = 60f;
        [Min(1)] public float distanceAtCruise = 14f;
        [Header("Blowout response")]
        [Range(40, 300)] public float healthyEngineTorque = 180f;
        [Min(1)] public float decelerationSeconds = 8f;
        [Min(.2f)] public float wobbleSeconds = 1.6f;
        [Range(0, .3f)] public float wobbleStrength = .18f;
        [Tooltip("Temporary tracking offset at the damaged front-right wheel. The driver can countersteer normally.")]
        [Range(0, 6)] public float damagedWheelPullDegrees = 3.6f;
        [Min(.2f)] public float damagedWheelPullSeconds = 4.2f;
        [Header("Replaceable event sound; ambient audio is independent")]
        public AudioClip blowoutClip;
        [Range(0, 1)] public float blowoutVolume = .7f;

        public bool Armed { get; private set; }
        public bool Decelerating { get; private set; }
        public float DistanceAtCruise { get; private set; }
        public uint EventSequence { get; private set; }
        public float Elapsed { get; private set; }
        public float InitialSpeed { get; private set; }
        public string Status => Decelerating ? "Pinchadura · reduciendo velocidad" : Armed
            ? useRoadPointTrigger ? "Prueba armada · cruzá el punto fijo del camino · sin velocidad mínima"
            : $"Modo alternativo armado · {DistanceAtCruise:0} / {distanceAtCruise:0} m a velocidad de ruta"
            : flatTire && flatTire.IsFrontRightFlat ? "Rueda pinchada · conducción lenta" : "Rueda inflada";
        public float SpeedLimit => Decelerating ? Mathf.Lerp(InitialSpeed,
            flatTire ? flatTire.flatMaxSpeedKph : 8f,
            Mathf.SmoothStep(0, 1, Mathf.Clamp01(Elapsed / Mathf.Max(1f, decelerationSeconds)))) : 0f;
        public float EngineTorque => vehicle ? Mathf.Lerp(healthyEngineTorque, vehicle.maxEngineTorque,
            flatTire ? flatTire.Deflation01 : 0f) : healthyEngineTorque;
        public float DamagedWheelSteerOffset
        {
            get
            {
                if (!isActiveAndEnabled || !Decelerating || !vehicle || !vehicle.body
                    || !flatTire || !flatTire.IsFrontRightFlat || vehicle.handbrakeEngaged
                    || Elapsed >= damagedWheelPullSeconds || !HasGroundSupport()
                    || !vehicle.frontRightCollider || !vehicle.frontRightCollider.isGrounded) return 0f;
                float forwardSpeed = Vector3.Dot(vehicle.body.velocity, transform.forward) * 3.6f;
                float speedScale = Mathf.InverseLerp(2f, 28f, forwardSpeed);
                float time = Elapsed / Mathf.Max(.2f, damagedWheelPullSeconds);
                float onset = Mathf.SmoothStep(0f, 1f, Elapsed / .18f);
                float release = 1f - Mathf.SmoothStep(0f, 1f, time);
                return damagedWheelPullDegrees * speedScale * onset * release;
            }
        }
        public float ThumpScale => Decelerating ? Mathf.Lerp(.15f, 1f,
            Mathf.Clamp01(1f - vehicle.SpeedKph / Mathf.Max(1f, cruiseSpeedKph))) : 1f;
        VehicleWheelService service;
        AudioSource source;
        Vector3 previousRoadSample;
        bool roadSampleInitialized;

        void Awake() { Resolve(); }
        void Start() { if (armOnStart && !OnlineAuthority.IsClientReplica) Arm(); }
        void Resolve()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!flatTire) flatTire = GetComponent<Peugeot504FlatTire>();
            if (!service) service = GetComponent<VehicleWheelService>();
        }
        public bool SetWheelHealthy(bool healthy)
        {
            Resolve();
            if (OnlineAuthority.IsClientReplica || !vehicle || !flatTire || !HasMountedWheel()) return false;
            if (healthy && vehicle.SpeedKph > .5f) return false;
            Armed = Decelerating = false; DistanceAtCruise = Elapsed = 0f;
            ResetRoadTracking();
            flatTire.SetFrontRightFlat(!healthy);
            if (service && service.roadSocket && service.roadSocket.InstalledWheel)
                service.roadSocket.InstalledWheel.SetPunctured(!healthy);
            return true;
        }
        bool HasMountedWheel() => !service || (!service.RequiresParkLock && !service.MissingRoadWheel);
        public bool Arm()
        {
            if (!SetWheelHealthy(true)) return false;
            Armed = true;
            CaptureRoadSample();
            return true;
        }
        public void Cancel()
        {
            if (OnlineAuthority.IsClientReplica) return;
            Armed = false;
            ResetRoadTracking();
            // Let an already punctured car finish its safe deceleration.
        }
        public bool Trigger()
        {
            Resolve();
            if (OnlineAuthority.IsClientReplica || !vehicle || !flatTire || !HasMountedWheel()) return false;
            Armed = false; Elapsed = 0f; InitialSpeed = Mathf.Max(flatTire.flatMaxSpeedKph, vehicle.SpeedKph);
            ResetRoadTracking();
            Decelerating = vehicle.SpeedKph > flatTire.flatMaxSpeedKph + 1f;
            flatTire.SetFrontRightFlat(true);
            if (service && service.roadSocket && service.roadSocket.InstalledWheel)
                service.roadSocket.InstalledWheel.SetPunctured(true);
            EventSequence++;
            PlayBurst();
            return true;
        }
        void FixedUpdate()
        {
            if (OnlineAuthority.IsClientReplica || !vehicle || !vehicle.body) return;
            if (Armed && !HasMountedWheel()) { Armed = false; ResetRoadTracking(); return; }
            var body = vehicle.body;
            if (Armed && useRoadPointTrigger)
            {
                Vector3 current = RoadSamplePosition();
                if (!roadSampleInitialized)
                {
                    previousRoadSample = current;
                    roadSampleInitialized = true;
                }
                else
                {
                    Vector3 previous = previousRoadSample;
                    previousRoadSample = current;
                    if (CrossedRoadTrigger(previous, current)) Trigger();
                }
            }
            else if (Armed && !body.isKinematic && vehicle.engineRunning && !vehicle.handbrakeEngaged
                && vehicle.SpeedKph >= cruiseSpeedKph * .85f && HasGroundSupport())
            {
                DistanceAtCruise += Vector3.ProjectOnPlane(body.velocity, Vector3.up).magnitude * Time.fixedDeltaTime;
                if (DistanceAtCruise >= distanceAtCruise) Trigger();
            }
            if (!Decelerating) return;
            Elapsed += Time.fixedDeltaTime;
            if (!flatTire.IsFrontRightFlat || !HasMountedWheel()) { Decelerating = false; return; }
            if (!body.isKinematic && HasGroundSupport() && Elapsed < wobbleSeconds)
            {
                float t = Elapsed / Mathf.Max(.2f, wobbleSeconds);
                // A balanced yaw pulse, followed by the opposite pulse. No camera/root teleport.
                float wave = Mathf.Sin(t * Mathf.PI * 2f) * Mathf.Sin(t * Mathf.PI);
                body.AddRelativeTorque(new Vector3(0f, wave, -.45f * wave) *
                    (body.mass * wobbleStrength), ForceMode.Force);
            }
            if (Elapsed >= decelerationSeconds && vehicle.SpeedKph <= flatTire.flatMaxSpeedKph + 1f)
                Decelerating = false;
        }
        bool HasGroundSupport() => vehicle.frontLeftCollider && vehicle.rearLeftCollider
            && vehicle.frontLeftCollider.isGrounded && vehicle.rearLeftCollider.isGrounded;
        void CaptureRoadSample()
        {
            if (!useRoadPointTrigger || !vehicle) { ResetRoadTracking(); return; }
            previousRoadSample = RoadSamplePosition();
            roadSampleInitialized = true;
        }
        void ResetRoadTracking()
        {
            previousRoadSample = default;
            roadSampleInitialized = false;
        }
        Vector3 RoadSamplePosition()
        {
            if (vehicle.frontRightCollider)
            {
                if (vehicle.frontRightCollider.GetGroundHit(out WheelHit hit)) return hit.point;
                return vehicle.frontRightCollider.transform.position;
            }
            return vehicle.body ? vehicle.body.worldCenterOfMass : vehicle.transform.position;
        }
        bool CrossedRoadTrigger(Vector3 previous, Vector3 current)
        {
            Vector3 forward = Vector3.ProjectOnPlane(roadTriggerForward, Vector3.up);
            if (forward.sqrMagnitude < .0001f) return false;
            forward.Normalize();
            Vector3 center = roadTriggerCenter;
            previous.y = current.y = center.y;
            float previousDistance = Vector3.Dot(previous - center, forward);
            float currentDistance = Vector3.Dot(current - center, forward);
            // Crossing only counts from the spawn side toward the forest. Sampling on Arm
            // prevents an already parked car beyond the point from firing immediately.
            if (previousDistance > 0f || currentDistance <= 0f) return false;
            float travel = currentDistance - previousDistance;
            if (travel <= 0f) return false;
            float t = Mathf.Clamp01(-previousDistance / travel);
            Vector3 crossing = Vector3.Lerp(previous, current, t);
            Vector3 right = Vector3.Cross(Vector3.up, forward);
            return Mathf.Abs(Vector3.Dot(crossing - center, right)) <= Mathf.Max(.5f, roadTriggerHalfWidth);
        }
        void PlayBurst()
        {
            if (!blowoutClip) return;
            if (!source)
            {
                var go = new GameObject("Blowout event audio"); go.transform.SetParent(transform, false);
                go.transform.localPosition = vehicle.frontRightCollider ? vehicle.frontRightCollider.transform.localPosition : Vector3.zero;
                source = go.AddComponent<AudioSource>(); source.playOnAwake = false;
                source.spatialBlend = 1f; source.minDistance = 2f; source.maxDistance = 40f; source.dopplerLevel = 0f;
            }
            source.PlayOneShot(blowoutClip, blowoutVolume);
        }
        bool replicaInitialized;
        public void ResetReplicaPresentation() => replicaInitialized = false;
        public void ApplyReplica(bool armed, bool slowing, float elapsed, float initial, uint sequence)
        {
            if (!OnlineAuthority.IsClientReplica) return;
            Resolve();
            if (replicaInitialized && sequence != EventSequence) PlayBurst();
            replicaInitialized = true;
            Armed = armed; Decelerating = slowing; Elapsed = Mathf.Max(0, elapsed);
            InitialSpeed = Mathf.Clamp(initial, 0, 150); EventSequence = sequence;
        }
        void OnDisable()
        {
            ResetReplicaPresentation();
            Armed = Decelerating = false; DistanceAtCruise = Elapsed = 0;
            ResetRoadTracking();
            if (source) source.Stop();
        }
#if UNITY_EDITOR
        void OnDrawGizmosSelected()
        {
            Vector3 forward = Vector3.ProjectOnPlane(roadTriggerForward, Vector3.up);
            if (forward.sqrMagnitude < .0001f) return;
            forward.Normalize();
            Vector3 right = Vector3.Cross(Vector3.up, forward);
            float width = Mathf.Max(.5f, roadTriggerHalfWidth);
            const float depth = .35f;
            Gizmos.color = new Color(1f, .35f, .12f, .9f);
            Vector3 a = roadTriggerCenter - right * width;
            Vector3 b = roadTriggerCenter + right * width;
            Gizmos.DrawLine(a - forward * depth, b - forward * depth);
            Gizmos.DrawLine(b - forward * depth, b + forward * depth);
            Gizmos.DrawLine(b + forward * depth, a + forward * depth);
            Gizmos.DrawLine(a + forward * depth, a - forward * depth);
            Gizmos.DrawLine(roadTriggerCenter, roadTriggerCenter + forward * 2f);
            Gizmos.DrawLine(roadTriggerCenter + forward * 2f, roadTriggerCenter + forward * 1.35f + right * .35f);
            Gizmos.DrawLine(roadTriggerCenter + forward * 2f, roadTriggerCenter + forward * 1.35f - right * .35f);
        }
#endif
    }
}
