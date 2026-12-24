using UnityEngine;

/// <summary>View travel and the separate downward limit for the visible head.</summary>
public static class CharacterLookLimits
{
    public const float WalkingHeadDown = 60f;
    public static float WalkingPitch(float pitch) => Mathf.Clamp(pitch, -55f, 80f);

    static float Diagonal(float yaw, float horizontal)
    {
        float side = horizontal > .001f ? Mathf.Clamp01(Mathf.Abs(yaw) / horizontal) : 0f;
        return Mathf.Sqrt(Mathf.Max(0f, 1f - .60f * side * side));
    }

    public static float SeatedHeadDown(Vector3 localViewDirection, float yawLimit, float pitchLimit)
    {
        float yaw = Mathf.Atan2(localViewDirection.x, localViewDirection.z) * Mathf.Rad2Deg;
        return Mathf.Min(Mathf.Abs(pitchLimit), 44f) * Diagonal(yaw, Mathf.Min(Mathf.Abs(yawLimit), 95f));
    }

    public static void Seated(ref float yaw, ref float pitch, float yawLimit, float pitchLimit)
    {
        float horizontal = Mathf.Min(Mathf.Abs(yawLimit), 95f);
        yaw = Mathf.Clamp(yaw, -horizontal, horizontal);
        // Less vertical travel while turned: avoid combining full neck twist
        // and full bend at the old rectangular corners of the look range.
        float diagonal = Diagonal(yaw, horizontal);
        float up = Mathf.Min(Mathf.Abs(pitchLimit), 40f) * diagonal;
        float down = Mathf.Min(Mathf.Abs(pitchLimit), 65f);
        pitch = Mathf.Clamp(pitch, -up, down);
    }
}
