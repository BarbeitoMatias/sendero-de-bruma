using System;
using System.Collections.Generic;
using HorrorGame.Vehicles;
using UnityEngine;

/// <summary>
/// Right-hand owner while a workbench is active. The bench owns input and prop
/// motion; this component only poses the real arm and fingers on its Animator.
/// </summary>
[DisallowMultipleComponent, RequireComponent(typeof(Animator))]
[DefaultExecutionOrder(530)]
public sealed class PlayerWorkbenchHandPose : MonoBehaviour
{
    [Min(.1f)] public float blendSpeed = 9f;
    [Min(.1f)] public float fingerResponse = 10f;
    public float HandError { get; private set; }
    public Vector3 FingerTipOffsetInWristFrame { get; private set; }
    public Vector3 GripOffsetInWristFrame { get; private set; }
    public Vector3 ShoulderPosition => arm != null && arm.upper ? arm.upper.position : transform.position;
    public float ArmLength => arm != null && arm.upper && arm.lower && arm.end
        ? Vector3.Distance(arm.upper.position, arm.lower.position) + Vector3.Distance(arm.lower.position, arm.end.position) : 0f;
    public Vector3 IndexTipWorld => indexDistal ? indexDistal.TransformPoint(indexPadLocal) : arm != null && arm.end ? arm.end.position : transform.position;

    Animator animator;
    LakeFirstPerson player;
    Peugeot504DriverPose.Limb arm;
    HumanPoseHandler handler;
    HumanPose humanPose;
    Transform indexDistal;
    Vector3 indexPadLocal, ordinaryGripInBone;
    Transform[] actorTransforms;
    Vector3[] localPositions, localScales;
    Quaternion[] localRotations;
    readonly HashSet<Transform> rightFingers = new HashSet<Transform>();
    readonly List<int> rightMuscles = new List<int>();
    Transform[] writtenBones;
    Quaternion[] beforeWritten, afterWritten;
    bool initialized, hasWritten;
    float weight, grip, point;

    void Awake() => Initialize();

    bool Initialize()
    {
        if (initialized) return true;
        animator = GetComponent<Animator>();
        player = GetComponentInParent<LakeFirstPerson>();
        if (!animator || !animator.isHuman || !animator.avatar || !player) return false;
        arm = Peugeot504DriverPose.CalibrateArm(animator, false);
        if (arm == null || !arm.upper || !arm.lower || !arm.end) return false;
        // Bench targets are wrist origins. The palm/fingertip offset is supplied
        // explicitly by the caller, so it must not be subtracted a second time.
        ordinaryGripInBone = arm.contactInBone;
        arm.contactInBone = Vector3.zero;
        handler = new HumanPoseHandler(animator.avatar, animator.transform);
        foreach (HumanBodyBones bone in new[] {
            HumanBodyBones.RightThumbProximal, HumanBodyBones.RightThumbIntermediate, HumanBodyBones.RightThumbDistal,
            HumanBodyBones.RightIndexProximal, HumanBodyBones.RightIndexIntermediate, HumanBodyBones.RightIndexDistal,
            HumanBodyBones.RightMiddleProximal, HumanBodyBones.RightMiddleIntermediate, HumanBodyBones.RightMiddleDistal,
            HumanBodyBones.RightRingProximal, HumanBodyBones.RightRingIntermediate, HumanBodyBones.RightRingDistal,
            HumanBodyBones.RightLittleProximal, HumanBodyBones.RightLittleIntermediate, HumanBodyBones.RightLittleDistal })
        {
            var t = animator.GetBoneTransform(bone);
            if (t) rightFingers.Add(t);
        }
        for (int i = 0; i < HumanTrait.MuscleCount; i++)
        {
            string n = HumanTrait.MuscleName[i];
            if (n.StartsWith("Right", StringComparison.Ordinal) && (n.Contains("Stretched") || n.Contains("Spread"))) rightMuscles.Add(i);
        }
        actorTransforms = animator.GetComponentsInChildren<Transform>(true);
        localPositions = new Vector3[actorTransforms.Length];
        localScales = new Vector3[actorTransforms.Length];
        localRotations = new Quaternion[actorTransforms.Length];
        var affected = new List<Transform> { arm.upper, arm.lower, arm.end };
        affected.AddRange(rightFingers);
        writtenBones = affected.ToArray();
        beforeWritten = new Quaternion[writtenBones.Length];
        afterWritten = new Quaternion[writtenBones.Length];
        indexDistal = animator.GetBoneTransform(HumanBodyBones.RightIndexDistal);
        var intermediate = animator.GetBoneTransform(HumanBodyBones.RightIndexIntermediate);
        if (indexDistal && intermediate)
            indexPadLocal = indexDistal.InverseTransformPoint(indexDistal.position + (indexDistal.position - intermediate.position) * .70f);
        initialized = true;
        CalibrateContacts();
        return true;
    }

