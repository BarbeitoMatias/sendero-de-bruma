using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;

/// <summary>
/// Reusable camera-ray pickup and carried-object owner. It does not drive arm bones;
/// animation consumes HandIKTarget and HandIKWeight in world space.
/// </summary>
[DisallowMultipleComponent]
[DefaultExecutionOrder(120)]
public sealed class PlayerObjectInteraction : MonoBehaviour
{
    [Header("References")]
    public Camera view;
    public Transform holdAnchor;

    [Header("Pickup")]
    public LayerMask interactionMask = ~0;
    [Min(.1f)] public float pickupReach = 2.25f;
    public Key interactionKey = Key.E;

    [Header("Hold pose")]
    public Vector3 automaticAnchorLocalPosition = new Vector3(-.25f, -.48f, .20f);
    public Vector3 automaticAnchorLocalEulerAngles;
    [Min(0f)] public float positionSharpness = 18f;
    [Min(0f)] public float rotationSharpness = 16f;
    [Range(.01f, .5f)] public float minimumWallRadius = .055f;
    [Range(.03f, .65f)] public float maximumWallRadius = .32f;
    [Min(0f)] public float wallPadding = .025f;

    [Header("Drop")]
    [Range(0f, 1f)] public float inheritedVelocity = .7f;
    [Min(0f)] public float dropForwardVelocity = .35f;

    public System.Func<HorrorGrabbable,bool> AdditionalPickupPermission;
    bool PickupAllowed(HorrorGrabbable item){if(!Sendero.Story.StoryDirector.MayPickup(this,item))return false;if(AdditionalPickupPermission==null)return true;foreach(System.Func<HorrorGrabbable,bool> gate in AdditionalPickupPermission.GetInvocationList())if(!gate(item))return false;return true;}
    public HorrorGrabbable HeldObject { get; private set; }
    public Transform HandIKTarget { get; private set; }
    public float HandIKWeight { get; private set; }
    public bool VehiclePocketed { get; private set; }
    public bool SocketPlacementInProgress => socketPlacementItem;
    public string SocketPlacementFailure { get; private set; }
    public string HeldReleaseReason { get; private set; }
    public string SocketPlacementBlocker { get; private set; }
    public bool WorkstationHandHeld => HeldObject && workstationGoal;
    Transform workstationGoal, workstationWrist;
    Vector3 workstationWristLocal;
    Quaternion workstationWristRotation;
    Transform rightShoulder, rightElbow, rightWrist;

    public bool TryBeginWorkbenchHold(HorrorGrabbable item, Transform goal,
        Vector3 wristLocal, Quaternion wristRotation)
    {
        if (!goal || !movement || !movement.WorkstationActive || !TryPickup(item)) return false;
        workstationGoal = goal;
        workstationWristLocal = wristLocal;
        workstationWristRotation = wristRotation;
        var marker = new GameObject("Runtime_WorkbenchWrist");
        workstationWrist = marker.transform;
        workstationWrist.SetParent(item.transform, false);
        workstationWrist.SetLocalPositionAndRotation(wristLocal, wristRotation);
        HandIKTarget = workstationWrist;
        return true;
    }

    readonly RaycastHit[] rayHits = new RaycastHit[32];
    readonly Collider[] holdOverlapHits = new Collider[48];
    readonly List<CollisionPair> ignoredPlayerCollisions = new List<CollisionPair>();
    Collider[] playerColliders;
    Collider[] heldColliders;
    LakeFirstPerson movement;
    Transform playerRoot;
    Transform leftShoulder, leftElbow, leftWrist;
    Transform originalParent;
    Rigidbody heldBody;
    bool originalKinematic;
    bool originalUseGravity;
    bool originalDetectCollisions;
    RigidbodyInterpolation originalInterpolation;
    CollisionDetectionMode originalCollisionMode;
    RigidbodyConstraints originalConstraints;
    Vector3 originalLinearVelocity;
    Vector3 originalAngularVelocity;
    Vector3 gripOffsetInRoot;
    Quaternion gripRotationInRoot;
    Vector3 wallCenterOffsetInRoot;
    float heldWallRadius;
    float heldQueryRadius;
    float targetIKWeight;
    HorrorGame.Vehicles.Peugeot504OccupantSystem vehicleOccupancy;
    IHeldObjectPoseConstraint heldPoseConstraint;
    IHeldObjectReleaseConstraint heldReleaseConstraint;
    Vector3 previousOwnerPosition;
    HorrorGrabbable socketPlacementItem;
    Vector3 socketStartPosition, socketTargetPosition;
    Quaternion socketStartRotation, socketTargetRotation;
    float socketPlacementTime, socketPlacementDuration, socketPlacementLiftHeight;
    bool socketPlacementStagedLift;
    System.Action<bool> socketPlacementCompletion;
    Collider socketPlacementCollider;
    Renderer[] pocketRenderers;
    Collider[] pocketColliders;
    bool[] pocketRendererStates, pocketColliderStates;

    struct CollisionPair
    {
        public Collider player;
        public Collider item;
        public bool wasIgnored;
    }

    void Awake()
    {
        if (!view) view = GetComponentInChildren<Camera>(true);
        movement = GetComponentInParent<LakeFirstPerson>();
        vehicleOccupancy = Object.FindObjectOfType<HorrorGame.Vehicles.Peugeot504OccupantSystem>();
        playerRoot = movement ? movement.transform : transform;
        previousOwnerPosition = playerRoot.position;
        playerColliders = playerRoot.GetComponentsInChildren<Collider>(true);
        var animator=playerRoot.GetComponentInChildren<Animator>();
        if(animator && animator.isHuman)
        {
            leftShoulder=animator.GetBoneTransform(HumanBodyBones.LeftUpperArm);
            leftElbow=animator.GetBoneTransform(HumanBodyBones.LeftLowerArm);
            leftWrist=animator.GetBoneTransform(HumanBodyBones.LeftHand);
            rightShoulder=animator.GetBoneTransform(HumanBodyBones.RightUpperArm);
            rightElbow=animator.GetBoneTransform(HumanBodyBones.RightLowerArm);
            rightWrist=animator.GetBoneTransform(HumanBodyBones.RightHand);
        }
        EnsureHoldAnchor();
    }

