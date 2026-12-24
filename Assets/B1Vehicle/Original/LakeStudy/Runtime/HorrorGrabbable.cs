using UnityEngine;

/// <summary>
/// Per-object contract for the reusable first-person hold system.
/// The grip frame is aligned to the player's hold anchor plus the configured local pose.
/// Hand IK targets use +Z from wrist to fingers and +Y as the outward palm normal.
/// </summary>
[DisallowMultipleComponent]
public sealed class HorrorGrabbable : MonoBehaviour
{
    [Header("Pickup")]
    public bool canGrab = true;
    [Tooltip("Whether this object may be hidden in storage or stowed while seated. Heavy carried objects remain in the world.")]
    public bool canStow = true;
    [Tooltip("Whether this object may be released onto the ground. Physical socket transfers remain available.")]
    public bool canDrop = true;
    [Tooltip("Physical grip frame on this object. The object is positioned so this frame reaches the hold pose.")]
    public Transform gripPoint;
    [Tooltip("Desired grip position relative to the player's hold anchor.")]
    public Vector3 holdLocalPosition;
    [Tooltip("Desired grip rotation relative to the player's hold anchor.")]
    public Vector3 holdLocalEulerAngles;
    [Min(0f), Tooltip("World-space sphere radius used for wall avoidance. Zero derives it from colliders.")]
    public float holdCollisionRadius;

    [Header("Left hand IK")]
    [Tooltip("Desired wrist/hand pose carried with this object. +Z follows the fingers; +Y points out of the palm.")]
    public Transform handIKTarget;
    public bool useGripAsHandIKFallback = true;
    [Range(0f, 1f)] public float handIKWeight = 1f;
    [Range(0f, 1f)] public float fingerGripStrength = .8f;

    public Rigidbody Body { get; private set; }
    public PlayerObjectInteraction Owner { get; private set; }
    public bool IsHeld => Owner != null;
    public Transform GripTransform => gripPoint ? gripPoint : transform;
    public Transform HandIKTransform => handIKTarget ? handIKTarget : (useGripAsHandIKFallback ? GripTransform : null);
    public Quaternion HoldLocalRotation => Quaternion.Euler(holdLocalEulerAngles);

    void Awake()
    {
        Body = GetComponent<Rigidbody>();
    }

    public bool TryClaim(PlayerObjectInteraction claimant)
    {
        if (!claimant || !canGrab || !isActiveAndEnabled) return false;
        if (Owner && Owner != claimant) return false;
        Owner = claimant;
        return true;
    }

    public void Release(PlayerObjectInteraction claimant)
    {
        if (Owner == claimant) Owner = null;
    }

    void OnDisable()
    {
        if (Owner) Owner.NotifyGrabbableUnavailable(this);
    }

    void OnDestroy()
    {
        if (Owner) Owner.NotifyGrabbableUnavailable(this);
    }
}
