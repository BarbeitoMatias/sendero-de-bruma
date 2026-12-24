using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>The same physical battery is mounted, carried and dropped; it is never an inventory icon.</summary>
    [DisallowMultipleComponent, RequireComponent(typeof(HorrorGrabbable), typeof(Rigidbody), typeof(BoxCollider))]
    public sealed class VehicleBatteryItem : MonoBehaviour
    {
        public Transform carryHandle;
        public Transform handGrip;
        public float foldedHandleAngle = 90f;
        public float raisedHandleAngle;
        [Range(0f, 1f)] public float chargeNormalized = 1f;
        [Range(.05f, 1f)] public float minStartCharge = .65f;
        public float ChargeNormalized => Mathf.Clamp01(chargeNormalized);
        public bool CanStartEngine => ChargeNormalized >= minStartCharge;
        public VehicleBatteryCharger Charger { get; private set; }
        public bool IsCharging => Charger && Charger.IsCharging;
        public VehicleBatterySocket MountedSocket { get; private set; }
        public bool IsMounted => MountedSocket;
        HorrorGrabbable grabbable;
        Rigidbody body;
        BoxCollider shape;

        void Awake()
        {
            grabbable = GetComponent<HorrorGrabbable>();
            body = GetComponent<Rigidbody>();
            shape = GetComponent<BoxCollider>();
            grabbable.canStow = false;
        }

        internal void SetMounted(VehicleBatterySocket socket)
        {
            if (!grabbable) Awake();
            MountedSocket = socket;
            body.collisionDetectionMode = CollisionDetectionMode.Discrete;
            body.isKinematic = IsMounted;
            body.useGravity = !IsMounted;
            body.detectCollisions = true;
            body.interpolation = IsMounted ? RigidbodyInterpolation.None : RigidbodyInterpolation.Interpolate;
            shape.isTrigger = IsMounted;
            grabbable.canGrab = !IsMounted;
            if (!IsMounted) body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
            SetHandle(false);
        }

        /// <summary>Story hook: charge belongs to this physical object, not to the seat or socket.</summary>
        public void Discharge()
        {
            chargeNormalized = 0f;
            if (MountedSocket && MountedSocket.vehicle) MountedSocket.vehicle.StopEngine();
        }

        public void AddCharge(float amount) => chargeNormalized = Mathf.Clamp01(chargeNormalized + Mathf.Max(0f, amount));

        internal void SetCharger(VehicleBatteryCharger charger)
        {
            if (!grabbable) Awake();
            Charger = charger;
            body.collisionDetectionMode = CollisionDetectionMode.Discrete;
            body.isKinematic = charger;
            body.useGravity = !charger;
            body.interpolation = charger ? RigidbodyInterpolation.None : RigidbodyInterpolation.Interpolate;
            shape.isTrigger = false;
            grabbable.canGrab = !charger;
            if (!charger) body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
            SetHandle(false);
        }

        public void ApplyOnlineReplica(VehicleBatterySocket socket, VehicleBatteryCharger charger, float charge, Vector3 localScale)
        {
            if (!grabbable) Awake();
            bool wasFixed = MountedSocket || Charger;
            MountedSocket = socket; Charger = charger;
            chargeNormalized = Mathf.Clamp01(charge);
            Transform target = socket ? socket.mountPoint : charger ? charger.placement : null;
            if (target)
            {
                transform.SetParent(target, false);
                transform.SetLocalPositionAndRotation(Vector3.zero, Quaternion.identity);
                transform.localScale = localScale;
            }
            else if (wasFixed) transform.SetParent(null, true);
            body.collisionDetectionMode = CollisionDetectionMode.Discrete;
            body.isKinematic = true; body.useGravity = false; body.detectCollisions = true;
            body.interpolation = RigidbodyInterpolation.None;
            shape.isTrigger = socket;
            grabbable.canGrab = !socket && !charger;
            SetHandle(grabbable.IsHeld);
        }

        void LateUpdate() => SetHandle(grabbable && grabbable.IsHeld);

        void SetHandle(bool raised)
        {
            if (carryHandle) carryHandle.localRotation = Quaternion.Euler(raised ? raisedHandleAngle : foldedHandleAngle, 0f, 0f);
        }
    }
}