    void EnsureHoldAnchor()
    {
        if (holdAnchor || !view) return;
        var anchorObject = new GameObject("Runtime_ObjectHoldAnchor");
        holdAnchor = anchorObject.transform;
        holdAnchor.SetParent(view.transform, false);
        holdAnchor.localPosition = automaticAnchorLocalPosition;
        holdAnchor.localRotation = Quaternion.Euler(automaticAnchorLocalEulerAngles);
    }

    void Update()
    {
        if(Sendero.Story.StoryDirector.OwnsInteraction)return;
        if (HorrorGame.Online.OnlineAuthority.IsRemoteActor(this) || HorrorGame.Online.OnlineAuthority.InputBlocked) return;
        if (VehiclePocketed) return;
        if (movement && movement.WorkstationActive)
        {
            HandIKWeight = Mathf.MoveTowards(HandIKWeight, targetIKWeight, Time.deltaTime * 6f);
            return;
        }
        var keyboard = Keyboard.current;
        if (!SocketPlacementInProgress && Cursor.lockState == CursorLockMode.Locked && !(movement && movement.testInput) && keyboard != null && keyboard[interactionKey].wasPressedThisFrame)
        {
            if (HorrorGame.Online.OnlineAuthority.TrySendInteraction()) return;
            // Give the aimed vehicle action ownership of E before drop/pickup.
            // The occupant system records the consumed frame, preventing a second toggle.
            if (vehicleOccupancy && vehicleOccupancy.TryContextInteraction()) return;
            if (TryContextDoorInteraction()) return;
            if (HeldObject) { if(!TryCollectSenderoLamp())TryDrop(); }
            else TryPickup();
        }

        HandIKWeight = Mathf.MoveTowards(HandIKWeight, targetIKWeight, Time.deltaTime * 6f);
        if (!HeldObject && HandIKWeight <= .001f) HandIKTarget = null;
    }

    void LateUpdate()
    {
        Vector3 ownerDisplacement = playerRoot ? playerRoot.position - previousOwnerPosition : Vector3.zero;
        if (playerRoot) previousOwnerPosition = playerRoot.position;
        if (VehiclePocketed) return;
        if (!HeldObject) return;
        if (!holdAnchor)
        {
            TryDrop();
            return;
        }

        if (SocketPlacementInProgress)
        {
            UpdateSocketPlacement();
            return;
        }

        if (WorkstationHandHeld) { UpdateWorkbenchHeld(); return; }

        CalculateHeldPose(out Vector3 targetPosition, out Quaternion targetRotation);
        heldReleaseConstraint?.EvaluateRequestedHeldPose(targetPosition, targetRotation, ownerDisplacement);
        targetPosition = AvoidWalls(targetPosition, targetRotation);

        float positionBlend = 1f - Mathf.Exp(-positionSharpness * Time.deltaTime);
        float rotationBlend = 1f - Mathf.Exp(-rotationSharpness * Time.deltaTime);
        Vector3 position = Vector3.Lerp(HeldObject.transform.position, targetPosition, positionBlend);
        Quaternion rotation = Quaternion.Slerp(HeldObject.transform.rotation, targetRotation, rotationBlend);
        // The blend can otherwise cut through a corner while turning, even if
        // its destination is clear. Keep the rendered pose in the same pocket.
        position = AvoidWalls(position, rotation);
        if (heldPoseConstraint != null)
        {
            for (int i = 0; i < 3; i++)
            {
                heldPoseConstraint.ConstrainHeldPose(ref position, ref rotation);
                position = AvoidWalls(position, rotation);
            }
            Vector3 bounded = position;
            heldPoseConstraint.ConstrainHeldPose(ref bounded, ref rotation);
            if ((bounded - position).sqrMagnitude > .000004f)
            {
                // Incompatible wall/tether constraints release from the last clear held pose.
                HeldReleaseReason = "WallTether:" + Vector3.Distance(bounded, position).ToString("F5");
                TryDrop();
                return;
            }
            position = bounded;
        }

        if (heldReleaseConstraint != null && heldReleaseConstraint.ReleaseRequested)
        {
            // Drop from the last published clear pose, before the hand can separate.
            HeldReleaseReason = "Length";
            TryDrop();
            return;
        }

        if (heldBody)
        {
            heldBody.position = position;
            heldBody.rotation = rotation;
        }
        else HeldObject.transform.SetPositionAndRotation(position, rotation);
    }

    void UpdateWorkbenchHeld()
    {
        CalculateHeldPose(out Vector3 at, out Quaternion rotation);
        float blend = 1f - Mathf.Exp(-positionSharpness * Time.deltaTime);
        Vector3 from = HeldObject.transform.position;
        Quaternion original = HeldObject.transform.rotation;
        at = Vector3.Lerp(from, at, blend);
        rotation = Quaternion.Slerp(original, rotation, blend);
        heldPoseConstraint?.ConstrainHeldPose(ref at, ref rotation);
        // Mouse movement may jump across the whole work surface in one frame.
        // Keep the real kinematic lug slow enough for the native cable contacts
        // to follow, instead of projecting a locked chain through the battery.
        at = Vector3.MoveTowards(from, at, .30f * Mathf.Min(Time.deltaTime, .04f));
        rotation = Quaternion.RotateTowards(original, rotation, 100f * Mathf.Min(Time.deltaTime, .04f));
        // A mouse-controlled hand sweeps from its last clear pose, rather than
        // being retracted into the ordinary left-side carry pocket.
        int steps = Mathf.Clamp(Mathf.CeilToInt(Vector3.Distance(from, at) / .009f), 1, 32);
        Vector3 accepted = from;
        Quaternion acceptedRotation = original;
        for (int i = 1; i <= steps; i++)
        {
            Vector3 point = Vector3.Lerp(from, at, i / (float)steps);
            Quaternion turn = Quaternion.Slerp(original, rotation, i / (float)steps);
            if (!SocketPoseClear(point, turn)) break;
            accepted = point; acceptedRotation = turn;
        }
        if (heldBody) { heldBody.position = accepted; heldBody.rotation = acceptedRotation; }
        else HeldObject.transform.SetPositionAndRotation(accepted, acceptedRotation);
    }

