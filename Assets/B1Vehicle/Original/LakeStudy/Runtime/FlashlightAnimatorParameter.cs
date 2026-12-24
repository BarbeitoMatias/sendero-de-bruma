using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.Rendering;

/// <summary>Owns the authored right-arm layer, flashlight lifecycle, grip and beam.</summary>
[DisallowMultipleComponent, RequireComponent(typeof(Animator))]
[DefaultExecutionOrder(500)]
public sealed class FlashlightAnimatorParameter : MonoBehaviour
{
    public Light flashlight;
    [Header("Free Sample flashlight pose")]
    [Range(0f, 1f)] public float flashlightPoseWeight = 1f;
    [Range(0f, 1f)] public float armAimCorrection = .62f;
    [Min(.1f)] public float layerResponse = 9f;
    [Header("Equip and switch")]
    public bool startEquipped = true;
    public bool readKeyboard = true;
    public Key dropKey = Key.H;
    [Min(.15f)] public float equipDuration = .55f;
    [Min(.15f)] public float stowDuration = .45f;
    [Header("Character")]
    public bool polishFirstPersonBody = true;
    public float firstPersonBackOffset = 0f;
    [Range(0f, 1f)] public float fingerGripStrength = .82f;
    [Min(.1f)] public float fingerResponse = 9f;
    public bool hideHeadFromPlayerCamera = true;
    [Header("Rigid hand attachment")]
    public bool calibrateAttachmentFromHoldPose = true;
    public Vector3 propLocalPosition;
    public Vector3 propLocalEuler;
    public Vector3 propBeamAxis = Vector3.up;
    public Vector3 lensLocalPosition = new Vector3(0, .153f, 0);
    [Range(20f, 65f)] public float bodyAimLimit = 55f;

    public bool Equipped { get; private set; }
    public bool HasFlashlight { get; private set; }
    public bool LightRequested { get; private set; }
    public bool LightIsOn => flashlight && flashlight.enabled;
    public float EquipProgress { get; private set; }
    public bool IsTransitioning => Mathf.Abs(EquipProgress - (Equipped ? 1f : 0f)) > .001f;
    public Transform HeldProp => heldProp;
    public float SwitchProgress => switchTime > 0 ? 1f - switchTime / .26f : 1f;
    public bool VehicleHandsOccupied { get; private set; }

    Animator animator;
    LakeFirstPerson movement;
    HorrorGame.Vehicles.Peugeot504OccupantSystem vehicleOccupancy;
    Transform view, root, rightUpper, rightLower, rightHand, heldProp, chest, head;
    Transform serviceShoulder, serviceElbow, serviceWrist;
    float serviceLeanWeight, serviceLeanAngle, serviceHipDistance;
    public float ServiceHipShift => serviceHipDistance * serviceLeanWeight;
    public float ServiceFootError { get; private set; }
    public float ServiceLeanDegrees => serviceLeanAngle * serviceLeanWeight;
    Quaternion comfortableWrist;
    bool wristBound;
    float torsoPitch, headPitch;
    CalibratedHeadGaze headGaze;
    public float HeadGazeError => headGaze != null ? headGaze.ErrorDegrees : 0f;
    public float TorsoAimPitch => torsoPitch;
    public float HeadAimPitch => headPitch;
    public float FlashlightAimError { get; private set; }
    public float WristAngleFromGrip => wristBound ? Quaternion.Angle(comfortableWrist, rightHand.localRotation) : 0f;
    int flashlightId, flashlightLayer = -1, flashlightCrouchLayer = -1, legacyGripLayer = -1;
    float gripWeight, switchTime;
    bool attachmentCalibrated, initialized;
    Vector3 lightPosition;
    Quaternion lightRotation;
    Vector3 propScale;
    HumanPoseHandler poseHandler;
    HumanPose pose;
    readonly List<int> rightFingerStretch = new List<int>();
    readonly List<int> rightFingerSpread = new List<int>();
    readonly List<Renderer> heads = new List<Renderer>();
    readonly List<ShadowCastingMode> headShadows = new List<ShadowCastingMode>();
    bool headHidden;

