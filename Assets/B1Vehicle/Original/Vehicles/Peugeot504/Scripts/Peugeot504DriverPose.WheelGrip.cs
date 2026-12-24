using System;
using System.Collections.Generic;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    public sealed partial class Peugeot504DriverPose
    {
        // Authored by the explicit fit operation below, never fitted in LateUpdate.
        // Deltas follow CurlFingers' existing wheel pose; other grips have zero weight.
        [SerializeField, HideInInspector] Quaternion[] wheelFingerLeftProfile;
        [SerializeField, HideInInspector] Quaternion[] wheelFingerRightProfile;
        [SerializeField, HideInInspector] Vector3 wheelFingerLeftPosition;
        [SerializeField, HideInInspector] Vector3 wheelFingerRightPosition;
        [SerializeField, HideInInspector] Quaternion wheelFingerLeftRotation = Quaternion.identity;
        [SerializeField, HideInInspector] Quaternion wheelFingerRightRotation = Quaternion.identity;
        [Serializable]
        public sealed class WheelFingerPose
        {
            public float steer;
            public Quaternion[] left, right;
            public Vector3 leftPosition, rightPosition;
            public Quaternion leftRotation = Quaternion.identity, rightRotation = Quaternion.identity;
        }
        [HideInInspector] public WheelFingerPose[] wheelFingerSteeringProfiles;

        void WheelProfilePair(out WheelFingerPose low, out WheelFingerPose high, out float blend)
        {
            low = high = null; blend = 0f;
            if (wheelFingerSteeringProfiles == null || wheelFingerSteeringProfiles.Length == 0) return;
            float steer = vehicle ? vehicle.CurrentSteerInput : 0f;
            low = high = wheelFingerSteeringProfiles[0];
            for (int i = 1; i < wheelFingerSteeringProfiles.Length; i++)
            {
                high = wheelFingerSteeringProfiles[i];
                if (steer <= high.steer)
                { blend = Mathf.InverseLerp(low.steer, high.steer, steer); return; }
                low = high;
            }
        }

        void ApplyWheelContactFit(bool left, ref Vector3 point)
        {
            if (!vehicle || !vehicle.steeringWheelVisual) return;
            WheelProfilePair(out var low, out var high, out float blend);
            Vector3 offset = low == null ? (left ? wheelFingerLeftPosition : wheelFingerRightPosition)
                : Vector3.Lerp(left ? low.leftPosition : low.rightPosition, left ? high.leftPosition : high.rightPosition, blend);
            point += vehicle.steeringWheelVisual.TransformVector(offset);
        }

        void ApplyWheelFrameFit(bool left, ref Quaternion frame)
        {
            WheelProfilePair(out var low, out var high, out float blend);
            Quaternion correction = low == null ? (left ? wheelFingerLeftRotation : wheelFingerRightRotation)
                : Quaternion.Slerp(left ? low.leftRotation : low.rightRotation,
                    left ? high.leftRotation : high.rightRotation, blend);
            if (Quaternion.Dot(correction, correction) > .5f) frame *= correction;
        }
        Transform[] wheelFingerLeftBones, wheelFingerRightBones;
        Animator wheelFingerProfileAnimator;

        public void ApplyWheelFingerProfiles(float leftWeight, float rightWeight)
        {
            if (!animator || seatIndex != 0) return;
            CacheWheelFingerBones();
            WheelProfilePair(out var low, out var high, out float blend);
            if (low != null)
            {
                ApplyWheelFingerProfilePair(wheelFingerLeftBones, low.left, high.left, blend, leftWeight);
                ApplyWheelFingerProfilePair(wheelFingerRightBones, low.right, high.right, blend, rightWeight);
                return;
            }
            ApplyWheelFingerProfile(wheelFingerLeftBones, wheelFingerLeftProfile, leftWeight);
            ApplyWheelFingerProfile(wheelFingerRightBones, wheelFingerRightProfile, rightWeight);
        }

        static void ApplyWheelFingerProfilePair(Transform[] bones, Quaternion[] low, Quaternion[] high, float blend, float weight)
        {
            if (weight <= .001f || low == null || high == null || low.Length != 15 || high.Length != 15) return;
            for (int i = 0; i < bones.Length; i++)
                if (bones[i]) bones[i].localRotation *= Quaternion.Slerp(Quaternion.identity,
                    Quaternion.Slerp(low[i], high[i], blend), Mathf.Clamp01(weight));
        }

        static void ApplyWheelFingerProfile(Transform[] bones, Quaternion[] profile, float weight)
        {
            if (weight <= .001f || profile == null || profile.Length != 15) return;
            for (int i = 0; i < bones.Length; i++)
                if (bones[i]) bones[i].localRotation *= Quaternion.Slerp(Quaternion.identity, profile[i], Mathf.Clamp01(weight));
        }

        public void ClearWheelFingerProfilesForQA()
        {
            wheelFingerLeftProfile = wheelFingerRightProfile = null;
            wheelFingerLeftPosition = wheelFingerRightPosition = Vector3.zero;
            wheelFingerLeftRotation = wheelFingerRightRotation = Quaternion.identity;
            wheelFingerSteeringProfiles = null;
        }

        void CacheWheelFingerBones()
        {
            if (wheelFingerProfileAnimator == animator && wheelFingerLeftBones != null) return;
            wheelFingerProfileAnimator = animator;
            wheelFingerLeftBones = WheelFingerBones(true);
            wheelFingerRightBones = WheelFingerBones(false);
        }

        Transform[] WheelFingerBones(bool left)
        {
            var result = new Transform[15];
            string side = left ? "Left" : "Right";
            string[] fingers = { "Thumb", "Index", "Middle", "Ring", "Little" };
            string[] joints = { "Proximal", "Intermediate", "Distal" };
            for (int f = 0; f < fingers.Length; f++)
                for (int j = 0; j < joints.Length; j++)
                    result[f * 3 + j] = animator.GetBoneTransform((HumanBodyBones)Enum.Parse(typeof(HumanBodyBones), side + fingers[f] + joints[j]));
            return result;
        }

        [Serializable]
        public sealed class WheelFingerFitResult
        {
            public bool left, improved, clear, continuation, retainedPrior, marginReady;
            public int evaluations, beforeInside, afterInside, beforeCrossings, afterCrossings;
            public float beforeDepth, afterDepth, beforePadGap, afterPadGap, beforeReachError, afterReachError,
                beforeCrossingDepth, afterCrossingDepth, beforeContactGap, afterContactGap,
                beforeMinimumGap, afterMinimumGap, seconds;
            public float[] muscles;
            public float[] position;
            public float[] rotation, rotationAngles;
            public int[][] padVertexIds;
            public string message;
        }

        /// <summary>
        /// Explicit authoring/QA operation at a stable neutral wheel contact, with
        /// profile application disabled. CPU BakeMesh and bounded coordinate search
        /// are confined to this call. The caller saves the resulting serialized profile
        /// and verifies intermediate/full-lock steering and all return transitions.
        /// </summary>
        public WheelFingerFitResult FitWheelFingerProfileForQA(bool left, int passes = 3, WheelFingerFitResult prior = null)
        {
            var result = new WheelFingerFitResult { left = left };
            if (!animator || !animator.isHuman || poseHandler == null || !vehicle || !vehicle.steeringWheelVisual
                || seatIndex != 0 || GearReachWeight > .001f || HandbrakeReachWeight > .001f
                || DashboardReachWeight > .001f || WindowReachWeight > .001f || ExternalHandWeight > .001f)
            {
                result.message = "Fit requires the driver at stable wheel contact with no active hand gesture.";
                return result;
            }
            Quaternion[] existingProfile = left ? wheelFingerLeftProfile : wheelFingerRightProfile;
            if ((existingProfile != null && existingProfile.Length == 15)
                || (wheelFingerSteeringProfiles != null && wheelFingerSteeringProfiles.Length > 0))
            {
                result.message = "Clear profiles, allow a fresh base-pose frame, then fit; do not calibrate an already corrected pose.";
                return result;
            }
            MeshFilter wheel = vehicle.steeringWheelVisual.GetComponent<MeshFilter>();
            SkinnedMeshRenderer skin = null;
            foreach (var renderer in animator.GetComponentsInChildren<SkinnedMeshRenderer>())
                if (renderer.name.StartsWith("Hands_", StringComparison.Ordinal)) { skin = renderer; break; }
            if (!wheel || !wheel.sharedMesh || !wheel.sharedMesh.isReadable || !skin || !skin.sharedMesh)
            {
                result.message = "Readable wheel mesh and actual Hands_ skinned renderer are required.";
                return result;
            }

            CacheWheelFingerBones();
            Transform[] fingers = left ? wheelFingerLeftBones : wheelFingerRightBones;
            foreach (var bone in fingers) if (!bone) { result.message = "Incomplete humanoid finger chain."; return result; }
            var all = animator.GetComponentsInChildren<Transform>();
            var rotations = new Quaternion[all.Length];
            var positions = new Vector3[all.Length];
            var scales = new Vector3[all.Length];
            var isFinger = new bool[all.Length];
            var baseline = new Quaternion[15];
            for (int i = 0; i < 15; i++) baseline[i] = fingers[i].localRotation;
            for (int i = 0; i < all.Length; i++)
            {
                rotations[i] = all[i].localRotation; positions[i] = all[i].localPosition; scales[i] = all[i].localScale;
                isFinger[i] = Array.IndexOf(fingers, all[i]) >= 0;
            }
            var seed = new HumanPose();
            poseHandler.GetHumanPose(ref seed);
            float[] original = (float[])seed.muscles.Clone();
            var indices = new List<int>();
            string prefix = left ? "Left" : "Right";
            foreach (int i in fingerMuscles)
                if (HumanTrait.MuscleName[i].StartsWith(prefix, StringComparison.Ordinal)) indices.Add(i);
            var values = new float[indices.Count];
            for (int i = 0; i < values.Length; i++) values[i] = original[indices[i]];
            bool continuation = prior != null;
            if (continuation && (!prior.clear || prior.left != left || prior.muscles == null
                || prior.muscles.Length != values.Length || prior.position == null || prior.position.Length != 3
                || prior.rotationAngles == null || prior.rotationAngles.Length != 3))
            {
                result.message = "Continuation requires a clear result for this same hand, with muscles, wheel-local position and calibrated frame angles.";
                return result;
            }
            result.continuation = continuation;
            var baked = new Mesh { name = "WheelFingerFit_Temporary" };
            float start = Time.realtimeSinceStartup;
            Transform handBone = left ? leftArm.end : rightArm.end;
            Limb fittingArm = left ? leftArm : rightArm;
            Vector3 originalContactMarker = fittingArm.contactInBone;
            Vector3 referenceCavity = originalContactMarker;
            Vector3 radialCorrectionWorld = Vector3.zero;
            if (TryHandCavity(left, out Vector3 baseCavity))
            {
                referenceCavity = handBone.InverseTransformPoint(baseCavity);
                radialCorrectionWorld = handBone.TransformVector(referenceCavity - originalContactMarker);
            }
            Vector3 originalHand = handBone.position;
            WheelGrip(left, out Vector3 originalContact, out Quaternion originalFrame);
            Vector3 translation = Vector3.zero;
            Vector3 frameAngles = Vector3.zero;
            Vector3 neighborTranslation = continuation ? vehicle.steeringWheelVisual.TransformVector(
                new Vector3(prior.position[0], prior.position[1], prior.position[2])) : Vector3.zero;
            Vector3 neighborAngles = continuation ? new Vector3(prior.rotationAngles[0], prior.rotationAngles[1], prior.rotationAngles[2]) : Vector3.zero;
            if (continuation)
            {
                Array.Copy(prior.muscles, values, values.Length);
                translation = neighborTranslation; frameAngles = neighborAngles;
            }
            Quaternion FrameCorrection() => Quaternion.AngleAxis(frameAngles.x, Vector3.right)
                * Quaternion.AngleAxis(frameAngles.y, Vector3.up) * Quaternion.AngleAxis(frameAngles.z, Vector3.forward);
            try
            {
                var surface = new WheelFingerSurface(wheel.sharedMesh, wheel.transform.localToWorldMatrix);
                var samples = new WheelFingerSamples(skin, fingers, left, baked);
                result.padVertexIds = samples.PadVertexIds;
                WheelFingerScore Evaluate()
                {
                    Array.Copy(original, seed.muscles, original.Length);
                    for (int i = 0; i < values.Length; i++) seed.muscles[indices[i]] = values[i];
                    poseHandler.SetHumanPose(ref seed);
                    // HumanPose is used only as an anatomically calibrated finger
                    // mapper. Restore every other bone, and every bone length.
                    for (int i = 0; i < all.Length; i++)
                    {
                        if (!isFinger[i]) all[i].localRotation = rotations[i];
                        all[i].localPosition = positions[i]; all[i].localScale = scales[i];
                    }
                    // Evaluate the exact runtime arm solve. Never translate the
                    // wrist bone locally or authorize an unreachable hand pose.
                    Quaternion correctedFrame = originalFrame * FrameCorrection();
                    // WheelPalmContact keeps its radial clearance in world space
                    // while the wrist rotates. Reproduce that same marker, rather
                    // than rotating the old 8 mm term along with the hand.
                    Vector3 localRadial = Quaternion.Inverse(correctedFrame * fittingArm.frameToBone) * radialCorrectionWorld;
                    Vector3 handScale = handBone.lossyScale;
                    for (int axis = 0; axis < 3; axis++) localRadial[axis] /= Mathf.Max(.0001f, handScale[axis]);
                    fittingArm.contactInBone = referenceCavity - localRadial;
                    if (spine)
                    {
                        spine.rotation = Quaternion.AngleAxis(-CurrentSteeringReachLean, transform.right) * spine.rotation;
                        WheelGrip(!left, out Vector3 otherPoint, out Quaternion otherFrame);
                        float lean = SteeringReachLean(transform.right,
                            left ? originalContact + translation : otherPoint,
                            left ? correctedFrame : otherFrame, true,
                            left ? otherPoint : originalContact + translation,
                            left ? otherFrame : correctedFrame, true);
                        spine.rotation = Quaternion.AngleAxis(lean, transform.right) * spine.rotation;
                    }
                    float reachError = SolveContact(fittingArm, originalContact + translation,
                        correctedFrame, transform.TransformDirection(left
                            ? new Vector3(-.45f, -.65f, -.1f) : new Vector3(.5f, -.65f, -.1f)), 1f);
                    result.evaluations++;
                    WheelFingerScore score = samples.Evaluate(surface, baked);
                    float deviation = 0f;
                    for (int i = 0; i < values.Length; i++)
                        deviation += Mathf.Pow(values[i] - original[indices[i]], 2f);
                    if (continuation)
                    {
                        float neighborDeviation = 0f;
                        for (int i = 0; i < values.Length; i++) neighborDeviation += Mathf.Pow(values[i] - prior.muscles[i], 2f);
                        score.cost += neighborDeviation * .01f + (translation - neighborTranslation).sqrMagnitude * 10f
                            + (frameAngles - neighborAngles).sqrMagnitude * .00002f;
                    }
                    else
                    {
                        score.cost += deviation * .0001f + translation.sqrMagnitude * .1f;
                        score.cost += frameAngles.sqrMagnitude * .0000002f;
                    }
                    score.reachError = reachError;
                    score.cost += Mathf.Max(0f, reachError - .001f) * 10000f;
                    return score;
                }

                WheelFingerScore first = Evaluate(), best = first, globalBest = first;
                result.retainedPrior = continuation && WheelScoreFeasible(first) && first.minimumGap >= .0003f;
                float[] globalValues = (float[])values.Clone();
                Vector3 globalTranslation = translation;
                Vector3 globalAngles = frameAngles;
                Transform wt = vehicle.steeringWheelVisual;
                Vector3 normal = Vector3.Cross(wt.TransformVector(Vector3.right), wt.TransformVector(Vector3.up)).normalized;
                Vector3 radial = Vector3.ProjectOnPlane(originalHand - wt.position, normal).normalized;
                Vector3 tangent = Vector3.Cross(normal, radial).normalized;
                Vector3[] axes = { radial, normal, tangent };
                passes = Mathf.Clamp(passes, 1, 7);
                // Independent curl moves can be trapped when a proximal and its
                // following joints must open together to pass around the tube.
                // Deterministic fist and open-knuckle wrap families avoid random
                // pose search. The latter keeps PIP/DIP curled around the tube.
                string[] fingerNames = { "Thumb", "Index", "Middle", "Ring", "Little" };
                var curlBlocks = new List<int[]>();
                foreach (string finger in fingerNames)
                {
                    var block = new List<int>();
                    for (int i = 0; i < indices.Count; i++)
                        if (HumanTrait.MuscleName[indices[i]].Contains(finger)
                            && HumanTrait.MuscleName[indices[i]].Contains("Stretched")) block.Add(i);
                    curlBlocks.Add(block.ToArray());
                }
                int seedCount = result.retainedPrior ? 0 : continuation ? 1 : 7;
                for (int seedIndex = 0; seedIndex < seedCount; seedIndex++)
                {
                    for (int i = 0; i < values.Length; i++) values[i] = original[indices[i]];
                    translation = Vector3.zero;
                    frameAngles = Vector3.zero;
                    if (continuation)
                    {
                        Array.Copy(prior.muscles, values, values.Length);
                        translation = neighborTranslation; frameAngles = neighborAngles;
                    }
                    else if (seedIndex > 0 && seedIndex < 4)
                    {
                        float curl = seedIndex == 1 ? -.8f : seedIndex == 2 ? -.5f : -.2f;
                        for (int f = 1; f < curlBlocks.Count; f++)
                            foreach (int index in curlBlocks[f]) values[index] = curl;
                    }
                    else if (seedIndex >= 4)
                    {
                        float proximal = seedIndex == 4 ? .45f : seedIndex == 5 ? .7f : .9f;
                        for (int f = 1; f < curlBlocks.Count; f++)
                            foreach (int index in curlBlocks[f])
                            {
                                string name = HumanTrait.MuscleName[indices[index]];
                                values[index] = name.Contains(" 1 Stretched") ? proximal
                                    : name.Contains(" 2 Stretched") ? -.95f : -.9f;
                            }
                    }
                    best = Evaluate();
                    for (int pass = 0; pass < passes; pass++)
                    {
                    // These axes belong to the calibrated palm frame, not an
                    // arbitrary bone Euler convention. Runtime multiplies the
                    // same saved quaternion after constructing its wheel frame.
                    float angleStep = (continuation ? 5f : 20f) / Mathf.Pow(2f, pass);
                    for (int axis = 0; axis < 3; axis++)
                    {
                        Vector3 previous = frameAngles, winner = previous;
                        for (int sign = -1; sign <= 1; sign += 2)
                        {
                            frameAngles = previous;
                            frameAngles[axis] = Mathf.Clamp(previous[axis] + sign * angleStep, -35f, 35f);
                            WheelFingerScore score = Evaluate();
                            if (WheelScoreBetter(score, best)) { best = score; winner = frameAngles; }
                        }
                        frameAngles = winner;
                    }
                    // Fit the whole hand envelope as well as its joints. A
                    // finger-only fit cannot escape a spoke through its palm.
                    float moveStep = (continuation ? .004f : .016f) / Mathf.Pow(2f, pass);
                    foreach (Vector3 axis in axes)
                    {
                        Vector3 previous = translation, winner = previous;
                        for (int sign = -1; sign <= 1; sign += 2)
                        {
                            translation = previous + axis * (sign * moveStep);
                            if (translation.magnitude > .06f) continue;
                            WheelFingerScore score = Evaluate();
                            if (WheelScoreBetter(score, best)) { best = score; winner = translation; }
                        }
                        translation = winner;
                    }
                    float step = (continuation ? .125f : .5f) / Mathf.Pow(2f, pass);
                    foreach (int[] block in curlBlocks)
                    {
                        float[] previous = (float[])values.Clone();
                        float[] winner = previous;
                        foreach (int sign in new[] { -1, 1 })
                        {
                            Array.Copy(previous, values, values.Length);
                            foreach (int index in block) values[index] = Mathf.Clamp(previous[index] + sign * step, -1f, 1f);
                            WheelFingerScore score = Evaluate();
                            if (WheelScoreBetter(score, best)) { best = score; winner = (float[])values.Clone(); }
                        }
                        Array.Copy(winner, values, values.Length);
                    }
                    for (int i = 0; i < values.Length; i++)
                    {
                        float previous = values[i], winner = previous;
                        // Coupled seeds/blocks provide the larger wrap changes;
                        // individual joints refine that shape without an arbitrary
                        // nearly straight .75 muscle jump.
                        int trials = 2;
                        for (int trial = 0; trial < trials; trial++)
                        {
                            float candidate = previous + (trial == 0 ? -step : step);
                            if (HumanTrait.MuscleName[indices[i]].Contains("Spread"))
                                candidate = Mathf.Clamp(candidate, original[indices[i]] - .5f, original[indices[i]] + .5f);
                            values[i] = Mathf.Clamp(candidate, -1f, 1f);
                            if (Mathf.Abs(values[i] - previous) < .001f) continue;
                            WheelFingerScore score = Evaluate();
                            if (WheelScoreBetter(score, best)) { best = score; winner = values[i]; }
                        }
                        values[i] = winner;
                    }
                    }
                    best = Evaluate();
                    if (WheelScoreBetter(best, globalBest))
                    {
                        globalBest = best; globalValues = (float[])values.Clone(); globalTranslation = translation;
                        globalAngles = frameAngles;
                    }
                }
                Array.Copy(globalValues, values, values.Length); translation = globalTranslation; frameAngles = globalAngles;
                best = Evaluate();
                var profile = new Quaternion[15];
                for (int i = 0; i < 15; i++) profile[i] = Quaternion.Inverse(baseline[i]) * fingers[i].localRotation;
                if (left) wheelFingerLeftProfile = profile; else wheelFingerRightProfile = profile;
                Vector3 localTranslation = wt.InverseTransformVector(translation);
                if (left) wheelFingerLeftPosition = localTranslation; else wheelFingerRightPosition = localTranslation;
                Quaternion correction = FrameCorrection();
                if (left) wheelFingerLeftRotation = correction; else wheelFingerRightRotation = correction;
                result.position = new[] {localTranslation.x, localTranslation.y, localTranslation.z};
                result.rotation = new[] { correction.x, correction.y, correction.z, correction.w };
                result.rotationAngles = new[] { frameAngles.x, frameAngles.y, frameAngles.z };
                result.improved = WheelScoreBetter(best, first);
                result.clear = WheelScoreFeasible(best);
                result.marginReady = result.clear && best.minimumGap >= .0003f;
                result.beforeInside = first.inside; result.afterInside = best.inside;
                result.beforeCrossings = first.crossings; result.afterCrossings = best.crossings;
                result.beforeDepth = first.depth; result.afterDepth = best.depth;
                result.beforePadGap = first.padGap; result.afterPadGap = best.padGap;
                result.beforeContactGap = first.contactGap; result.afterContactGap = best.contactGap;
                result.beforeMinimumGap = first.minimumGap; result.afterMinimumGap = best.minimumGap;
                result.beforeReachError = first.reachError; result.afterReachError = best.reachError;
                result.beforeCrossingDepth = first.crossingDepth; result.afterCrossingDepth = best.crossingDepth;
                result.muscles = values;
                result.message = result.clear ? "Finite surface crossings clear at this sampled pose; volume inside/depth unsupported (-1). Inspect shape and steering sweep before saving."
                    : "Residual surface crossing/contact/reach gap: candidate only. Volume inside/depth unsupported (-1). Do not certify or add radial offsets.";
                if (result.retainedPrior) result.message = "Retained the unchanged neighboring grasp: already clear at this sampled steering state. " + result.message;
                if (result.clear && !result.marginReady) result.message = "Surface crossings clear, but the .3 mm safety margin is not met. " + result.message;
            }
            catch (Exception error) { result.message = error.ToString(); }
            finally
            {
                fittingArm.contactInBone = originalContactMarker;
                Array.Copy(original, seed.muscles, original.Length);
                poseHandler.SetHumanPose(ref seed);
                for (int i = 0; i < all.Length; i++)
                {
                    all[i].localRotation = rotations[i]; all[i].localPosition = positions[i]; all[i].localScale = scales[i];
                }
                if (Application.isPlaying) Destroy(baked); else DestroyImmediate(baked);
                result.seconds = Time.realtimeSinceStartup - start;
            }
            return result;
        }

        struct WheelFingerScore { public float cost, depth, padGap, contactGap, reachError, crossingDepth, minimumGap; public int inside, crossings; public float[] pads; public int[][] padVertexIds; }

        static bool WheelScoreBetter(WheelFingerScore candidate, WheelFingerScore current)
        {
            bool a = WheelScoreFeasible(candidate), b = WheelScoreFeasible(current);
            if (a != b) return a;
            if (a && b)
            {
                bool candidateMargin = candidate.minimumGap >= .0003f, currentMargin = current.minimumGap >= .0003f;
                if (candidateMargin != currentMargin) return candidateMargin;
            }
            if (candidate.cost < current.cost - 1e-9f) return true;
            return Mathf.Abs(candidate.cost - current.cost) <= 1e-9f && candidate.crossings < current.crossings;
        }

        static bool WheelScoreFeasible(WheelFingerScore score)
            => score.crossings == 0 && score.contactGap < .012f && score.reachError < .001f;

        sealed class WheelFingerSamples
        {
            readonly SkinnedMeshRenderer renderer;
            readonly int[] selected, distalGroup;
            readonly int[] edges;
            readonly int[] selectedTriangles;
            readonly int[][] padVertices = new int[5][];
            public int[][] PadVertexIds => padVertices;
            readonly List<Vector3> vertices = new List<Vector3>();
            readonly Vector3[] world;
            readonly float[] padDistances = new float[5];

            public WheelFingerSamples(SkinnedMeshRenderer renderer, Transform[] fingers, bool left, Mesh baked)
            {
                this.renderer = renderer;
                renderer.BakeMesh(baked, true);
                var weights = renderer.sharedMesh.boneWeights;
                var bones = renderer.bones;
                var chosen = new List<int>(); var groups = new List<int>();
                var mask = new bool[baked.vertexCount];
                string side = left ? ".l" : ".r";
                for (int i = 0; i < weights.Length; i++)
                {
                    BoneWeight w = weights[i];
                    int[] ids = { w.boneIndex0, w.boneIndex1, w.boneIndex2, w.boneIndex3 };
                    float[] amounts = { w.weight0, w.weight1, w.weight2, w.weight3 };
                    float hand = 0f, best = 0f; int group = -1;
                    for (int k = 0; k < 4; k++)
                    {
                        if (ids[k] < 0 || ids[k] >= bones.Length || !bones[ids[k]]) continue;
                        string name = bones[ids[k]].name;
                        if (name.EndsWith(side, StringComparison.Ordinal) && (name.StartsWith("hand.") || name.StartsWith("c_"))) hand += amounts[k];
                        for (int f = 0; f < 5; f++)
                            if (bones[ids[k]] == fingers[f * 3 + 2] && amounts[k] > best) { group = f; best = amounts[k]; }
                    }
                    if (hand < .05f) continue;
                    chosen.Add(i); groups.Add(best >= .2f ? group : -1); mask[i] = true;
                }
                selected = chosen.ToArray(); distalGroup = groups.ToArray(); world = new Vector3[baked.vertexCount];
                baked.GetVertices(vertices);
                // Define pads in the bind/reference geometry, never the currently
                // curled pose. Extrapolating intermediate→distal in a posed hand
                // points along the preceding phalanx when DIP is bent, and would
                // select different skin IDs in authoring and runtime review.
                var bindposes = renderer.sharedMesh.bindposes;
                if (bindposes.Length != bones.Length) throw new InvalidOperationException("Incomplete skin bindposes.");
                var skinMatrices = new Matrix4x4[bones.Length];
                var restOrigins = new Vector3[bones.Length];
                for (int i = 0; i < bones.Length; i++)
                {
                    if (bones[i]) skinMatrices[i] = bones[i].localToWorldMatrix * bindposes[i];
                    restOrigins[i] = bindposes[i].inverse.MultiplyPoint3x4(Vector3.zero);
                }
                int BoneIndex(Transform bone)
                {
                    int id = Array.IndexOf(bones, bone);
                    if (id < 0) throw new InvalidOperationException("Finger reference bone absent from skin.");
                    return id;
                }
                Vector3 RestOrigin(Transform bone) => restOrigins[BoneIndex(bone)];
                int handId = -1;
                for (int i = 0; i < bones.Length; i++)
                    if (bones[i] && bones[i].name == "hand" + side) { handId = i; break; }
                if (handId < 0) throw new InvalidOperationException("Reference hand bone absent from skin.");
                Vector3 restHand = restOrigins[handId];
                Vector3 referenceHeading = RestOrigin(fingers[6]) - restHand;
                Vector3 referencePalm = Vector3.Cross(RestOrigin(fingers[3]) - RestOrigin(fingers[12]), referenceHeading).normalized;
                if (Vector3.Dot(referencePalm, RestOrigin(fingers[0]) - restHand) < 0f) referencePalm = -referencePalm;
                var restVertices = new Vector3[vertices.Count];
                Matrix4x4 rendererMatrix = renderer.transform.localToWorldMatrix;
                foreach (int id in selected)
                {
                    BoneWeight w = weights[id];
                    int[] ids = { w.boneIndex0, w.boneIndex1, w.boneIndex2, w.boneIndex3 };
                    float[] amounts = { w.weight0, w.weight1, w.weight2, w.weight3 };
                    Matrix4x4 skinning = Matrix4x4.zero;
                    for (int k = 0; k < 4; k++)
                    {
                        if (amounts[k] <= 0f) continue;
                        if (ids[k] < 0 || ids[k] >= skinMatrices.Length || !bones[ids[k]])
                            throw new InvalidOperationException("Invalid weighted skin bone.");
                        Matrix4x4 matrix = skinMatrices[ids[k]];
                        for (int row = 0; row < 4; row++)
                            for (int column = 0; column < 4; column++) skinning[row, column] += matrix[row, column] * amounts[k];
                    }
                    if (Mathf.Abs(skinning.determinant) < 1e-10f) throw new InvalidOperationException("Singular reference skin reconstruction.");
                    // world = sum(weight * boneWorld * bindpose) * referenceVertex.
                    restVertices[id] = skinning.inverse.MultiplyPoint3x4(rendererMatrix.MultiplyPoint3x4(vertices[id]));
                }
                for (int f = 0; f < 5; f++)
                {
                    string fingerName = new[] { "Thumb", "Index", "Middle", "Ring", "Little" }[f];
                    Vector3 distal = RestOrigin(fingers[f * 3 + 2]);
                    Vector3 intermediate = RestOrigin(fingers[f * 3 + 1]);
                    Vector3 tip = distal + (distal - intermediate) * .70f;
                    var candidates = new List<int>();
                    for (int i = 0; i < selected.Length; i++)
                        if (distalGroup[i] == f) candidates.Add(selected[i]);
                    candidates.Sort((a, b) =>
                    {
                        // Inverse skinning has float roundoff; stable reference
                        // distance bins prevent symmetric tip vertices swapping IDs.
                        int da = Mathf.RoundToInt((restVertices[a] - tip).magnitude * 100000f);
                        int db = Mathf.RoundToInt((restVertices[b] - tip).magnitude * 100000f);
                        int comparison = da.CompareTo(db);
                        if (comparison != 0) return comparison;
                        // The opposed thumb has a different pad plane. For the
                        // other fingers palm direction is only a symmetric-tip
                        // tie-break; it may never discard a valid distal patch.
                        if (fingerName != "Thumb" && referencePalm.sqrMagnitude > .5f)
                        {
                            bool ap = Vector3.Dot(restVertices[a] - tip, referencePalm) > 0f;
                            bool bp = Vector3.Dot(restVertices[b] - tip, referencePalm) > 0f;
                            if (ap != bp) return ap ? -1 : 1;
                        }
                        return a.CompareTo(b);
                    });
                    if (candidates.Count < 3) throw new InvalidOperationException(
                        "Missing designated reference distal pad skin for " + (left ? "Left " : "Right ")
                        + fingerName + ": " + candidates.Count + " eligible vertices.");
                    padVertices[f] = candidates.GetRange(0, Mathf.Min(3, candidates.Count)).ToArray();
                }
                var unique = new HashSet<ulong>(); var edgeList = new List<int>();
                var triangleList = new List<int>();
                int[] triangles = baked.triangles;
                for (int i = 0; i < triangles.Length; i += 3)
                {
                    if (mask[triangles[i]] || mask[triangles[i + 1]] || mask[triangles[i + 2]])
                    { triangleList.Add(triangles[i]); triangleList.Add(triangles[i + 1]); triangleList.Add(triangles[i + 2]); }
                    for (int k = 0; k < 3; k++)
                    {
                        int a = triangles[i + k], b = triangles[i + (k + 1) % 3];
                        if (!mask[a] && !mask[b]) continue;
                        ulong key = ((ulong)(uint)Mathf.Min(a, b) << 32) | (uint)Mathf.Max(a, b);
                        if (unique.Add(key)) { edgeList.Add(a); edgeList.Add(b); }
                    }
                }
                edges = edgeList.ToArray();
                selectedTriangles = triangleList.ToArray();
                if (selected.Length == 0) throw new InvalidOperationException("No weighted hand skin vertices found.");
            }

            public WheelFingerScore Evaluate(WheelFingerSurface surface, Mesh baked)
            {
                // Root's frozen-frame render A/B established that this live rig
                // matches BakeMesh(true) plus the complete renderer matrix.
                // Keep authoring and runtime-review sampling identical to pixels.
                renderer.BakeMesh(baked, true);
                baked.GetVertices(vertices);
                Matrix4x4 matrix = renderer.transform.localToWorldMatrix;
                for (int i = 0; i < vertices.Count; i++) world[i] = matrix.MultiplyPoint3x4(vertices[i]);
                var score = new WheelFingerScore { inside = -1, depth = -1f };
                for (int f = 0; f < 5; f++)
                {
                    Vector3 pad = Vector3.zero;
                    foreach (int id in padVertices[f]) pad += world[id];
                    pad /= padVertices[f].Length;
                    // Thumb/index oppose around the rim; the remaining fingers
                    // may also rest naturally on a spoke. Every skin surface still
                    // undergoes the same bidirectional crossing validation.
                    padDistances[f] = surface.Distance(pad, f <= 1);
                }
                float depthSquared = 0f, maximumDepth = 0f;
                for (int i = 0; i < edges.Length; i += 2)
                {
                    float depth = surface.CrossingDepth(world[edges[i]], world[edges[i + 1]]);
                    if (depth <= 0f) continue;
                    score.crossings++; depthSquared += depth * depth; maximumDepth = Mathf.Max(maximumDepth, depth);
                }
                for (int i = 0; i < selectedTriangles.Length; i += 3)
                {
                    float depth = surface.WheelEdgeCrossingDepth(world[selectedTriangles[i]], world[selectedTriangles[i + 1]],
                        world[selectedTriangles[i + 2]]);
                    if (depth <= 0f) continue;
                    score.crossings++; depthSquared += depth * depth; maximumDepth = Mathf.Max(maximumDepth, depth);
                }
                // The authored wheel contains open components, so volume/parity
                // is unsupported. Actual edge crossing depths provide continuous
                // guidance; zero crossings remains a final hard feasibility test.
                score.cost = depthSquared * 1000f + maximumDepth * maximumDepth * 3000f;
                score.crossingDepth = maximumDepth;
                // Finite triangle separation includes face interiors, unlike a
                // vertex-only proximity test. The diagnostic is capped at .8 mm;
                // greater separation needs no further nearest-surface traversal.
                const float clearanceTarget = .0008f;
                score.minimumGap = clearanceTarget;
                float clearanceCost = 0f;
                for (int i = 0; i < selectedTriangles.Length; i += 3)
                {
                    float gap = surface.TriangleGap(world[selectedTriangles[i]], world[selectedTriangles[i + 1]],
                        world[selectedTriangles[i + 2]], clearanceTarget);
                    score.minimumGap = Mathf.Min(score.minimumGap, gap);
                    float shortfall = clearanceTarget - gap;
                    clearanceCost += shortfall * shortfall;
                }
                if (score.crossings > 0) score.minimumGap = 0f;
                float maximumShortfall = clearanceTarget - score.minimumGap;
                score.cost += clearanceCost * 50f + maximumShortfall * maximumShortfall * 1000f;
                for (int f = 0; f < 5; f++)
                {
                    if (float.IsInfinity(padDistances[f])) continue;
                    score.padGap = Mathf.Max(score.padGap, padDistances[f]);
                    float gap = Mathf.Max(0f, padDistances[f] - .003f);
                    score.cost += gap * gap * 10f;
                }
                float excess = Mathf.Max(0f, score.padGap - .012f);
                score.cost += excess * excess * 100f;
                // Opposing thumb/index plus two of the remaining fingers form
                // a four-contact grasp. One distal finger may curl naturally off
                // the hardware; all its skin still must remain intersection-free.
                float low = Mathf.Min(padDistances[2], Mathf.Min(padDistances[3], padDistances[4]));
                float high = Mathf.Max(padDistances[2], Mathf.Max(padDistances[3], padDistances[4]));
                float secondOther = padDistances[2] + padDistances[3] + padDistances[4] - low - high;
                score.contactGap = Mathf.Max(padDistances[0], Mathf.Max(padDistances[1], secondOther));
                score.pads = (float[])padDistances.Clone();
                score.padVertexIds = padVertices;
                return score;
            }
        }

        // Exact triangle queries in world metres (including the car's X1.2 scale).
        // Built once per explicit fit, never touched by the runtime profile apply.
        sealed class WheelFingerSurface
        {
            struct Triangle { public Vector3 a, b, c, centre; public Bounds bounds; public bool rim; }
            sealed class Node { public Bounds bounds; public Node left, right; public int start, count; }
            readonly Triangle[] triangles;
            readonly int[] order;
            readonly Node root;

            public WheelFingerSurface(Mesh mesh, Matrix4x4 matrix)
            {
                Vector3[] vertices = mesh.vertices; int[] indices = mesh.triangles;
                // This wheel's outer rim is an authored connected component,
                // distinct from its spokes. Select its full XY span, not a guessed
                // cylinder or the nearest spoke as a fingertip contact surface.
                int[] parents = new int[vertices.Length];
                for (int i = 0; i < parents.Length; i++) parents[i] = i;
                int Root(int i) { while (parents[i] != i) { parents[i] = parents[parents[i]]; i = parents[i]; } return i; }
                for (int i = 0; i < indices.Length; i += 3)
                {
                    int a = Root(indices[i]); parents[Root(indices[i + 1])] = a; parents[Root(indices[i + 2])] = a;
                }
                var islands = new Dictionary<int, Bounds>();
                for (int i = 0; i < vertices.Length; i++)
                {
                    int id = Root(i);
                    if (!islands.TryGetValue(id, out Bounds bounds)) bounds = new Bounds(vertices[i], Vector3.zero);
                    bounds.Encapsulate(vertices[i]); islands[id] = bounds;
                }
                int rimRoot = -1; float span = -1f;
                foreach (var island in islands)
                {
                    float area = island.Value.size.x * island.Value.size.y;
                    if (area > span) { span = area; rimRoot = island.Key; }
                }
                triangles = new Triangle[indices.Length / 3]; order = new int[triangles.Length];
                for (int i = 0; i < triangles.Length; i++)
                {
                    Vector3 a = matrix.MultiplyPoint3x4(vertices[indices[i * 3]]), b = matrix.MultiplyPoint3x4(vertices[indices[i * 3 + 1]]), c = matrix.MultiplyPoint3x4(vertices[indices[i * 3 + 2]]);
                    var bounds = new Bounds(a, Vector3.zero); bounds.Encapsulate(b); bounds.Encapsulate(c);
                    triangles[i] = new Triangle { a = a, b = b, c = c, centre = (a + b + c) / 3f, bounds = bounds, rim = Root(indices[i * 3]) == rimRoot }; order[i] = i;
                }
                root = Build(0, order.Length);
            }

            Node Build(int start, int count)
            {
                var node = new Node { start = start, count = count, bounds = triangles[order[start]].bounds };
                for (int i = start + 1; i < start + count; i++) node.bounds.Encapsulate(triangles[order[i]].bounds);
                if (count <= 10) return node;
                Vector3 size = node.bounds.size; int axis = size.x > size.y ? 0 : 1; if (size.z > size[axis]) axis = 2;
                Array.Sort(order, start, count, Comparer<int>.Create((a, b) => triangles[a].centre[axis].CompareTo(triangles[b].centre[axis])));
                int half = count / 2; node.left = Build(start, half); node.right = Build(start + half, count - half); node.count = 0;
                return node;
            }

            public float Distance(Vector3 point, bool rimOnly = false)
            {
                float squared = float.PositiveInfinity; Nearest(root, point, ref squared, rimOnly); return Mathf.Sqrt(squared);
            }
            void Nearest(Node node, Vector3 p, ref float best, bool rimOnly)
            {
                if (node.bounds.SqrDistance(p) > best) return;
                if (node.count > 0)
                {
                    for (int i = node.start; i < node.start + node.count; i++)
                    {
                        Triangle t = triangles[order[i]];
                        if (!rimOnly || t.rim) best = Mathf.Min(best, (p - Closest(p, t.a, t.b, t.c)).sqrMagnitude);
                    }
                }
                else
                {
                    Node a = node.left, b = node.right;
                    if (a.bounds.SqrDistance(p) > b.bounds.SqrDistance(p)) { a = node.right; b = node.left; }
                    Nearest(a, p, ref best, rimOnly); Nearest(b, p, ref best, rimOnly);
                }
            }
            public float TriangleGap(Vector3 a, Vector3 b, Vector3 c, float limit)
            {
                var expanded = new Bounds(a, Vector3.zero); expanded.Encapsulate(b); expanded.Encapsulate(c);
                expanded.Expand(limit * 2f);
                float squared = limit * limit;
                TriangleGap(root, expanded, a, b, c, ref squared);
                return Mathf.Sqrt(squared);
            }
            void TriangleGap(Node node, Bounds expanded, Vector3 a, Vector3 b, Vector3 c, ref float squared)
            {
                if (squared <= 1e-14f || !node.bounds.Intersects(expanded)) return;
                if (node.count == 0)
                {
                    TriangleGap(node.left, expanded, a, b, c, ref squared);
                    TriangleGap(node.right, expanded, a, b, c, ref squared);
                    return;
                }
                for (int i = node.start; i < node.start + node.count; i++)
                {
                    Triangle t = triangles[order[i]];
                    if (!t.bounds.Intersects(expanded)) continue;
                    squared = Mathf.Min(squared, TriangleDistanceSquared(a, b, c, t));
                    if (squared <= 1e-14f) return;
                }
            }
            static float TriangleDistanceSquared(Vector3 a, Vector3 b, Vector3 c, Triangle t)
            {
                // Intersecting face interiors need this explicit test; vertex and
                // edge-pair distances alone do not necessarily become zero there.
                if (SegmentTriangleDepth(a, b, t.a, t.b, t.c) > 0f
                    || SegmentTriangleDepth(b, c, t.a, t.b, t.c) > 0f
                    || SegmentTriangleDepth(c, a, t.a, t.b, t.c) > 0f
                    || SegmentTriangleDepth(t.a, t.b, a, b, c) > 0f
                    || SegmentTriangleDepth(t.b, t.c, a, b, c) > 0f
                    || SegmentTriangleDepth(t.c, t.a, a, b, c) > 0f) return 0f;
                float best = (a - Closest(a, t.a, t.b, t.c)).sqrMagnitude;
                best = Mathf.Min(best, (b - Closest(b, t.a, t.b, t.c)).sqrMagnitude);
                best = Mathf.Min(best, (c - Closest(c, t.a, t.b, t.c)).sqrMagnitude);
                best = Mathf.Min(best, (t.a - Closest(t.a, a, b, c)).sqrMagnitude);
                best = Mathf.Min(best, (t.b - Closest(t.b, a, b, c)).sqrMagnitude);
                best = Mathf.Min(best, (t.c - Closest(t.c, a, b, c)).sqrMagnitude);
                best = Mathf.Min(best, SegmentDistanceSquared(a, b, t.a, t.b));
                best = Mathf.Min(best, SegmentDistanceSquared(a, b, t.b, t.c));
                best = Mathf.Min(best, SegmentDistanceSquared(a, b, t.c, t.a));
                best = Mathf.Min(best, SegmentDistanceSquared(b, c, t.a, t.b));
                best = Mathf.Min(best, SegmentDistanceSquared(b, c, t.b, t.c));
                best = Mathf.Min(best, SegmentDistanceSquared(b, c, t.c, t.a));
                best = Mathf.Min(best, SegmentDistanceSquared(c, a, t.a, t.b));
                best = Mathf.Min(best, SegmentDistanceSquared(c, a, t.b, t.c));
                return Mathf.Min(best, SegmentDistanceSquared(c, a, t.c, t.a));
            }
            static float SegmentDistanceSquared(Vector3 p1, Vector3 q1, Vector3 p2, Vector3 q2)
            {
                Vector3 d1 = q1 - p1, d2 = q2 - p2, r = p1 - p2;
                float a = Vector3.Dot(d1, d1), e = Vector3.Dot(d2, d2), f = Vector3.Dot(d2, r);
                float s, t;
                if (a <= 1e-15f && e <= 1e-15f) return r.sqrMagnitude;
                if (a <= 1e-15f) { s = 0f; t = Mathf.Clamp01(f / e); }
                else
                {
                    float c = Vector3.Dot(d1, r);
                    if (e <= 1e-15f) { t = 0f; s = Mathf.Clamp01(-c / a); }
                    else
                    {
                        float b = Vector3.Dot(d1, d2), denominator = a * e - b * b;
                        s = denominator > 1e-20f ? Mathf.Clamp01((b * f - c * e) / denominator) : 0f;
                        t = (b * s + f) / e;
                        if (t < 0f) { t = 0f; s = Mathf.Clamp01(-c / a); }
                        else if (t > 1f) { t = 1f; s = Mathf.Clamp01((b - c) / a); }
                    }
                }
                return (r + d1 * s - d2 * t).sqrMagnitude;
            }
            public bool Crosses(Vector3 a, Vector3 b)
            {
                return CrossingDepth(a, b) > 0f;
            }
            public float CrossingDepth(Vector3 a, Vector3 b)
            {
                Vector3 delta = b - a; float length = delta.magnitude;
                if (length <= .00002f) return 0f;
                return CrossingDepth(root, new Ray(a, delta / length), length);
            }
            float CrossingDepth(Node node, Ray ray, float length)
            {
                if (!node.bounds.IntersectRay(ray, out float entry) || entry > length) return 0f;
                if (node.count == 0)
                    return Mathf.Max(CrossingDepth(node.left, ray, length), CrossingDepth(node.right, ray, length));
                float depth = 0f;
                for (int i = node.start; i < node.start + node.count; i++)
                {
                    Triangle t = triangles[order[i]];
                    depth = Mathf.Max(depth, SegmentTriangleDepth(ray.origin, ray.origin + ray.direction * length, t.a, t.b, t.c));
                }
                return depth;
            }
            public bool EdgeCrossesSkinTriangle(Vector3 a, Vector3 b, Vector3 c)
                => WheelEdgeCrossingDepth(a, b, c) > 0f;
            public float WheelEdgeCrossingDepth(Vector3 a, Vector3 b, Vector3 c)
            {
                var bounds = new Bounds(a, Vector3.zero); bounds.Encapsulate(b); bounds.Encapsulate(c);
                return WheelEdgeCrossingDepth(root, bounds, a, b, c);
            }
            float WheelEdgeCrossingDepth(Node node, Bounds bounds, Vector3 a, Vector3 b, Vector3 c)
            {
                if (!node.bounds.Intersects(bounds)) return 0f;
                if (node.count == 0)
                    return Mathf.Max(WheelEdgeCrossingDepth(node.left, bounds, a, b, c),
                        WheelEdgeCrossingDepth(node.right, bounds, a, b, c));
                float depth = 0f;
                for (int i = node.start; i < node.start + node.count; i++)
                {
                    Triangle t = triangles[order[i]];
                    if (!t.bounds.Intersects(bounds)) continue;
                    depth = Mathf.Max(depth, Mathf.Max(SegmentTriangleDepth(t.a, t.b, a, b, c),
                        Mathf.Max(SegmentTriangleDepth(t.b, t.c, a, b, c), SegmentTriangleDepth(t.c, t.a, a, b, c))));
                }
                return depth;
            }
            static float SegmentTriangleDepth(Vector3 from, Vector3 to, Vector3 a, Vector3 b, Vector3 c)
            {
                Vector3 delta = to - from; float length = delta.magnitude;
                if (length <= .00002f) return 0f;
                Vector3 direction = delta / length;
                Vector3 e1 = b - a, e2 = c - a, h = Vector3.Cross(direction, e2);
                float determinant = Vector3.Dot(e1, h);
                if (Mathf.Abs(determinant) < 1e-10f) return 0f;
                Vector3 s = from - a; float u = Vector3.Dot(s, h) / determinant;
                if (u < 0f || u > 1f) return 0f;
                Vector3 q = Vector3.Cross(s, e1); float v = Vector3.Dot(direction, q) / determinant;
                if (v < 0f || u + v > 1f) return 0f;
                float distance = Vector3.Dot(e2, q) / determinant;
                return distance > .00001f && distance < length - .00001f ? Mathf.Min(distance, length - distance) : 0f;
            }
            bool RayHits(Node node, Ray ray, float maximum, bool first)
            {
                if (!node.bounds.IntersectRay(ray, out float entry) || entry > maximum) return false;
                if (node.count == 0) return RayHits(node.left, ray, maximum, first) | RayHits(node.right, ray, maximum, first);
                bool found = false;
                for (int i = node.start; i < node.start + node.count; i++)
                {
                    Triangle t = triangles[order[i]];
                    Vector3 e1 = t.b - t.a, e2 = t.c - t.a, h = Vector3.Cross(ray.direction, e2);
                    float determinant = Vector3.Dot(e1, h); if (Mathf.Abs(determinant) < 1e-10f) continue;
                    Vector3 s = ray.origin - t.a; float u = Vector3.Dot(s, h) / determinant; if (u < 0f || u > 1f) continue;
                    Vector3 q = Vector3.Cross(s, e1); float v = Vector3.Dot(ray.direction, q) / determinant; if (v < 0f || u + v > 1f) continue;
                    float distance = Vector3.Dot(e2, q) / determinant;
                    if (distance <= .00001f || distance > maximum) continue;
                    if (first) return true; found = true;
                }
                return found;
            }
            static Vector3 Closest(Vector3 p, Vector3 a, Vector3 b, Vector3 c)
            {
                Vector3 ab = b - a, ac = c - a, ap = p - a;
                float d1 = Vector3.Dot(ab, ap), d2 = Vector3.Dot(ac, ap); if (d1 <= 0f && d2 <= 0f) return a;
                Vector3 bp = p - b; float d3 = Vector3.Dot(ab, bp), d4 = Vector3.Dot(ac, bp); if (d3 >= 0f && d4 <= d3) return b;
                float vc = d1 * d4 - d3 * d2; if (vc <= 0f && d1 >= 0f && d3 <= 0f) return a + ab * (d1 / (d1 - d3));
                Vector3 cp = p - c; float d5 = Vector3.Dot(ab, cp), d6 = Vector3.Dot(ac, cp); if (d6 >= 0f && d5 <= d6) return c;
                float vb = d5 * d2 - d1 * d6; if (vb <= 0f && d2 >= 0f && d6 <= 0f) return a + ac * (d2 / (d2 - d6));
                float va = d3 * d6 - d5 * d4; if (va <= 0f && d4 >= d3 && d5 >= d6) return b + (c - b) * ((d4 - d3) / ((d4 - d3) + (d5 - d6)));
                float sum = va + vb + vc;
                if (Mathf.Abs(sum) < 1e-15f) return a;
                return a + ab * (vb / sum) + ac * (vc / sum);
            }
        }
    }
}