    /// <summary>Finds an unobstructed door under the camera ray without changing it.</summary>
    public bool TryGetAimedDoor(out HorrorHingedDoor door)
    {
        door = null;
        if (VehiclePocketed || !view) return false;
        // Keep this ahead of pickup/drop: carrying an item must not prevent E
        // from operating a door. Player and carried-item colliders are ignored;
        // the first remaining hit still has to be the door itself.
        if (!TryNearestExternalHit(view.transform.position, view.transform.forward,
                pickupReach, 0f, HeldObject, out RaycastHit hit)) return false;
        door = hit.collider.GetComponentInParent<HorrorHingedDoor>();
        return door && door.isActiveAndEnabled;
    }

    /// <summary>Operates an unobstructed hinged door under the camera ray.</summary>
    public bool TryContextDoorInteraction()
    {
        return TryGetAimedDoor(out HorrorHingedDoor door) && door.TryToggle(playerRoot);
    }

    /// <summary>Attempts to pick up the first unobstructed grabbable under the view ray.</summary>
    public bool TryCollectSenderoLamp(){if(VehiclePocketed||!view)return false;if(!TryNearestExternalHit(view.transform.position,view.transform.forward,pickupReach,0f,null,out RaycastHit hit))return false;var lamp=hit.collider.GetComponentInParent<SenderoScratchFlashlight>();return lamp&&lamp.TryCollect(this);}

    public bool TryPickup()
    {
        if(HeldObject)return TryCollectSenderoLamp();
        if (VehiclePocketed || HeldObject || !view) return false;
        if (!TryNearestExternalHit(
                view.transform.position,
                view.transform.forward,
                pickupReach,
                0f,
                null,
                out RaycastHit hit)) return false;

        var onlineLight = hit.collider.GetComponentInParent<HorrorGame.Online.OnlineDroppedLight>();
        if (onlineLight) return onlineLight.TryCollect(this);
        DroppedFlashlightPickup flashlightPickup = hit.collider.GetComponentInParent<DroppedFlashlightPickup>();
        if (flashlightPickup) return flashlightPickup.TryCollect(this);

        var senderoLamp=hit.collider.GetComponentInParent<SenderoScratchFlashlight>();
        if(senderoLamp)return senderoLamp.TryCollect(this);
        HorrorGrabbable candidate = hit.collider.GetComponentInParent<HorrorGrabbable>();
        return candidate && TryPickup(candidate);
    }

    public HorrorGrabbable GetAimedGrabbable()
    {
        if (VehiclePocketed || !view || HeldObject) return null;
        return TryNearestExternalHit(view.transform.position, view.transform.forward,
            pickupReach, 0f, null, out RaycastHit hit) ? hit.collider.GetComponentInParent<HorrorGrabbable>() : null;
    }

    /// <summary>
    /// Deterministic QA/gameplay entry point. Reach and line-of-sight are still enforced.
    /// </summary>
    public bool TryPickup(HorrorGrabbable candidate)
    {
        if (VehiclePocketed || HeldObject || !candidate || !candidate.canGrab || !view) return false;
        if (!CanReachUnobstructed(candidate)) return false;
        if (!PickupAllowed(candidate) || !candidate.TryClaim(this)) return false;

        HeldReleaseReason = null;
        HeldObject = candidate;
        heldPoseConstraint = candidate.GetComponent<IHeldObjectPoseConstraint>();
        heldReleaseConstraint = candidate.GetComponent<IHeldObjectReleaseConstraint>();
        heldBody = candidate.Body ? candidate.Body : candidate.GetComponent<Rigidbody>();
        originalParent = candidate.transform.parent;
        Transform grip = candidate.GripTransform;
        gripOffsetInRoot = Quaternion.Inverse(candidate.transform.rotation) * (grip.position - candidate.transform.position);
        gripRotationInRoot = Quaternion.Inverse(candidate.transform.rotation) * grip.rotation;
        heldColliders = candidate.GetComponentsInChildren<Collider>(true);
        heldWallRadius = ResolveWallRadius(candidate, heldColliders, out wallCenterOffsetInRoot);

        CaptureAndSetBodyForHold();
        IgnorePlayerCollisions();
        candidate.transform.SetParent(null, true);

        HandIKTarget = candidate.HandIKTransform;
        targetIKWeight = HandIKTarget ? candidate.handIKWeight : 0f;
        return true;
    }

    /// <summary>A socket may exclude its vehicle's coarse body hull; the real lid and world obstacles still block reach.</summary>
    public bool TryPickupFromSocket(HorrorGrabbable candidate, Collider vehicleHull)
    {
        if (!candidate || !CanReachUnobstructed(candidate, vehicleHull)) return false;
        return TryPickupFromStorage(candidate);
    }

    public HorrorGrabbable DetachHeldObjectForStorage()
    {
        if (VehiclePocketed || !HeldObject || !HeldObject.canStow) return null;
        return DetachHeldObject();
    }

    /// <summary>Transfers a claimed object to a physical socket without putting it in storage.</summary>
    public HorrorGrabbable DetachHeldObject()
    {
        if (VehiclePocketed || !HeldObject) return null;
        HorrorGrabbable item = HeldObject;
        ReleaseHeldObject(false);
        return item;
    }

