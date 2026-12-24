using UnityEngine;
using UnityEngine.InputSystem;

[RequireComponent(typeof(CharacterController))]
public class LakeFirstPerson : MonoBehaviour
{
    [Header("View")]
    public Camera eyes;
    // NEW Sendero integration: keep its recovered controller authoritative while walking.
    public bool senderoExternalLocomotion;
    public float mouseSensitivity = .085f;
    [HideInInspector] public bool preserveCursorLockOnDisable;

    [Header("Movement")]
    public bool usePrototypeMovementBounds = true;
    public float walkSpeed = 2.6f;
    public float runSpeed = 4.5f;
    [Range(.4f, 1f)] public float backwardWalkMultiplier = .75f;
    [Range(.4f, 1f)] public float sidewaysWalkMultiplier = .82f;
    public float crouchSpeed = 1.65f;
    public float groundAcceleration = 11f;
    public float groundDeceleration = 15f;
    public float airAcceleration = 4.5f;
    public float jumpHeight = .65f;
    public float gravity = 18f;
    [Min(0f)] public float jumpCooldownAfterLanding = 1f;

    [Header("Crouch")]
    public float crouchHeight = 1.12f;
    public float crouchCameraY = 1.02f;
    public float crouchLerp = 6f;
    [Tooltip("Moves the view slightly ahead of the running torso when looking down.")]
    public float runLookDownCameraOffset = .12f;
    public LayerMask headroomMask = ~0;

    [Header("Automated input")]
    public bool testInput;
    public Vector2 testMove;
    public bool testRun;
    public bool testJump;
    public bool testCrouch;

    // Animation/gameplay state. Velocities are measured from the CharacterController result.
    public float VerticalSpeed { get; private set; }
    public float HorizontalSpeed { get; private set; }
    public Vector2 MoveInput { get; private set; }
    public Vector3 CurrentPlanarVelocity { get; private set; }
    public Vector3 ActualLocalVelocity { get; private set; }
    public bool IsGrounded { get; private set; }
    public bool IsCrouching { get; private set; }
    public bool IsRunning { get; private set; }
    public bool JustLanded { get; private set; }
    public float LandingSpeed { get; private set; }
    public float CrouchAmount { get; private set; }
    public float DistanceWalked { get; private set; }
    public int JumpCount { get; private set; }
    public float JumpCooldownRemaining => Mathf.Max(0f, nextJumpAllowedTime - Time.time);

    // Service actions keep the player at their chosen standing location.
    // View pitch frames the work; the existing pose owner reaches with the body.
    public bool ServiceReachActive => serviceSurface && serviceRequested;
    public bool ServiceReachReady => ServiceReachActive && servicePoseReady
        && Time.frameCount - servicePoseFrame <= 2 && !IsCrouching
        && HorizontalSpeed < .09f;
    public Vector3 ServiceReachTarget => serviceTarget;
    public Vector3 ServiceReachDestination => serviceDestination;
    public bool ServiceReachTimedOut { get; private set; }
    Collider serviceSurface;
    Vector3 serviceTarget, serviceDestination;
    bool serviceRequested, servicePoseReady, serviceCommitted;
    float serviceRequestTime, serviceStartedTime;
    int servicePoseFrame;
    Vector3 servicePosedShoulderLocal;
    float servicePosedArmLength;
    bool serviceViewLocked;
    Quaternion serviceLockedRotation;
    public bool ServiceViewLocked => serviceViewLocked;
    public Vector3 ServiceViewOffset => Vector3.zero;

    // The movement and camera owners stay here while a workstation requests a
    // collision-aware walk and then a fixed view. Other input cannot steer it.
    public Object WorkstationOwner { get; private set; }
    public bool WorkstationActive => WorkstationOwner;
    public bool WorkstationArrived { get; private set; }
    public bool WorkstationViewReady { get; private set; }
    Vector3 workDestination, workFocus, workEyeLocal, workOriginalEye;
    Quaternion workFacing;
    float workFov, workOriginalFov, workOriginalPitch;