    public Vector3 WristForIndexContact(Vector3 contact, Quaternion palmFrame)
    {
        if (!initialized) Initialize();
        return contact - palmFrame * FingerTipOffsetInWristFrame;
    }

    public Vector3 WristForGripContact(Vector3 contact, Quaternion palmFrame)
    {
        if (!initialized) Initialize();
        return contact - palmFrame * GripOffsetInWristFrame;
    }

    void CacheLocals()
    {
        for (int i = 0; i < actorTransforms.Length; i++)
        {
            var t = actorTransforms[i];
            if (!t) continue;
            localPositions[i] = t.localPosition;
            localRotations[i] = t.localRotation;
            localScales[i] = t.localScale;
        }
    }

    void RestoreLocals(bool preserveRightFingerRotations)
    {
        for (int i = 0; i < actorTransforms.Length; i++)
        {
            var t = actorTransforms[i];
            if (!t) continue;
            t.localPosition = localPositions[i];
            t.localScale = localScales[i];
            if (!preserveRightFingerRotations || !rightFingers.Contains(t)) t.localRotation = localRotations[i];
        }
    }

    // HumanPose reconstruction may change anatomical roll outside the edited
    // muscles. Restore every unrelated local transform before the arm solve.
    void ApplyFingers(float closed, float pointing, float amount)
    {
        if (handler == null || amount <= .0001f) return;
        CacheLocals();
        try
        {
            handler.GetHumanPose(ref humanPose);
            foreach (int i in rightMuscles)
            {
                string n = HumanTrait.MuscleName[i];
                bool thumb = n.Contains("Thumb"), index = n.Contains("Index"), spread = n.Contains("Spread");
                bool proximal = n.Contains(" 1 Stretched"), intermediate = n.Contains(" 2 Stretched");
                float relaxed = spread ? -.04f : thumb ? .35f : proximal ? .20f : intermediate ? .35f : .45f;
                float wrapped = spread ? thumb ? -.25f : -.08f
                    : thumb ? proximal ? -.40f : -.55f
                    : proximal ? -.72f : intermediate ? -.88f : -.78f;
                // Same anatomical point contract as the car's dashboard gesture:
                // index extended, other fingers folded, thumb relaxed against them.
                float poke = spread ? -.08f : index ? .70f : thumb ? -.35f : -.75f;
                float target = Mathf.Lerp(Mathf.Lerp(relaxed, wrapped, closed), poke, pointing);
                humanPose.muscles[i] = Mathf.Lerp(humanPose.muscles[i], target, amount);
            }
            handler.SetHumanPose(ref humanPose);
        }
        finally { RestoreLocals(true); }
    }

