using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Owns only the supported car pose. ParkedStability owns the Rigidbody mode.</summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(-60)]
    public sealed class VehicleJackLift : MonoBehaviour
    {
        public enum LiftPhase { Stowed, Raising, Raised, Lowering, Seating, GroundedAwaitPickup, Placed, Returning }
        public VehicleWheelService service;
        public Peugeot504VehicleController vehicle;
        public Peugeot504ParkedStability stability;
        public Rigidbody body;
        [Min(.5f)] public float raiseSeconds = 3.6f;
        [Min(.5f)] public float lowerSeconds = 3f;
        public AnimationCurve raiseHeightProfile = AnimationCurve.EaseInOut(0f, 0f, 1f, 1f);
        public AnimationCurve lowerHeightProfile = AnimationCurve.EaseInOut(0f, 0f, 1f, 1f);
        [Min(.1f)] public float wheelClearance = .18f;
        [Range(3f, 22f)] public float maximumRollDegrees = 18f;
        [Tooltip("Native sill underside triangles, three consecutive vertices per triangle, in car local space.")]
        public Vector3[] supportSurfaceTriangles;
        public Vector2 baseFootprintSourceExtents = new Vector2(.22f, .26f);
        public float collapsedJackHeightSource = .72311896f;
        public float maximumJackHeightSource = 1.4822674f;
        [Min(0f)] public float saddleRadius = .012f;
        public LiftPhase Phase { get; private set; }
        public bool Active => Phase != LiftPhase.Stowed;
        public bool Raised => Phase == LiftPhase.Raised;
        public bool Busy => Phase == LiftPhase.Raising || Phase == LiftPhase.Returning || Phase == LiftPhase.Lowering || Phase == LiftPhase.Seating;
        public bool AcceptsRaiseHold => Phase == LiftPhase.Placed || Phase == LiftPhase.Raising || Phase == LiftPhase.Returning;
        public bool AllowsSuspensionSeating => Phase == LiftPhase.Seating;
        public float Progress { get; private set; }
        public float MotionTimeNormalized { get; private set; }
        public Vector3 GroundFoot { get; private set; }
        public Quaternion GroundRotation { get; private set; } = Quaternion.identity;
        public bool ContactValid => TryGetSupportContact(out _);
        public Vector3 ContactPoint => TryGetSupportContact(out Vector3 contact) ? contact : Vector3.zero;
        public float SupportHeight => TryGetSupportContact(out Vector3 contact)
            ? Mathf.Max(0f, contact.y - GroundFoot.y) : 0f;
        public string PlacementBlockReason { get; private set; } = string.Empty;
        public Collider ClearanceBlocker { get; private set; }
        public float ClearanceSampleProgress { get; private set; }
        public string ProgressLabel => Phase == LiftPhase.Raising ? "Mantené E para terminar de levantar el auto"
            : Phase == LiftPhase.Returning ? "Soltaste E: el auto vuelve a bajar..."
            : Phase == LiftPhase.Lowering ? "Bajando el auto despacio..."
            : Phase == LiftPhase.Seating ? "Apoyando el auto..." : string.Empty;

        readonly WheelCollider[] wheels = new WheelCollider[4];
        readonly Vector3[] wheelLocalCenters = new Vector3[4];
        readonly float[] startRadii = new float[4];
        readonly RaycastHit[] groundHits = new RaycastHit[96];
        readonly Collider[] clearanceHits = new Collider[512];
        static readonly Vector3[] clearanceOffsets =
        {
            Vector3.zero, Vector3.right, Vector3.left, Vector3.up,
            Vector3.down, Vector3.forward, Vector3.back
        };
        const float ClearancePadding = .025f;
        const float ClearanceStep = .02f;
        const string ObstructedLiftMessage = "Estás muy cerca de una pared u otro objeto. Alejá el auto para poder levantarlo.";
        bool routePrepared;
        Vector3 initialPosition, raisedPosition, lowerPosition;
        Quaternion initialRotation, raisedRotation, lowerRotation;
        float elapsed;
        bool radiusChanged;
        bool prepared;
        bool lowerPoseReached;
        bool raiseHeld;

        void Awake() { Resolve(); }
        void Resolve()
        {
            if (!service) service = GetComponent<VehicleWheelService>();
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!stability) stability = GetComponent<Peugeot504ParkedStability>();
            if (!body) body = GetComponent<Rigidbody>();
        }

        /// <summary>Validate and cache before releasing the physical jack from the hand.</summary>
        public bool PrepareRaise(Vector3 foot, Quaternion groundRotation, bool requireHandbrake = true, bool validateClearance = true)
        {
            Resolve();
            prepared = false;
            routePrepared = false;
            PlacementBlockReason = string.Empty;
            ClearanceBlocker = null;
            if (Active || !vehicle || !body || !stability || !service || vehicle.SpeedKph > .35f
                || (requireHandbrake && !vehicle.handbrakeEngaged) || vehicle.DriverActive || vehicle.ExternalInputActive) return false;
            wheels[0] = vehicle.frontLeftCollider; wheels[1] = vehicle.frontRightCollider;
            wheels[2] = vehicle.rearLeftCollider; wheels[3] = vehicle.rearRightCollider;
            initialPosition = body.position; initialRotation = body.rotation;
            for (int i = 0; i < 4; i++)
            {
                if (!wheels[i]) return false;
                wheels[i].GetWorldPose(out Vector3 center, out _);
                wheelLocalCenters[i] = Quaternion.Inverse(initialRotation) * (center - initialPosition);
                startRadii[i] = wheels[i].radius;
            }
            Vector3 fl = initialPosition + initialRotation * wheelLocalCenters[0];
            Vector3 rl = initialPosition + initialRotation * wheelLocalCenters[2];
            Vector3 fr = initialPosition + initialRotation * wheelLocalCenters[1];
            if (!GroundBelow(fl, out Vector3 flGround) || !GroundBelow(rl, out Vector3 rlGround)
                || !GroundBelow(fr, out Vector3 frGround)) return false;
            Vector3 axis = (flGround - rlGround).normalized;
            if (axis.sqrMagnitude < .5f) return false;
            if (Vector3.Dot(Vector3.Cross(axis, initialRotation * Vector3.right), Vector3.up) < 0f) axis = -axis;
            Vector3 pivot = (flGround + rlGround) * .5f;
            float futureRadius = Mathf.Max(startRadii[0], startRadii[1], startRadii[2], startRadii[3]);
            bool clearanceFound = false;
            // Include room for the unloaded tire and modest suspension extension.
            for (float angle = .5f; angle <= maximumRollDegrees + .001f; angle += .5f)
            {
                Quaternion tilt = Quaternion.AngleAxis(angle, axis);
                Vector3 center = pivot + tilt * (fr - pivot);
                if (center.y - frGround.y - futureRadius < wheelClearance + .02f) continue;
                raisedPosition = pivot + tilt * (initialPosition - pivot);
                raisedRotation = tilt * initialRotation;
                clearanceFound = true;
                break;
            }
            if (!clearanceFound) return false;
            Vector3 outward = Vector3.ProjectOnPlane(initialRotation * Vector3.right, Vector3.up);
            if (outward.sqrMagnitude < .001f || !service.jackSupportPoint
                || supportSurfaceTriangles == null || supportSurfaceTriangles.Length < 3) return false;
            GroundRotation = Quaternion.LookRotation(outward.normalized, Vector3.up);
            // The handle follows imported +Z. The column and base stay world upright;
            // neither terrain normals nor the moving, nonuniformly-scaled car tilt it.
            CalculateLowerPose(true);
            routePrepared = true;
            if (validateClearance && !ValidateLiftClearance(out _)) return false;
            if (!FindStationaryColumn()) return false;
            prepared = true;
            return true;
        }

        struct LiftShape
        {
            public Collider collider;
            public Vector3 localPosition;
            public Quaternion localRotation;
            public float reach;
        }

        /// <summary>
        /// Tests the cached complete lift and healthy lowering paths without moving the car.
        /// PrepareRaise performs this before the held jack is released. A later caller may
        /// repeat it if the world changes; it never changes the lift phase or Rigidbody mode.
        /// </summary>
        public bool ValidateLiftClearance(out string reason)
        {
            Resolve();
            PlacementBlockReason = string.Empty;
            ClearanceBlocker = null;
            ClearanceSampleProgress = 0f;
            if (!routePrepared || !body)
            {
                reason = "No hay espacio seguro para colocar el gato.";
                PlacementBlockReason = reason;
                return false;
            }
            Physics.SyncTransforms();
            Collider[] compound = GetComponentsInChildren<Collider>(false);
            var shapes = new System.Collections.Generic.List<LiftShape>(compound.Length);
            Quaternion inverseBody = Quaternion.Inverse(body.rotation);
            float reach = 0f;
            foreach (Collider shape in compound)
            {
                if (!shape || !shape.enabled || shape.isTrigger || shape is WheelCollider
                    || shape.attachedRigidbody != body || shape.GetComponentInParent<VehicleWheelTool>()
                    || shape.GetComponentInParent<VehicleWheelItem>()) continue;
                float shapeReach = Vector3.Distance(body.position, shape.bounds.center) + shape.bounds.extents.magnitude;
                shapes.Add(new LiftShape
                {
                    collider = shape,
                    localPosition = inverseBody * (shape.transform.position - body.position),
                    localRotation = inverseBody * shape.transform.rotation,
                    reach = shapeReach
                });
                reach = Mathf.Max(reach, shapeReach);
            }
            if (shapes.Count == 0)
            {
                reason = "No hay espacio seguro para colocar el gato.";
                PlacementBlockReason = reason;
                return false;
            }
            // A single bounded broad phase covers all compound shapes at every pose.
            // Narrow tests below use each actual shape, never a car-sized solid box.
            float translation = Mathf.Max(Vector3.Distance(initialPosition, raisedPosition),
                Vector3.Distance(initialPosition, lowerPosition));
            int hitCount = Physics.OverlapSphereNonAlloc(initialPosition,
                reach + translation + ClearancePadding * 2f, clearanceHits, ~0, QueryTriggerInteraction.Ignore);
            if (hitCount == clearanceHits.Length)
            {
                reason = "No hay espacio libre suficiente alrededor del auto para levantarlo.";
                PlacementBlockReason = reason;
                return false;
            }
            foreach (LiftShape shape in shapes)
            for (int hit = 0; hit < hitCount; hit++)
            {
                Collider obstacle = clearanceHits[hit];
                if (!IsLiftObstacle(obstacle)) continue;
                Vector3 initialShapePosition = initialPosition + initialRotation * shape.localPosition;
                Quaternion initialShapeRotation = initialRotation * shape.localRotation;
                float baselineGroundDepth = 0f;
                if (Physics.ComputePenetration(shape.collider, initialShapePosition, initialShapeRotation,
                    obstacle, obstacle.transform.position, obstacle.transform.rotation,
                    out Vector3 baselineNormal, out float baselineDepth)
                    && baselineNormal.y > .85f && baselineDepth <= .04f)
                    baselineGroundDepth = baselineDepth;
                for (int route = 0; route < 2; route++)
                {
                    Vector3 from = route == 0 ? initialPosition : raisedPosition;
                    Vector3 to = route == 0 ? raisedPosition : lowerPosition;
                    Quaternion fromRotation = route == 0 ? initialRotation : raisedRotation;
                    Quaternion toRotation = route == 0 ? raisedRotation : lowerRotation;
                    float maximumTravel = Vector3.Distance(from, to)
                        + Quaternion.Angle(fromRotation, toRotation) * Mathf.Deg2Rad * shape.reach;
                    int steps = Mathf.Max(1, Mathf.CeilToInt(maximumTravel / ClearanceStep));
                    for (int sample = 0; sample <= steps; sample++)
                    {
                        float t = sample / (float)steps;
                        Quaternion rotation = Quaternion.Slerp(fromRotation, toRotation, t);
                        Vector3 position = Vector3.Lerp(from, to, t) + rotation * shape.localPosition;
                        Quaternion shapeRotation = rotation * shape.localRotation;
                        // Dilating the real shape by translated probes bridges the <=2cm
                        // sample gaps, and refuses a close wall before it is penetrated.
                        foreach (Vector3 offset in clearanceOffsets)
                        {
                            if (!Physics.ComputePenetration(shape.collider, position + offset * ClearancePadding,
                                shapeRotation, obstacle, obstacle.transform.position, obstacle.transform.rotation,
                                out Vector3 normal, out float depth)) continue;
                            // Only a shallow existing upward support contact is tolerated.
                            // A terrain wall's horizontal normal is still an obstruction;
                            // deep new penetration cannot be excused as road contact.
                            float probeAllowance = offset == Vector3.zero ? 0f : ClearancePadding;
                            if (normal.y > .85f && depth <= baselineGroundDepth + probeAllowance + .004f) continue;
                            ClearanceBlocker = obstacle;
                            ClearanceSampleProgress = route == 0 ? t : 1f - t;
                            reason = ObstructedLiftMessage;
                            PlacementBlockReason = reason;
                            return false;
                        }
                    }
                }
            }
            reason = string.Empty;
            return true;
        }

        bool IsLiftObstacle(Collider obstacle)
        {
            if (!obstacle || !obstacle.enabled || obstacle.isTrigger || obstacle.transform.IsChildOf(transform)
                || obstacle.attachedRigidbody == body || obstacle is WheelCollider
                || obstacle.GetComponentInParent<LakeFirstPerson>()
                || obstacle.GetComponentInParent<PlayerObjectInteraction>()
                || obstacle.GetComponentInParent<VehicleWheelTool>()
                || obstacle.GetComponentInParent<VehicleWheelItem>()) return false;
            return true;
        }

        bool FindStationaryColumn()
        {
            Vector3 scale = transform.lossyScale;
            Matrix4x4 start = Matrix4x4.TRS(initialPosition, initialRotation, scale);
            Matrix4x4 finish = Matrix4x4.TRS(raisedPosition, raisedRotation, scale);
            Vector3 anchor = transform.InverseTransformPoint(service.jackSupportPoint.position);
            Vector3 midpoint = (start.MultiplyPoint3x4(anchor) + finish.MultiplyPoint3x4(anchor)) * .5f;
            Vector3 across = GroundRotation * Vector3.forward;
            Vector3 along = GroundRotation * Vector3.right;
            float best = float.PositiveInfinity;
            Vector3 bestFoot = default;
            // Search the overlap of the actual underside throughout the complete roll.
            // Full saddle samples prevent accepting a centre that just grazes a mesh edge.
            for (int x = -14; x <= 14; x++)
            for (int z = -2; z <= 2; z++)
            {
                float score = x * x * .0001f + z * z * .0004f;
                if (score >= best) continue;
                Vector3 candidate = midpoint + across * (x * .01f) + along * (z * .02f);
                if (!GroundBelow(candidate, out Vector3 ground)) continue;
                candidate.y = ground.y + .001f;
                float fittedScale = 0f;
                bool valid = true;
                // Refit height after sampling all base corners; no foot penetrates the road.
                for (int pass = 0; pass < 3; pass++)
                {
                    if (!SurfaceContact(start, candidate, out Vector3 initialContact)) { valid = false; break; }
                    fittedScale = (initialContact.y - candidate.y) / Mathf.Max(.001f, collapsedJackHeightSource);
                    if (fittedScale <= .1f || fittedScale > 1f) { valid = false; break; }
                    float baseY = ground.y;
                    for (int a = -1; a <= 1; a += 2)
                    for (int b = -1; b <= 1; b += 2)
                    {
                        Vector3 corner = candidate + (GroundRotation * Vector3.right) * (a * baseFootprintSourceExtents.x * fittedScale)
                            + (GroundRotation * Vector3.forward) * (b * baseFootprintSourceExtents.y * fittedScale);
                        if (!GroundBelow(corner, out Vector3 cornerGround)) { valid = false; break; }
                        baseY = Mathf.Max(baseY, cornerGround.y);
                    }
                    if (!valid) break;
                    candidate.y = baseY + .001f;
                }
                if (!valid) continue;
                for (int route = 0; route < 2 && valid; route++)
                for (int i = 0; i <= 16; i++)
                {
                    float t = i / 16f;
                    Matrix4x4 pose = Matrix4x4.TRS(Vector3.Lerp(route == 0 ? initialPosition : raisedPosition,
                        route == 0 ? raisedPosition : lowerPosition, t),
                        Quaternion.Slerp(route == 0 ? initialRotation : raisedRotation,
                            route == 0 ? raisedRotation : lowerRotation, t), scale);
                    if (!SurfaceContact(pose, candidate, out Vector3 contact)) { valid = false; break; }
                    float height = contact.y - candidate.y;
                    if (height < collapsedJackHeightSource * fittedScale - .002f
                        || height > maximumJackHeightSource * fittedScale - .002f) { valid = false; break; }
                }
                if (!valid) continue;
                best = score;
                bestFoot = candidate;
            }
            if (float.IsPositiveInfinity(best)) return false;
            GroundFoot = bestFoot;
            return true;
        }

        public bool TryGetSupportContact(out Vector3 contact)
            => SurfaceContact(transform.localToWorldMatrix, GroundFoot, out contact);

        bool SurfaceContact(Matrix4x4 pose, Vector3 column, out Vector3 contact)
        {
            contact = default;
            if (supportSurfaceTriangles == null || supportSurfaceTriangles.Length < 3) return false;
            // A level circular saddle first touches the lowest point of the tilted sill;
            // returning that actual rim point avoids claiming centre contact through air.
            float lowestSaddle = float.PositiveInfinity;
            for (int sample = 0; sample < 5; sample++)
            {
                Vector3 origin = column - Vector3.up * .05f;
                if (sample == 1) origin.x += saddleRadius;
                if (sample == 2) origin.x -= saddleRadius;
                if (sample == 3) origin.z += saddleRadius;
                if (sample == 4) origin.z -= saddleRadius;
                float nearest = float.PositiveInfinity;
                for (int i = 0; i + 2 < supportSurfaceTriangles.Length; i += 3)
                {
                    Vector3 a = pose.MultiplyPoint3x4(supportSurfaceTriangles[i]);
                    Vector3 b = pose.MultiplyPoint3x4(supportSurfaceTriangles[i + 1]);
                    Vector3 c = pose.MultiplyPoint3x4(supportSurfaceTriangles[i + 2]);
                    Vector3 e1 = b - a, e2 = c - a;
                    Vector3 cross = Vector3.Cross(Vector3.up, e2);
                    float determinant = Vector3.Dot(e1, cross);
                    if (Mathf.Abs(determinant) < .00000001f) continue;
                    float inverse = 1f / determinant;
                    Vector3 delta = origin - a;
                    float u = Vector3.Dot(delta, cross) * inverse;
                    if (u < -.00001f || u > 1.00001f) continue;
                    Vector3 q = Vector3.Cross(delta, e1);
                    float v = Vector3.Dot(Vector3.up, q) * inverse;
                    if (v < -.00001f || u + v > 1.00001f) continue;
                    float distance = Vector3.Dot(e2, q) * inverse;
                    if (distance >= 0f) nearest = Mathf.Min(nearest, distance);
                }
                if (float.IsPositiveInfinity(nearest)) return false;
                float y = origin.y + nearest;
                if (y < lowestSaddle) { lowestSaddle = y; contact = new Vector3(origin.x, y, origin.z); }
            }
            return true;
        }

        public bool TryGetPreparedGroundPose(out Vector3 foot, out Quaternion rotation)
        {
            foot = GroundFoot; rotation = GroundRotation;
            return prepared || Active;
        }

        bool GroundBelow(Vector3 point, out Vector3 ground)
            => GroundBelow(point, out ground, out _);

        bool GroundBelow(Vector3 point, out Vector3 ground, out Vector3 normal)
        {
            ground = default;
            normal = Vector3.up;
            int count = Physics.RaycastNonAlloc(point + Vector3.up, Vector3.down, groundHits, 3f,
                ~0, QueryTriggerInteraction.Ignore);
            if (count == groundHits.Length) return false;
            float nearest = float.PositiveInfinity;
            for (int i = 0; i < count; i++)
            {
                Collider c = groundHits[i].collider;
                if (!c || c.transform.IsChildOf(transform) || c.GetComponentInParent<PlayerObjectInteraction>()
                    || c.GetComponentInParent<HorrorGrabbable>() || groundHits[i].normal.y < .5f
                    || groundHits[i].distance >= nearest) continue;
                nearest = groundHits[i].distance; ground = groundHits[i].point;
                normal = groundHits[i].normal.normalized;
            }
            return !float.IsPositiveInfinity(nearest);
        }

        public bool PlacePrepared()
        {
            Resolve();
            if (!prepared || Active || !service || !service.JackDeployed) return false;
            Phase = LiftPhase.Placed;
            stability.ForceEvaluateForQA();
            if (!body.isKinematic || !stability.ParkLocked)
            { Phase = LiftPhase.Stowed; prepared = false; return false; }
            elapsed = 0f; Progress = 0f; MotionTimeNormalized = 0f; raiseHeld = false;
            return true;
        }

        public bool BeginRaise()
        {
            if (Phase != LiftPhase.Placed || !prepared || !service || !service.JackDeployed
                || !string.IsNullOrEmpty(service.GetRaiseBlockReason()) || !ValidateLiftClearance(out _)) return false;
            Phase = LiftPhase.Raising;
            prepared = false;
            return true;
        }

        public void SetRaiseHeld(bool held)
        {
            raiseHeld = held;
            if (Phase == LiftPhase.Raising && !held) Phase = LiftPhase.Returning;
            else if (Phase == LiftPhase.Returning && held) Phase = LiftPhase.Raising;
        }

        public bool BeginLower()
        {
            if (!Raised || !service || service.MissingRoadWheel || !service.AllBoltsSecured) return false;
            CalculateLowerPose();
            elapsed = 0f;
            MotionTimeNormalized = 0f;
            lowerPoseReached = false;
            Phase = LiftPhase.Lowering;
            return true;
        }

        void CalculateLowerPose(bool anticipateHealthy = false)
        {
            lowerPosition = initialPosition; lowerRotation = initialRotation;
            radiusChanged = false;
            // Fit the changed contact heights rather than returning a healthy tire into the
            // original flat-tire compression. The existing physical seating owns the remainder.
            float[,] matrix = new float[3, 4];
            for (int i = 0; i < 4; i++)
            {
                float delta = anticipateHealthy ? (i == 1 ? Mathf.Max(startRadii) - startRadii[i] : 0f)
                    : wheels[i] ? wheels[i].radius - startRadii[i] : 0f;
                radiusChanged |= Mathf.Abs(delta) > .001f;
                float[] row = { 1f, wheelLocalCenters[i].x, wheelLocalCenters[i].z };
                for (int a = 0; a < 3; a++)
                {
                    matrix[a, 3] += row[a] * delta;
                    for (int b = 0; b < 3; b++) matrix[a, b] += row[a] * row[b];
                }
            }
            if (!radiusChanged) return;
            for (int c = 0; c < 3; c++)
            {
                int pivot = c;
                for (int r = c + 1; r < 3; r++) if (Mathf.Abs(matrix[r, c]) > Mathf.Abs(matrix[pivot, c])) pivot = r;
                if (Mathf.Abs(matrix[pivot, c]) < .00001f) return;
                for (int j = c; j < 4; j++) { float swap = matrix[c, j]; matrix[c, j] = matrix[pivot, j]; matrix[pivot, j] = swap; }
                float divisor = matrix[c, c];
                for (int j = c; j < 4; j++) matrix[c, j] /= divisor;
                for (int r = 0; r < 3; r++)
                {
                    if (r == c) continue;
                    float factor = matrix[r, c];
                    for (int j = c; j < 4; j++) matrix[r, j] -= factor * matrix[c, j];
                }
            }
            lowerPosition += Vector3.up * matrix[0, 3];
            lowerRotation = Quaternion.AngleAxis(Mathf.Atan(matrix[1, 3]) * Mathf.Rad2Deg, initialRotation * Vector3.forward)
                * Quaternion.AngleAxis(-Mathf.Atan(matrix[2, 3]) * Mathf.Rad2Deg, initialRotation * Vector3.right) * initialRotation;
        }

        void FixedUpdate()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            if (!Active || !body) return;
            if (Phase == LiftPhase.Seating)
            {
                if (stability && stability.ParkLocked && !stability.SuspensionSettling && !stability.SuspensionSettlePending)
                    Phase = LiftPhase.GroundedAwaitPickup;
                return;
            }
            if (Phase == LiftPhase.Raised || Phase == LiftPhase.GroundedAwaitPickup || Phase == LiftPhase.Placed) return;
            if (!body.isKinematic) return;
            if (Phase == LiftPhase.Raising || Phase == LiftPhase.Returning)
            {
                elapsed = Mathf.MoveTowards(elapsed, raiseHeld ? raiseSeconds : 0f,
                    Time.fixedDeltaTime * (raiseHeld ? 1f : raiseSeconds / Mathf.Max(.5f, lowerSeconds)));
                float holdTime = Mathf.Clamp01(elapsed / Mathf.Max(.5f, raiseSeconds));
                MotionTimeNormalized = holdTime;
                Progress = holdTime >= 1f ? 1f : holdTime <= 0f ? 0f
                    : raiseHeightProfile != null && raiseHeightProfile.length > 0
                        ? Mathf.Clamp01(raiseHeightProfile.Evaluate(holdTime)) : Mathf.SmoothStep(0f, 1f, holdTime);
                body.MovePosition(Vector3.Lerp(initialPosition, raisedPosition, Progress));
                body.MoveRotation(Quaternion.Slerp(initialRotation, raisedRotation, Progress));
                if (holdTime >= 1f) { Phase = LiftPhase.Raised; raiseHeld = false; }
                else if (holdTime <= 0f) { Phase = LiftPhase.Placed; prepared = true; }
                return;
            }
            if (Phase == LiftPhase.Lowering && lowerPoseReached)
            {
                // Let the final kinematic MovePosition reach physics before changing body mode.
                if (radiusChanged || (stability && stability.SuspensionSettlePending))
                {
                    Phase = LiftPhase.Seating;
                    stability.RequestSuspensionSettle(.8f);
                }
                else Phase = LiftPhase.GroundedAwaitPickup;
                return;
            }
            bool raising = Phase == LiftPhase.Raising;
            elapsed += Time.fixedDeltaTime;
            float time = Mathf.Clamp01(elapsed / Mathf.Max(.5f, raising ? raiseSeconds : lowerSeconds));
            MotionTimeNormalized = time;
            AnimationCurve profile = raising ? raiseHeightProfile : lowerHeightProfile;
            float blend = profile != null && profile.length > 0
                ? Mathf.Clamp01(profile.Evaluate(time)) : time * time * (3f - 2f * time);
            // Exact endpoints avoid accumulating a pose offset from an imprecise authored key.
            if (time >= 1f) blend = 1f;
            Progress = raising ? blend : 1f - blend;
            body.MovePosition(Vector3.Lerp(raising ? initialPosition : raisedPosition, raising ? raisedPosition : lowerPosition, blend));
            body.MoveRotation(Quaternion.Slerp(raising ? initialRotation : raisedRotation, raising ? raisedRotation : lowerRotation, blend));
            if (time < 1f) return;
            if (raising) { Phase = LiftPhase.Raised; return; }
            Progress = 0f;
            lowerPoseReached = true;
        }

        public void CompletePickup()
        {
            if (Phase != LiftPhase.GroundedAwaitPickup) return;
            Phase = LiftPhase.Stowed; Progress = 0f; MotionTimeNormalized = 0f;
            raiseHeld = false;
            routePrepared = false;
            PlacementBlockReason = string.Empty;
            ClearanceBlocker = null;
        }

        public void ApplyOnlineReplica(LiftPhase phase, float progress, float motionTime, Vector3 foot, Quaternion groundRotation)
        {
            Phase = phase; Progress = Mathf.Clamp01(progress); MotionTimeNormalized = Mathf.Clamp01(motionTime);
            GroundFoot = foot; GroundRotation = groundRotation; raiseHeld = false;
            // Body and visual tool poses arrive through the separate pose snapshot.
        }

        void OnDisable()
        {
            // A disabled component never releases a suspended vehicle into dynamic physics.
            // Service still sees the active phase and keeps the car parked until re-enabled.
            prepared = false;
            routePrepared = false;
        }
    }
}

