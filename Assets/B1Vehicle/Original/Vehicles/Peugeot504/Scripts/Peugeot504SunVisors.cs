using System;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    [ExecuteAlways, DisallowMultipleComponent, DefaultExecutionOrder(-100)]
    public sealed class Peugeot504SunVisors : MonoBehaviour
    {
        [Serializable]
        public sealed class Panel
        {
            public Transform pivot;
            public Collider target;
            public Quaternion restRotation = Quaternion.identity;
            public Vector3 hingeAxis = Vector3.right;
            public float loweredAngle = -95f;
            public bool lowered;
            [NonSerialized] internal float progress;
        }

        public Peugeot504OccupantSystem occupants;
        public Panel[] panels = new Panel[0];
        [Min(.1f)] public float transitionSeconds = .42f;
        [Min(.1f)] public float reach = 1.4f;
        readonly RaycastHit[] hits = new RaycastHit[40];
        Peugeot504DriverPose driver;
        Transform handTarget;
        Panel activePanel;
        int activeSeat = -1;
        float phaseTime, reachTime;
        int phase;
        bool originalLowered;
        Vector3 edgePoint;
        Vector3 gripForwardLocal = Vector3.forward;
        public bool IsAnimating => activePanel != null;
        public float OnlineProgress(int index) => panels != null && index >= 0 && index < panels.Length && panels[index] != null ? panels[index].progress : 0f;
        public void ApplyOnlinePanel(int index, bool lowered, float progress)
        {
            if (panels == null || index < 0 || index >= panels.Length || panels[index] == null) return;
            panels[index].lowered = lowered;
            panels[index].progress = Mathf.Clamp01(progress);
            Apply(panels[index]);
        }
        public float HandContactError => !driver ? 0f : driver.ExternalHandIsLeft
            ? driver.LeftHandContactError : driver.RightHandContactError;
        internal bool TryGripPanel(Transform target, out Transform pivot, out Bounds bounds)
        {
            pivot = null; bounds = default;
            if (!activePanel?.pivot || target != handTarget || !driver || driver.ExternalHandWeight < .8f) return false;
            pivot = activePanel.pivot;
            bounds = pivot.GetComponent<MeshFilter>().sharedMesh.bounds;
            return true;
        }

        void OnEnable()
        {
            if (!occupants) occupants = GetComponent<Peugeot504OccupantSystem>();
            driver = GetComponent<Peugeot504DriverPose>();
            foreach (var panel in panels)
                if (panel != null) { panel.progress = panel.lowered ? 1f : 0f; Apply(panel); }
        }

        void Update()
        {

            if (Application.isPlaying && activePanel != null) UpdateGesture();
            foreach (var panel in panels)
            {
                if (panel == null || !panel.pivot) continue;
                if (Application.isPlaying && panel == activePanel) continue;
                float target = panel.lowered ? 1f : 0f;
                panel.progress = Application.isPlaying
                    ? Mathf.MoveTowards(panel.progress, target, Time.deltaTime / Mathf.Max(.1f, transitionSeconds))
                    : target;
                Apply(panel);
            }
        }

        void OnDisable() => CancelGesture();

        void OnDestroy()
        {
            if (handTarget) Destroy(handTarget.gameObject);
        }

        void CancelGesture()
        {
            if (driver && driver.ExternalHandTarget == handTarget)
            {
                driver.ExternalHandTarget = null;
                driver.ExternalHandWeight = driver.ExternalFingerWeight = 0f;
            }
            activePanel = null;
            activeSeat = -1;
            phaseTime = reachTime = 0f;
        }

        void UpdateGesture()
        {
            if (!occupants || !driver || !driver.Active || occupants.HasPendingInteraction
                || occupants.LocalSeatIndex != activeSeat || Peugeot504OpeningGesture.IsBusy(occupants))
            {
                CancelGesture();
                return;
            }
            phaseTime += Time.deltaTime;
            if (phase == 0)
            {
                reachTime += Time.deltaTime;
                driver.ExternalHandWeight = Mathf.SmoothStep(0f, 1f, phaseTime / .4f);
                if (phaseTime >= .4f && HandContactError < .035f)
                {
                    phase = 1;
                    phaseTime = 0f;
                }
                else if (reachTime > 2f)
                {
                    activePanel.lowered = originalLowered;
                    CancelGesture();
                    return;
                }
            }
            else if (phase == 1)
            {
                float goal = activePanel.lowered ? 1f : 0f;
                // Move the panel only after the existing hand solver acquires it.
                if (HandContactError < .045f)
                    activePanel.progress = Mathf.MoveTowards(activePanel.progress, goal,
                        Time.deltaTime / Mathf.Max(.1f, transitionSeconds));
                if (Mathf.Approximately(activePanel.progress, goal)) { phase = 2; phaseTime = 0f; }
                else if (phaseTime > 3f) { activePanel.lowered = originalLowered; CancelGesture(); return; }
            }
            else
            {
                driver.ExternalHandWeight = 1f - Mathf.SmoothStep(0f, 1f, phaseTime / .4f);
                if (phaseTime >= .4f) { CancelGesture(); return; }
            }
            Apply(activePanel);
            handTarget.position = activePanel.pivot.TransformPoint(edgePoint);
            handTarget.rotation = activePanel.pivot.rotation * Quaternion.LookRotation(gripForwardLocal, Vector3.up);
            driver.ExternalFingerWeight = Mathf.SmoothStep(0f, 1f,
                Mathf.InverseLerp(.65f, 1f, driver.ExternalHandWeight));
        }

        static void Apply(Panel panel)
        {
            if (!panel.pivot) return;
            Vector3 axis = panel.hingeAxis.sqrMagnitude > .000001f ? panel.hingeAxis.normalized : Vector3.right;
            panel.pivot.localRotation = panel.restRotation
                * Quaternion.AngleAxis(panel.loweredAngle * Mathf.SmoothStep(0f, 1f, panel.progress), axis);
        }

        bool CanUse(Transform player)
        {
            if (!isActiveAndEnabled || IsAnimating || !occupants || !player || occupants.HasPendingInteraction
                || occupants.LocalSeatIndex < 0 || occupants.LocalSeatIndex > 1
                || Peugeot504OpeningGesture.IsBusy(occupants)
                || (occupants.manualWindows && occupants.manualWindows.IsWinding)) return false;
            if (!driver) driver = GetComponent<Peugeot504DriverPose>();
            if (driver && driver.Active && (!driver.CanWindWindow(occupants.LocalSeatIndex) || driver.WindowReachWeight > .001f)) return false; // Sendero has no humanoid arm rig.
            Transform seated = occupants.GetOccupant(occupants.LocalSeatIndex);
            return seated && (player == seated || player.IsChildOf(seated) || seated.IsChildOf(player));
        }

        Panel Aimed(Camera camera, Transform player)
        {
            if (!camera || !CanUse(player)) return null;
            Ray ray = new Ray(camera.transform.position, camera.transform.forward);
            Panel nearest = null;
            float distance = reach;
            foreach (var panel in panels)
            {
                if (panel == null || !panel.pivot || !panel.target || !panel.target.enabled
                    || !panel.target.gameObject.activeInHierarchy) continue;
                if (panel.target.Raycast(ray, out var hit, distance)) { nearest = panel; distance = hit.distance; }
            }
            if (nearest == null) return null;
            int count = Physics.RaycastNonAlloc(ray, hits, distance + .002f, Physics.AllLayers, QueryTriggerInteraction.Ignore);
            if (count >= hits.Length) return null;
            for (int i = 0; i < count; i++)
            {
                var shape = hits[i].collider;
                if (!shape || shape == nearest.target || shape.transform == player || shape.transform.IsChildOf(player)
                    || shape.transform == occupants.transform) continue;
                if (hits[i].distance < distance - .004f) return null;
            }
            return nearest;
        }

        public bool IsAimed(Camera camera, Transform player) => Aimed(camera, player) != null;
        public string GetPrompt(Camera camera, Transform player)
        {
            var panel = Aimed(camera, player);
            return panel == null ? string.Empty : panel.lowered ? "E  -  Subir parasol" : "E  -  Bajar parasol";
        }
        public bool TryInteract(Camera camera, Transform player)
        {
            var panel = Aimed(camera, player);
            if (panel == null) return false;
            // Retain the existing panel interpolation when no humanoid hand animation is present.
            if (!driver || !driver.Active) { panel.lowered = !panel.lowered; return true; }
            if (!handTarget)
            {
                handTarget = new GameObject("__VisorHandContact") { hideFlags = HideFlags.HideAndDontSave }.transform;
                handTarget.SetParent(transform, false);
            }
            var mesh = panel.pivot.GetComponent<MeshFilter>().sharedMesh;
            Bounds bounds = mesh.bounds;
            var seated = occupants.GetOccupant(occupants.LocalSeatIndex);
            var animator = seated ? seated.GetComponentInChildren<Animator>() : null;
            var shoulder = animator && animator.isHuman ? animator.GetBoneTransform(HumanBodyBones.LeftUpperArm) : null;
            if (!shoulder) return false;
            Vector3 shoulderLocal = panel.pivot.InverseTransformPoint(shoulder.position);
            // Acquire the nearest usable portion of the free edge, rather than
            // requiring a passenger to reach across to the centre of the panel.
            edgePoint = new Vector3(Mathf.Clamp(shoulderLocal.x, bounds.min.x + .025f, bounds.max.x - .025f),
                bounds.min.y - .014f, bounds.min.z - .025f);
            gripForwardLocal = Vector3.ProjectOnPlane(edgePoint - shoulderLocal, Vector3.up).normalized;
            if (gripForwardLocal.sqrMagnitude < .5f) gripForwardLocal = Vector3.forward;
            activePanel = panel;
            activeSeat = occupants.LocalSeatIndex;
            originalLowered = panel.lowered;
            panel.lowered = !panel.lowered;
            phase = 0;
            phaseTime = reachTime = 0f;
            handTarget.position = panel.pivot.TransformPoint(edgePoint);
            handTarget.rotation = panel.pivot.rotation * Quaternion.LookRotation(gripForwardLocal, Vector3.up);
            driver.ExternalHandTarget = handTarget;
            driver.ExternalHandIsLeft = true;
            driver.ExternalHandWeight = driver.ExternalFingerWeight = 0f;
            return true;
        }
    }
}

