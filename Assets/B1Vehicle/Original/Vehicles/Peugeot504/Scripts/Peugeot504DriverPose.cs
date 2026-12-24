using System.Collections.Generic;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>
    /// Single driver bone owner, including car-specific reference-based transitions.
    /// Calibrated limb solvers keep palms and shoe soles on the moving controls.
    /// </summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(700)]
    public sealed partial class Peugeot504DriverPose : MonoBehaviour
    {
        public Peugeot504VehicleController vehicle;
        public Peugeot504OccupantSystem occupants;
        public Vector3 ignitionApproachLocal = Vector3.forward;
        [Tooltip("Use the left hand for an ignition mounted on the left side of the column.")]
        public bool ignitionUsesLeftHand;
        [Header("Driver fit (metres relative to the seat root)")]
        public Vector3 pelvisFromSeat = new Vector3(0f, .48f, -.17f);
        [Range(-25f, 30f)] public float torsoForwardLean = 8f;
        [Range(0f, .08f)] public float shoulderProtraction = .05f;
        [Range(0f, 30f)] public float maximumSteeringReachLean = 27f;
        [Range(.08f, .3f)] public float steeringGripRadius = .18f;
        [Tooltip("Rim plane along the steering column, in the car's metre space.")]
        public float steeringGripDepth;
        [Range(0f, 1f)] public float steeringGripHeight = .36f;
        [Range(.25f, 1.2f)] public float handbrakeGestureDuration = .80f;
        [Range(.1f, .4f)] public float footwellFloorHeight = .35f;
        public float cabinCranialTopHeight = 1.40f;
        [Tooltip("Optional torso sway while driving. Zero keeps the driver steady through steering; hand contact remains solved.")]
        [Range(0f, 1f)] public float drivingBodySway = 0f;
        [Header("Passenger fit (physical metres relative to each seat root)")]
        public Vector3 passengerFrontPelvisFromSeat = new Vector3(0f, .50f, -.12f);
        public Vector3 passengerRearPelvisFromSeat = new Vector3(0f, .54f, -.055f);
        [Range(0f, 25f)] public float passengerFrontBackrestRecline = 18f;
        [Range(0f, 45f)] public float passengerRearBackrestRecline = 31f;
        [Range(0f, 20f)] public float passengerRearPelvicRecline = 12f;
        [Range(0f, 55f)] public float passengerDashboardReachLeanLimit = 55f;
        public float passengerFrontFootForward = .60f;
        public float passengerRearFootForward = .53f;
        public float passengerFrontFloorHeight = .375f;
        public float passengerRearFloorHeight = .204f;
        public float passengerFootLateral = .13f;
        [Range(0f, 90f)] public float passengerRearKneeForwardAngle = 45f;
        [Range(.35f, .8f)] public float passengerHandAlongThigh = .78f;
        [Range(.35f, .8f)] public float passengerRearHandAlongThigh = .46f;
        [Range(.3f, 1f)] public float passengerFingerRelaxation = .75f;
        [Range(.02f, .09f)] public float passengerHandThighClearance = .050f;
        [Range(0f, .05f)] public float passengerHandLateralRest = .04f;
        [Header("Reach gesture timing (seconds)")]
        [Range(.15f, .6f)] public float gestureReachIn = .35f;
        [Range(.2f, .8f)] public float gestureReachOut = .45f;
        [Range(.03f, .5f)] public float gearLeverAnticipation = .22f;
        [Range(.08f, .4f)] public float gearLeverMoveDuration = .20f;
        [Range(.03f, .5f)] public float handbrakeLeverAnticipation = .18f;
        [Range(.08f, .4f)] public float handbrakeLeverMoveDuration = .22f;
        [Header("Seat adjustment reference")]
        public Transform driverSeatVisual;
        public bool seatHeightReferenceCaptured;
        public Vector3 originalDriverSeatLocalPosition;

        public bool Active => animator && seatIndex >= 0;
        public float LeftHandContactError { get; private set; }
        public float RightHandContactError { get; private set; }
        public float LeftFootContactError { get; private set; }
        public float RightFootContactError { get; private set; }
        public float PassengerLeftHandSurfaceLift { get; private set; }
        public float PassengerRightHandSurfaceLift { get; private set; }
        public string RightHandAction { get; private set; } = "Wheel";
        public string LeftHandAction { get; private set; } = "Rest";
        public float WindowReachWeight { get; private set; }
        public float WindowContactError { get; private set; }
        public float WindowThumbContactError { get; private set; }
        public float WindowIndexContactError { get; private set; }
        public bool IsWindowGripReady => WindowReachWeight > .995f && WindowContactError < .025f
            && WindowThumbContactError < .012f && WindowIndexContactError < .012f;
        public float GearReachWeight { get; private set; }
        public float HandbrakeReachWeight { get; private set; }
        public float HandbrakeVisualBlend { get; private set; }
        public float DashboardReachWeight { get; private set; }
        public string DashboardAction { get; private set; } = "None";
        public float DashboardGestureElapsed => Mathf.Max(0f, dashboardElapsed);
        public float IgnitionIndexContactError { get; private set; }
        public float IgnitionThumbContactError { get; private set; }
        public float CurrentSteeringReachLean { get; private set; }
        public bool UsesProceduralTransition => Active && seatIndex == 0
            && (!occupants || !occupants.IsSimpleSeatTransition);
        public bool HasSimpleSeatEye { get; private set; }
        public Vector3 SimpleSeatedEyePosition { get; private set; }
        public Vector3 TransitionEyePosition { get; private set; }
        public float TransitionBodyProgress { get; private set; }
        public int GearVisualFrom { get; private set; }
        public int GearVisualTo { get; private set; }
        public float GearVisualBlend { get; private set; } = 1f;
        public bool GearGesturePending => manualShiftTimer >= 0f
            || (vehicle && vehicle.currentGear != previousGear);
        public float LeftClutchReach => leftClutchBlend;
        public float RightBrakeReach => rightBrakeBlend;
        public float ClutchFootContactDistance => Active && seatIndex == 0 && lastFootPoseValid
            ? Vector3.Distance(transform.TransformPoint(lastClutchBallLocal), clutch.Position) : float.PositiveInfinity;
        public bool ClutchFootReady => Active && vehicle && vehicle.CurrentClutchInput >= .999f
            && leftClutchBlend >= .99f && ClutchFootContactDistance < .004f;
        public Transform ExternalHandTarget { get; set; }
        public bool ExternalHandIsLeft { get; set; }
        public float ExternalHandWeight { get; set; }
        public float ExternalFingerWeight { get; set; }
        public Vector3 ExternalBodyOffset { get; set; }
        public float ExternalTorsoYaw { get; set; }
        public float ExternalTorsoRoll { get; set; }

        sealed class SimpleSeatBone
        {
            public Transform bone;
            public Vector3 position;
            public Quaternion rotation;
        }
        readonly List<SimpleSeatBone> simpleSeatBones = new List<SimpleSeatBone>();

        // Capture the rendered pose once, before changing the Animator state.
        // This class remains the only final bone writer during the short transfer.
        public void CaptureSimpleSeatPose()
        {
            ClearSimpleSeatPose();
            if (!animator || !animator.isHuman) return;
            var captured = new HashSet<Transform>();
            for (int index = 0; index < (int)HumanBodyBones.LastBone; index++)
            {
                Transform bone = animator.GetBoneTransform((HumanBodyBones)index);
                if (!bone || !captured.Add(bone)) continue;
                simpleSeatBones.Add(new SimpleSeatBone { bone = bone,
                    position = bone.localPosition, rotation = bone.localRotation });
            }
        }

        public void ClearSimpleSeatPose()
        {
            simpleSeatBones.Clear();
            HasSimpleSeatEye = false;
        }

        void BlendSimpleSeatPose()
        {
            float blend = Mathf.SmoothStep(0f, 1f, occupants.SeatTransitionProgress);
            foreach (SimpleSeatBone reference in simpleSeatBones)
            {
                if (!reference.bone) continue;
                reference.bone.localPosition = Vector3.Lerp(reference.position, reference.bone.localPosition, blend);
                reference.bone.localRotation = Quaternion.Slerp(reference.rotation, reference.bone.localRotation, blend);
            }
        }

        Animator animator;
        Animator calibratedAnimator;
        LakeFirstPerson movement;
        FlashlightAnimatorParameter flashlight;
        PlayerObjectInteraction interaction;
        PlayerObjectGrabAnimation grab;
        PackCharacterAnimation locomotion;
        SeatedCharacterVisibility seatedVisibility;
        bool grabWasEnabled, locomotionWasEnabled;
        int seatIndex = -1, objectLayer = -1, previousGear;
        bool previousHandbrake;
        float handbrakeTimer = -1f, manualShiftTimer = -1f, rightBrakeBlend, leftClutchBlend;
        float handbrakeVisualStart;
        Transform hips, spine, head;
        Transform leftClavicle, rightClavicle;
        Quaternion hipsFrame, spineFrame, headFrame;
        CalibratedHeadGaze headGaze;
        public float HeadGazeError => headGaze != null ? headGaze.ErrorDegrees : 0f;
        Quaternion leftClavicleReference, rightClavicleReference;
        Quaternion leftClavicleBeforeSeat, rightClavicleBeforeSeat;
        bool claviclesCaptured;
        Limb leftArm, rightArm, leftLeg, rightLeg;
        Limb ignitionIndex, ignitionThumb;
        Limb windowIndex, windowThumb;
        bool windowPinchIsLeft;
        Contact leftWheel, rightWheel, gear, handbrake, accelerator, brake, clutch;
        bool contactsBound;
        HumanPoseHandler poseHandler;
        HumanPose humanPose;
        readonly List<int> fingerMuscles = new List<int>();
        readonly List<BodyReference> bodyReferences = new List<BodyReference>();
        Vector3 standingHipOffset, standingEyeOffset, initialLeftBall, initialRightBall;
        Quaternion standingHipsFrame, initialLeftSole, initialRightSole;
        Vector3 lastLeftBall, lastRightBall, exitLeftBall, exitRightBall;
        Vector3 lastClutchBallLocal;
        Quaternion lastLeftSole, lastRightSole, exitLeftSole, exitRightSole;
        bool lastFootPoseValid, exitPosePrepared;
        float headTopPadding = .20f;
        Vector3 leftRimContact, leftOrdinaryContact;
        Vector3 rightRimContact, rightGearContact, rightHandbrakeContact, rightOrdinaryContact;
        Peugeot504DashboardControls dashboard;
        Peugeot504ManualWindows manualWindows;
        int windowGestureFrame = -1;
        float windowReachPhase;
        bool windowHandIsLeft;
        bool windowShoulderCaptured;
        bool passengerWindowPostureCaptured;
        float passengerWindowLean;
        Vector3 passengerLeftElbowHinge;
        readonly Vector3[] passengerWindowWrists = new Vector3[72];
        Vector3 windowShoulderLocal;
        Vector3 windowGripPoint, windowSpindleAxis;
        Quaternion windowGripFrame;
        Transform dashboardTarget, queuedDashboardTarget;
        string queuedDashboardAction;
        Vector3 dashboardContactLocal;
        float dashboardElapsed = -1f, dashboardReturnAt = -1f;
        bool dashboardSawCranking;
        float ignitionThumbSide;
        Transform rightIndexTipBone, rightThumbTipBone;
        Vector3 rightIndexTipLocal, rightThumbTipLocal;
        Transform leftIndexTipBone;
        Vector3 leftIndexTipLocal;
        Transform leftThumbTipBone;
        Vector3 leftThumbTipLocal;
        SkinnedMeshRenderer passengerLegSkin, passengerHandSkin;
        Mesh passengerLegMesh, passengerHandMesh;
        readonly List<Vector3> passengerLegVertices = new List<Vector3>();
        readonly List<Vector3> passengerHandVertices = new List<Vector3>();
        int[] passengerLegTriangles;
        bool[] passengerVertexIsLeft;
        const int PassengerSurfaceCells = 24;
        readonly List<int>[] passengerSurfaceBins = new List<int>[PassengerSurfaceCells * PassengerSurfaceCells];
        Vector2 passengerSurfaceMin, passengerSurfaceSize;
        bool passengerSurfaceReady;
        Peugeot504PassengerFloorSurface passengerFloorSurface;
        SkinnedMeshRenderer passengerFeetSkin;
        Mesh passengerFeetMesh;

        sealed class BodyReference
        {
            public Transform bone;
            public Vector3 position;
            public Quaternion rotation, seatedRotation;
            public bool seatedCore;
        }

        internal sealed class Limb
        {
            public Transform upper, lower, end;
            public Quaternion frameToBone;
            public Vector3 contactInBone;
            public Quaternion neutralWrist;
            public bool isHand;
            public float heelToBallLength;
        }

        struct Contact
        {
            public Transform parent;
            public Vector3 point;
            public Quaternion rotation;
            public Vector3 Position => parent.TransformPoint(point);
            public Quaternion Rotation => parent.rotation * rotation;
        }

        void Awake()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!occupants) occupants = GetComponent<Peugeot504OccupantSystem>();
            dashboard = GetComponent<Peugeot504DashboardControls>();
            manualWindows = GetComponent<Peugeot504ManualWindows>();
            BindControlContacts();
            // Cache rig axes before the first Animator evaluation, while the authored
            // skeleton is in its reference posture. Later entry from walking/crouch
            // must never redefine wrist, pelvis or shoe calibration.
            var visual = GameObject.Find(occupants ? occupants.seatedAnimatorName : "Player_Visual_UrbanMan");
            var character = visual ? visual.GetComponent<Animator>() : null;
            if (character && character.isHuman)
            {
                animator = character;
                CacheHumanFrames();
                calibratedAnimator = character;
                animator = null;
            }
        }

        void BindControlContacts()
        {
            if (contactsBound || !vehicle || !vehicle.steeringWheelVisual) return;
            Transform wheel = vehicle.steeringWheelVisual;
            // The imported steering shaft is local Z, independent of its FBX rotation/scale.
            float side = Mathf.Sqrt(1f - steeringGripHeight * steeringGripHeight);
            Vector3 leftRadius = new Vector3(-side, -steeringGripHeight, 0f);
            Vector3 rightRadius = new Vector3(side, -steeringGripHeight, 0f);
            // Radius is authored in the car's unscaled metre space. Including the
            // widened car's X scale here shrinks BOTH axes away from the real rim.
            float wheelUnits = transform.InverseTransformVector(wheel.TransformVector(Vector3.right)).magnitude;
            float localRadius = steeringGripRadius / Mathf.Max(.0001f, wheelUnits);
            leftWheel = new Contact { parent = wheel, point = leftRadius * localRadius,
                rotation = Quaternion.LookRotation(Vector3.back, -leftRadius) };
            rightWheel = new Contact { parent = wheel, point = rightRadius * localRadius,
                rotation = Quaternion.LookRotation(Vector3.back, -rightRadius) };
            leftWheel.point.z = rightWheel.point.z = steeringGripDepth / Mathf.Max(.0001f, wheelUnits);

            // Mesh-audited surface points, stored in each control's own local space.
            // Thus the original 100x FBX transforms never scale the human or offsets.
            // Store mesh-local coordinates directly. Awake order cannot accidentally
            // bind a rest-space position against an already raised/shifted control.
            Quaternion leverRest = Quaternion.Euler(305.714f, 180f, 180f);
            // The sphere centre is measured from the black knob, rather than the
            // old point near its upper cap. The hand cavity surrounds this centre.
            Vector3 gearCentre = new Vector3(.0000014f, -.0001120f, .0016297f)
                + Quaternion.Inverse(leverRest) * new Vector3(0f, -.0032f, -.001f) / vehicle.gearLeverVisual.lossyScale.x;
            gear = LocalContact(vehicle.gearLeverVisual, gearCentre,
                // The palm cups the top of the knob; its normal points toward
                // the knob below, rather than presenting the back of the hand.
                Quaternion.Inverse(leverRest) * Quaternion.LookRotation(Vector3.forward, Vector3.down));
            Vector3 handbrakeTop = new Vector3(0f, -.0020500f, .0007171f);
            Vector3 handleAxis = handbrakeTop.normalized;
            Vector3 gripDown = -Vector3.Cross(handleAxis, Vector3.right).normalized;
            // Fingers cross and curl under the handle; the thumb lies along it.
            // The diagonal approach keeps the wrist in line with the relaxed arm.
            Vector3 acrossHandle = (Vector3.right + gripDown).normalized;
            // Its measured upper grip is .030m high. Centre the cylinder within
            // the cup, leaving the longitudinal thumb clear of the hinge.
            Vector3 handbrakeCentre = handbrakeTop + new Vector3(0f, 0f, -.015f / vehicle.handbrakeLeverVisual.lossyScale.x);
            handbrake = LocalContact(vehicle.handbrakeLeverVisual, handbrakeCentre,
                Quaternion.LookRotation(acrossHandle, Vector3.Cross(acrossHandle, handleAxis)));
            accelerator = PedalContact(vehicle.acceleratorPedalVisual, new Vector3(.0004915f, .0011950f, -.0022923f), new Vector3(.026f, .410f, -.912f));
            brake = PedalContact(vehicle.brakePedalVisual, new Vector3(-.0000247f, .0010711f, -.0022717f), new Vector3(.069f, .244f, -.967f));
            clutch = PedalContact(vehicle.clutchPedalVisual, new Vector3(-.0004216f, .0010767f, -.0022174f), new Vector3(.130f, .152f, -.980f));
            contactsBound = true;
        }

        static Contact LocalContact(Transform parent, Vector3 point, Quaternion rotation)
        {
            return new Contact { parent = parent, point = point, rotation = rotation };
        }

        static Contact PedalContact(Transform parent, Vector3 point, Vector3 faceNormal)
        {
            Vector3 toeDirection = Vector3.Cross(Vector3.right, faceNormal).normalized;
            Quaternion soleFrame = Quaternion.LookRotation(toeDirection, faceNormal);
            return LocalContact(parent, point, Quaternion.Inverse(Quaternion.Euler(270f, 0f, 0f)) * soleFrame);
        }

        public void BeginOccupancy(Animator character, LakeFirstPerson player, int index)
        {
            if (Active) EndOccupancy();
            animator = character;
            movement = player;
            seatIndex = index;
            interaction = player ? player.GetComponent<PlayerObjectInteraction>() : null;
            if (interaction) interaction.SetVehiclePocketed(true);
            if (!animator) return;
            leftClavicle = animator.isHuman ? animator.GetBoneTransform(HumanBodyBones.LeftShoulder) : null;
            rightClavicle = animator.isHuman ? animator.GetBoneTransform(HumanBodyBones.RightShoulder) : null;
            if (leftClavicle) leftClavicleBeforeSeat = leftClavicle.localRotation;
            if (rightClavicle) rightClavicleBeforeSeat = rightClavicle.localRotation;
            claviclesCaptured = true;
            seatedVisibility = new SeatedCharacterVisibility(animator);
            flashlight = animator.GetComponent<FlashlightAnimatorParameter>();
            if (flashlight) flashlight.SetVehicleHandsOccupied(true);
            grab = animator.GetComponent<PlayerObjectGrabAnimation>();
            locomotion = animator.GetComponent<PackCharacterAnimation>();
            grabWasEnabled = grab && grab.enabled;
            locomotionWasEnabled = locomotion && locomotion.enabled;
            if (grab) grab.enabled = false;
            if (locomotion) locomotion.enabled = false;
            objectLayer = animator.GetLayerIndex("ObjectHold");
            if (objectLayer >= 0) animator.SetLayerWeight(objectLayer, 0f);
            if (!animator.isHuman) return;

            if (index == 0) BindControlContacts();
            if (calibratedAnimator != animator)
            {
                CacheHumanFrames();
                calibratedAnimator = animator;
            }
            else if (poseHandler == null)
                poseHandler = new HumanPoseHandler(animator.avatar, animator.transform);
            headGaze?.Reset();
            previousGear = vehicle.currentGear;
            ResetWindowGesture();
            previousHandbrake = vehicle.handbrakeEngaged;
            HandbrakeVisualBlend = handbrakeVisualStart = previousHandbrake ? 1f : 0f;
            manualShiftTimer = handbrakeTimer = -1f;
            ResetDashboardGesture();
            rightBrakeBlend = leftClutchBlend = 0f;
            CurrentSteeringReachLean = 0f;
            GearVisualFrom = GearVisualTo = vehicle.currentGear;
            GearVisualBlend = 1f;
            if (player && hips)
            {
                standingHipOffset = player.transform.InverseTransformPoint(hips.position);
                standingHipsFrame = Quaternion.Inverse(player.transform.rotation) * hips.rotation;
                standingEyeOffset = player.eyes ? player.transform.InverseTransformPoint(player.eyes.transform.position)
                    : new Vector3(0f, standingHipOffset.y + .72f, .1f);
                initialLeftBall = leftLeg.end.TransformPoint(leftLeg.contactInBone);
                initialRightBall = rightLeg.end.TransformPoint(rightLeg.contactInBone);
                initialLeftSole = leftLeg.end.rotation * Quaternion.Inverse(leftLeg.frameToBone);
                initialRightSole = rightLeg.end.rotation * Quaternion.Inverse(rightLeg.frameToBone);
            }
            lastFootPoseValid = exitPosePrepared = false;
        }

        public void CaptureSeatedReference()
        {
            // Occupant samples only the final seated key pose once. No translation,
            // piano arm motion or source-clip time is used by the transition.
            foreach (BodyReference reference in bodyReferences)
                if (reference.seatedCore) reference.seatedRotation = reference.bone.localRotation;
        }

        public void EndOccupancy()
        {
            RestoreCollarView();
            collarVisible = false;
            if (collarViewRenderer) collarViewRenderer.enabled = false;
            headGaze?.Reset();
            if (manualWindows && manualWindows.ActiveSeat == seatIndex) manualWindows.StopWinding();
            ResetWindowGesture();
            ClearSimpleSeatPose();
            if (claviclesCaptured)
            {
                if (leftClavicle) leftClavicle.localRotation = leftClavicleBeforeSeat;
                if (rightClavicle) rightClavicle.localRotation = rightClavicleBeforeSeat;
                claviclesCaptured = false;
            }
            seatedVisibility?.Dispose();
            seatedVisibility = null;
            if (interaction) interaction.SetVehiclePocketed(false);
            if (flashlight) flashlight.SetVehicleHandsOccupied(false);
            if (grab) grab.enabled = grabWasEnabled;
            if (locomotion) locomotion.enabled = locomotionWasEnabled;
            if (poseHandler != null) { poseHandler.Dispose(); poseHandler = null; }
            seatIndex = -1;
            ResetDashboardGesture();
            animator = null;
            GearReachWeight = HandbrakeReachWeight = 0f;
            CurrentSteeringReachLean = 0f;
            RightHandAction = "Wheel";
            ReleasePassengerContactMeshes();
        }

        void CacheHumanFrames()
        {
            Transform root = animator.transform;
            hips = animator.GetBoneTransform(HumanBodyBones.Hips);
            spine = animator.GetBoneTransform(HumanBodyBones.Spine);
            head = animator.GetBoneTransform(HumanBodyBones.Head);
            leftClavicle = animator.GetBoneTransform(HumanBodyBones.LeftShoulder);
            rightClavicle = animator.GetBoneTransform(HumanBodyBones.RightShoulder);
            if (leftClavicle) leftClavicleReference = leftClavicle.localRotation;
            if (rightClavicle) rightClavicleReference = rightClavicle.localRotation;
            hipsFrame = Quaternion.Inverse(root.rotation) * hips.rotation;
            spineFrame = spine ? Quaternion.Inverse(root.rotation) * spine.rotation : Quaternion.identity;
            headFrame = head ? Quaternion.Inverse(root.rotation) * head.rotation : Quaternion.identity;
            headGaze = new CalibratedHeadGaze(animator, root);
            leftArm = Arm(true);
            rightArm = Arm(false);
            leftLeg = Leg(true);
            rightLeg = Leg(false);
            rightRimContact = rightArm.contactInBone;
            leftRimContact = leftArm.contactInBone;
            leftOrdinaryContact = HandContact(leftArm, .62f, .012f);
            rightOrdinaryContact = HandContact(rightArm, .62f, .012f);
            rightGearContact = HandContact(rightArm, .62f, .021f);
            rightHandbrakeContact = HandContact(rightArm, .62f, .018f);
            rightIndexTipBone = animator.GetBoneTransform(HumanBodyBones.RightIndexDistal);
            rightThumbTipBone = animator.GetBoneTransform(HumanBodyBones.RightThumbDistal);
            rightIndexTipLocal = FingerTipLocal(rightIndexTipBone,
                animator.GetBoneTransform(HumanBodyBones.RightIndexIntermediate));
            rightThumbTipLocal = FingerTipLocal(rightThumbTipBone,
                animator.GetBoneTransform(HumanBodyBones.RightThumbIntermediate));
            leftIndexTipBone = animator.GetBoneTransform(HumanBodyBones.LeftIndexDistal);
            leftIndexTipLocal = FingerTipLocal(leftIndexTipBone,
                animator.GetBoneTransform(HumanBodyBones.LeftIndexIntermediate));
            leftThumbTipBone = animator.GetBoneTransform(HumanBodyBones.LeftThumbDistal);
            leftThumbTipLocal = FingerTipLocal(leftThumbTipBone,
                animator.GetBoneTransform(HumanBodyBones.LeftThumbIntermediate));
            windowIndex = windowThumb = null;
            bodyReferences.Clear();
            foreach (HumanBodyBones id in new[] { HumanBodyBones.Hips, HumanBodyBones.Spine,
                HumanBodyBones.Chest, HumanBodyBones.UpperChest, HumanBodyBones.Neck, HumanBodyBones.Head,
                HumanBodyBones.LeftShoulder, HumanBodyBones.RightShoulder })
            {
                Transform bone = animator.GetBoneTransform(id);
                if (!bone) continue;
                bodyReferences.Add(new BodyReference { bone = bone, position = bone.localPosition,
                    rotation = bone.localRotation, seatedRotation = bone.localRotation,
                    seatedCore = id == HumanBodyBones.Chest || id == HumanBodyBones.UpperChest || id == HumanBodyBones.Neck });
            }
            MeasureHeadTop();
            poseHandler = new HumanPoseHandler(animator.avatar, animator.transform);
            fingerMuscles.Clear();
            for (int i = 0; i < HumanTrait.MuscleCount; i++)
            {
                string name = HumanTrait.MuscleName[i];
                if (name.Contains("Stretched") || name.Contains("Spread")) fingerMuscles.Add(i);
            }
        }

        Vector3 HandContact(Limb arm, float palmFraction, float cavityDepth)
        {
            bool left = arm.end == animator.GetBoneTransform(HumanBodyBones.LeftHand);
            Transform index = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            Transform little = animator.GetBoneTransform(left ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal);
            if (!index || !little) return arm.contactInBone;
            Vector3 palmNormal = arm.end.rotation * Quaternion.Inverse(arm.frameToBone) * Vector3.up;
            Vector3 knuckles = (index.position + little.position) * .5f;
            return arm.end.InverseTransformPoint(Vector3.Lerp(arm.end.position, knuckles, palmFraction) + palmNormal * cavityDepth);
        }

        static Vector3 FingerTipLocal(Transform distal, Transform intermediate)
        {
            if (!distal || !intermediate) return Vector3.zero;
            // Preserve the actual finger axes from the calibrated skeleton. The
            // final phalanx continues the measured distal segment, never bone +Z.
            Vector3 segment = distal.position - intermediate.position;
            return distal.InverseTransformPoint(distal.position + segment * .70f);
        }

        void MeasureHeadTop()
        {
            if (!head) return;
            float top = Vector3.Dot(head.position, animator.transform.up);
            var mesh = new Mesh();
            foreach (SkinnedMeshRenderer skin in animator.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (!skin.gameObject.activeInHierarchy || !skin.sharedMesh) continue;
                skin.BakeMesh(mesh, true);
                foreach (Vector3 point in mesh.vertices)
                    top = Mathf.Max(top, Vector3.Dot(skin.transform.TransformPoint(point), animator.transform.up));
                mesh.Clear();
            }
            headTopPadding = Mathf.Max(.08f, top - Vector3.Dot(head.position, animator.transform.up));
            if (Application.isPlaying) Destroy(mesh);
            else DestroyImmediate(mesh);
        }

        Limb Arm(bool left)
        {
            Limb limb = CalibrateArm(animator, left);
            Transform index = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            Transform little = animator.GetBoneTransform(left ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal);
            if (index && little)
            {
                Vector3 palmNormal = limb.end.rotation * Quaternion.Inverse(limb.frameToBone) * Vector3.up;
                Vector3 knuckles = (index.position + little.position) * .5f;
                // The rim belongs at the finger roots, where the curled joints can
                // close behind it, rather than halfway down an otherwise open palm.
                limb.contactInBone = limb.end.InverseTransformPoint(Vector3.Lerp(limb.end.position, knuckles, .90f) + palmNormal * .012f);
            }
            return limb;
        }

        internal static Limb CalibrateArm(Animator animator, bool left)
        {
            var limb = new Limb {
                upper = animator.GetBoneTransform(left ? HumanBodyBones.LeftUpperArm : HumanBodyBones.RightUpperArm),
                lower = animator.GetBoneTransform(left ? HumanBodyBones.LeftLowerArm : HumanBodyBones.RightLowerArm),
                end = animator.GetBoneTransform(left ? HumanBodyBones.LeftHand : HumanBodyBones.RightHand)
            };
            Transform middle = animator.GetBoneTransform(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal);
            Transform index = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            Transform little = animator.GetBoneTransform(left ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal);
            Vector3 fingers = (middle ? middle.position : limb.end.position + limb.end.position - limb.lower.position) - limb.end.position;
            Transform thumb = animator.GetBoneTransform(left ? HumanBodyBones.LeftThumbProximal : HumanBodyBones.RightThumbProximal);
            Vector3 palm = index && little ? Vector3.Cross(index.position - little.position, fingers).normalized
                : Vector3.ProjectOnPlane(animator.transform.right * (left ? -1f : 1f), fingers.normalized).normalized;
            if (thumb && Vector3.Dot(palm, thumb.position - limb.end.position) < 0f) palm = -palm;
            Quaternion frame = Quaternion.LookRotation(fingers.normalized, palm.normalized);
            limb.frameToBone = Quaternion.Inverse(frame) * limb.end.rotation;
            limb.neutralWrist = limb.end.localRotation;
            limb.isHand = true;
            Vector3 center = index && little ? (index.position + little.position) * .5f
                : limb.end.position + fingers * .75f;
            limb.contactInBone = limb.end.InverseTransformPoint(Vector3.Lerp(limb.end.position, center, .62f) + palm * .012f);
            return limb;
        }

        Limb Leg(bool left)
        {
            var limb = new Limb {
                upper = animator.GetBoneTransform(left ? HumanBodyBones.LeftUpperLeg : HumanBodyBones.RightUpperLeg),
                lower = animator.GetBoneTransform(left ? HumanBodyBones.LeftLowerLeg : HumanBodyBones.RightLowerLeg),
                end = animator.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot)
            };
            Transform toes = animator.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
            Vector3 toe = toes ? toes.position - limb.end.position : animator.transform.forward * .16f;
            Quaternion toeFrame = Quaternion.LookRotation(toe.normalized, animator.transform.up);
            // Mesh-audited UrbanMan plantar points in the ankle-to-Toes frame.
            // The shoe's real sole rises in that frame; Toes is neither its sole
            // contact nor its physical long axis.
            Vector3 heel = new Vector3(0f, -.0932f, -.02f);
            Vector3 ball = new Vector3(0f, -.0147f, .14f);
            Quaternion shoeFrame = toeFrame * Quaternion.LookRotation(ball - heel, Vector3.up);
            limb.frameToBone = Quaternion.Inverse(shoeFrame) * limb.end.rotation;
            limb.contactInBone = limb.end.InverseTransformPoint(limb.end.position + toeFrame * ball);
            limb.heelToBallLength = Vector3.Distance(heel, ball);
            return limb;
        }

        void LateUpdate()
        {
            bool simple = Active && occupants && occupants.IsSimpleSeatTransition;
            if (simple && !occupants.IsEnteringSeat)
            {
                // Update sampled neutral locomotion. Blend out of the cached seated
                // pose without invoking seated IK or the original stand-up path.
                BlendSimpleSeatPose();
                seatedVisibility?.UpdateBounds();
                return;
            }
            ApplySeatedPose();
            FitVisorFingers();
            if (!simple) return;
            if (head)
            {
                SimpleSeatedEyePosition = head.position + transform.forward * occupants.seatedEyeForwardOffset
                    + transform.up * occupants.seatedEyeVerticalOffset;
                HasSimpleSeatEye = true;
            }
            Transform target = occupants.SeatTargetForQA(seatIndex);
            if (hips && target && movement)
                hips.position += movement.transform.position - target.position;
            BlendSimpleSeatPose();
            seatedVisibility?.UpdateBounds();
        }

        // Instant transfers acquire the same approved pose before returning to E's caller.
        public void ApplyImmediateSeatPose() => ApplySeatedPose();

        void FitVisorFingers()
        {
            if (!Active || !ExternalHandTarget || ExternalHandWeight < .8f) return;
            var visor = GetComponent<Peugeot504SunVisors>();
            if (!visor || !visor.TryGripPanel(ExternalHandTarget, out Transform panel, out Bounds bounds)) return;
            bool left = ExternalHandIsLeft;
            HumanBodyBones[] roots = left
                ? new[] { HumanBodyBones.LeftThumbProximal, HumanBodyBones.LeftIndexProximal,
                    HumanBodyBones.LeftMiddleProximal, HumanBodyBones.LeftRingProximal, HumanBodyBones.LeftLittleProximal }
                : new[] { HumanBodyBones.RightThumbProximal, HumanBodyBones.RightIndexProximal,
                    HumanBodyBones.RightMiddleProximal, HumanBodyBones.RightRingProximal, HumanBodyBones.RightLittleProximal };
            float blend = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.8f, 1f, ExternalHandWeight));
            for (int i = 0; i < roots.Length; i++)
            {
                Transform a = animator.GetBoneTransform(roots[i]);
                Transform b = animator.GetBoneTransform((HumanBodyBones)((int)roots[i] + 1));
                Transform c = animator.GetBoneTransform((HumanBodyBones)((int)roots[i] + 2));
                if (!a || !b || !c) continue;
                Vector3 pad = FingerTipLocal(c, b);
                Vector3 local = panel.InverseTransformPoint(c.TransformPoint(pad));
                local.x = Mathf.Clamp(local.x, bounds.min.x + .004f, bounds.max.x - .004f);
                local.y = i == 0 ? bounds.min.y - .004f : bounds.max.y + .004f;
                local.z = bounds.min.z + .003f;
                var finger = new Limb { upper = a, lower = b, end = c, contactInBone = pad, frameToBone = Quaternion.identity };
                // Curl around the free edge: fingertips touch opposite faces,
                // while the middle knuckles bend outside the panel perimeter.
                Vector3 outside = panel.TransformVector(Vector3.back).normalized;
                SolveContact(finger, panel.TransformPoint(local), c.rotation, outside, blend);
            }
        }

        public bool CanWindWindow(int seat)
        {
            return Active && seat == seatIndex && leftArm != null && rightArm != null
                && !(occupants && (occupants.IsSeatTransitioning || Peugeot504OpeningGesture.IsBusy(occupants)))
                && !(ExternalHandTarget && ExternalHandWeight > .001f)
                && DashboardReachWeight < .001f && dashboardElapsed < 0f && !queuedDashboardTarget
                && GearReachWeight < .001f && HandbrakeReachWeight < .001f;
        }

        void ResetWindowGesture()
        {
            windowReachPhase = WindowReachWeight = WindowContactError = 0f;
            WindowThumbContactError = WindowIndexContactError = 0f;
            windowShoulderCaptured = false; passengerWindowPostureCaptured = false;
            windowGestureFrame = -1;
        }

        void UpdateWindowGesture()
        {
            if (!manualWindows) manualWindows = GetComponent<Peugeot504ManualWindows>();
            bool winding = manualWindows && manualWindows.IsWinding && manualWindows.ActiveSeat == seatIndex;
            if (winding && !CanWindWindow(seatIndex))
            {
                manualWindows.StopWinding();
                winding = false;
            }
            if ((occupants && occupants.IsSeatTransitioning) || (ExternalHandTarget && ExternalHandWeight > .001f))
            {
                ResetWindowGesture();
                return;
            }
            Vector3 point = windowGripPoint, axis = windowSpindleAxis;
            bool hasGrip = manualWindows && manualWindows.TryGetCrankGrip(seatIndex, out point, out axis);
            if (hasGrip)
            {
                windowGripPoint = point;
                windowSpindleAxis = axis;
            }
            else if (winding)
            {
                manualWindows.StopWinding();
                winding = false;
            }
            windowHandIsLeft = seatIndex == 0 || seatIndex == 2;
            if (winding && !windowShoulderCaptured)
            {
                Limb arm = windowHandIsLeft ? leftArm : rightArm;
                // Acquire the ordinary seated shoulder once, before this reach.
                // Keeping it in car space follows vehicle motion without feeding
                // last frame's solved torso/shoulder back into wrist orientation.
                windowShoulderLocal = transform.InverseTransformPoint(arm.upper.position);
                windowShoulderCaptured = true;
            }
            if (windowGestureFrame != Time.frameCount)
            {
                windowGestureFrame = Time.frameCount;
                windowReachPhase = Mathf.MoveTowards(windowReachPhase, winding ? 1f : 0f,
                    Time.deltaTime / (winding ? .32f : .38f));
                WindowReachWeight = Mathf.SmoothStep(0f, 1f, windowReachPhase);
            }
            if (!hasGrip || WindowReachWeight < .001f)
            {
                WindowContactError = 0f;
                if (WindowReachWeight < .001f)
                {
                    if (!winding) { windowShoulderCaptured = false; passengerWindowPostureCaptured = false; }
                    if (LeftHandAction == "Window") LeftHandAction = seatIndex == 0 ? "Wheel" : "Rest";
                    if (RightHandAction == "Window") RightHandAction = seatIndex == 0 ? "Wheel" : "Rest";
                }
                return;
            }
            // Aim the palm-up hand naturally from the seated shoulder toward the
            // knob. The spindle describes the prop, not the wrist approach axis.
            Vector3 shoulder = transform.TransformPoint(windowShoulderLocal);
            // The rear crank is low and close. Follow the actual downward
            // approach there instead of forcing the wrist below a horizontal hand.
            Vector3 fingers = seatIndex != 0 ? windowGripPoint - shoulder
                : Vector3.ProjectOnPlane(windowGripPoint - shoulder, transform.up);
            if (fingers.sqrMagnitude < .000001f)
                fingers = Vector3.ProjectOnPlane(-windowSpindleAxis, transform.up);
            windowGripFrame = Quaternion.LookRotation(fingers.normalized, transform.up);
        }

        void SetWindowHandContact()
        {
            if (WindowReachWeight < .001f) return;
            Limb arm = windowHandIsLeft ? leftArm : rightArm;
            Vector3 palm = windowHandIsLeft ? leftOrdinaryContact : rightOrdinaryContact;
            // HumanPose establishes the pinch first. Use its pad midpoint to
            // place the wrist; the two pads are solved independently afterward.
            if (WindowReachWeight > .8f && TryWindowPinchCentre(windowHandIsLeft, out Vector3 centre))
                palm = Vector3.Lerp(palm, arm.end.InverseTransformPoint(centre),
                    Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.8f, 1f, WindowReachWeight)));
            arm.contactInBone = Vector3.Lerp(arm.contactInBone, palm, WindowReachWeight);
        }

        bool TryWindowPinchCentre(bool left, out Vector3 point)
        {
            point = Vector3.zero;
            Transform index = left ? leftIndexTipBone : rightIndexTipBone;
            Transform thumb = left ? leftThumbTipBone : rightThumbTipBone;
            if (!index || !thumb) return false;
            point = (index.TransformPoint(left ? leftIndexTipLocal : rightIndexTipLocal)
                + thumb.TransformPoint(left ? leftThumbTipLocal : rightThumbTipLocal)) * .5f;
            return true;
        }

        void SolveWindowPinch(bool left, float weight)
        {
            if (left != windowHandIsLeft || WindowReachWeight < .001f) return;
            WindowThumbContactError = WindowIndexContactError = float.PositiveInfinity;
            if (!manualWindows) return;
            Transform index = left ? leftIndexTipBone : rightIndexTipBone;
            Transform thumb = left ? leftThumbTipBone : rightThumbTipBone;
            if (!index || !thumb) return;
            if (windowIndex == null || windowPinchIsLeft != left || windowIndex.end != index)
            {
                windowPinchIsLeft = left;
                windowIndex = new Limb {
                    upper = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal),
                    lower = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexIntermediate : HumanBodyBones.RightIndexIntermediate),
                    end = index, contactInBone = left ? leftIndexTipLocal : rightIndexTipLocal,
                    frameToBone = Quaternion.identity };
                windowThumb = new Limb {
                    upper = animator.GetBoneTransform(left ? HumanBodyBones.LeftThumbProximal : HumanBodyBones.RightThumbProximal),
                    lower = animator.GetBoneTransform(left ? HumanBodyBones.LeftThumbIntermediate : HumanBodyBones.RightThumbIntermediate),
                    end = thumb, contactInBone = left ? leftThumbTipLocal : rightThumbTipLocal,
                    frameToBone = Quaternion.identity };
            }
            if (!windowIndex.upper || !windowIndex.lower || !windowThumb.upper || !windowThumb.lower) return;
            Vector3 indexPad = index.TransformPoint(windowIndex.contactInBone);
            Vector3 thumbPad = thumb.TransformPoint(windowThumb.contactInBone);
            Vector3 opposition = Vector3.ProjectOnPlane(thumbPad - indexPad, windowSpindleAxis).normalized;
            if (opposition.sqrMagnitude < .5f) opposition = windowGripFrame * Vector3.right;
            if (!manualWindows.TryGetCrankPinch(seatIndex, opposition, out Vector3 positive, out Vector3 negative)) return;
            float blend = weight * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.8f, 1f, WindowReachWeight));
            // The pad marker is under the skin. Keep its small measured soft-tissue
            // clearance outside the two actual mesh surfaces, not at the midpoint.
            Vector3 thumbTarget = positive + opposition * .003f;
            Vector3 indexTarget = negative - opposition * .003f;
            // The donor has a wider knob. Fit the wrist to both actual finger
            // reach envelopes before asking either small chain to close on it.
            Limb reachingArm = left ? leftArm : rightArm;
            if (WindowReachWeight > .995f)
            {
                Vector3 correction = FingerReachCorrection(windowIndex, indexTarget)
                    + FingerReachCorrection(windowThumb, thumbTarget);
                if (correction.sqrMagnitude > .000001f)
                    SolveContact(reachingArm, windowGripPoint + correction, windowGripFrame,
                        transform.TransformDirection(new Vector3(left ? -.45f : .5f, -.65f, -.1f)), weight);
            }
            Vector3 thumbPole = windowThumb.lower.position - windowThumb.upper.position;
            Vector3 indexPole = windowIndex.lower.position - windowIndex.upper.position;
            WindowThumbContactError = SolveContact(windowThumb, thumbTarget, thumb.rotation, thumbPole, blend);
            WindowIndexContactError = SolveContact(windowIndex, indexTarget, index.rotation, indexPole, blend);
        }

        static Vector3 FingerReachCorrection(Limb finger, Vector3 target)
        {
            Vector3 endTarget = target - finger.end.rotation * Vector3.Scale(finger.contactInBone, finger.end.lossyScale);
            Vector3 delta = endTarget - finger.upper.position;
            float length = Vector3.Distance(finger.upper.position, finger.lower.position)
                + Vector3.Distance(finger.lower.position, finger.end.position) - .003f;
            return delta.normalized * Mathf.Max(0f, delta.magnitude - length);
        }

        SeatedCollarGeometry seatedCollarGeometry;
        Animator collarCharacter;
        Mesh collarViewMesh;
        MeshRenderer collarViewRenderer;
        Material collarViewMaterial;
        Material[] collarOriginalMaterials, collarViewMaterials;
        Vector3[] collarVertices, collarNormals;
        bool collarVisible;

        public void UpdateSeatedNeckVisibility(bool visible)
        {
            collarVisible = false;
            if (!visible || !animator || !head || !movement || !movement.eyes) return;
            if (collarCharacter != animator || seatedCollarGeometry == null)
            {
                ReleaseCollarView();
                collarCharacter = animator;
                foreach (var skin in animator.GetComponentsInChildren<SkinnedMeshRenderer>())
                {
                    if (!skin.enabled || !skin.name.StartsWith("Torso_", System.StringComparison.Ordinal)) continue;
                    seatedCollarGeometry = new SeatedCollarGeometry(skin, head);
                    break;
                }
            }
            if (seatedCollarGeometry == null || !seatedCollarGeometry.TrySample(out Vector3[] points)) return;
            if (!collarViewRenderer)
            {
                var skin = seatedCollarGeometry.Skin;
                collarOriginalMaterials = skin.sharedMaterials;
                collarViewMaterials = (Material[])collarOriginalMaterials.Clone();
                collarViewMaterial = new Material(skin.sharedMaterial) { name = "FirstPerson_ClosedCloth", hideFlags = HideFlags.HideAndDontSave };
                collarViewMaterial.SetFloat("_Cull", 0f);
                collarViewMaterial.SetShaderPassEnabled("ShadowCaster", false);
                collarViewMaterials[0] = collarViewMaterial;
                var view = new GameObject("FirstPerson_CollarClosure");
                view.hideFlags = HideFlags.HideAndDontSave;
                view.transform.SetParent(skin.transform, false);
                view.layer = skin.gameObject.layer;
                collarViewMesh = new Mesh { name = "FirstPerson_ClothClosure", hideFlags = HideFlags.HideAndDontSave };
                collarViewMesh.MarkDynamic();
                view.AddComponent<MeshFilter>().sharedMesh = collarViewMesh;
                collarViewRenderer = view.AddComponent<MeshRenderer>();
                collarViewRenderer.sharedMaterial = collarViewMaterial;
                collarViewRenderer.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.ShadowsOnly;
                collarViewRenderer.allowOcclusionWhenDynamic = false;
                var perCamera = new MaterialPropertyBlock();
                perCamera.SetColor("_BaseColor", collarViewMaterial.GetColor("_BaseColor"));
                collarViewRenderer.SetPropertyBlock(perCamera);
                collarVertices = new Vector3[points.Length]; collarNormals = new Vector3[points.Length];
                var uv = new Vector2[points.Length];
                for (int i = 0; i < uv.Length; i++) uv[i] = seatedCollarGeometry.SurfaceUv;
                var triangles = new int[(points.Length - 2) * 3];
                for (int i = 1; i < points.Length - 1; i++)
                { int t = (i - 1) * 3; triangles[t] = 0; triangles[t + 1] = i; triangles[t + 2] = i + 1; }
                collarViewMesh.vertices = collarVertices; collarViewMesh.uv = uv; collarViewMesh.triangles = triangles;
            }
            if (points.Length != collarVertices.Length) return;
            Vector3 center = Vector3.zero, normal = Vector3.zero;
            foreach (Vector3 point in points) center += point;
            center /= points.Length;
            for (int i = 0; i < points.Length; i++) normal += Vector3.Cross(points[i] - center, points[(i + 1) % points.Length] - center);
            normal.Normalize(); if (Vector3.Dot(normal, head.position - center) < 0f) normal = -normal;
            Transform surface = collarViewRenderer.transform;
            for (int i = 0; i < points.Length; i++)
            { collarVertices[i] = surface.InverseTransformPoint(points[i]); collarNormals[i] = surface.InverseTransformDirection(normal); }
            collarViewMesh.vertices = collarVertices; collarViewMesh.normals = collarNormals; collarViewMesh.RecalculateBounds();
            collarViewRenderer.enabled = true;
            collarVisible = true;
        }

        void OnEnable()
        {
            UnityEngine.Rendering.RenderPipelineManager.beginCameraRendering += BeforeCollarCamera;
            UnityEngine.Rendering.RenderPipelineManager.endCameraRendering += AfterCollarCamera;
        }

        void BeforeCollarCamera(UnityEngine.Rendering.ScriptableRenderContext context, Camera camera)
        {
            bool show = collarVisible && occupants && occupants.LocalPlayerSeated && !occupants.IsSeatTransitioning
                && movement && camera == movement.eyes;
            if (collarViewRenderer) collarViewRenderer.shadowCastingMode = show
                ? UnityEngine.Rendering.ShadowCastingMode.Off : UnityEngine.Rendering.ShadowCastingMode.ShadowsOnly;
            if (seatedCollarGeometry != null && seatedCollarGeometry.Skin && collarOriginalMaterials != null)
                seatedCollarGeometry.Skin.sharedMaterials = show ? collarViewMaterials : collarOriginalMaterials;
        }

        void AfterCollarCamera(UnityEngine.Rendering.ScriptableRenderContext context, Camera camera) => RestoreCollarView();

        void RestoreCollarView()
        {
            if (collarViewRenderer) collarViewRenderer.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.ShadowsOnly;
            if (seatedCollarGeometry != null && seatedCollarGeometry.Skin && collarOriginalMaterials != null)
                seatedCollarGeometry.Skin.sharedMaterials = collarOriginalMaterials;
        }

        void ReleaseCollarView()
        {
            RestoreCollarView();
            seatedCollarGeometry?.Dispose(); seatedCollarGeometry = null;
            if (collarViewRenderer) Destroy(collarViewRenderer.gameObject);
            if (collarViewMesh) Destroy(collarViewMesh);
            if (collarViewMaterial) Destroy(collarViewMaterial);
            collarViewRenderer = null; collarViewMesh = null; collarViewMaterial = null;
            collarOriginalMaterials = collarViewMaterials = null;
            collarVisible = false;
        }

        public bool TryGetSeatedViewClearance(out Vector3 collar, out Vector3 chestForward)
        {
            collar = head ? head.position : transform.position;
            chestForward = spine
                ? (spine.rotation * Quaternion.Inverse(spineFrame)) * Vector3.forward
                : transform.forward;
            return occupants && occupants.LocalPlayerSeated && head && chestForward.sqrMagnitude > .9f;
        }

        void ApplyWindowReachLean(float weight)
        {
            if (!spine || WindowReachWeight < .001f) return;
            Limb arm = windowHandIsLeft ? leftArm : rightArm;
            Vector3 wrist = windowGripPoint - (windowGripFrame * arm.frameToBone)
                * Vector3.Scale(arm.contactInBone, arm.end.lossyScale);
            if (seatIndex == 0)
            {
                // Keep the approved driver reach and return unchanged.
                float reach = Vector3.Distance(arm.upper.position, arm.lower.position)
                    + Vector3.Distance(arm.lower.position, arm.end.position) - .025f;
                Quaternion lean = Peugeot504OpeningGesture.ReachLean(spine.position, arm.upper.position, wrist, reach, 20f);
                spine.rotation = Quaternion.Slerp(Quaternion.identity, lean, WindowReachWeight * weight) * spine.rotation;
                return;
            }
            Transform clavicle = windowHandIsLeft ? leftClavicle : rightClavicle;
            if (!passengerWindowPostureCaptured)
            {
                passengerWindowLean = PassengerWindowOrbitLean(arm, clavicle);
                // Finger pads finish closing during acquisition. Fit their final
                // wrist offset once, then hold this posture through every turn
                // and through the release blend, including an early E release.
                passengerWindowPostureCaptured = WindowReachWeight >= .999f;
            }
            spine.rotation = Quaternion.AngleAxis(passengerWindowLean * WindowReachWeight * weight,
                transform.right) * spine.rotation;
            ProtractShoulder(clavicle, arm,
                windowHandIsLeft ? leftClavicleReference : rightClavicleReference,
                (wrist - arm.upper.position).normalized, WindowReachWeight * weight, 20f);
        }

        float PassengerWindowOrbitLean(Limb arm, Transform clavicle)
        {
            Peugeot504ManualWindows.DoorWindow window = null;
            foreach (var candidate in manualWindows.windows)
                if (candidate.seatIndex == seatIndex) { window = candidate; break; }
            if (window == null || !window.crankPivot || !clavicle) return 0f;
            Transform crank = window.crankPivot;
            Matrix4x4 parent = crank.parent ? crank.parent.localToWorldMatrix : Matrix4x4.identity;
            Vector3 axis = window.crankAxis.sqrMagnitude > .000001f ? window.crankAxis.normalized : Vector3.right;
            Vector3 acquiredShoulder = transform.TransformPoint(windowShoulderLocal);
            Vector3 contact = arm.frameToBone * Vector3.Scale(arm.contactInBone, arm.end.lossyScale);
            for (int phase = 0; phase < passengerWindowWrists.Length; phase++)
            {
                Quaternion rotation = window.closedCrankLocalRotation
                    * Quaternion.AngleAxis(phase * (360f / passengerWindowWrists.Length), axis);
                Vector3 grip = (parent * Matrix4x4.TRS(crank.localPosition, rotation, crank.localScale))
                    .MultiplyPoint3x4(window.knobLocalPoint);
                Quaternion frame = Quaternion.LookRotation((grip - acquiredShoulder).normalized, transform.up);
                passengerWindowWrists[phase] = grip - frame * contact;
            }
            Vector3 pivot = spine.position;
            Vector3 shoulderOffset = arm.upper.position - pivot, clavicleOffset = clavicle.position - pivot;
            float reach = Vector3.Distance(arm.upper.position, arm.lower.position)
                + Vector3.Distance(arm.lower.position, arm.end.position) - .01f;
            float WorstDistanceAt(float angle)
            {
                Quaternion rotation = Quaternion.AngleAxis(angle, transform.right);
                Vector3 joint = pivot + rotation * clavicleOffset;
                Vector3 upper = pivot + rotation * shoulderOffset;
                Vector3 bone = upper - joint;
                float worst = 0f;
                foreach (Vector3 point in passengerWindowWrists)
                {
                    Quaternion advance = Quaternion.FromToRotation(bone,
                        bone + (point - upper).normalized * shoulderProtraction);
                    advance = Quaternion.RotateTowards(Quaternion.identity, advance, 20f);
                    worst = Mathf.Max(worst, (joint + advance * bone - point).sqrMagnitude);
                }
                return worst;
            }
            // Take one small forward posture that fits the ENTIRE circle. Only
            // the shoulder and arm then follow the knob; the trunk never chases it.
            float low = (seatIndex == 1 ? passengerFrontBackrestRecline : passengerRearBackrestRecline) + 4f;
            float squaredReach = reach * reach;
            float bestAngle = low, bestDistance = WorstDistanceAt(low);
            if (bestDistance <= squaredReach) return low;
            float first = low;
            for (int step = 1; step <= 24; step++)
            {
                float high = Mathf.Lerp(first, 55f, step / 24f);
                float distance = WorstDistanceAt(high);
                if (distance < bestDistance) { bestDistance = distance; bestAngle = high; }
                if (distance <= squaredReach)
                {
                    for (int refine = 0; refine < 10; refine++)
                    {
                        float middle = (low + high) * .5f;
                        if (WorstDistanceAt(middle) <= squaredReach) high = middle; else low = middle;
                    }
                    return high;
                }
                low = high;
            }
            // The ordinary readiness gate still owns permission to move glass.
            return bestAngle;
        }
        void BlendWindowGrip(bool left, ref Vector3 point, ref Quaternion frame)
        {
            if (WindowReachWeight < .001f || left != windowHandIsLeft) return;
            point = Vector3.Lerp(point, windowGripPoint, WindowReachWeight);
            frame = Quaternion.Slerp(frame, windowGripFrame, WindowReachWeight);
        }

        void RecordWindowContact(bool left)
        {
            if (WindowReachWeight < .001f || left != windowHandIsLeft) return;
            Limb arm = left ? leftArm : rightArm;
            WindowContactError = Vector3.Distance(arm.end.TransformPoint(arm.contactInBone), windowGripPoint);
            if (left) LeftHandAction = "Window"; else RightHandAction = "Window";
        }

        float WindowFingerTarget(string name, float ordinary)
        {
            if (WindowReachWeight < .001f || !name.StartsWith(windowHandIsLeft ? "Left" : "Right")) return ordinary;
            bool thumb = name.Contains("Thumb");
            bool index = name.Contains("Index");
            float grip = name.Contains("Spread") ? (thumb ? -.35f : -.08f)
                : thumb ? -.50f : index ? (name.Contains(" 1 Stretched") ? -.30f : -.50f)
                : name.Contains(" 1 Stretched") ? -.35f : -.55f;
            float closure = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.65f, 1f, WindowReachWeight));
            return Mathf.Lerp(ordinary, grip, closure);
        }

        void ApplySeatedPose()
        {
            if (Active) seatedVisibility?.UpdateBounds();
            if (!Active || !hips || !vehicle) return;
            UpdateWindowGesture();
            if (seatIndex != 0)
            {
                ApplyPassengerPose();
                return;
            }
            if (!contactsBound) return;
            float weight = occupants ? occupants.SeatedPoseWeight : 1f;
            float contactWeight = occupants ? occupants.ControlContactWeight : 1f;
            bool transitioning = occupants && occupants.IsSeatTransitioning && !occupants.IsSimpleSeatTransition;
            if (transitioning || (ExternalHandTarget && ExternalHandWeight > .001f))
                ResetDashboardGesture();
            UpdateActions();
            UpdateDashboardGesture();
            vehicle.ApplyGearLeverVisual(GearVisualFrom, GearVisualTo, GearVisualBlend);
            vehicle.ApplyHandbrakeVisual(HandbrakeVisualBlend);
            CurlFingers(contactWeight);
            // Place the tube at the roots of the fingers, where the palm and
            // proximal phalanges support it, rather than chasing distal pads.
            leftRimContact = HandContact(leftArm, .90f, .012f);
            rightRimContact = HandContact(rightArm, .90f, .012f);
            leftArm.contactInBone = ExternalHandTarget && ExternalHandIsLeft
                ? Vector3.Lerp(leftRimContact, leftOrdinaryContact, ExternalHandWeight) : leftRimContact;
            rightArm.contactInBone = Vector3.Lerp(rightRimContact, rightGearContact, GearReachWeight);
            Vector3 brakeCavity = rightHandbrakeContact;
            if (HandbrakeReachWeight > .001f && TryRightHandleCavity(out Vector3 cavity))
                brakeCavity = rightArm.end.InverseTransformPoint(cavity);
            rightArm.contactInBone = Vector3.Lerp(rightArm.contactInBone, brakeCavity, HandbrakeReachWeight);
            if (DashboardReachWeight > 0f)
            {
                Limb dashboardArm = DashboardUsesLeftHand ? leftArm : rightArm;
                dashboardArm.contactInBone = Vector3.Lerp(dashboardArm.contactInBone,
                    DashboardFingerContact(), DashboardReachWeight);
            }
            if (ExternalHandTarget && !ExternalHandIsLeft)
                rightArm.contactInBone = Vector3.Lerp(rightArm.contactInBone, rightOrdinaryContact, ExternalHandWeight);
            SetWindowHandContact();
            var openingGrip = GetComponent<Peugeot504OpeningGesture>();
            if (openingGrip && openingGrip.SeatedPullContact && ExternalHandTarget
                && TryHandCavity(ExternalHandIsLeft, out Vector3 pullCavity))
            {
                Limb pullArm = ExternalHandIsLeft ? leftArm : rightArm;
                pullArm.contactInBone = Vector3.Lerp(pullArm.contactInBone,
                    pullArm.end.InverseTransformPoint(pullCavity), ExternalHandWeight);
            }
            if (transitioning)
            {
                ApplyProceduralTransition(contactWeight);
                return;
            }
            if (weight <= .001f) return;

            Vector3 seat = occupants && occupants.driverSeat ? occupants.driverSeat.position : movement.transform.position;
            Quaternion bodyRotation = transform.rotation;
            Vector3 ride = occupants && !occupants.IsSeatTransitioning
                ? vehicle.CabinRideOffsetWorld : Vector3.zero;
            Vector3 pelvis = seat + bodyRotation * pelvisFromSeat + ExternalBodyOffset + ride;
            pelvis -= transform.up * (HandbrakeReachWeight * .02f);
            hips.position = Vector3.Lerp(hips.position, pelvis, weight);
            hips.rotation = Quaternion.Slerp(hips.rotation, bodyRotation * Quaternion.Euler(4f, 0f, 0f) * hipsFrame, weight);
            // Micro-sway while cruising: a faint torso roll with steering and a slow
            // breathing oscillation, scaled by speed. Only when both hands are on the
            // wheel so it never fights a reach gesture. Uses existing public inputs.
            float sway = 0f;
            if (GearReachWeight < .01f && HandbrakeReachWeight < .01f && DashboardReachWeight < .01f)
            {
                float speedFactor = Mathf.Clamp01(vehicle.SpeedKph / Mathf.Max(1f, vehicle.maxSpeedKph));
                sway = (Mathf.Clamp(vehicle.CurrentSteerInput, -1f, 1f) * 1.5f * speedFactor
                    + Mathf.Sin(Time.time * 1.6f) * .6f * speedFactor) * drivingBodySway;
            }
            if (spine)
            {
                // Turning toward the handbrake brings the right shoulder back and
                // the left shoulder toward the wheel. A large sideways bend alone
                // pulls the planted left hand out of reach.
                Quaternion torso = bodyRotation * Quaternion.Euler(torsoForwardLean + GearReachWeight * 12f,
                    GearReachWeight * 6f + HandbrakeReachWeight * 35f
                        + DashboardReachWeight * (DashboardUsesLeftHand ? -12f : 12f) + ExternalTorsoYaw,
                    GearReachWeight * 4f - HandbrakeReachWeight * 12f + ExternalTorsoRoll + sway) * spineFrame;
                spine.rotation = Quaternion.Slerp(spine.rotation, torso, weight);
            }
            ProtractShoulder(leftClavicle, leftArm, leftClavicleReference, bodyRotation * Vector3.forward, contactWeight);
            ProtractShoulder(rightClavicle, rightArm, rightClavicleReference, bodyRotation * Vector3.forward, contactWeight);

            WheelGrip(true, out Vector3 leftPoint, out Quaternion leftRotation);
            WheelGrip(false, out Vector3 rightWheelPoint, out Quaternion rightWheelRotation);
            if (spine && !transitioning && contactWeight > .99f)
            {
                bool leftOnWheel = !(ExternalHandTarget && ExternalHandIsLeft && ExternalHandWeight > .001f)
                    && !(WindowReachWeight > .001f && windowHandIsLeft)
                    && !(DashboardUsesLeftHand && DashboardReachWeight > .001f);
                bool rightOnWheel = GearReachWeight < .01f && HandbrakeReachWeight < .01f
                    && (DashboardUsesLeftHand || DashboardReachWeight < .001f)
                    && !(ExternalHandTarget && !ExternalHandIsLeft && ExternalHandWeight > .001f);
                float requiredLean = SteeringReachLean(bodyRotation * Vector3.right,
                    leftPoint, leftRotation, leftOnWheel, rightWheelPoint, rightWheelRotation, rightOnWheel);
                // Wheel motion already eases the required angle in. Never lag behind
                // a reach requirement: that would lift the palm off the rotating rim.
                // Ease the return instead, keeping a little elbow bend throughout.
                float reachResponse = 1f - Mathf.Exp(-12f * Time.deltaTime);
                CurrentSteeringReachLean = Mathf.Max(requiredLean,
                    Mathf.Lerp(CurrentSteeringReachLean, requiredLean, reachResponse));
                spine.rotation = Quaternion.AngleAxis(CurrentSteeringReachLean, bodyRotation * Vector3.right) * spine.rotation;
            }
            else CurrentSteeringReachLean = 0f;
            if (spine && DashboardReachWeight > .001f)
            {
                DashboardGrip(out Vector3 point, out Quaternion frame);
                Limb dashboardArm = DashboardUsesLeftHand ? leftArm : rightArm;
                Vector3 wrist = point - (frame * dashboardArm.frameToBone)
                    * Vector3.Scale(dashboardArm.contactInBone, dashboardArm.end.lossyScale);
                float reach = Vector3.Distance(dashboardArm.upper.position, dashboardArm.lower.position)
                    + Vector3.Distance(dashboardArm.lower.position, dashboardArm.end.position) - .025f;
                Quaternion lean = Peugeot504OpeningGesture.ReachLean(spine.position,
                    dashboardArm.upper.position, wrist, reach, 30f);
                spine.rotation = Quaternion.Slerp(Quaternion.identity, lean, DashboardReachWeight) * spine.rotation;
            }
            if (spine && ExternalHandTarget && ExternalHandWeight > .001f)
            {
                Limb reachingArm = ExternalHandIsLeft ? leftArm : rightArm;
                Quaternion wristRotation = ExternalHandTarget.rotation * reachingArm.frameToBone;
                Vector3 wrist = ExternalHandTarget.position
                    - wristRotation * Vector3.Scale(reachingArm.contactInBone, reachingArm.end.lossyScale);
                float reach = Vector3.Distance(reachingArm.upper.position, reachingArm.lower.position)
                    + Vector3.Distance(reachingArm.lower.position, reachingArm.end.position) - .025f;
                Quaternion lean = Peugeot504OpeningGesture.ReachLean(spine.position,
                    reachingArm.upper.position, wrist, reach,
                    occupants && Peugeot504OpeningGesture.IsBusy(occupants) ? 65f : 35f);
                spine.rotation = Quaternion.Slerp(Quaternion.identity, lean, ExternalHandWeight) * spine.rotation;
            }
            ApplyWindowReachLean(weight);
            if (head && movement && movement.eyes)
            {
                // Downward eye travel can continue past the safe head/neck bend.
                // Control gestures keep their existing torso/arm IK ownership.
                ApplyHeadGaze(weight);
            }
            SolveDriverHands(contactWeight);

            float response = 1f - Mathf.Exp(-14f * Time.deltaTime);
            rightBrakeBlend = Mathf.Lerp(rightBrakeBlend, vehicle.CurrentBrakeInput > .035f ? 1f : 0f, response);
            leftClutchBlend = Mathf.Lerp(leftClutchBlend, vehicle.CurrentClutchInput > .01f ? 1f : 0f, response);
            Vector3 rightFoot = Vector3.Lerp(accelerator.Position, brake.Position, rightBrakeBlend)
                + transform.up * (Mathf.Sin(rightBrakeBlend * Mathf.PI) * .025f);
            Quaternion rightShoe = PedalShoeRotation(rightLeg, rightFoot);
            RightFootContactError = SolveContact(rightLeg, rightFoot, rightShoe,
                transform.TransformDirection(new Vector3(-.10f, 1f, .25f)), contactWeight);
            Vector3 restingLeft = clutch.Position + transform.TransformVector(new Vector3(-.05f, -.045f, -.07f));
            Vector3 leftFoot = Vector3.Lerp(restingLeft, clutch.Position, leftClutchBlend);
            LeftFootContactError = SolveContact(leftLeg, leftFoot, PedalShoeRotation(leftLeg, leftFoot),
                transform.TransformDirection(new Vector3(-.25f, 1f, .2f)), contactWeight);
            lastLeftBall = leftLeg.end.TransformPoint(leftLeg.contactInBone);
            // Readiness is checked next Update: remove whole-car motion between frames.
            lastClutchBallLocal = transform.InverseTransformPoint(lastLeftBall);
            lastRightBall = rightLeg.end.TransformPoint(rightLeg.contactInBone);
            lastLeftSole = leftLeg.end.rotation * Quaternion.Inverse(leftLeg.frameToBone);
            lastRightSole = rightLeg.end.rotation * Quaternion.Inverse(rightLeg.frameToBone);
            lastFootPoseValid = true;
            exitPosePrepared = false;
        }

        void SolveDriverHands(float contactWeight)
        {
            WheelGrip(true, out Vector3 leftPoint, out Quaternion leftRotation);
            WheelGrip(false, out Vector3 rightPoint, out Quaternion rightRotation);
            if (ExternalHandTarget && ExternalHandIsLeft)
            {
                leftPoint = Vector3.Lerp(leftPoint, ExternalHandTarget.position, ExternalHandWeight);
                leftRotation = Quaternion.Slerp(leftRotation, ExternalHandTarget.rotation, ExternalHandWeight);
            }
            if (DashboardUsesLeftHand) BlendDashboardGrip(ref leftPoint, ref leftRotation);
            BlendWindowGrip(true, ref leftPoint, ref leftRotation);
            LeftHandContactError = SolveContact(leftArm, leftPoint, leftRotation,
                transform.TransformDirection(new Vector3(-.45f, -.65f, -.1f)), contactWeight);
            SolveWindowPinch(true, contactWeight);
            RecordWindowContact(true);
            rightPoint = Vector3.Lerp(rightPoint, gear.Position, GearReachWeight);
            rightRotation = Quaternion.Slerp(rightRotation, gear.Rotation, GearReachWeight);
            rightPoint = Vector3.Lerp(rightPoint, handbrake.Position, HandbrakeReachWeight);
            rightRotation = Quaternion.Slerp(rightRotation, handbrake.Rotation, HandbrakeReachWeight);
            rightPoint += transform.up * (Mathf.Sin(GearReachWeight * Mathf.PI) * .045f);
            if (!DashboardUsesLeftHand) BlendDashboardGrip(ref rightPoint, ref rightRotation);
            if (ExternalHandTarget && !ExternalHandIsLeft)
            {
                rightPoint = Vector3.Lerp(rightPoint, ExternalHandTarget.position, ExternalHandWeight);
                rightRotation = Quaternion.Slerp(rightRotation, ExternalHandTarget.rotation, ExternalHandWeight);
            }
            BlendWindowGrip(false, ref rightPoint, ref rightRotation);
            RightHandContactError = SolveContact(rightArm, rightPoint, rightRotation,
                transform.TransformDirection(Vector3.Lerp(new Vector3(.5f, -.65f, -.1f),
                    new Vector3(.6f, -.45f, -.35f), HandbrakeReachWeight)), contactWeight);
            SolveWindowPinch(false, contactWeight);
            RecordWindowContact(false);
            SolveIgnitionPinch(contactWeight);
            float leftWheelWeight = contactWeight * (1f - (DashboardUsesLeftHand ? DashboardReachWeight : 0f));
            float rightWheelWeight = contactWeight * (1f - Mathf.Max(GearReachWeight, HandbrakeReachWeight,
                DashboardUsesLeftHand ? 0f : DashboardReachWeight));
            if (WindowReachWeight > .001f)
            {
                if (windowHandIsLeft) leftWheelWeight *= 1f - WindowReachWeight;
                else rightWheelWeight *= 1f - WindowReachWeight;
            }
            if (ExternalHandTarget)
            {
                if (ExternalHandIsLeft) leftWheelWeight *= 1f - ExternalHandWeight;
                else rightWheelWeight *= 1f - ExternalHandWeight;
            }
            ApplyWheelFingerProfiles(leftWheelWeight, rightWheelWeight);
        }

        void SolveIgnitionPinch(float contactWeight)
        {
            IgnitionIndexContactError = IgnitionThumbContactError = 0f;
            if (DashboardAction != "Ignition" || !dashboardTarget || DashboardReachWeight < .65f) return;
            bool left = DashboardUsesLeftHand;
            Transform index = left ? leftIndexTipBone : rightIndexTipBone;
            Transform thumb = left ? leftThumbTipBone : rightThumbTipBone;
            Limb arm = left ? leftArm : rightArm;
            if (ignitionIndex == null || ignitionIndex.end != index)
            {
                ignitionIndex = new Limb { upper = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal),
                    lower = animator.GetBoneTransform(left ? HumanBodyBones.LeftIndexIntermediate : HumanBodyBones.RightIndexIntermediate), end = index,
                    contactInBone = left ? leftIndexTipLocal : rightIndexTipLocal, frameToBone = Quaternion.identity };
                ignitionThumb = new Limb { upper = animator.GetBoneTransform(left ? HumanBodyBones.LeftThumbProximal : HumanBodyBones.RightThumbProximal),
                    lower = animator.GetBoneTransform(left ? HumanBodyBones.LeftThumbIntermediate : HumanBodyBones.RightThumbIntermediate), end = thumb,
                    contactInBone = left ? leftThumbTipLocal : rightThumbTipLocal, frameToBone = Quaternion.identity };
            }
            if (!ignitionIndex.upper || !ignitionThumb.upper || !ignitionIndex.end || !ignitionThumb.end) return;
            // The key's flat bow lies in local XZ (3.6 mm thick in Y). Touch its
            // two broad faces, following its animated transform. A midpoint alone
            // cannot constrain a pinch: widely separated tips can average to zero.
            Vector3 centre = dashboardTarget.TransformPoint(dashboardContactLocal);
            Vector3 normal = Vector3.Cross(dashboardTarget.TransformVector(Vector3.forward),
                dashboardTarget.TransformVector(Vector3.right)).normalized;
            // Keep each pad on its original face throughout the turn. Choosing
            // again from the moving metacarpal can swap the pinch mid-rotation.
            if (ignitionThumbSide == 0f)
                ignitionThumbSide = Vector3.Dot(ignitionThumb.upper.position - centre, normal) >= 0f ? 1f : -1f;
            float halfThickness = dashboardTarget.TransformVector(Vector3.up * .0018f).magnitude + .003f;
            float weight = contactWeight * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.65f, 1f, DashboardReachWeight));
            IgnitionThumbContactError = SolveContact(ignitionThumb, centre + normal * (ignitionThumbSide * halfThickness),
                ignitionThumb.end.rotation, -arm.end.up, weight);
            IgnitionIndexContactError = SolveContact(ignitionIndex, centre - normal * (ignitionThumbSide * halfThickness),
                ignitionIndex.end.rotation, -arm.end.up, weight);
        }

        Quaternion PedalShoeRotation(Limb leg, Vector3 ball)
        {
            float height = Vector3.Dot(ball - transform.position, transform.up) - footwellFloorHeight;
            float pitchSine = Mathf.Clamp(height / Mathf.Max(.1f, leg.heelToBallLength), -.25f, .85f);
            Vector3 shoeForward = transform.forward * Mathf.Sqrt(1f - pitchSine * pitchSine) + transform.up * pitchSine;
            // The heel remains low while the forefoot follows the moving pedal.
            // A shallow long axis keeps the full shoe inside the pedal well.
            return Quaternion.LookRotation(shoeForward, transform.up);
        }

        void ApplyPassengerPose()
        {
            if (!occupants) return;
            Transform seat = occupants.SeatTargetForQA(seatIndex);
            if (!seat) return;
            float weight = occupants.SeatedPoseWeight;
            if (ExternalHandTarget && ExternalHandWeight > .001f) ResetDashboardGesture();
            UpdateDashboardGesture();
            if (weight <= .001f) return;

            // A prior driving gesture can change both palm offsets and finger
            // muscles. The relaxed seat always acquires its own ordinary palms.
            leftArm.contactInBone = leftOrdinaryContact;
            rightArm.contactInBone = rightOrdinaryContact;
            RelaxPassengerFingers(weight);
            if (seatIndex == 1 && WindowReachWeight > .001f && !windowHandIsLeft)
            {
                // HumanPose has just reconstructed the Avatar's anatomical arm
                // frame. Retain its elbow plane before contact IK changes the
                // limb directions; a minimal swing alone can leave sleeve roll
                // inconsistent with the actual elbow bend.
                Vector3 normal = Vector3.Cross(leftArm.lower.position - leftArm.upper.position,
                    leftArm.end.position - leftArm.lower.position);
                if (normal.sqrMagnitude > .0000001f)
                    passengerLeftElbowHinge = Quaternion.Inverse(leftArm.upper.rotation) * normal.normalized;
            }
            if (seatIndex == 1 && DashboardReachWeight > .001f)
                leftArm.contactInBone = Vector3.Lerp(leftOrdinaryContact,
                    DashboardFingerContact(), DashboardReachWeight);
            SetWindowHandContact();

            var passengerOpening = GetComponent<Peugeot504OpeningGesture>();
            if (passengerOpening && passengerOpening.SeatedPullContact && ExternalHandTarget
                && TryHandCavity(ExternalHandIsLeft, out Vector3 passengerPullCavity))
            {
                Limb arm = ExternalHandIsLeft ? leftArm : rightArm;
                arm.contactInBone = Vector3.Lerp(arm.contactInBone,
                    arm.end.InverseTransformPoint(passengerPullCavity), ExternalHandWeight);
            }

            // The frozen generic SitDown clip supplies the entry/exit motion,
            // but its final chest and shoulders are not a backrest posture.
            // Restore measured rig references before applying this seat's fit.
            foreach (BodyReference reference in bodyReferences)
            {
                if (reference.bone == hips) continue;
                reference.bone.localPosition = Vector3.Lerp(reference.bone.localPosition, reference.position, weight);
                reference.bone.localRotation = Quaternion.Slerp(reference.bone.localRotation, reference.rotation, weight);
            }

            bool front = seatIndex == 1;
            Quaternion heading = transform.rotation;
            Vector3 pelvis = seat.position + heading * (front ? passengerFrontPelvisFromSeat : passengerRearPelvisFromSeat);
            if (!occupants.IsSeatTransitioning && vehicle)
                pelvis += vehicle.CabinRideOffsetWorld;
            float recline = front ? passengerFrontBackrestRecline : passengerRearBackrestRecline;
            hips.position = Vector3.Lerp(hips.position, pelvis, weight);
            hips.rotation = Quaternion.Slerp(hips.rotation, heading * Quaternion.Euler(front ? 0f : -passengerRearPelvicRecline, 0f, 0f) * hipsFrame, weight);
            if (spine)
                spine.rotation = Quaternion.Slerp(spine.rotation, heading * Quaternion.Euler(-recline, 0f, 0f) * spineFrame, weight);

            if (front && spine && DashboardReachWeight > .001f)
            {
                DashboardGrip(out Vector3 point, out Quaternion frame);
                Quaternion wristRotation = frame * leftArm.frameToBone;
                Vector3 wrist = point - wristRotation * Vector3.Scale(leftArm.contactInBone, leftArm.end.lossyScale);
                float reach = Vector3.Distance(leftArm.upper.position, leftArm.lower.position)
                    + Vector3.Distance(leftArm.lower.position, leftArm.end.position) - .025f;
                Quaternion lean = Peugeot504OpeningGesture.ReachLean(spine.position,
                    leftArm.upper.position, wrist, reach, passengerDashboardReachLeanLimit);
                spine.rotation = Quaternion.Slerp(Quaternion.identity, lean, DashboardReachWeight * weight) * spine.rotation;
            }

            ApplyWindowReachLean(weight);
            if (spine && ExternalHandTarget && ExternalHandWeight > .001f)
            {
                Limb arm = ExternalHandIsLeft ? leftArm : rightArm;
                Vector3 wrist = ExternalHandTarget.position - (ExternalHandTarget.rotation * arm.frameToBone)
                    * Vector3.Scale(arm.contactInBone, arm.end.lossyScale);
                float reach = Vector3.Distance(arm.upper.position, arm.lower.position)
                    + Vector3.Distance(arm.lower.position, arm.end.position) - .025f;
                Quaternion lean = Peugeot504OpeningGesture.ReachLean(spine.position, arm.upper.position,
                    wrist, reach, Peugeot504OpeningGesture.IsBusy(occupants) ? 65f : passengerDashboardReachLeanLimit);
                spine.rotation = Quaternion.Slerp(Quaternion.identity, lean, ExternalHandWeight * weight) * spine.rotation;
            }
            // Solve the legs first: the palms rest on the actual posed thighs,
            // not on fixed points that can end up below high knees. Rotation-only
            // offsets keep the person's stance unchanged by the widened car.
            float seatHeight = Vector3.Dot(seat.position - transform.position, transform.up);
            float forward = front ? passengerFrontFootForward : passengerRearFootForward;
            for (int side = 0; side < 2; side++)
            {
                bool left = side == 0;
                Limb leg = left ? leftLeg : rightLeg;
                Vector3 ball = seat.position + heading * new Vector3(left ? -passengerFootLateral : passengerFootLateral,
                    (front ? passengerFrontFloorHeight : passengerRearFloorHeight) - seatHeight, forward);
                Quaternion sole = heading;
                bool fittedFloor = false;
                if (!front)
                {
                    if (passengerFloorSurface == null) passengerFloorSurface = new Peugeot504PassengerFloorSurface(transform);
                    fittedFloor = passengerFloorSurface.FrameAt(ball, heading, out Vector3 floorBall, out Quaternion floorSole);
                    if (fittedFloor) { ball = floorBall; sole = floorSole; }
                }
                float bendAngle = passengerRearKneeForwardAngle * Mathf.Deg2Rad;
                Vector3 kneePole = front ? new Vector3(left ? -.15f : .15f, 1f, .15f)
                    : new Vector3(left ? -.15f : .15f, Mathf.Cos(bendAngle), Mathf.Sin(bendAngle));
                float error = SolveContact(leg, ball, sole, heading * kneePole, weight);
                if (fittedFloor && weight > .99f)
                {
                    if (!passengerFeetSkin)
                        foreach (SkinnedMeshRenderer skin in animator.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                            if (skin.name.StartsWith("Feet_")) { passengerFeetSkin = skin; break; }
                    if (passengerFeetSkin)
                    {
                        if (!passengerFeetMesh) passengerFeetMesh = new Mesh { name = "PassengerFloorContact", hideFlags = HideFlags.HideAndDontSave };
                        // Check the complete deformed sole against the sloping floor.
                        for (int pass = 0; pass < 3; pass++)
                        {
                            passengerFeetSkin.BakeMesh(passengerFeetMesh, true);
                            float lift = passengerFloorSurface.GetRequiredLift(passengerFeetMesh, passengerFeetSkin, leg.upper, .003f, out _);
                            if (lift <= .0003f) break;
                            ball += transform.up * lift;
                            error = SolveContact(leg, ball, sole, heading * kneePole, weight);
                        }
                    }
                }
                if (left) LeftFootContactError = error; else RightFootContactError = error;
            }

            PreparePassengerContactSurface();
            LeftHandContactError = SolvePassengerHand(leftArm, leftLeg, heading, true, weight);
            RightHandContactError = SolvePassengerHand(rightArm, rightLeg, heading, false, weight);
            if (head && movement && movement.eyes)
                ApplyHeadGaze(weight);
        }

        void ApplyHeadGaze(float weight)
        {
            float downLimit = CharacterLookLimits.SeatedHeadDown(
                transform.InverseTransformDirection(movement.eyes.transform.forward),
                occupants.seatedLookYawLimit, occupants.seatedLookPitchLimit);
            headGaze?.Apply(movement.eyes.transform, transform.up, weight, downLimit);
        }

        float SolvePassengerArmContact(Limb arm, Vector3 point, Quaternion frame, Vector3 pole, float weight, bool left)
        {
            bool freeWindowArm = seatIndex == 1 && left && !windowHandIsLeft && WindowReachWeight > .001f;
            return SolveContact(arm, point, frame, pole, weight,
                freeWindowArm ? passengerLeftElbowHinge : Vector3.zero,
                freeWindowArm ? WindowReachWeight : 0f);
        }

        float SolvePassengerHand(Limb arm, Limb leg, Quaternion heading, bool left, float weight)
        {
            Vector3 thighDirection = leg.lower.position - leg.upper.position;
            float handAlongThigh = seatIndex == 1 ? passengerHandAlongThigh : passengerRearHandAlongThigh;
            Vector3 palmPoint = Vector3.Lerp(leg.upper.position, leg.lower.position, handAlongThigh)
                + transform.up * passengerHandThighClearance
                + transform.right * (left ? -passengerHandLateralRest : passengerHandLateralRest);
            // The elbow is an IK output, so using it to choose next frame's palm
            // yaw creates feedback and turns both hands inward across the lap.
            // A thigh's physical longitudinal direction is independent of the
            // arm solve. Keep the measured palm-down frame and let the forearm
            // pronate into it, with the fingers resting toward this knee.
            Vector3 fingers = Vector3.RotateTowards(heading * Vector3.forward, thighDirection.normalized, 8f * Mathf.Deg2Rad, 0f);
            fingers = fingers.sqrMagnitude > .0001f ? fingers.normalized : transform.forward;
            Quaternion palm = Quaternion.LookRotation(fingers, Vector3.ProjectOnPlane(-transform.up, fingers).normalized);
            // The nominal palm marker is measured from a bone, not the fabric.
            // Fit the entire posed hand (including curled finger pads) above the
            // actual posed trouser surface before blending to a dashboard reach.
            float surfaceLift = 0f;
            // Guide the elbow outside the ribcage and slightly ahead of the
            // shoulder. A downward pole lets the forearm cut through the waist
            // even when the palm's numeric contact error is zero.
            Vector3 elbowGuide = arm.upper.position
                + heading * new Vector3(left ? -.14f : .14f, -.28f, .12f);
            if (seatIndex == 1 && left && WindowReachWeight > .001f && !windowHandIsLeft)
            {
                // The free arm hangs under gravity beside the ribs rather than
                // using the forward-reaching elbow plane of the winding hand.
                // The palm still rests on its own thigh and receives the same
                // full cloth clearance fit; no second bone writer is introduced.
                Vector3 ordinaryPole = elbowGuide - arm.upper.position;
                Vector3 relaxedPole = heading * new Vector3(-.4f, -1f, 0f);
                elbowGuide = arm.upper.position + Vector3.Slerp(ordinaryPole,
                    relaxedPole.normalized * ordinaryPole.magnitude, WindowReachWeight);
            }
            float error = SolvePassengerArmContact(arm, palmPoint, palm, elbowGuide - arm.upper.position, weight, left);
            // Forearm pronation restrains the final wrist, so desired palm rotation
            // is only a proposal. Check the solved wrist against the clothing.
                for (int pass = 0; pass < 3; pass++)
                {
                    float lift = PassengerHandSurfaceLift(arm, palmPoint, palm, left);
                    if (lift <= .0005f) break;
                    surfaceLift += lift;
                    palmPoint += transform.up * lift;
                    error = SolvePassengerArmContact(arm, palmPoint, palm, elbowGuide - arm.upper.position, weight, left);
                }
            if (left) PassengerLeftHandSurfaceLift = surfaceLift;
            else PassengerRightHandSurfaceLift = surfaceLift;
            if (left && seatIndex == 1 && DashboardReachWeight > .001f)
            {
                DashboardGrip(out Vector3 point, out Quaternion frame);
                palmPoint = Vector3.Lerp(palmPoint, point, DashboardReachWeight)
                    + transform.up * (Mathf.Sin(DashboardReachWeight * Mathf.PI) * .045f);
                palm = Quaternion.Slerp(palm, frame, DashboardReachWeight);
                error = SolvePassengerArmContact(arm, palmPoint, palm, elbowGuide - arm.upper.position, weight, left);
            }
            if (WindowReachWeight > .001f && left == windowHandIsLeft)
            {
                BlendWindowGrip(left, ref palmPoint, ref palm);
                error = SolvePassengerArmContact(arm, palmPoint, palm, elbowGuide - arm.upper.position, weight, left);
                SolveWindowPinch(left, weight);
                RecordWindowContact(left);
            }
            if (ExternalHandTarget && ExternalHandWeight > .001f && left == ExternalHandIsLeft)
            {
                palmPoint = Vector3.Lerp(palmPoint, ExternalHandTarget.position, ExternalHandWeight);
                palm = Quaternion.Slerp(palm, ExternalHandTarget.rotation, ExternalHandWeight);
                error = SolvePassengerArmContact(arm, palmPoint, palm, elbowGuide - arm.upper.position, weight, left);
            }
            return error;
        }

        void PreparePassengerContactSurface()
        {
            passengerSurfaceReady = false;
            if (!passengerLegSkin || !passengerHandSkin)
            {
                foreach (var skin in animator.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                {
                    if (skin.name.StartsWith("Legs_")) passengerLegSkin = skin;
                    if (skin.name.StartsWith("Hands_")) passengerHandSkin = skin;
                }
                if (!passengerLegSkin || !passengerHandSkin) return;
                // Imported trousers may have CPU read/write disabled. BakeMesh
                // supplies readable topology without changing the original model.
                passengerLegTriangles = null;
                BoneWeight[] weights = passengerHandSkin.sharedMesh.boneWeights;
                Transform[] bones = passengerHandSkin.bones;
                passengerVertexIsLeft = new bool[weights.Length];
                for (int i = 0; i < weights.Length; i++)
                {
                    // Hand meshes are rigidly split by side. All finger bones
                    // descend from the corresponding calibrated hand bone.
                    BoneWeight skinWeight = weights[i];
                    int dominant = skinWeight.boneIndex0;
                    float dominantWeight = skinWeight.weight0;
                    if (skinWeight.weight1 > dominantWeight) { dominantWeight = skinWeight.weight1; dominant = skinWeight.boneIndex1; }
                    if (skinWeight.weight2 > dominantWeight) { dominantWeight = skinWeight.weight2; dominant = skinWeight.boneIndex2; }
                    if (skinWeight.weight3 > dominantWeight) dominant = skinWeight.boneIndex3;
                    Transform bone = bones[dominant];
                    // A few wrist vertices are weighted to forearm twist bones,
                    // siblings of the hand. Include the entire left arm hierarchy.
                    passengerVertexIsLeft[i] = bone == leftArm.upper || bone.IsChildOf(leftArm.upper);
                }
            }
            if (!passengerLegMesh)
            {
                passengerLegMesh = new Mesh { name = "Passenger clothing contact", hideFlags = HideFlags.HideAndDontSave };
                passengerHandMesh = new Mesh { name = "Passenger hand contact", hideFlags = HideFlags.HideAndDontSave };
                passengerLegMesh.MarkDynamic();
                passengerHandMesh.MarkDynamic();
                for (int i = 0; i < passengerSurfaceBins.Length; i++) passengerSurfaceBins[i] = new List<int>(16);
            }
            passengerLegSkin.BakeMesh(passengerLegMesh, true);
            passengerHandSkin.BakeMesh(passengerHandMesh, true);
            // Acquire readable topology from the baked mesh, once per occupancy.
            if (passengerLegTriangles == null || passengerLegTriangles.Length == 0)
                passengerLegTriangles = passengerLegMesh.triangles;
            passengerLegMesh.GetVertices(passengerLegVertices);
            passengerHandMesh.GetVertices(passengerHandVertices);
            Quaternion inverseHeading = Quaternion.Inverse(transform.rotation);
            Vector2 maximum = Vector2.one * float.NegativeInfinity;
            passengerSurfaceMin = Vector2.one * float.PositiveInfinity;
            for (int i = 0; i < passengerLegVertices.Count; i++)
            {
                Vector3 point = inverseHeading * (passengerLegSkin.transform.TransformPoint(passengerLegVertices[i]) - transform.position);
                passengerLegVertices[i] = point;
                Vector2 flat = new Vector2(point.x, point.z);
                passengerSurfaceMin = Vector2.Min(passengerSurfaceMin, flat);
                maximum = Vector2.Max(maximum, flat);
            }
            passengerSurfaceSize = Vector2.Max(maximum - passengerSurfaceMin, Vector2.one * .001f);
            for (int i = 0; i < passengerHandVertices.Count; i++)
            {
                Transform hand = passengerVertexIsLeft[i] ? leftArm.end : rightArm.end;
                passengerHandVertices[i] = hand.InverseTransformPoint(passengerHandSkin.transform.TransformPoint(passengerHandVertices[i]));
            }
            foreach (var bin in passengerSurfaceBins) bin.Clear();
            for (int i = 0; i < passengerLegTriangles.Length; i += 3)
            {
                Vector3 a = passengerLegVertices[passengerLegTriangles[i]];
                Vector3 b = passengerLegVertices[passengerLegTriangles[i + 1]];
                Vector3 c = passengerLegVertices[passengerLegTriangles[i + 2]];
                Vector3 min = Vector3.Min(a, Vector3.Min(b, c)), max = Vector3.Max(a, Vector3.Max(b, c));
                int x0 = PassengerSurfaceCell(min.x, 0), x1 = PassengerSurfaceCell(max.x, 0);
                int z0 = PassengerSurfaceCell(min.z, 1), z1 = PassengerSurfaceCell(max.z, 1);
                for (int z = z0; z <= z1; z++)
                    for (int x = x0; x <= x1; x++) passengerSurfaceBins[z * PassengerSurfaceCells + x].Add(i);
            }
            passengerSurfaceReady = true;
        }

        int PassengerSurfaceCell(float value, int axis)
            => Mathf.Clamp(Mathf.FloorToInt((value - passengerSurfaceMin[axis]) / passengerSurfaceSize[axis] * PassengerSurfaceCells),
                0, PassengerSurfaceCells - 1);

        float PassengerHandSurfaceLift(Limb arm, Vector3 point, Quaternion frame, bool left)
        {
            if (!passengerSurfaceReady) return 0f;
            Quaternion rotation = arm.end.rotation;
            Vector3 wrist = arm.end.position;
            Quaternion inverseHeading = Quaternion.Inverse(transform.rotation);
            float lift = 0f;
            for (int i = 0; i < passengerHandVertices.Count; i++)
            {
                if (passengerVertexIsLeft[i] != left) continue;
                Vector3 p = inverseHeading * (wrist + rotation * Vector3.Scale(passengerHandVertices[i], arm.end.lossyScale) - transform.position);
                var bin = passengerSurfaceBins[PassengerSurfaceCell(p.z, 1) * PassengerSurfaceCells + PassengerSurfaceCell(p.x, 0)];
                foreach (int triangle in bin)
                {
                    Vector3 a = passengerLegVertices[passengerLegTriangles[triangle]];
                    Vector3 b = passengerLegVertices[passengerLegTriangles[triangle + 1]];
                    Vector3 c = passengerLegVertices[passengerLegTriangles[triangle + 2]];
                    float determinant = (b.x - a.x) * (c.z - a.z) - (c.x - a.x) * (b.z - a.z);
                    if (Mathf.Abs(determinant) < .0000001f) continue;
                    float u = ((p.x - a.x) * (c.z - a.z) - (c.x - a.x) * (p.z - a.z)) / determinant;
                    float v = ((b.x - a.x) * (p.z - a.z) - (p.x - a.x) * (b.z - a.z)) / determinant;
                    if (u < 0f || v < 0f || u + v > 1f) continue;
                    float surface = a.y + u * (b.y - a.y) + v * (c.y - a.y);
                    lift = Mathf.Max(lift, surface + .003f - p.y);
                }
            }
            return Mathf.Max(0f, lift);
        }

        void RelaxPassengerFingers(float weight)
        {
            if (poseHandler == null) return;
            poseHandler.GetHumanPose(ref humanPose);
            foreach (int i in fingerMuscles)
            {
                string name = HumanTrait.MuscleName[i];
                bool thumb = name.Contains("Thumb");
                float target = name.Contains("Spread") ? (thumb ? 0f : -.15f)
                    : name.Contains(" 1 Stretched") ? (thumb ? .35f : passengerFingerRelaxation)
                    : name.Contains(" 2 Stretched") ? (thumb ? .45f : passengerFingerRelaxation) : (thumb ? .45f : passengerFingerRelaxation);
                if (seatIndex == 1 && name.StartsWith("Left") && DashboardReachWeight > .001f)
                {
                    float pressing = name.Contains("Spread") ? -.08f
                        : name.Contains("Index") ? .70f : thumb ? -.35f : -.75f;
                    target = Mathf.Lerp(target, pressing, DashboardReachWeight);
                }
                target = WindowFingerTarget(name, target);
                if (ExternalHandTarget && name.StartsWith(ExternalHandIsLeft ? "Left" : "Right"))
                {
                    float curl = name.Contains("Spread") ? -.1f : thumb ? -.35f : -.58f;
                    target = Mathf.Lerp(target, Mathf.Lerp(target, curl, ExternalFingerWeight), ExternalHandWeight);
                }
                humanPose.muscles[i] = Mathf.Lerp(humanPose.muscles[i], target, weight);
            }
            poseHandler.SetHumanPose(ref humanPose);
        }

        void WheelGrip(bool left, out Vector3 position, out Quaternion rotation)
        {
            Contact grip = left ? leftWheel : rightWheel;
            position = grip.Position;
            ApplyWheelContactFit(left, ref position);
            // Rebuild the palm frame from the stretched mesh plane. A rotation
            // alone cannot describe an elliptical rim under nonuniform root scale.
            Vector3 right = grip.parent.TransformVector(Vector3.right);
            Vector3 up = grip.parent.TransformVector(Vector3.up);
            Vector3 normal = Vector3.Cross(right, up).normalized;
            Vector3 inward = -grip.parent.TransformVector(new Vector3(grip.point.x, grip.point.y, 0f)).normalized;
            rotation = Quaternion.LookRotation(-normal, inward);
            ApplyWheelFrameFit(left, ref rotation);
            if (useNaturalWheelGrip)
                rotation = FitWheelComfort(left, position, rotation, (left ? leftArm : rightArm).upper.position);
        }

        void ProtractShoulder(Transform clavicle, Limb arm, Quaternion reference, Vector3 forward, float weight,
            float maximumAngle = 180f)
        {
            if (!clavicle || arm == null || !arm.upper || weight <= .001f) return;
            clavicle.localRotation = Quaternion.Slerp(clavicle.localRotation, reference, weight);
            Vector3 shoulder = arm.upper.position - clavicle.position;
            if (shoulder.sqrMagnitude <= .000001f) return;
            // Rotate the shoulder girdle about the sternum. The clavicle and both
            // arm segments retain their lengths; this is not translated or stretched IK.
            Vector3 projected = shoulder + forward * (shoulderProtraction * weight);
            Quaternion advance = Quaternion.FromToRotation(shoulder, projected);
            if (maximumAngle < 180f) advance = Quaternion.RotateTowards(Quaternion.identity, advance, maximumAngle);
            clavicle.rotation = advance * clavicle.rotation;
        }

        float SteeringReachLean(Vector3 axis, Vector3 leftPoint, Quaternion leftRotation, bool leftOnWheel,
            Vector3 rightPoint, Quaternion rightRotation, bool rightOnWheel)
        {
            // Predict shoulder travel about the lumbar joint, using the actual
            // calibrated wrist target and measured arm lengths. Neither the chair,
            // pelvis, wheel nor a bone's local position is moved for this fit.
            if ((!leftOnWheel || ArmReachFits(leftArm, leftPoint, leftRotation, Quaternion.identity))
                && (!rightOnWheel || ArmReachFits(rightArm, rightPoint, rightRotation, Quaternion.identity))) return 0f;
            float low = 0f, high = maximumSteeringReachLean;
            if (useNaturalWheelGrip)
            {
                // Find the first feasible bracket before refining the coupled wrist/torso fit.
                bool found = false;
                for (int step = 1; step <= 12; step++)
                {
                    high = maximumSteeringReachLean * step / 12f;
                    Quaternion candidate = Quaternion.AngleAxis(high, axis);
                    if ((!leftOnWheel || ArmReachFits(leftArm, leftPoint, leftRotation, candidate))
                        && (!rightOnWheel || ArmReachFits(rightArm, rightPoint, rightRotation, candidate)))
                    { found = true; break; }
                    low = high;
                }
                if (!found) return maximumSteeringReachLean;
            }
            for (int i = 0; i < 8; i++)
            {
                float middle = (low + high) * .5f;
                Quaternion lean = Quaternion.AngleAxis(middle, axis);
                bool fits = (!leftOnWheel || ArmReachFits(leftArm, leftPoint, leftRotation, lean))
                    && (!rightOnWheel || ArmReachFits(rightArm, rightPoint, rightRotation, lean));
                if (fits) high = middle;
                else low = middle;
            }
            return high;
        }

        bool ArmReachFits(Limb arm, Vector3 contact, Quaternion frame, Quaternion lean)
        {
            if (arm == null || !arm.upper || !arm.lower || !arm.end) return true;
            Vector3 shoulder = spine.position + lean * (arm.upper.position - spine.position);
            if (useNaturalWheelGrip)
            {
                bool left = arm == leftArm;
                frame = FitWheelComfort(left, contact, WheelSeedFrame(left ? leftWheel : rightWheel), shoulder);
            }
            Vector3 wrist = contact - (frame * arm.frameToBone) * Vector3.Scale(arm.contactInBone, arm.end.lossyScale);
            float a = Vector3.Distance(arm.upper.position, arm.lower.position);
            float b = Vector3.Distance(arm.lower.position, arm.end.position);
            float reach = useNaturalWheelGrip
                ? Mathf.Sqrt(a * a + b * b + 2f * a * b * Mathf.Cos(minimumWheelElbowFlexion * Mathf.Deg2Rad))
                : a + b - .011f;
            return (wrist - shoulder).sqrMagnitude <= reach * reach;
        }

        static float Stage(float start, float end, float progress)
        {
            return Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(start, end, progress));
        }

        void ApplyProceduralTransition(float contactWeight)
        {
            if (!movement || !occupants) return;
            bool entering = occupants.IsEnteringSeat;
            float progress = occupants.SeatTransitionProgress;
            float seated = entering ? Stage(.42f, .84f, progress) : 1f - Stage(.10f, .90f, progress);
            float duck = entering ? Stage(.16f, .38f, progress) * (1f - Stage(.82f, .98f, progress))
                : Stage(0f, .12f, progress) * (1f - Stage(.55f, .92f, progress));
            TransitionBodyProgress = seated;
            if (!entering && !exitPosePrepared)
            {
                exitLeftBall = lastFootPoseValid ? lastLeftBall : clutch.Position;
                exitRightBall = lastFootPoseValid ? lastRightBall : accelerator.Position;
                exitLeftSole = lastFootPoseValid ? lastLeftSole : PedalShoeRotation(leftLeg, exitLeftBall);
                exitRightSole = lastFootPoseValid ? lastRightSole : PedalShoeRotation(rightLeg, exitRightBall);
                exitPosePrepared = true;
            }

            // Reset the core geometry while keeping the sampled sit/stand arms.
            // Only the final wheel contact fades in/out over those authored arms.
            foreach (BodyReference reference in bodyReferences)
            {
                reference.bone.localPosition = reference.position;
                reference.bone.localRotation = reference.seatedCore
                    ? Quaternion.Slerp(reference.rotation, reference.seatedRotation, seated) : reference.rotation;
            }
            Quaternion heading = movement.transform.rotation;
            hips.rotation = heading * Quaternion.Slerp(standingHipsFrame, Quaternion.Euler(4f, 0f, 0f) * hipsFrame, seated);
            if (spine) spine.rotation = heading * Quaternion.Euler(torsoForwardLean * seated + duck * 20f, 0f, 0f) * spineFrame;
            if (head) head.rotation = heading * Quaternion.Euler(duck * 10f, 0f, 0f) * headFrame;
            Vector3 hipOffset = Vector3.Lerp(standingHipOffset, pelvisFromSeat, seated);
            Vector3 pelvis = movement.transform.position + heading * hipOffset;
            // Clearance comes from the actual reference mesh top above Head and
            // the current skeleton pose, rather than an arbitrary squat height.
            float topAboveHip = head ? Vector3.Dot(head.position - hips.position, transform.up) + headTopPadding : 1.07f;
            float pelvisHeight = Vector3.Dot(pelvis - transform.position, transform.up);
            float duckDrop = Mathf.Min(0f, cabinCranialTopHeight - topAboveHip - pelvisHeight) * duck;
            hips.position = pelvis + transform.up * duckDrop;
            Vector3 walkingEye = movement.transform.TransformPoint(standingEyeOffset);
            Vector3 vehicleEye = movement.transform.position + transform.TransformVector(occupants.stableEyeFromSeat);
            TransitionEyePosition = Vector3.Lerp(walkingEye, vehicleEye, seated) + transform.up * duckDrop;

            ProtractShoulder(leftClavicle, leftArm, leftClavicleReference, heading * Vector3.forward, contactWeight);
            ProtractShoulder(rightClavicle, rightArm, rightClavicleReference, heading * Vector3.forward, contactWeight);
            // Acquire the rim only after passing through the opening. At the final
            // grip, the same reach adjustment as the approved seated pose applies.
            if (spine && contactWeight > .99f)
            {
                WheelGrip(true, out Vector3 leftGrip, out Quaternion leftGripRotation);
                WheelGrip(false, out Vector3 rightGrip, out Quaternion rightGripRotation);
                CurrentSteeringReachLean = SteeringReachLean(heading * Vector3.right,
                    leftGrip, leftGripRotation, true, rightGrip, rightGripRotation, GearReachWeight < .01f && HandbrakeReachWeight < .01f);
                spine.rotation = Quaternion.AngleAxis(CurrentSteeringReachLean, heading * Vector3.right) * spine.rotation;
                if (head) head.rotation = heading * Quaternion.Euler(duck * 10f, 0f, 0f) * headFrame;
            }
            else CurrentSteeringReachLean = 0f;
            SolveDriverHands(contactWeight);

            float response = 1f - Mathf.Exp(-14f * Time.deltaTime);
            rightBrakeBlend = Mathf.Lerp(rightBrakeBlend, vehicle.CurrentBrakeInput > .035f ? 1f : 0f, response);
            leftClutchBlend = Mathf.Lerp(leftClutchBlend, vehicle.CurrentClutchInput > .01f ? 1f : 0f, response);
            Vector3 rightPedal = Vector3.Lerp(accelerator.Position, brake.Position, rightBrakeBlend)
                + transform.up * (Mathf.Sin(rightBrakeBlend * Mathf.PI) * .025f);
            Vector3 leftRest = clutch.Position + transform.TransformVector(new Vector3(-.05f, -.045f, -.07f));
            Vector3 leftPedal = Vector3.Lerp(leftRest, clutch.Position, leftClutchBlend);
            if (entering)
            {
                Quaternion inward = transform.rotation * Quaternion.Euler(0f, 90f, 0f);
                Vector3 approachLeft = GroundStance(occupants.TransitionApproachPosition, inward, true);
                Vector3 approachRight = GroundStance(occupants.TransitionApproachPosition, inward, false);
                EntryFoot(rightLeg, initialRightBall, initialRightSole, approachRight, inward, rightPedal,
                    Stage(.02f, .24f, progress), Stage(.28f, .66f, progress));
                EntryFoot(leftLeg, initialLeftBall, initialLeftSole, approachLeft, inward, leftPedal,
                    Stage(.10f, .28f, progress), Stage(.46f, .84f, progress));
            }
            else
            {
                Quaternion outward = occupants.TransitionEndRotation;
                float influence = 1f - Stage(.86f, 1f, progress);
                // The driver's outside (left) foot leads; the right foot follows
                // while the body stays low, then both settle into neutral walking.
                ExitFoot(leftLeg, exitLeftBall, exitLeftSole, GroundStance(occupants.SeatExitPosition, outward, true),
                    outward, Stage(.12f, .62f, progress), influence);
                ExitFoot(rightLeg, exitRightBall, exitRightSole, GroundStance(occupants.SeatExitPosition, outward, false),
                    outward, Stage(.32f, .82f, progress), influence);
            }
        }

        Vector3 GroundStance(Vector3 groundedRoot, Quaternion heading, bool left)
        {
            // Grounded root includes the controller clearance; use physical ground
            // for the sole and the authored neutral stance spacing for each foot.
            return groundedRoot - Vector3.up * .047f + Vector3.ProjectOnPlane(
                heading * new Vector3(left ? -.10f : .10f, 0f, .065f), Vector3.up);
        }

        Vector3 PassageFootArc(Limb leg, Vector3 from, Vector3 to, float phase)
        {
            Vector3 sill = transform.InverseTransformPoint(occupants.DoorwayPosition);
            sill.y = footwellFloorHeight + leg.heelToBallLength * .4f;
            sill.z += .12f;
            Vector3 control = transform.TransformPoint(sill);
            return Vector3.Lerp(Vector3.Lerp(from, control, phase), Vector3.Lerp(control, to, phase), phase)
                + Vector3.up * (Mathf.Sin(phase * Mathf.PI) * .04f);
        }

        void EntryFoot(Limb leg, Vector3 startBall, Quaternion startSole, Vector3 approachBall, Quaternion outward,
            Vector3 pedal, float approach, float inside)
        {
            Vector3 ball = Vector3.Lerp(startBall, approachBall, approach) + Vector3.up * (Mathf.Sin(approach * Mathf.PI) * .09f);
            Quaternion sole = Quaternion.Slerp(startSole, outward, approach);
            if (inside > 0f)
            {
                ball = PassageFootArc(leg, approachBall, pedal, inside);
                sole = Quaternion.Slerp(outward, PedalShoeRotation(leg, pedal), inside);
            }
            SolvePassageFoot(leg, ball, sole, 1f, inside);
        }

        void ExitFoot(Limb leg, Vector3 inside, Quaternion insideSole, Vector3 ground, Quaternion outward, float phase, float influence)
        {
            SolvePassageFoot(leg, PassageFootArc(leg, inside, ground, phase), Quaternion.Slerp(insideSole, outward, phase), influence);
        }

        void SolvePassageFoot(Limb leg, Vector3 ball, Quaternion sole, float weight, float pedalFit = 0f)
        {
            Vector3 offset = (sole * leg.frameToBone) * Vector3.Scale(leg.contactInBone, leg.end.lossyScale);
            Vector3 ankleDelta = ball - offset - leg.upper.position;
            float reach = .95f * (Vector3.Distance(leg.upper.position, leg.lower.position)
                + Vector3.Distance(leg.lower.position, leg.end.position));
            if (ankleDelta.sqrMagnitude > reach * reach)
                ball = leg.upper.position + ankleDelta.normalized * reach + offset;
            Vector3 passagePole = movement.transform.TransformDirection(new Vector3(leg == leftLeg ? -.18f : .18f, 1f, .3f));
            Vector3 pedalPole = transform.TransformDirection(leg == leftLeg ? new Vector3(-.25f, 1f, .2f) : new Vector3(-.10f, 1f, .25f));
            float error = SolveContact(leg, ball, sole, Vector3.Lerp(passagePole, pedalPole, pedalFit), weight);
            if (leg == leftLeg) LeftFootContactError = error;
            else RightFootContactError = error;
        }
        void UpdateActions()
        {
            bool manualShift = vehicle.currentGear != previousGear && !vehicle.AutomaticShiftActive;
            int gearTarget = vehicle.AutomaticShiftActive ? vehicle.AutomaticShiftTarget : vehicle.currentGear;
            bool autoShiftBegan = vehicle.AutomaticShiftActive && gearTarget != GearVisualTo;
            if (manualShift || autoShiftBegan)
            {
                manualShiftTimer = 0f;
                GearVisualFrom = previousGear;
                GearVisualTo = gearTarget;
                GearVisualBlend = 0f;
            }
            if (vehicle.handbrakeEngaged != previousHandbrake)
            {
                handbrakeTimer = 0f;
                handbrakeVisualStart = HandbrakeVisualBlend;
            }
            previousGear = vehicle.currentGear;
            previousHandbrake = vehicle.handbrakeEngaged;

            // Reach/grip/return share one clock. Automatic gear state waits for
            // the lever to reach its gate; direct manual changes keep their path.
            float gearTotal = GearGestureTotal;
            // An external reach reserves the seated gesture slot as well; defer
            // gear/brake animation until it releases without changing gameplay state.
            bool dashboardOwnsHand = dashboardElapsed >= 0f
                || (ExternalHandTarget && ExternalHandWeight > .001f);
            float leverStart = gestureReachIn + gearLeverAnticipation;
            if (manualShiftTimer >= 0f && !dashboardOwnsHand)
            {
                float next = manualShiftTimer + Time.deltaTime;
                // Grip the knob while the left foot arrives, then move the lever
                // only with the clutch fully depressed and the shoe on its pad.
                if (vehicle.AutomaticShiftActive && manualShiftTimer <= leverStart && !ClutchFootReady)
                    next = Mathf.Min(next, leverStart);
                manualShiftTimer = next;
            }
            if (manualShiftTimer > gearTotal) manualShiftTimer = -1f;
            GearReachWeight = dashboardOwnsHand ? 0f
                : TimedGesture(manualShiftTimer, gestureReachIn, gestureReachOut, gearTotal);
            if (manualShiftTimer >= 0f)
            {
                // Anticipation: the lever only tilts after the hand has gripped the
                // knob, then eases (SmoothStep) toward the new gate instead of snapping.
                GearVisualBlend = Stage(leverStart, leverStart + gearLeverMoveDuration, manualShiftTimer);
            }
            else
            {
                GearVisualFrom = GearVisualTo = vehicle.currentGear;
                GearVisualBlend = 1f;
            }
            // A single right-hand owner prioritizes the gear lever if actions overlap.
            if (!dashboardOwnsHand && GearReachWeight < .01f && handbrakeTimer >= 0f) handbrakeTimer += Time.deltaTime;
            float handbrakeTotal = HandbrakeGestureTotal;
            if (handbrakeTimer > handbrakeTotal) handbrakeTimer = -1f;
            HandbrakeReachWeight = dashboardOwnsHand || GearReachWeight > .01f ? 0f
                : TimedGesture(handbrakeTimer, gestureReachIn, gestureReachOut, handbrakeTotal);
            if (handbrakeTimer >= 0f)
            {
                // Fingers close first; the handle rises/lowers its 38 degrees only once
                // the grip is set, then the hand releases and returns to the wheel.
                float hbLeverStart = gestureReachIn + handbrakeLeverAnticipation;
                float pull = Stage(hbLeverStart, hbLeverStart + handbrakeLeverMoveDuration, handbrakeTimer);
                HandbrakeVisualBlend = Mathf.Lerp(handbrakeVisualStart, vehicle.handbrakeEngaged ? 1f : 0f, pull);
            }
            else HandbrakeVisualBlend = vehicle.handbrakeEngaged ? 1f : 0f;
            RightHandAction = GearReachWeight > .01f ? "Gear" : HandbrakeReachWeight > .01f ? "Handbrake" : "Wheel";
        }

        bool DashboardUsesLeftHand => seatIndex == 1 || (DashboardAction == "Ignition" && ignitionUsesLeftHand);

        /// <summary>Use the hand beside the ignition; other dashboard controls keep their original hand.</summary>
        public bool RequestDashboardGesture(string action, Transform target)
        {
            if (dashboard && dashboard.IsIgnitionTurningOff && action != "Ignition") return false;
            Limb arm = seatIndex == 1 || (action == "Ignition" && ignitionUsesLeftHand) ? leftArm : rightArm;
            if (!Active || WindowReachWeight > .001f || (manualWindows && manualWindows.IsWinding)
                || (ExternalHandTarget && ExternalHandWeight > .001f)
                || (seatIndex != 0 && seatIndex != 1) || (seatIndex == 1 && action == "Ignition")
                || !target || arm == null || !arm.end
                || (action != "Ignition" && action != "Lights" && action != "Radio")
                || (occupants && (occupants.IsSeatTransitioning || Peugeot504OpeningGesture.IsBusy(occupants))))
                return false;
            // Keep one pending request. Repeated scroll input while already at the
            // radio extends the touch briefly without rewinding the reaching arm.
            if (dashboardElapsed >= 0f && action == DashboardAction && target == dashboardTarget
                && dashboardReturnAt < 0f && action != "Ignition")
            {
                dashboardElapsed = Mathf.Min(dashboardElapsed, gestureReachIn);
                return true;
            }
            queuedDashboardAction = action;
            queuedDashboardTarget = target;
            return true;
        }

        public bool IgnitionGesturePending => queuedDashboardAction == "Ignition"
            || (DashboardAction == "Ignition" && dashboardElapsed >= 0f);

        public bool IgnitionHandReady => DashboardAction == "Ignition" && DashboardReachWeight > .995f
            && IgnitionIndexContactError < .015f && IgnitionThumbContactError < .015f;

        void ResetDashboardGesture()
        {
            dashboardTarget = queuedDashboardTarget = null;
            queuedDashboardAction = null;
            dashboardElapsed = dashboardReturnAt = -1f;
            dashboardSawCranking = false;
            ignitionThumbSide = 0f;
            DashboardReachWeight = 0f;
            DashboardAction = "None";
            LeftHandAction = "Rest";
        }

        void UpdateDashboardGesture()
        {
            if (occupants && (occupants.IsSeatTransitioning || Peugeot504OpeningGesture.IsBusy(occupants)))
            {
                ResetDashboardGesture();
                return;
            }
            if (dashboardElapsed < 0f && queuedDashboardTarget && manualShiftTimer < 0f && handbrakeTimer < 0f)
            {
                dashboardTarget = queuedDashboardTarget;
                ignitionThumbSide = 0f;
                DashboardAction = queuedDashboardAction;
                queuedDashboardTarget = null;
                queuedDashboardAction = null;
                Renderer surface = dashboardTarget.GetComponent<Renderer>();
                if (!surface) surface = dashboardTarget.GetComponentInChildren<Renderer>();
                dashboardContactLocal = surface
                    ? dashboardTarget.InverseTransformPoint(surface.bounds.center) : Vector3.zero;
                dashboardElapsed = 0f;
                dashboardReturnAt = -1f;
                if (!dashboard) dashboard = GetComponent<Peugeot504DashboardControls>();
                dashboardSawCranking = DashboardAction == "Ignition" && dashboard && dashboard.IsEngineStarting;
            }
            DashboardReachWeight = 0f;
            if (dashboardElapsed < 0f) return;
            if (!dashboardTarget)
            {
                dashboardElapsed = -1f;
                DashboardAction = "None";
                return;
            }
            dashboardElapsed += Time.deltaTime;
            bool cranking = DashboardAction == "Ignition" && dashboard
                && (dashboard.IsEngineStarting || dashboard.IsIgnitionTurningOff);
            dashboardSawCranking |= cranking;
            float minimumHoldEnd = gestureReachIn + (DashboardAction == "Ignition" ? .50f : .20f);
            float holdLimit = DashboardAction == "Ignition" && dashboard
                ? Mathf.Clamp(dashboard.engineStartHoldSeconds + gestureReachIn + .50f, minimumHoldEnd, 4f)
                : minimumHoldEnd;
            if (dashboardReturnAt < 0f && dashboardElapsed >= minimumHoldEnd
                && (!cranking || dashboardElapsed >= holdLimit))
                dashboardReturnAt = dashboardElapsed;
            DashboardReachWeight = Mathf.SmoothStep(0f, 1f, dashboardElapsed / Mathf.Max(.05f, gestureReachIn));
            if (dashboardReturnAt >= 0f)
                DashboardReachWeight = 1f - Mathf.SmoothStep(0f, 1f,
                    (dashboardElapsed - dashboardReturnAt) / Mathf.Max(.05f, gestureReachOut));
            if (dashboardReturnAt >= 0f && dashboardElapsed - dashboardReturnAt >= gestureReachOut)
            {
                dashboardTarget = null;
                dashboardElapsed = dashboardReturnAt = -1f;
                DashboardReachWeight = 0f;
                DashboardAction = "None";
            }
            if (seatIndex == 1)
            {
                LeftHandAction = DashboardReachWeight > .001f ? DashboardAction : "Rest";
                RightHandAction = "Rest";
            }
            else
            {
                LeftHandAction = DashboardUsesLeftHand && DashboardReachWeight > .001f ? DashboardAction : "Wheel";
                if (!DashboardUsesLeftHand && DashboardReachWeight > .001f) RightHandAction = DashboardAction;
            }
        }

        Vector3 DashboardFingerContact()
        {
            bool left = DashboardUsesLeftHand;
            Limb arm = left ? leftArm : rightArm;
            Transform index = left ? leftIndexTipBone : rightIndexTipBone;
            Transform thumb = left ? leftThumbTipBone : rightThumbTipBone;
            if (!index) return left ? leftOrdinaryContact : rightOrdinaryContact;
            Vector3 indexTip = index.TransformPoint(left ? leftIndexTipLocal : rightIndexTipLocal);
            if (DashboardAction == "Ignition" && thumb)
                indexTip = (indexTip + thumb.TransformPoint(left ? leftThumbTipLocal : rightThumbTipLocal)) * .5f;
            // Evaluate after HumanPose finger muscles, so changing finger shapes
            // cannot move the contact away from the prop during the final IK solve.
            return arm.end.InverseTransformPoint(indexTip);
        }

        void BlendDashboardGrip(ref Vector3 point, ref Quaternion rotation)
        {
            if (DashboardReachWeight <= .001f) return;
            DashboardGrip(out Vector3 target, out Quaternion frame);
            Vector3 arc = transform.up * .035f;
            if (DashboardAction == "Ignition" && ignitionUsesLeftHand)
            {
                // Pass on the driver's side of the indicator stalk before
                // reaching under it. Both ends keep their authored contacts.
                arc = -transform.right * (steeringGripRadius * .4f)
                    - transform.up * (steeringGripRadius * .625f)
                    - transform.forward * (steeringGripRadius * .5f);
            }
            point = Vector3.Lerp(point, target, DashboardReachWeight)
                + arc * Mathf.Sin(DashboardReachWeight * Mathf.PI);
            rotation = Quaternion.Slerp(rotation, frame, DashboardReachWeight);
        }

        void DashboardGrip(out Vector3 position, out Quaternion rotation)
        {
            position = dashboardTarget.TransformPoint(dashboardContactLocal);
            Vector3 forward = transform.forward;
            bool ignition = DashboardAction == "Ignition";
            // The finger reaches the usable front face, with the wrist behind it.
            // Key pinching instead places the two pads around the moving key bow.
            if (!ignition) position -= forward * .006f;
            rotation = Quaternion.LookRotation(forward, -transform.up);
            if (ignition)
            {
                // Keep the wrist in the reaching forearm's line. The key's tilted
                // blade is not a wrist axis; only its plate roll guides the pinch.
                // Approach along the ignition's insertion direction. Using the
                // already solved elbow feeds wrist yaw back into the next pose
                // and puts the outside of the hand into the light-switch shelf.
                Vector3 approach = transform.TransformDirection(ignitionApproachLocal).normalized;
                if (approach.sqrMagnitude < .5f) approach = forward;
                Vector3 palm = Vector3.ProjectOnPlane(dashboardTarget.TransformVector(Vector3.right)
                    * (DashboardUsesLeftHand ? 1f : -1f), approach).normalized;
                rotation = Quaternion.LookRotation(approach, palm);
            }
        }

        float GearGestureTotal => gestureReachIn + gearLeverAnticipation + gearLeverMoveDuration + gestureReachOut;
        float HandbrakeGestureTotal => Mathf.Max(handbrakeGestureDuration,
            gestureReachIn + handbrakeLeverAnticipation + handbrakeLeverMoveDuration + gestureReachOut);

        // Asymmetric SmoothStep envelope: eased reach in, held grip, eased return.
        // Slower out than in so the hand settles back to the wheel without a snap.
        static float TimedGesture(float elapsed, float reachIn, float reachOut, float total)
        {
            if (elapsed < 0f || elapsed >= total) return 0f;
            if (elapsed < reachIn) return Mathf.SmoothStep(0f, 1f, elapsed / reachIn);
            float holdEnd = total - reachOut;
            if (elapsed < holdEnd) return 1f;
            return 1f - Mathf.SmoothStep(0f, 1f, (elapsed - holdEnd) / reachOut);
        }

        void CurlFingers(float weight)
        {
            if (poseHandler == null) return;
            // Fingers only close during the last ~30 % of the reach, once the palm is
            // arriving at the knob/handle — not from the first frame of the gesture.
            float gearGrip = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.70f, 1f, GearReachWeight));
            float handbrakeGrip = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(.70f, 1f, HandbrakeReachWeight));
            poseHandler.GetHumanPose(ref humanPose);
            foreach (int i in fingerMuscles)
            {
                string name = HumanTrait.MuscleName[i];
                bool proximal = name.Contains(" 1 Stretched");
                bool intermediate = name.Contains(" 2 Stretched");
                float target;
                if (name.Contains("Thumb"))
                    target = name.Contains("Spread") ? -.45f : proximal ? -.45f : intermediate ? -.70f : -.78f;
                else
                    target = name.Contains("Spread") ? -.05f : proximal ? -.90f : intermediate ? -.96f : -.90f;
                if (name.StartsWith("Right"))
                {
                    // A rounded knob sits within the central palm. The longer
                    // handbrake cylinder uses a tighter finger wrap and axial thumb.
                    float gearTarget = name.Contains("Thumb")
                        ? name.Contains("Spread") ? -.60f : proximal ? -.60f : intermediate ? -.55f : -.65f
                        : name.Contains("Spread") ? -.05f : proximal ? -.65f : intermediate ? -.82f : -.75f;
                    float brakeTarget = name.Contains("Thumb")
                        ? name.Contains("Spread") ? -.45f : proximal ? -.30f : intermediate ? -.40f : -.45f
                        : name.Contains("Spread") ? -.10f : proximal ? -.75f : intermediate ? -.90f : -.90f;
                    target = Mathf.Lerp(target, gearTarget, gearGrip);
                    target = Mathf.Lerp(target, brakeTarget, handbrakeGrip);
                }
                if (name.StartsWith(DashboardUsesLeftHand ? "Left" : "Right") && DashboardReachWeight > .001f)
                {
                    bool index = name.Contains("Index");
                    bool thumb = name.Contains("Thumb");
                    bool spread = name.Contains("Spread");
                    float dashboardPose;
                    if (DashboardAction == "Ignition")
                        dashboardPose = spread ? thumb ? -.45f : -.08f
                            : index ? proximal ? -.50f : -.65f
                            : thumb ? proximal ? -.60f : -.60f : -.70f;
                    else
                        dashboardPose = spread ? -.08f : index ? .70f : thumb ? -.35f : -.75f;
                    target = Mathf.Lerp(target, dashboardPose, DashboardReachWeight);
                }
                if (ExternalHandTarget && name.StartsWith(ExternalHandIsLeft ? "Left" : "Right"))
                {
                    float openingCurl = name.Contains("Spread") ? -.1f : name.Contains("Thumb") ? -.35f : -.58f;
                    float openingPose = Mathf.Lerp(humanPose.muscles[i], openingCurl, ExternalFingerWeight);
                    target = Mathf.Lerp(target, openingPose, ExternalHandWeight);
                }
                target = WindowFingerTarget(name, target);
                humanPose.muscles[i] = Mathf.Lerp(humanPose.muscles[i], target, weight);
            }
            poseHandler.SetHumanPose(ref humanPose);
        }

        bool TryRightHandleCavity(out Vector3 centre)
        {
            // A cylinder belongs inside the curled fingers, not inside the
            // palm's skin. Reconstruct that cavity after the HumanPose curl,
            // using the measured three-joint arcs on middle and ring fingers.
            Vector3 middle, ring;
            bool hasMiddle = TryFingerArcCentre(HumanBodyBones.RightMiddleProximal,
                HumanBodyBones.RightMiddleIntermediate, HumanBodyBones.RightMiddleDistal, out middle);
            bool hasRing = TryFingerArcCentre(HumanBodyBones.RightRingProximal,
                HumanBodyBones.RightRingIntermediate, HumanBodyBones.RightRingDistal, out ring);
            centre = hasMiddle && hasRing ? (middle + ring) * .5f : hasMiddle ? middle : ring;
            return hasMiddle || hasRing;
        }

        bool TryHandCavity(bool left, out Vector3 centre)
        {
            bool a = TryFingerArcCentre(left ? HumanBodyBones.LeftMiddleProximal : HumanBodyBones.RightMiddleProximal,
                left ? HumanBodyBones.LeftMiddleIntermediate : HumanBodyBones.RightMiddleIntermediate,
                left ? HumanBodyBones.LeftMiddleDistal : HumanBodyBones.RightMiddleDistal, out Vector3 middle);
            bool b = TryFingerArcCentre(left ? HumanBodyBones.LeftRingProximal : HumanBodyBones.RightRingProximal,
                left ? HumanBodyBones.LeftRingIntermediate : HumanBodyBones.RightRingIntermediate,
                left ? HumanBodyBones.LeftRingDistal : HumanBodyBones.RightRingDistal, out Vector3 ring);
            centre = a && b ? (middle + ring) * .5f : a ? middle : ring;
            return a || b;
        }

        Vector3 WheelPalmContact(bool left, Vector3 cavity)
        {
            Contact grip = left ? leftWheel : rightWheel;
            Limb arm = left ? leftArm : rightArm;
            Vector3 radial = transform.InverseTransformVector(grip.parent.TransformVector(grip.point)).normalized;
            // The Animator's wrist has not been solved yet at this stage. Express
            // the radial clearance in the desired grip frame, so idle animation
            // cannot rotate that clearance or move the hand through the spokes.
            Vector3 localCavity = arm.end.InverseTransformPoint(cavity);
            WheelGrip(left, out _, out Quaternion frame);
            Vector3 clearance = Quaternion.Inverse(frame * arm.frameToBone)
                * transform.TransformVector(radial * .008f);
            Vector3 scale = arm.end.lossyScale;
            clearance = new Vector3(clearance.x / scale.x, clearance.y / scale.y, clearance.z / scale.z);
            return localCavity - clearance;
        }

        bool TryFingerArcCentre(HumanBodyBones proximal, HumanBodyBones intermediate,
            HumanBodyBones distal, out Vector3 centre)
        {
            centre = Vector3.zero;
            Transform a = animator.GetBoneTransform(proximal);
            Transform b = animator.GetBoneTransform(intermediate);
            Transform c = animator.GetBoneTransform(distal);
            if (!a || !b || !c) return false;
            Vector3 ab = b.position - a.position, ac = c.position - a.position;
            Vector3 normal = Vector3.Cross(ab, ac);
            if (normal.sqrMagnitude < 1e-10f) return false;
            Vector3 offset = (ac.sqrMagnitude * Vector3.Cross(normal, ab)
                + ab.sqrMagnitude * Vector3.Cross(ac, normal)) / (2f * normal.sqrMagnitude);
            // Nearly straight fingers describe an unbounded circle, not a grip.
            // Reject that case by the finger's own measured articulated length.
            float fingerLength = ab.magnitude + Vector3.Distance(b.position, c.position);
            if (offset.magnitude > fingerLength || offset.sqrMagnitude < 1e-8f) return false;
            centre = a.position + offset;
            return true;
        }

        internal static float SolveContact(Limb limb, Vector3 contact, Quaternion frame, Vector3 pole, float weight,
            Vector3 elbowHinge = default, float hingeWeight = 0f)
        {
            if (limb == null || !limb.upper || !limb.lower || !limb.end) return 0f;
            Quaternion desiredRotation = frame * limb.frameToBone;
            Quaternion rotation = desiredRotation;
            Vector3 scaledContact = Vector3.Scale(limb.contactInBone, limb.end.lossyScale);
            Vector3 origin = limb.upper.position;
            float a = Vector3.Distance(origin, limb.lower.position);
            float b = Vector3.Distance(limb.lower.position, limb.end.position);
            if (a < .001f || b < .001f) return 0f;
            Quaternion upper = limb.upper.rotation, lower = limb.lower.rotation, end = limb.end.rotation;
            float pronation = 0f;
            for (int pass = 0; pass < (limb.isHand ? 4 : 1); pass++)
            {
                Vector3 target = contact - rotation * scaledContact;
                Vector3 delta = target - origin;
                float d = Mathf.Clamp(delta.magnitude, Mathf.Abs(a - b) + .002f, a + b - .003f);
                Vector3 dir = delta.normalized;
                Vector3 bend = Vector3.ProjectOnPlane(pole, dir).normalized;
                if (bend.sqrMagnitude < .001f) bend = Vector3.ProjectOnPlane(limb.lower.position - origin, dir).normalized;
                float along = (a * a - b * b + d * d) / (2f * d);
                Vector3 joint = origin + dir * along + bend * Mathf.Sqrt(Mathf.Max(0f, a * a - along * along));
                limb.upper.rotation = Quaternion.FromToRotation(limb.lower.position - origin, joint - origin) * limb.upper.rotation;
                limb.lower.rotation = Quaternion.FromToRotation(limb.end.position - limb.lower.position,
                    origin + dir * d - limb.lower.position) * limb.lower.rotation;
                // The final position solve uses exactly the rotation assigned below.
                // Recomputing wrist rotation after it would displace the palm again.
                if (limb.isHand && pass < 3)
                {
                    // Roll the forearm about its length; keep wrist bending restrained.
                    // The next solve retains the palm contact with this anatomical wrist.
                    Vector3 axis = (limb.end.position - limb.lower.position).normalized;
                    Quaternion neutral = limb.lower.rotation * limb.neutralWrist;
                    Quaternion difference = desiredRotation * Quaternion.Inverse(neutral);
                    float twist = 2f * Mathf.Atan2(Vector3.Dot(new Vector3(difference.x, difference.y, difference.z), axis), difference.w) * Mathf.Rad2Deg;
                    twist = Mathf.DeltaAngle(0f, twist);
                    float nextPronation = Mathf.Clamp(pronation + twist, -75f, 75f);
                    limb.lower.rotation = Quaternion.AngleAxis(nextPronation - pronation, axis) * limb.lower.rotation;
                    pronation = nextPronation;
                    neutral = limb.lower.rotation * limb.neutralWrist;
                    rotation = desiredRotation;
                }
            }
            if (hingeWeight > .001f && elbowHinge.sqrMagnitude > .5f)
            {
                Vector3 humerus = (limb.lower.position - limb.upper.position).normalized;
                Vector3 normal = Vector3.Cross(humerus, limb.end.position - limb.lower.position).normalized;
                Vector3 hinge = Vector3.ProjectOnPlane(limb.upper.rotation * elbowHinge, humerus).normalized;
                if (normal.sqrMagnitude > .9f && hinge.sqrMagnitude > .9f)
                {
                    // Rotate about the humerus, preserving the elbow location.
                    // Counter-rotate descendants in world space so the wrist,
                    // palm contact and hand orientation remain exactly solved.
                    Quaternion lowerWorld = limb.lower.rotation, handWorld = limb.end.rotation;
                    float roll = Vector3.SignedAngle(hinge, normal, humerus) * hingeWeight;
                    limb.upper.rotation = Quaternion.AngleAxis(roll, humerus) * limb.upper.rotation;
                    limb.lower.rotation = lowerWorld;
                    limb.end.rotation = handWorld;
                }
            }
            Quaternion solvedUpper = limb.upper.rotation, solvedLower = limb.lower.rotation;
            limb.upper.rotation = Quaternion.Slerp(upper, solvedUpper, weight);
            limb.lower.rotation = Quaternion.Slerp(lower, solvedLower, weight);
            limb.end.rotation = Quaternion.Slerp(end, rotation, weight);
            return Vector3.Distance(limb.end.TransformPoint(limb.contactInBone), contact);
        }

        void OnDisable()
        {
            RestoreCollarView();
            UnityEngine.Rendering.RenderPipelineManager.beginCameraRendering -= BeforeCollarCamera;
            UnityEngine.Rendering.RenderPipelineManager.endCameraRendering -= AfterCollarCamera;
            collarVisible = false;
            if (collarViewRenderer) collarViewRenderer.enabled = false;
            if (seatIndex >= 0) EndOccupancy();
        }

        void OnDestroy()
        {
            ReleaseCollarView();
            ReleasePassengerContactMeshes();
        }

        void ReleasePassengerContactMeshes()
        {
            passengerFloorSurface?.Dispose();
            passengerFloorSurface = null;
            if (passengerFeetMesh)
            {
                if (Application.isPlaying) Destroy(passengerFeetMesh); else DestroyImmediate(passengerFeetMesh);
            }
            passengerFeetMesh = null;
            passengerFeetSkin = null;
            if (passengerLegMesh)
            {
                if (Application.isPlaying) Destroy(passengerLegMesh); else DestroyImmediate(passengerLegMesh);
            }
            if (passengerHandMesh)
            {
                if (Application.isPlaying) Destroy(passengerHandMesh); else DestroyImmediate(passengerHandMesh);
            }
            passengerLegMesh = passengerHandMesh = null;
            passengerLegSkin = passengerHandSkin = null;
            passengerLegTriangles = null;
            passengerVertexIsLeft = null;
            passengerSurfaceReady = false;
            PassengerLeftHandSurfaceLift = PassengerRightHandSurfaceLift = 0f;
        }
        sealed class SeatedCollarGeometry
        {
            readonly SkinnedMeshRenderer skin;
            readonly Transform head;
            readonly Mesh baked;
            readonly List<Vector3> vertices = new List<Vector3>(2048);
            public SkinnedMeshRenderer Skin => skin;
            public Vector2 SurfaceUv { get; private set; }
            int[] collarIds;
            Vector3[] world;
            bool attempted;
        
            public SeatedCollarGeometry(SkinnedMeshRenderer skin, Transform head)
            {
                this.skin = skin;
                this.head = head;
                baked = new Mesh { name = "SeatedCollar_ReadOnlyBake", hideFlags = HideFlags.HideAndDontSave };
                baked.MarkDynamic();
            }
        
            // Returns an owned reusable array; caller reads it immediately, does not modify/retain it.
            public bool TrySample(out Vector3[] points)
            {
                points = null;
                if (!skin || !head || !skin.sharedMesh) return false;
                skin.BakeMesh(baked); // Same local-space convention as existing successful geometry exports.
                baked.GetVertices(vertices);
                if (!attempted)
                {
                    attempted = true;
                    Discover();
                }
                if (collarIds == null) return false;
                for (int i = 0; i < collarIds.Length; i++)
                {
                    int id = collarIds[i];
                    if (id < 0 || id >= vertices.Count) return false; // Changed source mesh: fail closed, never guess.
                    world[i] = skin.transform.TransformPoint(vertices[id]);
                }
                points = world;
                return true;
            }
        
            void Discover()
            {
                // Discovery allocations occur once. Weld in WORLD space: .01mm precision.
                var representatives = new List<int>();
                var weld = new int[vertices.Count];
                var unique = new Dictionary<Vector3Int, int>();
                for (int i = 0; i < vertices.Count; i++)
                {
                    Vector3 p = skin.transform.TransformPoint(vertices[i]);
                    var key = new Vector3Int(Mathf.RoundToInt(p.x * 100000f),
                        Mathf.RoundToInt(p.y * 100000f), Mathf.RoundToInt(p.z * 100000f));
                    if (!unique.TryGetValue(key, out int id))
                    {
                        id = representatives.Count;
                        unique.Add(key, id);
                        representatives.Add(i);
                    }
                    weld[i] = id;
                }
                var edges = new Dictionary<ulong, int>();
                var triangles = new List<int>();
                for (int sub = 0; sub < baked.subMeshCount; sub++)
                {
                    baked.GetTriangles(triangles, sub);
                    for (int i = 0; i < triangles.Count; i += 3)
                        for (int e = 0; e < 3; e++)
                        {
                            int a = weld[triangles[i + e]], b = weld[triangles[i + (e + 1) % 3]];
                            if (a == b) continue;
                            ulong key = ((ulong)(uint)Mathf.Min(a, b) << 32) | (uint)Mathf.Max(a, b);
                            edges.TryGetValue(key, out int count);
                            edges[key] = count + 1;
                        }
                }
                var adjacent = new Dictionary<int, List<int>>();
                foreach (var edge in edges)
                {
                    if (edge.Value != 1) continue;
                    int a = (int)(edge.Key >> 32), b = (int)(edge.Key & uint.MaxValue);
                    if (!adjacent.TryGetValue(a, out var aa)) adjacent[a] = aa = new List<int>(2);
                    if (!adjacent.TryGetValue(b, out var bb)) adjacent[b] = bb = new List<int>(2);
                    aa.Add(b); bb.Add(a);
                }
                var seen = new HashSet<int>();
                var queue = new Queue<int>();
                var component = new List<int>();
                float best = float.PositiveInfinity;
                foreach (int start in adjacent.Keys)
                {
                    if (!seen.Add(start)) continue;
                    queue.Enqueue(start); component.Clear(); bool closed = true;
                    while (queue.Count > 0)
                    {
                        int id = queue.Dequeue(); component.Add(id);
                        if (adjacent[id].Count != 2) closed = false;
                        foreach (int next in adjacent[id]) if (seen.Add(next)) queue.Enqueue(next);
                    }
                    if (!closed || component.Count < 8 || component.Count > 64) continue;
                    Vector3 center = Vector3.zero;
                    foreach (int id in component) center += skin.transform.TransformPoint(vertices[representatives[id]]);
                    center /= component.Count;
                    float distance = Vector3.Distance(center, head.position);
                    if (distance > .20f || distance >= best) continue;
                    bool compact = true;
                    foreach (int id in component)
                        if (Vector3.Distance(skin.transform.TransformPoint(vertices[representatives[id]]), center) > .20f)
                            compact = false;
                    if (!compact) continue;
                    best = distance;
                    collarIds = new int[component.Count];
                    int current = component[0], previous = -1;
                    for (int i = 0; i < component.Count; i++) { collarIds[i] = representatives[current]; int next = adjacent[current][0] == previous ? adjacent[current][1] : adjacent[current][0]; previous = current; current = next; }
                }
                if (collarIds != null) { world = new Vector3[collarIds.Length]; var uv = new List<Vector2>(); baked.GetUVs(0, uv); if (uv.Count == vertices.Count) SurfaceUv = uv[collarIds[0]]; }
            }
        
            public void Dispose()
            {
                if (baked) UnityEngine.Object.Destroy(baked);
            }
        }
        
    }
}