    void Awake()
    {
        animator = GetComponent<Animator>();
        if (!animator.isHuman || !animator.avatar || !animator.avatar.isValid) { enabled = false; return; }
        movement = GetComponentInParent<LakeFirstPerson>();
        vehicleOccupancy = Object.FindObjectOfType<HorrorGame.Vehicles.Peugeot504OccupantSystem>();
        root = movement ? movement.transform : transform;
        view = movement && movement.eyes ? movement.eyes.transform : (Camera.main ? Camera.main.transform : root);
        if (!flashlight && movement)
            foreach (var l in movement.GetComponentsInChildren<Light>(true))
                if (l.type == LightType.Spot) { flashlight = l; break; }
        if (flashlight)
        {
            LightRequested = flashlight.enabled;
            lightPosition = flashlight.transform.localPosition;
            lightRotation = flashlight.transform.localRotation;
        }
        Equipped = startEquipped;
        HasFlashlight = true;
        EquipProgress = Equipped ? 1f : 0f;
        flashlightId = Animator.StringToHash("FlashlightOn");
        flashlightLayer = animator.GetLayerIndex("Flashlight");
        flashlightCrouchLayer = animator.GetLayerIndex("FlashlightCrouch");
        legacyGripLayer = animator.GetLayerIndex("FlashlightGrip");
        rightUpper = animator.GetBoneTransform(HumanBodyBones.RightUpperArm);
        rightLower = animator.GetBoneTransform(HumanBodyBones.RightLowerArm);
        rightHand = animator.GetBoneTransform(HumanBodyBones.RightHand);
        chest = animator.GetBoneTransform(HumanBodyBones.Chest);

        serviceShoulder = animator.GetBoneTransform(HumanBodyBones.LeftUpperArm);
        serviceElbow = animator.GetBoneTransform(HumanBodyBones.LeftLowerArm);
        serviceWrist = animator.GetBoneTransform(HumanBodyBones.LeftHand);

        head = animator.GetBoneTransform(HumanBodyBones.Head);
        headGaze = new CalibratedHeadGaze(animator, root);
        SetupCharacter();
        SetupFingerMuscles();
        if (calibrateAttachmentFromHoldPose) CalibrateGripFromAnatomy();
        initialized = true;
    }

    void OnEnable()
    {
        RenderPipelineManager.beginCameraRendering += BeforeCamera;
        RenderPipelineManager.endCameraRendering += AfterCamera;
    }

