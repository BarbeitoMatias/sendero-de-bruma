using UnityEngine;

namespace HorrorGame.Vehicles
{
    public sealed partial class Peugeot504DriverPose
    {
        [Header("Wheel wrist comfort")]
        public bool useNaturalWheelGrip;
        [Range(0f, 60f)] public float minimumWheelElbowFlexion = 35f;

        Quaternion WheelSeedFrame(Contact grip)
        {
            Vector3 normal = Vector3.Cross(grip.parent.TransformVector(Vector3.right),
                grip.parent.TransformVector(Vector3.up)).normalized;
            Vector3 inward = -grip.parent.TransformVector(new Vector3(grip.point.x, grip.point.y, 0f)).normalized;
            return Quaternion.LookRotation(-normal, inward);
        }

        // Predict the elbow without changing bones or reading the previous solved pose.
        // Rotation about the tube keeps the palm close while allowing a straight wrist.
        Quaternion FitWheelComfort(bool left, Vector3 contact, Quaternion seed, Vector3 shoulder)
        {
            Limb arm = left ? leftArm : rightArm;
            if (arm == null || !arm.upper || !arm.lower || !arm.end) return seed;
            Contact grip = left ? leftWheel : rightWheel;
            Vector3 tangent = grip.parent.TransformVector(new Vector3(-grip.point.y, grip.point.x, 0f)).normalized;
            Vector3 forward = seed * Vector3.forward;
            Vector3 inward = seed * Vector3.up;
            Vector3 pole = transform.TransformDirection(left
                ? new Vector3(-.45f, -.65f, -.1f) : new Vector3(.5f, -.65f, -.1f));
            float a = Vector3.Distance(arm.upper.position, arm.lower.position);
            float b = Vector3.Distance(arm.lower.position, arm.end.position);
            Vector3 marker = Vector3.Scale(left ? leftRimContact : rightRimContact, arm.end.lossyScale);
            Quaternion frame = seed;
            for (int pass = 0; pass < 6; pass++)
            {
                Vector3 wrist = contact - (frame * arm.frameToBone) * marker;
                Vector3 delta = wrist - shoulder;
                if (delta.sqrMagnitude < .000001f) return seed;
                Vector3 direction = delta.normalized;
                float distance = Mathf.Clamp(delta.magnitude, Mathf.Abs(a - b) + .002f, a + b - .003f);
                Vector3 bend = Vector3.ProjectOnPlane(pole, direction);
                if (bend.sqrMagnitude < .000001f) bend = Vector3.ProjectOnPlane(-transform.up, direction);
                if (bend.sqrMagnitude < .000001f) return seed;
                float along = (a * a - b * b + distance * distance) / (2f * distance);
                Vector3 elbow = shoulder + direction * along
                    + bend.normalized * Mathf.Sqrt(Mathf.Max(0f, a * a - along * along));
                Vector3 forearm = shoulder + direction * distance - elbow;
                Vector3 fittedForward = Vector3.ProjectOnPlane(forearm, tangent);
                if (fittedForward.sqrMagnitude < .000001f) return seed;
                fittedForward.Normalize();
                fittedForward = Vector3.RotateTowards(forearm.normalized, fittedForward, 20f * Mathf.Deg2Rad, 0f);
                Vector3 palm = Vector3.ProjectOnPlane(inward, fittedForward).normalized;
                if (Vector3.Dot(palm, inward) < 0f) palm = -palm;
                frame = Quaternion.Slerp(frame, Quaternion.LookRotation(fittedForward, palm), .65f);
            }
            return frame;
        }
    }
}