    public bool TryPickupFromStorage(HorrorGrabbable candidate)
    {
        if (VehiclePocketed || HeldObject || !candidate || !candidate.canGrab || !view) return false;
        if (!PickupAllowed(candidate) || !candidate.TryClaim(this)) return false;

        HeldReleaseReason = null;
        HeldObject = candidate;
        heldPoseConstraint = candidate.GetComponent<IHeldObjectPoseConstraint>();
        heldReleaseConstraint = candidate.GetComponent<IHeldObjectReleaseConstraint>();
        heldBody = candidate.Body ? candidate.Body : candidate.GetComponent<Rigidbody>();
        originalParent = candidate.transform.parent;
        Transform grip = candidate.GripTransform;
        gripOffsetInRoot = Quaternion.Inverse(candidate.transform.rotation) * (grip.position - candidate.transform.position);
        gripRotationInRoot = Quaternion.Inverse(candidate.transform.rotation) * grip.rotation;
        heldColliders = candidate.GetComponentsInChildren<Collider>(true);
        heldWallRadius = ResolveWallRadius(candidate, heldColliders, out wallCenterOffsetInRoot);

        CaptureAndSetBodyForHold();
        IgnorePlayerCollisions();
        candidate.transform.SetParent(null, true);

        HandIKTarget = candidate.HandIKTransform;
        targetIKWeight = HandIKTarget ? candidate.handIKWeight : 0f;
        return true;
    }

    public bool TryDrop()
    {
        if (VehiclePocketed || !HeldObject || !HeldObject.canDrop) return false;
        ReleaseHeldObject(true);
        return true;
    }

    /// <summary>
    /// Keeps the prop and its authored wrist contact claimed during a short physical
    /// placement. This owner alone moves it; success releases it before the callback.
    /// The caller remains responsible for validating and occupying its socket.
    /// </summary>
    public bool TryBeginSocketPlacement(HorrorGrabbable item, Vector3 rootPosition,
        Quaternion rootRotation, float duration, System.Action<bool> completion, Collider socketCollider = null,
        float liftHeight = .03f, bool stagedLift = false)
    {
        if (!CanBeginSocketPlacement(item, rootPosition, rootRotation, socketCollider, liftHeight, stagedLift)) return false;
        socketPlacementItem = item;
        socketStartPosition = item.transform.position;
        socketStartRotation = item.transform.rotation;
        socketTargetPosition = rootPosition;
        socketTargetRotation = rootRotation;
        socketPlacementTime = 0f;
        socketPlacementDuration = Mathf.Clamp(duration, .16f, .8f);
        socketPlacementLiftHeight = Mathf.Clamp(liftHeight, 0f, .3f);
        socketPlacementStagedLift = stagedLift;
        socketPlacementCompletion = completion;
        socketPlacementCollider = socketCollider;
        return true;
    }

    public bool CanBeginSocketPlacement(HorrorGrabbable item, Vector3 rootPosition,
        Quaternion rootRotation, Collider socketCollider = null, float liftHeight = .03f, bool stagedLift = false)
    {
        SocketPlacementFailure = string.Empty;
        if (!isActiveAndEnabled || VehiclePocketed || SocketPlacementInProgress || !item
            || HeldObject != item || item.Owner != this || !view)
        { SocketPlacementFailure = "Ownership"; return false; }
        if (!SocketPoseReachable(rootPosition, rootRotation))
        { SocketPlacementFailure = "DestinationReach"; return false; }
        Vector3 start = item.transform.position;
        Quaternion startRotation = item.transform.rotation;
        // Check the whole approach before taking ownership of the transfer.
        // Only its final 5cm can contact the caller's designated socket surface.
        for (int i = 1; i <= 24; i++)
        {
            EvaluateSocketPlacementPose(start, startRotation, rootPosition, rootRotation,
                i / 24f, liftHeight, stagedLift, out Vector3 p, out Quaternion r);
            Collider contact = Vector3.Distance(p, rootPosition) <= .05f ? socketCollider : null;
            if (!SocketPoseReachable(p, r)) { SocketPlacementFailure = "ApproachReach:"+(i/24f); return false; }
            if (!SocketPoseClear(p, r, contact)) { SocketPlacementFailure = "ApproachBlocked:"+(i/24f)+":"+SocketPlacementBlocker; return false; }
            if (heldPoseConstraint != null)
            {
                Vector3 bounded = p;
                Quaternion boundedRotation = r;
                heldPoseConstraint.ConstrainHeldPose(ref bounded, ref boundedRotation);
                if ((bounded - p).sqrMagnitude > .000004f) return false;
            }
        }
        return true;
    }

    void EvaluateSocketPlacementPose(Vector3 start, Quaternion startRotation,
        Vector3 target, Quaternion targetRotation, float time, float liftHeight, bool stagedLift,
        out Vector3 position, out Quaternion rotation)
    {
        float t = Mathf.Clamp01(time);
        float lift = Mathf.Clamp(liftHeight, 0f, .3f);
        if (!stagedLift)
        {
            float eased = Mathf.SmoothStep(0f, 1f, t);
            position = Vector3.Lerp(start, target, eased)
                + playerRoot.up * (Mathf.Sin(eased * Mathf.PI) * lift);
            rotation = Quaternion.Slerp(startRotation, targetRotation, eased);
            return;
        }
        // Lift beside the table first, translate at its clearance height, then
        // lower onto the socket. Clearance is above the higher endpoint only;
        // it does not add a large arc on top of an already rising approach.
        Vector3 up = playerRoot.up;
        float height = Mathf.Max(Vector3.Dot(start, up), Vector3.Dot(target, up)) + lift;
        Vector3 raisedStart = start + up * (height - Vector3.Dot(start, up));
        Vector3 raisedTarget = target + up * (height - Vector3.Dot(target, up));
        if (t < .25f)
            position = Vector3.Lerp(start, raisedStart, Mathf.SmoothStep(0f, 1f, t / .25f));
        else if (t < .8f)
            position = Vector3.Lerp(raisedStart, raisedTarget, Mathf.SmoothStep(0f, 1f, (t - .25f) / .55f));
        else
            position = Vector3.Lerp(raisedTarget, target, Mathf.SmoothStep(0f, 1f, (t - .8f) / .2f));
        rotation = Quaternion.Slerp(startRotation, targetRotation, Mathf.SmoothStep(0f, 1f, Mathf.Clamp01(t / .8f)));
    }

