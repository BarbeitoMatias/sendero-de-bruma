using System;
using System.Collections.Generic;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    [ExecuteAlways, DisallowMultipleComponent, DefaultExecutionOrder(950)]
    public sealed class Peugeot504ManualWindows : MonoBehaviour
    {
        [Serializable]
        public sealed class DoorWindow
        {
            public int seatIndex;
            public Transform crankPivot;
            public Collider crankTarget;
            public Transform glass;
            public Renderer glassRenderer;
            public Transform door;
            public Vector3 closedGlassLocalPosition;
            public Vector3 loweredLocalOffset;
            public Quaternion closedCrankLocalRotation = Quaternion.identity;
            public Vector3 crankAxis = Vector3.right;
            public float crankTurns = 5f;
            public float crankSign = 1f;
            public Vector3 sillLocalPoint;
            public Vector3 sillLocalNormal = Vector3.forward;
            public Vector4[] apertureLocalPlanes = new Vector4[0];
            [Range(0f, 1f)] public float opening;
            public bool useAuthoredKnob;
            public Vector3 authoredKnobLocalPoint;

            [NonSerialized] internal int nextDirection = 1;
            [NonSerialized] internal Mesh gripMesh;
            [NonSerialized] internal Vector3 knobLocalPoint;
            [NonSerialized] internal bool gripCached;
            [NonSerialized] internal Vector3[] knobTriangles;
        }

        public Peugeot504OccupantSystem occupants;
        public DoorWindow[] windows = new DoorWindow[4];
        [Min(.05f)] public float interactionDistance = 1.4f;
        [Min(.01f)] public float openingSpeed = .24f;

        readonly RaycastHit[] hits = new RaycastHit[64];
        const int MaximumAperturePlanes = 24;
        readonly Vector4[] apertureWorldPlanes = new Vector4[MaximumAperturePlanes];
        static readonly int ClipEnabled = Shader.PropertyToID("_WindowClipEnabled");
        static readonly int ClipPlane = Shader.PropertyToID("_WindowClipPlaneWS");
        static readonly int AperturePlaneCount = Shader.PropertyToID("_WindowAperturePlaneCount");
        static readonly int AperturePlanes = Shader.PropertyToID("_WindowAperturePlanesWS");
        MaterialPropertyBlock properties;
        DoorWindow activeWindow;
        int activeSeat = -1;
        int drivingDirection;
        int lastTravelFrame = -1;
        bool travelled;
        bool needsRelease;
        Vector3 windingViewDirection;
        Peugeot504DriverPose driverPose;
        struct OnlineWindHold
        {
            public Transform player;
            public int direction;
            public bool active, travelled, blocked;
        }
        readonly OnlineWindHold[] onlineHolds = new OnlineWindHold[4];

        public bool IsWinding => activeWindow != null;
        public int ActiveSeat => activeSeat;
        // Positive lowers the glass; negative raises it.
        public int DrivingDirection => drivingDirection;

        void Awake()
        {
            if (!occupants) occupants = GetComponent<Peugeot504OccupantSystem>();
            driverPose = GetComponent<Peugeot504DriverPose>();
        }

        void OnEnable() => ApplyWindowVisuals();

        void OnDisable()
        {
            StopWinding();
            Array.Clear(onlineHolds, 0, onlineHolds.Length);
        }

        DoorWindow WindowForSeat(int seat)
        {
            if (windows == null) return null;
            for (int i = 0; i < windows.Length; i++)
                if (windows[i] != null && windows[i].seatIndex == seat) return windows[i];
            return null;
        }

        bool CanUse(Transform player, out DoorWindow window)
        {
            window = null;
            if (!isActiveAndEnabled || !occupants || !player
                || occupants.HasPendingInteraction || Peugeot504OpeningGesture.IsBusy(occupants))
                return false;
            int seat = occupants.LocalSeatIndex;
            if (seat < 0 || seat > 3) return false;
            if (!driverPose) driverPose = GetComponent<Peugeot504DriverPose>();
            if (driverPose && driverPose.Active && !driverPose.CanWindWindow(seat)) return false; // No humanoid in Sendero: retain the original crank/glass mechanism without a hand IK requirement.
            Transform occupant = occupants.GetOccupant(seat);
            if (!occupant || !(player == occupant || player.IsChildOf(occupant) || occupant.IsChildOf(player)))
                return false;
            window = WindowForSeat(seat);
            var door = seat >= 0 ? occupants.DoorForQA(seat) : null;
            return window != null && door && door.OpenAmount < .001f && !door.WantsOpen
                && window.glass && window.crankPivot && window.crankTarget
                && window.crankTarget.enabled && window.crankTarget.gameObject.activeInHierarchy;
        }

        public bool IsAimed(Camera camera, Transform player)
        {
            DoorWindow window;
            return camera && CanUse(player, out window)
                && (activeWindow == window ? CanContinueWinding(camera, player, window) : IsAimedAt(camera, player, window));
        }

        bool IsAimedAt(Camera camera, Transform player, DoorWindow window)
        {
            Ray ray = new Ray(camera.transform.position, camera.transform.forward);
            return CrankRayClear(ray, player, window);
        }

        bool CanContinueWinding(Camera camera, Transform player, DoorWindow window)
        {
            // Reaching forward moves the seated eye with the torso. Keep the
            // acquired crank while E is held instead of losing a tiny target
            // during that motion. Looking away or an obstruction still releases.
            Vector3 toward = CrankAimCentre(window) - camera.transform.position;
            return toward.sqrMagnitude <= interactionDistance * interactionDistance
                && Vector3.Angle(occupants.transform.InverseTransformDirection(camera.transform.forward), windingViewDirection) <= 45f
                && CrankRayClear(new Ray(camera.transform.position, toward.normalized), player, window);
        }

        bool CrankRayClear(Ray ray, Transform player, DoorWindow window)
        {
            // The entire visible crank is an aim target. The knob collider and
            // authored grip remain dedicated to the hand's contact point.
            var filter = window.crankPivot.GetComponent<MeshFilter>();
            if (!filter || !filter.sharedMesh) return false;
            Transform frame = window.crankPivot;
            Vector3 direction = frame.InverseTransformVector(ray.direction);
            if (direction.sqrMagnitude < 1e-12f) return false;
            Ray localRay = new Ray(frame.InverseTransformPoint(ray.origin), direction.normalized);
            if (!filter.sharedMesh.bounds.IntersectRay(localRay, out float localDistance)) return false;
            Vector3 hitPoint = frame.TransformPoint(localRay.GetPoint(localDistance));
            float hitDistance = Vector3.Dot(hitPoint - ray.origin, ray.direction.normalized);
            if (hitDistance < 0f || hitDistance > interactionDistance) return false;
            int count = Physics.RaycastNonAlloc(ray, hits, hitDistance + .003f,
                Physics.AllLayers, QueryTriggerInteraction.Ignore);
            // A saturated buffer cannot prove that the line of sight is clear.
            if (count == hits.Length) return false;
            for (int i = 1; i < count; i++)
            {
                RaycastHit value = hits[i];
                int j = i - 1;
                while (j >= 0 && hits[j].distance > value.distance)
                {
                    hits[j + 1] = hits[j];
                    j--;
                }
                hits[j + 1] = value;
            }
            for (int i = 0; i < count; i++)
            {
                Collider hit = hits[i].collider;
                if (!hit || hit == window.crankTarget || hit.isTrigger) continue;
                Transform node = hit.transform;
                if (node == player || node.IsChildOf(player)) continue;
                if (hits[i].distance >= hitDistance - .003f) return true;
                if (MayIgnoreVehiclePanel(node, window)) continue;
                return false;
            }
            return true;
        }

        static Vector3 CrankAimCentre(DoorWindow window)
        {
            var filter = window.crankPivot.GetComponent<MeshFilter>();
            return filter && filter.sharedMesh
                ? window.crankPivot.TransformPoint(filter.sharedMesh.bounds.center)
                : window.crankPivot.position;
        }

        bool MayIgnoreVehiclePanel(Transform node, DoorWindow window)
        {
            Transform vehicleRoot = occupants.transform;
            if (node != vehicleRoot && !node.IsChildOf(vehicleRoot)) return false;
            if (node == vehicleRoot) return true;
            // Only this actual door's simplified collision volume may overlap
            // its crank. Other vehicle solids, including seats, still block.
            Peugeot504DoorController doorController = node.GetComponentInParent<Peugeot504DoorController>();
            return doorController && window.door && doorController.transform == window.door;
        }

        static int DirectionFor(DoorWindow window)
        {
            if (window.opening <= 0f) return 1;
            if (window.opening >= 1f) return -1;
            return window.nextDirection < 0 ? -1 : 1;
        }

        public bool TryInteract(Camera camera, Transform player)
        {
            DoorWindow window;
            if (!camera || !CanUse(player, out window) || !IsAimedAt(camera, player, window)) return false;
            // Repeated dispatch on the same press cannot reverse or restart.
            if (activeWindow == window || needsRelease) return true;
            if (activeWindow != null) StopWinding();
            if (needsRelease) return true;
            activeWindow = window;
            activeSeat = window.seatIndex;
            windingViewDirection = occupants.transform.InverseTransformDirection(camera.transform.forward);
            drivingDirection = DirectionFor(window);
            travelled = false;
            return true;
        }

        public bool TickControls(Camera camera, Transform player, bool held)
        {
            if (!held)
            {
                bool wasWinding = IsWinding;
                StopWinding();
                needsRelease = false;
                return wasWinding;
            }
            if (activeWindow == null) return needsRelease;
            DoorWindow permittedWindow;
            if (!camera || !CanUse(player, out permittedWindow) || permittedWindow != activeWindow
                || !CanContinueWinding(camera, player, activeWindow))
            {
                StopWinding();
                return true;
            }
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return true;
            if (lastTravelFrame == Time.frameCount) return true;
            lastTravelFrame = Time.frameCount;
            // The actual glass/crank cannot move until the nearest hand has
            // acquired the knob. DriverPose remains the only bone writer.
            if (driverPose && driverPose.Active && !driverPose.IsWindowGripReady) return true; // Preserve mechanical winding when no humanoid hand rig is attached.
            float previous = activeWindow.opening;
            activeWindow.opening = Mathf.Clamp01(previous
                + drivingDirection * Mathf.Max(0f, openingSpeed) * Time.deltaTime);
            travelled |= activeWindow.opening != previous;
            if (activeWindow.opening <= 0f || activeWindow.opening >= 1f) StopWinding();
            return true;
        }

        public void StopWinding()
        {
            if (activeWindow == null) return;
            if (travelled) activeWindow.nextDirection = -drivingDirection;
            activeWindow = null;
            activeSeat = -1;
            drivingDirection = 0;
            travelled = false;
            needsRelease = true;
        }

        public string GetPrompt(Camera camera, Transform player)
        {
            DoorWindow window;
            if (!camera || !CanUse(player, out window)
                || !(activeWindow == window ? CanContinueWinding(camera, player, window) : IsAimedAt(camera, player, window))) return string.Empty;
            int direction = activeWindow == window ? drivingDirection : DirectionFor(window);
            return direction > 0 ? "Mantener E  -  Bajar vidrio" : "Mantener E  -  Subir vidrio";
        }

        public float OpeningForSeat(int seat)
        {
            DoorWindow window = WindowForSeat(seat);
            return window != null ? Mathf.Clamp01(window.opening) : 0f;
        }

        public void ApplyOnlineOpening(int seat, float opening)
        {
            var window = WindowForSeat(seat);
            if (window == null) return;
            if(activeWindow==window&&Mathf.Abs(window.opening-opening)>.00001f)travelled=true;
            window.opening = Mathf.Clamp01(opening);
            ApplyWindowVisuals();
        }

        public bool TryOnlineWind(Camera camera, Transform player, int seat, bool held, float deltaTime)
        {
            if (seat < 0 || seat >= onlineHolds.Length) return false;
            var window = WindowForSeat(seat);
            if (!window?.crankTarget || !camera || !player || !occupants
                || occupants.GetOccupant(seat) != player) return false;
            ref OnlineWindHold hold = ref onlineHolds[seat];
            // A new occupant cannot inherit an unfinished hold from a disconnected peer.
            if (hold.player != player) hold = new OnlineWindHold { player = player };
            if (!held)
            {
                if (hold.active && hold.travelled) window.nextDirection = -hold.direction;
                hold = new OnlineWindHold { player = player };
                return true;
            }
            if (hold.active && hold.blocked) return true;
            var door = occupants.DoorForQA(seat);
            if (!door || !door.IsClosed || door.WantsOpen || !CrankRayClear(
                    new Ray(camera.transform.position, camera.transform.forward), player, window))
            {
                if (hold.active) hold.blocked = true;
                return false;
            }
            if (!hold.active)
            {
                hold.active = true;
                hold.direction = DirectionFor(window);
            }
            float previous = window.opening;
            window.opening = Mathf.Clamp01(previous + hold.direction * openingSpeed * Mathf.Clamp(deltaTime, 0f, .1f));
            hold.travelled |= window.opening != previous;
            // The same held press stops at the end, as the offline control does.
            // Recalculate direction only after release, never on every network tick.
            if (window.opening <= 0f || window.opening >= 1f) hold.blocked = true;
            ApplyWindowVisuals();
            return true;
        }

        public bool TryGetCrankGrip(int seat, out Vector3 point, out Vector3 inwardAxis)
        {
            point = inwardAxis = Vector3.zero;
            DoorWindow window = WindowForSeat(seat);
            if (window == null || !window.crankPivot) return false;
            MeshFilter filter = window.crankPivot.GetComponent<MeshFilter>();
            Mesh mesh = filter ? filter.sharedMesh : null;
            if (!mesh || !mesh.isReadable) return false;
            if (!window.gripCached || window.gripMesh != mesh)
            {
                if (window.useAuthoredKnob)
                {
                    window.knobLocalPoint = window.authoredKnobLocalPoint;
                    var vertices = mesh.vertices;
                    var triangles = mesh.triangles;
                    window.knobTriangles = new Vector3[triangles.Length];
                    for (int i = 0; i < triangles.Length; i++) window.knobTriangles[i] = vertices[triangles[i]];
                    window.gripCached = true;
                }
                else window.gripCached = TryFindKnob(mesh, window.crankAxis, out window.knobLocalPoint, out window.knobTriangles);
                window.gripMesh = mesh;
            }
            if (!window.gripCached) return false;
            Transform pivot = window.crankPivot;
            Matrix4x4 parent = pivot.parent ? pivot.parent.localToWorldMatrix : Matrix4x4.identity;
            // Winding updates opening before DriverPose700; visual transforms are
            // applied at950. Predict that exact matrix instead of reading a stale knob.
            Matrix4x4 frame = parent * Matrix4x4.TRS(pivot.localPosition, CrankRotation(window), pivot.localScale);
            point = frame.MultiplyPoint3x4(window.knobLocalPoint);
            inwardAxis = frame.MultiplyVector(CrankAxis(window)).normalized * (seat % 2 == 0 ? 1f : -1f);
            return inwardAxis.sqrMagnitude > .9f;
        }

        static Vector3 CrankAxis(DoorWindow window)
            => window.crankAxis.sqrMagnitude > .000001f ? window.crankAxis.normalized : Vector3.right;

        static Quaternion CrankRotation(DoorWindow window)
            => window.closedCrankLocalRotation * Quaternion.AngleAxis(
                window.crankSign * Mathf.Clamp01(window.opening) * 360f * window.crankTurns, CrankAxis(window));

        public bool TryGetCrankPinch(int seat, Vector3 oppositionWorld,
            out Vector3 positiveSurface, out Vector3 negativeSurface)
        {
            positiveSurface = negativeSurface = Vector3.zero;
            if (!TryGetCrankGrip(seat, out Vector3 centre, out Vector3 axis)) return false;
            Vector3 direction = Vector3.ProjectOnPlane(oppositionWorld, axis).normalized;
            DoorWindow window = WindowForSeat(seat);
            if (direction.sqrMagnitude < .9f || window.knobTriangles == null) return false;
            var pivot = window.crankPivot;
            Matrix4x4 frame = (pivot.parent ? pivot.parent.localToWorldMatrix : Matrix4x4.identity)
                * Matrix4x4.TRS(pivot.localPosition, CrankRotation(window), pivot.localScale);
            float positive = float.PositiveInfinity, negative = float.PositiveInfinity;
            for (int i = 0; i < window.knobTriangles.Length; i += 3)
            {
                Vector3 a = frame.MultiplyPoint3x4(window.knobTriangles[i]);
                Vector3 b = frame.MultiplyPoint3x4(window.knobTriangles[i + 1]);
                Vector3 c = frame.MultiplyPoint3x4(window.knobTriangles[i + 2]);
                if (RayTriangle(centre, direction, a, b, c, out float distance)) positive = Mathf.Min(positive, distance);
                if (RayTriangle(centre, -direction, a, b, c, out distance)) negative = Mathf.Min(negative, distance);
            }
            if (float.IsInfinity(positive) || float.IsInfinity(negative)) return false;
            positiveSurface = centre + direction * positive;
            negativeSurface = centre - direction * negative;
            return true;
        }

        static bool RayTriangle(Vector3 origin, Vector3 direction, Vector3 a, Vector3 b, Vector3 c, out float distance)
        {
            distance = 0f;
            Vector3 e1 = b - a, e2 = c - a, h = Vector3.Cross(direction, e2);
            float determinant = Vector3.Dot(e1, h);
            if (Mathf.Abs(determinant) < 1e-10f) return false;
            Vector3 s = origin - a;
            float u = Vector3.Dot(s, h) / determinant;
            if (u < -.0001f || u > 1.0001f) return false;
            Vector3 q = Vector3.Cross(s, e1);
            float v = Vector3.Dot(direction, q) / determinant;
            if (v < -.0001f || u + v > 1.0001f) return false;
            distance = Vector3.Dot(e2, q) / determinant;
            return distance > .00001f && distance < .1f;
        }

        static int FindIsland(int[] parents, int index)
        {
            while (parents[index] != index)
            {
                parents[index] = parents[parents[index]];
                index = parents[index];
            }
            return index;
        }

        static bool TryFindKnob(Mesh mesh, Vector3 axis, out Vector3 centre, out Vector3[] knobTriangles)
        {
            // Authored meshes contain separate arm, knob and axle surfaces.
            // Weld only duplicate seam positions, then select the distal island;
            // the bounds of the complete mesh include the arm and are not a grip.
            centre = Vector3.zero;
            knobTriangles = null;
            Vector3[] vertices = mesh.vertices;
            int[] triangles = mesh.triangles;
            if (vertices.Length < 3) return false;
            axis = axis.sqrMagnitude > .000001f ? axis.normalized : Vector3.right;
            float quantum = Mathf.Max(1e-9f, mesh.bounds.size.magnitude * .00001f);
            int[] parents = new int[vertices.Length];
            var seams = new Dictionary<Vector3Int, int>();
            for (int i = 0; i < vertices.Length; i++)
            {
                parents[i] = i;
                Vector3 p = vertices[i] / quantum;
                var key = new Vector3Int(Mathf.RoundToInt(p.x), Mathf.RoundToInt(p.y), Mathf.RoundToInt(p.z));
                if (seams.TryGetValue(key, out int previous)) parents[i] = FindIsland(parents, previous);
                else seams.Add(key, i);
            }
            for (int i = 0; i < triangles.Length; i += 3)
            {
                int root = FindIsland(parents, triangles[i]);
                parents[FindIsland(parents, triangles[i + 1])] = root;
                parents[FindIsland(parents, triangles[i + 2])] = root;
            }
            var islands = new Dictionary<int, Bounds>();
            var counts = new Dictionary<int, int>();
            for (int i = 0; i < vertices.Length; i++)
            {
                int root = FindIsland(parents, i);
                if (!islands.TryGetValue(root, out Bounds bounds))
                {
                    bounds = new Bounds(vertices[i], Vector3.zero);
                    counts[root] = 0;
                }
                bounds.Encapsulate(vertices[i]);
                islands[root] = bounds;
                counts[root]++;
            }
            float best = 0f;
            int chosen = -1;
            foreach (var island in islands)
            {
                if (counts[island.Key] < 8) continue;
                float radial = Vector3.ProjectOnPlane(island.Value.center, axis).sqrMagnitude;
                if (radial <= best) continue;
                best = radial;
                chosen = island.Key;
                centre = island.Value.center;
            }
            if (chosen >= 0)
            {
                var surface = new List<Vector3>();
                for (int i = 0; i < triangles.Length; i += 3)
                    if (FindIsland(parents, triangles[i]) == chosen)
                    {
                        surface.Add(vertices[triangles[i]]);
                        surface.Add(vertices[triangles[i + 1]]);
                        surface.Add(vertices[triangles[i + 2]]);
                    }
                knobTriangles = surface.ToArray();
            }
            return best > quantum * quantum;
        }

        void LateUpdate() => ApplyWindowVisuals();

        void ApplyWindowVisuals()
        {
            if (windows == null) return;
            if (properties == null) properties = new MaterialPropertyBlock();
            for (int i = 0; i < windows.Length; i++)
            {
                DoorWindow window = windows[i];
                if (window == null) continue;
                window.opening = Mathf.Clamp01(window.opening);
                if (window.glass)
                    window.glass.localPosition = window.closedGlassLocalPosition + window.loweredLocalOffset * window.opening;
                if (window.crankPivot)
                {
                    window.crankPivot.localRotation = CrankRotation(window);
                }
                if (!window.glassRenderer || !window.door) continue;
                Vector3 normal = window.door.worldToLocalMatrix.transpose.MultiplyVector(window.sillLocalNormal);
                if (normal.sqrMagnitude < .000001f) continue;
                normal.Normalize();
                Vector3 point = window.door.TransformPoint(window.sillLocalPoint);
                properties.Clear();
                window.glassRenderer.GetPropertyBlock(properties);
                properties.SetFloat(ClipEnabled, 1f);
                properties.SetVector(ClipPlane, new Vector4(normal.x, normal.y, normal.z, -Vector3.Dot(normal, point)));
                int apertureCount = window.apertureLocalPlanes == null ? 0
                    : Mathf.Min(MaximumAperturePlanes, window.apertureLocalPlanes.Length);
                properties.SetFloat(AperturePlaneCount, apertureCount);
                if (apertureCount > 0)
                {
                    // The frame stays on the door while the sheet moves through
                    // it. Inverse-transpose preserves its planes under scaling.
                    Matrix4x4 planeTransform = window.door.worldToLocalMatrix.transpose;
                    for (int planeIndex = 0; planeIndex < apertureCount; planeIndex++)
                    {
                        Vector4 plane = planeTransform * window.apertureLocalPlanes[planeIndex];
                        float length = new Vector3(plane.x, plane.y, plane.z).magnitude;
                        apertureWorldPlanes[planeIndex] = length > 1e-12f
                            ? plane / length : new Vector4(0f, 0f, 0f, 1f);
                    }
                    properties.SetVectorArray(AperturePlanes, apertureWorldPlanes);
                }
                window.glassRenderer.SetPropertyBlock(properties);
            }
        }
    }
}

