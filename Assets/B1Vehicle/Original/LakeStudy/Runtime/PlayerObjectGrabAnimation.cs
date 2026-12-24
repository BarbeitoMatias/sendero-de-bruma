using System.Collections.Generic;
using UnityEngine;

/// <summary>
/// Blends the authored object-grip pose and places the left hand on the held object's grip.
/// Locomotion remains owned by the base Animator layer.
/// </summary>
[DisallowMultipleComponent, RequireComponent(typeof(Animator))]
[DefaultExecutionOrder(520)]
public sealed class PlayerObjectGrabAnimation : MonoBehaviour
{
    public PlayerObjectInteraction interaction;
    [Min(.1f)] public float blendSpeed = 7f;
    public float HandTargetError { get; private set; }

    Animator animator;
    Transform playerRoot;
    Transform upperArm;
    Transform lowerArm;
    Transform hand;
    Quaternion gripToHandBone;
    int layer = -1;
    float weight;

    void Awake()
    {
        animator = GetComponent<Animator>();
        playerRoot = GetComponentInParent<LakeFirstPerson>()?.transform ?? transform;
        if (!interaction) interaction = playerRoot.GetComponent<PlayerObjectInteraction>();
        layer = animator.GetLayerIndex("ObjectHold");
        if (!animator.isHuman) { enabled = false; return; }
        upperArm = animator.GetBoneTransform(HumanBodyBones.LeftUpperArm);
        lowerArm = animator.GetBoneTransform(HumanBodyBones.LeftLowerArm);
        hand = animator.GetBoneTransform(HumanBodyBones.LeftHand);
        CalibrateGripFrame();
    }

    void CalibrateGripFrame()
    {
        if (!hand) return;
        Transform middle = animator.GetBoneTransform(HumanBodyBones.LeftMiddleProximal);
        Vector3 fingers = middle ? middle.position - hand.position : hand.position - lowerArm.position;
        Vector3 palm = Vector3.ProjectOnPlane(-playerRoot.right, fingers.normalized);
        if (palm.sqrMagnitude < .000001f) palm = playerRoot.forward;
        Quaternion authoredGripFrame = Quaternion.LookRotation(fingers.normalized, palm.normalized);
        gripToHandBone = Quaternion.Inverse(authoredGripFrame) * hand.rotation;
    }

    void Update()
    {
        float target = interaction && !interaction.WorkstationHandHeld ? interaction.HandIKWeight : 0f;
        weight = Mathf.MoveTowards(weight, target, blendSpeed * Time.deltaTime);
        if (layer >= 0) animator.SetLayerWeight(layer, weight);
    }

    void LateUpdate()
    {
        if (interaction && interaction.WorkstationHandHeld) { HandTargetError = 0f; return; }
        Transform target = interaction ? interaction.HandIKTarget : null;
        if (!target || weight <= .001f || !upperArm || !lowerArm || !hand) { HandTargetError = 0f; return; }

        Vector3 shoulder = upperArm.position;
        float upperLength = Vector3.Distance(shoulder, lowerArm.position);
        float lowerLength = Vector3.Distance(lowerArm.position, hand.position);
        Vector3 delta = target.position - shoulder;
        if (upperLength < .001f || lowerLength < .001f || delta.sqrMagnitude < .000001f) return;

        float distance = Mathf.Clamp(delta.magnitude,
            Mathf.Abs(upperLength - lowerLength) + .002f,
            upperLength + lowerLength - .003f);
        Vector3 direction = delta.normalized;
        Vector3 hint = shoulder - playerRoot.right * (upperLength + lowerLength) * .42f
            - playerRoot.up * (upperLength + lowerLength) * .48f
            + playerRoot.forward * (upperLength + lowerLength) * .08f;
        Vector3 bend = Vector3.ProjectOnPlane(hint - shoulder, direction);
        if (bend.sqrMagnitude < .000001f) bend = Vector3.ProjectOnPlane(lowerArm.position - shoulder, direction);
        if (bend.sqrMagnitude < .000001f) bend = Vector3.Cross(direction, playerRoot.up);

        float along = (upperLength * upperLength - lowerLength * lowerLength + distance * distance) / (2f * distance);
        float height = Mathf.Sqrt(Mathf.Max(0f, upperLength * upperLength - along * along));
        Vector3 elbow = shoulder + direction * along + bend.normalized * height;
        Vector3 wrist = shoulder + direction * distance;

        Quaternion originalUpper = upperArm.rotation;
        Quaternion originalLower = lowerArm.rotation;
        Quaternion originalHand = hand.rotation;
        upperArm.rotation = Quaternion.FromToRotation(lowerArm.position - shoulder, elbow - shoulder) * upperArm.rotation;
        lowerArm.rotation = Quaternion.FromToRotation(hand.position - lowerArm.position, wrist - lowerArm.position) * lowerArm.rotation;
        hand.rotation = target.rotation * gripToHandBone;
        upperArm.rotation = Quaternion.Slerp(originalUpper, upperArm.rotation, weight);
        lowerArm.rotation = Quaternion.Slerp(originalLower, lowerArm.rotation, weight);
        hand.rotation = Quaternion.Slerp(originalHand, hand.rotation, weight);
        HandTargetError = Vector3.Distance(hand.position, target.position);
    }
}