    void UpdateSocketPlacement()
    {
        if (!socketPlacementItem || HeldObject != socketPlacementItem
            || !SocketPoseReachable(socketTargetPosition, socketTargetRotation))
        {
            SocketPlacementFailure = "DestinationLostReach";
            CancelSocketPlacement();
            return;
        }
        socketPlacementTime += Time.deltaTime;
        float t = Mathf.Clamp01(socketPlacementTime / socketPlacementDuration);
        EvaluateSocketPlacementPose(socketStartPosition, socketStartRotation,
            socketTargetPosition, socketTargetRotation, t, socketPlacementLiftHeight,
            socketPlacementStagedLift, out Vector3 position, out Quaternion rotation);
        Collider contact = Vector3.Distance(position, socketTargetPosition) <= .05f ? socketPlacementCollider : null;
        if (!SocketPoseReachable(position, rotation) || !SocketPoseClear(position, rotation, contact))
        {
            SocketPlacementFailure = (!SocketPoseReachable(position, rotation)?"MotionLostReach:":"MotionBlocked:")+t;
            CancelSocketPlacement();
            return;
        }
        if (heldPoseConstraint != null)
        {
            Vector3 bounded = position;
            Quaternion boundedRotation = rotation;
            heldPoseConstraint.ConstrainHeldPose(ref bounded, ref boundedRotation);
            if ((bounded - position).sqrMagnitude > .000004f)
            {
                CancelSocketPlacement();
                return;
            }
        }
        if (heldBody) { heldBody.position = position; heldBody.rotation = rotation; }
        else HeldObject.transform.SetPositionAndRotation(position, rotation);
        if (t < 1f) return;
        var completion = socketPlacementCompletion;
        ClearSocketPlacement();
        ReleaseHeldObject(false);
        completion?.Invoke(true);
    }

    bool SocketPoseReachable(Vector3 position, Quaternion rotation)
    {
        if (!HeldObject || !view || !playerRoot) return false;
        Transform wrist = WorkstationHandHeld ? workstationWrist : HeldObject.HandIKTransform;
        Vector3 offset = wrist ? Quaternion.Inverse(HeldObject.transform.rotation)
            * (wrist.position - HeldObject.transform.position) : gripOffsetInRoot;
        Vector3 hand = position + rotation * offset;
        if (Vector3.Distance(view.transform.position, hand) > pickupReach) return false;
        if (WorkstationHandHeld && rightShoulder && rightElbow && rightWrist)
        {
            float rightArm = Vector3.Distance(rightShoulder.position, rightElbow.position)
                + Vector3.Distance(rightElbow.position, rightWrist.position);
            return Vector3.Distance(rightShoulder.position, hand) <= rightArm * .99f;
        }
        // Animator resets its base pose before Late120. Service torso is authored
        // by its existing owner500; validate against that last actual posed frame.
        if (movement && movement.TryGetServiceArm(out Vector3 serviceShoulder, out float serviceArm))
            return Vector3.Distance(serviceShoulder, hand) <= serviceArm * .99f;
        if (!leftShoulder || !leftElbow || !leftWrist)
            return Vector3.Distance(playerRoot.position + playerRoot.up * 1.3f, hand) <= .85f;
        float armLength = Vector3.Distance(leftShoulder.position, leftElbow.position)
            + Vector3.Distance(leftElbow.position, leftWrist.position);
        return Vector3.Distance(leftShoulder.position, hand) <= armLength * .99f;
    }

    bool SocketPoseClear(Vector3 position, Quaternion rotation, Collider socketCollider = null)
    {
        SocketPlacementBlocker = string.Empty;
        Vector3 center = position + rotation * wallCenterOffsetInRoot;
        int count = Physics.OverlapSphereNonAlloc(center, heldQueryRadius + .012f,
            holdOverlapHits, interactionMask, QueryTriggerInteraction.Ignore);
        for (int i = 0; i < count; i++)
        {
            Collider other = holdOverlapHits[i];
            if (!other || HorrorGame.Vehicles.BatteryChargerCablePhysics.IsCableCollider(other) || other == socketCollider || IsWithin(other.transform, playerRoot) || IsWithin(other.transform, HeldObject.transform)) continue;
            foreach (Collider shape in heldColliders)
            {
                if (!shape || !shape.enabled || shape.isTrigger || !SupportsPenetration(shape)) continue;
                Vector3 offset = Quaternion.Inverse(HeldObject.transform.rotation)
                    * (shape.transform.position - HeldObject.transform.position);
                Quaternion shapeRotation = rotation * Quaternion.Inverse(HeldObject.transform.rotation) * shape.transform.rotation;
                if (Physics.ComputePenetration(shape, position + rotation * offset, shapeRotation,
                    other, other.transform.position, other.transform.rotation, out _, out float depth) && depth > .006f)
                {SocketPlacementBlocker=other.name;return false;}
            }
        }
        return true;
    }

    void ClearSocketPlacement()
    {
        socketPlacementItem = null;
        socketPlacementCompletion = null;
        socketPlacementCollider = null;
    }

    public void CancelSocketPlacement()
    {
        var completion = socketPlacementCompletion;
        ClearSocketPlacement();
        completion?.Invoke(false);
    }

