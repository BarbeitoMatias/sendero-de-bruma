using UnityEngine;

namespace HorrorGame.Vehicles
{
    [DefaultExecutionOrder(-150)]
    [DisallowMultipleComponent]
    public sealed class Peugeot504HoodController : MonoBehaviour
    {
        public Transform hoodPivot;
        public BoxCollider panelCollider;
        public Vector3 localOpenAxis = Vector3.right;
        public float openAngleDeg = -65f;
        [Min(1f)] public float angularSpeedDegPerSec = 150f;
        [Min(.5f)] public float interactionDistance = 2.2f;
        [Range(0f, .08f)] public float safetyMargin = .035f;

        Quaternion closedLocalRotation;
        float currentOpen, targetOpen;
        bool initialized;
        public bool IsOpen => currentOpen > .85f;
        public bool IsClosed => currentOpen < .05f;
        public float OpenAmount => currentOpen;
        public bool WantsOpen => targetOpen > .5f;
        public bool IsBlocked { get; private set; }

        void Awake() => Initialize();
        void OnEnable() => Initialize();
        public void Initialize()
        {
            if (initialized || !hoodPivot) return;
            closedLocalRotation = hoodPivot.localRotation;
            if (!panelCollider) panelCollider = hoodPivot.GetComponentInChildren<BoxCollider>();
            initialized = true;
        }
        Quaternion RotationFor(float amount)
            => closedLocalRotation * Quaternion.AngleAxis(openAngleDeg * Mathf.Clamp01(amount),
                localOpenAxis.sqrMagnitude > .0001f ? localOpenAxis.normalized : Vector3.right);

        void Update()
        {
            Initialize();
            if (!initialized) return;
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            float next = Mathf.MoveTowards(currentOpen, targetOpen,
                angularSpeedDegPerSec / Mathf.Max(1f, Mathf.Abs(openAngleDeg)) * Time.deltaTime);
            float start = currentOpen;
            int steps = Mathf.Max(1, Mathf.CeilToInt(Mathf.Abs(next - start) * Mathf.Abs(openAngleDeg)));
            IsBlocked = false;
            for (int i = 1; i <= steps && !Mathf.Approximately(currentOpen, next); i++)
            {
                float candidate = Mathf.Lerp(start, next, (float)i / steps);
                if (WouldHitObstacle(candidate)) { IsBlocked = true; break; }
                currentOpen = candidate;
            }
            hoodPivot.localRotation = RotationFor(currentOpen);
        }

        public bool Toggle() => SetOpen(!WantsOpen);
        public void ApplyOnlineState(float amount, bool wantsOpen)
        {
            Initialize();
            currentOpen = Mathf.Clamp01(amount);
            targetOpen = wantsOpen ? 1f : 0f;
            if (hoodPivot) hoodPivot.localRotation = RotationFor(currentOpen);
        }
        public bool SetOpen(bool open)
        {
            Initialize();
            if (!initialized) return false;
            targetOpen = open ? 1f : 0f;
            return true;
        }
        public void SetOpenImmediate(bool open)
        {
            Initialize();
            if (!initialized) return;
            currentOpen = targetOpen = open ? 1f : 0f;
            IsBlocked = false;
            hoodPivot.localRotation = RotationFor(currentOpen);
            Physics.SyncTransforms();
        }

        public float InteractionDistanceFrom(Vector3 position)
        {
            if (!hoodPivot) return float.PositiveInfinity;
            Vector3 target = hoodPivot.position;
            if (panelCollider && panelCollider.enabled)
            {
                // Query the moving panel; the hinge must not shorten usable reach.
                position.y = panelCollider.bounds.center.y;
                target = panelCollider.ClosestPoint(position);
            }
            position.y = target.y = 0f;
            return Vector3.Distance(position, target);
        }

        bool WouldHitObstacle(float amount)
        {
            if (!panelCollider || !panelCollider.enabled) return false;
            Matrix4x4 parent = hoodPivot.parent ? hoodPivot.parent.localToWorldMatrix : Matrix4x4.identity;
            Matrix4x4 panelFromPivot = hoodPivot.worldToLocalMatrix * panelCollider.transform.localToWorldMatrix;
            Matrix4x4 proposed = parent * Matrix4x4.TRS(hoodPivot.localPosition,
                RotationFor(amount), hoodPivot.localScale) * panelFromPivot;
            Vector3 center = proposed.MultiplyPoint3x4(panelCollider.center);
            Quaternion rotation = proposed.rotation;
            Quaternion inverse = Quaternion.Inverse(rotation);
            Vector3 size = panelCollider.size * .5f;
            Vector3 x = inverse * proposed.MultiplyVector(Vector3.right * size.x);
            Vector3 y = inverse * proposed.MultiplyVector(Vector3.up * size.y);
            Vector3 z = inverse * proposed.MultiplyVector(Vector3.forward * size.z);
            Vector3 half = new Vector3(Mathf.Abs(x.x) + Mathf.Abs(y.x) + Mathf.Abs(z.x),
                Mathf.Abs(x.y) + Mathf.Abs(y.y) + Mathf.Abs(z.y),
                Mathf.Abs(x.z) + Mathf.Abs(y.z) + Mathf.Abs(z.z)) + Vector3.one * safetyMargin;
            foreach (Collider hit in Physics.OverlapBox(center, half, rotation, ~0, QueryTriggerInteraction.Ignore))
            {
                if (!hit || hit == panelCollider) continue;
                // A seated player's collider is disabled; every active character
                // remains an obstacle even if temporarily parented to the car.
                if (hit.GetComponentInParent<CharacterController>() || hit.GetComponentInParent<LakeFirstPerson>()) return true;
                if (hit.transform.IsChildOf(transform.root)) continue;
                if (Physics.GetIgnoreLayerCollision(panelCollider.gameObject.layer, hit.gameObject.layer)
                    || Physics.GetIgnoreCollision(panelCollider, hit)) continue;
                return true;
            }
            return false;
        }
    }
}

