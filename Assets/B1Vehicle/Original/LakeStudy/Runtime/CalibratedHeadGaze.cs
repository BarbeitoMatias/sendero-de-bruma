using UnityEngine;
using System.Runtime.CompilerServices;

/// <summary>
/// Shared head/neck solve invoked by the existing on-foot or seated bone owner.
/// It has no update loop and never changes spine, shoulders, or camera transforms.
/// </summary>
public sealed class CalibratedHeadGaze
{
    sealed class Calibration
    {
        public readonly Transform head, neck;
        public readonly Quaternion faceToHead, neckReferenceLocal, headFromNeck;

        public Calibration(Animator animator, Transform reference)
        {
            head = animator.GetBoneTransform(HumanBodyBones.Head);
            neck = animator.GetBoneTransform(HumanBodyBones.Neck);
            if (!head) return;
            faceToHead = Quaternion.Inverse(reference.rotation) * head.rotation;
            if (!neck) return;
            neckReferenceLocal = neck.localRotation;
            headFromNeck = Quaternion.Inverse(neck.rotation) * head.rotation;
        }
    }

    // Both owners share the first Awake calibration. Entering a car while
    // looking down must never redefine the neutral face from the current pose.
    // Weak keys release the data when the character is no longer referenced.
    static readonly ConditionalWeakTable<Animator, Calibration> calibrations = new ConditionalWeakTable<Animator, Calibration>();
    readonly Transform head, neck;
    readonly Quaternion faceToHead, neckReferenceLocal, headFromNeck;
    Quaternion smoothedNeckLocal, beforeHead, beforeNeck, writtenHead, writtenNeck;
    bool smoothingReady, applied;

    public float ErrorDegrees { get; private set; }
    public float TargetErrorDegrees { get; private set; }

    public CalibratedHeadGaze(Animator animator, Transform reference)
    {
        Calibration calibration = calibrations.GetValue(animator, actor => new Calibration(actor, reference));
        head = calibration.head;
        neck = calibration.neck;
        faceToHead = calibration.faceToHead;
        neckReferenceLocal = calibration.neckReferenceLocal;
        headFromNeck = calibration.headFromNeck;
    }

    public void Apply(Transform view, Vector3 bodyUp, float weight = 1f, float maxDownPitch = 90f)
    {
        if (!head || !view || weight <= .001f) return;
        weight = Mathf.Clamp01(weight);
        beforeHead = head.localRotation;
        Vector3 direction = view.forward;
        Vector3 up = bodyUp.normalized;
        float down = -Mathf.Asin(Mathf.Clamp(Vector3.Dot(direction, up), -1f, 1f)) * Mathf.Rad2Deg;
        if (down > maxDownPitch)
        {
            // Let the eyes continue downward without bending the visible neck
            // into the chest. Preserve the requested horizontal heading.
            Vector3 horizontal = Vector3.ProjectOnPlane(direction, up).normalized;
            float angle = maxDownPitch * Mathf.Deg2Rad;
            direction = horizontal * Mathf.Cos(angle) - up * Mathf.Sin(angle);
        }
        Quaternion targetHead = Quaternion.LookRotation(direction, bodyUp) * faceToHead;
        if (neck && neck.parent)
        {
            beforeNeck = neck.localRotation;
            // Reconstruct a neutral cervical frame each time. Reading last
            // frame's solved neck here would accumulate pitch in frozen seat poses.
            Quaternion neutralNeck = neck.parent.rotation * neckReferenceLocal;
            Quaternion neutralHead = neutralNeck * headFromNeck;
            Quaternion correction = targetHead * Quaternion.Inverse(neutralHead);
            Quaternion targetNeck = Quaternion.Inverse(neck.parent.rotation)
                * Quaternion.Slerp(Quaternion.identity, correction, .35f) * neutralNeck;
            if (!smoothingReady) smoothedNeckLocal = neckReferenceLocal;
            smoothedNeckLocal = Quaternion.Slerp(smoothedNeckLocal, targetNeck,
                1f - Mathf.Exp(-16f * Time.deltaTime));
            neck.localRotation = Quaternion.Slerp(beforeNeck, smoothedNeckLocal, weight);
            writtenNeck = neck.localRotation;
            smoothingReady = true;
        }
        // The head supplies the remaining rotation, including while the neck
        // settles. Below the safe bend, only the camera continues downward.
        head.rotation = Quaternion.Slerp(head.rotation, targetHead, weight);
        writtenHead = head.localRotation;
        applied = true;
        Vector3 faceForward = head.rotation * Quaternion.Inverse(faceToHead) * Vector3.forward;
        ErrorDegrees = Vector3.Angle(faceForward, view.forward);
        TargetErrorDegrees = Vector3.Angle(faceForward, direction);
    }

    public void Reset()
    {
        // Restore only a transform still carrying our last output. Another owner
        // or Animator evaluation may already have acquired it during handoff.
        if (applied)
        {
            if (head && Quaternion.Angle(head.localRotation, writtenHead) < .01f) head.localRotation = beforeHead;
            if (neck && Quaternion.Angle(neck.localRotation, writtenNeck) < .01f) neck.localRotation = beforeNeck;
        }
        applied = smoothingReady = false;
        ErrorDegrees = 0f;
        TargetErrorDegrees = 0f;
    }
}
