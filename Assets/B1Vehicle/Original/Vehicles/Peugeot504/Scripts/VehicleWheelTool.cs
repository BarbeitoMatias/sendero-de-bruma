using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>A physical jack or wrench, shared by the trunk dock, player's hand and service point.</summary>
    [DisallowMultipleComponent]
    [RequireComponent(typeof(HorrorGrabbable), typeof(Rigidbody))]
    public sealed class VehicleWheelTool : MonoBehaviour
    {
        public enum ToolKind { Jack, Wrench }
        public ToolKind kind;
        public Renderer[] visualRenderers;
        public Transform movableAssembly;
        public Vector3 foldedAssemblyScale = new Vector3(1f, .38f, 1f);
        public Vector3 deployedAssemblyScale = Vector3.one;
        public VehicleWheelToolDock MountedDock { get; private set; }
        public VehicleWheelToolDock HomeDock { get; internal set; }
        public VehicleWheelService DeployedService { get; private set; }
        public bool IsMounted => MountedDock || DeployedService;
        public HorrorGrabbable Grabbable { get { Resolve(); return grabbable; } }

        HorrorGrabbable grabbable;
        Rigidbody body;
        Collider[] shapes;

        void Awake() { Resolve(); RefreshAssembly(); }

        void RefreshAssembly()
        {
            if (kind == ToolKind.Jack && movableAssembly)
                movableAssembly.localScale = DeployedService ? deployedAssemblyScale : foldedAssemblyScale;
        }

        void Resolve()
        {
            if (!grabbable) grabbable = GetComponent<HorrorGrabbable>();
            if (!body) body = GetComponent<Rigidbody>();
            if (shapes == null) shapes = GetComponentsInChildren<Collider>(true);
            if (visualRenderers == null || visualRenderers.Length == 0)
                visualRenderers = GetComponentsInChildren<Renderer>(true);
            if (grabbable)
            {
                grabbable.canStow = false;
                grabbable.canDrop = false;
            }
        }

        public void ApplyOnlineReplica(VehicleWheelToolDock dock, VehicleWheelService service, VehicleWheelToolDock home, Vector3 localScale)
        {
            bool wasMounted = IsMounted;
            SetMounted(dock, service); HomeDock = home;
            Transform target = dock ? dock.mountPoint : service ? service.jackMount : null;
            if (target)
            {
                transform.SetParent(target, false);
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
        }

        internal void SetMounted(VehicleWheelToolDock dock, VehicleWheelService service = null)
        {
            Resolve();
            MountedDock = dock;
            DeployedService = service;
            bool mounted = IsMounted;
            if (body)
            {
                body.collisionDetectionMode = CollisionDetectionMode.Discrete;
                body.isKinematic = mounted;
                body.useGravity = !mounted;
                body.detectCollisions = true;
                body.interpolation = mounted ? RigidbodyInterpolation.None : RigidbodyInterpolation.Interpolate;
                if (!mounted) body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
            }
            foreach (var shape in shapes)
                if (shape) shape.isTrigger = mounted;
            if (grabbable) grabbable.canGrab = !mounted;
            foreach (var renderer in visualRenderers)
                if (renderer) renderer.enabled = true;
            RefreshAssembly();
        }
    }
}