    public bool BeginWorkstation(Object owner, Vector3 destination, Quaternion facing,
        Vector3 focus, Vector3 eyeLocal, float fov)
    {
        if (!owner || WorkstationActive || !isActiveAndEnabled || !body || !body.enabled || !eyes) return false;
        CancelServiceReach();
        WorkstationOwner = owner;
        workDestination = destination;
        workFacing = facing;
        workFocus = focus;
        workEyeLocal = eyeLocal;
        workOriginalEye = eyes.transform.localPosition;
        workOriginalFov = eyes.fieldOfView;
        workOriginalPitch = pitch;
        workFov = fov;
        WorkstationArrived = false;
        WorkstationViewReady = false;
        return true;
    }

    public void SetWorkstationDestination(Object owner, Vector3 destination)
    { if (WorkstationOwner == owner) { workDestination = destination; WorkstationArrived = false; } }
    public void SetWorkstationViewReady(Object owner) { if (WorkstationOwner == owner) WorkstationViewReady = true; }

    public void EndWorkstation(Object owner)
    {
        if (WorkstationOwner != owner) return;
        WorkstationOwner = null;
        WorkstationArrived = false;
        WorkstationViewReady = false;
        planarVelocity = Vector3.zero;
        if (eyes)
        {
            eyes.transform.localPosition = workOriginalEye;
            eyes.fieldOfView = workOriginalFov;
            pitch = workOriginalPitch;
            eyes.transform.localRotation = Quaternion.Euler(pitch, 0, 0);
        }
        SetGameplayCursorLocked(true);
    }

    void UpdateWorkstationView()
    {
        if (!WorkstationActive || !eyes) return;
        Vector3 delta = Vector3.ProjectOnPlane(workDestination - transform.position, Vector3.up);
        Quaternion desired = delta.magnitude > .12f ? Quaternion.LookRotation(delta) : workFacing;
        transform.rotation = Quaternion.RotateTowards(transform.rotation, desired, 220f * Time.deltaTime);
        WorkstationArrived = delta.magnitude < .025f && Quaternion.Angle(transform.rotation, workFacing) < 1.5f;
        bool studying = WorkstationArrived && WorkstationViewReady;
        Vector3 local = studying ? workEyeLocal : workOriginalEye;
        eyes.transform.localPosition = Vector3.Lerp(eyes.transform.localPosition, local, 1f - Mathf.Exp(-9f * Time.deltaTime));
        Quaternion view = Quaternion.LookRotation(workFocus - eyes.transform.position, Vector3.up);
        eyes.transform.rotation = Quaternion.Slerp(eyes.transform.rotation, view, 1f - Mathf.Exp(-9f * Time.deltaTime));
        eyes.fieldOfView = Mathf.Lerp(eyes.fieldOfView, studying ? workFov : workOriginalFov,
            1f - Mathf.Exp(-8f * Time.deltaTime));
        pitch = Mathf.DeltaAngle(0, eyes.transform.localEulerAngles.x);
    }

    CharacterController body;
    readonly Collider[] headroomHits = new Collider[24];
    float pitch;
    float standingHeight;
    float standingCameraY;
    float standingCameraZ;
    float standingBottom;
    Vector3 standingCenter;
    Vector3 planarVelocity;
    float verticalVelocity;
    float nextJumpAllowedTime;
    bool jumpWaitingForLanding;
    bool wasGrounded;

    void Awake()
    {
        body = GetComponent<CharacterController>();
        standingHeight = body.height;
        standingCenter = body.center;
        standingBottom = standingCenter.y - standingHeight * .5f;
        if (eyes)
        {
            standingCameraY = eyes.transform.localPosition.y;
            standingCameraZ = eyes.transform.localPosition.z;
        }
        IsGrounded = body.isGrounded;
        wasGrounded = IsGrounded;
    }

