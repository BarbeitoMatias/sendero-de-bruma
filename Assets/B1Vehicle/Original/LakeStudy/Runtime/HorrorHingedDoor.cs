using UnityEngine;

/// <summary>
/// Reusable, non-physics hinged door. Attach to the existing leaf GameObject;
/// its transform is the hinge pivot, and its original collider remains in use.
/// </summary>
[DisallowMultipleComponent]
public sealed class HorrorHingedDoor : MonoBehaviour
{
    [System.Serializable]
    public sealed class HandleBinding
    {
        public Transform movingGroup;
        public Vector3 localRotationAxis = Vector3.forward;
        [Range(-90f, 90f)] public float signedDepressAngle = 25f;
    }

    [Header("Motion in parent-local space")]
    [SerializeField] Vector3 closedLocalEulerAngles = Vector3.zero;
    [SerializeField, Range(-180f, 180f)] float inwardOpenAngle = -90f;
    [SerializeField, Min(1f)] float degreesPerSecond = 115f;

    [Header("Latch and handle")]
    [SerializeField] HandleBinding[] handles = new HandleBinding[0];
    [SerializeField, Min(.01f)] float handlePressSeconds = .12f;
    [SerializeField, Min(0f)] float latchHoldSeconds = .05f;
    [SerializeField, Min(.01f)] float handleReturnSeconds = .20f;

    [Header("Player clearance")]
    [SerializeField] bool preventPlayerOverlap = true;
    [SerializeField, Min(0f)] float clearancePadding = .015f;

    readonly Collider[] overlapHits = new Collider[24];
    Quaternion closedRotation;
    Quaternion openRotation;
    Transform interactingPlayer;
    Bounds localLeafBounds;
    bool hasLeafBounds;
    bool wantsOpen;
    Quaternion[] handleRestRotations;
    float handleDepression;
    float holdRemaining;
    LatchPhase latchPhase;

    enum LatchPhase { Idle, Pressing, Holding, Returning }

    public bool IsOpen => wantsOpen;
    public bool IsMoving => latchPhase != LatchPhase.Idle ||
        Quaternion.Angle(transform.localRotation,
            wantsOpen ? openRotation : closedRotation) > .25f;
    public float HandleDepression01 => handleDepression;

    void Awake()
    {
        RebuildMotionTargets();
        CaptureHandleRestRotations();
        wantsOpen = Quaternion.Angle(transform.localRotation, openRotation) <
            Quaternion.Angle(transform.localRotation, closedRotation);

        var meshCollider = GetComponent<MeshCollider>();
        if (meshCollider && meshCollider.sharedMesh)
        {
            localLeafBounds = meshCollider.sharedMesh.bounds;
            hasLeafBounds = true;
        }
    }

    /// <summary>Toggle from either side after the caller establishes reach and sight.</summary>
    public bool TryToggle(Transform player)
    {
        if (!isActiveAndEnabled || !player) return false;
        interactingPlayer = player;
        wantsOpen = !wantsOpen;
        if (HasAnimatedHandle())
        {
            // A second press during any phase redirects the same state
            // machine. It never starts another coroutine or loses the pose.
            latchPhase = LatchPhase.Pressing;
            holdRemaining = 0f;
        }
        return true;
    }

    public void ApplyOnlineState(bool open) { wantsOpen = open; }

    void Update()
    {
        if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
        UpdateLatch(Time.deltaTime);
        if (latchPhase == LatchPhase.Pressing ||
            latchPhase == LatchPhase.Holding) return;
        Quaternion target = wantsOpen ? openRotation : closedRotation;
        Quaternion candidate = Quaternion.RotateTowards(transform.localRotation,
            target, degreesPerSecond * Time.deltaTime);
        if (Quaternion.Angle(candidate, transform.localRotation) < .001f) return;
        if (preventPlayerOverlap && WouldOverlapPlayer(candidate)) return;
        transform.localRotation = candidate;
    }

