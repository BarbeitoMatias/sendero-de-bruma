using System;
using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    /// <summary>Routes aimed wheel service through the existing E interaction owner.</summary>
    [DisallowMultipleComponent]
    public sealed class VehicleWheelService : MonoBehaviour
    {
        public Peugeot504VehicleController vehicle;
        public VehicleWheelSocket roadSocket;
        public VehicleWheelSocket spareSocket;
        public VehicleWheelSocket wheelRest;
        public VehicleWheelSocket rearWheelRest;
        public Collider coarseVehicleHull;

        [Header("Physical tools")]
        public bool requireToolWorkflow = true;
        public VehicleWheelToolDock jackDock;
        public VehicleWheelToolDock wrenchDock;
        public VehicleWheelToolDock wrenchRest;
        public Collider jackTargetCollider;
        public Transform jackMount;
        public Transform jackSupportPoint;
        public Renderer jackSupportRenderer;
        public VehicleJackLift jackLift;

        [Header("Front-right wheel hardware")]
        public Collider capTarget;
        public GameObject capVisual;
        public GameObject removedCapVisual;
        public Collider[] boltTargets = new Collider[4];
        public GameObject[] boltVisuals = new GameObject[4];
        public GameObject[] removedBoltVisuals = new GameObject[4];

        public VehicleWheelTool JackTool { get; private set; }
        public bool JackDeployed => JackTool;
        public bool CapRemoved { get; private set; }
        public int SecuredBoltMask { get; private set; } = 15;
        public bool AllBoltsSecured => SecuredBoltMask == 15;
        public bool Reinstalling { get; private set; }
        public VehicleWheelItem RemovedWheel { get; private set; }
        public bool RemovedWheelWasRested { get; private set; }
        public bool CleanupRequired { get; private set; }
        public bool CanPlaceJack => !CleanupRequired && (!jackLift || !jackLift.Active)
            && (!vehicle || !vehicle.occupantSystem || !vehicle.occupantSystem.HasAnyOccupants);
        public bool CanRestWrench => JackDeployed && !CleanupRequired && (!jackLift || jackLift.Raised);
        public int FocusedBoltIndex { get; private set; } = -1;
        public bool RequiresParkLock => JackDeployed || MissingRoadWheel || (jackLift && jackLift.Active);
        public bool CabinServiceLocked => JackDeployed || MissingRoadWheel || (jackLift && jackLift.Active);
        public bool AllowsCabinDoorClosing => JackDeployed && jackLift && jackLift.Phase == VehicleJackLift.LiftPhase.Placed;
        public bool RequiresHardParkLock => RequiresParkLock && (!jackLift || !jackLift.AllowsSuspensionSeating);
        public bool JackMotionBusy => jackLift && jackLift.Busy;
        public string JackMotionLabel => JackMotionBusy ? jackLift.ProgressLabel : string.Empty;
        public const float SecondsPerBolt = 1.25f;
        public bool FastenerBusy { get; private set; }
        public int ActiveBoltIndex { get; private set; } = -1;
        public float ActiveBoltProgress => FastenerBusy ? Mathf.Clamp01(fastenerElapsed / SecondsPerBolt) : 0f;
        public Camera FastenerViewCamera => FastenerBusy ? fastenerCamera : null;
        public int SecuredBoltCount
        {
            get
            {
                int count = 0;
                for (int i = 0; i < 4; i++) if ((SecuredBoltMask & (1 << i)) != 0) count++;
                return count;
            }
        }
        public string FastenerProgressLabel => !FastenerBusy ? string.Empty
            : (fastenerTightening ? "Ajustando tornillos " : "Quitando tornillos ")
                + Mathf.Min(4, (fastenerTightening ? SecuredBoltCount : 4 - SecuredBoltCount) + 1) + "/4";

        enum Focus { None, JackDock, WrenchDock, WrenchRest, Jack, Fasteners, Road, Spare, WheelRest, RearWheelRest }
        readonly RaycastHit[] hits = new RaycastHit[96];
        VehicleWheelTool serviceJackTool;
        VehicleWheelTool serviceWrenchTool;
        int lastConsumedFrame = -1;
        readonly System.Collections.Generic.HashSet<PlayerObjectInteraction> frameConsumers
            = new System.Collections.Generic.HashSet<PlayerObjectInteraction>();
        Camera fastenerCamera;
        PlayerObjectInteraction fastenerPlayer;
        VehicleWheelTool fastenerWrench;
        bool fastenerTightening;
        float fastenerElapsed;
        readonly Transform[] boltTransforms = new Transform[4];
        readonly Vector3[] boltPositions = new Vector3[4];
        readonly Quaternion[] boltRotations = new Quaternion[4];
        bool boltRestPosesCached;
        PlayerObjectInteraction jackPickupRequester;
        PlayerObjectInteraction jackOperator;
        bool jackRaiseInputArmed;
        Transform frozenHardwareRoot, hardwareParent;
        Vector3 hardwareLocalPosition, hardwareLocalScale;
        Quaternion hardwareLocalRotation;

        public bool MissingRoadWheel => roadSocket && !roadSocket.InstalledWheel;

        void Awake() { Resolve(); CacheBoltRestPoses(); RefreshHardware(); }

        void Update()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            UpdateJackHold();
            if (jackPickupRequester && jackLift && jackLift.Phase == VehicleJackLift.LiftPhase.GroundedAwaitPickup)
            {
                var requester = jackPickupRequester;
                jackPickupRequester = null;
                TryCompleteJackPickup(requester);
            }
            // Finishing is sticky while parked: returning the last tool cannot reopen the job.
            if (CleanupRequired && vehicle && vehicle.SpeedKph > 1f
                && string.IsNullOrEmpty(GetDriveBlockReason()))
            {
                CleanupRequired = false;
                RemovedWheel = null;
                RemovedWheelWasRested = false;
                Reinstalling = false;
                serviceJackTool = null;
                serviceWrenchTool = null;
            }
            if (!FastenerBusy) return;
            if (!CanContinueFasteners()) { CancelFasteners(); return; }
            fastenerElapsed += Time.deltaTime;
            if (FastenerBusy && fastenerElapsed >= SecondsPerBolt)
            {
                if (ActiveBoltIndex < 0) { CancelFasteners(); return; }
                if (fastenerTightening) SecuredBoltMask |= 1 << ActiveBoltIndex;
                else SecuredBoltMask &= ~(1 << ActiveBoltIndex);
                RestoreBoltRestPoses();
                if (fastenerTightening && AllBoltsSecured)
                {
                    // The cover belongs to the completed wheel, never to a separate forgotten step.
                    CapRemoved = false;
                    CleanupRequired = Reinstalling;
                }
                // One physical press owns exactly one fastener. There is no queued next bolt.
                CancelFasteners();
            }
        }

        void OnDisable() { if (jackLift) jackLift.SetRaiseHeld(false); CancelFasteners(); }

        bool CanContinueFasteners()
        {
            return requireToolWorkflow && fastenerCamera && fastenerPlayer && !fastenerPlayer.VehiclePocketed
                && (HorrorGame.Online.OnlineAuthority.IsRemoteActor(fastenerPlayer) || Cursor.lockState == CursorLockMode.Locked)
                && !PlayerSeated(fastenerPlayer)
                && string.IsNullOrEmpty(StoppedServiceReason()) && JackDeployed && (!jackLift || jackLift.Raised)
                && CapRemoved && !MissingRoadWheel
                && fastenerTightening == Reinstalling && fastenerWrench && HeldTool(fastenerPlayer) == fastenerWrench
                && FindAimedBolt(fastenerCamera, fastenerPlayer) == ActiveBoltIndex;
        }

        void CancelFasteners()
        {
            FastenerBusy = false;
            ActiveBoltIndex = -1;
            fastenerCamera = null;
            fastenerPlayer = null;
            fastenerWrench = null;
            fastenerElapsed = 0f;
            RestoreBoltRestPoses();
            RefreshHardware();
        }

        void LateUpdate()
        {
            if (!HorrorGame.Online.OnlineAuthority.IsClientReplica)
            {
                if (JackDeployed) PositionJackMount();
                if (CapRemoved || !AllBoltsSecured) PositionRemovedHardwareTray();
            }
            RefreshHardware();
            AnimateActiveBolt();
        }

        public int FindAimedBolt(Camera camera, PlayerObjectInteraction player)
        {
            if (!camera || !player || !CanAimServiceSide(camera) || MissingRoadWheel || !CapRemoved) return -1;
            int best = -1;
            float nearest = float.PositiveInfinity;
            for (int index = 0; index < 4; index++)
            {
                if (boltTargets == null || index >= boltTargets.Length || !boltTargets[index]) continue;
                if (AimTarget(camera, player, boltTargets[index], coarseVehicleHull,
                    roadSocket && roadSocket.InstalledWheel ? roadSocket.InstalledWheel.transform : null,
                    roadSocket ? roadSocket.reach : 2.25f, hits, out float distance) && distance < nearest)
                { best = index; nearest = distance; }
            }
            return best;
        }

        void CacheBoltRestPoses()
        {
            if (boltRestPosesCached) return;
            for (int i = 0; i < 4; i++)
            {
                if (boltVisuals == null || i >= boltVisuals.Length || !boltVisuals[i]) continue;
                Transform bolt = boltVisuals[i].transform;
                boltTransforms[i] = bolt;
                boltPositions[i] = bolt.localPosition;
                boltRotations[i] = bolt.localRotation;
            }
            boltRestPosesCached = true;
        }

        void RestoreBoltRestPoses()
        {
            for (int i = 0; i < 4; i++)
                if (boltTransforms[i])
                    boltTransforms[i].SetLocalPositionAndRotation(boltPositions[i], boltRotations[i]);
        }

        void AnimateActiveBolt()
        {
            if (!FastenerBusy || ActiveBoltIndex < 0 || ActiveBoltIndex >= 4) return;
            Transform bolt = boltTransforms[ActiveBoltIndex];
            if (!bolt) return;
            float progress = ActiveBoltProgress;
            float travel = Mathf.SmoothStep(0f, 1f, progress);
            Vector3 outward = vehicle ? vehicle.transform.right : bolt.right;
            Vector3 localTravel = bolt.parent ? bolt.parent.InverseTransformVector(outward * .045f) : outward * .045f;
            bolt.localPosition = boltPositions[ActiveBoltIndex] + localTravel * (fastenerTightening ? 1f - travel : travel);
            bolt.localRotation = boltRotations[ActiveBoltIndex]
                * Quaternion.AngleAxis((fastenerTightening ? -720f : 720f) * progress, Vector3.right);
        }

        void PositionRemovedHardwareTray()
        {
            if (frozenHardwareRoot) return;
            Transform tray = removedCapVisual ? removedCapVisual.transform.parent : null;
            if (!vehicle || !tray || tray == vehicle.transform || tray == transform
                || tray == vehicle.frontRightVisual) return;
            Vector3 wanted = vehicle.transform.TransformPoint(new Vector3(1.05f, 0f, 1.15f));
            int count = Physics.RaycastNonAlloc(wanted + Vector3.up * .6f, Vector3.down,
                hits, 2f, ~0, QueryTriggerInteraction.Ignore);
            if (count == hits.Length) return;
            float nearest = float.PositiveInfinity;
            RaycastHit groundHit = default;
            for (int i = 0; i < count; i++)
            {
                Collider shape = hits[i].collider;
                if (!shape || shape.transform.IsChildOf(vehicle.transform)
                    || shape.GetComponentInParent<PlayerObjectInteraction>()
                    || shape.GetComponentInParent<VehicleWheelTool>()
                    || shape.GetComponentInParent<VehicleWheelItem>()
                    || shape.transform.IsChildOf(tray) || hits[i].distance >= nearest) continue;
                nearest = hits[i].distance;
                groundHit = hits[i];
            }
            if (float.IsPositiveInfinity(nearest)) return;
            Vector3 normal = groundHit.normal.normalized;
            Vector3 forward = Vector3.ProjectOnPlane(vehicle.transform.forward, normal);
            if (forward.sqrMagnitude < .001f) return;
            // Only the separate visual tray moves; the car and its physical support stay authoritative.
            tray.SetPositionAndRotation(groundHit.point + normal * .015f,
                Quaternion.LookRotation(forward.normalized, normal));
            hardwareParent = tray.parent;
            hardwareLocalPosition = tray.localPosition;
            hardwareLocalRotation = tray.localRotation;
            hardwareLocalScale = tray.localScale;
            tray.SetParent(null, true);
            frozenHardwareRoot = tray;
        }

        void ReleaseHardwareRoot()
        {
            if (!frozenHardwareRoot) return;
            frozenHardwareRoot.SetParent(hardwareParent, false);
            frozenHardwareRoot.SetLocalPositionAndRotation(hardwareLocalPosition, hardwareLocalRotation);
            frozenHardwareRoot.localScale = hardwareLocalScale;
            frozenHardwareRoot = null;
        }

        void UpdateJackHold()
        {
            if (!jackLift || !jackLift.AcceptsRaiseHold) return;
            var owner = vehicle ? vehicle.occupantSystem : null;
            bool down = HorrorGame.Online.OnlineAuthority.ReadActionHeld(jackOperator, owner ? owner.aimInteractionKey : Key.E);
            if (!down) jackRaiseInputArmed = true;
            Camera camera = jackOperator && HorrorGame.Online.OnlineAuthority.IsRemoteActor(jackOperator)
                ? jackOperator.view : owner && owner.interactionCamera ? owner.interactionCamera : jackOperator ? jackOperator.view : null;
            bool valid = jackRaiseInputArmed && down && jackOperator && !jackOperator.HeldObject
                && !jackOperator.VehiclePocketed && (HorrorGame.Online.OnlineAuthority.IsRemoteActor(jackOperator) || Cursor.lockState == CursorLockMode.Locked)
                && camera && string.IsNullOrEmpty(GetRaiseBlockReason()) && CanAimServiceSide(camera)
                && AimTarget(camera, jackOperator, jackTargetCollider, coarseVehicleHull,
                    JackTool ? JackTool.transform : null, 2.25f, hits, out _);
            if (valid && jackLift.Phase == VehicleJackLift.LiftPhase.Placed) valid = jackLift.BeginRaise();
            jackLift.SetRaiseHeld(valid);
        }

        string PlacementReason()
        {
            if (vehicle && vehicle.SpeedKph > .35f) return "Detené el auto para colocar el gato";
            if (vehicle && vehicle.occupantSystem && vehicle.occupantSystem.HasAnyOccupants)
                return "Todos tienen que bajar del auto antes de cambiar la rueda";
            return string.Empty;
        }

        public string GetRaiseBlockReason()
        {
            string stopped = StoppedServiceReason();
            if (!string.IsNullOrEmpty(stopped)) return stopped;
            var cabin = vehicle ? vehicle.occupantSystem : null;
            if (cabin && !cabin.AllCabinDoorsClosed)
                return "Cerrá las cuatro puertas antes de levantar el auto";
            return string.Empty;
        }

        void Resolve()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!coarseVehicleHull && vehicle) coarseVehicleHull = vehicle.GetComponent<BoxCollider>();
            if (!jackLift) jackLift = GetComponent<VehicleJackLift>();
        }

        public bool TryGetContext(Camera camera, PlayerObjectInteraction player, out string prompt)
        {
            Resolve();
            return FindFocus(camera, player, out _, out _, out prompt);
        }

        public bool TryInteract(Camera camera, PlayerObjectInteraction player)
        {
            Resolve();
            if (!isActiveAndEnabled) return false;
            if (lastConsumedFrame != Time.frameCount)
            {
                lastConsumedFrame = Time.frameCount;
                frameConsumers.Clear();
            }
            if (frameConsumers.Contains(player)) return true;
            // The existing dispatcher still owns E. Repeated presses cannot drop the wrench mid-job.
            // A different actor can still use unrelated targets while the operator works.
            if (FastenerBusy && player == fastenerPlayer) { frameConsumers.Add(player); return true; }
            if (!FindFocus(camera, player, out Focus focus, out int bolt, out _)) return false;
            frameConsumers.Add(player);
            // Only an aimed service action is consumed; trunk doors and unrelated E actions remain available.
            if (JackMotionBusy) return true;
            switch (focus)
            {
                case Focus.JackDock: jackDock.TryInteract(camera, player, coarseVehicleHull); break;
                case Focus.WrenchDock: wrenchDock.TryInteract(camera, player, coarseVehicleHull); break;
                case Focus.WrenchRest: wrenchRest.TryInteract(camera, player, coarseVehicleHull); break;
                case Focus.Jack: InteractJack(player); break;
                case Focus.Fasteners: BeginFasteners(camera, player, bolt); break;
                case Focus.Road: roadSocket.TryInteract(camera, player, coarseVehicleHull); break;
                case Focus.Spare: spareSocket.TryInteract(camera, player, coarseVehicleHull); break;
                case Focus.WheelRest: wheelRest.TryInteract(camera, player, coarseVehicleHull); break;
                case Focus.RearWheelRest: rearWheelRest.TryInteract(camera, player, coarseVehicleHull); break;
            }
            RefreshHardware();
            return true;
        }

        bool FindFocus(Camera camera, PlayerObjectInteraction player, out Focus focus, out int bolt, out string prompt)
        {
            focus = Focus.None;
            bolt = -1;
            FocusedBoltIndex = -1;
            prompt = string.Empty;
            if (!isActiveAndEnabled || !camera || !player || player.VehiclePocketed
                || PlayerSeated(player)) return false;
            if (FastenerBusy && player == fastenerPlayer)
            { focus = Focus.Fasteners; bolt = FocusedBoltIndex = ActiveBoltIndex; prompt = FastenerProgressLabel; return true; }
            float nearest = float.PositiveInfinity;
            if (jackDock && jackDock.TryGetContext(camera, player, coarseVehicleHull, out string dockPrompt)
                && TargetDistance(camera, jackDock.socketTarget, out float dockDistance))
            { nearest = dockDistance; focus = Focus.JackDock; prompt = dockPrompt; }
            if (wrenchDock && wrenchDock.TryGetContext(camera, player, coarseVehicleHull, out dockPrompt)
                && TargetDistance(camera, wrenchDock.socketTarget, out dockDistance) && dockDistance < nearest)
            { nearest = dockDistance; focus = Focus.WrenchDock; prompt = dockPrompt; }
            if (wrenchRest && wrenchRest.TryGetContext(camera, player, coarseVehicleHull, out dockPrompt)
                && TargetDistance(camera, wrenchRest.socketTarget, out dockDistance) && dockDistance < nearest)
            { nearest = dockDistance; focus = Focus.WrenchRest; prompt = dockPrompt; }
            if (wheelRest && wheelRest.TryGetContext(camera, player, coarseVehicleHull, out dockPrompt)
                && TargetDistance(camera, wheelRest.socketTarget, out dockDistance) && dockDistance < nearest)
            { nearest = dockDistance; focus = Focus.WheelRest; prompt = dockPrompt; }
            if (rearWheelRest && rearWheelRest != wheelRest
                && rearWheelRest.TryGetContext(camera, player, coarseVehicleHull, out dockPrompt)
                && TargetDistance(camera, rearWheelRest.socketTarget, out dockDistance) && dockDistance < nearest)
            { nearest = dockDistance; focus = Focus.RearWheelRest; prompt = dockPrompt; }
            var held = HeldTool(player);
            if (requireToolWorkflow && CanAimServiceSide(camera)
                && (JackDeployed || (held && held.kind == VehicleWheelTool.ToolKind.Jack))
                && AimTarget(camera, player, jackTargetCollider, coarseVehicleHull,
                    JackTool ? JackTool.transform : null, 2.25f, hits, out float jackDistance)
                && jackDistance < nearest)
            { focus = Focus.Jack; prompt = JackPrompt(player); }
            if (focus != Focus.None)
            {
                if (JackMotionBusy) prompt = JackMotionLabel;
                return true;
            }

            if (requireToolWorkflow && roadSocket && roadSocket.InstalledWheel && !CleanupRequired)
            {
                bolt = FindAimedBolt(camera, player);
                if (bolt >= 0)
                {
                    FocusedBoltIndex = bolt;
                    focus = Focus.Fasteners;
                    prompt = FastenersPrompt(player, bolt);
                    return true;
                }
            }

            // The broad wheel face explains the next step; it never starts a random bolt.
            if (roadSocket && roadSocket.TryGetContext(camera, player, coarseVehicleHull, out prompt))
            {
                focus = Focus.Road;
                if (requireToolWorkflow && roadSocket.InstalledWheel)
                {
                    if (Reinstalling ? !AllBoltsSecured : SecuredBoltMask != 0)
                    { focus = Focus.Fasteners; prompt = FastenersPrompt(player, -1); }
                }
                return true;
            }
            if (spareSocket && spareSocket.TryGetContext(camera, player, coarseVehicleHull, out prompt))
            { focus = Focus.Spare; return true; }
            return false;
        }

        static bool TargetDistance(Camera camera, Collider target, out float distance)
        {
            distance = 0f;
            if (!target || !target.Raycast(new Ray(camera.transform.position, camera.transform.forward), out var hit, 3f))
                return false;
            distance = hit.distance;
            return true;
        }

        bool CanAimServiceSide(Camera camera)
        {
            return !vehicle || !roadSocket || !roadSocket.mountPoint
                || Vector3.Dot(camera.transform.position - roadSocket.mountPoint.position, vehicle.transform.right) >= -.07f;
        }

        string StoppedServiceReason()
        {
            // A supported kinematic lift has a measured vertical velocity from
            // MovePosition. It is the jack's motion, not a car driving away.
            bool supportedMotion = jackLift && jackLift.Active && vehicle && vehicle.body && vehicle.body.isKinematic;
            if (vehicle && vehicle.SpeedKph > .35f && !supportedMotion) return "Detené el auto para cambiar la rueda";
            if (vehicle && !vehicle.handbrakeEngaged) return "Poné el freno de mano para cambiar la rueda";
            if (vehicle && vehicle.occupantSystem && vehicle.occupantSystem.HasAnyOccupants)
                return "Todos tienen que bajar del auto antes de cambiar la rueda";
            if (vehicle && vehicle.engineRunning) return "Apagá el motor para cambiar la rueda";
            var dashboard = vehicle ? vehicle.GetComponent<Peugeot504DashboardControls>() : null;
            if (dashboard && dashboard.HeadlightsOn) return "Apagá las luces del auto para cambiar la rueda";
            return string.Empty;
        }

        public string GetCabinAccessBlockReason(PlayerObjectInteraction player)
        {
            if (player && player.HeldObject
                && (player.HeldObject.GetComponent<VehicleWheelItem>()
                    || player.HeldObject.GetComponent<VehicleWheelTool>()))
                return "Dejá lo que llevás antes de abrir la puerta o subir al auto";
            return CabinServiceLocked ? "Terminá el cambio y bajá el auto antes de usar las puertas" : string.Empty;
        }

        public System.Collections.Generic.IEnumerable<VehicleWheelSocket> GroundWheelRests
        {
            get
            {
                if (wheelRest) yield return wheelRest;
                if (rearWheelRest && rearWheelRest != wheelRest) yield return rearWheelRest;
            }
        }

        VehicleWheelTool HeldTool(PlayerObjectInteraction player)
            => player && player.HeldObject ? player.HeldObject.GetComponent<VehicleWheelTool>() : null;

        string JackPrompt(PlayerObjectInteraction player)
        {
            if (JackMotionBusy) return JackMotionLabel;
            string blocked = JackDeployed ? StoppedServiceReason() : PlacementReason();
            if (!string.IsNullOrEmpty(blocked)) return blocked;
            if (JackDeployed)
            {
                if (jackLift && jackLift.Phase == VehicleJackLift.LiftPhase.Placed)
                {
                    string raiseReason = GetRaiseBlockReason();
                    if (!string.IsNullOrEmpty(raiseReason)) return raiseReason;
                    if (!string.IsNullOrEmpty(jackLift.PlacementBlockReason)) return jackLift.PlacementBlockReason;
                    return "Mantené E para levantar el auto";
                }
                if (MissingRoadWheel) return "Colocá la rueda antes de retirar el gato";
                if (!AllBoltsSecured) return "Ajustá los cuatro tornillos antes de retirar el gato";
                return player.HeldObject ? "Dejá lo que llevás para retirar el gato"
                    : jackLift && jackLift.Raised ? "E  -  Bajar el auto y retirar el gato" : "E  -  Retirar gato";
            }
            if (!CanPlaceJack) return "Guardá el gato en el baúl";
            var tool = HeldTool(player);
            if (tool && tool.kind == VehicleWheelTool.ToolKind.Jack && jackLift
                && !string.IsNullOrEmpty(jackLift.PlacementBlockReason)) return jackLift.PlacementBlockReason;
            return tool && tool.kind == VehicleWheelTool.ToolKind.Jack
                ? "E  -  Colocar gato" : "Traé el gato del baúl";
        }

        void InteractJack(PlayerObjectInteraction player)
        {
            if (FastenerBusy || JackMotionBusy
                || !string.IsNullOrEmpty(JackDeployed ? StoppedServiceReason() : PlacementReason())) return;
            if (JackDeployed)
            {
                if (jackLift && jackLift.Phase == VehicleJackLift.LiftPhase.Placed) return;
                if (MissingRoadWheel || !AllBoltsSecured || player.HeldObject) return;
                if (jackLift && jackLift.Raised)
                {
                    if (jackLift.BeginLower()) jackPickupRequester = player;
                    return;
                }
                TryCompleteJackPickup(player);
                return;
            }
            if (!CanPlaceJack) return;
            var held = HeldTool(player);
            if (!held || held.kind != VehicleWheelTool.ToolKind.Jack || held.IsMounted || !jackMount) return;
            if (!PositionJackMount()) return;
            if (jackLift && !jackLift.PrepareRaise(jackMount.position, jackMount.rotation, false, false)) return;
            if (player.DetachHeldObject() != held.Grabbable) return;
            AttachJack(held);
            if (vehicle)
            {
                vehicle.StopEngine();
                vehicle.SetHandbrake(true);
                vehicle.GetComponent<Peugeot504DashboardControls>()?.SetHeadlights(false);
            }
            jackOperator = player;
            jackRaiseInputArmed = false;
            var stability = vehicle ? vehicle.GetComponent<Peugeot504ParkedStability>() : null;
            if (stability) stability.ForceEvaluateForQA();
            if (jackLift && !jackLift.PlacePrepared())
            {
                // Failed authorization cannot leave an invisible lock or strand the tool.
                TryCompleteJackPickup(player);
            }
        }

        bool TryCompleteJackPickup(PlayerObjectInteraction player)
        {
            if (!JackTool || !player || player.HeldObject || player.VehiclePocketed
                || PlayerSeated(player)
                || (jackLift && jackLift.Active && jackLift.Phase != VehicleJackLift.LiftPhase.GroundedAwaitPickup)) return false;
            Camera camera = player.view;
            // The support descends while the player waits. Pickup uses the existing reach/LOS
            // check, rather than requiring a stationary crosshair to track that moving target.
            if (!camera || Vector3.Distance(camera.transform.position, JackTool.Grabbable.GripTransform.position)
                > Mathf.Min(2.25f, player.pickupReach)) return false;
            var tool = JackTool;
            tool.transform.SetParent(null, true);
            tool.transform.localScale = Vector3.one;
            tool.SetMounted(null);
            Physics.SyncTransforms();
            if (!player.TryPickupFromSocket(tool.Grabbable, coarseVehicleHull))
            { AttachJack(tool); return false; }
            JackTool = null;
            jackOperator = null;
            jackRaiseInputArmed = false;
            jackPickupRequester = null;
            if (jackLift) jackLift.CompletePickup();
            if (AllBoltsSecured) CapRemoved = false;
            var parked = vehicle ? vehicle.GetComponent<Peugeot504ParkedStability>() : null;
            if (!jackLift && parked && parked.SuspensionSettlePending) parked.RequestSuspensionSettle(.8f);
            RefreshHardware();
            return true;
        }

        void AttachJack(VehicleWheelTool tool)
        {
            JackTool = tool;
            if (!serviceJackTool) serviceJackTool = tool;
            // The cap is automatic, so each of the four fasteners is visible before aiming.
            if (!CleanupRequired) CapRemoved = true;
            tool.SetMounted(null, this);
            // A world frame avoids shear from the car's nonuniform width scale.
            tool.transform.SetParent(jackLift ? null : jackMount, false);
            if (jackLift && jackLift.TryGetPreparedGroundPose(out Vector3 foot, out Quaternion rotation))
                tool.transform.SetPositionAndRotation(foot, rotation);
            else tool.transform.SetLocalPositionAndRotation(Vector3.zero, Quaternion.identity);
            tool.transform.localScale = Vector3.one;
            Physics.SyncTransforms();
        }

        bool PositionJackMount()
        {
            if (jackLift && jackLift.Active && jackMount)
            {
                jackMount.SetPositionAndRotation(jackLift.GroundFoot, jackLift.GroundRotation);
                Vector3 parentScale = jackMount.parent ? jackMount.parent.lossyScale : Vector3.one;
                jackMount.localScale = new Vector3(1f / Mathf.Max(.001f, Mathf.Abs(parentScale.x)),
                    1f / Mathf.Max(.001f, Mathf.Abs(parentScale.y)),
                    1f / Mathf.Max(.001f, Mathf.Abs(parentScale.z)));
                if (JackTool)
                {
                    JackTool.transform.SetPositionAndRotation(jackLift.GroundFoot, jackLift.GroundRotation);
                    JackTool.transform.localScale = Vector3.one;
                }
                return true;
            }
            if (!jackMount || !vehicle || jackMount == vehicle.transform || jackMount == vehicle.frontRightVisual
                || !TryGetJackPlacementPose(out Vector3 foot, out Quaternion rotation, out float height)) return false;
            jackMount.SetPositionAndRotation(foot, rotation);
            Vector3 scale = jackMount.parent ? jackMount.parent.lossyScale : Vector3.one;
            jackMount.localScale = new Vector3(1f / Mathf.Max(.001f, Mathf.Abs(scale.x)),
                (jackLift ? 1f : height / .28f) / Mathf.Max(.001f, Mathf.Abs(scale.y)),
                1f / Mathf.Max(.001f, Mathf.Abs(scale.z)));
            return true;
        }

        public bool TryGetJackPlacementPose(out Vector3 foot, out Quaternion rotation, out float height)
        {
            foot = Vector3.zero;
            rotation = Quaternion.identity;
            height = 0f;
            if (!vehicle || !jackSupportPoint) return false;
            Vector3 top = jackSupportPoint.position;
            int count = Physics.RaycastNonAlloc(top + Vector3.up * .15f, Vector3.down,
                hits, 2f, ~0, QueryTriggerInteraction.Ignore);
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
            Vector3 normal = jackLift ? Vector3.up : ground.normal.normalized;
            Vector3 forward = Vector3.ProjectOnPlane(jackLift ? vehicle.transform.right : vehicle.transform.forward, normal);
            if (forward.sqrMagnitude < .001f) return false;
            foot = ground.point;
            rotation = Quaternion.LookRotation(forward.normalized, normal);
            height = Mathf.Clamp(Vector3.Dot(top - foot, normal), .10f, .60f);
            return true;
        }

        string FastenersPrompt(PlayerObjectInteraction player, int index)
        {
            if (JackMotionBusy) return JackMotionLabel;
            string blocked = StoppedServiceReason();
            if (!string.IsNullOrEmpty(blocked)) return blocked;
            if (!JackDeployed) return "Colocá el gato antes de quitar los tornillos";
            if (jackLift && !jackLift.Raised) return "Levantá el auto con el gato antes de quitar los tornillos";
            if (MissingRoadWheel) return "Colocá la rueda antes de ajustar los tornillos";
            var held = HeldTool(player);
            if (!held || held.kind != VehicleWheelTool.ToolKind.Wrench)
                return wrenchRest && wrenchRest.InstalledTool
                    ? "Agarrá la llave apoyada junto a la rueda" : "Necesitás la llave de rueda del baúl";
            if (index < 0) return "Apuntá a uno de los cuatro tornillos";
            bool secured = (SecuredBoltMask & (1 << index)) != 0;
            if (secured == Reinstalling)
                return Reinstalling ? "Este tornillo ya está ajustado" : "Este tornillo ya está quitado";
            return (Reinstalling ? "E  -  Ajustar tornillo " : "E  -  Quitar tornillo ") + (index + 1) + "/4";
        }

        void BeginFasteners(Camera camera, PlayerObjectInteraction player, int index)
        {
            if (FastenerBusy || !string.IsNullOrEmpty(StoppedServiceReason())
                || !JackDeployed || (jackLift && !jackLift.Raised)
                || MissingRoadWheel || CleanupRequired || index < 0 || index > 3) return;
            var held = HeldTool(player);
            if (!held || held.kind != VehicleWheelTool.ToolKind.Wrench) return;
            if (Reinstalling ? AllBoltsSecured : SecuredBoltMask == 0) return;
            if (((SecuredBoltMask & (1 << index)) != 0) == Reinstalling) return;
            if (FindAimedBolt(camera, player) != index) return;
            fastenerCamera = camera;
            fastenerPlayer = player;
            fastenerWrench = held;
            if (!serviceWrenchTool) serviceWrenchTool = held;
            fastenerTightening = Reinstalling;
            fastenerElapsed = 0f;
            CacheBoltRestPoses();
            ActiveBoltIndex = index;
            if (ActiveBoltIndex < 0) return;
            CapRemoved = true;
            FastenerBusy = true;
        }

        public string GetWheelActionBlockReason(bool removing)
        {
            if (!requireToolWorkflow) return string.Empty;
            string stopped = StoppedServiceReason();
            if (!string.IsNullOrEmpty(stopped)) return stopped;
            if (JackMotionBusy) return JackMotionLabel;
            if (FastenerBusy) return FastenerProgressLabel;
            if (CleanupRequired) return "El cambio terminó: guardá las herramientas y la rueda vieja en el baúl";
            if (!JackDeployed) return "Colocá el gato antes de cambiar la rueda";
            if (jackLift && !jackLift.Raised) return "Levantá el auto con el gato antes de cambiar la rueda";
            if (removing && SecuredBoltMask != 0) return "Quitá los cuatro tornillos primero";
            return string.Empty;
        }

        public string GetSocketActionBlockReason(VehicleWheelSocket socket, VehicleWheelItem carried, bool removing)
        {
            if (!requireToolWorkflow || !socket) return string.Empty;
            string stopped = StoppedServiceReason();
            if (!string.IsNullOrEmpty(stopped)) return stopped;
            if (JackMotionBusy) return JackMotionLabel;
            if (FastenerBusy) return FastenerProgressLabel;
            if (socket.kind == VehicleWheelSocket.SocketKind.FrontRight)
            {
                string blocked = GetWheelActionBlockReason(removing);
                if (!string.IsNullOrEmpty(blocked)) return blocked;
                if (!removing)
                {
                    if (!RemovedWheelWasRested) return "Apoyá la rueda vieja en un lugar marcado junto al auto o detrás del baúl";
                    if (carried && carried == RemovedWheel) return "Traé la rueda de repuesto del baúl";
                }
                return string.Empty;
            }
            if (socket.kind == VehicleWheelSocket.SocketKind.Trunk)
            {
                if (removing)
                {
                    if (CleanupRequired) return "La rueda vieja ya está guardada";
                    if (!RemovedWheelWasRested || !MissingRoadWheel)
                        return "Primero quitá la rueda pinchada y apoyala en el lugar marcado";
                }
                else
                {
                    if (!CleanupRequired) return "Terminá de ajustar la rueda nueva antes de guardar la vieja";
                    if (carried && carried != RemovedWheel) return "Este lugar es para la rueda que sacaste";
                }
                return string.Empty;
            }
            if (socket.kind == VehicleWheelSocket.SocketKind.GroundRest)
            {
                if (socket != wheelRest && socket != rearWheelRest)
                    return "Usá uno de los dos apoyos marcados para la rueda vieja";
                if (removing)
                    return CleanupRequired ? string.Empty : "Primero colocá la rueda nueva y ajustá sus cuatro tornillos";
                if (CleanupRequired) return "Guardá la rueda vieja directamente en el baúl";
                if (RemovedWheelWasRested) return "La rueda vieja ya fue apoyada";
                if ((wheelRest && wheelRest != socket && wheelRest.InstalledWheel)
                    || (rearWheelRest && rearWheelRest != socket && rearWheelRest.InstalledWheel))
                    return "La rueda vieja ya está apoyada en el otro lugar marcado";
                if (!RemovedWheel || carried != RemovedWheel) return "Este lugar es sólo para la rueda que sacaste";
                return string.Empty;
            }
            return string.Empty;
        }

        public string GetDriveBlockReason()
        {
            if (JackMotionBusy) return JackMotionLabel;
            if (MissingRoadWheel) return "Falta colocar la rueda delantera derecha";
            if (requireToolWorkflow && !AllBoltsSecured) return "Falta ajustar los cuatro tornillos de la rueda";
            if (requireToolWorkflow && JackDeployed) return "Retirá el gato antes de conducir";
            if (requireToolWorkflow && wrenchRest && wrenchRest.InstalledTool) return "Guardá la llave de rueda en el baúl";
            if (requireToolWorkflow)
            {
                VehicleWheelTool jack = serviceJackTool ? serviceJackTool : jackDock ? jackDock.initialTool : null;
                VehicleWheelTool wrench = serviceWrenchTool ? serviceWrenchTool : wrenchDock ? wrenchDock.initialTool : null;
                if (jack && (!jackDock || jackDock.InstalledTool != jack)) return "Guardá el gato en el baúl";
                if (wrench && (!wrenchDock || wrenchDock.InstalledTool != wrench)) return "Guardá la llave de rueda en el baúl";
                if (RemovedWheel && (!CleanupRequired || !spareSocket || spareSocket.InstalledWheel != RemovedWheel))
                    return "Guardá la rueda vieja en el baúl antes de conducir";
            }
            return string.Empty;
        }

        public void NotifyRoadWheelRemoved(VehicleWheelItem item = null)
        {
            if (!requireToolWorkflow) return;
            if (item && !RemovedWheel) RemovedWheel = item;
            Reinstalling = true;
            RefreshHardware();
        }

        public void NotifyRemovedWheelRested(VehicleWheelItem item)
        {
            if (item && item == RemovedWheel && !CleanupRequired
                && item.MountedSocket && (item.MountedSocket == wheelRest || item.MountedSocket == rearWheelRest))
                RemovedWheelWasRested = true;
        }

        public void NotifyRoadWheelMounted()
        {
            if (!requireToolWorkflow) return;
            Reinstalling = true;
            SecuredBoltMask = 0;
            RefreshHardware();
        }

        bool PlayerSeated(PlayerObjectInteraction player)
        {
            var seats = vehicle ? vehicle.occupantSystem : null;
            if (!player || !seats) return false;
            for (int i = 0; i < 4; i++)
            {
                Transform occupant = seats.GetOccupant(i);
                if (occupant && (occupant == player.transform || player.transform.IsChildOf(occupant))) return true;
            }
            return false;
        }

        public VehicleWheelTool OnlineServiceJack => serviceJackTool;
        public VehicleWheelTool OnlineServiceWrench => serviceWrenchTool;
        public bool OnlineFastenerTightening => fastenerTightening;
        public void ApplyOnlineReplica(VehicleWheelTool jack, VehicleWheelTool rememberedJack, VehicleWheelTool rememberedWrench,
            bool capRemoved, int securedMask, bool reinstalling, VehicleWheelItem removedWheel, bool wasRested,
            bool cleanup, bool fastenerBusy, int bolt, float fastenerProgress, bool tightening)
        {
            JackTool = jack; serviceJackTool = rememberedJack; serviceWrenchTool = rememberedWrench;
            CapRemoved = capRemoved; SecuredBoltMask = securedMask & 15; Reinstalling = reinstalling;
            RemovedWheel = removedWheel; RemovedWheelWasRested = wasRested; CleanupRequired = cleanup;
            FastenerBusy = fastenerBusy; ActiveBoltIndex = fastenerBusy ? Mathf.Clamp(bolt, 0, 3) : -1;
            fastenerElapsed = Mathf.Clamp01(fastenerProgress) * SecondsPerBolt; fastenerTightening = tightening;
            var localPlayer = HorrorGame.Online.OnlineAuthority.LocalPlayer
                ? HorrorGame.Online.OnlineAuthority.LocalPlayer.GetComponent<PlayerObjectInteraction>() : null;
            bool localOperator = fastenerBusy && localPlayer && rememberedWrench && rememberedWrench.Grabbable
                && rememberedWrench.Grabbable.Owner == localPlayer;
            fastenerCamera = localOperator ? localPlayer.view : null;
            fastenerPlayer = localOperator ? localPlayer : null;
            fastenerWrench = localOperator ? rememberedWrench : null;
            CacheBoltRestPoses(); RestoreBoltRestPoses(); RefreshHardware(); AnimateActiveBolt();
        }

        void RefreshHardware()
        {
            if (!JackDeployed && !CapRemoved && AllBoltsSecured) ReleaseHardwareRoot();
            if (jackSupportRenderer) jackSupportRenderer.enabled = JackDeployed;
            // The old opaque tray was mistaken for a stray black panel. Loose hardware is enough.
            Transform hardwareRoot = removedCapVisual ? removedCapVisual.transform.parent : null;
            Transform trayBase = hardwareRoot ? hardwareRoot.Find("Tray") : null;
            if (trayBase && trayBase != removedCapVisual.transform)
            {
                Renderer trayRenderer = trayBase.GetComponent<Renderer>();
                if (trayRenderer) trayRenderer.enabled = false;
            }
            bool wheelPresent = !MissingRoadWheel;
            if (capVisual) capVisual.SetActive(wheelPresent && !CapRemoved);
            if (removedCapVisual) removedCapVisual.SetActive(CapRemoved);
            for (int i = 0; i < 4; i++)
            {
                bool secured = (SecuredBoltMask & (1 << i)) != 0;
                bool working = FastenerBusy && ActiveBoltIndex == i;
                if (boltVisuals != null && i < boltVisuals.Length && boltVisuals[i])
                    boltVisuals[i].SetActive(wheelPresent && (secured || working));
                if (removedBoltVisuals != null && i < removedBoltVisuals.Length && removedBoltVisuals[i])
                    removedBoltVisuals[i].SetActive(!secured && !working);
            }
        }

        internal static bool AimTarget(Camera camera, PlayerObjectInteraction player,
            Collider target, Collider coarseHull, Transform ownedObject, float reach,
            RaycastHit[] buffer, out float distance)
        {
            distance = 0f;
            if (!camera || !player || player.VehiclePocketed || !target || !target.enabled) return false;
            Ray ray = new Ray(camera.transform.position, camera.transform.forward);
            if (!target.Raycast(ray, out var targetHit, Mathf.Min(reach, player.pickupReach))) return false;
            distance = targetHit.distance;
            int count = Physics.RaycastNonAlloc(ray, buffer, distance + .002f,
                player.interactionMask, QueryTriggerInteraction.Collide);
            if (count == buffer.Length) return false;
            Array.Sort(buffer, 0, count, HitComparer.Instance);
            for (int i = 0; i < count; i++)
            {
                Collider c = buffer[i].collider;
                if (!c || c == target || c == coarseHull || c.isTrigger) continue;
                if (c.transform.IsChildOf(player.transform.root)) continue;
                if (player.HeldObject && c.transform.IsChildOf(player.HeldObject.transform)) continue;
                if (ownedObject && c.transform.IsChildOf(ownedObject)) continue;
                if (buffer[i].distance < distance - .004f) return false;
            }
            return true;
        }

        sealed class HitComparer : System.Collections.Generic.IComparer<RaycastHit>
        {
            public static readonly HitComparer Instance = new HitComparer();
            public int Compare(RaycastHit a, RaycastHit b) => a.distance.CompareTo(b.distance);
        }
    }
}
