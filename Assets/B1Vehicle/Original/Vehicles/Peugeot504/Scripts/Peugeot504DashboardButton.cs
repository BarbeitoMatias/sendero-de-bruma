using UnityEngine;

namespace HorrorGame.Vehicles
{
    public enum Peugeot504DashboardButtonKind
    {
        Engine,
        Headlights
    }

    [DisallowMultipleComponent]
    public sealed class Peugeot504DashboardButton : MonoBehaviour
    {
        public Peugeot504DashboardButtonKind kind;
        public Peugeot504DashboardControls owner;
        public Transform animatedPart;
        public Quaternion restRotation = Quaternion.identity;
        public Vector3 rotationAxis = Vector3.forward;

        Transform calibratedPart;
        float displayedAngle;
        float angularVelocity;

        public float DisplayedAngle => displayedAngle;

        void Awake() => Calibrate();
        void OnEnable() => Calibrate();

        void Calibrate()
        {
            if (!owner) owner = GetComponentInParent<Peugeot504DashboardControls>();
            if (!animatedPart || calibratedPart == animatedPart) return;
            calibratedPart = animatedPart;
            displayedAngle = owner ? owner.GetVisualAngle(kind) : 0f;
            angularVelocity = 0f;
            ApplyRotation();
        }

        void LateUpdate()
        {
            Calibrate();
            if (!animatedPart || !owner) return;

            // A gear change can delay the reaching hand. Keep the key at its
            // previous position until the real pinch has arrived at the bow.
            if (kind == Peugeot504DashboardButtonKind.Engine && !owner.CanMoveIgnitionVisual())
            {
                angularVelocity = 0f;
                return;
            }

            displayedAngle = Mathf.SmoothDampAngle(
                displayedAngle,
                owner.GetVisualAngle(kind),
                ref angularVelocity,
                .15f,
                Mathf.Infinity,
                Time.unscaledDeltaTime);
            ApplyRotation();
        }

        void ApplyRotation()
        {
            if (!animatedPart) return;
            Vector3 axis = rotationAxis.sqrMagnitude > .0001f
                ? rotationAxis.normalized
                : Vector3.forward;
            animatedPart.localRotation = restRotation
                * Quaternion.AngleAxis(displayedAngle, axis);
        }
    }
}
