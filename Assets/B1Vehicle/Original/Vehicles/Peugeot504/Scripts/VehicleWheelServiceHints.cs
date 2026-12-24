using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Nearby, depth-tested service guidance. Interaction remains owned by the existing E dispatcher.</summary>
    [ExecuteAlways]
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(900)]
    public sealed class VehicleWheelServiceHints : MonoBehaviour
    {
        public VehicleWheelService service;
        public Transform jackPreview;
        public Renderer[] jackPreviewRenderers;
        public float jackPreviewContactHeight = .2892476f;
        public Transform wheelMarker;
        public Renderer[] wheelSegments = new Renderer[4];
        public Transform wheelPreview;
        public Renderer[] wheelPreviewRenderers;
        public Renderer[] boltMarkers = new Renderer[4];

        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        static readonly int EmissionColor = Shader.PropertyToID("_EmissionColor");
        static readonly Color Cyan = new Color(.38f, .67f, .72f, 1f);
        static readonly Color PlacementGrey = new Color(.64f, .66f, .68f, 1f);
        static readonly Color Amber = new Color(.78f, .61f, .35f, 1f);
        static readonly Color Green = new Color(.42f, .70f, .49f, 1f);
        readonly System.Collections.Generic.Dictionary<Renderer, MaterialPropertyBlock> originalBoltBlocks = new System.Collections.Generic.Dictionary<Renderer, MaterialPropertyBlock>();
        Renderer[][] boltSurfaces;
        // Sendero presentation: tint the actual fastener surfaces rather than the ring quarters.
        void TintBolt(int index, Color tint, float amount)
        {
            if (boltSurfaces == null)
            {
                boltSurfaces = new Renderer[service.boltVisuals.Length][];
                for (int i = 0; i < boltSurfaces.Length; i++) boltSurfaces[i] = service.boltVisuals[i] ? service.boltVisuals[i].GetComponentsInChildren<Renderer>(true) : new Renderer[0];
            }
            if (index < 0 || index >= boltSurfaces.Length) return;
            foreach (var renderer in boltSurfaces[index])
            {
                if (!renderer || !renderer.gameObject.activeInHierarchy) continue;
                renderer.enabled = true;
                if (!originalBoltBlocks.TryGetValue(renderer, out var original)) { original = new MaterialPropertyBlock(); renderer.GetPropertyBlock(original); originalBoltBlocks.Add(renderer, original); }
                if (colorBlock == null) colorBlock = new MaterialPropertyBlock();
                renderer.GetPropertyBlock(colorBlock);
                Color albedo = renderer.sharedMaterial && renderer.sharedMaterial.HasProperty("_Color") ? renderer.sharedMaterial.GetColor("_Color") : Color.gray;
                Color visible = Color.Lerp(albedo, tint, .55f);
                colorBlock.SetColor("_Color", visible); colorBlock.SetColor(BaseColor, visible);
                colorBlock.SetColor(EmissionColor, tint * amount);
                renderer.SetPropertyBlock(colorBlock);
            }
        }
        readonly RaycastHit[] hits = new RaycastHit[96];
        readonly Vector3[] segmentDirections = new Vector3[4];
        readonly Vector3[] boltDirections = new Vector3[4];
        readonly int[] segmentBolts = { 0, 3, 2, 1 };
        MaterialPropertyBlock colorBlock;
        LakeFirstPerson movement;
        PlayerObjectInteraction player;
        float nextPlayerSearch;

        void OnEnable() { HideAll(); }
        void OnDisable() { HideAll(); }

        void LateUpdate()
        {
            HideAll();
            if (!Application.isPlaying || !service || !service.isActiveAndEnabled || !service.requireToolWorkflow)
                return;
            var vehicle = service.vehicle;
            if (!vehicle || !vehicle.frontRightVisual || vehicle.SpeedKph > .35f
                || (vehicle.occupantSystem && vehicle.occupantSystem.LocalPlayerSeated)) return;
            ResolvePlayer();
            if (!player || player.VehiclePocketed) return;
            Camera view = vehicle.occupantSystem && vehicle.occupantSystem.interactionCamera
                ? vehicle.occupantSystem.interactionCamera : player.view ? player.view : movement ? movement.eyes : null;
            if (!view) return;

            var heldTool = player.HeldObject ? player.HeldObject.GetComponent<VehicleWheelTool>() : null;
            float pulse = .85f + .15f * Mathf.Sin(Time.unscaledTime * 3.2f);
            ShowEmptyToolSlot(service.jackDock, heldTool, view, pulse);
            ShowEmptyToolSlot(service.wrenchDock, heldTool, view, pulse);
            ShowEmptyToolSlot(service.wrenchRest, heldTool, view, pulse);

            var heldWheel = player.HeldObject ? player.HeldObject.GetComponent<VehicleWheelItem>() : null;
            ShowEmptyWheelSlot(service.wheelRest, heldWheel, view, pulse);
            ShowEmptyWheelSlot(service.rearWheelRest, heldWheel, view, pulse);
            ShowEmptyWheelSlot(service.spareSocket, heldWheel, view, pulse);

            Vector3 wheelPosition = vehicle.frontRightVisual.position;
            Vector3 fromWheel = view.transform.position - wheelPosition;
            if (fromWheel.sqrMagnitude > 3.5f * 3.5f
                || Vector3.Dot(fromWheel, vehicle.transform.right) < -.07f) return;
            bool placingJack = heldTool && heldTool.kind == VehicleWheelTool.ToolKind.Jack
                && !service.JackDeployed && service.CanPlaceJack;

            if (wheelPreview && service.MissingRoadWheel && heldWheel && !service.FastenerBusy
                && service.roadSocket.CanAcceptWheel(heldWheel))
            {
                Vector3 position = service.roadSocket && service.roadSocket.mountPoint
                    ? service.roadSocket.mountPoint.position : wheelPosition;
                wheelPreview.SetPositionAndRotation(position, vehicle.transform.rotation);
                SetWorldScale(wheelPreview, Vector3.one);
                if (ClearSight(view, position + vehicle.transform.right * .13f, false))
                    Show(wheelPreviewRenderers, PlacementGrey, pulse, .40f);
            }

            if (placingJack && jackPreview
                && service.TryGetJackPlacementPose(out Vector3 foot, out Quaternion rotation, out float height))
            {
                jackPreview.SetPositionAndRotation(foot, rotation);
                SetWorldScale(jackPreview, Vector3.one * (height / Mathf.Max(.01f, jackPreviewContactHeight)));
                Vector3 center = foot + rotation * Vector3.up * (height * .5f);
                if (ClearSight(view, center, true))
                {
                    bool focused = ViewDot(view, center) > .94f;
                    Show(jackPreviewRenderers, PlacementGrey, pulse * (focused ? 1.15f : .90f), .40f);
                }
            }

            // Placement uses only the real grey model; the coloured quarters belong to fasteners.
            // Placing the jack applies the handbrake. Its guide must already be
            // visible before that first placement, including after driving away.
            if (!vehicle.handbrakeEngaged) return;
            if (service.MissingRoadWheel || heldWheel || service.JackMotionBusy) return;
            bool punctured = service.roadSocket && service.roadSocket.InstalledWheel
                && service.roadSocket.InstalledWheel.punctured;
            if (!wheelMarker || placingJack || (!punctured && !service.CapRemoved && !service.JackDeployed
                && !service.FastenerBusy)) return;
            Transform hardwareFrame = service.boltTargets != null && service.boltTargets.Length > 0
                && service.boltTargets[0] ? service.boltTargets[0].transform.parent : null;
            Vector3 outside = hardwareFrame ? hardwareFrame.right : vehicle.transform.right;
            if (Vector3.Dot(outside, vehicle.transform.right) < 0f) outside = -outside;
            Vector3 markerPosition = wheelPosition + outside * .123f;
            wheelMarker.SetPositionAndRotation(markerPosition,
                hardwareFrame ? hardwareFrame.rotation : vehicle.transform.rotation);
            SetWorldScale(wheelMarker, Vector3.one);
            if ((view.transform.position - markerPosition).sqrMagnitude > 2.6f * 2.6f
                || ViewDot(view, markerPosition) < .68f) return; // Actual bolt surfaces already use normal depth testing; the hub must not suppress its own bolts.

            bool wheelPresent = service.roadSocket && service.roadSocket.InstalledWheel;
            bool showProgress = service.CapRemoved && wheelPresent;
            float brightness = pulse * (ViewDot(view, markerPosition) > .94f ? 1.15f : .90f);
            for (int i = 0; wheelSegments != null && i < wheelSegments.Length; i++)
            {
                Color color = Cyan;
                if (showProgress && i < 4)
                {
                    bool secured = (service.SecuredBoltMask & (1 << BoltIndexForSegment(i))) != 0;
                    bool complete = service.Reinstalling ? secured : !secured;
                    color = complete ? Green : Amber;
                }
                int bolt = BoltIndexForSegment(i);
                float glow = service.FastenerBusy && service.ActiveBoltIndex == bolt ? .9f : service.FocusedBoltIndex == bolt ? .75f : .5f;
                TintBolt(bolt, color, glow);
            }
        }

        /// <summary>Matches each visible ring quarter to its actual bolt, including wheel rotation.</summary>
        public int BoltIndexForSegment(int segmentIndex)
        {
            if (segmentIndex < 0 || segmentIndex >= 4) return -1;
            if (!wheelMarker || !service || wheelSegments == null || wheelSegments.Length < 4
                || service.boltTargets == null || service.boltTargets.Length < 4)
                return segmentBolts[segmentIndex];

            Vector3 center = wheelMarker.position;
            Vector3 normal = wheelMarker.right;
            for (int i = 0; i < 4; i++)
            {
                if (!wheelSegments[i] || !service.boltTargets[i]) return segmentBolts[segmentIndex];
                var meshFilter = wheelSegments[i].GetComponent<MeshFilter>();
                Vector3 arcCenter = meshFilter && meshFilter.sharedMesh
                    ? meshFilter.transform.TransformPoint(meshFilter.sharedMesh.bounds.center)
                    : wheelSegments[i].bounds.center;
                segmentDirections[i] = Vector3.ProjectOnPlane(arcCenter - center, normal).normalized;
                boltDirections[i] = Vector3.ProjectOnPlane(
                    service.boltTargets[i].transform.position - center, normal).normalized;
            }

            // Four unique assignments avoid two quarters claiming the same bolt at a boundary.
            float best = float.NegativeInfinity;
            for (int a = 0; a < 4; a++)
            for (int b = 0; b < 4; b++)
            {
                if (b == a) continue;
                for (int c = 0; c < 4; c++)
                {
                    if (c == a || c == b) continue;
                    int d = 6 - a - b - c;
                    float score = Vector3.Dot(segmentDirections[0], boltDirections[a])
                        + Vector3.Dot(segmentDirections[1], boltDirections[b])
                        + Vector3.Dot(segmentDirections[2], boltDirections[c])
                        + Vector3.Dot(segmentDirections[3], boltDirections[d]);
                    if (score <= best) continue;
                    best = score;
                    segmentBolts[0] = a; segmentBolts[1] = b;
                    segmentBolts[2] = c; segmentBolts[3] = d;
                }
            }
            return segmentBolts[segmentIndex];
        }

        void ShowEmptyWheelSlot(VehicleWheelSocket socket, VehicleWheelItem held, Camera view, float pulse)
        {
            if (!socket || !socket.isActiveAndEnabled || !held || !socket.mountPoint
                || !socket.CanAcceptWheel(held) || service.FastenerBusy) return;
            Vector3 at = socket.mountPoint.position;
            if ((view.transform.position - at).sqrMagnitude <= 3.5f * 3.5f
                && ClearSight(view, at, false)) Show(socket.emptySlotRenderers, PlacementGrey, pulse, .40f);
        }

        void ShowEmptyToolSlot(VehicleWheelToolDock dock, VehicleWheelTool heldTool, Camera view, float pulse)
        {
            if (!dock || !dock.isActiveAndEnabled || !dock.mountPoint || dock.InstalledTool
                || !dock.ReadyForPlacement || !heldTool || heldTool.kind != dock.kind
                || service.FastenerBusy) return;
            Vector3 position = dock.mountPoint.position;
            if ((view.transform.position - position).sqrMagnitude > 3f * 3f
                || !ClearSight(view, position, false)) return;
            Show(dock.emptySlotRenderers, PlacementGrey, pulse, .40f);
        }

        void ResolvePlayer()
        {
            if (movement && player) return;
            if (Time.unscaledTime < nextPlayerSearch) return;
            nextPlayerSearch = Time.unscaledTime + 1f;
            movement = Object.FindObjectOfType<LakeFirstPerson>();
            if (movement) player = movement.GetComponent<PlayerObjectInteraction>();
        }

        bool ClearSight(Camera view, Vector3 target, bool previewUnderBody)
        {
            Vector3 delta = target - view.transform.position;
            float distance = delta.magnitude;
            if (distance < .001f) return true;
            int count = Physics.RaycastNonAlloc(view.transform.position, delta / distance, hits,
                distance, player.interactionMask, QueryTriggerInteraction.Ignore);
            if (count == hits.Length) return false;
            for (int i = 0; i < count; i++)
            {
                Collider shape = hits[i].collider;
                if (!shape || shape.isTrigger || shape == service.coarseVehicleHull) continue;
                if (movement && shape.transform.IsChildOf(movement.transform)) continue;
                if (shape.transform.IsChildOf(player.transform)) continue;
                if (player.HeldObject && shape.transform.IsChildOf(player.HeldObject.transform)) continue;
                if (previewUnderBody && shape.transform.IsChildOf(service.vehicle.transform)) continue;
                if (hits[i].distance < distance - .015f) return false;
            }
            return true;
        }

        static float ViewDot(Camera view, Vector3 position)
        {
            Vector3 toTarget = position - view.transform.position;
            return toTarget.sqrMagnitude > .000001f
                ? Vector3.Dot(view.transform.forward, toTarget.normalized) : 1f;
        }

        static void SetWorldScale(Transform ownedVisual, Vector3 scale)
        {
            Vector3 parentScale = ownedVisual.parent ? ownedVisual.parent.lossyScale : Vector3.one;
            ownedVisual.localScale = new Vector3(scale.x / Mathf.Max(.001f, Mathf.Abs(parentScale.x)),
                scale.y / Mathf.Max(.001f, Mathf.Abs(parentScale.y)),
                scale.z / Mathf.Max(.001f, Mathf.Abs(parentScale.z)));
        }

        void Show(Renderer[] renderers, Color color, float brightness, float alpha)
        {
            if (renderers == null) return;
            foreach (Renderer renderer in renderers) Show(renderer, color, brightness, alpha);
        }

        void Show(Renderer renderer, Color color, float brightness, float alpha)
        {
            if (!renderer) return;
            if (colorBlock == null) colorBlock = new MaterialPropertyBlock();
            colorBlock.Clear();
            Color tinted = color * brightness;
            tinted.a = alpha;
            colorBlock.SetColor(BaseColor, tinted);
            colorBlock.SetColor(EmissionColor, color * (.35f * brightness));
            renderer.SetPropertyBlock(colorBlock);
            renderer.enabled = true;
        }

        void HideAll()
        {
            foreach (var entry in originalBoltBlocks) if (entry.Key) entry.Key.SetPropertyBlock(entry.Value);
            Hide(jackPreviewRenderers);
            Hide(wheelSegments);
            Hide(wheelPreviewRenderers);
            Hide(boltMarkers);
            if (service)
            {
                if (service.jackDock) Hide(service.jackDock.emptySlotRenderers);
                if (service.wrenchDock) Hide(service.wrenchDock.emptySlotRenderers);
                if (service.wrenchRest) Hide(service.wrenchRest.emptySlotRenderers);
                if (service.wheelRest) Hide(service.wheelRest.emptySlotRenderers);
                if (service.rearWheelRest) Hide(service.rearWheelRest.emptySlotRenderers);
                if (service.spareSocket) Hide(service.spareSocket.emptySlotRenderers);
            }
        }

        static void Hide(Renderer[] renderers)
        {
            if (renderers == null) return;
            foreach (Renderer renderer in renderers) if (renderer) renderer.enabled = false;
        }
    }
}
