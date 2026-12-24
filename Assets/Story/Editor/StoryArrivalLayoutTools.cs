using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;
using Sendero.Story;

namespace Sendero
{
    public static partial class Tools
    {
        const string ArrivalBoundaryGroup = "Límites de historia · ruta, sendero y patio";
        const float ArrivalRoadX = 120f, ArrivalJunctionZ = 145f, ArrivalYardFront = 302f;
        const float ArrivalYardLeft = 358f, ArrivalYardRight = 402f, ArrivalYardBack = 350f;
        const float ArrivalSideTieZ = 327.5f;

        [Serializable] class ArrivalPoint
        {
            public string name;
            public Vector3 position;
            public float ground;
        }
        [Serializable] class ArrivalLayoutSurvey
        {
            public string scene, scope;
            public Bounds asphalt, house;
            public ArrivalPoint[] existing, proposed;
            public Vector3 leftHouseConnection, rightHouseConnection;
            public string leftHouseCollider, rightHouseCollider;
            public float flatLimitBefore, flatLimitAfter = 27.5f;
            public int existingOwnedWalls, routePoints;
            public Vector2 asphaltRange = new Vector2(4f, 190f);
            public float asphaltHalfWidth = 10f, dirtHalfWidth = 8f;
            public Vector3[] route;
        }
        [Serializable] class ArrivalLayoutResult
        {
            public string scene, scope;
            public int walls;
            public bool terrainChanged, sourceArtChanged, saved;
            public float flatBefore, flatAfter;
            public Vector3 carStart, radio, puncture, roadsideStop, frontGather;
            public Vector3 parkingCenter;
            public Vector2 parkingSize = new Vector2(6f, 8f);
            public string[] wallNames;
        }
        static StorySceneBindings ArrivalBindings()
        {
            if (EditorApplication.isPlaying) throw new Exception("Edit Mode required for arrival layout");
            var scene = SceneManager.GetActiveScene();
            if (scene.path != "Assets/Sendero/Scenes/Sendero de Bruma.unity") throw new Exception("Existing Sendero main scene required");
            return Objects().Select(o => o.GetComponent<StorySceneBindings>()).Single(b => b);
        }
        static float ArrivalGround(float x, float z)
        {
            var terrain = Terrain.activeTerrains.First(t => t.gameObject.scene == SceneManager.GetActiveScene());
            return terrain.SampleHeight(new Vector3(x, 0f, z)) + terrain.transform.position.y;
        }
        static Vector3 ArrivalOnRoad(float z, float lift = .35f)
        {
            float y = StoryFloor(ArrivalRoadX, z, 8f);
            return new Vector3(ArrivalRoadX, y + lift, z);
        }
        static List<Vector2> ArrivalDirtRoute()
        {
            PrepareRoute();
            return route.ToList();
        }
        static Vector3 ArrivalHouseConnection(StorySceneBindings b, bool left, out string collider)
        {
            // Hit the first real house surface from outside. Never place a wall through a room.
            var bounds = StoryBounds(b.house);
            float fromX = left ? ArrivalYardLeft - 1f : ArrivalYardRight + 1f;
            var origin = new Vector3(fromX, b.frontGather.position.y + 1.05f, ArrivalSideTieZ);
            Vector3 direction = left ? Vector3.right : Vector3.left;
            var hits = Physics.RaycastAll(origin, direction, 55f, ~0, QueryTriggerInteraction.Ignore)
                .Where(h => h.collider.transform.IsChildOf(b.house) && h.collider.GetComponentsInParent<Transform>(true).Any(t => t.name == "SC_House") && Mathf.Abs(h.normal.x) > .6f)
                .OrderBy(h => h.distance).ToArray();
            if (hits.Length > 0)
            {
                collider = PathOf(hits[0].collider.transform);
                // End outside the hit face, leaving less than character radius, with no interior overlap.
                return hits[0].point - direction * .04f;
            }
            collider = "No physical side hit: conservative renderer-bound fallback; inspect before compose";
            return new Vector3(left ? bounds.min.x - .08f : bounds.max.x + .08f, origin.y, ArrivalSideTieZ);
        }
        public static string StoryArrivalLayoutSurvey()
        {
            var b = ArrivalBindings();
            var dirt = ArrivalDirtRoute();
            string left, right;
            var lc = ArrivalHouseConnection(b, true, out left);
            var rc = ArrivalHouseConnection(b, false, out right);
            var road = Objects().First(o => o.name.StartsWith("Ruta asfaltada"));
            var start = b.Target("car-start");
            var points = new[] { start.transform, b.radioTrigger, b.punctureTrigger, b.gateArrival, b.parking, b.frontGather, b.originalJulia.entryPlane };
            var r = new ArrivalLayoutSurvey
            {
                scene = SceneManager.GetActiveScene().path,
                scope = "Read-only layout measurement. Proposed walls only during Story; no terrain/road/tree/material edits. Native compose must be called explicitly after review.",
                asphalt = StoryBounds(road.transform), house = StoryBounds(b.house),
                existing = points.Select(t => new ArrivalPoint { name = t.name, position = t.position, ground = ArrivalGround(t.position.x, t.position.z) }).ToArray(),
                proposed = new[] { new ArrivalPoint { name = "car-start", position = ArrivalOnRoad(12) }, new ArrivalPoint { name = "radio", position = ArrivalOnRoad(28, 0) }, new ArrivalPoint { name = "puncture", position = ArrivalOnRoad(112, 0) }, new ArrivalPoint { name = "roadside-stop", position = ArrivalOnRoad(132) } },
                leftHouseConnection = lc, rightHouseConnection = rc, leftHouseCollider = left, rightHouseCollider = right,
                flatLimitBefore = b.flat.flatMaxSpeedKph,
                existingOwnedWalls = Objects().Where(o => o.name == ArrivalBoundaryGroup).SelectMany(o => o.GetComponentsInChildren<BoxCollider>(true)).Count(),
                routePoints = dirt.Count,
                route = dirt.Select(v => new Vector3(v.x, ArrivalGround(v.x, v.y), v.y)).ToArray()
            };
            File.WriteAllText(Path.Combine(Dir, "story-arrival-layout-survey.json"), JsonUtility.ToJson(r, true));
            return "Arrival layout survey recorded. Asphalt=" + r.asphalt + " first house walls=" + left + " / " + right;
        }
        static BoxCollider ArrivalWall(Transform root, string name, Vector2 a, Vector2 c)
        {
            var delta = c - a;
            if (delta.magnitude < .1f) return null;
            var middle = (a + c) * .5f;
            var t = root.Find(name);
            if (!t) { t = new GameObject(name).transform; t.SetParent(root, false); }
            float bottom = Mathf.Min(ArrivalGround(a.x, a.y), ArrivalGround(c.x, c.y), ArrivalGround(middle.x, middle.y)) - 4f;
            t.position = new Vector3(middle.x, bottom + 13f, middle.y);
            t.rotation = Quaternion.LookRotation(new Vector3(delta.x, 0f, delta.y));
            var box = t.GetComponent<BoxCollider>();
            if (!box) box = t.gameObject.AddComponent<BoxCollider>();
            box.center = Vector3.zero; box.size = new Vector3(.55f, 26f, delta.magnitude + .4f); box.isTrigger = false;
            box.enabled = false; t.gameObject.layer = 0;
            return box;
        }
        static void ArrivalRail(List<BoxCollider> walls, Transform parent, string prefix, List<Vector2> edge)
        {
            int count = 0;
            for (int i = 1; i < edge.Count; i++)
            {
                var a = edge[i - 1]; var c = edge[i];
                // Preserve the full union with the asphalt corridor at the junction.
                if (a.x < 130f && c.x < 130f) continue;
                if (a.x < 130f) a = Vector2.Lerp(a, c, (130f - a.x) / (c.x - a.x));
                if (c.x < 130f) c = Vector2.Lerp(c, a, (130f - c.x) / (a.x - c.x));
                var wall = ArrivalWall(parent, prefix + " " + (++count).ToString("00"), a, c);
                if (wall) walls.Add(wall);
            }
        }
        static float ArrivalMouthZ(List<Vector2> edge)
        {
            for (int i = 1; i < edge.Count; i++)
            {
                var a = edge[i - 1]; var c = edge[i];
                if (a.x <= 130f && c.x >= 130f && Mathf.Abs(c.x - a.x) > .001f)
                    return Vector2.Lerp(a, c, (130f - a.x) / (c.x - a.x)).y;
            }
            throw new Exception("Dirt corridor does not join the existing asphalt east edge");
        }
        [Serializable] class ArrivalBoundaryRow { public string name; public bool passed; public Vector3 position; public string[] walls; }
        [Serializable] class ArrivalBoundaryCheck
        {
            public bool passed, restoredDisabled;
            public string scope = "Native Edit physics queries against ONLY new story walls. Route/yard/interior clearance and expected edge blocking; not driving dynamics.";
            public int wallCount;
            public List<ArrivalBoundaryRow> rows = new List<ArrivalBoundaryRow>();
        }
        public static string StoryArrivalLayoutCheck()
        {
            var b = ArrivalBindings();
            var owner = Objects().Select(o => o.GetComponent<StoryRouteBoundaries>()).Single(v => v);
            var walls = owner.walls.Where(w => w).ToArray(); var before = walls.Select(w => w.enabled).ToArray();
            var owned = new HashSet<Collider>(walls.Cast<Collider>());
            var r = new ArrivalBoundaryCheck { wallCount = walls.Length };
            Action<string, Vector3, float> clear = (name, point, radius) => {
                var found = Physics.OverlapCapsule(point + Vector3.up * .45f, point + Vector3.up * 1.6f, radius, ~0, QueryTriggerInteraction.Ignore).Where(c => owned.Contains(c)).ToArray();
                r.rows.Add(new ArrivalBoundaryRow { name = name, position = point, passed = found.Length == 0, walls = found.Select(c => c.name).ToArray() });
            };
            Action<string, Vector3, Vector2> car = (name, point, heading) => {
                var direction = new Vector3(heading.x, 0f, heading.y).normalized;
                if (direction.sqrMagnitude < .1f) direction = Vector3.forward;
                var rotation = Quaternion.LookRotation(direction);
                // Actual car is about4.9x2.0m. A5.1x2.2m box checks its corners, not only the root.
                var found = Physics.OverlapBox(point + Vector3.up * .9f, new Vector3(1.1f, 1.1f, 2.55f), rotation, ~0, QueryTriggerInteraction.Ignore).Where(c => owned.Contains(c)).ToArray();
                r.rows.Add(new ArrivalBoundaryRow { name = name + " full vehicle envelope", position = point, passed = found.Length == 0, walls = found.Select(c => c.name).ToArray() });
                clear(name + " front axle margin", point + direction * 2f, 1.1f);
                clear(name + " rear axle margin", point - direction * 2f, 1.1f);
            };
            Action<string, Vector3, Vector3> blocked = (name, from, to) => {
                var direction = to - from;
                var found = Physics.RaycastAll(from, direction.normalized, direction.magnitude, ~0, QueryTriggerInteraction.Ignore).Where(h => owned.Contains(h.collider)).Select(h => h.collider).ToArray();
                r.rows.Add(new ArrivalBoundaryRow { name = name, position = from, passed = found.Length > 0, walls = found.Select(c => c.name).ToArray() });
            };
            try {
                foreach (var wall in walls) wall.enabled = true; Physics.SyncTransforms();
                for (float z = 12; z <= 184; z += 6) car("Road car clearance z" + z, new Vector3(120, ArrivalGround(120, z), z), Vector2.up);
                var points = ArrivalDirtRoute();
                for (int i = 0; i < points.Count; i += 2) car("Dirt car clearance " + i, new Vector3(points[i].x, ArrivalGround(points[i].x, points[i].y), points[i].y), points[Mathf.Min(points.Count - 1, i + 1)] - points[Mathf.Max(0, i - 1)]);
                car("Gate approach", b.gateArrival.position, new Vector2(b.gateArrival.forward.x, b.gateArrival.forward.z)); car("Parking vehicle clearance", b.parking.position, new Vector2(b.parking.forward.x, b.parking.forward.z)); clear("Door gather clearance", b.frontGather.position, .3f); clear("Actual main doorway", b.originalJulia.entryPlane.position, .3f);
                foreach (var point in b.elderUpRoute.Concat(b.elderDownRoute).Concat(b.elderRestRoute).Concat(b.rooms).Concat(b.bedUsePoints).Concat(b.bagDropPoints).Concat(new[] { b.kitchen, b.living, b.toilet, b.sink }))
                    if (point) clear("House actor clearance " + point.name, point.position, .3f);
                blocked("Road west edge", new Vector3(120, 5.4f, 80), new Vector3(105, 5.4f, 80)); blocked("Road east edge", new Vector3(120, 5.4f, 80), new Vector3(135, 5.4f, 80));
                blocked("Road start cap", new Vector3(120, 5.4f, 12), new Vector3(120, 5.4f, 0)); blocked("Road continuation cap", new Vector3(120, 5.4f, 180), new Vector3(120, 5.4f, 200));
                blocked("Junction mouth lower seam", new Vector3(120, 5.4f, 136), new Vector3(135, 5.4f, 136));
                blocked("Junction mouth upper seam", new Vector3(120, 5.4f, 156), new Vector3(135, 5.4f, 156));
                blocked("Yard entrance west seam", new Vector3(382, 5.4f, 301), new Vector3(365, 5.4f, 301));
                blocked("Yard entrance east seam", new Vector3(382, 5.4f, 301), new Vector3(400, 5.4f, 301));
                blocked("No around house west", new Vector3(359, 5.4f, 320), new Vector3(359, 5.4f, 340)); blocked("No around house east", new Vector3(401, 5.4f, 320), new Vector3(401, 5.4f, 340));
            } finally { for (int i = 0; i < walls.Length; i++) walls[i].enabled = before[i]; Physics.SyncTransforms(); r.restoredDisabled = walls.All(w => !w.enabled); }
            r.passed = r.restoredDisabled && r.rows.All(row => row.passed);
            File.WriteAllText(Path.Combine(Dir, "story-arrival-boundary-check.json"), JsonUtility.ToJson(r, true));
            return "Story boundary checks=" + r.rows.Count + " passed=" + r.passed + " failures=" + string.Join(", ", r.rows.Where(row => !row.passed).Select(row => row.name));
        }
        public static string StoryArrivalLayoutCompose()
        {
            var b = ArrivalBindings(); var scene = SceneManager.GetActiveScene();
            var surveyPath = Path.Combine(Dir, "story-arrival-layout-survey.json");
            if (!File.Exists(surveyPath)) throw new Exception("Run read-only StoryArrivalLayoutSurvey before composing");
            var old = Objects().FirstOrDefault(o => o.name == ArrivalBoundaryGroup);
            if (old && !old.GetComponent<StoryRouteBoundaries>()) throw new Exception("Unowned boundary group found; refusing overwrite");
            var group = old ? old : new GameObject(ArrivalBoundaryGroup);
            var boundary = group.GetComponent<StoryRouteBoundaries>();
            if (!boundary) boundary = group.AddComponent<StoryRouteBoundaries>();
            var carStart = b.Target("car-start");
            float clearance = Mathf.Clamp(carStart.transform.position.y - StoryFloor(carStart.transform.position.x, carStart.transform.position.z, 8f), .25f, 1.2f);
            var r = new ArrivalLayoutResult { scene = scene.path, flatBefore = b.flat.flatMaxSpeedKph, scope = "Editable story-only static collision rails and arrival markers. No terrain, original roads/trees/house art or free-mode mechanics changed. Marker is not a guarantee of stopping distance; authoritative story braking owns that." };
            carStart.transform.SetPositionAndRotation(ArrivalOnRoad(12, clearance), Quaternion.identity);
            b.radioTrigger.SetPositionAndRotation(ArrivalOnRoad(28, 0), Quaternion.identity);
            b.punctureTrigger.SetPositionAndRotation(ArrivalOnRoad(112, 0), Quaternion.identity);
            var stop = b.Target("roadside-stop");
            if (!stop)
            {
                stop = StoryTarget(b.transform, "roadside-stop", "Detención antes del desvío", ArrivalOnRoad(132, clearance), new Vector3(.4f, .4f, .4f));
                b.targets = b.targets.Concat(new[] { stop }).ToArray();
            }
            stop.transform.SetPositionAndRotation(ArrivalOnRoad(132, clearance), Quaternion.identity);
            foreach (var collider in stop.GetComponents<Collider>()) collider.enabled = false;
            b.flat.flatMaxSpeedKph = 27.5f; // Requested 25km/h +10%; stable on repeated compose, never compounds.
            var front = b.originalJulia.entryPlane;
            var gather = front.position - front.forward * 1.2f;
            gather.y = StoryFloor(gather.x, gather.z, 5.3f);
            b.frontGather.position = gather;

            var walls = new List<BoxCollider>();
            Func<string, Vector2, Vector2, BoxCollider> wall = (name, a, c) => { var box = ArrivalWall(group.transform, name, a, c); if (box) walls.Add(box); return box; };
            wall("Ruta · borde oeste", new Vector2(110, 4), new Vector2(110, 190));
            wall("Ruta · borde este antes de desvío", new Vector2(130, 4), new Vector2(130, 134));
            wall("Ruta · borde este después de desvío", new Vector2(130, 160), new Vector2(130, 190));
            wall("Ruta · límite de inicio", new Vector2(110, 4), new Vector2(130, 4));
            wall("Ruta · límite de continuación", new Vector2(110, 190), new Vector2(130, 190));

            var original = ArrivalDirtRoute();
            var reduced = new List<Vector2> { original[0] };
            foreach (var p in original.Skip(1))
            {
                if (p.y >= ArrivalYardFront) break;
                if (Vector2.Distance(p, reduced.Last()) >= 6f) reduced.Add(p);
            }
            // Exact link to the yard opening; take center x from the existing path at z302.
            var before = original.Last(p => p.y < ArrivalYardFront);
            var after = original.First(p => p.y >= ArrivalYardFront);
            var yardEntry = Vector2.Lerp(before, after, (ArrivalYardFront - before.y) / (after.y - before.y));
            reduced.Add(yardEntry);
            var leftRail = new List<Vector2>(); var rightRail = new List<Vector2>();
            for (int i = 0; i < reduced.Count; i++)
            {
                var tangent = (reduced[Mathf.Min(reduced.Count - 1, i + 1)] - reduced[Mathf.Max(0, i - 1)]).normalized;
                var normal = new Vector2(-tangent.y, tangent.x);
                leftRail.Add(reduced[i] + normal * 8f); rightRail.Add(reduced[i] - normal * 8f);
            }
            // Join the yard edges at exactly one line, rather than leaving a sub-metre corner gap.
            var lp = leftRail[leftRail.Count - 1]; lp.y = ArrivalYardFront; leftRail[leftRail.Count - 1] = lp;
            var rp = rightRail[rightRail.Count - 1]; rp.y = ArrivalYardFront; rightRail[rightRail.Count - 1] = rp;
            // Close the asphalt edge to the exact two dirt-rail endpoints; no walkable leak beside the mouth.
            float mouthA = ArrivalMouthZ(leftRail), mouthB = ArrivalMouthZ(rightRail);
            ArrivalWall(group.transform, "Ruta · borde este antes de desvío", new Vector2(130, 4), new Vector2(130, Mathf.Min(mouthA, mouthB)));
            ArrivalWall(group.transform, "Ruta · borde este después de desvío", new Vector2(130, Mathf.Max(mouthA, mouthB)), new Vector2(130, 190));
            ArrivalRail(walls, group.transform, "Tierra · costado izquierdo", leftRail);
            ArrivalRail(walls, group.transform, "Tierra · costado derecho", rightRail);
            float openingLeft = Mathf.Min(leftRail.Last().x, rightRail.Last().x);
            float openingRight = Mathf.Max(leftRail.Last().x, rightRail.Last().x);
            wall("Patio · frente izquierdo", new Vector2(ArrivalYardLeft, ArrivalYardFront), new Vector2(openingLeft, ArrivalYardFront));
            wall("Patio · frente derecho", new Vector2(openingRight, ArrivalYardFront), new Vector2(ArrivalYardRight, ArrivalYardFront));
            wall("Patio · lateral izquierdo", new Vector2(ArrivalYardLeft, ArrivalYardFront), new Vector2(ArrivalYardLeft, ArrivalYardBack));
            wall("Patio · lateral derecho", new Vector2(ArrivalYardRight, ArrivalYardFront), new Vector2(ArrivalYardRight, ArrivalYardBack));
            wall("Patio · fondo exterior", new Vector2(ArrivalYardLeft, ArrivalYardBack), new Vector2(ArrivalYardRight, ArrivalYardBack));
            string leftName, rightName;
            var leftConnection = ArrivalHouseConnection(b, true, out leftName);
            var rightConnection = ArrivalHouseConnection(b, false, out rightName);
            wall("Casa · no rodear por izquierda", new Vector2(ArrivalYardLeft, ArrivalSideTieZ), new Vector2(leftConnection.x, ArrivalSideTieZ));
            wall("Casa · no rodear por derecha", new Vector2(rightConnection.x, ArrivalSideTieZ), new Vector2(ArrivalYardRight, ArrivalSideTieZ));

            boundary.walls = walls.ToArray(); boundary.onlyDuringStory = true;
            boundary.dirtCenterline = original.Select(p => new Vector3(p.x, ArrivalGround(p.x, p.y), p.y)).ToArray();
            boundary.parkingCenter = b.parking.position; boundary.parkingSize = r.parkingSize;
            boundary.Apply(false);
            foreach (var target in new UnityEngine.Object[] { b, b.flat, carStart.transform, b.radioTrigger, b.punctureTrigger, b.frontGather, stop, stop.transform, boundary }) EditorUtility.SetDirty(target);
            EditorSceneManager.MarkSceneDirty(scene); Physics.SyncTransforms();
            r.walls = walls.Count; r.carStart = carStart.transform.position; r.radio = b.radioTrigger.position; r.puncture = b.punctureTrigger.position; r.roadsideStop = stop.transform.position; r.frontGather = b.frontGather.position; r.parkingCenter = b.parking.position; r.flatAfter = b.flat.flatMaxSpeedKph; r.wallNames = walls.Select(w => w.name).ToArray();
            File.WriteAllText(Path.Combine(Dir, "story-arrival-layout-composition.json"), JsonUtility.ToJson(r, true));
            return "Arrival layout prepared (not saved): " + walls.Count + " story-only walls; car z12, radio28, puncture112, stop132, flat limit " + r.flatBefore + "→" + r.flatAfter + "km/h.";
        }
    }
}
