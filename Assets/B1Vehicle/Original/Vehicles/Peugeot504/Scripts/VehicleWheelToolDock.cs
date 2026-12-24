using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>A physical trunk home or temporary wheel-side rest for one service tool.</summary>
    [DisallowMultipleComponent]
    public sealed class VehicleWheelToolDock : MonoBehaviour
    {
        public VehicleWheelTool.ToolKind kind;
        public Peugeot504VehicleController vehicle;
        public Peugeot504TrunkController trunk;
        public bool serviceRest;
        public VehicleWheelService service;
        public Vector3 restGroundLocalOffset = new Vector3(1.1f, 0f, .72f);
        public Transform mountPoint;
        public Collider socketTarget;
        public VehicleWheelTool initialTool;
        public Renderer[] emptySlotRenderers;
        [Min(.1f)] public float reach = 2.25f;
        public VehicleWheelTool InstalledTool { get; private set; }
        readonly RaycastHit[] hits = new RaycastHit[96];

        void Awake()
        {
            Resolve();
            if (initialTool) Mount(initialTool);
        }

        void Resolve()
        {
            if (!vehicle) vehicle = GetComponentInParent<Peugeot504VehicleController>();
            if (!trunk && vehicle) trunk = vehicle.GetComponent<Peugeot504TrunkController>();
            if (!service && vehicle) service = vehicle.GetComponent<VehicleWheelService>();
        }

        void LateUpdate()
        {
            if (serviceRest && Application.isPlaying && !HorrorGame.Online.OnlineAuthority.IsClientReplica) UpdateGroundPose();
        }

        public bool ReadyForPlacement => string.IsNullOrEmpty(UseBlockReason()) && !InstalledTool;

        string UseBlockReason()
        {
            if (vehicle && vehicle.SpeedKph > .35f) return "Detené el auto para usar las herramientas";
            if (!serviceRest)
            {
                if (!trunk || !trunk.IsOpen) return "Abrí completamente el baúl primero";
                if (InstalledTool && service && service.CleanupRequired)
                    return "La herramienta ya está guardada";
                return string.Empty;
            }
            if (vehicle && !vehicle.handbrakeEngaged) return "Poné el freno de mano para apoyar la llave";
            // A tool already resting here must remain recoverable after the jack is removed.
            if (!InstalledTool && service && service.CleanupRequired) return "Guardá la llave directamente en el baúl";
            if (!InstalledTool && (!service || !service.CanRestWrench)) return "Colocá el gato antes de apoyar la llave";
            return string.Empty;
        }

        public bool UpdateGroundPose()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return mountPoint;
            Resolve();
            if (!serviceRest || !vehicle || transform == vehicle.transform) return false;
            Vector3 wanted = vehicle.transform.TransformPoint(restGroundLocalOffset);
            int count = Physics.RaycastNonAlloc(wanted + Vector3.up * .7f, Vector3.down,
                hits, 2.5f, ~0, QueryTriggerInteraction.Ignore);
            if (count == hits.Length) return false;
            float nearest = float.PositiveInfinity;
            RaycastHit ground = default;
            for (int i = 0; i < count; i++)
            {
                Collider shape = hits[i].collider;
                if (!shape || shape.transform.IsChildOf(vehicle.transform)
                    || shape.GetComponentInParent<PlayerObjectInteraction>()
                    || shape.GetComponentInParent<VehicleWheelTool>()
                    || shape.GetComponentInParent<VehicleWheelItem>()
                    || hits[i].normal.y < .2f || hits[i].distance >= nearest) continue;
                nearest = hits[i].distance;
                ground = hits[i];
            }
            if (float.IsPositiveInfinity(nearest)) return false;
            Vector3 forward = Vector3.ProjectOnPlane(vehicle.transform.forward, ground.normal);
            if (forward.sqrMagnitude < .001f) return false;
            transform.SetPositionAndRotation(ground.point + ground.normal * .025f,
                Quaternion.LookRotation(forward.normalized, ground.normal));
            Vector3 parentScale = transform.parent ? transform.parent.lossyScale : Vector3.one;
            transform.localScale = new Vector3(1f / Mathf.Max(.001f, Mathf.Abs(parentScale.x)),
                1f / Mathf.Max(.001f, Mathf.Abs(parentScale.y)),
                1f / Mathf.Max(.001f, Mathf.Abs(parentScale.z)));
            return true;
        }

        string ToolLabel => kind == VehicleWheelTool.ToolKind.Jack ? "gato" : "llave de rueda";

        public bool TryGetContext(Camera camera, PlayerObjectInteraction player, Collider coarseHull, out string prompt)
        {
            prompt = string.Empty;
            Resolve();
            if (!isActiveAndEnabled || !mountPoint || !VehicleWheelService.AimTarget(camera, player,
                socketTarget, coarseHull, InstalledTool ? InstalledTool.transform : null, reach, hits, out _)) return false;
            string blocked = UseBlockReason();
            if (!string.IsNullOrEmpty(blocked)) prompt = blocked;
            else if (InstalledTool) prompt = player.HeldObject
                ? "Dejá lo que llevás para agarrar el " + ToolLabel : "E  -  Agarrar " + ToolLabel;
            else
            {
                var held = player.HeldObject ? player.HeldObject.GetComponent<VehicleWheelTool>() : null;
                prompt = held && held.kind == kind
                    ? "E  -  " + (serviceRest ? "Apoyar " : "Guardar ") + ToolLabel
                    : "Lugar para " + (serviceRest ? "apoyar la llave" : "el " + ToolLabel);
            }
            return true;
        }

        public bool TryInteract(Camera camera, PlayerObjectInteraction player, Collider coarseHull)
        {
            if (!TryGetContext(camera, player, coarseHull, out _)) return false;
            if (!string.IsNullOrEmpty(UseBlockReason())) return true;
            if (InstalledTool)
            {
                if (player.HeldObject) return true;
                var tool = InstalledTool;
                tool.transform.SetParent(null, true);
                tool.SetMounted(null);
                Physics.SyncTransforms();
                if (!player.TryPickupFromSocket(tool.Grabbable, coarseHull)) { Mount(tool); return true; }
                InstalledTool = null;
                return true;
            }
            var carried = player.HeldObject ? player.HeldObject.GetComponent<VehicleWheelTool>() : null;
            if (!carried || carried.kind != kind || carried.IsMounted) return true;
            if (serviceRest && !UpdateGroundPose()) return true;
            if (player.DetachHeldObject() != carried.Grabbable) return true;
            Mount(carried);
            return true;
        }

        public bool MountForQA(VehicleWheelTool tool) => Mount(tool);

        public void ApplyOnlineReplica(VehicleWheelTool tool) => InstalledTool = tool;

        bool Mount(VehicleWheelTool tool)
        {
            if (!tool || !mountPoint || tool.kind != kind || (InstalledTool && InstalledTool != tool)
                || (tool.IsMounted && tool.MountedDock != this) || tool.Grabbable.IsHeld) return false;
            InstalledTool = tool;
            if (!serviceRest) tool.HomeDock = this;
            tool.SetMounted(this);
            tool.transform.SetParent(mountPoint, false);
            tool.transform.SetLocalPositionAndRotation(Vector3.zero, Quaternion.identity);
            tool.transform.localScale = Vector3.one;
            Physics.SyncTransforms();
            return true;
        }
    }
}