    /// <summary>Keeps the item claimed and its original physics snapshot intact while seated.</summary>
    public void SetVehiclePocketed(bool pocketed)
    {
        if (VehiclePocketed == pocketed) return;
        VehiclePocketed = pocketed;
        if (pocketed) CancelSocketPlacement();
        if (pocketed)
        {
            HandIKWeight = targetIKWeight = 0f;
            HandIKTarget = null;
            if (!HeldObject) return;
            // Do not deactivate the grabbable: its OnDisable releases ownership.
            pocketRenderers = HeldObject.GetComponentsInChildren<Renderer>(true);
            pocketRendererStates = new bool[pocketRenderers.Length];
            for (int i = 0; i < pocketRenderers.Length; i++)
            {
                pocketRendererStates[i] = pocketRenderers[i].enabled;
                pocketRenderers[i].enabled = false;
            }
            pocketColliders = heldColliders != null ? (Collider[])heldColliders.Clone() : System.Array.Empty<Collider>();
            pocketColliderStates = new bool[pocketColliders.Length];
            for (int i = 0; i < pocketColliders.Length; i++)
            {
                if (!pocketColliders[i]) continue;
                pocketColliderStates[i] = pocketColliders[i].enabled;
                pocketColliders[i].enabled = false;
            }
            HeldObject.transform.SetParent(playerRoot, true);
            HeldObject.transform.localPosition = new Vector3(0f, .75f, 0f);
        }
        else
        {
            RestorePocketVisibility();
            if (!HeldObject) return;
            HeldObject.transform.SetParent(null, true);
            // Restore directly to the carried pose before rendering the first walking frame.
            CalculateHeldPose(out Vector3 position, out Quaternion rotation);
            position = AvoidWalls(position, rotation);
            HeldObject.transform.SetPositionAndRotation(position, rotation);
            if (heldBody) { heldBody.position = position; heldBody.rotation = rotation; }
            HandIKTarget = HeldObject.HandIKTransform;
            targetIKWeight = HandIKTarget ? HeldObject.handIKWeight : 0f;
        }
    }

    void RestorePocketVisibility()
    {
        if (pocketRenderers != null)
            for (int i = 0; pocketRendererStates != null && i < pocketRenderers.Length && i < pocketRendererStates.Length; i++)
                if (pocketRenderers[i]) pocketRenderers[i].enabled = pocketRendererStates[i];
        if (pocketColliderStates != null && pocketColliders != null)
            for (int i = 0; i < pocketColliders.Length && i < pocketColliderStates.Length; i++)
                if (pocketColliders[i]) pocketColliders[i].enabled = pocketColliderStates[i];
        pocketRenderers = null;
        pocketColliders = null;
        pocketRendererStates = pocketColliderStates = null;
    }

    internal void NotifyGrabbableUnavailable(HorrorGrabbable item)
    {
        if (HeldObject == item) ReleaseHeldObject(false);
    }

    bool CanReachUnobstructed(HorrorGrabbable candidate, Collider ignoredHull = null)
    {
        Vector3 origin = view.transform.position;
        Vector3 target = candidate.GripTransform.position;
        float distance = Vector3.Distance(origin, target);
        if (distance > pickupReach || distance <= .001f) return false;

        Vector3 direction = (target - origin) / distance;
        if (!TryNearestExternalHit(origin, direction, distance + .02f, 0f, null, out RaycastHit hit, ignoredHull))
            return true;
        return IsWithin(hit.collider.transform, candidate.transform);
    }

    void CalculateHeldPose(out Vector3 rootPosition, out Quaternion rootRotation)
    {
        HorrorGrabbable item = HeldObject;
        if (WorkstationHandHeld)
        {
            rootRotation = workstationGoal.rotation * Quaternion.Inverse(workstationWristRotation);
            rootPosition = workstationGoal.position - rootRotation * workstationWristLocal;
            return;
        }
        // Keep carried objects in a stable chest-space pocket. Using the full
        // camera rotation sends the anchor behind the shoulder when looking down.
        Vector3 planarForward = Vector3.ProjectOnPlane(view.transform.forward, playerRoot.up);
        if (planarForward.sqrMagnitude < .0001f) planarForward = playerRoot.forward;
        Quaternion levelView = Quaternion.LookRotation(planarForward.normalized, playerRoot.up);
        Vector3 anchorOffset = holdAnchor.localPosition + item.holdLocalPosition;
        float viewPitch = Mathf.Asin(Mathf.Clamp(Vector3.Dot(view.transform.forward, playerRoot.up), -1f, 1f)) * Mathf.Rad2Deg;
        Vector3 wantedGripPosition = view.transform.position + levelView * anchorOffset
            + playerRoot.up * Mathf.Clamp(viewPitch / 65f, -1f, 1f) * .12f;
        Vector3 safeLocal = playerRoot.InverseTransformPoint(wantedGripPosition);
        safeLocal.x = Mathf.Clamp(safeLocal.x, -.48f, -.08f);
        safeLocal.y = Mathf.Clamp(safeLocal.y, .76f, 1.34f);
        safeLocal.z = Mathf.Max(.18f, safeLocal.z);
        wantedGripPosition = playerRoot.TransformPoint(safeLocal);
        Quaternion wantedGripRotation = levelView * Quaternion.Euler(holdAnchor.localEulerAngles) * item.HoldLocalRotation;
        rootRotation = wantedGripRotation * Quaternion.Inverse(gripRotationInRoot);
        rootPosition = wantedGripPosition - rootRotation * gripOffsetInRoot;
        if(leftShoulder && leftElbow && leftWrist && item.HandIKTransform)
        {
            float reach=(Vector3.Distance(leftShoulder.position,leftElbow.position)+Vector3.Distance(leftElbow.position,leftWrist.position))*.93f;
            Vector3 offset=Quaternion.Inverse(item.transform.rotation)*(item.HandIKTransform.position-item.transform.position);
            Vector3 desiredHand=rootPosition+rootRotation*offset;
            Vector3 delta=desiredHand-leftShoulder.position;
            if(delta.magnitude>reach)rootPosition+=leftShoulder.position+delta.normalized*reach-desiredHand;
        }
    }