    void Start()
    {
        if (HorrorGame.Online.OnlineAuthority.IsRemoteActor(GetComponent<PlayerObjectInteraction>())) return;
        Cursor.lockState = CursorLockMode.Locked;
        Cursor.visible = false;
    }

    public void ApplyOnlineProxyVelocity(Vector3 velocity, bool grounded, bool crouched, bool running)
    {
        if (!HorrorGame.Online.OnlineAuthority.IsRemoteActor(GetComponent<PlayerObjectInteraction>())) return;
        CurrentPlanarVelocity = Vector3.ProjectOnPlane(velocity, Vector3.up);
        HorizontalSpeed = CurrentPlanarVelocity.magnitude; VerticalSpeed = velocity.y;
        ActualLocalVelocity = transform.InverseTransformDirection(velocity);
        IsGrounded = grounded; IsCrouching = crouched; IsRunning = running;
    }
    public void SetGameplayCursorLocked(bool locked)
    {
        Cursor.lockState = locked ? CursorLockMode.Locked : CursorLockMode.None;
        Cursor.visible = !locked;
    }

    public void SetLook(float yaw, float vertical = 0)
    {
        transform.rotation = Quaternion.Euler(0, yaw, 0);
        pitch = CharacterLookLimits.WalkingPitch(vertical);
        if (eyes) eyes.transform.localRotation = Quaternion.Euler(pitch, 0, 0);
    }

    /// <summary>Refresh only while the player is holding the service interaction.</summary>
    public bool RequestServiceReach(Vector3 targetHand, Collider tableSurface, bool committed = false)
    {
        if (!isActiveAndEnabled || !body || !body.enabled || !eyes || !tableSurface
            || !tableSurface.enabled || !tableSurface.gameObject.activeInHierarchy
            || Vector3.Distance(eyes.transform.position, targetHand) > 2.25f
            || ServiceInputCancels(committed) || !CanServiceReach(targetHand))
        {
            CancelServiceReach();
            return false;
        }
        bool changed = !ServiceReachActive || serviceSurface != tableSurface;
        if (!changed && !committed && !ServiceReachReady && Time.unscaledTime - serviceStartedTime > 3.5f)
        {
            CancelServiceReach();
            ServiceReachTimedOut = true;
            return false;
        }
        serviceSurface = tableSurface;
        serviceTarget = targetHand;
        serviceRequestTime = Time.unscaledTime;
        serviceRequested = true;
        serviceCommitted = committed;
        if (changed)
        {
            ServiceReachTimedOut = false;
            serviceStartedTime = Time.unscaledTime;
            servicePoseReady = false;
            serviceDestination = transform.position;
        }
        return true;
    }

    public void CancelServiceReach()
    {
        serviceRequested = false;
        serviceCommitted = false;
        servicePoseReady = false;
        serviceSurface = null;
        serviceViewLocked = false;
    }

    // Called by the existing torso owner after its service pose, before hand IK.
    public void ReportServiceReachPose(bool reachable, Vector3 posedShoulder = default, float armLength = 0f)
    {
        servicePoseReady = reachable;
        servicePoseFrame = Time.frameCount;
        servicePosedShoulderLocal = transform.InverseTransformPoint(posedShoulder);
        servicePosedArmLength = armLength;
    }

    public bool CanServiceReach(Vector3 hand)
    {
        if (!isActiveAndEnabled || IsCrouching || !eyes) return false;
        Vector3 shoulder = transform.TransformPoint(servicePosedShoulderLocal);
        return Time.frameCount - servicePoseFrame <= 2 && servicePosedArmLength > .01f
            && Vector3.Distance(shoulder, hand) <= servicePosedArmLength * .985f;
    }

    public void BeginServiceView(Vector3 target)
    {
        if (!eyes || serviceViewLocked) return;
        serviceViewLocked = true;
        serviceLockedRotation = Quaternion.LookRotation(target - eyes.transform.position, transform.up);
    }

