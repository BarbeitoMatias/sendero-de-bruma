using UnityEngine;
using UnityEngine.Rendering;

namespace HorrorGame.Vehicles
{
    /// <summary>A small, pooled contact flash. The electrical interaction owns when it fires.</summary>
    [DisallowMultipleComponent]
    public sealed class BatteryTerminalSpark : MonoBehaviour
    {
        [Tooltip("Optional shared warm emissive material. A missing material gets an owned runtime fallback.")]
        public Material sparkMaterial;
        [Range(.06f, .15f)] public float duration = .10f;
        public bool enableSound = true;
        [Range(0f, .15f)] public float soundVolume = .035f;
        public int EmitCount { get; private set; }
        public Vector3 LastEmitPoint { get; private set; }

        const int RayCount = 7;
        readonly LineRenderer[] rays = new LineRenderer[RayCount];
        readonly Vector3[] directions = new Vector3[RayCount];
        readonly float[] lengths = new float[RayCount];
        readonly Color warm = new Color(1f, .66f, .25f, 1f);
        GameObject poolRoot;
        Light glow;
        AudioSource sound;
        AudioClip ownedClick;
        Material ownedMaterial;
        float elapsed;
        bool running;
        uint randomState = 0x53B477u;

        void Awake()
        {
            if (Application.isPlaying) Initialize();
        }

        void Initialize()
        {
            if (poolRoot) return;
            Material material = sparkMaterial;
            if (!material)
            {
                var shader = Shader.Find("Unlit/Color");
                if (!shader) shader = Shader.Find("Standard");
                if (!shader) return;
                ownedMaterial = material = new Material(shader)
                {
                    name = "Runtime_BatteryContactSpark",
                    hideFlags = HideFlags.DontSave
                };
                if (material.HasProperty("_BaseColor"))
                    material.SetColor("_BaseColor", new Color(3f, 1.9f, .65f, 1f));
                if (material.HasProperty("_Color"))
                    material.SetColor("_Color", new Color(3f, 1.9f, .65f, 1f));
                if (material.HasProperty("_EmissionColor"))
                {
                    material.EnableKeyword("_EMISSION");
                    material.SetColor("_EmissionColor", new Color(3f, 1.9f, .65f, 1f));
                }
            }
            poolRoot = new GameObject("Runtime_BatteryContactSpark") { hideFlags = HideFlags.DontSave };
            poolRoot.transform.SetParent(transform, false);
            for (int i = 0; i < RayCount; i++)
            {
                var go = new GameObject("ContactRay_" + i) { hideFlags = HideFlags.DontSave };
                go.transform.SetParent(poolRoot.transform, false);
                var ray = rays[i] = go.AddComponent<LineRenderer>();
                ray.sharedMaterial = material;
                ray.useWorldSpace = true;
                ray.positionCount = 2;
                ray.startWidth = .0007f;
                ray.endWidth = .0001f;
                ray.numCapVertices = 2;
                ray.shadowCastingMode = ShadowCastingMode.Off;
                ray.receiveShadows = false;
                ray.lightProbeUsage = LightProbeUsage.Off;
                ray.reflectionProbeUsage = ReflectionProbeUsage.Off;
                ray.enabled = false;
            }
            glow = poolRoot.AddComponent<Light>();
            glow.type = LightType.Point;
            glow.color = new Color(1f, .58f, .18f);
            glow.range = .15f;
            glow.intensity = 0f;
            glow.shadows = LightShadows.None;
            glow.enabled = false;
            sound = poolRoot.AddComponent<AudioSource>();
            sound.playOnAwake = false;
            sound.loop = false;
            sound.spatialBlend = 1f;
            sound.rolloffMode = AudioRolloffMode.Linear;
            sound.minDistance = .15f;
            sound.maxDistance = 2f;
            sound.dopplerLevel = 0f;
            sound.volume = soundVolume;
            // A restrained electrical tick, generated once; no downloaded audio or per-frame allocation.
            const int samples = 1323, rate = 44100;
            var data = new float[samples];
            uint noise = 0xB47753u;
            for (int i = 0; i < samples; i++)
            {
                noise = noise * 1664525u + 1013904223u;
                float n = ((noise >> 8) & 0xFFFFu) / 32767.5f - 1f;
                float t = i / (float)rate;
                float envelope = Mathf.Exp(-t * 190f) * Mathf.Min(1f, i / 18f);
                data[i] = (n * .65f + Mathf.Sin(t * 12800f) * .15f) * envelope;
            }
            ownedClick = AudioClip.Create("Runtime_BatteryContactTick", samples, 1, rate, false);
            ownedClick.hideFlags = HideFlags.DontSave;
            ownedClick.SetData(data, 0);
            sound.clip = ownedClick;
        }

        /// <summary>Call once when the second valid clamp finishes contacting its terminal.</summary>
        public void Emit(Vector3 worldPoint)
        {
            if (!Application.isPlaying || !isActiveAndEnabled) return;
            Initialize();
            if (!poolRoot) return;
            LastEmitPoint = worldPoint;
            EmitCount++;
            elapsed = 0f;
            running = true;
            poolRoot.transform.position = worldPoint;
            for (int i = 0; i < RayCount; i++)
            {
                float angle = (i + NextRandom() * .55f) * (Mathf.PI * 2f / RayCount);
                directions[i] = new Vector3(Mathf.Cos(angle), .2f + NextRandom() * .7f, Mathf.Sin(angle)).normalized;
                lengths[i] = Mathf.Lerp(.008f, .025f, NextRandom());
                rays[i].enabled = true;
            }
            glow.enabled = true;
            if (enableSound && sound && ownedClick)
            {
                sound.volume = soundVolume;
                sound.Stop();
                sound.Play();
            }
            Refresh(0f);
        }

        float NextRandom()
        {
            randomState = randomState * 1664525u + 1013904223u;
            return ((randomState >> 8) & 0xFFFFu) / 65535f;
        }

        void Update()
        {
            if (!running) return;
            elapsed += Time.deltaTime;
            float progress = elapsed / Mathf.Clamp(duration, .06f, .15f);
            if (progress >= 1f) { StopFlash(); return; }
            Refresh(progress);
        }

        void Refresh(float progress)
        {
            float tail = Mathf.Clamp01(1f - progress * 1.4f);
            Color color = warm * Mathf.Lerp(.15f, 1f, tail);
            color.a = 1f;
            for (int i = 0; i < RayCount; i++)
            {
                Vector3 direction = directions[i];
                float offset = progress * lengths[i] * .45f;
                Vector3 start = LastEmitPoint + direction * (.001f + offset);
                rays[i].SetPosition(0, start);
                rays[i].SetPosition(1, start + direction * (lengths[i] * Mathf.Lerp(1f, .1f, progress)));
                rays[i].startColor = color;
                rays[i].endColor = color * .55f;
            }
            glow.transform.position = LastEmitPoint + Vector3.up * .008f;
            glow.intensity = .45f * tail * tail;
        }

        void StopFlash()
        {
            running = false;
            for (int i = 0; i < RayCount; i++) if (rays[i]) rays[i].enabled = false;
            if (glow) { glow.intensity = 0f; glow.enabled = false; }
        }

        void OnDisable()
        {
            StopFlash();
            if (sound) sound.Stop();
        }

        void OnDestroy()
        {
            StopFlash();
            if (sound) sound.Stop();
            if (poolRoot) Destroy(poolRoot);
            if (ownedClick) Destroy(ownedClick);
            if (ownedMaterial) Destroy(ownedMaterial);
        }
    }
}
