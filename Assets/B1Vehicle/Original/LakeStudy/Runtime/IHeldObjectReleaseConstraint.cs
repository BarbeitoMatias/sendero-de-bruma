using UnityEngine;

/// <summary>
/// Optional release request evaluated from the unconstrained carry destination.
/// The carry owner performs the release after its constraint pass, never inside it.
/// </summary>
public interface IHeldObjectReleaseConstraint
{
    bool ReleaseRequested { get; }
    void EvaluateRequestedHeldPose(Vector3 position, Quaternion rotation, Vector3 ownerDisplacement);
}
