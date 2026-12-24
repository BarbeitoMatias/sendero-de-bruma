using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Socket, existing hold owner, or free rigidbody: exactly one owns a service clamp.</summary>
    [DisallowMultipleComponent, RequireComponent(typeof(Rigidbody), typeof(HorrorGrabbable))]
    [DefaultExecutionOrder(180)]
    public sealed class BatteryChargerClamp : MonoBehaviour, IHeldObjectPoseConstraint, IHeldObjectReleaseConstraint
    {
        public VehicleBatteryCharger station;
        public bool positive;
        public BatteryChargerCablePhysics cable;
        public BoxCollider interactionTarget;
        public Vector3 jawCenter = new Vector3(0f, .0166f, 0f);
        public bool Connected { get; private set; }
        public HorrorGrabbable Grab { get; private set; }
        Rigidbody body;
        public bool ReleaseRequested { get; private set; }

        void Awake() { Grab = GetComponent<HorrorGrabbable>(); body = GetComponent<Rigidbody>(); }
        void OnEnable() { if (!body) Awake(); Grab.canGrab = true; }
        void OnDisable() { ReleaseFromStation(); if (Grab) Grab.canGrab = false; }

        public void Connect(bool value)
        {
            if (!body) Awake();
            ReleaseRequested = false;
            if (!body || !Grab) return;
            if (Grab.IsHeld) Grab.Owner.DetachHeldObject();
            Connected = value && station && station.DockedBattery;
            body.collisionDetectionMode = CollisionDetectionMode.Discrete;
            body.isKinematic = Connected;
            body.useGravity = !Connected;
            body.interpolation = Connected ? RigidbodyInterpolation.None : RigidbodyInterpolation.Interpolate;
            if (!Connected) body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
            if (Connected)
            {
                FollowTerminal();
                // The same native chain follows the transfer; preserve its contacts and momentum.
            }
        }

        public Vector3 TerminalPoint => station && station.DockedBattery
            ? station.DockedBattery.transform.TransformPoint(new Vector3(positive ? -.105743f : .105743f, .085f, -.05957f))
            : transform.position;

        public Quaternion TerminalRotation => station && station.DockedBattery
            ? station.DockedBattery.transform.rotation * Quaternion.Euler(0f, positive ? 90f : -90f, 90f)
            : transform.rotation;
        public Vector3 TerminalRootPosition => TerminalPoint - TerminalRotation * jawCenter;

        public void FollowTerminal()
        {
            if (!Connected || !station || !station.DockedBattery) return;
            transform.SetPositionAndRotation(TerminalRootPosition, TerminalRotation);
        }

        void LateUpdate()
        {
            if (!station || !station.isActiveAndEnabled) { ReleaseFromStation(); return; }
            if (Grab && !Grab.IsHeld && transform.parent != station.transform)
                transform.SetParent(station.transform, true);
            if (Connected) { FollowTerminal(); return; }
        }

        public void EvaluateRequestedHeldPose(Vector3 position, Quaternion rotation, Vector3 ownerDisplacement)
        {
            ReleaseRequested = false;
            if (!Grab || !Grab.IsHeld || !cable || !cable.start || !cable.end || cable.RestLength < .01f) return;
            Vector3 offset = Quaternion.Inverse(transform.rotation) * (cable.end.position - transform.position);
            Vector3 delta = position + rotation * offset - cable.start.position;
            float maximum = cable.RestLength * .97f;
            // Test the requested hand destination, not the already-clamped prop.
            // Real outward player movement avoids releasing on camera-only jitter.
            ReleaseRequested = delta.magnitude > maximum + .03f
                && Vector3.Dot(ownerDisplacement, delta.normalized) > .00015f;
        }

        public void ConstrainHeldPose(ref Vector3 position, ref Quaternion rotation)
        {
            if (!cable || !cable.start || !cable.end || cable.RestLength < .01f) return;
            Vector3 offset = Quaternion.Inverse(transform.rotation) * (cable.end.position - transform.position);
            Vector3 attachment = position + rotation * offset;
            Vector3 d = attachment - cable.start.position;
            float maximum = cable.RestLength * .97f;
            if (d.magnitude > maximum) position += cable.start.position + d.normalized * maximum - attachment;
        }

        void FixedUpdate()
        {
            if (Connected || !Grab || Grab.IsHeld) return;
            if (body && cable && !body.isKinematic)
                cable.ApplyEndLoad(body);
        }

        public void ReleaseFromStation()
        {
            if (!body) Awake();
            if (!body) return;
            if (Grab && Grab.IsHeld) Grab.Owner.DetachHeldObject();
            Connect(false);
            if (station && station.gameObject.activeInHierarchy && transform.parent != station.transform)
                transform.SetParent(station.transform, true);
        }
    }
}
