using System.Collections.Generic;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(-80)]
    public sealed class Peugeot504ParkedStability : MonoBehaviour
    {
        [Header("References")]
        public Peugeot504VehicleController vehicle;
        public Rigidbody body;

        [Header("Park lock")]
        [Tooltip("When the car is unattended with the handbrake engaged, it becomes physically anchored so a CharacterController cannot shove or launch it.")]
        public bool lockWhenUnoccupiedAndHandbraked = true;

        [Tooltip("Only enter the park lock when the car is already moving slower than this.")]
        [Min(0f)] public float lockSpeedThreshold = 0.8f;

        [Tooltip("Only enter the park lock when angular speed is already low.")]
        [Min(0f)] public float lockAngularSpeedThreshold = 1.2f;

        [Header("Dynamic stability")]
        [Min(0f)] public float targetLinearDamping = 0.08f;
        [Min(0f)] public float targetAngularDamping = 1.15f;
        [Min(0.1f)] public float targetMaxAngularVelocity = 5f;

        bool parkLocked;
        bool suspensionSettling;
        float suspensionSettleUntil;
        float suspensionQuietTime;
        float pendingSuspensionSettleDuration;
        const float MinimumSettleDuration = 1f;
        const float SettleLinearSpeed = .025f;
        const float SettleAngularSpeed = .035f;
        const float RequiredQuietTime = .35f;
        CollisionDetectionMode dynamicCollisionMode = CollisionDetectionMode.ContinuousDynamic;
        RigidbodyInterpolation dynamicInterpolation = RigidbodyInterpolation.Interpolate;
        RigidbodyConstraints dynamicConstraints = RigidbodyConstraints.None;
        VehicleWheelService wheelService;
        readonly WheelCollider[] settlingWheels = new WheelCollider[4];
        readonly float[] originalSuspensionDampers = new float[4];
        bool suspensionDampersCaptured;
        readonly List<SeatingCollisionPair> seatingCollisionPairs = new List<SeatingCollisionPair>();

        struct SeatingCollisionPair
        {
            public Collider vehicleShape;
            public Collider visualShape;
        }

        public bool ParkLocked => parkLocked;
        public bool SuspensionSettling => suspensionSettling;
        public bool SuspensionSettlePending => pendingSuspensionSettleDuration > 0f;
        public bool ShouldParkLock =>
            vehicle && body && ((wheelService && wheelService.isActiveAndEnabled && wheelService.RequiresParkLock)
                || (lockWhenUnoccupiedAndHandbraked && vehicle.handbrakeEngaged
                    && !vehicle.DriverActive && !vehicle.ExternalInputActive));

        void Awake()
        {
            Resolve();
            CaptureDynamicSettings();
            ApplyDynamicTuning();
        }

        void OnEnable()
        {
            Resolve();
            ApplyDynamicTuning();
        }

        void Start()
        {
            if (ShouldParkLock)
                TryLockParked();
        }

        void FixedUpdate()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            Resolve();
            if (!vehicle || !body) return;

            if (ShouldParkLock)
            {
                if (parkLocked && !body.isKinematic)
                    parkLocked = false;

                if (!ServiceRequiresParkLock && pendingSuspensionSettleDuration > 0f)
                    RequestSuspensionSettle(pendingSuspensionSettleDuration);

                if (suspensionSettling)
                {
                    bool quiet = Time.time >= suspensionSettleUntil
                        && body.linearVelocity.sqrMagnitude <= SettleLinearSpeed * SettleLinearSpeed
                        && body.angularVelocity.sqrMagnitude <= SettleAngularSpeed * SettleAngularSpeed
                        && HasWheelSupport();
                    suspensionQuietTime = quiet ? suspensionQuietTime + Time.fixedDeltaTime : 0f;
                }

                if (!parkLocked)
                    TryLockParked();
            }
            else if (parkLocked || suspensionSettling)
            {
                UnlockForDriving();
            }
            else if (!ShouldParkLock)
                pendingSuspensionSettleDuration = 0f;
        }

        bool ServiceRequiresParkLock => wheelService && wheelService.isActiveAndEnabled
            && wheelService.RequiresHardParkLock;

        bool HasWheelSupport()
        {
            // Require actual suspension contacts rather than freezing an airborne corner.
            return HasGroundHit(vehicle.frontLeftCollider) && HasGroundHit(vehicle.frontRightCollider)
                && HasGroundHit(vehicle.rearLeftCollider) && HasGroundHit(vehicle.rearRightCollider);
        }

        static bool HasGroundHit(WheelCollider wheel) =>
            wheel && wheel.enabled && wheel.GetGroundHit(out _);

        void Resolve()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!body) body = GetComponent<Rigidbody>();
            if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
        }

        void CaptureDynamicSettings()
        {
            if (!body) return;
            dynamicCollisionMode = body.collisionDetectionMode;
            dynamicInterpolation = body.interpolation;
            dynamicConstraints = body.constraints;
        }

        void ApplyDynamicTuning()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica || !body) return;
            body.mass = 1250f;
            body.linearDamping = targetLinearDamping;
            body.angularDamping = targetAngularDamping;
            body.maxAngularVelocity = targetMaxAngularVelocity;
            body.maxDepenetrationVelocity = 2.5f;
            body.solverIterations = 12;
            body.solverVelocityIterations = 4;
        }

        public bool TryLockParked()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return false;
            Resolve();
            if (!ShouldParkLock || parkLocked || !body) return false;
            if (ServiceRequiresParkLock)
                CancelSuspensionSettle();
            else if (pendingSuspensionSettleDuration > 0f)
                RequestSuspensionSettle(pendingSuspensionSettleDuration);
            // The timer is a minimum observation period, never a deadline that freezes a bounce.
            if (suspensionSettling && suspensionQuietTime < RequiredQuietTime) return false;

            float speed = body.linearVelocity.magnitude;
            float angularSpeed = body.angularVelocity.magnitude;
            if (speed > lockSpeedThreshold || angularSpeed > lockAngularSpeedThreshold)
                return false;

            body.linearVelocity = Vector3.zero;
            body.angularVelocity = Vector3.zero;

            // ContinuousDynamic is invalid for a kinematic Rigidbody.
            body.collisionDetectionMode = CollisionDetectionMode.ContinuousSpeculative;
            body.isKinematic = true;
            body.interpolation = RigidbodyInterpolation.Interpolate;
            CancelSuspensionSettle();

            parkLocked = true;
            return true;
        }

        public void UnlockForDriving()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            Resolve();
            if (isActiveAndEnabled && wheelService && wheelService.isActiveAndEnabled
                && wheelService.RequiresHardParkLock) return;
            if (!body || (!parkLocked && !suspensionSettling)) return;

            pendingSuspensionSettleDuration = 0f;
            body.isKinematic = false;
            CancelSuspensionSettle();
            body.constraints = dynamicConstraints;
            body.interpolation = dynamicInterpolation;
            body.collisionDetectionMode = dynamicCollisionMode;
            ApplyDynamicTuning();
            body.WakeUp();

            parkLocked = false;
        }

        /// <summary>
        /// Lets gravity and the WheelColliders seat a changed tire radius without
        /// allowing an unattended car to slide horizontally or turn toward the player.
        /// </summary>
        public void RequestSuspensionSettle(float duration)
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            Resolve();
            if (!Application.isPlaying || !isActiveAndEnabled || !ShouldParkLock) return;
            duration = Mathf.Max(MinimumSettleDuration, duration, pendingSuspensionSettleDuration);
            if (ServiceRequiresParkLock)
            {
                // Radius changes made on the jack still need seating after the jack is removed.
                pendingSuspensionSettleDuration = duration;
                return;
            }
            if (parkLocked) UnlockForDriving();

            IgnorePlayerVisualsDuringSeating();
            ApplySuspensionSeatingDamping();
            pendingSuspensionSettleDuration = 0f;
            suspensionSettling = true;
            suspensionQuietTime = 0f;
            suspensionSettleUntil = Mathf.Max(suspensionSettleUntil,
                Time.time + duration);
            body.constraints = dynamicConstraints
                | RigidbodyConstraints.FreezePositionX
                | RigidbodyConstraints.FreezePositionZ
                | RigidbodyConstraints.FreezeRotationY;
            // X/Z translation and yaw are constrained, so these damp only settling height/roll/pitch.
            // Driving immediately restores the approved tuning in UnlockForDriving.
            body.linearDamping = Mathf.Max(targetLinearDamping, 4f);
            body.angularDamping = Mathf.Max(targetAngularDamping, 6f);
            body.WakeUp();
        }

        void CancelSuspensionSettle()
        {
            RestoreSeatingCollisions();
            RestoreSuspensionDampers();
            if (!suspensionSettling) return;
            if (body) body.constraints = dynamicConstraints;
            suspensionSettling = false;
            suspensionSettleUntil = 0f;
            suspensionQuietTime = 0f;
            ApplyDynamicTuning();
        }

        void IgnorePlayerVisualsDuringSeating()
        {
            if (seatingCollisionPairs.Count > 0 || !body) return;
            Collider[] vehicleShapes = GetComponentsInChildren<Collider>(true);
            foreach (LakeFirstPerson player in Object.FindObjectsByType<LakeFirstPerson>())
            foreach (Collider visualShape in player.GetComponentsInChildren<Collider>(true))
            {
                // The CharacterController owns on-foot blocking. Static boxes on the
                // skinned hands/torso can overlap the parked hull without blocking it,
                // then launch it when a changed wheel radius releases the park lock.
                if (!visualShape || visualShape is CharacterController || visualShape.isTrigger
                    || visualShape.attachedRigidbody || !visualShape.GetComponent<SkinnedMeshRenderer>()) continue;
                foreach (Collider vehicleShape in vehicleShapes)
                {
                    if (!vehicleShape || vehicleShape is WheelCollider || vehicleShape.isTrigger
                        || vehicleShape.attachedRigidbody != body
                        || Physics.GetIgnoreCollision(vehicleShape, visualShape)) continue;
                    // Record only pairs changed here; pre-existing ignored pairs stay owned
                    // by their original system. World, tools and controller contacts remain.
                    seatingCollisionPairs.Add(new SeatingCollisionPair
                    {
                        vehicleShape = vehicleShape,
                        visualShape = visualShape
                    });
                    Physics.IgnoreCollision(vehicleShape, visualShape, true);
                }
            }
        }

        void RestoreSeatingCollisions()
        {
            foreach (SeatingCollisionPair pair in seatingCollisionPairs)
                if (pair.vehicleShape && pair.visualShape)
                    Physics.IgnoreCollision(pair.vehicleShape, pair.visualShape, false);
            seatingCollisionPairs.Clear();
        }

        void ApplySuspensionSeatingDamping()
        {
            if (suspensionDampersCaptured || !vehicle || !body) return;
            settlingWheels[0] = vehicle.frontLeftCollider;
            settlingWheels[1] = vehicle.frontRightCollider;
            settlingWheels[2] = vehicle.rearLeftCollider;
            settlingWheels[3] = vehicle.rearRightCollider;
            for (int i = 0; i < settlingWheels.Length; i++)
            {
                WheelCollider wheel = settlingWheels[i];
                if (!wheel) continue;
                JointSpring suspension = wheel.suspensionSpring;
                originalSuspensionDampers[i] = suspension.damper;
                float supportedMass = wheel.sprungMass > 0f ? wheel.sprungMass : body.mass * .25f;
                float criticalDamping = 2f * Mathf.Sqrt(Mathf.Max(0f, suspension.spring) * supportedMass);
                // Only the parked radius transition is damped. The approved ride values
                // are restored exactly when the car locks again or resumes driving.
                suspension.damper = Mathf.Max(suspension.damper, criticalDamping);
                wheel.suspensionSpring = suspension;
            }
            suspensionDampersCaptured = true;
        }

        void RestoreSuspensionDampers()
        {
            if (!suspensionDampersCaptured) return;
            for (int i = 0; i < settlingWheels.Length; i++)
            {
                WheelCollider wheel = settlingWheels[i];
                if (!wheel) continue;
                JointSpring suspension = wheel.suspensionSpring;
                suspension.damper = originalSuspensionDampers[i];
                wheel.suspensionSpring = suspension;
                settlingWheels[i] = null;
            }
            suspensionDampersCaptured = false;
        }

        public void ForceEvaluateForQA()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            Resolve();
            if (ShouldParkLock)
            {
                if (suspensionSettling)
                {
                    TryLockParked();
                    return;
                }
                if (!parkLocked)
                {
                    if (body)
                    {
                        body.linearVelocity = Vector3.zero;
                        body.angularVelocity = Vector3.zero;
                    }
                    TryLockParked();
                }
            }
            else if (parkLocked || suspensionSettling)
            {
                UnlockForDriving();
            }
        }

        void OnDisable()
        {
            if (parkLocked || suspensionSettling)
                UnlockForDriving();
            pendingSuspensionSettleDuration = 0f;
        }
    }
}
