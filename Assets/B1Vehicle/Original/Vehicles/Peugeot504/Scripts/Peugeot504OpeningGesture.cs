using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Handle contact precedes panel motion. DriverPose remains the seated bone owner.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(710)]
    public sealed class Peugeot504OpeningGesture : MonoBehaviour
    {
        [System.Serializable]
        public sealed class DoorPullSurface { public Vector3[] localPoints = new Vector3[0]; }
        public DoorPullSurface[] seatedPullSurfaces = new DoorPullSurface[4];
        [Tooltip("Recover the stored exterior approach and hand gestures. Disabled: exterior E operates the panel directly; seated gestures remain active.")]
        public bool animateExteriorInteractions = false;

        public bool Busy { get; private set; }
        public float ContactError { get; private set; }
        public float Progress => Busy ? Mathf.Clamp01(elapsed / duration) : 0f;
        Peugeot504OccupantSystem owner;
        Peugeot504DoorController door;
        Peugeot504TrunkController trunk;
        Peugeot504DriverPose driver;
        LakeFirstPerson player;
        Animator animator;
        PackCharacterAnimation locomotion;
        HorrorCharacterAnimation horrorLocomotion;
        PlayerObjectGrabAnimation grab;
        FlashlightAnimatorParameter flashlight;
        PlayerObjectInteraction interaction;
        CharacterController controller;
        SeatedCharacterVisibility visibility;
        Peugeot504DriverPose.Limb leftArm, rightArm, arm;
        Vector3 leftPalmContact, rightPalmContact, leftBarContact, rightBarContact;
        HumanPoseHandler poseHandler;
        HumanPose humanPose;
        Transform target, panel;
        Vector3 handleLocal;
        bool seated, left, open, operated, movementWas, cursorWas, locomotionWas, grabWas, equippedWas, pocketedWas;
        float elapsed, duration, approachTime, originalSpeed, initialCrouch, weight;
        float gripWeight, releaseTime;
        bool released;
        float doorSide;
        float reachRejectedUntil;
        bool exteriorOpening, approaching, horrorLocomotionWas;
        float approachDeadline, blockedApproachTime, operationTime;
        int contactFrames;
        int seatedPhase;
        float seatedPhaseTime;
        Vector3 seatedLatchPoint, seatedPullPoint;
        Quaternion seatedHandleRotation, seatedPullRotation;
        public int SeatedPhase => seatedPhase;
        Vector3 approachGoal, retreatGoal, outward;
        float originalAnimatorSpeed;
        readonly System.Collections.Generic.Dictionary<string, float> openingParameters = new System.Collections.Generic.Dictionary<string, float>();
        const float StandingReachLeanLimit = 70f;
        float StandingHandleLeanLimit => exteriorOpening ? 40f : door ? 30f : StandingReachLeanLimit;
        public bool IsApproaching => Busy && approaching;
        public bool HasOperated => operated;
        public bool SeatedPullContact => Busy && seated && door && (!open || seatedPhase >= 2);

        public static bool ReachWasRejected(Peugeot504OccupantSystem occupant)
        {
            var gesture = occupant.GetComponent<Peugeot504OpeningGesture>();
            return gesture && Time.time < gesture.reachRejectedUntil;
        }

        void Awake()
        {
            owner = GetComponent<Peugeot504OccupantSystem>();
            driver = GetComponent<Peugeot504DriverPose>();
            player = Object.FindObjectOfType<LakeFirstPerson>();
            var visual = GameObject.Find(owner ? owner.seatedAnimatorName : "Player_Visual_UrbanMan");
            animator = visual ? visual.GetComponent<Animator>() : null;
            if (animator && animator.isHuman)
            {
                leftArm = Peugeot504DriverPose.CalibrateArm(animator, true);
                rightArm = Peugeot504DriverPose.CalibrateArm(animator, false);
                leftPalmContact = leftArm.contactInBone;
                rightPalmContact = rightArm.contactInBone;
                leftBarContact = BarContact(leftArm, true);
                rightBarContact = BarContact(rightArm, false);
            }
        }

        Vector3 BarContact(Peugeot504DriverPose.Limb limb, bool isLeft)
        {
            var index = animator.GetBoneTransform(isLeft ? HumanBodyBones.LeftIndexProximal : HumanBodyBones.RightIndexProximal);
            var little = animator.GetBoneTransform(isLeft ? HumanBodyBones.LeftLittleProximal : HumanBodyBones.RightLittleProximal);
            if (!index || !little) return limb.contactInBone;
            Vector3 palmNormal = limb.end.rotation * Quaternion.Inverse(limb.frameToBone) * Vector3.up;
            Vector3 knuckles = (index.position + little.position) * .5f;
            return limb.end.InverseTransformPoint(Vector3.Lerp(limb.end.position, knuckles, .90f) + palmNormal * .012f);
        }

        static Peugeot504OpeningGesture Get(Peugeot504OccupantSystem occupant)
        {
            var gesture = occupant.GetComponent<Peugeot504OpeningGesture>();
            return gesture ? gesture : occupant.gameObject.AddComponent<Peugeot504OpeningGesture>();
        }
        public static bool IsBusy(Peugeot504OccupantSystem occupant)
        {
            var gesture = occupant.GetComponent<Peugeot504OpeningGesture>();
            return gesture && gesture.Busy;
        }
        public static bool TryToggle(Peugeot504OccupantSystem occupant, Peugeot504DoorController opening)
            => RequestDoor(occupant, opening, !opening.WantsOpen);
        public static bool RequestDoor(Peugeot504OccupantSystem occupant, Peugeot504DoorController opening, bool open)
        {
            occupant.RegisterLocalDoorRequest(opening);
            return Get(occupant).Begin(opening, null, open);
        }
        public static bool TryToggle(Peugeot504OccupantSystem occupant, Peugeot504TrunkController opening)
            => Get(occupant).Begin(null, opening, !opening.IsOpen);

        bool Begin(Peugeot504DoorController nextDoor, Peugeot504TrunkController nextTrunk, bool nextOpen)
        {
            if (Busy || !player || owner.IsSeatTransitioning) return false;
            if (owner.sunVisors && owner.sunVisors.IsAnimating) return false;
            if (!owner.LocalPlayerSeated && !animateExteriorInteractions)
                return nextDoor ? nextDoor.SetOpen(nextOpen) : nextTrunk && nextTrunk.SetOpen(nextOpen);
            if (!animator || !animator.isHuman) return nextDoor ? nextDoor.SetOpen(nextOpen) : nextTrunk && nextTrunk.SetOpen(nextOpen); // Sendero has no humanoid arm rig; use the original panel mechanism.
            door = nextDoor; trunk = nextTrunk; open = nextOpen;
            seated = owner.LocalPlayerSeated;
            exteriorOpening = !seated && open;
            // The exterior bar sits at the knuckle line. Keep the original palm
            // contact for the interior pull and the trunk's different grip.
            leftArm.contactInBone = exteriorOpening && door ? leftBarContact : leftPalmContact;
            rightArm.contactInBone = exteriorOpening && door ? rightBarContact : rightPalmContact;
            approaching = false;
            panel = door ? door.transform : trunk.trunkLid;
            if (!panel) return false;
            int index = 0;
            if (door)
                for (int i = 0; i < 4; i++) if (owner.DoorForQA(i) == door) { index = i; break; }
            doorSide = index % 2 == 0 ? -1f : 1f;
            left = seated ? index == 0 || index == 2 : Vector3.Dot(panel.position - player.transform.position, player.transform.right) < 0f;
            arm = left ? leftArm : rightArm;
            if (arm == null) return false;
            // Audited source mesh handle centres, in each panel's own moving space.
            if (door)
            {
                Vector3[] exterior = {
                    new Vector3(.0000406f,.0082028f,-.0002797f), new Vector3(-.000053f,.0082022f,-.0002797f),
                    new Vector3(-.0001139f,.0079055f,-.0002321f), new Vector3(.0001016f,.0079047f,-.0002321f) };
                Vector3[] interior = {
                    new Vector3(.0009819f,.0019941f,-.0003974f), new Vector3(-.0009846f,.0019919f,-.0003974f),
                    new Vector3(.0011339f,.0019601f,-.0003815f), new Vector3(-.0011368f,.0019572f,-.0003815f) };
                // Closing pulls the long armrest handle, not the small release
                // latch at the front of the door. Points lie on the source mesh.
                Vector3[] pull = {
                    new Vector3(.0011412f,.0048762f,-.0022071f), new Vector3(-.0011480f,.0048737f,-.0022071f),
                    new Vector3(.0010979f,.0030849f,-.0014860f), new Vector3(-.0011022f,.0030821f,-.0014860f) };
                if (seated) pull[index] = ReachablePullPoint(door, index, pull[index], arm.upper.position);
                handleLocal = (seated ? open ? interior : pull : exterior)[index];
                seatedLatchPoint = interior[index];
                seatedPullPoint = pull[index];
            }
            else handleLocal = new Vector3(0f, .00585f, -.00075f);
            target = new GameObject("__OpeningHandContact").transform;
            target.SetParent(panel, false);
            target.localPosition = handleLocal;
            Vector3 handle = target.position;
            if (!seated)
            {
                // Choose from the actual handle, rather than the hinge. The hinge
                // can be on the opposite side of the character's reachable arm.
                left = Vector3.SqrMagnitude(leftArm.upper.position - handle)
                    < Vector3.SqrMagnitude(rightArm.upper.position - handle);
                arm = left ? leftArm : rightArm;
            }
            // Seated occupants grasp the top of the pull with palm down.
            // The stored exterior bar gesture retains its underhand frame.
            Vector3 forward = seated ? (index % 2 == 0 ? -transform.right : transform.right)
                : (index % 2 == 0 ? transform.right : -transform.right);
            Vector3 palmNormal = seated && door ? -transform.up : transform.up;
            if (!door) { forward = -transform.up; palmNormal = -transform.forward; }
            target.rotation = Quaternion.LookRotation(forward.sqrMagnitude > .01f ? forward : transform.forward, palmNormal);
            if (seated && door)
            {
                // Calibrate once from the actual shoulder; do not chase a wrist
                // frame that itself changes when the arm solver reaches.
                Vector3 towardHandle = Vector3.ProjectOnPlane(handle - arm.upper.position, transform.up);
                if (towardHandle.sqrMagnitude < .0001f) towardHandle = doorSide * transform.right;
                target.rotation = Quaternion.LookRotation(towardHandle.normalized, -transform.up);
                seatedHandleRotation = Quaternion.Inverse(panel.rotation) * target.rotation;
                Quaternion remaining = Quaternion.AngleAxis(door.openAngleDeg * (1f - door.OpenAmount), Vector3.forward);
                Quaternion openRotation = panel.rotation * remaining;
                Vector3 openPoint = panel.TransformPoint(remaining * seatedPullPoint);
                Vector3 pullApproach = Vector3.ProjectOnPlane(openPoint - arm.upper.position, transform.up).normalized;
                seatedPullRotation = Quaternion.Inverse(openRotation) * Quaternion.LookRotation(pullApproach, -transform.up);
                if (!open) seatedHandleRotation = seatedPullRotation;
                seatedPhase = 0;
                seatedPhaseTime = 0f;
                contactFrames = 0;
                ContactError = float.PositiveInfinity;
            }
            if (!seated && !exteriorOpening && !CanReachStandingHandle())
            {
                // Wrist frames differ between hands; the nearest shoulder does not
                // always give the shortest final reach to a low handle.
                left = !left; arm = left ? leftArm : rightArm;
                if (!CanReachStandingHandle())
                {
                    Destroy(target.gameObject); target = null;
                    // Aimed door use has its own interaction range. Keep the
                    // contact gesture only when a hand can actually reach;
                    // do not force the player into the panel's swing to use it.
                    if (door)
                    {
                        reachRejectedUntil = 0f;
                        return door.SetOpen(open);
                    }
                    reachRejectedUntil = 0f;
                    return trunk && trunk.SetOpen(open);
                }
            }
            reachRejectedUntil = 0f;
            released = false; releaseTime = 0f; weight = gripWeight = 0f;
            elapsed = 0f; operated = false; Busy = true;
            originalSpeed = door ? door.angularSpeedDegPerSec : trunk.angularSpeedDegPerSec;
            if (door) door.angularSpeedDegPerSec = 85f;
            else trunk.angularSpeedDegPerSec = 85f;
            // DriverPose owns every seated limb, including passengers. The
            // independent pose handler is reserved for standing interactions.
            if (!seated) poseHandler = new HumanPoseHandler(animator.avatar, animator.transform);
            if (!seated)
            {
                originalAnimatorSpeed = animator.speed;
                openingParameters.Clear();
                if (exteriorOpening)
                    foreach (AnimatorControllerParameter parameter in animator.parameters)
                        if (parameter.type == AnimatorControllerParameterType.Float)
                            openingParameters[parameter.name] = animator.GetFloat(parameter.name);
                movementWas = player.enabled; cursorWas = player.preserveCursorLockOnDisable;
                player.preserveCursorLockOnDisable = true; player.enabled = false;
                controller = player.GetComponent<CharacterController>();
                locomotion = animator.GetComponent<PackCharacterAnimation>(); grab = animator.GetComponent<PlayerObjectGrabAnimation>();
                flashlight = animator.GetComponent<FlashlightAnimatorParameter>(); interaction = player.GetComponent<PlayerObjectInteraction>();
                locomotionWas = locomotion && locomotion.enabled; grabWas = grab && grab.enabled;
                horrorLocomotion = animator.GetComponent<HorrorCharacterAnimation>();
                horrorLocomotionWas = horrorLocomotion && horrorLocomotion.enabled;
                equippedWas = flashlight && flashlight.Equipped; pocketedWas = interaction && interaction.VehiclePocketed;
                if (locomotion) locomotion.enabled = false;
                if (exteriorOpening && horrorLocomotion) horrorLocomotion.enabled = false;
                if (grab) grab.enabled = false;
                if (flashlight) flashlight.SetVehicleHandsOccupied(true);
                if (interaction) interaction.SetVehiclePocketed(true);
                visibility = new SeatedCharacterVisibility(animator);
                approachTime = 0f;
                initialCrouch = animator.GetFloat("Crouch");
                animator.speed = 1f;
                animator.CrossFade("Locomotion", .12f, 0);
                animator.SetFloat("MoveX",0f); animator.SetFloat("MoveZ",0f);
                animator.SetFloat("Speed",0f); animator.SetBool("Grounded",true);
            }
            else approachTime = 0f;
            duration = 1.10f;
            if (exteriorOpening)
            {
                if (!controller || !controller.enabled) { Finish(); return false; }
                outward = door ? doorSide * transform.right : -transform.forward;
                // Keep the capsule outside the real closed panel. Standing a
                // little behind the handle also leaves room for its forward arc.
                approachGoal = handle + outward * .62f - (door ? transform.forward * .22f : Vector3.zero);
                approachGoal.y = player.transform.position.y;
                float distance = Vector3.ProjectOnPlane(approachGoal - player.transform.position, Vector3.up).magnitude;
                approachDeadline = Mathf.Clamp(distance / 1.15f + 1f, 1.1f, 3.5f);
                blockedApproachTime = 0f;
                contactFrames = 0;
                approaching = true;
                approachTime = duration = float.PositiveInfinity;
                ContactError = float.PositiveInfinity;
            }
            return true;
        }

        void Update()
        {
            if (!Busy) return;
            elapsed += Time.deltaTime;
            if (seated && door)
            {
                UpdateSeatedDoor();
                return;
            }
            if (exteriorOpening && approaching)
            {
                Vector3 remaining = Vector3.ProjectOnPlane(approachGoal - player.transform.position, Vector3.up);
                float step = Mathf.Min(remaining.magnitude, 1.15f * Mathf.Min(Time.deltaTime, .05f));
                float travelled = MoveStanding(remaining.sqrMagnitude > .0001f ? remaining.normalized * step : Vector3.zero);
                Vector3 facing = Vector3.ProjectOnPlane(target.position - player.transform.position, Vector3.up);
                if (facing.sqrMagnitude > .0001f)
                    player.transform.rotation = Quaternion.Slerp(player.transform.rotation,
                        Quaternion.LookRotation(facing, Vector3.up), 1f - Mathf.Exp(-10f * Time.deltaTime));
                animator.SetFloat("Crouch", initialCrouch);
                if (remaining.magnitude < .065f)
                {
                    approaching = false;
                    approachTime = elapsed;
                    animator.SetFloat("MoveX", 0f); animator.SetFloat("MoveZ", 0f); animator.SetFloat("Speed", 0f);
                    left = Vector3.SqrMagnitude(leftArm.upper.position - target.position)
                        < Vector3.SqrMagnitude(rightArm.upper.position - target.position);
                    arm = left ? leftArm : rightArm;
                }
                else
                {
                    blockedApproachTime = travelled < .002f ? blockedApproachTime + Time.deltaTime : 0f;
                    if (elapsed > approachDeadline || blockedApproachTime > .6f) AbortExteriorOpening();
                }
                return;
            }
            float t = elapsed - approachTime;
            if (exteriorOpening)
            {
                Vector3 step = Vector3.zero;
                if (operated && door)
                {
                    Vector3 remaining = Vector3.ProjectOnPlane(retreatGoal - player.transform.position, Vector3.up);
                    step = remaining.sqrMagnitude > .0001f ? remaining.normalized * Mathf.Min(remaining.magnitude, 1.35f * Mathf.Min(Time.deltaTime, .05f)) : Vector3.zero;
                }
                MoveStanding(step);
                float bend = Stage(0f, .28f, t) * (released ? 1f - Stage(releaseTime + .08f, releaseTime + .5f, t) : 1f);
                animator.SetFloat("Crouch", Mathf.Lerp(initialCrouch, Mathf.Max(initialCrouch, .35f), bend));
                if (!operated && t > 1.6f) { AbortExteriorOpening(); return; }
            }
            // One reach blend, independent fingers, then a return to the current
            // base pose. Stop chasing the rotating panel once the hand lets go.
            if (!released && (exteriorOpening ? operated && t >= operationTime + .12f : t >= .54f)) ReleaseHand();
            bool barGrip = exteriorOpening && door;
            weight = Stage(0f, .30f, t) * (released ? 1f - (barGrip
                ? Stage(releaseTime, releaseTime + .40f, t)
                : Stage(releaseTime + .12f, releaseTime + .50f, t)) : 1f);
            // Shape the bar grip before the final approach so straight fingers
            // do not enter the door skin on their way around the handle.
            gripWeight = (barGrip ? Stage(.04f, .20f, t) : Stage(.22f, .34f, t))
                * (released ? 1f - (barGrip
                    ? Stage(releaseTime + .10f, releaseTime + .30f, t)
                    : Stage(releaseTime, releaseTime + .12f, t)) : 1f);
            if (!operated && t >= .36f && (!exteriorOpening || contactFrames >= 2))
            {
                if (door) door.SetOpen(open); else trunk.SetOpen(open);
                operated = true;
                if (exteriorOpening)
                {
                    operationTime = t;
                    retreatGoal = player.transform.position + outward * .90f - (door ? transform.forward * .12f : Vector3.zero);
                    duration = elapsed + (door ? 1f : .75f);
                }
            }
            if (seated && owner.LocalSeatIndex == 0 && driver)
            {
                driver.ExternalHandTarget = target;
                driver.ExternalHandIsLeft = left;
                driver.ExternalHandWeight = weight;
                driver.ExternalFingerWeight = gripWeight;
                // DriverPose computes the least torso lean needed by the wrist.
                // Keep the pelvis planted instead of applying a preset body shift.
                driver.ExternalBodyOffset = Vector3.zero;
                driver.ExternalTorsoYaw = driver.ExternalTorsoRoll = 0f;
            }
            if (elapsed >= duration) Finish();
        }

        void LateUpdate()
        {
            if (!Busy || !target) return;
            if (seated && door) return;
            if (exteriorOpening && approaching) { visibility?.UpdateBounds(); TrackOpeningView(); return; }
            if (operated && !released && (exteriorOpening || elapsed >= .40f) && !ComfortableHandleReach()) ReleaseHand();
            // DriverPose owns this arm and its finger muscles. Other seats must
            // acquire the handle after the passenger's seated pose is applied.
            if (seated && owner.LocalSeatIndex == 0 && driver) return;
            visibility?.UpdateBounds();
            poseHandler.GetHumanPose(ref humanPose);
            string side = left ? "Left" : "Right";
            for (int i = 0; i < HumanTrait.MuscleCount; i++)
            {
                string name = HumanTrait.MuscleName[i];
                if (!name.StartsWith(side) || (!name.Contains("Stretched") && !name.Contains("Spread"))) continue;
                float curl = name.Contains("Spread") ? -.1f : name.Contains("Thumb") ? -.35f : -.58f;
                humanPose.muscles[i] = Mathf.Lerp(humanPose.muscles[i], curl, gripWeight);
            }
            poseHandler.SetHumanPose(ref humanPose);
            if (!seated || owner.LocalSeatIndex != 0)
            {
                LeanPassengerToHandle(seated ? 28f : StandingHandleLeanLimit);
                Vector3 pole = player.transform.TransformDirection(new Vector3(left ? -.4f : .4f, -.7f, -.25f));
                ContactError = Peugeot504DriverPose.SolveContact(arm, target.position, target.rotation, pole, weight);
                if (exteriorOpening && !operated)
                    contactFrames = weight > .98f && ContactError <= .025f ? contactFrames + 1 : 0;
            }
            if (exteriorOpening) TrackOpeningView();
        }

        void UpdateSeatedDoor()
        {
            if (!driver || !driver.Active || !owner.LocalPlayerSeated || owner.IsSeatTransitioning)
            {
                Finish();
                return;
            }
            seatedPhaseTime += Time.deltaTime;
            ContactError = left ? driver.LeftHandContactError : driver.RightHandContactError;
            if (seatedPhase == 0)
            {
                weight = Stage(0f, .35f, seatedPhaseTime);
                gripWeight = Stage(.20f, .35f, seatedPhaseTime);
                contactFrames = weight > .995f && ContactError < .035f ? contactFrames + 1 : 0;
                if (contactFrames >= 2)
                {
                    seatedPhase = open ? 1 : 3;
                    seatedPhaseTime = 0f;
                    contactFrames = 0;
                }
                else if (seatedPhaseTime > 2f) StartSeatedReturn();
            }
            else if (seatedPhase == 1)
            {
                // Release the interior latch before moving the panel. A short
                // finger squeeze reads separately from the following push.
                weight = 1f;
                gripWeight = 1f;
                if (seatedPhaseTime >= .12f)
                {
                    seatedPhase = 2;
                    seatedPhaseTime = 0f;
                }
            }
            else if (seatedPhase == 2)
            {
                float transfer = Stage(0f, .24f, seatedPhaseTime);
                target.localPosition = Vector3.Lerp(seatedLatchPoint, seatedPullPoint, transfer);
                target.localRotation = Quaternion.Slerp(seatedHandleRotation, seatedPullRotation, transfer);
                weight = 1f;
                gripWeight = 1f - Mathf.Sin(transfer * Mathf.PI) * .8f;
                contactFrames = transfer > .995f && ContactError < .035f ? contactFrames + 1 : 0;
                if (contactFrames >= 2)
                {
                    seatedPhase = 3;
                    seatedHandleRotation = seatedPullRotation;
                    seatedPhaseTime = 0f;
                }
                else if (seatedPhaseTime > 2f) StartSeatedReturn();
            }
            else if (seatedPhase == 3)
            {
                weight = gripWeight = 1f;
                if (!operated)
                {
                    // The ordinary door controller retains obstruction and
                    // gameplay authority; no pose assignment bypasses it.
                    if (!door.SetOpen(open)) { StartSeatedReturn(); }
                    else operated = true;
                }
                bool finished = open ? door.OpenAmount >= .999f : door.OpenAmount <= .001f;
                if (operated && finished) StartSeatedReturn();
                // An obstructed panel stays where its controller stopped it.
                // Release the hand after a bounded wait, never teleport it.
                else if (seatedPhaseTime > 3f) StartSeatedReturn();
            }
            else
            {
                weight = 1f - Stage(0f, .38f, seatedPhaseTime);
                gripWeight = 1f - Stage(0f, .16f, seatedPhaseTime);
                if (seatedPhaseTime >= .38f) { Finish(); return; }
            }
            if (!released && seatedPhase != 2)
                target.localRotation = seatedHandleRotation;
            driver.ExternalHandTarget = target;
            driver.ExternalHandIsLeft = left;
            driver.ExternalHandWeight = weight;
            driver.ExternalFingerWeight = gripWeight;
            driver.ExternalBodyOffset = Vector3.zero;
            driver.ExternalTorsoYaw = driver.ExternalTorsoRoll = 0f;
        }

        Vector3 ReachablePullPoint(Peugeot504DoorController door, int index, Vector3 audited, Vector3 shoulder)
        {
            if (seatedPullSurfaces == null || index >= seatedPullSurfaces.Length
                || seatedPullSurfaces[index] == null || seatedPullSurfaces[index].localPoints == null) return audited;
            Vector3 result = audited;
            float best = float.PositiveInfinity;
            foreach (Vector3 p in seatedPullSurfaces[index].localPoints)
            {
                // The rear baked bounds also contain the lower upholstered
                // panel. The raised armrest lip starts above this measured gap;
                // retain only its real bar points for both pushing and pulling.
                if (index >= 2 && p.y < audited.y - .0007f) continue;
                // The front half of the original raised armrest bar is the
                // reachable pulling surface. Choose its actual inward/top lip,
                // not a point on the upholstered panel below it.
                    // Evaluate the same bar in its fully open pose so the point
                    // remains reachable through the entire push/pull, not just
                    // at the closed end of the swing.
                    Quaternion remaining = Quaternion.AngleAxis(door.openAngleDeg * (1f - door.OpenAmount), Vector3.forward);
                    float distance = (door.transform.TransformPoint(remaining * p) - shoulder).sqrMagnitude;
                    if (distance < best) { best = distance; result = p; }
            }
            return result;
        }

        void StartSeatedReturn()
        {
            if (seatedPhase == 4) return;
            seatedPhase = 4;
            seatedPhaseTime = 0f;
            released = true;
            // Withdraw toward the live base pose from the last world contact,
            // rather than inheriting any later movement of a blocked door.
            if (target) target.SetParent(null, true);
        }

        void TrackOpeningView()
        {
            if (!player.eyes || !target) return;
            Vector3 toward = target.position - player.eyes.transform.position;
            float pitch = Mathf.Atan2(-toward.y, Vector3.ProjectOnPlane(toward, Vector3.up).magnitude) * Mathf.Rad2Deg;
            Quaternion look = Quaternion.Euler(Mathf.Clamp(pitch, -75f, 75f), 0f, 0f);
            player.eyes.transform.localRotation = Quaternion.Slerp(player.eyes.transform.localRotation,
                look, 1f - Mathf.Exp(-10f * Time.deltaTime));
        }

        float MoveStanding(Vector3 planarStep)
        {
            Vector3 before = player.transform.position;
            controller.Move(planarStep + Vector3.down * 2f * Mathf.Min(Time.deltaTime, .05f));
            Vector3 actual = Vector3.ProjectOnPlane(player.transform.position - before, Vector3.up);
            float speed = actual.magnitude / Mathf.Max(.0001f, Time.deltaTime);
            Vector3 local = player.transform.InverseTransformDirection(actual);
            Vector3 direction = local.sqrMagnitude > .000001f ? local.normalized : Vector3.zero;
            float motion = Mathf.Clamp01(speed / .32f);
            animator.SetFloat("MoveX", direction.x * motion);
            animator.SetFloat("MoveZ", direction.z * motion);
            animator.SetFloat("Speed", speed);
            animator.SetFloat("Run", 0f);
            animator.SetFloat("Playback", speed > .015f ? Mathf.Clamp(speed / 2f, .1f, 1.5f) : 1f);
            animator.SetBool("Grounded", controller.isGrounded);
            return actual.magnitude;
        }

        void AbortExteriorOpening()
        {
            reachRejectedUntil = Time.time + 1.5f;
            Finish();
        }

        static float Stage(float start, float end, float time)
            => Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(start, end, time));

        void ReleaseHand()
        {
            released = true; releaseTime = exteriorOpening ? elapsed - approachTime : elapsed;
            // Keep the last contact frame for withdrawal; the moving handle is
            // no longer the target after the fingers open.
            target.SetParent(null, true);
        }

        bool ComfortableHandleReach()
        {
            float reach = Vector3.Distance(arm.upper.position, arm.lower.position)
                + Vector3.Distance(arm.lower.position, arm.end.position) - .015f;
            Vector3 wrist = HandleWristPosition();
            Vector3 shoulder = arm.upper.position;
            if (!seated || owner.LocalSeatIndex != 0)
            {
                Transform spine = animator.GetBoneTransform(HumanBodyBones.Spine);
                if (spine)
                {
                    Quaternion lean = ReachLean(spine.position, shoulder, wrist, reach, seated ? 28f : StandingHandleLeanLimit);
                    shoulder = spine.position + lean * (shoulder - spine.position);
                }
            }
            return Vector3.Distance(shoulder, wrist) <= reach;
        }

        void LeanPassengerToHandle(float maxAngle = 28f)
        {
            Transform spine = animator.GetBoneTransform(HumanBodyBones.Spine);
            if (!spine) return;
            float reach = Vector3.Distance(arm.upper.position,arm.lower.position)
                + Vector3.Distance(arm.lower.position,arm.end.position) - .025f;
            Vector3 wrist = HandleWristPosition();
            Quaternion lean = ReachLean(spine.position, arm.upper.position, wrist, reach, maxAngle);
            spine.rotation = Quaternion.Slerp(Quaternion.identity, lean, weight) * spine.rotation;
        }

        Vector3 HandleWristPosition()
        {
            Quaternion rotation = target.rotation * arm.frameToBone;
            return target.position - rotation * Vector3.Scale(arm.contactInBone, arm.end.lossyScale);
        }

        bool CanReachStandingHandle()
        {
            Transform spine = animator.GetBoneTransform(HumanBodyBones.Spine);
            if (!spine) return false;
            float reach = Vector3.Distance(arm.upper.position, arm.lower.position)
                + Vector3.Distance(arm.lower.position, arm.end.position) - .025f;
            Vector3 wrist = HandleWristPosition();
            Quaternion lean = ReachLean(spine.position, arm.upper.position, wrist, reach, StandingHandleLeanLimit);
            Vector3 shoulder = spine.position + lean * (arm.upper.position - spine.position);
            return Vector3.Distance(shoulder, wrist) <= reach + .015f;
        }

        internal static Quaternion ReachLean(Vector3 pivot, Vector3 shoulder, Vector3 wrist, float reach, float limit)
        {
            Vector3 from = shoulder - pivot, toward = wrist - pivot;
            float radius = from.magnitude, distance = toward.magnitude;
            if (radius < .001f || distance < .001f || Vector3.Distance(shoulder, wrist) <= reach)
                return Quaternion.identity;
            float cosine = (radius * radius + distance * distance - reach * reach) / (2f * radius * distance);
            float reachableAngle = Mathf.Acos(Mathf.Clamp(cosine, -1f, 1f)) * Mathf.Rad2Deg;
            float turn = Mathf.Clamp(Vector3.Angle(from, toward) - reachableAngle, 0f, limit);
            return Quaternion.RotateTowards(Quaternion.identity, Quaternion.FromToRotation(from, toward), turn);
        }

        void Finish()
        {
            if (!Busy) return;
            Busy = false;
            if (door) door.angularSpeedDegPerSec = originalSpeed;
            if (trunk) trunk.angularSpeedDegPerSec = originalSpeed;
            if (driver)
            {
                driver.ExternalHandTarget = null; driver.ExternalHandWeight = driver.ExternalFingerWeight = 0f;
                driver.ExternalBodyOffset = Vector3.zero; driver.ExternalTorsoYaw = driver.ExternalTorsoRoll = 0f;
            }
            poseHandler?.Dispose(); poseHandler = null;
            if (target) Destroy(target.gameObject);
            if (!seated)
            {
                visibility?.Dispose(); visibility = null;
                if (interaction) interaction.SetVehiclePocketed(pocketedWas);
                if (flashlight) { flashlight.SetVehicleHandsOccupied(false); flashlight.SetEquipped(equippedWas); }
                if (grab) grab.enabled = grabWas;
                if (locomotion) locomotion.enabled = locomotionWas;
                if (exteriorOpening && horrorLocomotion) horrorLocomotion.enabled = horrorLocomotionWas;
                if (exteriorOpening)
                {
                    foreach (var parameter in openingParameters) animator.SetFloat(parameter.Key, parameter.Value);
                    animator.speed = originalAnimatorSpeed;
                }
                animator.SetFloat("Crouch",initialCrouch);
                player.preserveCursorLockOnDisable = cursorWas; player.enabled = movementWas;
                if (exteriorOpening && player.eyes)
                {
                    float pitch = player.eyes.transform.localEulerAngles.x;
                    if (pitch > 180f) pitch -= 360f;
                    player.SetLook(player.transform.eulerAngles.y, pitch);
                }
            }
        }
        void OnDisable() => Finish();
    }
}