    /// <summary>
    /// The ordinary shoulder is measured at500, after socket validation at120.
    /// Carry its actual shoulder in root space through the next Animator reset;
    /// This keeps the reach test on the same upright arm used by hand IK520.
    /// </summary>
    public bool TryGetServiceArm(out Vector3 shoulder, out float armLength)
    {
        shoulder = transform.TransformPoint(servicePosedShoulderLocal);
        armLength = servicePosedArmLength;
        return ServiceReachActive
            && Time.frameCount - servicePoseFrame <= 1 && armLength > .01f;
    }

    bool ServiceInputCancels(bool committed = false)
    {
        var k = Keyboard.current;
        bool move = testInput ? testMove.sqrMagnitude > .0001f || testJump || testCrouch
            : k != null && (k.wKey.isPressed || k.aKey.isPressed || k.sKey.isPressed
                || k.dKey.isPressed || k.spaceKey.isPressed || k.leftCtrlKey.isPressed
                || k.rightCtrlKey.isPressed || k.cKey.isPressed);
        return move || Cursor.lockState != CursorLockMode.Locked
            || k == null || (!committed && !k.eKey.isPressed) || k.escapeKey.wasPressedThisFrame;
    }

    void Update()
    {
        if (senderoExternalLocomotion && !ServiceReachActive && !WorkstationActive && !ServiceViewLocked)
        {
            IsGrounded = body && body.isGrounded;
            Vector3 velocity = body ? body.velocity : Vector3.zero;
            CurrentPlanarVelocity = Vector3.ProjectOnPlane(velocity, Vector3.up);
            ActualLocalVelocity = transform.InverseTransformDirection(velocity);
            HorizontalSpeed = CurrentPlanarVelocity.magnitude; VerticalSpeed = velocity.y;
            IsCrouching = body && body.height < standingHeight - .15f;
            if (eyes) pitch = Mathf.DeltaAngle(0, eyes.transform.localEulerAngles.x);
            return;
        }
        if (HorrorGame.Online.OnlineAuthority.IsRemoteActor(GetComponent<PlayerObjectInteraction>()) || HorrorGame.Online.OnlineAuthority.InputBlocked) return;
        ReadInput(out Vector2 rawMove, out bool wantsRun, out bool wantsJump, out bool wantsCrouch);
        MoveInput = Vector2.ClampMagnitude(rawMove, 1f);
        if (ServiceReachActive && (ServiceInputCancels(serviceCommitted) || Time.unscaledTime - serviceRequestTime > .75f
            || !serviceSurface.gameObject.activeInHierarchy
            || Vector3.Distance(eyes.transform.position, serviceTarget) > 2.25f)) CancelServiceReach();
        if (ServiceReachActive) UpdateServiceLook();

        // Panels animate before movement. Publish their accepted poses before
        // both headroom checks and the capsule sweep when automatic sync is off.
        Physics.SyncTransforms();
        UpdateCrouch(wantsCrouch);
        UpdateMovement(wantsRun, wantsJump);
        UpdateWorkstationView();
    }

    void UpdateServiceLook()
    {
        if (!serviceViewLocked || !eyes) return;
        eyes.transform.rotation = serviceLockedRotation;
        float x = eyes.transform.localEulerAngles.x;
        pitch = x > 180f ? x - 360f : x;
    }

