using UnityEngine;

/// <summary>Feeds authored pack clips from the displacement that the movement controller actually achieved.</summary>
[DefaultExecutionOrder(160), RequireComponent(typeof(Animator))]
public sealed class PackCharacterAnimation : MonoBehaviour
{
    public LakeFirstPerson movement;
    public float walkReference = 2f, runReference = 4f, crouchReference = 1f;
    public float PlaybackRate { get; private set; }
    public float RunBlend { get; private set; }
    Animator animator;
    Vector2 direction;
    void Awake()
    {
        animator = GetComponent<Animator>();
        if (!movement) movement = GetComponentInParent<LakeFirstPerson>();
        animator.applyRootMotion = false;
    }
    void Update()
    {
        if (!movement) return;
        float dt = Time.deltaTime;
        float speed = movement.HorizontalSpeed;
        Vector2 measured = new Vector2(movement.ActualLocalVelocity.x, movement.ActualLocalVelocity.z);
        if (speed > .035f) direction = measured.normalized;
        float motion = Mathf.Clamp01(speed / .32f);
        RunBlend = Mathf.MoveTowards(RunBlend, movement.IsRunning ? Mathf.InverseLerp(movement.walkSpeed, movement.runSpeed, speed) : 0f, dt * 6f);
        float crouch = movement.CrouchAmount;
        float reference = Mathf.Lerp(Mathf.Lerp(walkReference, runReference, RunBlend), crouchReference, crouch);
        PlaybackRate = speed > .015f ? Mathf.Clamp(speed / Mathf.Max(.05f, reference * motion), .05f, 2.5f) : 1f;
        animator.SetFloat("MoveX", direction.x * motion, movement.IsRunning ? .02f : .06f, dt);
        animator.SetFloat("MoveZ", direction.y * motion, movement.IsRunning ? .02f : .06f, dt);
        animator.SetFloat("Speed", speed);
        animator.SetFloat("Crouch", crouch);
        animator.SetFloat("Run", RunBlend);
        animator.SetFloat("Playback", PlaybackRate);
        animator.SetBool("Grounded", movement.IsGrounded);
        animator.SetFloat("VerticalSpeed", movement.VerticalSpeed);
    }
}
