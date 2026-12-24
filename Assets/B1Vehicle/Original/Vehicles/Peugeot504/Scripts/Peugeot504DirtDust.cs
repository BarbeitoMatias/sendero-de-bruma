using HorrorGame.Online;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Local cosmetic dust, derived from the existing vehicle and road state.</summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(950)]
    public sealed class Peugeot504DirtDust : MonoBehaviour
    {
        [Header("Existing owners")]
        public Peugeot504VehicleController vehicle;
        public Terrain groundTerrain;
        [Tooltip("Readable road weight mask, with the same X/Z extent as the terrain.")]
        public Texture2D roadCoverage;
        [Tooltip("Front left, front right, rear left, rear right. World-space simulation.")]
        public ParticleSystem[] wheelDust = new ParticleSystem[4];
        public Camera viewer;

        [Header("Budget and surface")]
        [Min(0f)] public float minSpeedKph = 2.5f;
        [Min(1f)] public float fullSpeedKph = 35f;
        [Min(0f)] public float maxEmissionPerWheel = 18f;
        [Range(0f, 2f)] public float emissionMultiplier = 1f;
        [Min(0f)] public float viewCullDistance = 45f;
        [Range(.04f, .5f)] public float probeInterval = .1f;
        [Range(0f, 1f)] public float minimumRoadCoverage = .25f;
        [Min(.1f)] public float emissionResponse = 6f;

        [Header("Soft wake")]
        [Range(0f, 1f)] public float inheritedVelocity = .12f;
        [Min(0f)] public float sidewaysSpeed = .3f;
        [Min(0f)] public float liftSpeed = .2f;
        [Min(0f)] public float surfaceLift = .045f;

        public bool IsEmitting { get; private set; }
        public int EmittingWheelCount { get; private set; }
        public float TotalEmissionRate { get; private set; }
        public bool WithinViewRange { get; private set; }
        public float LastSpeedKph { get; private set; }
        public int LiveParticleCount
        {
            get
            {
                int count = 0;
                if (wheelDust != null)
                    for (int i = 0; i < wheelDust.Length; i++)
                        if (wheelDust[i]) count += wheelDust[i].particleCount;
                return count;
            }
        }

        readonly RaycastHit[] probeHits = new RaycastHit[16];
        readonly Vector3[] contactOffsets = new Vector3[4];
        readonly Vector3[] contactNormals = new Vector3[4];
        readonly float[] roadWeights = new float[4];
        readonly float[] rates = new float[4];
        readonly float[] fractions = new float[4];
        TerrainCollider terrainCollider;
        Terrain cachedTerrain;
        Vector3 previousPosition;
        Vector3 measuredVelocity;
        float nextProbe;
        float nextCameraLookup;
        bool hasPreviousPosition;
        uint randomState;

        void OnEnable()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            hasPreviousPosition = false;
            nextProbe = 0f;
            randomState = unchecked((uint)GetInstanceID().GetHashCode()) | 1u;
            for (int i = 0; i < 4; i++)
            {
                rates[i] = fractions[i] = roadWeights[i] = 0f;
                ParticleSystem dust = DustAt(i);
                if (!dust) continue;
                var emission = dust.emission;
                emission.enabled = false;
                var main = dust.main;
                main.simulationSpace = ParticleSystemSimulationSpace.World;
                if (!dust.isPlaying) dust.Play(false);
            }
        }

        void LateUpdate()
        {
            if (!vehicle) return;
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            Vector3 position = vehicle.transform.position;
            Vector3 delta = hasPreviousPosition ? position - previousPosition : Vector3.zero;
            bool teleported = hasPreviousPosition && delta.sqrMagnitude > 25f;
            previousPosition = position;
            hasPreviousPosition = true;
            Vector3 observedVelocity = teleported ? Vector3.zero : delta / dt;
            measuredVelocity = Vector3.Lerp(measuredVelocity, observedVelocity, 1f - Mathf.Exp(-12f * dt));
            if (teleported)
            {
                ClearDust();
                measuredVelocity = Vector3.zero;
                nextProbe = 0f;
            }

            if (!viewer && Time.unscaledTime >= nextCameraLookup)
            {
                viewer = Camera.main;
                nextCameraLookup = Time.unscaledTime + 1f;
            }
            WithinViewRange = viewer && (viewer.transform.position - position).sqrMagnitude
                <= viewCullDistance * viewCullDistance;
            LastSpeedKph = vehicle.SpeedKph;
            bool moving = WithinViewRange && !teleported && LastSpeedKph > minSpeedKph;
            if (moving && Time.time >= nextProbe)
            {
                ProbeWheels();
                nextProbe = Time.time + Mathf.Max(.04f, probeInterval);
            }

            float speed01 = Mathf.InverseLerp(minSpeedKph, Mathf.Max(minSpeedKph + 1f, fullSpeedKph), LastSpeedKph);
            speed01 = Mathf.SmoothStep(0f, 1f, speed01);
            Vector3 wakeVelocity = !OnlineAuthority.IsClientReplica && vehicle.body
                ? vehicle.body.velocity : measuredVelocity;
            wakeVelocity = Vector3.ProjectOnPlane(wakeVelocity, Vector3.up) * inheritedVelocity;
            float smoothing = 1f - Mathf.Exp(-emissionResponse * dt);
            TotalEmissionRate = 0f;
            EmittingWheelCount = 0;
            for (int i = 0; i < 4; i++)
            {
                ParticleSystem dust = DustAt(i);
                if (!dust) continue;
                float target = moving ? maxEmissionPerWheel * Mathf.Clamp(emissionMultiplier, 0f, 2f) * speed01 * roadWeights[i] : 0f;
                // A lifted wheel, a bridge, and a stopped/cull-hidden car stop emitting immediately.
                rates[i] = target > 0f ? Mathf.Lerp(rates[i], target, smoothing) : 0f;
                if (rates[i] < .01f) { fractions[i] = 0f; continue; }
                TotalEmissionRate += rates[i];
                EmittingWheelCount++;
                fractions[i] += rates[i] * Mathf.Min(dt, .1f);
                int count = Mathf.Min(6, Mathf.FloorToInt(fractions[i]));
                fractions[i] -= count;
                Vector3 normal = contactNormals[i];
                Vector3 point = WheelCenter(i) + contactOffsets[i] + normal * surfaceLift;
                dust.transform.position = point;
                for (int p = 0; p < count; p++)
                {
                    float angle = NextRandom01() * Mathf.PI * 2f;
                    float radius = Mathf.Sqrt(NextRandom01());
                    Vector2 spread = new Vector2(Mathf.Cos(angle), Mathf.Sin(angle)) * radius;
                    var emit = new ParticleSystem.EmitParams
                    {
                        position = point + new Vector3(spread.x, 0f, spread.y) * .065f,
                        velocity = wakeVelocity + new Vector3(spread.x, 0f, spread.y) * sidewaysSpeed
                            + normal * Mathf.Lerp(liftSpeed * .6f, liftSpeed * 1.4f, NextRandom01()),
                        applyShapeToPosition = false
                    };
                    dust.Emit(emit, 1);
                }
            }
            IsEmitting = EmittingWheelCount > 0;
        }

        void ProbeWheels()
        {
            if (cachedTerrain != groundTerrain)
            {
                cachedTerrain = groundTerrain;
                terrainCollider = groundTerrain ? groundTerrain.GetComponent<TerrainCollider>() : null;
            }
            bool validMask = groundTerrain && terrainCollider && groundTerrain.terrainData
                && roadCoverage && roadCoverage.isReadable;
            for (int i = 0; i < 4; i++)
            {
                roadWeights[i] = 0f;
                if (!validMask) continue;
                WheelCollider wheel = WheelAt(i);
                Vector3 center = WheelCenter(i);
                Vector3 point, normal;
                if (!OnlineAuthority.IsClientReplica && wheel && wheel.enabled && wheel.gameObject.activeInHierarchy)
                {
                    if (!wheel.GetGroundHit(out WheelHit hit) || hit.collider != terrainCollider) continue;
                    point = hit.point;
                    normal = hit.normal;
                }
                else
                {
                    int count = Physics.RaycastNonAlloc(center + Vector3.up * .3f, Vector3.down,
                        probeHits, 1.2f, ~0, QueryTriggerInteraction.Ignore);
                    int nearest = -1;
                    float distance = float.MaxValue;
                    for (int h = 0; h < count; h++)
                    {
                        Collider collider = probeHits[h].collider;
                        if (!collider || collider.transform.IsChildOf(vehicle.transform)) continue;
                        if (probeHits[h].distance >= distance) continue;
                        nearest = h;
                        distance = probeHits[h].distance;
                    }
                    // The nearest real surface must be this terrain; do not dust through bridges/props.
                    if (nearest < 0 || probeHits[nearest].collider != terrainCollider) continue;
                    float radius = wheel ? wheel.radius * Mathf.Abs(wheel.transform.lossyScale.y) : .35f;
                    if (distance > radius + .48f) continue;
                    point = probeHits[nearest].point;
                    normal = probeHits[nearest].normal;
                }
                Vector3 local = point - groundTerrain.transform.position;
                Vector3 size = groundTerrain.terrainData.size;
                float u = local.x / size.x, v = local.z / size.z;
                if (u < 0f || v < 0f || u > 1f || v > 1f) continue;
                float coverage = roadCoverage.GetPixelBilinear(u, v).r;
                if (coverage <= minimumRoadCoverage) continue;
                roadWeights[i] = Mathf.InverseLerp(minimumRoadCoverage, 1f, coverage);
                contactOffsets[i] = point - center;
                contactNormals[i] = normal;
            }
        }

        WheelCollider WheelAt(int i)
        {
            switch (i)
            {
                case 0: return vehicle.frontLeftCollider;
                case 1: return vehicle.frontRightCollider;
                case 2: return vehicle.rearLeftCollider;
                default: return vehicle.rearRightCollider;
            }
        }

        Vector3 WheelCenter(int i)
        {
            WheelCollider wheel = WheelAt(i);
            if (wheel) return wheel.transform.TransformPoint(wheel.center);
            Transform visual = i == 0 ? vehicle.frontLeftVisual : i == 1 ? vehicle.frontRightVisual
                : i == 2 ? vehicle.rearLeftVisual : vehicle.rearRightVisual;
            return visual ? visual.position : vehicle.transform.position;
        }

        ParticleSystem DustAt(int i) => wheelDust != null && i < wheelDust.Length ? wheelDust[i] : null;

        // Cosmetic randomness must not advance the gameplay Random stream.
        float NextRandom01()
        {
            randomState ^= randomState << 13;
            randomState ^= randomState >> 17;
            randomState ^= randomState << 5;
            return (randomState & 0x00ffffffu) / 16777216f;
        }

        void ClearDust()
        {
            for (int i = 0; i < 4; i++)
            {
                rates[i] = fractions[i] = roadWeights[i] = 0f;
                ParticleSystem dust = DustAt(i);
                if (dust) dust.Clear(false);
            }
            IsEmitting = false;
            EmittingWheelCount = 0;
            TotalEmissionRate = 0f;
        }

        void OnDisable()
        {
            ClearDust();
            for (int i = 0; i < 4; i++)
            {
                ParticleSystem dust = DustAt(i);
                if (dust) dust.Stop(false, ParticleSystemStopBehavior.StopEmittingAndClear);
            }
            hasPreviousPosition = false;
        }
    }
}