    void ReadInput(out Vector2 move, out bool sprint, out bool jump, out bool crouch)
    {
        var keyboard = Keyboard.current;
        var mouse = Mouse.current;

        if (WorkstationActive)
        {
            move = Vector2.zero; sprint = jump = crouch = false;
            return;
        }

        if (keyboard != null && keyboard.escapeKey.wasPressedThisFrame)
        {
            Cursor.lockState = CursorLockMode.None;
            Cursor.visible = true;
        }

        if (!testInput && mouse != null && mouse.leftButton.wasPressedThisFrame)
        {
            Cursor.lockState = CursorLockMode.Locked;
            Cursor.visible = false;
        }

        move = Vector2.zero;
        sprint = false;
        jump = false;
        crouch = false;

        if (testInput)
        {
            move = testMove;
            sprint = testRun;
            jump = testJump;
            crouch = testCrouch;
            testJump = false;
            return;
        }

        if (Cursor.lockState != CursorLockMode.Locked || keyboard == null) return;

        move = new Vector2(
            (keyboard.dKey.isPressed ? 1f : 0f) - (keyboard.aKey.isPressed ? 1f : 0f),
            (keyboard.wKey.isPressed ? 1f : 0f) - (keyboard.sKey.isPressed ? 1f : 0f));
        sprint = keyboard.leftShiftKey.isPressed || keyboard.rightShiftKey.isPressed;
        jump = keyboard.spaceKey.wasPressedThisFrame;
        crouch = keyboard.leftCtrlKey.isPressed || keyboard.rightCtrlKey.isPressed || keyboard.cKey.isPressed;

        if (mouse == null || serviceViewLocked) return;
        Vector2 delta = mouse.delta.ReadValue() * mouseSensitivity;
        transform.Rotate(0, delta.x, 0);
        pitch = CharacterLookLimits.WalkingPitch(pitch - delta.y);
        if (eyes) eyes.transform.localRotation = Quaternion.Euler(pitch, 0, 0);
    }

    void UpdateCrouch(bool requested)
    {
        bool mayStand = !requested && CanOccupyStandingCapsule();
        float targetHeight = requested || !mayStand ? Mathf.Min(crouchHeight, standingHeight) : standingHeight;
        float nextHeight = Mathf.MoveTowards(body.height, targetHeight, crouchLerp * Time.deltaTime);

        body.height = nextHeight;
        body.center = new Vector3(
            standingCenter.x,
            standingBottom + nextHeight * .5f,
            standingCenter.z);

        float heightRange = Mathf.Max(.001f, standingHeight - Mathf.Min(crouchHeight, standingHeight));
        CrouchAmount = Mathf.Clamp01((standingHeight - body.height) / heightRange);
        IsCrouching = requested || !mayStand || CrouchAmount > .01f;

        if (!eyes || WorkstationActive) return;
        Vector3 eyePosition = eyes.transform.localPosition;
        // Follow the physical capsule continuously so the view does not wait for the
        // stand transition to finish before it starts rising.
        eyePosition.y = Mathf.Lerp(standingCameraY, crouchCameraY, CrouchAmount);
        float downwardLook = Mathf.InverseLerp(18f, 65f, pitch);
        float runClearance = IsRunning ? downwardLook * runLookDownCameraOffset : 0f;
        eyePosition.z = Mathf.MoveTowards(eyePosition.z, standingCameraZ + runClearance,
            .7f * Time.deltaTime);
        eyes.transform.localPosition = eyePosition;
    }

    bool CanOccupyStandingCapsule()
    {
        if (body.height >= standingHeight - .002f) return true;

        Vector3 scale = transform.lossyScale;
        float radius = body.radius * Mathf.Max(Mathf.Abs(scale.x), Mathf.Abs(scale.z));
        float inset = Mathf.Max(body.skinWidth, .01f);
        radius = Mathf.Max(.01f, radius - inset);
        Vector3 axis = transform.up;
        float verticalScale = Mathf.Abs(scale.y);

        // Only query the volume that would be added above the current capsule. A
        // full standing capsule overlap also sees the floor and can falsely lock
        // the player in crouch while grounded.
        Vector3 currentCenter = transform.TransformPoint(body.center);
        Vector3 standingWorldCenter = transform.TransformPoint(standingCenter);
        Vector3 currentTop = currentCenter + axis * (body.height * verticalScale * .5f);
        Vector3 standingTop = standingWorldCenter + axis * (standingHeight * verticalScale * .5f);
        Vector3 bottom = currentTop + axis * radius;
        Vector3 top = standingTop - axis * radius;
        if (Vector3.Dot(top - bottom, axis) < 0f) bottom = top = (currentTop + standingTop) * .5f;

        int count = Physics.OverlapCapsuleNonAlloc(
            bottom,
            top,
            radius,
            headroomHits,
            headroomMask,
            QueryTriggerInteraction.Ignore);

        for (int i = 0; i < count; i++)
        {
            Collider hit = headroomHits[i];
            if (!hit || hit == body || hit.transform.IsChildOf(transform)) continue;
            return false;
        }

        return true;
    }

