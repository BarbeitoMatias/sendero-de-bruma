using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>The same physical wheel moves between explicit mounts and the player's hands.</summary>
    [DisallowMultipleComponent]
    [RequireComponent(typeof(HorrorGrabbable), typeof(Rigidbody))]
    public sealed class VehicleWheelItem : MonoBehaviour
    {
        public Renderer[] visualRenderers;
        public MeshFilter visualMesh;
        public Mesh healthyMesh;
        public Mesh flatMesh;
        public Mesh unloadedFlatMesh;
        public MeshCollider wheelCollider;
        public Mesh healthyCollisionMesh;
        public Mesh flatCollisionMesh;
        public Mesh unloadedFlatCollisionMesh;
        [Tooltip("A solid collider fitted to the tyre's real volume. Enabled only at a marked ground rest.")]
        public Collider groundRestPlayerBlocker;
        public bool punctured;

        public VehicleWheelSocket MountedSocket { get; private set; }
        public bool IsMounted => MountedSocket;
        public bool IsGroundRested => MountedSocket && MountedSocket.kind == VehicleWheelSocket.SocketKind.GroundRest;
        public HorrorGrabbable Grabbable { get { Resolve(); return grabbable; } }

        HorrorGrabbable grabbable;
        Rigidbody body;
        Collider[] shapes;

        void Awake()
        {
            Resolve();
            RefreshMesh();
        }

        void Resolve()
        {
            if (!grabbable) grabbable = GetComponent<HorrorGrabbable>();
            if (!body) body = GetComponent<Rigidbody>();
            if (!wheelCollider) wheelCollider = GetComponentInChildren<MeshCollider>(true);
            if (shapes == null) shapes = GetComponentsInChildren<Collider>(true);
            if (visualRenderers == null || visualRenderers.Length == 0)
                visualRenderers = GetComponentsInChildren<Renderer>(true);
            if (grabbable)
            {
                grabbable.canStow = false;
                grabbable.canDrop = false;
            }
        }

        public void SetPunctured(bool value)
        {
            punctured = value;
            RefreshMesh();
        }

        public void RefreshMesh()
        {
            if (!visualMesh) visualMesh = GetComponentInChildren<MeshFilter>(true);
            bool loaded = MountedSocket && MountedSocket.kind == VehicleWheelSocket.SocketKind.FrontRight;
            Mesh wanted = punctured ? (loaded ? flatMesh : unloadedFlatMesh) : healthyMesh;
            if (!wanted) wanted = healthyMesh;
            if (visualMesh && wanted) visualMesh.sharedMesh = wanted;
            if (!wheelCollider) wheelCollider = GetComponentInChildren<MeshCollider>(true);
            Mesh collision = punctured ? (loaded ? flatCollisionMesh : unloadedFlatCollisionMesh) : healthyCollisionMesh;
            if (!collision) collision = healthyCollisionMesh;
            if (wheelCollider && collision && wheelCollider.sharedMesh != collision)
                wheelCollider.sharedMesh = collision;
            // A ground rest secures the wheel without making it intangible. Reapply
            // this after cooking a replacement mesh as well as during ownership handoff.
            ApplyColliderState();
        }

        /// <summary>Bounds of the actual wheel art, in the wheel's axle-X frame.</summary>
        public bool TryGetLocalVisualBounds(out Bounds bounds)
        {
            Resolve();
            bounds = default;
            bool found = false;
            foreach (Renderer renderer in visualRenderers)
            {
                if (!renderer) continue;
                var filter = renderer.GetComponent<MeshFilter>();
                if (!filter || !filter.sharedMesh) continue;
                Bounds source = filter.sharedMesh.bounds;
                Matrix4x4 local = transform.worldToLocalMatrix * filter.transform.localToWorldMatrix;
                for (int i = 0; i < 8; i++)
                {
                    Vector3 corner = source.center + Vector3.Scale(source.extents,
                        new Vector3((i & 1) == 0 ? -1f : 1f, (i & 2) == 0 ? -1f : 1f, (i & 4) == 0 ? -1f : 1f));
                    Vector3 point = local.MultiplyPoint3x4(corner);
                    if (!found) { bounds = new Bounds(point, Vector3.zero); found = true; }
                    else bounds.Encapsulate(point);
                }
            }
            return found;
        }

        void FitGroundRestBlocker()
        {
            if (!(groundRestPlayerBlocker is BoxCollider box) || !TryGetLocalVisualBounds(out Bounds source)) return;
            // The same tyre dimensions rotate with its laid-down mount. Never leave
            // the former standing-wheel barrier extending above a flat tyre.
            Bounds fitted = default;
            Matrix4x4 toShape = box.transform.worldToLocalMatrix * transform.localToWorldMatrix;
            for (int i = 0; i < 8; i++)
            {
                Vector3 corner = source.center + Vector3.Scale(source.extents,
                    new Vector3((i & 1) == 0 ? -1f : 1f, (i & 2) == 0 ? -1f : 1f, (i & 4) == 0 ? -1f : 1f));
                Vector3 point = toShape.MultiplyPoint3x4(corner);
                if (i == 0) fitted = new Bounds(point, Vector3.zero);
                else fitted.Encapsulate(point);
            }
            box.center = fitted.center;
            box.size = fitted.size;
        }

        void ApplyColliderState()
        {
            bool resting = IsGroundRested;
            bool trigger = IsMounted && !resting;
            if (shapes == null) shapes = GetComponentsInChildren<Collider>(true);
            foreach (var shape in shapes)
                if (shape && shape != groundRestPlayerBlocker) shape.isTrigger = trigger;
            if (wheelCollider) wheelCollider.isTrigger = trigger;
            if (groundRestPlayerBlocker)
            {
                if (resting) FitGroundRestBlocker();
                groundRestPlayerBlocker.isTrigger = false;
                groundRestPlayerBlocker.enabled = resting;
            }
        }

        public void ApplyOnlineReplica(VehicleWheelSocket socket, bool isPunctured, Vector3 localScale)
        {
            bool wasMounted = MountedSocket;
            SetMounted(socket); punctured = isPunctured;
            if (socket && socket.mountPoint)
            {
                transform.SetParent(socket.mountPoint, false);
                transform.SetLocalPositionAndRotation(Vector3.zero, Quaternion.identity);
                transform.localScale = localScale;
            }
            else if (wasMounted) transform.SetParent(null, true);
            if (body)
            {
                body.collisionDetectionMode = CollisionDetectionMode.Discrete;
                body.isKinematic = true; body.useGravity = false;
                body.interpolation = RigidbodyInterpolation.None;
            }
            RefreshMesh();
        }

        internal void SetMounted(VehicleWheelSocket socket)
        {
            Resolve();
            MountedSocket = socket;
            bool mounted = socket;
            if (body)
            {
                body.collisionDetectionMode = CollisionDetectionMode.Discrete;
                body.isKinematic = mounted;
                body.useGravity = !mounted;
                body.detectCollisions = true;
                body.interpolation = mounted ? RigidbodyInterpolation.None : RigidbodyInterpolation.Interpolate;
                if (!mounted) body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
            }
            if (grabbable) grabbable.canGrab = !mounted;
            bool visible = !mounted || socket.kind != VehicleWheelSocket.SocketKind.FrontRight;
            foreach (var renderer in visualRenderers)
                if (renderer) renderer.enabled = visible;
            RefreshMesh();
        }
    }
}
