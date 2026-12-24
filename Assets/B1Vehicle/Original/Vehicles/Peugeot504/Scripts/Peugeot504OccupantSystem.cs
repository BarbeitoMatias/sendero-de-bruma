using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.Rendering;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(800)]
    public sealed class Peugeot504OccupantSystem : MonoBehaviour
    {
        [Header("Vehicle")]
        public Peugeot504VehicleController vehicle;
        public Peugeot504TrunkController trunk;
        public Peugeot504HoodController hood;
        public VehicleBatterySocket batterySocket;
        public VehicleWheelService wheelService;
        public Peugeot504DriverPose driverPose;
        public Peugeot504Stereo stereo;
        public Peugeot504DashboardControls dashboardControls;
        public Peugeot504Horn horn;
        public Peugeot504ManualWindows manualWindows;
        public Peugeot504SunVisors sunVisors;

        [Header("Seat targets")]
        public Transform driverSeat;
        public Transform passengerFrontSeat;
        public Transform passengerRearLeftSeat;
        public Transform passengerRearRightSeat;

        [Header("Entry / exit points")]
        public Transform entryFrontLeft;
        public Transform entryFrontRight;
        public Transform entryRearLeft;
        public Transform entryRearRight;

        [Header("Doors")]
        public Peugeot504DoorController doorFrontLeft;
        public Peugeot504DoorController doorFrontRight;
        public Peugeot504DoorController doorRearLeft;
        public Peugeot504DoorController doorRearRight;

        [Header("Interaction")]
        [Tooltip("Maximum distance from an EntryExit point to use that door.")]
        public float interactionDistance = 2.8f;
        [Tooltip("Legacy field kept for serialized compatibility. Standalone exit is disabled.")]
        public Key vehicleInteractionKey = Key.None;
        [Tooltip("Aim at a door or seat and press this key.")]
        public Key aimInteractionKey = Key.E;
        [Min(0.5f)] public float aimInteractionDistance = 3.2f;
        [Tooltip("Maximum distance to toggle the trunk while standing outside.")]
        [Min(0.5f)] public float doorToggleDistance = 1.6f;
        [Tooltip("Maximum flat distance to the moving door panel while standing outside.")]
        [Min(0.5f)] public float doorPanelInteractionDistance = 2f;
        [Tooltip("Maximum flat distance to the moving trunk lid for aimed opening/closing.")]
        [Min(.5f)] public float trunkLidInteractionDistance = 2.2f;
        public bool mouseClickInteracts = false;
        public Camera interactionCamera;
        public bool showInteractionPrompt = true;
        public Vector3 seatedCameraLocalPosition = new Vector3(0f, 0.76f, -0.13f);
        [Range(45f, 100f)] public float seatedCameraFieldOfView = 68f;
        [Tooltip("Keep the driver's horizon upright during vehicle roll. Mouse look still follows the car heading.")]
        public bool stabilizeDriverHorizon = true;
        public float seatedLookYawLimit = 105f;
        public float seatedLookPitchLimit = 65f;

        [Header("Seated character")]
        [Min(.1f)] public float enterTransitionDuration = 1.35f;
        [Min(.1f)] public float exitTransitionDuration = 1.50f;
        [Tooltip("Retains the original sit/stand clip transitions. Disabled uses a short smooth seat transfer.")]
        public bool useLegacySeatTransitions = false;
        [Tooltip("Transfers immediately to the approved seat/exit pose. Disable to recover smooth or legacy transitions.")]
        public bool instantSeatTransfers = true;
        [Range(.25f, .8f)] public float simpleSeatTransitionDuration = .48f;
        public float seatedEyeForwardOffset = .10f;
        public float seatedEyeVerticalOffset = .16f;
        [Tooltip("Eye position in metres relative to the seat root, independent of head look/IK.")]
        public Vector3 stableEyeFromSeat = new Vector3(0f, 1.16f, .16f);
        public string seatedAnimatorName = "Player_Visual_UrbanMan";
        public string sitStateName = "VehicleSitDown";
        public string standStateName = "VehicleStandUp";

        readonly Transform[] occupants = new Transform[4];
        readonly RaycastHit[] interactionHits = new RaycastHit[32];
        readonly RaycastHit[] trunkAimHits = new RaycastHit[32];
        readonly Collider[] exitClearanceHits = new Collider[64];
        readonly RaycastHit[] exitCorridorHits = new RaycastHit[64];

        LakeFirstPerson localPlayer;
        CharacterController localCharacterController;
        Renderer[] localPlayerRenderers;
        bool[] localPlayerRendererStates;
        Collider[] localPlayerBodyColliders;
        bool[] localPlayerBodyColliderStates;
        Transform originalPlayerParent;
        Vector3 originalPlayerLocalScale;
        float standingRootHeightFromCar;
        Vector3 originalCameraLocalPosition;
        Quaternion originalCameraLocalRotation;
        float originalCameraFieldOfView;
        float originalCameraNearClipPlane;
        Animator seatedAnimator;
        Transform seatedHead;

        bool seatTransitionActive;
        bool seatTransitionEntering;
        bool simpleSeatTransition;
        Vector3 simpleCameraStartLocalOffset;
        float seatTransitionTime;
        Vector3 transitionStartPosition;
        Quaternion transitionStartRotation;
        Vector3 transitionEndPosition;
        Quaternion transitionEndRotation;
        int transitionSeatIndex = -1;

        int localSeatIndex = -1;
        int pendingEnterSeat = -1;
        bool pendingExit;
        bool useAimedExitPosition;
        Vector3 aimedExitPosition;
        float seatedYaw;
        float seatedPitch;
        Quaternion exitCameraStartLook;
        Quaternion entryCameraStartLook;
        bool exitLocomotionBlending;
        Vector3 transitionApproachPosition;
        int consumedInteractionFrame = -1;
        Peugeot504DoorController reservedEntryDoor;
        Peugeot504DoorController locallyRequestedDoor;
        bool requestedDoorWasBlocked;
        bool requestedDoorWasBlockedByLocalPlayer;
        float requestedDoorUntil;
        float blockedDoorNoticeUntil;
        string blockedDoorNoticeText = "Algo bloquea la puerta";
        public bool DoorBlockedNoticeVisible => Time.unscaledTime < blockedDoorNoticeUntil;

        public void RegisterLocalDoorRequest(Peugeot504DoorController door)
        {
            locallyRequestedDoor = door;
            requestedDoorWasBlocked = false;
            requestedDoorWasBlockedByLocalPlayer = false;
            requestedDoorUntil = Time.unscaledTime + 5f;
        }

        bool LocalPlayerBlocksDoor(Peugeot504DoorController door)
            => door && door.BlockingCollider && localPlayer
                && door.BlockingCollider.GetComponentInParent<LakeFirstPerson>() == localPlayer;

        void ShowDoorBlockedNotice(bool blockedByLocalPlayer = false)
        {
            blockedDoorNoticeText = blockedByLocalPlayer ? "Estás bloqueando la puerta" : "Algo bloquea la puerta";
            blockedDoorNoticeUntil = Time.unscaledTime + 1.8f;
        }

        void UpdateDoorBlockedNotice()
        {
            if (!locallyRequestedDoor || Time.unscaledTime > requestedDoorUntil) return;
            bool blocked = locallyRequestedDoor.IsBlocked;
            bool blockedByLocalPlayer = blocked && LocalPlayerBlocksDoor(locallyRequestedDoor);
            if (blocked && (!requestedDoorWasBlocked || blockedByLocalPlayer != requestedDoorWasBlockedByLocalPlayer))
                ShowDoorBlockedNotice(blockedByLocalPlayer);
            requestedDoorWasBlocked = blocked;
            requestedDoorWasBlockedByLocalPlayer = blockedByLocalPlayer;
        }

        bool ToggleLocalDoor(Peugeot504DoorController door)
        {
            if (!LocalPlayerSeated && !string.IsNullOrEmpty(GetLocalCabinDoorBlockReason(door))) return false;
            RegisterLocalDoorRequest(door);
            return Peugeot504OpeningGesture.TryToggle(this, door);
        }

        bool DoorObstacleRejectsPassage(Peugeot504DoorController door)
        {
            if (!door) return false;
            bool worldBlocksPassage = door.IsPassageBlocked;
            if (!door.IsBlocked && !worldBlocksPassage) return false;
            ShowDoorBlockedNotice(!worldBlocksPassage && LocalPlayerBlocksDoor(door));
            return true;
        }
        readonly List<Renderer> simpleViewHiddenRenderers = new List<Renderer>();
        readonly List<ShadowCastingMode> simpleViewShadowModes = new List<ShadowCastingMode>();
        float instantSettleStartedAt = -1f;
        Camera instantSettleCamera;
        Vector3 instantSettleCameraPosition;
        bool instantSettleCameraOffsetApplied;

        void OnEnable()
        {
            if (!Application.isPlaying) return;
            RenderPipelineManager.beginCameraRendering += BeforeSimpleSeatCamera;
            RenderPipelineManager.endCameraRendering += AfterSimpleSeatCamera;
        }

        void BeforeSimpleSeatCamera(ScriptableRenderContext context, Camera camera)
        {
            RestoreInstantSeatSettle();
            RestoreSimpleSeatBody();
            if (localPlayer && camera == localPlayer.eyes && instantSettleStartedAt >= 0f)
            {
                float progress = Mathf.Clamp01((Time.time - instantSettleStartedAt) / .25f);
                if (progress < 1f)
                {
                    // A tiny render-only settling motion leaves gameplay eye/root state intact.
                    instantSettleCamera = camera;
                    instantSettleCameraPosition = camera.transform.position;
                    float offset = .003f * Mathf.Sin(progress * Mathf.PI * 2f) * Mathf.Exp(-4f * progress);
                    camera.transform.position += Vector3.up * offset;
                    instantSettleCameraOffsetApplied = true;
                }
                else instantSettleStartedAt = -1f;
            }
            if (!IsSimpleSeatTransition || !localPlayer || camera != localPlayer.eyes
                || localPlayerRenderers == null) return;
            foreach (Renderer body in localPlayerRenderers)
            {
                // FlashlightAnimatorParameter already owns camera-specific head hiding.
                if (!body || body.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) >= 0) continue;
                simpleViewHiddenRenderers.Add(body);
                simpleViewShadowModes.Add(body.shadowCastingMode);
                body.shadowCastingMode = ShadowCastingMode.ShadowsOnly;
            }
        }

        void AfterSimpleSeatCamera(ScriptableRenderContext context, Camera camera)
        {
            RestoreInstantSeatSettle();
            RestoreSimpleSeatBody();
        }

        void RestoreInstantSeatSettle()
        {
            if (instantSettleCameraOffsetApplied && instantSettleCamera)
                instantSettleCamera.transform.position = instantSettleCameraPosition;
            instantSettleCameraOffsetApplied = false;
            instantSettleCamera = null;
        }

        void RestoreSimpleSeatBody()
        {
            for (int index = 0; index < simpleViewHiddenRenderers.Count; index++)
                if (simpleViewHiddenRenderers[index])
                    simpleViewHiddenRenderers[index].shadowCastingMode = simpleViewShadowModes[index];
            simpleViewHiddenRenderers.Clear();
            simpleViewShadowModes.Clear();
        }

        void OnDisable()
        {
            RenderPipelineManager.beginCameraRendering -= BeforeSimpleSeatCamera;
            RenderPipelineManager.endCameraRendering -= AfterSimpleSeatCamera;
            RestoreInstantSeatSettle();
            instantSettleStartedAt = -1f;
            RestoreSimpleSeatBody();
            if (reservedEntryDoor) reservedEntryDoor.ReleaseEntryPassage();
            reservedEntryDoor = null;
            locallyRequestedDoor = null;
            blockedDoorNoticeUntil = 0f;
        }

        GUIStyle promptStyle;
        GUIStyle blockedNoticeStyle;

        public int LocalSeatIndex => localSeatIndex;
        public bool LocalPlayerSeated => localSeatIndex >= 0;
        public bool HasAnyOccupants
        {
            get
            {
                if (localSeatIndex >= 0 || seatTransitionActive || pendingEnterSeat >= 0) return true;
                for (int i = 0; i < occupants.Length; i++)
                    if (occupants[i]) return true;
                return false;
            }
        }
        public bool CabinServiceLocked
        {
            get
            {
                if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
                return wheelService && wheelService.isActiveAndEnabled && wheelService.CabinServiceLocked;
            }
        }

        public bool AllCabinDoorsClosed
        {
            get
            {
                for (int i = 0; i < 4; i++)
                {
                    var door = DoorForSeat(i);
                    if (door && (!door.IsClosed || door.WantsOpen)) return false;
                }
                return true;
            }
        }

        public string GetLocalCabinAccessBlockReason()
        {
            ResolveLocalPlayer();
            var interaction = localPlayer ? localPlayer.GetComponent<PlayerObjectInteraction>() : null;
            if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
            if (wheelService && wheelService.isActiveAndEnabled)
            {
                string reason = wheelService.GetCabinAccessBlockReason(interaction);
                if (!string.IsNullOrEmpty(reason)) return reason;
            }
            if (interaction && interaction.HeldObject && !interaction.HeldObject.canStow)
                return "Dejá lo que llevás antes de abrir la puerta o subir al auto";
            return string.Empty;
        }

        // Normally the jack requires an empty cabin. If service state is changed
        // externally, an existing occupant can still open their own door to exit.
        public bool CanMoveCabinDoor(Peugeot504DoorController door, bool opening)
        {
            if (!CabinServiceLocked) return true;
            if (!opening && wheelService && wheelService.AllowsCabinDoorClosing) return true;
            if (!opening || !door) return false;
            for (int i = 0; i < occupants.Length; i++)
                if (DoorForSeat(i) == door && (occupants[i] || localSeatIndex == i)) return true;
            return false;
        }

        public string GetLocalCabinDoorBlockReason(Peugeot504DoorController door)
        {
            ResolveLocalPlayer();
            var interaction = localPlayer ? localPlayer.GetComponent<PlayerObjectInteraction>() : null;
            if (interaction && interaction.HeldObject && !interaction.HeldObject.canStow)
                return "Dejá lo que llevás antes de abrir la puerta o subir al auto";
            if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
            if (wheelService && wheelService.AllowsCabinDoorClosing && door && door.WantsOpen)
                return string.Empty;
            return GetLocalCabinAccessBlockReason();
        }
        public bool IsSeatTransitioning => seatTransitionActive;
        public bool IsSimpleSeatTransition => seatTransitionActive && simpleSeatTransition;
        public bool IsEnteringSeat => seatTransitionActive && seatTransitionEntering;
        public float SeatTransitionProgress => seatTransitionActive
            ? Mathf.Clamp01(seatTransitionTime / Mathf.Max(.1f, TransitionDuration)) : 1f;
        float TransitionDuration => simpleSeatTransition ? simpleSeatTransitionDuration
            : seatTransitionEntering ? enterTransitionDuration : exitTransitionDuration;
        public Vector3 DoorwayPosition => DoorwayForSeat(localSeatIndex);
        public Vector3 SeatExitPosition => transitionEndPosition;
        public Vector3 TransitionStartPosition => transitionStartPosition;
        public Quaternion TransitionEndRotation => transitionEndRotation;
        public Vector3 TransitionApproachPosition => transitionApproachPosition;
        public Transform SeatedHeadForQA => seatedHead;
        public Animator SeatedAnimatorForQA => seatedAnimator;
        public bool HasPendingInteraction => pendingEnterSeat >= 0 || pendingExit || seatTransitionActive;
        public float SeatedPoseWeight => !LocalPlayerSeated ? 0f : !seatTransitionActive || IsSimpleSeatTransition ? 1f
            : seatTransitionEntering
                ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.58f, .85f, SeatTransitionProgress))
                : 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.18f, .52f, SeatTransitionProgress));
        public float ControlContactWeight => !LocalPlayerSeated ? 0f : !seatTransitionActive || IsSimpleSeatTransition ? 1f
            : seatTransitionEntering
                ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.78f, .98f, SeatTransitionProgress))
                : 1f - Mathf.SmoothStep(0f, 1f, SeatTransitionProgress / .30f);

        void Awake()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!trunk) trunk = GetComponent<Peugeot504TrunkController>();
            if (!hood) hood = GetComponent<Peugeot504HoodController>();
            if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
            if (!dashboardControls) dashboardControls = GetComponent<Peugeot504DashboardControls>();
            if (!horn) horn = GetComponent<Peugeot504Horn>();
            if (!manualWindows) manualWindows = GetComponent<Peugeot504ManualWindows>();
            if (!sunVisors) sunVisors = GetComponent<Peugeot504SunVisors>();
            if (!driverPose) driverPose = GetComponent<Peugeot504DriverPose>();
            if (!driverPose) driverPose = gameObject.AddComponent<Peugeot504DriverPose>();
            driverPose.vehicle = vehicle;
            driverPose.occupants = this;
            ResolveLocalPlayer();
        }

        void Update()
        {
            UpdateDoorBlockedNotice();
            ResolveLocalPlayer();
            if (!localPlayer) return;

            if (seatTransitionActive)
            {
                if (manualWindows) manualWindows.StopWinding();
                UpdateSeatTransition();
                if (localSeatIndex >= 0)
                    UpdateSeatedLook();
                return;
            }

            // A host-granted exit must complete after its replicated door opens, even while a story line owns input.
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica && pendingExit) ProcessPendingExit();

            if (HorrorGame.Online.OnlineAuthority.InputBlocked)
            {
                if(manualWindows)manualWindows.StopWinding();
                return;
            }
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
            {
                if (localSeatIndex >= 0) UpdateSeatedLook();
                if (stereo) stereo.TickControls(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
                if (PressedAimInteraction()) TryContextInteraction();
                return;
            }

            if (localSeatIndex >= 0)
            {
                UpdateSeatedLook();
                ProcessPendingExit();

                if (sunVisors && sunVisors.IsAnimating)
                {
                    consumedInteractionFrame = Time.frameCount;
                    return;
                }

                if (manualWindows && manualWindows.TickControls(
                    interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform,
                    Keyboard.current != null && Keyboard.current[aimInteractionKey].isPressed))
                {
                    consumedInteractionFrame = Time.frameCount;
                    return;
                }

                if (stereo) stereo.TickControls(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);

                if (horn && Mouse.current != null && Mouse.current.leftButton.wasPressedThisFrame)
                    horn.TryInteract(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);

                if (PressedAimInteraction())
                    TryAimedInteraction();

                // Exiting is deliberately not bound to a standalone key anymore.
                // The player must open their door, aim at valid ground outside and press E.
                return;
            }

            if (manualWindows) manualWindows.StopWinding();
            if (stereo) stereo.TickControls(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
            if (PressedAimInteraction())
                TryAimedInteraction();
        }

        void LateUpdate()
        {
            // Vehicle view must never release the OS cursor. Enforce this after all
            // regular Update work so mouse movement always remains camera look.
            if (localSeatIndex >= 0 && localPlayer && !HorrorGame.Online.OnlineAuthority.InputBlocked)
                localPlayer.SetGameplayCursorLocked(true);

            if (localSeatIndex < 0 || !localPlayer || !localPlayer.eyes || !seatedHead)
                return;

            if (IsSimpleSeatTransition)
            {
                Vector3 destinationOffset;
                if (seatTransitionEntering)
                {
                    Transform seatTarget = SeatForIndex(localSeatIndex);
                    Vector3 seatPosition = seatTarget ? seatTarget.position : transitionEndPosition;
                    Vector3 destination = localSeatIndex == 0
                        ? seatPosition + transform.TransformVector(stableEyeFromSeat)
                        : driverPose && driverPose.HasSimpleSeatEye
                            ? driverPose.SimpleSeatedEyePosition
                            : seatedHead.position + transform.forward * seatedEyeForwardOffset + transform.up * seatedEyeVerticalOffset;
                    destinationOffset = Quaternion.Inverse(transform.rotation) * (destination - seatPosition);
                }
                else destinationOffset = Quaternion.Inverse(localPlayer.transform.rotation)
                    * localPlayer.transform.TransformVector(originalCameraLocalPosition);
                // Follow the moving root once; ease only its eye offset so the camera
                // cannot lag behind the body during the short seat transfer.
                localPlayer.eyes.transform.position = localPlayer.transform.position
                    + localPlayer.transform.rotation * Vector3.Lerp(simpleCameraStartLocalOffset, destinationOffset,
                        Mathf.SmoothStep(0f, 1f, SeatTransitionProgress));
                return;
            }

            if (seatTransitionActive && driverPose && driverPose.UsesProceduralTransition)
            {
                localPlayer.eyes.transform.position = driverPose.TransitionEyePosition;
                return;
            }

            Vector3 animatedEye = seatedHead.position
                + transform.forward * seatedEyeForwardOffset
                + transform.up * seatedEyeVerticalOffset;
            if (localSeatIndex > 0)
            {
                // Passenger posture reclines against its own backrest. Follow
                // that actual head instead of the driver's fixed driving eye.
                localPlayer.eyes.transform.position = ClearSeatedBodyView(animatedEye);
                return;
            }
            Transform seat = SeatForIndex(localSeatIndex);
            Vector3 stableEye = (seat ? seat.position : localPlayer.transform.position)
                + transform.TransformVector(stableEyeFromSeat);
            if (!seatTransitionActive && vehicle)
                stableEye += vehicle.CabinRideOffsetWorld;
            float blend = !seatTransitionActive ? 1f : seatTransitionEntering
                ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.58f, .90f, SeatTransitionProgress))
                : 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.12f, .65f, SeatTransitionProgress));
            // Reaching across an open door moves the actual shoulder and head.
            // Follow that head during the gesture so the fixed driving eye
            // cannot remain inside the moving collar/shoulder of the hoodie.
            if (!seatTransitionActive && driverPose && Peugeot504OpeningGesture.IsBusy(this))
                blend *= 1f - Mathf.SmoothStep(0f, 1f, driverPose.ExternalHandWeight);
            if (!seatTransitionActive)
            {
                // The high, stable driving eye is useful on the road. When
                // looking steeply down, follow the actual posed head instead;
                // looking over the hidden head exposes the hoodie's neck hole.
                float down = -Mathf.Asin(Mathf.Clamp(Vector3.Dot(localPlayer.eyes.transform.forward, transform.up), -1f, 1f))
                    * Mathf.Rad2Deg;
                blend *= 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(35f, 60f, down));
            }
            localPlayer.eyes.transform.position = ClearSeatedBodyView(Vector3.Lerp(animatedEye, stableEye, blend));
        }

        Vector3 ClearSeatedBodyView(Vector3 eye)
        {
            // The upright eye can be above the hoodie's open collar. Looking down
            // from that point exposes its interior. Lean toward the gaze over the
            // outside of the chest/shoulder instead, retaining the visible body.
            Vector3 forward = localPlayer.eyes.transform.forward;
            float down = -Mathf.Asin(Mathf.Clamp(Vector3.Dot(forward, transform.up), -1f, 1f)) * Mathf.Rad2Deg;
            if (driverPose) driverPose.UpdateSeatedNeckVisibility(!seatTransitionActive && down > 12f);
            float lean = Mathf.SmoothStep(0f, .24f, Mathf.InverseLerp(12f, 55f, down));
            Vector3 horizontal = Vector3.ProjectOnPlane(forward, transform.up).normalized;
            Vector3 candidate = eye + horizontal * lean;
            if (!seatTransitionActive && manualWindows)
            {
                // Keep the eye inside the closed cabin boundary even while its
                // door swings. Window height and interaction aim do not change
                // the space available for the seated camera.
                var door = DoorForQA(localSeatIndex);
                if (door)
                {
                    foreach (var window in manualWindows.windows)
                    {
                        if (window == null || window.seatIndex != localSeatIndex || !window.crankPivot) continue;
                        Quaternion closedRotation = door.transform.localRotation * Quaternion.Inverse(
                            Quaternion.AngleAxis(door.openAngleDeg * door.OpenAmount, Vector3.forward));
                        Matrix4x4 parent = door.transform.parent ? door.transform.parent.localToWorldMatrix : Matrix4x4.identity;
                        Matrix4x4 closed = parent * Matrix4x4.TRS(door.transform.localPosition, closedRotation, door.transform.localScale);
                        Vector3 mountLocal = door.transform.InverseTransformPoint(window.crankPivot.position);
                        Vector3 axisLocal = door.transform.InverseTransformVector(window.crankPivot.TransformVector(
                            window.crankAxis * (localSeatIndex % 2 == 0 ? 1f : -1f)));
                        Vector3 inward = closed.MultiplyVector(axisLocal).normalized;
                        Vector3 boundary = closed.MultiplyPoint3x4(mountLocal);
                        Camera camera = localPlayer.eyes;
                        float nearWidth = camera.nearClipPlane * Mathf.Tan(camera.fieldOfView * .5f * Mathf.Deg2Rad)
                            * Mathf.Max(1f, camera.aspect);
                        float downWeight = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(12f, 55f, down));
                        float inset = Mathf.Max(.24f * downWeight, camera.nearClipPlane + nearWidth + .02f);
                        Vector3 collar = eye;
                        Vector3 chestForward = transform.forward;
                        bool hasBody = driverPose && driverPose.TryGetSeatedViewClearance(out collar, out chestForward);
                        float bodyDistance = .18f * downWeight;
                        // Two half spaces: cabin interior and the front of the
                        // posed collar. Redirect the clipped side lean forward
                        // instead of placing the eye back inside the hoodie.
                        candidate += inward * Mathf.Max(0f, inset - Vector3.Dot(candidate - boundary, inward));
                        if (hasBody)
                        {
                            Vector3 clearanceDirection = chestForward;
                            float outward = Vector3.Dot(clearanceDirection, inward);
                            if (outward < 0f) clearanceDirection -= inward * outward;
                            float gain = Vector3.Dot(clearanceDirection, chestForward);
                            if (gain > .001f)
                                candidate += clearanceDirection * (Mathf.Max(0f,
                                    bodyDistance - Vector3.Dot(candidate - collar, chestForward)) / gain);
                        }
                        break;
                    }
                }
            }
            return candidate;
        }

        bool PressedAimInteraction()
        {
            if (HorrorGame.Online.OnlineAuthority.InputBlocked) return false;
            if (consumedInteractionFrame == Time.frameCount) return false;
            bool keyboardPressed = Keyboard.current != null
                && Keyboard.current[aimInteractionKey].wasPressedThisFrame;

            bool mousePressed = mouseClickInteracts
                && Mouse.current != null
                && Cursor.lockState == CursorLockMode.Locked
                && Mouse.current.leftButton.wasPressedThisFrame;

            return keyboardPressed || mousePressed;
        }

        void ResolveLocalPlayer()
        {
            if (localPlayer) return;

            localPlayer = HorrorGame.Online.OnlineAuthority.LocalPlayer
                ? HorrorGame.Online.OnlineAuthority.LocalPlayer : Object.FindObjectOfType<LakeFirstPerson>();
            if (!localPlayer) return;

            localCharacterController = localPlayer.GetComponent<CharacterController>();
            localPlayerRenderers = localPlayer.GetComponentsInChildren<Renderer>(true);
            localPlayerBodyColliders = localPlayer.GetComponentsInChildren<Collider>(true);
            if (!interactionCamera) interactionCamera = localPlayer.eyes;

            Animator[] animators = localPlayer.GetComponentsInChildren<Animator>(true);
            seatedAnimator = null;
            foreach (Animator animator in animators)
            {
                if (!animator) continue;
                if (animator.name == seatedAnimatorName)
                {
                    seatedAnimator = animator;
                    break;
                }
                if (!seatedAnimator && animator.isHuman && animator.gameObject.activeInHierarchy)
                    seatedAnimator = animator;
            }

            seatedHead = seatedAnimator && seatedAnimator.isHuman
                ? seatedAnimator.GetBoneTransform(HumanBodyBones.Head)
                : null;
        }

        void SetLocalPlayerRenderersVisible(bool visible)
        {
            if (localPlayerRenderers == null || localPlayerRenderers.Length == 0)
                return;

            if (!visible)
            {
                localPlayerRendererStates = new bool[localPlayerRenderers.Length];
                for (int i = 0; i < localPlayerRenderers.Length; i++)
                {
                    Renderer renderer = localPlayerRenderers[i];
                    if (!renderer) continue;
                    localPlayerRendererStates[i] = renderer.enabled;
                    renderer.enabled = false;
                }
                return;
            }

            for (int i = 0; i < localPlayerRenderers.Length; i++)
            {
                Renderer renderer = localPlayerRenderers[i];
                if (!renderer) continue;
                bool state = localPlayerRendererStates != null && i < localPlayerRendererStates.Length
                    ? localPlayerRendererStates[i]
                    : true;
                renderer.enabled = state;
            }
        }

        void SetLocalPlayerBodyCollidersEnabled(bool enabled)
        {
            if (localPlayerBodyColliders == null || localPlayerBodyColliders.Length == 0)
                return;

            if (!enabled)
            {
                localPlayerBodyColliderStates = new bool[localPlayerBodyColliders.Length];
                for (int i = 0; i < localPlayerBodyColliders.Length; i++)
                {
                    Collider collider = localPlayerBodyColliders[i];
                    if (!collider || collider == localCharacterController) continue;
                    localPlayerBodyColliderStates[i] = collider.enabled;
                    collider.enabled = false;
                }
                return;
            }

            for (int i = 0; i < localPlayerBodyColliders.Length; i++)
            {
                Collider collider = localPlayerBodyColliders[i];
                if (!collider || collider == localCharacterController) continue;
                bool state = localPlayerBodyColliderStates != null && i < localPlayerBodyColliderStates.Length
                    ? localPlayerBodyColliderStates[i]
                    : true;
                collider.enabled = state;
            }
        }

        void UpdateSeatedLook()
        {
            if (!localPlayer || !localPlayer.eyes) return;
            if (HorrorGame.Online.OnlineAuthority.InputBlocked) return;

            // Sitting disables the walking component, but gameplay must keep exclusive
            // mouse capture so camera look never turns into a desktop cursor.
            localPlayer.SetGameplayCursorLocked(true);
            if (seatTransitionActive && !seatTransitionEntering)
            {
                // Settle the relative look while the body turns outward, so restoring
                // walking look does not add a second abrupt turn at the final frame.
                localPlayer.eyes.transform.localRotation = Quaternion.Slerp(exitCameraStartLook,
                    Quaternion.identity, Mathf.SmoothStep(0f, 1f, SeatTransitionProgress / .85f));
                return;
            }
            if (Mouse.current != null)
            {
                Vector2 delta = Mouse.current.delta.ReadValue() * localPlayer.mouseSensitivity;
                seatedYaw += delta.x;
                seatedPitch -= delta.y;
            }
            if (seatedAnimator) CharacterLookLimits.Seated(ref seatedYaw, ref seatedPitch, seatedLookYawLimit, seatedLookPitchLimit);
            else { // Sendero has no visible neck rig; retain enough camera travel to reach the original visor.
                seatedYaw = Mathf.Clamp(seatedYaw, -Mathf.Min(95f, Mathf.Abs(seatedLookYawLimit)), Mathf.Min(95f, Mathf.Abs(seatedLookYawLimit)));
                seatedPitch = Mathf.Clamp(seatedPitch, -Mathf.Abs(seatedLookPitchLimit), Mathf.Abs(seatedLookPitchLimit));
            }
            Quaternion look = Quaternion.Euler(seatedPitch, seatedYaw, 0f);
            if (seatTransitionActive && seatTransitionEntering)
                look = Quaternion.Slerp(entryCameraStartLook, look,
                    Mathf.SmoothStep(0f, 1f, SeatTransitionProgress / .85f));
            if (localSeatIndex == 0 && !seatTransitionActive && stabilizeDriverHorizon)
                localPlayer.eyes.transform.rotation = Quaternion.LookRotation(transform.forward, Vector3.up) * look;
            else
                localPlayer.eyes.transform.localRotation = look;
        }

        public bool TryContextInteraction()
        {
            if(Sendero.Story.StoryDirector.OwnsInteraction)return true;
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
            {
                if (consumedInteractionFrame == Time.frameCount) return true;
                consumedInteractionFrame = Time.frameCount;
                return HorrorGame.Online.OnlineAuthority.TrySendInteraction();
            }
            if (seatTransitionActive) return LocalPlayerSeated;
            if (consumedInteractionFrame == Time.frameCount) return true;
            bool consumed = TryAimedInteraction();
            if (consumed) consumedInteractionFrame = Time.frameCount;
            return consumed;
        }

        public bool TryAimedInteraction()
        {
            if(Sendero.Story.StoryDirector.OwnsInteraction)return true;
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return TryContextInteraction();
            ResolveLocalPlayer();
            if (!localPlayer) return false;
            if (Peugeot504OpeningGesture.IsBusy(this) || seatTransitionActive) return true;
            if (sunVisors && sunVisors.IsAnimating) return true;

            if (localSeatIndex < 0 && VehicleBatteryCharger.TryGetAimedContext(
                interactionCamera ? interactionCamera : localPlayer.eyes,
                localPlayer.GetComponent<PlayerObjectInteraction>(), out var charger, out _))
                return charger.TryInteract(interactionCamera ? interactionCamera : localPlayer.eyes,
                    localPlayer.GetComponent<PlayerObjectInteraction>());

            if (localSeatIndex < 0 && wheelService && wheelService.TryInteract(
                interactionCamera ? interactionCamera : localPlayer.eyes,
                localPlayer.GetComponent<PlayerObjectInteraction>())) return true;

            if (localSeatIndex < 0 && batterySocket && batterySocket.TryInteract(
                interactionCamera ? interactionCamera : localPlayer.eyes,
                localPlayer.GetComponent<PlayerObjectInteraction>())) return true;

            if (manualWindows && manualWindows.TryInteract(
                interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform))
                return true;

            if (sunVisors && sunVisors.TryInteract(
                interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform))
                return true;

            // Dashboard devices share E with doors and pickup; only one target owns it.
            if (stereo && stereo.TryInteract(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform))
                return true;

            if (dashboardControls && dashboardControls.TryInteract(
                interactionCamera ? interactionCamera : localPlayer.eyes,
                localPlayer.transform))
                return true;

            if (horn && horn.TryInteract(interactionCamera ? interactionCamera : localPlayer.eyes,
                localPlayer.transform))
                return true;

            if (localSeatIndex >= 0)
            {
                Peugeot504DoorController ownDoor = DoorForSeat(localSeatIndex);
                Camera seatedCamera = interactionCamera ? interactionCamera : localPlayer.eyes;

                // The complete source mesh is the authoritative seated door target.
                // Vehicle colliders may sit in front of it, so test it directly before
                // considering exit ground. External obstacles still block this aim.
                if (TryGetDirectSeatedDoor(out Peugeot504DoorController aimedDoor))
                {
                    if (!CanToggleDoor(aimedDoor)) return false;
                    return ToggleLocalDoor(aimedDoor);
                }

                // Exit remains deliberate: the own door must already be open and the
                // unobstructed aim must reach exterior ground without targeting the door.
                if (ownDoor && ownDoor.CanEnter && seatedCamera
                    && seatedCamera.transform.forward.y < -0.22f
                    && TryGetExteriorExitGround(out Vector3 clearGroundPoint))
                    return BeginExitAtGround(clearGroundPoint);

                // Pointing at the player's own door controls that door.
                // Looking at another passenger's door from a seat does nothing.
                if (TryGetAimedTarget(out Peugeot504RayInteractable seatedTarget)
                    && seatedTarget.kind == Peugeot504RayInteractableKind.Door)
                {
                    if (seatedTarget.seatIndex != localSeatIndex)
                        return false;

                    Peugeot504DoorController seatedDoor = ownDoor;
                    if (!seatedDoor) return false;
                    if (!CanToggleDoor(seatedDoor)) return false;
                    return ToggleLocalDoor(seatedDoor);
                }

                // Exiting is a separate deliberate action: own door open + aim at
                // real ground outside + E. Aiming at the door never exits.
                if (ownDoor && ownDoor.CanEnter && TryGetExteriorExitGround(out Vector3 groundPoint))
                    return BeginExitAtGround(groundPoint);

                return false;
            }

            if (!TryGetAimedTarget(out Peugeot504RayInteractable target))
                return false;

            if (target.kind == Peugeot504RayInteractableKind.Trunk)
            {
                if (!trunk || !CanOperateOpeningParts()) return false;
                if (GetTrunkInteractionDistance(localPlayer.transform.position) > trunkLidInteractionDistance) return false;
                return Peugeot504OpeningGesture.TryToggle(this, trunk)
                    || Peugeot504OpeningGesture.ReachWasRejected(this);
            }

            if (target.kind == Peugeot504RayInteractableKind.Hood)
            {
                if (!hood || !CanOperateOpeningParts()
                    || hood.InteractionDistanceFrom(localPlayer.transform.position) > hood.interactionDistance) return false;
                consumedInteractionFrame = Time.frameCount;
                return hood.Toggle();
            }

            int seatIndex = target.seatIndex;
            if (seatIndex < 0 || seatIndex > 3)
                return false;

            if (target.kind == Peugeot504RayInteractableKind.Door)
            {
                Peugeot504DoorController door = DoorForSeat(seatIndex);
                if (!door) return false;
                if (GetDoorInteractionDistance(door) > doorPanelInteractionDistance) return false;
                if (!string.IsNullOrEmpty(GetLocalCabinDoorBlockReason(door)))
                {
                    consumedInteractionFrame = Time.frameCount;
                    return true;
                }
                if (!CanToggleDoor(door)) return false;
                return ToggleLocalDoor(door)
                    || Peugeot504OpeningGesture.ReachWasRejected(this);
            }

            if (!string.IsNullOrEmpty(GetLocalCabinAccessBlockReason()))
            {
                consumedInteractionFrame = Time.frameCount;
                return true; // Rejected entry cannot fall through into dropping a held object.
            }
            Peugeot504DoorController matchingDoor = DoorForSeat(seatIndex);
            Transform entry = EntryForSeat(seatIndex);
            if (!matchingDoor || !entry) return false;
            if (DoorObstacleRejectsPassage(matchingDoor) || !matchingDoor.CanEnter)
                return false;

            if (occupants[seatIndex] != null)
                return false;

            if (FlatDistance(localPlayer.transform.position, entry.position) > interactionDistance)
                return false;

            return EnterLocalPlayer(seatIndex);
        }

        // Read-only actor scope for the existing geometry/visibility resolver.
        // No asynchronous operation escapes this scope or writes another player's camera.
        public bool TryGetOnlineTarget(Camera camera, LakeFirstPerson actor, int seat, out Peugeot504RayInteractable target)
        {
            var previousPlayer = localPlayer; var previousCamera = interactionCamera; int previousSeat = localSeatIndex;
            localPlayer = actor; interactionCamera = camera; localSeatIndex = seat;
            try
            {
                if (seat >= 0 && TryGetDirectSeatedDoor(out var door))
                {
                    foreach (var candidate in GetComponentsInChildren<Peugeot504RayInteractable>(true))
                        if (candidate.kind == Peugeot504RayInteractableKind.Door && candidate.seatIndex == seat) { target = candidate; return true; }
                }
                if(!TryGetAimedTarget(out target))return false;
                if(target.kind==Peugeot504RayInteractableKind.Door&&seat<0)
                    return GetDoorInteractionDistance(DoorForSeat(target.seatIndex))<=doorPanelInteractionDistance;
                if(target.kind==Peugeot504RayInteractableKind.Seat)
                {var entry=EntryForSeat(target.seatIndex);return seat<0&&entry&&FlatDistance(actor.transform.position,entry.position)<=interactionDistance;}
                if(target.kind==Peugeot504RayInteractableKind.Hood)
                    return seat<0&&hood&&hood.InteractionDistanceFrom(actor.transform.position)<=hood.interactionDistance;
                if(target.kind==Peugeot504RayInteractableKind.Trunk)
                    return seat<0&&trunk&&GetTrunkInteractionDistance(actor.transform.position)<=trunkLidInteractionDistance;
                return true;
            }
            finally { localPlayer = previousPlayer; interactionCamera = previousCamera; localSeatIndex = previousSeat; }
        }
        public bool TryGetOnlineExit(Camera camera, LakeFirstPerson actor, int seat)
        {
            var previousPlayer=localPlayer;var previousCamera=interactionCamera;int previousSeat=localSeatIndex;
            localPlayer=actor;interactionCamera=camera;localSeatIndex=seat;
            try
            {
                return seat>=0&&camera&&camera.transform.forward.y<-.22f
                    &&!TryGetDirectSeatedDoor(out _)&&TryGetExteriorExitGround(out _);
            }
            finally {localPlayer=previousPlayer;interactionCamera=previousCamera;localSeatIndex=previousSeat;}
        }
        public bool TryGetAimedTarget(out Peugeot504RayInteractable target)
        {
            target = null;
            ResolveLocalPlayer();
            Camera cameraToUse = interactionCamera ? interactionCamera : (localPlayer ? localPlayer.eyes : null);
            if (!cameraToUse) return false;

            int count = Physics.RaycastNonAlloc(
                cameraToUse.transform.position,
                cameraToUse.transform.forward,
                interactionHits,
                aimInteractionDistance,
                ~0,
                QueryTriggerInteraction.Collide);

            // While seated, use true first-hit line of sight. This is important:
            // aiming at the open door controls the door, while aiming past it at the
            // ground outside must be allowed to exit instead of the door stealing E.
            if (localSeatIndex >= 0)
            {
                System.Array.Sort(interactionHits, 0, count, RaycastHitDistanceComparer.Instance);
                for (int i = 0; i < count; i++)
                {
                    Collider hitCollider = interactionHits[i].collider;
                    if (!hitCollider) continue;
                    if (localPlayer && hitCollider.transform.IsChildOf(localPlayer.transform)) continue;

                    Peugeot504RayInteractable candidate =
                        hitCollider.GetComponentInParent<Peugeot504RayInteractable>();

                    if (candidate && candidate.IsValidFor(this)
                        && candidate.kind == Peugeot504RayInteractableKind.Door)
                    {
                        target = candidate;
                        return true;
                    }

                    if (hitCollider.isTrigger)
                        continue;

                    return false;
                }
                return false;
            }

            Peugeot504RayInteractable nearestDoor = null;
            Peugeot504RayInteractable nearestSeat = null;
            float nearestDoorDistance = float.PositiveInfinity;
            float nearestSeatDistance = float.PositiveInfinity;

            if (TryGetTrunkLidAim(cameraToUse, out Peugeot504RayInteractable trunkTarget, out float trunkDistance))
            {
                nearestDoor = trunkTarget;
                nearestDoorDistance = trunkDistance;
            }

            for (int i = 0; i < count; i++)
            {
                Collider hitCollider = interactionHits[i].collider;
                if (!hitCollider) continue;
                if (localPlayer && hitCollider.transform.IsChildOf(localPlayer.transform)) continue;

                Peugeot504RayInteractable candidate =
                    hitCollider.GetComponentInParent<Peugeot504RayInteractable>();

                if (!candidate || !candidate.IsValidFor(this))
                    continue;

                if (candidate.kind == Peugeot504RayInteractableKind.Seat)
                {
                    if (interactionHits[i].distance < nearestSeatDistance)
                    {
                        nearestSeatDistance = interactionHits[i].distance;
                        nearestSeat = candidate;
                    }
                }
                else if (interactionHits[i].distance < nearestDoorDistance)
                {
                    nearestDoorDistance = interactionHits[i].distance;
                    nearestDoor = candidate;
                }
            }

            // A seat behind the aimed panel must not steal the close-door action.
            // Enter only when the seat target is reached before a door panel.
            if (nearestSeat && nearestSeatDistance < nearestDoorDistance)
            {
                Peugeot504DoorController matchingDoor = DoorForSeat(nearestSeat.seatIndex);
                Transform entry = EntryForSeat(nearestSeat.seatIndex);
                bool nearCorrectDoor = entry
                    && FlatDistance(localPlayer.transform.position, entry.position) <= interactionDistance;

                if (matchingDoor && matchingDoor.IsOpen && nearCorrectDoor)
                {
                    target = nearestSeat;
                    return true;
                }
            }

            if (nearestDoor && HasExternalAimObstruction(
                new Ray(cameraToUse.transform.position, cameraToUse.transform.forward), nearestDoorDistance))
                return false;

            target = nearestDoor ? nearestDoor : nearestSeat;
            return target;
        }

        bool TryGetDirectSeatedDoor(out Peugeot504DoorController door)
        {
            door = null;
            if (localSeatIndex < 0 || !localPlayer) return false;

            Peugeot504DoorController ownDoor = DoorForSeat(localSeatIndex);
            Camera cameraToUse = interactionCamera ? interactionCamera : localPlayer.eyes;
            if (!ownDoor || !cameraToUse) return false;

            MeshFilter meshFilter = ownDoor.GetComponent<MeshFilter>();
            if (!meshFilter || !meshFilter.sharedMesh) return false;

            Transform meshTransform = meshFilter.transform;
            Ray worldRay = new Ray(cameraToUse.transform.position, cameraToUse.transform.forward);
            Ray localRay = new Ray(
                meshTransform.InverseTransformPoint(worldRay.origin),
                meshTransform.worldToLocalMatrix.MultiplyVector(worldRay.direction));

            Vector3 scale = meshTransform.lossyScale;
            Vector3 margin = new Vector3(
                Mathf.Max(.00025f, .03f / Mathf.Max(Mathf.Abs(scale.x), .00001f)),
                Mathf.Max(.00025f, .03f / Mathf.Max(Mathf.Abs(scale.y), .00001f)),
                Mathf.Max(.00025f, .03f / Mathf.Max(Mathf.Abs(scale.z), .00001f)));

            Bounds bounds = meshFilter.sharedMesh.bounds;
            bounds.Expand(margin * 2f);
            if (!bounds.IntersectRay(localRay, out float localDistance)) return false;

            Vector3 localHit = localRay.GetPoint(localDistance);
            float worldDistance = Vector3.Distance(worldRay.origin, meshTransform.TransformPoint(localHit));
            if (worldDistance > aimInteractionDistance) return false;
            if (HasExternalAimObstruction(worldRay, worldDistance)) return false;

            door = ownDoor;
            return true;
        }

        float GetDoorInteractionDistance(Peugeot504DoorController door)
        {
            // Measure from the moving panel, not its hinge. This keeps the
            // usable distance consistent beside an open or closed door.
            Vector3 origin = localPlayer.transform.position;
            if (door.panelCollider && door.panelCollider.enabled)
            {
                origin.y = door.panelCollider.bounds.center.y;
                return FlatDistance(origin, door.panelCollider.ClosestPoint(origin));
            }
            return FlatDistance(origin, door.transform.position);
        }

        bool HasExternalAimObstruction(Ray ray, float targetDistance)
        {
            int count = Physics.RaycastNonAlloc(
                ray.origin,
                ray.direction,
                interactionHits,
                targetDistance,
                ~0,
                QueryTriggerInteraction.Collide);

            System.Array.Sort(interactionHits, 0, count, RaycastHitDistanceComparer.Instance);
            for (int i = 0; i < count; i++)
            {
                Collider hit = interactionHits[i].collider;
                if (!hit || hit.isTrigger) continue;
                if (localPlayer && hit.transform.IsChildOf(localPlayer.transform)) continue;
                if (hit.transform == transform || hit.transform.IsChildOf(transform)) continue;
                return true;
            }
            return false;
        }

        bool CanOperateOpeningParts()
        {
            return !vehicle || vehicle.SpeedKph <= 0.35f;
        }

        bool CanToggleDoor(Peugeot504DoorController door)
        {
            if (!door) return false;
            if (!CanMoveCabinDoor(door, !door.WantsOpen)) return false;
            if (!LocalPlayerSeated && !string.IsNullOrEmpty(GetLocalCabinDoorBlockReason(door))) return false;
            // Closing is always allowed for safety. Opening requires a full stop.
            if (door.OpenAmount > 0.05f) return true;
            return CanOperateOpeningParts();
        }

        public bool BeginEnterLocalPlayer(int seatIndex)
        {
            ResolveLocalPlayer();
            if (!localPlayer || localSeatIndex >= 0) return false;
            if (!string.IsNullOrEmpty(GetLocalCabinAccessBlockReason())) return false;
            if (seatIndex < 0 || seatIndex > 3) return false;
            if (occupants[seatIndex] != null) return false;

            Transform entry = EntryForSeat(seatIndex);
            Transform seat = SeatForIndex(seatIndex);
            Peugeot504DoorController door = DoorForSeat(seatIndex);
            if (!entry || !seat || !door) return false;

            if (DoorObstacleRejectsPassage(door) || !door.CanEnter)
                return false;

            if (FlatDistance(localPlayer.transform.position, entry.position) > interactionDistance)
                return false;

            return EnterLocalPlayer(seatIndex);
        }

        void ProcessPendingEnter()
        {
            if (pendingEnterSeat < 0 || !localPlayer) return;
            if (!string.IsNullOrEmpty(GetLocalCabinAccessBlockReason()))
            {
                pendingEnterSeat = -1;
                return;
            }

            int seat = pendingEnterSeat;
            Transform entry = EntryForSeat(seat);
            Peugeot504DoorController door = DoorForSeat(seat);

            if (!entry || !door || occupants[seat] != null)
            {
                pendingEnterSeat = -1;
                return;
            }

            if (FlatDistance(localPlayer.transform.position, entry.position) > interactionDistance + 0.8f)
            {
                pendingEnterSeat = -1;
                return;
            }

            if (door.IsClosing)
                pendingEnterSeat = -1;
            else if (door.CanEnter)
                CompleteEnterLocalPlayer(seat);
        }

        bool CompleteEnterLocalPlayer(int seatIndex)
        {
            pendingEnterSeat = -1;
            return EnterLocalPlayer(seatIndex);
        }

        public bool EnterLocalPlayer(int seatIndex)
        {
            ResolveLocalPlayer();
            if (!localPlayer || seatIndex < 0 || seatIndex > 3) return false;
            if (!string.IsNullOrEmpty(GetLocalCabinAccessBlockReason())) return false;
            if (localSeatIndex >= 0 || seatTransitionActive || Peugeot504OpeningGesture.IsBusy(this) || occupants[seatIndex] != null) return false;

            Transform target = SeatForIndex(seatIndex);
            if (!target) return false;
            Peugeot504DoorController entryDoor = DoorForSeat(seatIndex);
            if (!entryDoor || DoorObstacleRejectsPassage(entryDoor) || !entryDoor.CanPassNow()) return false;
            // The direct API observes the same world clearance as aimed entry.
            // Lift only the query slightly so ordinary grounded skin contact is allowed.
            Vector3 approach = localPlayer.transform.position + Vector3.up * .06f;
            Vector3 doorway = DoorwayForSeat(seatIndex);
            Vector3 cabin = target.position;
            doorway.y = cabin.y = approach.y;
            if (!ExitCapsuleCorridorClear(approach, doorway, localPlayer.transform.rotation)
                || !ExitCapsuleCorridorClear(doorway, cabin, localPlayer.transform.rotation))
            {
                ShowDoorBlockedNotice();
                return false;
            }
            if (!entryDoor || !entryDoor.ReserveEntryPassage()) return false;
            reservedEntryDoor = entryDoor;

            if (driverPose)
            {
                driverPose.BeginOccupancy(seatedAnimator, localPlayer, seatIndex);
                if (!instantSeatTransfers && !useLegacySeatTransitions) driverPose.CaptureSimpleSeatPose();
            }

            originalPlayerParent = localPlayer.transform.parent;
            originalPlayerLocalScale = localPlayer.transform.localScale;
            standingRootHeightFromCar = transform.InverseTransformPoint(localPlayer.transform.position).y;

            if (localPlayer.eyes)
            {
                originalCameraLocalPosition = localPlayer.eyes.transform.localPosition;
                originalCameraLocalRotation = localPlayer.eyes.transform.localRotation;
                entryCameraStartLook = originalCameraLocalRotation;
                originalCameraFieldOfView = localPlayer.eyes.fieldOfView;
                originalCameraNearClipPlane = localPlayer.eyes.nearClipPlane;
                localPlayer.eyes.fieldOfView = seatedCameraFieldOfView;
                localPlayer.eyes.nearClipPlane = Mathf.Min(.03f, originalCameraNearClipPlane);
            }

            if (localCharacterController)
                localCharacterController.enabled = false;

            // The visible body stays rendered, but its mesh colliders must not become
            // part of the vehicle Rigidbody while seated or they can touch the terrain
            // and physically pin the car in place.
            SetLocalPlayerBodyCollidersEnabled(false);

            // Keep the body renderers alive. FlashlightAnimatorParameter hides only
            // the head from the player's own camera during rendering.
            localPlayer.preserveCursorLockOnDisable = true;
            localPlayer.SetGameplayCursorLocked(true);
            localPlayer.enabled = false;

            occupants[seatIndex] = localPlayer.transform;
            localSeatIndex = seatIndex;
            seatedYaw = 0f;
            seatedPitch = 0f;

            if (seatedAnimator)
            {
                seatedAnimator.speed = 0f;
                if (instantSeatTransfers || !useLegacySeatTransitions || (seatIndex == 0 && driverPose))
                {
                    seatedAnimator.Play("VehicleDriveIdle", 0, 0f);
                    seatedAnimator.Update(0f);
                    if (driverPose) driverPose.CaptureSeatedReference();
                    seatedAnimator.Play("VehicleDriveIdle", 0, 0f);
                    seatedAnimator.Update(0f);
                }
                else seatedAnimator.Play(sitStateName, 0, 0f);
            }

            StartSeatTransition(
                true,
                seatIndex,
                target.position,
                transform.rotation,
                enterTransitionDuration);

            return true;
        }

        bool TryGetExteriorExitGround(out Vector3 groundPoint)
        {
            groundPoint = default;
            if (localSeatIndex < 0 || !localPlayer) return false;

            Camera cameraToUse = interactionCamera ? interactionCamera : localPlayer.eyes;
            Transform entry = EntryForSeat(localSeatIndex);
            if (!cameraToUse || !entry || cameraToUse.transform.forward.y >= -.22f) return false;

            int count = Physics.RaycastNonAlloc(
                cameraToUse.transform.position,
                cameraToUse.transform.forward,
                interactionHits,
                aimInteractionDistance + 1.2f,
                ~0,
                QueryTriggerInteraction.Ignore);

            System.Array.Sort(interactionHits, 0, count, RaycastHitDistanceComparer.Instance);
            for (int i = 0; i < count; i++)
            {
                Collider hit = interactionHits[i].collider;
                if (!hit) continue;
                if (hit.transform == transform || hit.transform.IsChildOf(transform)) continue;
                if (hit.GetComponentInParent<LakeFirstPerson>() != null) continue;
                if (hit.GetComponentInParent<DroppedFlashlightPickup>()) continue;
                if (Vector3.Dot(interactionHits[i].normal, Vector3.up) < .45f) return false;

                Vector3 point = interactionHits[i].point;
                if (FlatDistance(point, entry.position) > 2.2f) return false;

                Vector3 outward = entry.position - transform.position;
                outward.y = 0f;
                if (outward.sqrMagnitude < .001f) outward = transform.right;
                outward.Normalize();

                Vector3 fromCar = point - transform.position;
                fromCar.y = 0f;
                if (Vector3.Dot(fromCar, outward) < .85f) return false;

                groundPoint = point;
                return true;
            }
            return false;
        }

        bool BeginExitAtGround(Vector3 groundPoint)
        {
            if (localSeatIndex < 0 || !localPlayer || seatTransitionActive) return false;
            Peugeot504DoorController door = DoorForSeat(localSeatIndex);
            if (!door || DoorObstacleRejectsPassage(door) || !door.CanPassNow()) return false;

            useAimedExitPosition = true;
            aimedExitPosition = groundPoint + Vector3.up * (.05f + SenderoRootHeightAboveFeet);
            pendingExit = false;
            return CompleteExitLocalPlayer();
        }

        public bool BeginExitLocalPlayer()
        {
            if(!Sendero.Story.StoryDirector.MayLeaveVehicle(Sendero.Story.SenderoStoryNetwork.Instance?Sendero.Story.SenderoStoryNetwork.Instance.LocalId:0))return false;
            if (localSeatIndex < 0 || !localPlayer) return false;
            if (pendingExit) return true;

            Peugeot504DoorController door = DoorForSeat(localSeatIndex);
            if (!door || DoorObstacleRejectsPassage(door) || door.IsClosing) return false;

            pendingExit = true;

            if (!door.CanEnter)
            {
                RegisterLocalDoorRequest(door);
                Peugeot504OpeningGesture.RequestDoor(this, door, true);
                return true;
            }

            return CompleteExitLocalPlayer();
        }

        void ProcessPendingExit()
        {
            if (!pendingExit || localSeatIndex < 0) return;
            Peugeot504DoorController door = DoorForSeat(localSeatIndex);
            if (!door || DoorObstacleRejectsPassage(door) || door.IsClosing)
            {
                // A blocked request is consumed now. Clearing an obstacle must
                // never make the player exit later without pressing E again.
                pendingExit = false;
                useAimedExitPosition = false;
                return;
            }
            if (Peugeot504OpeningGesture.IsBusy(this)) return;
            if (door.CanEnter)
                CompleteExitLocalPlayer();
        }

        public bool ExitLocalPlayer()
        {
            return BeginExitLocalPlayer();
        }

        bool CompleteExitLocalPlayer()
        {
            if (localSeatIndex < 0 || !localPlayer || seatTransitionActive) return false;
            Peugeot504DoorController currentDoor = DoorForSeat(localSeatIndex);
            if (!currentDoor || DoorObstacleRejectsPassage(currentDoor) || currentDoor.IsClosing)
            {
                pendingExit = false;
                useAimedExitPosition = false;
                return false;
            }
            if (Peugeot504OpeningGesture.IsBusy(this))
            {
                pendingExit = true;
                return true;
            }

            int seat = localSeatIndex;
            Peugeot504DoorController exitDoor = DoorForSeat(seat);
            Quaternion exitRotation = Quaternion.Euler(0f,
                transform.eulerAngles.y + (seat == 0 || seat == 2 ? -90f : 90f), 0f);
            if (!exitDoor || !exitDoor.CanEnter || !TryAdjacentSafeExit(seat, exitRotation, out Vector3 safeExit))
            {
                ShowDoorBlockedNotice();
                pendingExit = false;
                useAimedExitPosition = false;
                return false;
            }

            pendingExit = false;
            useAimedExitPosition = false;
            exitCameraStartLook = localPlayer.eyes ? localPlayer.eyes.transform.localRotation : Quaternion.identity;
            exitLocomotionBlending = false;

            if (vehicle && (!HorrorGame.Online.OnlineAuthority.IsOnline || seat == 0))
                vehicle.SetDriverActive(false);

            if (!instantSeatTransfers && !useLegacySeatTransitions && driverPose) driverPose.CaptureSimpleSeatPose();
            if (seatedAnimator)
            {
                seatedAnimator.speed = 0f;
                seatedAnimator.Play(instantSeatTransfers || !useLegacySeatTransitions ? "Locomotion"
                    : seat == 0 && driverPose ? "VehicleDriveIdle" : standStateName, 0, 0f);
                seatedAnimator.Update(0f);
            }

            StartSeatTransition(
                false,
                seat,
                safeExit,
                exitRotation,
                exitTransitionDuration);

            return true;
        }

        void StartSeatTransition(bool entering, int seatIndex, Vector3 endPosition, Quaternion endRotation, float duration)
        {
            seatTransitionActive = true;
            seatTransitionEntering = entering;
            simpleSeatTransition = instantSeatTransfers || !useLegacySeatTransitions;
            simpleCameraStartLocalOffset = localPlayer.eyes
                ? Quaternion.Inverse(localPlayer.transform.rotation)
                    * (localPlayer.eyes.transform.position - localPlayer.transform.position)
                : Vector3.zero;
            seatTransitionTime = 0f;
            transitionSeatIndex = seatIndex;
            transitionStartPosition = localPlayer.transform.position;
            transitionStartRotation = localPlayer.transform.rotation;
            transitionEndPosition = endPosition;
            transitionEndRotation = endRotation;
            transitionApproachPosition = entering
                ? AdjacentExitPosition(seatIndex, ComputeSafeExit(EntryForSeat(seatIndex))) : endPosition;

            if (entering)
                enterTransitionDuration = Mathf.Max(.1f, duration);
            else
                exitTransitionDuration = Mathf.Max(.1f, duration);

            if (instantSeatTransfers)
            {
                localPlayer.transform.SetPositionAndRotation(endPosition, endRotation);
                FinishSeatTransition();
            }
        }

        void UpdateSeatTransition()
        {
            if (!seatTransitionActive || !localPlayer) return;

            float duration = TransitionDuration;
            seatTransitionTime += Time.deltaTime;
            float t = Mathf.Clamp01(seatTransitionTime / Mathf.Max(.1f, duration));

            Vector3 endPosition = transitionEndPosition;
            Quaternion endRotation = transitionEndRotation;

            bool proceduralDriver = driverPose && driverPose.UsesProceduralTransition;
            if (seatTransitionEntering)
            {
                Transform target = SeatForIndex(transitionSeatIndex);
                if (target)
                {
                    endPosition = target.position;
                    endRotation = transform.rotation;
                }
            }

            if (IsSimpleSeatTransition)
            {
                UpdateSimpleSeatTransition(t, endPosition, endRotation);
                if (t >= 1f) FinishSeatTransition();
                return;
            }

            Vector3 doorway = DoorwayForSeat(transitionSeatIndex);
            float side = transitionSeatIndex == 0 || transitionSeatIndex == 2 ? -1f : 1f;
            Quaternion doorwayRotation = transform.rotation * Quaternion.Euler(0f, -side * 58f, 0f);
            Vector3 position;
            Quaternion rotation;
            if (seatTransitionEntering && proceduralDriver)
            {
                float approach = Mathf.SmoothStep(0f, 1f, t / .28f);
                float passage = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.28f, .78f, t));
                if (t < .28f) position = Vector3.Lerp(transitionStartPosition, transitionApproachPosition, approach);
                else
                {
                    Vector3 first = transitionApproachPosition - transform.right * (side * .10f);
                    Vector3 second = doorway - transform.right * (side * .12f);
                    float remain = 1f - passage;
                    position = remain * remain * remain * transitionApproachPosition
                        + 3f * remain * remain * passage * first
                        + 3f * remain * passage * passage * second
                        + passage * passage * passage * endPosition;
                }
                Quaternion facingIn = Quaternion.Euler(0f, transform.eulerAngles.y - side * 90f, 0f);
                rotation = t < .28f ? Quaternion.Slerp(transitionStartRotation, facingIn, approach)
                    : Quaternion.Slerp(facingIn, endRotation,
                        Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.40f, .86f, t)));
            }
            else if (seatTransitionEntering)
            {
                // Approach the actual opening, duck through it, then settle before
                // the arms acquire the controls. The root never cuts across a door panel.
                float approach = Mathf.SmoothStep(0f, 1f, t / .34f);
                float inside = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.34f, .80f, t));
                position = t < .34f ? Vector3.Lerp(transitionStartPosition, doorway, approach)
                    : Vector3.Lerp(doorway, endPosition, inside);
                rotation = t < .34f ? Quaternion.Slerp(transitionStartRotation, doorwayRotation, approach)
                    : Quaternion.Slerp(doorwayRotation, endRotation, inside);
            }
            else
            {
                // One continuous passage through the opening avoids stopping at the
                // sill and starting a second movement. Turn toward the exterior once.
                float travel = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.05f, .98f, t));
                Vector3 first = transitionStartPosition + transform.right * (side * .18f);
                Vector3 second = doorway + transform.right * (side * .15f);
                float remain = 1f - travel;
                position = remain * remain * remain * transitionStartPosition
                    + 3f * remain * remain * travel * first
                    + 3f * remain * travel * travel * second
                    + travel * travel * travel * endPosition;
                rotation = Quaternion.Slerp(transitionStartRotation, endRotation,
                    Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.05f, .76f, t)));
            }
            localPlayer.transform.SetPositionAndRotation(
                position, rotation);

            if (seatedAnimator && proceduralDriver)
            {
                // Sample the in-place clip on the same clock as the root traversal.
                // DriverPose adds cabin clearance and final control contacts.
                seatedAnimator.speed = 0f;
                float clipTime = seatTransitionEntering
                    ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.12f, .90f, t))
                    : Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.10f, .92f, t));
                seatedAnimator.Play(seatTransitionEntering ? sitStateName : standStateName, 0, Mathf.Min(.999f, clipTime));
                seatedAnimator.Update(0f);
                if (seatTransitionEntering && t >= .98f)
                {
                    seatedAnimator.Play("VehicleDriveIdle", 0, 0f);
                    seatedAnimator.Update(0f);
                }
                if (!seatTransitionEntering) exitLocomotionBlending = true;
            }
            else if (seatedAnimator)
            {
                // The imported sit/stand state speeds are authored for a different
                // motion. Sample by doorway progress so the body and root cannot race.
                float clipTime = seatTransitionEntering
                    ? Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0f, .66f, t))
                    : Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.34f, .95f, t));
                if (!seatTransitionEntering && t >= .84f)
                {
                    // Hand the in-place stand clip off to locomotion before the
                    // traversal ends so the crossfade seam stays hidden.
                    if (!exitLocomotionBlending)
                    {
                        seatedAnimator.SetFloat("MoveX", 0f);
                        seatedAnimator.SetFloat("MoveZ", 0f);
                        seatedAnimator.SetFloat("Speed", 0f);
                        seatedAnimator.SetFloat("Run", 0f);
                        seatedAnimator.CrossFadeInFixedTime("Locomotion", .16f, 0);
                        exitLocomotionBlending = true;
                    }
                    seatedAnimator.speed = 1f;
                    seatedAnimator.Update(Time.deltaTime);
                    seatedAnimator.speed = 0f;
                }
                else
                {
                    seatedAnimator.speed = 0f;
                    seatedAnimator.Play(seatTransitionEntering ? sitStateName : standStateName, 0, Mathf.Min(.99f, clipTime));
                    seatedAnimator.Update(0f);
                }
                }

            // The traversal clock owns completion. Replaying a sampled stand
            // state can leave an Animator transition pending indefinitely.
            if (t >= 1f)
                FinishSeatTransition();
        }

        void UpdateSimpleSeatTransition(float progress, Vector3 destination, Quaternion rotation)
        {
            // A short cubic passage uses the actual doorway without stopping there.
            // Body pose blends separately; no sit/stand animation or root motion is sampled.
            float travel = Mathf.SmoothStep(0f, 1f, progress);
            Vector3 doorway = DoorwayForSeat(transitionSeatIndex);
            Vector3 first = Vector3.Lerp(transitionStartPosition, doorway, .65f);
            Vector3 second = Vector3.Lerp(doorway, destination, .35f);
            float remain = 1f - travel;
            Vector3 position = remain * remain * remain * transitionStartPosition
                + 3f * remain * remain * travel * first
                + 3f * remain * travel * travel * second
                + travel * travel * travel * destination;
            localPlayer.transform.SetPositionAndRotation(position,
                Quaternion.Slerp(transitionStartRotation, rotation, travel));
            if (seatedAnimator)
            {
                seatedAnimator.speed = 0f;
                if (!seatTransitionEntering)
                {
                    seatedAnimator.SetFloat("MoveX", 0f);
                    seatedAnimator.SetFloat("MoveZ", 0f);
                    seatedAnimator.SetFloat("Speed", 0f);
                    seatedAnimator.SetFloat("Run", 0f);
                }
                seatedAnimator.Play(seatTransitionEntering ? "VehicleDriveIdle" : "Locomotion", 0, 0f);
                seatedAnimator.Update(0f);
            }
        }

        Vector3 DoorwayForSeat(int seat)
        {
            Transform target = SeatForIndex(seat);
            Transform entry = EntryForSeat(seat);
            if (!target || !entry) return transform.position;
            float side = seat == 0 || seat == 2 ? -1f : 1f;
            Vector3 local = transform.InverseTransformPoint(target.position);
            Vector3 entryLocal = transform.InverseTransformPoint(entry.position);
            local.x += side * .62f;
            local.y = Mathf.Lerp(local.y, entryLocal.y, .4f);
            local.z = Mathf.Lerp(local.z, entryLocal.z, .5f);
            return transform.TransformPoint(local);
        }

        // Sendero retains the recovered controller, whose capsule root is centred rather than at the feet.
        float SenderoRootHeightAboveFeet => localCharacterController ? Mathf.Max(0f, (localCharacterController.height * .5f - localCharacterController.center.y) * Mathf.Abs(localPlayer.transform.lossyScale.y)) : 0f;

        bool TryAdjacentSafeExit(int seat, Quaternion exitRotation, out Vector3 position)
        {
            position = default;
            Transform seatRoot = SeatForIndex(seat);
            if (!seatRoot) return false;
            float side = seat == 0 || seat == 2 ? -1f : 1f;
            Vector3 seatLocal = transform.InverseTransformPoint(seatRoot.position);
            float radius = localCharacterController ? localCharacterController.radius : .30f;
            float bodyHalfWidth = .91f;
            var shell = GetComponent<BoxCollider>();
            if (shell) bodyHalfWidth = Mathf.Max(bodyHalfWidth, Mathf.Abs(shell.center.x) + shell.size.x * .5f);
            // All candidates belong to this seat's doorway. An obstructed exit has
            // no fallback to a distant marker, the other side, or another door.
            // Rear panels extend farther out when open. Include standing points
            // beyond their outer edge, still beside this seat's own doorway.
            foreach (float extra in new[] { .08f, .23f, .38f, .53f, .68f })
            foreach (float rearward in new[] { .20f, .36f, .52f })
            {
                Vector3 candidate = transform.TransformPoint(new Vector3(
                    side * (bodyHalfWidth + radius + extra), seatLocal.y, seatLocal.z - rearward));
                int count = Physics.RaycastNonAlloc(candidate + Vector3.up * 2f, Vector3.down,
                    interactionHits, 4f, ~0, QueryTriggerInteraction.Ignore);
                if (count == interactionHits.Length) continue;
                System.Array.Sort(interactionHits, 0, count, RaycastHitDistanceComparer.Instance);
                bool grounded = false;
                for (int index = 0; index < count; index++)
                {
                    Collider hit = interactionHits[index].collider;
                    if (IsOwnExitCollider(hit)) continue;
                    if (Vector3.Dot(interactionHits[index].normal, Vector3.up) < .45f) break;
                    candidate.y = interactionHits[index].point.y + .05f + SenderoRootHeightAboveFeet;
                    grounded = true;
                    break;
                }
                if (!grounded) continue;
                Vector3 candidateLocal = transform.InverseTransformPoint(candidate);
                Vector3 expectedFloor = transform.TransformPoint(new Vector3(
                    candidateLocal.x, standingRootHeightFromCar, candidateLocal.z));
                if (Mathf.Abs(candidate.y - expectedFloor.y) > .45f) continue;
                // The passage crosses the cabin, but the final standing capsule
                // must clear the car itself, including its fully open door.
                if (!ExitCapsuleCorridorClear(candidate, candidate, exitRotation, false)) continue;
                Vector3 doorway = DoorwayForSeat(seat);
                Vector3 cabin = seatRoot.position;
                doorway.y = cabin.y = candidate.y;
                if (!ExitCapsuleCorridorClear(cabin, doorway, exitRotation)
                    || !ExitCapsuleCorridorClear(doorway, candidate, exitRotation)) continue;
                position = candidate;
                return true;
            }
            return false;
        }

        bool IsOwnExitCollider(Collider collider)
        {
            if (!collider) return true;
            if (collider.GetComponentInParent<DroppedFlashlightPickup>()) return true;
            Transform owner = collider.transform;
            return owner == transform || owner.IsChildOf(transform)
                || (localPlayer && (owner == localPlayer.transform || owner.IsChildOf(localPlayer.transform)));
        }

        bool ExitCapsuleCorridorClear(Vector3 start, Vector3 end, Quaternion rotation, bool ignoreVehicle = true)
        {
            Vector3 scale = localPlayer ? localPlayer.transform.lossyScale : Vector3.one;
            scale = new Vector3(Mathf.Abs(scale.x), Mathf.Abs(scale.y), Mathf.Abs(scale.z));
            float radius = (localCharacterController ? localCharacterController.radius : .30f)
                * Mathf.Max(scale.x, scale.z);
            float height = (localCharacterController ? localCharacterController.height : 1.8f) * scale.y;
            Vector3 centre = Vector3.Scale(localCharacterController ? localCharacterController.center : Vector3.up * .9f, scale);
            float segment = Mathf.Max(0f, height * .5f - radius);
            Vector3 bottom = start + rotation * centre - Vector3.up * segment;
            Vector3 top = bottom + Vector3.up * (2f * segment);
            const float clearance = .025f;
            int count = Physics.OverlapCapsuleNonAlloc(bottom, top, radius + clearance,
                exitClearanceHits, ~0, QueryTriggerInteraction.Ignore);
            if (count == exitClearanceHits.Length) return false;
            for (int index = 0; index < count; index++)
                if (!IgnoreExitQueryCollider(exitClearanceHits[index], ignoreVehicle)) return false;

            Vector3 travel = end - start;
            if (travel.sqrMagnitude < .000001f) return true;
            count = Physics.CapsuleCastNonAlloc(bottom, top, radius + clearance,
                travel.normalized, exitCorridorHits, travel.magnitude, ~0, QueryTriggerInteraction.Ignore);
            if (count == exitCorridorHits.Length) return false;
            for (int index = 0; index < count; index++)
                if (!IgnoreExitQueryCollider(exitCorridorHits[index].collider, ignoreVehicle)) return false;

            count = Physics.OverlapCapsuleNonAlloc(bottom + travel, top + travel, radius + clearance,
                exitClearanceHits, ~0, QueryTriggerInteraction.Ignore);
            if (count == exitClearanceHits.Length) return false;
            for (int index = 0; index < count; index++)
                if (!IgnoreExitQueryCollider(exitClearanceHits[index], ignoreVehicle)) return false;
            return true;
        }

        bool IgnoreExitQueryCollider(Collider collider, bool ignoreVehicle)
        {
            if (!collider) return true;
            if (collider.GetComponentInParent<DroppedFlashlightPickup>()) return true;
            Transform hit = collider.transform;
            if (localPlayer && (hit == localPlayer.transform || hit.IsChildOf(localPlayer.transform))) return true;
            return ignoreVehicle && (hit == transform || hit.IsChildOf(transform));
        }

        Vector3 AdjacentExitPosition(int seat, Vector3 fallback)
        {
            // Imported entry markers are interaction approach points, almost two
            // metres from the centre. A seated exit is one step beside the opening.
            Transform seatRoot = SeatForIndex(seat);
            if (!seatRoot) return fallback;
            float side = seat == 0 || seat == 2 ? -1f : 1f;
            Vector3 local = transform.InverseTransformPoint(seatRoot.position);
            float radius = localCharacterController ? localCharacterController.radius : .30f;
            float height = localCharacterController ? localCharacterController.height : 1.8f;
            Vector3 centre = localCharacterController ? localCharacterController.center : Vector3.up * .9f;
            float bodyHalfWidth = .91f;
            var shell = GetComponent<BoxCollider>();
            if (shell) bodyHalfWidth = Mathf.Max(bodyHalfWidth, Mathf.Abs(shell.center.x) + shell.size.x * .5f);
            foreach (float extra in new[] { .08f, .23f, .38f })
            foreach (float rearward in new[] { .20f, .36f })
            {
                Vector3 candidate = transform.TransformPoint(new Vector3(
                    side * (bodyHalfWidth + radius + extra), local.y, local.z - rearward));
                int count = Physics.RaycastNonAlloc(candidate + Vector3.up * 2f, Vector3.down,
                    interactionHits, 4f, ~0, QueryTriggerInteraction.Ignore);
                System.Array.Sort(interactionHits, 0, count, RaycastHitDistanceComparer.Instance);
                bool grounded = false;
                for (int i = 0; i < count; i++)
                {
                    Collider hit = interactionHits[i].collider;
                    if (!hit || hit.transform.IsChildOf(transform)
                        || hit.GetComponentInParent<LakeFirstPerson>()) continue;
                    if (hit.GetComponentInParent<DroppedFlashlightPickup>()) continue;
                    if (Vector3.Dot(interactionHits[i].normal, Vector3.up) < .45f) break;
                    candidate.y = interactionHits[i].point.y + .05f + SenderoRootHeightAboveFeet;
                    grounded = true;
                    break;
                }
                if (!grounded) continue;
                Vector3 standingCentre = candidate + Vector3.up * centre.y;
                float segment = Mathf.Max(0f, height * .5f - radius);
                bool blocked = false;
                foreach (var hit in Physics.OverlapCapsule(standingCentre - Vector3.up * segment,
                    standingCentre + Vector3.up * segment, radius, ~0, QueryTriggerInteraction.Ignore))
                {
                    if (!hit || hit.GetComponentInParent<LakeFirstPerson>()) continue;
                    if (hit.GetComponentInParent<DroppedFlashlightPickup>()) continue;
                    blocked = true;
                    break;
                }
                if (!blocked) return candidate;
            }
            return fallback;
        }

        void FinishSeatTransition()
        {
            if (!seatTransitionActive || !localPlayer) return;

            int seat = transitionSeatIndex;
            bool entering = seatTransitionEntering;
            if (reservedEntryDoor) reservedEntryDoor.ReleaseEntryPassage();
            reservedEntryDoor = null;
            seatTransitionActive = false;
            transitionSeatIndex = -1;

            if (entering)
            {
                Transform target = SeatForIndex(seat);
                localPlayer.transform.SetParent(transform, true);
                if (target)
                    localPlayer.transform.SetPositionAndRotation(target.position, transform.rotation);

                if (seatedAnimator)
                {
                    if (simpleSeatTransition || (seat == 0 && driverPose))
                    {
                        // Living driving idle loops under the procedural driver IK.
                        seatedAnimator.speed = seat == 0 ? 1f : 0f;
                        seatedAnimator.Play("VehicleDriveIdle", 0, 0f);
                        if (simpleSeatTransition) seatedAnimator.Update(0f);
                    }
                    else
                    {
                        seatedAnimator.speed = 0f;
                        seatedAnimator.Play(sitStateName, 0, .99f);
                        seatedAnimator.Update(0f);
                    }
                }

                if (vehicle && (!HorrorGame.Online.OnlineAuthority.IsOnline || seat == 0))
                    vehicle.SetDriverActive(seat == 0);
                if (simpleSeatTransition && driverPose) driverPose.ClearSimpleSeatPose();
                if (instantSeatTransfers)
                {
                    if (driverPose) driverPose.ApplyImmediateSeatPose();
                    if (localPlayer.eyes)
                    {
                        localPlayer.eyes.transform.localRotation = Quaternion.Euler(seatedPitch, seatedYaw, 0f);
                        if (seat == 0)
                            localPlayer.eyes.transform.position = (target ? target.position : localPlayer.transform.position)
                                + transform.TransformVector(stableEyeFromSeat);
                        else if (seatedHead)
                            localPlayer.eyes.transform.position = seatedHead.position
                                + transform.forward * seatedEyeForwardOffset + transform.up * seatedEyeVerticalOffset;
                    }
                    instantSettleStartedAt = Time.time;
                }

                return;
            }

            occupants[seat] = null;
            localSeatIndex = -1;

            localPlayer.transform.SetParent(originalPlayerParent, true);
            localPlayer.transform.SetPositionAndRotation(transitionEndPosition, transitionEndRotation);
            localPlayer.transform.localScale = originalPlayerLocalScale;

            if (localPlayer.eyes)
            {
                localPlayer.eyes.transform.localPosition = originalCameraLocalPosition;
                localPlayer.eyes.transform.localRotation = originalCameraLocalRotation;
                localPlayer.eyes.fieldOfView = originalCameraFieldOfView;
                localPlayer.eyes.nearClipPlane = originalCameraNearClipPlane;
            }

            if (seatedAnimator)
            {
                seatedAnimator.speed = 1f;
                if (!seatedAnimator.GetCurrentAnimatorStateInfo(0).IsName("Locomotion") || seatedAnimator.IsInTransition(0))
                    seatedAnimator.CrossFadeInFixedTime("Locomotion", .16f, 0);
            }

            SetLocalPlayerBodyCollidersEnabled(true);

            if (localCharacterController)
                localCharacterController.enabled = true;

            localPlayer.preserveCursorLockOnDisable = false;
            localPlayer.enabled = true;
            localPlayer.SetGameplayCursorLocked(true);
            localPlayer.SetLook(transitionEndRotation.eulerAngles.y, 0f);
            if (driverPose) driverPose.EndOccupancy();
            if (instantSeatTransfers)
            {
                if (seatedAnimator)
                {
                    seatedAnimator.Play("Locomotion", 0, 0f);
                    seatedAnimator.Update(0f);
                }
                instantSettleStartedAt = Time.time;
            }
        }

        public bool EnterCharacter(Transform character, int seatIndex)
        {
            if (!character || seatIndex < 0 || seatIndex > 3 || occupants[seatIndex]) return false;
            if (CabinServiceLocked) return false;
            var carried = character.GetComponent<PlayerObjectInteraction>();
            if (carried && carried.HeldObject && (carried.HeldObject.GetComponent<VehicleWheelItem>()
                || carried.HeldObject.GetComponent<VehicleWheelTool>() || !carried.HeldObject.canStow)) return false;

            Transform target = SeatForIndex(seatIndex);
            if (!target) return false;

            var remoteView = character.GetComponent<HorrorGame.Online.OnlineAvatarView>();
            if (remoteView && remoteView.CollisionCapsule) remoteView.CollisionCapsule.enabled = false;
            character.SetParent(transform, true);
            character.SetPositionAndRotation(target.position, transform.rotation);
            if(remoteView)remoteView.SnapToCurrentTransform();
            occupants[seatIndex] = character;
            return true;
        }

        public bool ReserveRemoteSeat(Transform character, int seatIndex)
        {
            if (!character || seatIndex < 0 || seatIndex > 3) return false;
            for (int i = 0; i < occupants.Length; i++)
                if (occupants[i] == character) return i == seatIndex;
            return EnterCharacter(character, seatIndex);
        }

        // Called only after the server grants this local actor the seat. Existing
        // entry/exit code retains camera, motor, pose and carry lifecycle ownership.
        public bool ApplyLocalSeat(int seatIndex)
        {
            if (seatIndex == localSeatIndex) return true;
            if (seatIndex < 0) return !LocalPlayerSeated || ExitLocalPlayer();
            return !LocalPlayerSeated && EnterLocalPlayer(seatIndex);
        }

        public int SeatForCharacter(Transform character)
        {
            for (int i = 0; i < occupants.Length; i++) if (occupants[i] == character) return i;
            return -1;
        }

        public bool ExitCharacter(Transform character)
        {
            if (!character) return false;

            for (int i = 0; i < occupants.Length; i++)
            {
                if (occupants[i] != character) continue;

                Transform exit = EntryForSeat(i);
                DoorForSeat(i)?.SetOpen(true);

                occupants[i] = null;
                character.SetParent(null, true);

                if (exit)
                    character.position = ComputeSafeExit(exit);

                character.rotation = Quaternion.Euler(0f, transform.eulerAngles.y, 0f);
                var remoteView = character.GetComponent<HorrorGame.Online.OnlineAvatarView>();
                if (remoteView && remoteView.CollisionCapsule) remoteView.CollisionCapsule.enabled = true;
                if(remoteView)remoteView.SnapToCurrentTransform();
                return true;
            }

            return false;
        }

        public Transform GetOccupant(int seatIndex)
        {
            return seatIndex >= 0 && seatIndex < occupants.Length
                ? occupants[seatIndex]
                : null;
        }
        public void ApplyOnlineOccupants(int[] peers,System.Func<int,Transform> playerOf,int localPeer)
        {
            if(!HorrorGame.Online.OnlineAuthority.IsClientReplica||peers.Length!=4)return;
            for(int n=0;n<4;n++)
            {
                if(n==localSeatIndex)continue;
                occupants[n]=peers[n]<0||peers[n]==localPeer?null:playerOf(peers[n]);
            }
        }

        public int FindNearestSeat(Vector3 worldPosition)
        {
            int best = -1;
            float bestDistance = interactionDistance;

            for (int i = 0; i < 4; i++)
            {
                Transform entry = EntryForSeat(i);
                if (!entry || occupants[i] != null) continue;

                float distance = FlatDistance(worldPosition, entry.position);
                if (distance < bestDistance)
                {
                    bestDistance = distance;
                    best = i;
                }
            }

            return best;
        }

        float GetTrunkInteractionDistance(Vector3 worldPosition)
        {
            if (!trunk) return float.PositiveInfinity;
            Collider lid = trunk.trunkLid ? trunk.trunkLid.GetComponent<Collider>() : null;
            if (lid && lid.enabled)
            {
                worldPosition.y = lid.bounds.center.y;
                return FlatDistance(worldPosition, lid.ClosestPoint(worldPosition));
            }
            return trunk.interactionPoint ? FlatDistance(worldPosition, trunk.interactionPoint.position) : float.PositiveInfinity;
        }

        bool TryGetTrunkLidAim(Camera cameraToUse, out Peugeot504RayInteractable target, out float distance)
        {
            target = null;
            distance = 0f;
            if (!trunk || !trunk.trunkLid) return false;
            BoxCollider lid = trunk.trunkLid.GetComponent<BoxCollider>();
            if (!lid || !lid.enabled) return false;
            // The target follows the actual lid, with a small aiming tolerance.
            // Restrict it to the rear/side approach and keep body/wall occlusion.
            if (Vector3.Dot(cameraToUse.transform.position - lid.bounds.center, transform.forward) > .6f) return false;
            Transform frame = lid.transform;
            Vector3 scale = frame.lossyScale;
            Bounds bounds = new Bounds(lid.center, lid.size);
            bounds.Expand(new Vector3(.20f / Mathf.Max(.00001f, Mathf.Abs(scale.x)),
                .20f / Mathf.Max(.00001f, Mathf.Abs(scale.y)), .20f / Mathf.Max(.00001f, Mathf.Abs(scale.z))));
            Ray ray = new Ray(cameraToUse.transform.position, cameraToUse.transform.forward);
            Ray local = new Ray(frame.InverseTransformPoint(ray.origin), frame.InverseTransformVector(ray.direction));
            if (!bounds.IntersectRay(local, out float localDistance)) return false;
            distance = Vector3.Distance(ray.origin, frame.TransformPoint(local.GetPoint(localDistance)));
            if (distance > aimInteractionDistance) return false;
            int count = Physics.RaycastNonAlloc(ray, trunkAimHits, distance, ~0, QueryTriggerInteraction.Ignore);
            if (count == trunkAimHits.Length) return false;
            for (int i = 0; i < count; i++)
            {
                Collider hit = trunkAimHits[i].collider;
                if (!hit || hit.isTrigger || hit.transform.IsChildOf(frame)) continue;
                if (localPlayer && hit.transform.IsChildOf(localPlayer.transform)) continue;
                return false;
            }
            target = frame.GetComponent<Peugeot504RayInteractable>();
            return target && target.kind == Peugeot504RayInteractableKind.Trunk && target.IsValidFor(this);
        }

        static float FlatDistance(Vector3 a, Vector3 b)
        {
            a.y = 0f;
            b.y = 0f;
            return Vector3.Distance(a, b);
        }

        Transform SeatForIndex(int i)
        {
            switch (i)
            {
                case 0: return driverSeat;
                case 1: return passengerFrontSeat;
                case 2: return passengerRearLeftSeat;
                case 3: return passengerRearRightSeat;
                default: return null;
            }
        }

        Transform EntryForSeat(int i)
        {
            switch (i)
            {
                case 0: return entryFrontLeft;
                case 1: return entryFrontRight;
                case 2: return entryRearLeft;
                case 3: return entryRearRight;
                default: return null;
            }
        }

        Peugeot504DoorController DoorForSeat(int i)
        {
            switch (i)
            {
                case 0: return doorFrontLeft;
                case 1: return doorFrontRight;
                case 2: return doorRearLeft;
                case 3: return doorRearRight;
                default: return null;
            }
        }

        Vector3 ComputeSafeExit(Transform exit)
        {
            if (!exit)
                return transform.position + transform.right * 1.55f + Vector3.up * 0.05f;

            Vector3 outward = exit.position - transform.position;
            outward.y = 0f;

            if (outward.sqrMagnitude < 0.001f)
                outward = transform.right;

            outward.Normalize();

            // EntryExit points already sit outside the body. Add enough room for the
            // player's CharacterController radius so re-enabling it cannot overlap the car.
            float extra = localCharacterController
                ? Mathf.Max(0.42f, localCharacterController.radius + 0.18f)
                : 0.48f;

            return exit.position + outward * extra + Vector3.up * 0.05f;
        }

        string SeatLabel(int seat)
        {
            switch (seat)
            {
                case 0: return "conductor";
                case 1: return "acompañante";
                case 2: return "pasajero trasero izquierdo";
                case 3: return "pasajero trasero derecho";
                default: return "asiento";
            }
        }

        public string GetContextPrompt()
        {
            ResolveLocalPlayer();
            if (!localPlayer) return string.Empty;
            if (DoorBlockedNoticeVisible) return blockedDoorNoticeText;
            var objectInteraction = localPlayer.GetComponent<PlayerObjectInteraction>();
            if (localSeatIndex < 0 && !seatTransitionActive && VehicleBatteryCharger.TryGetAimedContext(
                interactionCamera ? interactionCamera : localPlayer.eyes, objectInteraction,
                out _, out string chargerPrompt)) return chargerPrompt;
            if (localSeatIndex < 0 && !seatTransitionActive && wheelService
                && wheelService.TryGetContext(interactionCamera ? interactionCamera : localPlayer.eyes,
                    objectInteraction, out string wheelPrompt)) return wheelPrompt;
            if (localSeatIndex < 0 && !seatTransitionActive && batterySocket
                && batterySocket.TryGetContext(interactionCamera ? interactionCamera : localPlayer.eyes,
                    objectInteraction, out string batteryPrompt)) return batteryPrompt;
            if (localSeatIndex < 0 && objectInteraction && !objectInteraction.HeldObject)
            {
                var aimedObject = objectInteraction.GetAimedGrabbable();
                if (aimedObject && aimedObject.canGrab && aimedObject.GetComponent<VehicleBatteryItem>())
                    return "E  -  Agarrar batería";
                if (aimedObject && aimedObject.canGrab && aimedObject.GetComponent<VehicleWheelItem>())
                    return "E  -  Agarrar rueda";
                if (aimedObject && aimedObject.canGrab && aimedObject.GetComponent<VehicleWheelTool>())
                    return aimedObject.GetComponent<VehicleWheelTool>().kind == VehicleWheelTool.ToolKind.Jack
                        ? "E  -  Agarrar gato" : "E  -  Agarrar llave de rueda";
            }
            if (manualWindows)
            {
                string windowPrompt = manualWindows.GetPrompt(
                    interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
                if (!string.IsNullOrEmpty(windowPrompt)) return windowPrompt;
            }
            if (sunVisors)
            {
                string visorPrompt = sunVisors.GetPrompt(
                    interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
                if (!string.IsNullOrEmpty(visorPrompt)) return visorPrompt;
            }
            if (!seatTransitionActive && !Peugeot504OpeningGesture.IsBusy(this) && stereo)
            {
                string stereoPrompt = stereo.GetPrompt(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
                if (!string.IsNullOrEmpty(stereoPrompt)) return stereoPrompt;
            }
            if (!seatTransitionActive && !Peugeot504OpeningGesture.IsBusy(this) && dashboardControls)
            {
                string dashboardPrompt = dashboardControls.GetPrompt(
                    interactionCamera ? interactionCamera : localPlayer.eyes,
                    localPlayer.transform);
                if (!string.IsNullOrEmpty(dashboardPrompt)) return dashboardPrompt;
            }
            if (!seatTransitionActive && !Peugeot504OpeningGesture.IsBusy(this) && horn)
            {
                string hornPrompt = horn.GetPrompt(
                    interactionCamera ? interactionCamera : localPlayer.eyes,
                    localPlayer.transform);
                if (!string.IsNullOrEmpty(hornPrompt)) return hornPrompt;
            }
            if (!LocalPlayerSeated && Peugeot504OpeningGesture.ReachWasRejected(this))
                return "Acercate a la manija para abrir o cerrar";

            if (localSeatIndex >= 0)
            {
                Peugeot504DoorController ownDoor = DoorForSeat(localSeatIndex);
                Camera seatedCamera = interactionCamera ? interactionCamera : localPlayer.eyes;

                if (TryGetDirectSeatedDoor(out Peugeot504DoorController aimedDoor))
                {
                    if (aimedDoor.OpenAmount <= 0.05f && !CanOperateOpeningParts())
                        return "Detené completamente el auto para abrir la puerta";
                    return aimedDoor.WantsOpen ? "E  -  Cerrar puerta" : "E  -  Abrir puerta";
                }

                if (ownDoor && ownDoor.CanEnter && seatedCamera
                    && seatedCamera.transform.forward.y < -0.22f
                    && TryGetExteriorExitGround(out _))
                    return "E  -  Salir del auto";
            }

            if (TryGetAimedTarget(out Peugeot504RayInteractable target))
            {
                if (target.kind == Peugeot504RayInteractableKind.Trunk)
                {
                    if (localSeatIndex >= 0 || !trunk) return string.Empty;
                    if (GetTrunkInteractionDistance(localPlayer.transform.position) > trunkLidInteractionDistance) return string.Empty;
                    if (!trunk.IsOpen && !CanOperateOpeningParts())
                        return "Detené el auto para abrir el baúl";
                    return trunk.IsOpen ? "E  -  Cerrar baúl" : "E  -  Abrir baúl";
                }

                if (target.kind == Peugeot504RayInteractableKind.Hood)
                {
                    if (localSeatIndex >= 0 || !hood
                        || hood.InteractionDistanceFrom(localPlayer.transform.position) > hood.interactionDistance) return string.Empty;
                    if (!CanOperateOpeningParts()) return "Detené el auto para abrir el capot";
                    return hood.WantsOpen ? "E  -  Cerrar capot" : "E  -  Abrir capot";
                }

                int seat = target.seatIndex;
                if (target.kind == Peugeot504RayInteractableKind.Door)
                {
                    Peugeot504DoorController door = DoorForSeat(seat);
                    if (!door) return string.Empty;

                    if (localSeatIndex < 0 && GetDoorInteractionDistance(door) > doorPanelInteractionDistance)
                        return string.Empty;

                    if (localSeatIndex >= 0 && seat != localSeatIndex)
                        return string.Empty;

                    if (localSeatIndex < 0)
                    {
                        string cabinReason = GetLocalCabinDoorBlockReason(door);
                        if (!string.IsNullOrEmpty(cabinReason)) return cabinReason;
                    }

                    if (door.OpenAmount <= 0.05f && !CanOperateOpeningParts())
                        return "Detené completamente el auto para abrir la puerta";

                    return door.WantsOpen ? "E  -  Cerrar puerta" : "E  -  Abrir puerta";
                }

                if (localSeatIndex >= 0)
                    return string.Empty;

                string entryReason = GetLocalCabinAccessBlockReason();
                if (!string.IsNullOrEmpty(entryReason)) return entryReason;
                Peugeot504DoorController matchingDoor = DoorForSeat(seat);
                Transform entry = EntryForSeat(seat);
                if (!matchingDoor || !entry)
                    return string.Empty;

                if (!matchingDoor.CanEnter)
                    return matchingDoor.IsClosing ? "Esperá a que termine de cerrar la puerta" : "Abrí completamente la puerta primero";

                if (occupants[seat] != null)
                    return "Asiento ocupado";

                if (FlatDistance(localPlayer.transform.position, entry.position) > interactionDistance)
                    return "Acercate a la puerta";

                return "E  -  Subir como " + SeatLabel(seat);
            }

            if (localSeatIndex >= 0)
            {
                Peugeot504DoorController ownDoor = DoorForSeat(localSeatIndex);
                if (ownDoor && ownDoor.CanEnter && TryGetExteriorExitGround(out _))
                    return "E  -  Salir del auto";
                return string.Empty;
            }

            if (objectInteraction && objectInteraction.HeldObject && objectInteraction.HeldObject.GetComponent<VehicleBatteryItem>())
                return "E  -  Dejar batería";
            if (objectInteraction && objectInteraction.HeldObject && objectInteraction.HeldObject.GetComponent<VehicleWheelItem>())
            {
                var carriedWheel = objectInteraction.HeldObject.GetComponent<VehicleWheelItem>();
                if (wheelService && carriedWheel == wheelService.RemovedWheel)
                    return wheelService.CleanupRequired ? "Guardá la rueda vieja en el lugar marcado del baúl"
                        : "Apoyá la rueda vieja en el lugar marcado junto al auto";
                return "Colocá el repuesto en la rueda delantera derecha";
            }
            if (objectInteraction && objectInteraction.HeldObject && objectInteraction.HeldObject.GetComponent<VehicleWheelTool>())
            {
                var carriedTool = objectInteraction.HeldObject.GetComponent<VehicleWheelTool>();
                if (carriedTool.kind == VehicleWheelTool.ToolKind.Jack)
                    return wheelService && wheelService.CanPlaceJack ? "Colocá el gato en el punto marcado"
                        : "Guardá el gato en su lugar del baúl";
                return wheelService && wheelService.CanRestWrench ? "Apoyá la llave en el lugar marcado junto a la rueda"
                    : "Guardá la llave en su lugar del baúl";
            }
            return string.Empty;
        }

        void OnGUI()
        {
            if (!showInteractionPrompt || !Application.isPlaying)
                return;

            bool showingBlockedNotice = DoorBlockedNoticeVisible;
            if (showingBlockedNotice)
            {
                if (blockedNoticeStyle == null) blockedNoticeStyle = new GUIStyle();
                blockedNoticeStyle.alignment = TextAnchor.MiddleCenter;
                blockedNoticeStyle.fontSize = 16;
                blockedNoticeStyle.fontStyle = FontStyle.Normal;
                blockedNoticeStyle.normal.textColor = Color.white;
                float noticeWidth = Mathf.Min(330f, Screen.width - 24f);
                Rect noticeRect = new Rect((Screen.width - noticeWidth) * .5f,
                    Screen.height - 92f, noticeWidth, 34f);
                Color previousColor = GUI.color, previousContent = GUI.contentColor;
                bool previousEnabled = GUI.enabled;
                GUI.enabled = true;
                GUI.color = new Color(0f, 0f, 0f, .72f);
                GUI.DrawTexture(noticeRect, Texture2D.whiteTexture);
                GUI.color = GUI.contentColor = Color.white;
                GUI.Label(noticeRect, blockedDoorNoticeText, blockedNoticeStyle);
                GUI.enabled = previousEnabled;
                GUI.color = previousColor;
                GUI.contentColor = previousContent;
                return;
            }
            // The copilot sees E only while aiming at the permitted light switch.
            bool windowAimed = manualWindows && localPlayer && manualWindows.IsAimed(
                interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
            bool visorAimed = sunVisors && localPlayer && sunVisors.IsAimed(
                interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform);
            if (!showingBlockedNotice && LocalPlayerSeated && !windowAimed && !visorAimed && (localSeatIndex != 1 || !dashboardControls || !localPlayer
                || !dashboardControls.IsAimed(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform)))
                return;

            // The radio has its own three-action HUD, rather than a duplicate E prompt.
            if (!showingBlockedNotice && stereo && localPlayer && !HasPendingInteraction
                && !Peugeot504OpeningGesture.IsBusy(this)
                && stereo.IsAimed(interactionCamera ? interactionCamera : localPlayer.eyes, localPlayer.transform))
                return;

            string prompt = GetContextPrompt();
            if (string.IsNullOrEmpty(prompt))
                return;

            if (promptStyle == null)
            {
                promptStyle = new GUIStyle(GUI.skin.label)
                {
                    alignment = TextAnchor.MiddleCenter,
                    fontSize = 18,
                    fontStyle = FontStyle.Bold,
                    normal = { textColor = Color.white }
                };
            }
            // Editor hot reload can restore a non-null GUIStyle with default native state.
            promptStyle.alignment = TextAnchor.MiddleCenter;
            promptStyle.fontSize = 18;
            promptStyle.fontStyle = FontStyle.Bold;
            promptStyle.normal.textColor = Color.white;

            float width = Mathf.Min(760f, Screen.width - 40f);
            Rect rect = new Rect(
                (Screen.width - width) * 0.5f,
                Screen.height - 92f,
                width,
                42f);

            Color old = GUI.color;
            Color oldContent = GUI.contentColor;
            GUI.color = new Color(0f, 0f, 0f, 0.68f);
            GUI.Box(rect, GUIContent.none);
            GUI.color = GUI.contentColor = Color.white;
            promptStyle.hover.textColor = promptStyle.active.textColor = promptStyle.focused.textColor = Color.white;
            GUI.Label(rect, prompt, promptStyle);
            GUI.color = old;
            GUI.contentColor = oldContent;
        }

        sealed class RaycastHitDistanceComparer : System.Collections.Generic.IComparer<RaycastHit>
        {
            public static readonly RaycastHitDistanceComparer Instance = new RaycastHitDistanceComparer();
            public int Compare(RaycastHit a, RaycastHit b) => a.distance.CompareTo(b.distance);
        }

        public Vector3 SafeExitPositionForQA(int i) => ComputeSafeExit(EntryForSeat(i));
        public Transform SeatTargetForQA(int i) => SeatForIndex(i);
        public Transform EntryPointForQA(int i) => EntryForSeat(i);
        public Peugeot504DoorController DoorForQA(int i) => DoorForSeat(i);
        public bool ExteriorExitGroundForQA(out Vector3 point) => TryGetExteriorExitGround(out point);
    }
}