    void CalibrateContacts()
    {
        CacheLocals();
        // ApplyFingers has its own restoration snapshot. Keep a separate copy so
        // the temporary fully-pointed calibration leaves no pose behind in Awake.
        var savedRotations = (Quaternion[])localRotations.Clone();
        var savedPositions = (Vector3[])localPositions.Clone();
        var savedScales = (Vector3[])localScales.Clone();
        try
        {
            ApplyFingers(1f, 0f, 1f);
            Quaternion frame = arm.end.rotation * Quaternion.Inverse(arm.frameToBone);
            Vector3 cavity = arm.end.TransformPoint(ordinaryGripInBone);
            bool middle = TryFingerArcCentre(HumanBodyBones.RightMiddleProximal, HumanBodyBones.RightMiddleIntermediate, HumanBodyBones.RightMiddleDistal, out var a);
            bool ring = TryFingerArcCentre(HumanBodyBones.RightRingProximal, HumanBodyBones.RightRingIntermediate, HumanBodyBones.RightRingDistal, out var b);
            if (middle && ring) cavity = (a + b) * .5f; else if (middle) cavity = a; else if (ring) cavity = b;
            GripOffsetInWristFrame = Quaternion.Inverse(frame) * (cavity - arm.end.position);
            ApplyFingers(0f, 1f, 1f);
            frame = arm.end.rotation * Quaternion.Inverse(arm.frameToBone);
            FingerTipOffsetInWristFrame = Quaternion.Inverse(frame) * (IndexTipWorld - arm.end.position);
        }
        finally
        {
            Array.Copy(savedRotations, localRotations, localRotations.Length);
            Array.Copy(savedPositions, localPositions, localPositions.Length);
            Array.Copy(savedScales, localScales, localScales.Length);
            RestoreLocals(false);
        }
    }

    bool TryFingerArcCentre(HumanBodyBones proximal, HumanBodyBones intermediate, HumanBodyBones distal, out Vector3 centre)
    {
        centre = Vector3.zero;
        var a = animator.GetBoneTransform(proximal);
        var b = animator.GetBoneTransform(intermediate);
        var c = animator.GetBoneTransform(distal);
        if (!a || !b || !c) return false;
        Vector3 ab = b.position - a.position, ac = c.position - a.position;
        Vector3 normal = Vector3.Cross(ab, ac);
        if (normal.sqrMagnitude < 1e-10f) return false;
        Vector3 offset = (ac.sqrMagnitude * Vector3.Cross(normal, ab) + ab.sqrMagnitude * Vector3.Cross(ac, normal)) / (2f * normal.sqrMagnitude);
        float articulated = ab.magnitude + Vector3.Distance(b.position, c.position);
        if (offset.magnitude > articulated || offset.sqrMagnitude < 1e-8f) return false;
        centre = a.position + offset;
        return true;
    }
    void Update() => RestorePreviousWrites();

    void LateUpdate()
    {
        var bench = VehicleBatteryWorkbench.Active;
        if (!bench || !bench.OwnsRightHand || bench.Player != player)
        {
            weight = grip = point = 0f;
            HandError = 0f;
            return;
        }
        if (!initialized && !Initialize()) return;
        weight = Mathf.MoveTowards(weight, Mathf.Clamp01(bench.HandWeight), blendSpeed * Time.deltaTime);
        grip = Mathf.MoveTowards(grip, Mathf.Clamp01(bench.GripAmount), fingerResponse * Time.deltaTime);
        point = Mathf.MoveTowards(point, Mathf.Clamp01(bench.PointAmount), fingerResponse * Time.deltaTime);
        if (weight <= .001f) { HandError = 0f; return; }
        for (int i = 0; i < writtenBones.Length; i++) beforeWritten[i] = writtenBones[i].localRotation;
        ApplyFingers(grip, point, weight);
        Vector3 pole = player.transform.right * .40f - player.transform.up * .50f + player.transform.forward * .08f;
        HandError = Peugeot504DriverPose.SolveContact(arm, bench.RightWristPosition, bench.RightWristRotation, pole, weight);
        bench.ReportIndexContact(IndexTipWorld);
        for (int i = 0; i < writtenBones.Length; i++) afterWritten[i] = writtenBones[i].localRotation;
        hasWritten = true;
    }

    void RestorePreviousWrites()
    {
        if (!hasWritten || writtenBones == null) return;
        for (int i = 0; i < writtenBones.Length; i++)
        {
            var t = writtenBones[i];
            // A later owner may already have taken over. Never restore over it.
            if (t && Quaternion.Angle(t.localRotation, afterWritten[i]) < .01f) t.localRotation = beforeWritten[i];
        }
        hasWritten = false;
    }

    void OnDisable()
    {
        RestorePreviousWrites();
        weight = grip = point = 0f;
        HandError = 0f;
    }

    void OnDestroy()
    {
        RestorePreviousWrites();
        if (handler != null) { handler.Dispose(); handler = null; }
    }
}
