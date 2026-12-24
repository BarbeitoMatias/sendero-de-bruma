using System;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>One physical wheel mount; input remains owned by the vehicle's E dispatcher.</summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(850)]
    public sealed class VehicleWheelSocket : MonoBehaviour
    {
        public enum SocketKind { FrontRight = 0, Trunk = 1, GroundRest = 2 }

        public SocketKind kind;
        public Peugeot504VehicleController vehicle;
        public Peugeot504TrunkController trunk;
        public Peugeot504FlatTire flatTire;
        public VehicleWheelService wheelService;
        public Transform mountPoint;
        public Collider socketTarget;
        public VehicleWheelItem initialWheel;
        public Renderer roadWheelRenderer;
        public GameObject roadRimDetailsGroup;
        public GameObject serviceSupportGameObject;
        public Transform serviceJack;
        public Renderer[] emptySlotRenderers;
        public Vector3 groundLocalOffset = new Vector3(1.4f, 0f, 1.8f);
        [Min(.025f)] public float groundCenterHeight = .105f;
        [Min(.1f)] public float reach = 2.25f;

        public VehicleWheelItem InstalledWheel { get; private set; }
        readonly RaycastHit[] hits = new RaycastHit[96];
        readonly RaycastHit[] groundHits = new RaycastHit[96];
        bool groundPoseValid;
        Vector3 cachedGroundPosition;
        Quaternion cachedGroundRotation;

        void Awake()
        {
            Resolve();
            UpdateRoadMount();
            UpdateGroundPose();
            if (initialWheel) Mount(initialWheel, false);
            RefreshPresence();
        }

        void Resolve()
        {
            if (!vehicle) vehicle = GetComponentInParent<Peugeot504VehicleController>();
            if (!trunk && vehicle) trunk = vehicle.GetComponent<Peugeot504TrunkController>();
            if (!flatTire && vehicle) flatTire = vehicle.GetComponent<Peugeot504FlatTire>();
            if (!wheelService && vehicle) wheelService = vehicle.GetComponent<VehicleWheelService>();
        }

        void LateUpdate()
        {
            UpdateRoadMount();
            if (!HorrorGame.Online.OnlineAuthority.IsClientReplica) UpdateGroundPose();
            if (!HorrorGame.Online.OnlineAuthority.IsClientReplica && kind == SocketKind.FrontRight && InstalledWheel && flatTire
                && InstalledWheel.punctured != flatTire.IsFrontRightFlat)
                InstalledWheel.SetPunctured(flatTire.IsFrontRightFlat);
            RefreshPresence();
        }

        void UpdateRoadMount()
        {
            if (kind != SocketKind.FrontRight || !vehicle || !vehicle.frontRightVisual || !mountPoint) return;
            // A service wheel faces the car, not the spinning wheel. No driving/bone transform is written.
            mountPoint.SetPositionAndRotation(vehicle.frontRightVisual.position, vehicle.transform.rotation);
        }

        /// <summary>Only the marked rest is placed on terrain; no vehicle or suspension pose is written.</summary>
        public bool UpdateGroundPose()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return groundPoseValid;
            if (kind != SocketKind.GroundRest) return true;
            Resolve();
            if (!vehicle || !mountPoint) return false;
            // Freeze the marked work spot as soon as the jack secures the car.
            // A later obstacle must block access, never become a new support surface.
            if (groundPoseValid && (InstalledWheel || (wheelService && wheelService.JackDeployed)))
            {
                transform.SetPositionAndRotation(cachedGroundPosition, cachedGroundRotation);
                ApplyGroundRestMountPose();
                return true;
            }
            Vector3 desired = vehicle.transform.TransformPoint(groundLocalOffset);
            int count = Physics.RaycastNonAlloc(desired + Vector3.up * 2f, Vector3.down,
                groundHits, 5f, ~0, QueryTriggerInteraction.Ignore);
            if (count == groundHits.Length) return groundPoseValid = false;
            Array.Sort(groundHits, 0, count, HitComparer.Instance);
            for (int i = 0; i < count; i++)
            {
                Collider shape = groundHits[i].collider;
                if (!shape || shape.transform.IsChildOf(vehicle.transform)
                    || shape.GetComponentInParent<HorrorGrabbable>()
                    || shape.GetComponentInParent<CharacterController>()
                    || groundHits[i].normal.y < .5f) continue;
                Vector3 normal = groundHits[i].normal.normalized;
                Vector3 forward = Vector3.ProjectOnPlane(vehicle.transform.forward, normal);
                if (forward.sqrMagnitude < .001f) continue;
                cachedGroundPosition = groundHits[i].point + normal * .005f;
                cachedGroundRotation = Quaternion.LookRotation(forward.normalized, normal);
                groundPoseValid = true;
                transform.SetPositionAndRotation(cachedGroundPosition, cachedGroundRotation);
                ApplyGroundRestMountPose();
                return true;
            }
            return groundPoseValid = false;
        }

        void ApplyGroundRestMountPose()
        {
            VehicleWheelItem reference = InstalledWheel ? InstalledWheel
                : wheelService && wheelService.RemovedWheel ? wheelService.RemovedWheel
                : wheelService && wheelService.roadSocket ? wheelService.roadSocket.initialWheel : null;
            if (reference && reference.TryGetLocalVisualBounds(out Bounds bounds))
                groundCenterHeight = Mathf.Max(.025f, -bounds.min.x);
            mountPoint.localPosition = Vector3.up * groundCenterHeight;
            // Wheel meshes face local +X. Rotate that face upward, as in the trunk.
            mountPoint.localRotation = Quaternion.Euler(0f, 0f, 90f);
        }

        /// <summary>Stage/ownership eligibility for a placement marker; never bypasses aimed interaction checks.</summary>
        public bool CanAcceptWheel(VehicleWheelItem item)
        {
            Resolve();
            if (!isActiveAndEnabled || !item || InstalledWheel || !mountPoint || !socketTarget
                || (item.IsMounted && item.MountedSocket != this)) return false;
            if (vehicle && (vehicle.SpeedKph > .35f || !vehicle.handbrakeEngaged
                || (vehicle.occupantSystem && vehicle.occupantSystem.LocalPlayerSeated))) return false;
            if (kind == SocketKind.Trunk && (!trunk || !trunk.IsOpen)) return false;
            if (kind == SocketKind.GroundRest && !UpdateGroundPose()) return false;
            return !wheelService || string.IsNullOrEmpty(wheelService.GetSocketActionBlockReason(this, item, false));
        }

        public bool TryGetContext(Camera camera, PlayerObjectInteraction player,
            Collider coarseVehicleHull, out string prompt)
        {
            prompt = string.Empty;
            Resolve();
            if (!isActiveAndEnabled) return false;
            if (!camera || !player || player.VehiclePocketed || !mountPoint || !socketTarget) return false;
            if (vehicle && vehicle.occupantSystem)
                for (int i = 0; i < 4; i++)
                    if (vehicle.occupantSystem.GetOccupant(i) == player.transform) return false;
            UpdateRoadMount();
            if (kind == SocketKind.GroundRest && !UpdateGroundPose()) return false;
            // The service face belongs to the exterior of the right wheel, never the cabin.
            // Front/rear approaches remain possible; looking out from inside the car does not.
            if (kind == SocketKind.FrontRight && vehicle
                && Vector3.Dot(camera.transform.position - mountPoint.position, vehicle.transform.right) < -.07f)
                return false;
            // Ground rests can be reached from either side or from behind the trunk.
            // The ray and occluder checks below still prevent reaching through the car.
            Physics.SyncTransforms();
            Ray ray = new Ray(camera.transform.position, camera.transform.forward);
            if (!socketTarget.Raycast(ray, out var targetHit, Mathf.Min(reach, player.pickupReach))) return false;
            int count = Physics.RaycastNonAlloc(ray, hits, targetHit.distance + .002f,
                player.interactionMask, QueryTriggerInteraction.Collide);
            // An incomplete hit buffer must never authorize an interaction through an obstacle.
            if (count == hits.Length) return false;
            Array.Sort(hits, 0, count, HitComparer.Instance);
            for (int i = 0; i < count; i++)
            {
                Collider c = hits[i].collider;
                if (!c || c == socketTarget || c == coarseVehicleHull || c.isTrigger) continue;
                if (c.transform.IsChildOf(player.transform.root)) continue;
                if (player.HeldObject && c.transform.IsChildOf(player.HeldObject.transform)) continue;
                if (InstalledWheel && c.transform.IsChildOf(InstalledWheel.transform)) continue;
                if (hits[i].distance < targetHit.distance - .004f) return false;
            }

            // A focused but invalid request still owns E, so it cannot drop the held wheel.
            prompt = BlockReason(player);
            if (!string.IsNullOrEmpty(prompt)) return true;
            if (InstalledWheel)
                prompt = kind == SocketKind.FrontRight ? "E  -  Sacar rueda delantera derecha"
                    : kind == SocketKind.GroundRest ? "E  -  Agarrar rueda vieja para guardarla" : "E  -  Sacar rueda del baúl";
            else if (player.HeldObject && player.HeldObject.GetComponent<VehicleWheelItem>())
                prompt = kind == SocketKind.FrontRight ? "E  -  Colocar rueda delantera derecha"
                    : kind == SocketKind.GroundRest ? "E  -  Apoyar rueda vieja acá" : "E  -  Guardar rueda en el baúl";
            else
                prompt = kind == SocketKind.FrontRight ? "Falta colocar la rueda delantera derecha"
                    : kind == SocketKind.GroundRest ? "Apoyo para la rueda retirada" : "Lugar para la rueda de repuesto";
            return true;
        }

        string BlockReason(PlayerObjectInteraction player)
        {
            if (vehicle && vehicle.SpeedKph > .35f) return "Detené el auto para cambiar la rueda";
            if (kind == SocketKind.Trunk && (!trunk || !trunk.IsOpen)) return "Abrí completamente el baúl primero";
            if (vehicle && !vehicle.handbrakeEngaged)
                return "Poné el freno de mano para cambiar la rueda";
            if (kind == SocketKind.GroundRest && !groundPoseValid) return "No hay un apoyo seguro para la rueda acá";
            var carried = player.HeldObject ? player.HeldObject.GetComponent<VehicleWheelItem>() : null;
            if (wheelService)
            {
                string socketReason = wheelService.GetSocketActionBlockReason(this, carried, InstalledWheel != null);
                if (!string.IsNullOrEmpty(socketReason)) return socketReason;
            }
            if (kind == SocketKind.FrontRight && wheelService && wheelService.requireToolWorkflow)
            {
                string serviceReason = wheelService.GetWheelActionBlockReason(InstalledWheel);
                if (!string.IsNullOrEmpty(serviceReason)) return serviceReason;
            }
            if (InstalledWheel && player.HeldObject) return "Dejá lo que llevás para sacar la rueda";
            if (!InstalledWheel && player.HeldObject && !player.HeldObject.GetComponent<VehicleWheelItem>())
                return "Necesitás una rueda para colocar acá";
            return string.Empty;
        }

        public bool TryInteract(Camera camera, PlayerObjectInteraction player, Collider coarseVehicleHull)
        {
            if (!TryGetContext(camera, player, coarseVehicleHull, out _)) return false;
            if (!string.IsNullOrEmpty(BlockReason(player))) return true;
            if (InstalledWheel)
            {
                var item = InstalledWheel;
                if (kind == SocketKind.FrontRight && flatTire) item.SetPunctured(flatTire.IsFrontRightFlat);
                item.transform.SetParent(null, true);
                item.SetMounted(null);
                Physics.SyncTransforms();
                if (!player.TryPickupFromSocket(item.Grabbable, coarseVehicleHull))
                {
                    Mount(item, false);
                    return true;
                }
                InstalledWheel = null;
                if (kind == SocketKind.FrontRight && wheelService) wheelService.NotifyRoadWheelRemoved(item);
                // The hidden WheelCollider remains as service support. Only presence/drive permission changes.
                RefreshPresence();
                return true;
            }
            if (!player.HeldObject) return true;
            var carried = player.HeldObject.GetComponent<VehicleWheelItem>();
            if (!carried || carried.IsMounted) return true;
            if (player.DetachHeldObject() != carried.Grabbable) return true;
            if (!Mount(carried, true)) player.TryPickupFromSocket(carried.Grabbable, coarseVehicleHull);
            return true;
        }

        bool Mount(VehicleWheelItem item, bool immediatePuncture)
        {
            Resolve();
            if (kind == SocketKind.GroundRest && !UpdateGroundPose()) return false;
            if (!item || !mountPoint || (InstalledWheel && InstalledWheel != item)
                || (item.IsMounted && item.MountedSocket != this)
                || (item.Grabbable && item.Grabbable.IsHeld)) return false;
            InstalledWheel = item;
            item.SetMounted(this);
            if (kind == SocketKind.GroundRest) ApplyGroundRestMountPose();
            item.transform.SetParent(mountPoint, false);
            item.transform.localPosition = Vector3.zero;
            item.transform.localRotation = Quaternion.identity;
            item.transform.localScale = Vector3.one;
            if (kind == SocketKind.FrontRight && flatTire)
            {
                if (immediatePuncture) flatTire.SetMountedWheelPunctured(item.punctured);
                else flatTire.SetFrontRightFlat(item.punctured);
                var visual = flatTire.GetComponent<Peugeot504FlatTireVisual>();
                if (visual) visual.RefreshVisualForQA();
            }
            if (kind == SocketKind.FrontRight && immediatePuncture && wheelService)
                wheelService.NotifyRoadWheelMounted();
            if (kind == SocketKind.GroundRest && immediatePuncture && wheelService)
                wheelService.NotifyRemovedWheelRested(item);
            Physics.SyncTransforms();
            RefreshPresence();
            return true;
        }

        /// <summary>Setup/QA entry point; cannot steal another socket's wheel or a claimed object.</summary>
        public bool MountForQA(VehicleWheelItem item) => Mount(item, true);

        public bool OnlineGroundPoseValid => kind != SocketKind.GroundRest || groundPoseValid;
        public void ApplyOnlineReplica(VehicleWheelItem item, bool hasGroundPose = true)
        {
            InstalledWheel = item;
            groundPoseValid = hasGroundPose;
            RefreshPresence();
        }

        void RefreshPresence()
        {
            if (kind != SocketKind.FrontRight) return;
            if (roadWheelRenderer) roadWheelRenderer.enabled = InstalledWheel;
            if (roadRimDetailsGroup) roadRimDetailsGroup.SetActive(InstalledWheel);
            if (serviceSupportGameObject) serviceSupportGameObject.SetActive(!InstalledWheel);
            // The jack is now the physical tool placed by the player, never an automatic visual.
            if (serviceJack) serviceJack.gameObject.SetActive(false);
        }

        void PositionServiceJack()
        {
            if (!vehicle || !serviceJack || !vehicle.frontRightCollider
                || serviceJack == mountPoint || serviceJack == vehicle.transform
                || serviceJack == vehicle.frontRightVisual
                || !vehicle.frontRightCollider.GetGroundHit(out var hit)) return;
            Vector3 normal = hit.normal.normalized;
            Vector3 forward = Vector3.ProjectOnPlane(vehicle.transform.forward, normal);
            if (forward.sqrMagnitude < .001f) return;
            Vector3 foot = hit.point - vehicle.transform.right * .21f - vehicle.transform.forward * .16f;
            Vector3 top = vehicle.transform.TransformPoint(new Vector3(.47f, .29f, 1.34f));
            float height = Mathf.Clamp(Vector3.Dot(top - foot, normal), .10f, .60f);
            // This is a unit-scale visual assembly only. The authored support collider
            // remains the sole suspension support; neither the car nor its wheel is moved.
            serviceJack.SetPositionAndRotation(foot, Quaternion.LookRotation(forward.normalized, normal));
            serviceJack.localScale = new Vector3(1f, height / .28f, 1f);
        }

        sealed class HitComparer : System.Collections.Generic.IComparer<RaycastHit>
        {
            public static readonly HitComparer Instance = new HitComparer();
            public int Compare(RaycastHit a, RaycastHit b) => a.distance.CompareTo(b.distance);
        }
    }
}