    Vector3 AvoidWalls(Vector3 desiredRootPosition, Quaternion desiredRootRotation)
    {
        if (!view || !HeldObject) return desiredRootPosition;
        Vector3 up = playerRoot.up;
        Vector3 desiredCenter = desiredRootPosition + desiredRootRotation * wallCenterOffsetInRoot;
        // Sweep out from the body at carry height, never from the eyes. An eye
        // origin retracts a low prop diagonally upward into the camera and pulls
        // its hand target there too.
        Vector3 forward = Vector3.ProjectOnPlane(view.transform.forward, up);
        if (forward.sqrMagnitude < .0001f) forward = playerRoot.forward;
        forward.Normalize();
        // Preserve the authored left-side carry lane while retracting toward the
        // torso; drawing toward its centre would make the hand cross the body.
        Vector3 origin = desiredCenter - forward * Mathf.Max(0f,
            Vector3.Dot(desiredCenter - playerRoot.position, forward));
        Vector3 delta = desiredCenter - origin;
        float distance = delta.magnitude;
        Vector3 center = desiredCenter;
        if (distance > .001f && TryNearestExternalHit(origin, delta / distance, distance,
                heldWallRadius, HeldObject, out RaycastHit hit))
            center = origin + delta / distance * Mathf.Max(0f, hit.distance - wallPadding);

        Vector3 root = desiredRootPosition + center - desiredCenter;
        // A cast cannot detect shapes already overlapping its origin. Resolve
        // those with the actual held collider shapes rather than a camera ray.
        for (int pass = 0; pass < 3; pass++)
        {
            root = KeepCarryClearOfEyes(root, desiredRootRotation);
            center = root + desiredRootRotation * wallCenterOffsetInRoot;
            int count = Physics.OverlapSphereNonAlloc(center, heldQueryRadius + wallPadding,
                holdOverlapHits, interactionMask, QueryTriggerInteraction.Ignore);
            bool moved = false;
            for (int i = 0; i < count; i++)
            {
                Collider other = holdOverlapHits[i];
                if (!other || HorrorGame.Vehicles.BatteryChargerCablePhysics.IsCableCollider(other) || IsWithin(other.transform, playerRoot) || IsWithin(other.transform, HeldObject.transform)) continue;
                foreach (Collider shape in heldColliders)
                {
                    if (!shape || !shape.enabled || !SupportsPenetration(shape)) continue;
                    Vector3 offset = Quaternion.Inverse(HeldObject.transform.rotation) *
                        (shape.transform.position - HeldObject.transform.position);
                    Quaternion rotation = desiredRootRotation * Quaternion.Inverse(HeldObject.transform.rotation) * shape.transform.rotation;
                    if (!Physics.ComputePenetration(shape, root + desiredRootRotation * offset, rotation,
                            other, other.transform.position, other.transform.rotation,
                            out Vector3 separation, out float depth)) continue;
                    // Sloped body panels must not lift the carried prop toward
                    // the face. A horizontal separation is sufficient for walls;
                    // floor/ceiling contacts retain their vertical response.
                    float vertical = Vector3.Dot(separation, up);
                    if (vertical > 0f && vertical < .85f)
                    {
                        Vector3 planar = Vector3.ProjectOnPlane(separation, up);
                        root += planar * ((depth + wallPadding) / Mathf.Max(.01f, planar.sqrMagnitude));
                    }
                    else root += separation * (depth + wallPadding);
                    moved = true;
                }
            }
            if (!moved) break;
        }
        return KeepCarryClearOfEyes(root, desiredRootRotation);
    }

    Vector3 KeepCarryClearOfEyes(Vector3 rootPosition, Quaternion rootRotation)
    {
        Vector3 up = playerRoot.up;
        Vector3 centerFromEye = rootPosition + rootRotation * wallCenterOffsetInRoot - view.transform.position;
        rootPosition += EyeClearanceLowering(centerFromEye, heldWallRadius + .12f, up);
        Transform wrist = HeldObject.HandIKTransform;
        if (wrist)
        {
            Vector3 wristOffset = Quaternion.Inverse(HeldObject.transform.rotation) *
                (wrist.position - HeldObject.transform.position);
            Vector3 wristFromEye = rootPosition + rootRotation * wristOffset - view.transform.position;
            rootPosition += EyeClearanceLowering(wristFromEye, .22f, up);
        }
        return rootPosition;
    }

    static Vector3 EyeClearanceLowering(Vector3 fromEye, float clearance, Vector3 up)
    {
        float horizontalSquared = Vector3.ProjectOnPlane(fromEye, up).sqrMagnitude;
        if (horizontalSquared >= clearance * clearance) return Vector3.zero;
        float maximumHeight = -Mathf.Sqrt(clearance * clearance - horizontalSquared);
        return up * Mathf.Min(0f, maximumHeight - Vector3.Dot(fromEye, up));
    }

    static bool SupportsPenetration(Collider shape)
    {
        return shape is BoxCollider || shape is SphereCollider || shape is CapsuleCollider ||
            (shape is MeshCollider mesh && mesh.convex);
    }

    bool TryNearestExternalHit(
        Vector3 origin,
        Vector3 direction,
        float distance,
        float radius,
        HorrorGrabbable ignoredItem,
        out RaycastHit nearest,
        Collider ignoredCollider = null)
    {
        int count = radius > .001f
            ? Physics.SphereCastNonAlloc(origin, radius, direction, rayHits, distance, interactionMask, QueryTriggerInteraction.Ignore)
            : Physics.RaycastNonAlloc(origin, direction, rayHits, distance, interactionMask, QueryTriggerInteraction.Ignore);

        nearest = default;
        float nearestDistance = float.PositiveInfinity;
        for (int i = 0; i < count; i++)
        {
            Collider collider = rayHits[i].collider;
            if (!collider || HorrorGame.Vehicles.BatteryChargerCablePhysics.IsCableCollider(collider) || collider == ignoredCollider || IsWithin(collider.transform, playerRoot)) continue;
            if (ignoredItem && IsWithin(collider.transform, ignoredItem.transform)) continue;
            if (rayHits[i].distance >= nearestDistance) continue;
            nearest = rayHits[i];
            nearestDistance = rayHits[i].distance;
        }
        return nearestDistance < float.PositiveInfinity;
    }