    /// <summary>Set a closed pivot and two face bindings while authoring a scene.</summary>
    public void Configure(Vector3 closedEuler, float inwardAngle,
        HandleBinding[] handleBindings)
    {
        closedLocalEulerAngles = closedEuler;
        inwardOpenAngle = Mathf.Clamp(inwardAngle, -180f, 180f);
        handles = handleBindings ?? new HandleBinding[0];
        if (Application.isPlaying)
        {
            RebuildMotionTargets();
            CaptureHandleRestRotations();
        }
    }

    void RebuildMotionTargets()
    {
        closedRotation = Quaternion.Euler(closedLocalEulerAngles);
        openRotation = closedRotation * Quaternion.Euler(0f, inwardOpenAngle, 0f);
    }

    void CaptureHandleRestRotations()
    {
        handleRestRotations = new Quaternion[handles != null ? handles.Length : 0];
        for (int i = 0; i < handleRestRotations.Length; i++)
            handleRestRotations[i] = handles[i] != null && handles[i].movingGroup
                ? handles[i].movingGroup.localRotation : Quaternion.identity;
        ApplyHandlePose();
    }

    bool HasAnimatedHandle()
    {
        if (handles == null) return false;
        for (int i = 0; i < handles.Length; i++)
            if (handles[i] != null && handles[i].movingGroup) return true;
        return false;
    }

    void UpdateLatch(float deltaTime)
    {
        switch (latchPhase)
        {
            case LatchPhase.Pressing:
                handleDepression = Mathf.MoveTowards(handleDepression, 1f,
                    deltaTime / Mathf.Max(.01f, handlePressSeconds));
                if (handleDepression >= 1f)
                {
                    latchPhase = LatchPhase.Holding;
                    holdRemaining = latchHoldSeconds;
                }
                break;
            case LatchPhase.Holding:
                holdRemaining -= deltaTime;
                if (holdRemaining <= 0f) latchPhase = LatchPhase.Returning;
                break;
            case LatchPhase.Returning:
                handleDepression = Mathf.MoveTowards(handleDepression, 0f,
                    deltaTime / Mathf.Max(.01f, handleReturnSeconds));
                if (handleDepression <= 0f) latchPhase = LatchPhase.Idle;
                break;
        }
        ApplyHandlePose();
    }

    void ApplyHandlePose()
    {
        if (handles == null || handleRestRotations == null) return;
        for (int i = 0; i < handles.Length && i < handleRestRotations.Length; i++)
        {
            HandleBinding binding = handles[i];
            if (binding == null || !binding.movingGroup) continue;
            Vector3 axis = binding.localRotationAxis.sqrMagnitude > .0001f
                ? binding.localRotationAxis.normalized : Vector3.forward;
            binding.movingGroup.localRotation = handleRestRotations[i] *
                Quaternion.AngleAxis(binding.signedDepressAngle * handleDepression,
                    axis);
        }
    }

    void OnDisable()
    {
        handleDepression = 0f;
        latchPhase = LatchPhase.Idle;
        ApplyHandlePose();
    }

    bool WouldOverlapPlayer(Quaternion candidateLocalRotation)
    {
        if (!hasLeafBounds || !interactingPlayer) return false;

        Quaternion worldRotation = transform.parent
            ? transform.parent.rotation * candidateLocalRotation
            : candidateLocalRotation;
        Vector3 scale = transform.lossyScale;
        Vector3 absScale = new Vector3(Mathf.Abs(scale.x),
            Mathf.Abs(scale.y), Mathf.Abs(scale.z));
        Vector3 worldCentre = transform.position + worldRotation *
            Vector3.Scale(localLeafBounds.center, scale);
        Vector3 half = Vector3.Scale(localLeafBounds.extents, absScale);
        half.x += clearancePadding;
        half.z += clearancePadding;

        int count = Physics.OverlapBoxNonAlloc(worldCentre, half, overlapHits,
            worldRotation, ~0, QueryTriggerInteraction.Ignore);
        for (int i = 0; i < count; i++)
        {
            Collider hit = overlapHits[i];
            if (hit && (hit.transform == interactingPlayer ||
                        hit.transform.IsChildOf(interactingPlayer))) return true;
        }
        return false;
    }
}


