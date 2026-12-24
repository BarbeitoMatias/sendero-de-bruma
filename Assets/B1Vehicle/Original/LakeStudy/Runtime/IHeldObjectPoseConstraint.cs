using UnityEngine;

/// <summary>Optional physical limits applied by the existing carry owner before publishing its pose.</summary>
public interface IHeldObjectPoseConstraint
{
    void ConstrainHeldPose(ref Vector3 position, ref Quaternion rotation);
}