    float ResolveWallRadius(HorrorGrabbable item, Collider[] colliders, out Vector3 centerOffsetInRoot)
    {
        bool hasBounds = false;
        Bounds bounds = default;
        foreach (Collider collider in colliders)
        {
            if (!collider || !collider.enabled) continue;
            if (!hasBounds) { bounds = collider.bounds; hasBounds = true; }
            else bounds.Encapsulate(collider.bounds);
        }
        centerOffsetInRoot = hasBounds
            ? Quaternion.Inverse(item.transform.rotation) * (bounds.center - item.transform.position)
            : Vector3.zero;
        heldQueryRadius = hasBounds ? bounds.extents.magnitude : minimumWallRadius;
        if (item.holdCollisionRadius > 0f)
            return Mathf.Clamp(item.holdCollisionRadius, minimumWallRadius, maximumWallRadius);

        float radius = hasBounds ? Mathf.Min(bounds.extents.magnitude, maximumWallRadius) : minimumWallRadius;
        return Mathf.Clamp(radius, minimumWallRadius, maximumWallRadius);
    }

    void CaptureAndSetBodyForHold()
    {
        if (!heldBody) return;
        originalKinematic = heldBody.isKinematic;
        originalUseGravity = heldBody.useGravity;
        originalDetectCollisions = heldBody.detectCollisions;
        originalInterpolation = heldBody.interpolation;
        originalCollisionMode = heldBody.collisionDetectionMode;
        originalConstraints = heldBody.constraints;
        originalLinearVelocity = heldBody.velocity;
        originalAngularVelocity = heldBody.angularVelocity;

        // Discrete is valid for both dynamic and kinematic bodies. Set it before
        // changing modes so a ContinuousDynamic body never enters an invalid
        // kinematic/collision-mode combination during the handoff.
        heldBody.collisionDetectionMode = CollisionDetectionMode.Discrete;
        heldBody.isKinematic = true;
        heldBody.useGravity = false;
        heldBody.detectCollisions = false;
        heldBody.interpolation = RigidbodyInterpolation.Interpolate;
    }

    void IgnorePlayerCollisions()
    {
        ignoredPlayerCollisions.Clear();
        if (playerColliders == null) playerColliders = playerRoot.GetComponentsInChildren<Collider>(true);
        foreach (Collider playerCollider in playerColliders)
        foreach (Collider itemCollider in heldColliders)
        {
            if (!playerCollider || !itemCollider || playerCollider == itemCollider) continue;
            bool wasIgnored = Physics.GetIgnoreCollision(playerCollider, itemCollider);
            ignoredPlayerCollisions.Add(new CollisionPair { player = playerCollider, item = itemCollider, wasIgnored = wasIgnored });
            if (!wasIgnored) Physics.IgnoreCollision(playerCollider, itemCollider, true);
        }
    }

    void RestorePlayerCollisions()
    {
        foreach (CollisionPair pair in ignoredPlayerCollisions)
            if (pair.player && pair.item)
                Physics.IgnoreCollision(pair.player, pair.item, pair.wasIgnored);
        ignoredPlayerCollisions.Clear();
    }

    void ReleaseHeldObject(bool impartDropVelocity)
    {
        var cancelledPlacement = socketPlacementCompletion;
        ClearSocketPlacement();
        RestorePocketVisibility();
        HorrorGrabbable item = HeldObject;
        Rigidbody body = heldBody;
        HeldObject = null;
        workstationGoal = null;
        if (workstationWrist) Destroy(workstationWrist.gameObject);
        workstationWrist = null;
        heldPoseConstraint = null;
        heldReleaseConstraint = null;
        heldBody = null;
        targetIKWeight = 0f;

        RestorePlayerCollisions();
        if (item)
        {
            // A former socket can be inside a hierarchy that is currently being
            // disabled. Unity rejects reparenting into that hierarchy in OnDisable.
            Transform returnParent = originalParent && originalParent.gameObject.activeInHierarchy ? originalParent : null;
            if (item.gameObject.activeInHierarchy && item.transform.parent != returnParent)
                item.transform.SetParent(returnParent, true);
            item.Release(this);
        }

        if (body)
        {
            body.collisionDetectionMode = CollisionDetectionMode.Discrete;
            body.isKinematic = originalKinematic;
            body.useGravity = originalUseGravity;
            body.detectCollisions = originalDetectCollisions;
            body.interpolation = originalInterpolation;
            body.collisionDetectionMode = originalCollisionMode;
            body.constraints = originalConstraints;

            if (!originalKinematic)
            {
                Vector3 inherited = movement ? movement.CurrentPlanarVelocity * inheritedVelocity : Vector3.zero;
                body.velocity = impartDropVelocity
                    ? inherited + (view ? view.transform.forward * dropForwardVelocity : Vector3.zero)
                    : originalLinearVelocity;
                body.angularVelocity = impartDropVelocity ? Vector3.zero : originalAngularVelocity;
            }
        }

        originalParent = null;
        heldColliders = null;
        // Clear ownership first: cancellation callbacks can safely inspect or
        // start a separate interaction without recursively releasing this item.
        cancelledPlacement?.Invoke(false);
    }

    void OnDisable()
    {
        if (HeldObject) ReleaseHeldObject(false);
        targetIKWeight = 0f;
        HandIKWeight = 0f;
        HandIKTarget = null;
    }

    void OnDestroy()
    {
        if (HeldObject) ReleaseHeldObject(false);
    }

    static bool IsWithin(Transform candidate, Transform root)
    {
        return candidate && root && (candidate == root || candidate.IsChildOf(root));
    }
}