    void UpdateMovement(bool wantsRun, bool wantsJump)
    {
        bool groundedBeforeMove = body.isGrounded;
        if (groundedBeforeMove && verticalVelocity < 0f) verticalVelocity = -2f;

        if (wantsJump && groundedBeforeMove && !IsCrouching && Time.time >= nextJumpAllowedTime)
        {
            verticalVelocity = Mathf.Sqrt(Mathf.Max(0f, jumpHeight) * 2f * Mathf.Max(.01f, gravity));
            groundedBeforeMove = false;
            JumpCount++;
            jumpWaitingForLanding = true;
            nextJumpAllowedTime = float.PositiveInfinity;
        }

        // Sprint is deliberately limited to positive forward intent. Diagonal input keeps its analogue magnitude.
        IsRunning = wantsRun && !IsCrouching && MoveInput.y > .15f;
        float topSpeed = IsCrouching ? crouchSpeed : (IsRunning ? runSpeed : walkSpeed);
        float inputMagnitude = MoveInput.magnitude;
        if (!IsCrouching && !IsRunning && inputMagnitude > .001f)
        {
            // An ellipse keeps diagonal speed continuous and makes retreating
            // and side steps shorter than an unobstructed forward walk.
            Vector2 direction = MoveInput / inputMagnitude;
            float longitudinal = direction.y < 0f ? backwardWalkMultiplier : 1f;
            float lateral = Mathf.Max(.1f, sidewaysWalkMultiplier);
            topSpeed /= Mathf.Sqrt(direction.x * direction.x / (lateral * lateral)
                + direction.y * direction.y / (longitudinal * longitudinal));
        }
        Vector3 localIntent = new Vector3(MoveInput.x, 0f, MoveInput.y);
        Vector3 desiredPlanarVelocity = transform.TransformDirection(localIntent.normalized) * topSpeed * inputMagnitude;
        if (WorkstationActive)
        {
            Vector3 delta = Vector3.ProjectOnPlane(workDestination - transform.position, Vector3.up);
            float distance = delta.magnitude;
            desiredPlanarVelocity = distance > .015f
                ? delta.normalized * Mathf.Min(walkSpeed * .65f, distance / Mathf.Max(.001f, Time.deltaTime)) : Vector3.zero;
            if (distance < .03f) planarVelocity = desiredPlanarVelocity;
            MoveInput = Vector2.ClampMagnitude(new Vector2(transform.InverseTransformDirection(desiredPlanarVelocity).x,
                transform.InverseTransformDirection(desiredPlanarVelocity).z) / Mathf.Max(.1f, walkSpeed), 1f);
            IsRunning = false; wantsJump = false;
        }
        if (ServiceReachActive)
        {
            desiredPlanarVelocity = Vector3.zero;
            planarVelocity = Vector3.zero;
            IsRunning = false;
            wantsJump = false;
        }

        float rate;
        if (!groundedBeforeMove) rate = airAcceleration;
        else rate = desiredPlanarVelocity.sqrMagnitude > planarVelocity.sqrMagnitude ? groundAcceleration : groundDeceleration;
        if (groundedBeforeMove && IsRunning && inputMagnitude > .01f)
        {
            // Steering changes heading, not speed. Interpolating velocity vectors
            // cuts across zero and creates an artificial brake/reacceleration on turns.
            float speed = Mathf.MoveTowards(planarVelocity.magnitude, desiredPlanarVelocity.magnitude,
                Mathf.Max(0f, rate) * Time.deltaTime);
            planarVelocity = desiredPlanarVelocity.normalized * speed;
        }
        else planarVelocity = Vector3.MoveTowards(planarVelocity, desiredPlanarVelocity, Mathf.Max(0f, rate) * Time.deltaTime);

        // Disable this only when reusing the controller outside the lake scene.
        Vector3 predicted = transform.position + planarVelocity * Time.deltaTime;
        if (usePrototypeMovementBounds &&
            (predicted.z > LakeScatter.Shore(predicted.x) - 1.3f || Mathf.Abs(predicted.x) > 110f || predicted.z < -12f))
            planarVelocity = Vector3.zero;

        float downwardSpeedBeforeMove = Mathf.Max(0f, -verticalVelocity);
        verticalVelocity -= Mathf.Max(.01f, gravity) * Time.deltaTime;
        Vector3 before = transform.position;
        // Rested wheels use the same solid step/ground handling as other low
        // obstacles. Gravity settles the capsule back onto the road afterward.
        CollisionFlags flags = body.Move((planarVelocity + Vector3.up * verticalVelocity) * Time.deltaTime);

        if ((flags & CollisionFlags.Above) != 0 && verticalVelocity > 0f) verticalVelocity = 0f;
        bool groundedAfterMove = (flags & CollisionFlags.Below) != 0 || body.isGrounded;
        if (groundedAfterMove && verticalVelocity < 0f) verticalVelocity = -2f;

        Vector3 displacement = transform.position - before;
        Vector3 measuredVelocity = Time.deltaTime > 0f ? displacement / Time.deltaTime : Vector3.zero;
        CurrentPlanarVelocity = Vector3.ProjectOnPlane(measuredVelocity, transform.up);
        ActualLocalVelocity = transform.InverseTransformDirection(measuredVelocity);
        HorizontalSpeed = CurrentPlanarVelocity.magnitude;
        if (ServiceReachActive && !groundedAfterMove) CancelServiceReach();
        VerticalSpeed = Vector3.Dot(measuredVelocity, transform.up);
        IsGrounded = groundedAfterMove;
        JustLanded = !wasGrounded && groundedAfterMove;
        LandingSpeed = JustLanded ? downwardSpeedBeforeMove : 0f;
        if (JustLanded && jumpWaitingForLanding)
        {
            jumpWaitingForLanding = false;
            nextJumpAllowedTime = Time.time + Mathf.Max(0f, jumpCooldownAfterLanding);
        }
        wasGrounded = groundedAfterMove;

        float moved = new Vector2(displacement.x, displacement.z).magnitude;
        DistanceWalked += moved;
    }

    void OnDisable()
    {
        if (WorkstationOwner) EndWorkstation(WorkstationOwner);
        CancelServiceReach();
        if (!preserveCursorLockOnDisable)
            SetGameplayCursorLocked(false);
        planarVelocity = Vector3.zero;
    }

    void OnGUI()
    {
        if(senderoExternalLocomotion)return;
        if (WorkstationActive || testInput || (TryGetComponent<PlayerAimHud>(out var aimHud) && aimHud.RadioControlsVisible)) return;
        var style = new GUIStyle(GUI.skin.label)
        {
            fontSize = 14,
            alignment = TextAnchor.MiddleCenter
        };
        style.normal.textColor = new Color(.84f, .87f, .84f, .75f);
        string prompt = Cursor.lockState == CursorLockMode.Locked
            ? "WASD | caminar     Shift | correr     Ctrl/C | agacharse     Espacio | saltar     F | luz     G | guardar/sacar     H | soltar linterna     E | agarrar/soltar"
            : "Clic para explorar";
        GUI.Label(new Rect(0, Screen.height - 34, Screen.width, 24), prompt, style);
    }
}