    void SetupCharacter()
    {
        if (polishFirstPersonBody)
        {
            var p = transform.localPosition;
            p.z = firstPersonBackOffset;
            transform.localPosition = p;
        }
        foreach (var r in GetComponentsInChildren<Renderer>(true))
        {
            if (r.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) >= 0)
            {
                heads.Add(r);
                headShadows.Add(r.shadowCastingMode == ShadowCastingMode.ShadowsOnly ? ShadowCastingMode.On : r.shadowCastingMode);
                r.shadowCastingMode = headShadows[headShadows.Count - 1];
            }
            if (!polishFirstPersonBody) continue;
            var urp = Shader.Find("Universal Render Pipeline/Lit");
            if (!urp) continue;
            foreach (var m in r.materials)
            {
                if (!m || !m.shader || (m.shader.name != "Standard" && m.shader.name != "Hidden/InternalErrorShader")) continue;
                Texture albedo = m.mainTexture;
                Color color = m.color;
                m.shader = urp;
                if (m.HasProperty("_BaseMap")) m.SetTexture("_BaseMap", albedo);
                if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", color);
                if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", 0f);
                if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", .16f);
            }
        }
        foreach (var t in GetComponentsInChildren<Transform>(true))
            if (t.name == "Held_Flashlight_Urban") t.gameObject.SetActive(false);
        if (!rightHand) return;
        var existing = rightHand.Find("FreeSample_Flashlight_Visual");
        if (existing) heldProp = existing;
        else
        {
            var prefab = Resources.Load<GameObject>("Flashlight/SK_Flashlight");
            if (!prefab) return;
            heldProp = Instantiate(prefab, rightHand).transform;
            heldProp.name = "FreeSample_Flashlight_Visual";
            heldProp.localScale = Vector3.one;
        }
        heldProp.gameObject.SetActive(false);
        propScale = heldProp.localScale;
        attachmentCalibrated = !calibrateAttachmentFromHoldPose;
    }

    void SetupFingerMuscles()
    {
        poseHandler = new HumanPoseHandler(animator.avatar, animator.transform);
        for (int i = 0; i < HumanTrait.MuscleName.Length; i++)
        {
            string n = HumanTrait.MuscleName[i];
            if (!n.StartsWith("Right", System.StringComparison.OrdinalIgnoreCase)) continue;
            if (n.IndexOf("Stretched", System.StringComparison.OrdinalIgnoreCase) >= 0) rightFingerStretch.Add(i);
            else if (n.IndexOf("Spread", System.StringComparison.OrdinalIgnoreCase) >= 0) rightFingerSpread.Add(i);
        }
    }

    public void SetEquipped(bool equipped, bool immediate = false)
    {
        if (equipped && VehicleHandsOccupied) return;
        if (equipped && !HasFlashlight) return;
        Equipped = equipped;
        if (immediate) EquipProgress = equipped ? 1f : 0f;
        if (!equipped && flashlight) flashlight.enabled = false;
    }

    public void SetVehicleHandsOccupied(bool occupied)
    {
        if (VehicleHandsOccupied != occupied) headGaze?.Reset();
        VehicleHandsOccupied = occupied;
        if (occupied)
        {
            SetEquipped(false, true);
            gripWeight = 0f;
            if (heldProp && HasFlashlight) heldProp.gameObject.SetActive(false);
            if (flashlightLayer >= 0) animator.SetLayerWeight(flashlightLayer, 0f);
            if (flashlightCrouchLayer >= 0) animator.SetLayerWeight(flashlightCrouchLayer, 0f);
            if (legacyGripLayer >= 0) animator.SetLayerWeight(legacyGripLayer, 0f);
        }
        else if (flashlight && flashlight.transform.parent == view)
            flashlight.transform.SetLocalPositionAndRotation(lightPosition, lightRotation);
    }

    public void SetLightState(bool on, bool immediate = false)
    {
        LightRequested = on;
        switchTime = immediate ? 0f : .26f;
        if (immediate) ApplyLightState();
    }

    public void ToggleLight()
    {
        if (!Equipped) { SetEquipped(true); SetLightState(true); }
        else SetLightState(!LightRequested);
    }

    void Update()
    {
        if (!initialized) return;
        if (!HorrorGame.Online.OnlineAuthority.InputBlocked && !VehicleHandsOccupied && readKeyboard && Keyboard.current != null && !(movement && movement.testInput))
        {
            if (Keyboard.current.fKey.wasPressedThisFrame) ToggleLight();
            if (Keyboard.current.gKey.wasPressedThisFrame) SetEquipped(!Equipped);
            if (Keyboard.current[dropKey].wasPressedThisFrame) DropFlashlight();
        }
        EquipProgress = Mathf.MoveTowards(EquipProgress, Equipped ? 1f : 0f,
            Time.deltaTime / Mathf.Max(.15f, Equipped ? equipDuration : stowDuration));
        switchTime = Mathf.Max(0f, switchTime - Time.deltaTime);
        // The legacy controller parameter selects the hold pose, not lamp power.
        animator.SetBool(flashlightId, true);
        float weight = Mathf.SmoothStep(0f, 1f, EquipProgress) * flashlightPoseWeight;
        float crouchWeight = movement ? movement.CrouchAmount : 0f;
        if (flashlightLayer >= 0) animator.SetLayerWeight(flashlightLayer, weight * (1f - crouchWeight));
        if (flashlightCrouchLayer >= 0) animator.SetLayerWeight(flashlightCrouchLayer, weight * crouchWeight);
        if (legacyGripLayer >= 0) animator.SetLayerWeight(legacyGripLayer, 0f);
        gripWeight = Mathf.MoveTowards(gripWeight, EquipProgress > .04f ? fingerGripStrength : 0f, fingerResponse * Time.deltaTime);
        ApplyLightState();
    }

    void ApplyLightState()
    {
        if (flashlight && switchTime <= .13f)
            flashlight.enabled = Equipped && EquipProgress > .85f && LightRequested;
    }

    void LateUpdate()
    {
        if (!initialized || !rightHand) return;
        // Keep camera-specific head hiding subscribed, but cede all bones to the seat rig.
        if (VehicleHandsOccupied)
        {
            serviceLeanWeight = serviceLeanAngle = serviceHipDistance = 0f;
            if (movement) movement.CancelServiceReach();
            return;
        }
        ApplyGrip();
        float pitch = Mathf.Asin(Mathf.Clamp(Vector3.Dot(view.forward, root.up), -1f, 1f)) * Mathf.Rad2Deg;
        torsoPitch = Mathf.Lerp(torsoPitch, Mathf.Clamp(pitch * .30f, -20f, 18f), 1f - Mathf.Exp(-9f * Time.deltaTime));
        bool service = movement && movement.ServiceReachActive;
        if (chest && EquipProgress > .001f)
            chest.rotation = Quaternion.AngleAxis(torsoPitch * EquipProgress * (1f - serviceLeanWeight), root.right) * chest.rotation;
        ApplyServiceReach(service);
        headPitch = pitch;
        headGaze?.Apply(view, root.up, maxDownPitch: CharacterLookLimits.WalkingHeadDown);
        if (rightUpper && rightLower && view && root && EquipProgress > .001f)
            PolishRightArm();
        if (!heldProp) return;
        if (!HasFlashlight) return;
        heldProp.gameObject.SetActive(attachmentCalibrated && EquipProgress > .06f);
        heldProp.localPosition = propLocalPosition;
        heldProp.localRotation = Quaternion.Euler(propLocalEuler);
        FlashlightAimError = Vector3.Angle(heldProp.TransformDirection(propBeamAxis), view.forward);

        // While seated in the vehicle the gameplay beam must stay physically attached
        // to the flashlight in the right hand instead of remaining on the camera/roof.
        if (flashlight && vehicleOccupancy && vehicleOccupancy.LocalPlayerSeated)
        {
            Vector3 beamDirection = heldProp.TransformDirection(propBeamAxis).normalized;
            flashlight.transform.position = heldProp.TransformPoint(lensLocalPosition);
            flashlight.transform.rotation = Quaternion.LookRotation(beamDirection, root.up);
        }
        else if (flashlight && flashlight.transform.parent == view)
        {
            flashlight.transform.localPosition = lightPosition;
            flashlight.transform.localRotation = lightRotation;
        }
    }

    // Service never changes the torso or legs. Report the ordinary upright arm
    // after Animator/hand-grip evaluation; the existing left-arm owner follows it.
    void ApplyServiceReach(bool requested)
    {
        if (!serviceShoulder && animator && animator.isHuman)
        {
            serviceShoulder = animator.GetBoneTransform(HumanBodyBones.LeftUpperArm);
            serviceElbow = animator.GetBoneTransform(HumanBodyBones.LeftLowerArm);
            serviceWrist = animator.GetBoneTransform(HumanBodyBones.LeftHand);
        }
        serviceLeanAngle = serviceLeanWeight = serviceHipDistance = 0f;
        ServiceFootError = 0f;
        if (!movement || !serviceShoulder || !serviceElbow || !serviceWrist) return;
        float arm = Vector3.Distance(serviceShoulder.position, serviceElbow.position)
            + Vector3.Distance(serviceElbow.position, serviceWrist.position);
        bool reachable = requested && Vector3.Distance(serviceShoulder.position, movement.ServiceReachTarget) <= arm * .985f;
        movement.ReportServiceReachPose(reachable, serviceShoulder.position, arm);
    }

    public void ApplyOnlineInventory(bool has)
    {
        if (HasFlashlight == has) return;
        if (!has) { SetLightState(false, true); SetEquipped(false, true); }
        HasFlashlight = has;
        if (has) SetEquipped(true);
    }

    public bool DropFlashlight()
    {
        if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return HorrorGame.Online.OnlineSession.Current.RequestFlashlightDrop();
        if (VehicleHandsOccupied || !HasFlashlight || !heldProp || !rightHand) return false;
        SetLightState(false, true);
        SetEquipped(false, true);
        HasFlashlight = false;
        heldProp.gameObject.SetActive(true);
        heldProp.SetParent(null, true);
        heldProp.position = rightHand.position + root.forward * .18f;

        var collider = heldProp.GetComponent<Collider>();
        if (!collider)
        {
            var box = heldProp.gameObject.AddComponent<BoxCollider>();
            Bounds bounds = new Bounds(heldProp.position, new Vector3(.08f, .25f, .08f));
            bool found = false;
            foreach (var renderer in heldProp.GetComponentsInChildren<Renderer>())
            {
                if (!found) { bounds = renderer.bounds; found = true; }
                else bounds.Encapsulate(renderer.bounds);
            }
            box.center = heldProp.InverseTransformPoint(bounds.center);
            Vector3 worldSize = bounds.size;
            Vector3 scale = heldProp.lossyScale;
            box.size = new Vector3(
                worldSize.x / Mathf.Max(.001f, Mathf.Abs(scale.x)),
                worldSize.y / Mathf.Max(.001f, Mathf.Abs(scale.y)),
                worldSize.z / Mathf.Max(.001f, Mathf.Abs(scale.z)));
            collider = box;
        }
        collider.enabled = true;
        var body = heldProp.GetComponent<Rigidbody>();
        if (!body) body = heldProp.gameObject.AddComponent<Rigidbody>();
        body.mass = .45f;
        body.interpolation = RigidbodyInterpolation.Interpolate;
        body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
        body.velocity = movement ? movement.CurrentPlanarVelocity + root.forward * .45f : root.forward * .45f;
        var pickup = heldProp.GetComponent<DroppedFlashlightPickup>();
        if (!pickup) pickup = heldProp.gameObject.AddComponent<DroppedFlashlightPickup>();
        pickup.Initialize(this);
        return true;
    }

    public void CollectDroppedFlashlight(DroppedFlashlightPickup pickup)
    {
        if (!pickup || pickup.transform != heldProp || HasFlashlight) return;
        var body = heldProp.GetComponent<Rigidbody>();
        if (body) Destroy(body);
        foreach (var collider in heldProp.GetComponents<Collider>()) Destroy(collider);
        Destroy(pickup);
        heldProp.SetParent(rightHand, false);
        heldProp.localScale = propScale;
        heldProp.localPosition = propLocalPosition;
        heldProp.localRotation = Quaternion.Euler(propLocalEuler);
        HasFlashlight = true;
        SetEquipped(true);
        SetLightState(false, true);
    }

    void CalibrateGripFromAnatomy()
    {
        var index = animator.GetBoneTransform(HumanBodyBones.RightIndexProximal);
        var middle = animator.GetBoneTransform(HumanBodyBones.RightMiddleProximal);
        var little = animator.GetBoneTransform(HumanBodyBones.RightLittleProximal);
        var thumb = animator.GetBoneTransform(HumanBodyBones.RightThumbProximal);
        if (!rightHand || !index || !middle || !little || !thumb) return;
        Vector3 i = rightHand.InverseTransformPoint(index.position);
        Vector3 m = rightHand.InverseTransformPoint(middle.position);
        Vector3 l = rightHand.InverseTransformPoint(little.position);
        Vector3 t = rightHand.InverseTransformPoint(thumb.position);
        Vector3 across = (i - l).normalized;
        Vector3 palmNormal = Vector3.Cross(across, m.normalized).normalized;
        if (Vector3.Dot(palmNormal, t) < 0f) palmNormal = -palmNormal;
        Vector3 gripCenter = (i + l) * .36f + palmNormal * .020f;
        Quaternion attachment = Quaternion.FromToRotation(propBeamAxis, across);
        // The imported handle spans approximately Y=-.113 to +.06 metres.
        propLocalPosition = gripCenter - attachment * (propBeamAxis.normalized * -.035f);
        propLocalEuler = attachment.eulerAngles;
        attachmentCalibrated = true;
    }
    void ApplyGrip()
    {
        if (poseHandler == null || gripWeight <= .001f) return;
        poseHandler.GetHumanPose(ref pose);
        float press = switchTime > 0 ? Mathf.Sin((1f - switchTime / .26f) * Mathf.PI) : 0f;
        foreach (int muscle in rightFingerStretch)
        {
            bool thumb = HumanTrait.MuscleName[muscle].IndexOf("Thumb", System.StringComparison.OrdinalIgnoreCase) >= 0;
            float target = thumb ? -.40f - press * .18f : -.74f;
            pose.muscles[muscle] = Mathf.Lerp(pose.muscles[muscle], target, gripWeight);
        }
        foreach (int muscle in rightFingerSpread)
            pose.muscles[muscle] = Mathf.Lerp(pose.muscles[muscle], 0f, gripWeight);
        poseHandler.SetHumanPose(ref pose);
    }

    void PolishRightArm()
    {
        Quaternion upperBase = rightUpper.rotation, lowerBase = rightLower.rotation;
        Vector3 shoulder = rightUpper.position;
        float a = Vector3.Distance(shoulder, rightLower.position), b = Vector3.Distance(rightLower.position, rightHand.position);
        float reach = a + b;
        if (a < .001f || b < .001f) return;
        float raised = Mathf.SmoothStep(0f, 1f, EquipProgress);
        float pitch = Mathf.Asin(Mathf.Clamp(Vector3.Dot(view.forward, root.up), -1f, 1f)) * Mathf.Rad2Deg;
        // Keep the wrist locked to the handle. Shoulder, elbow and chest provide
        // the restrained vertical aim instead of folding the wrist at pitch extremes.
        Vector3 armAim = Quaternion.AngleAxis(-Mathf.Clamp(pitch * .56f, -34f, 34f), root.right) * root.forward;
        Vector3 raisedTarget = shoulder + armAim * (reach * .63f) - root.up * (reach * .27f) + root.right * (reach * .10f);
        float crouch = movement ? movement.CrouchAmount : 0f;
        float proceduralWeight = 1f - crouch;
        Vector3 hipTarget = shoulder - root.up * (reach * .87f) + root.right * (reach * .13f) - root.forward * (reach * .10f);
        Vector3 target = Vector3.Lerp(hipTarget, raisedTarget, raised);
        Vector3 delta = target - shoulder;
        float d = Mathf.Clamp(delta.magnitude, Mathf.Abs(a - b) + .002f, reach - .004f);
        Vector3 dir = delta.normalized;
        Vector3 bend = Vector3.ProjectOnPlane(root.right * .38f - root.up * .43f, dir).normalized;
        if (bend.sqrMagnitude < .00001f) bend = root.right;
        float along = (a * a - b * b + d * d) / (2f * d);
        Vector3 elbow = shoulder + dir * along + bend * Mathf.Sqrt(Mathf.Max(0f, a * a - along * along));
        rightUpper.rotation = Quaternion.FromToRotation(rightLower.position - shoulder, elbow - shoulder) * rightUpper.rotation;
        rightLower.rotation = Quaternion.FromToRotation(rightHand.position - rightLower.position, target - rightLower.position) * rightLower.rotation;
        Quaternion upperSolved = rightUpper.rotation, lowerSolved = rightLower.rotation;
        float correction = Mathf.Lerp(1f, Mathf.Lerp(armAimCorrection, Mathf.Min(1f, armAimCorrection + .12f), movement && movement.IsRunning ? 1f : 0f), raised) * Mathf.SmoothStep(0f, .12f, EquipProgress) * proceduralWeight;
        rightUpper.rotation = Quaternion.Slerp(upperBase, upperSolved, correction);
        rightLower.rotation = Quaternion.Slerp(lowerBase, lowerSolved, correction);
        if (attachmentCalibrated)
        {
            // Calibrate once against a level grip. Camera pitch never bends the wrist.
            if (!wristBound)
            {
                Quaternion levelProp = Quaternion.LookRotation(root.forward, -root.right) * Quaternion.FromToRotation(propBeamAxis, Vector3.forward);
                Quaternion levelHand = levelProp * Quaternion.Inverse(Quaternion.Euler(propLocalEuler));
                comfortableWrist = Quaternion.Inverse(rightLower.rotation) * Quaternion.RotateTowards(rightHand.rotation, levelHand, 40f);
                wristBound = true;
            }
            rightHand.localRotation = Quaternion.Slerp(rightHand.localRotation, comfortableWrist, raised);

            // Share the remaining vertical aim between shoulder and forearm. The
            // hand keeps the same local grip, so this cannot fold the wrist.
            Vector3 currentBeam = rightHand.rotation * Quaternion.Euler(propLocalEuler) * propBeamAxis.normalized;
            Quaternion aimDelta = Quaternion.FromToRotation(currentBeam, view.forward);
            float aimAngle = Quaternion.Angle(Quaternion.identity, aimDelta);
            if (aimAngle > bodyAimLimit)
                aimDelta = Quaternion.Slerp(Quaternion.identity, aimDelta, bodyAimLimit / aimAngle);
            rightUpper.rotation = Quaternion.Slerp(Quaternion.identity, aimDelta, .35f * raised * proceduralWeight) * rightUpper.rotation;
            rightLower.rotation = Quaternion.Slerp(Quaternion.identity, aimDelta, .65f * raised * proceduralWeight) * rightLower.rotation;
            rightHand.localRotation = Quaternion.Slerp(rightHand.localRotation, comfortableWrist, raised);
        }
    }

    void BeforeCamera(ScriptableRenderContext context, Camera camera)
    {
        RestoreHead();
        if (!hideHeadFromPlayerCamera || !movement || camera != movement.eyes) return;
        for (int i = 0; i < heads.Count; i++) if (heads[i]) heads[i].shadowCastingMode = ShadowCastingMode.ShadowsOnly;
        headHidden = true;
    }

    void AfterCamera(ScriptableRenderContext context, Camera camera) => RestoreHead();
    void RestoreHead()
    {
        if (!headHidden) return;
        for (int i = 0; i < heads.Count; i++) if (heads[i]) heads[i].shadowCastingMode = headShadows[i];
        headHidden = false;
    }

    void OnDisable()
    {
        serviceLeanWeight = serviceLeanAngle = serviceHipDistance = 0f;
        if (movement) movement.CancelServiceReach();
        headGaze?.Reset();
        RenderPipelineManager.beginCameraRendering -= BeforeCamera;
        RenderPipelineManager.endCameraRendering -= AfterCamera;
        RestoreHead();
        if (initialized && flashlight) flashlight.transform.SetLocalPositionAndRotation(lightPosition, lightRotation);
    }
    void OnDestroy() { if (poseHandler != null) poseHandler.Dispose(); }
}







