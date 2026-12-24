// Offline import: original online clock branch uses local unscaled time.
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>
    /// Drives the Peugeot's rear position, service-brake and reverse lamps from their existing
    /// gameplay owners. Lens emission is written per material slot so the body renderer
    /// can safely host both private rear-lens materials without material instantiation.
    /// </summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(900)]
    public sealed class Peugeot504RearLights : MonoBehaviour
    {
        [Header("State owners")]
        public Peugeot504DashboardControls dashboard;
        public Peugeot504VehicleController vehicle;
        public VehicleBatterySocket batterySocket;
        public Camera viewer;
        [Min(0f)] public float spillCullDistance = 35f;
        VehicleBlowoutSequence blowout;

        [Header("Rear lens material slots")]
        public Renderer leftLens;
        [Min(0)] public int leftMaterialIndex;
        public Renderer rightLens;
        [Min(0)] public int rightMaterialIndex = 1;
        public string emissionColorProperty = "_EmissionColor";
        public Color emissionColor = new Color(1f, .018f, .006f, 1f);
        [Min(0f)] public float positionEmission = 1.2f;
        [Min(0f)] public float brakeEmission = 7.5f;

        [Header("Reverse lamps")]
        public Renderer leftReverseLens;
        public Renderer rightReverseLens;
        [Min(0)] public int leftReverseMaterialIndex = 3;
        [Min(0)] public int rightReverseMaterialIndex = 4;
        public Color reverseColor = new Color(1f, .93f, .8f, 1f);
        [Min(0f)] public float reverseEmission = 4.5f;
        public Light leftReverseSpill;
        public Light rightReverseSpill;
        [Min(.1f)] public float reverseSpillRange = 3.2f;
        [Min(0f)] public float reverseSpillIntensity = 2.5f;

        [Header("Short-range spill")]
        public Light leftSpill;
        public Light rightSpill;
        public Color spillColor = new Color(1f, .025f, .008f, 1f);
        [Min(.1f)] public float spillRange = 2.2f;
        [Min(0f)] public float positionSpillIntensity = .35f;
        [Min(0f)] public float brakeSpillIntensity = 3.25f;

        [Header("Service brake")]
        [Range(0f, 1f)] public float brakeInputThreshold = .05f;
        public bool brakeRequiresBattery = true;
        [Range(0f, 1f)] public float minimumBrakeCharge = .01f;
        [Range(0f, 1f)] public float fullBrakeBrightnessCharge = .25f;

        [Header("Aged right lamp faults")]
        public bool rightBrakeFailed = true;
        public bool rightPositionIntermittent = true;
        [Min(.25f)] public float rightFaultCycleSeconds = 7.4f;
        [Range(.05f, 4f)] public float rightFaultWindowSeconds = .85f;
        [Range(.02f, .5f)] public float rightFaultPulseSeconds = .09f;
        [Range(0f, 1f)] public float rightFaultDimFactor;
        public int rightFaultSeed = 50471;

        public bool PositionOn { get; private set; }
        public bool BrakeRequested { get; private set; }
        public float BrakePower { get; private set; }
        public float LeftOutput { get; private set; }
        public float RightOutput { get; private set; }
        public float RightPositionContact { get; private set; } = 1f;
        public bool ReverseRequested { get; private set; }
        public float ReverseOutput { get; private set; }

        MaterialPropertyBlock leftOriginal;
        MaterialPropertyBlock rightOriginal;
        MaterialPropertyBlock leftApplied;
        MaterialPropertyBlock rightApplied;
        bool leftLensCaptured;
        bool rightLensCaptured;
        MaterialPropertyBlock leftReverseOriginal, rightReverseOriginal;
        MaterialPropertyBlock leftReverseApplied, rightReverseApplied;
        bool leftReverseCaptured, rightReverseCaptured;
        int emissionColorId;

        LightState leftSpillOriginal;
        LightState rightSpillOriginal;
        LightState leftReverseSpillOriginal, rightReverseSpillOriginal;

        struct LightState
        {
            public Light light;
            public bool captured;
            public bool enabled;
            public Color color;
            public float intensity;
            public float range;
            public LightShadows shadows;
        }

        void Awake()
        {
            BindOwners();
        }

        void OnEnable()
        {
            BindOwners();
            emissionColorId = Shader.PropertyToID(string.IsNullOrEmpty(emissionColorProperty)
                ? "_EmissionColor" : emissionColorProperty);
            CaptureLens(leftLens, leftMaterialIndex, ref leftOriginal, ref leftApplied, ref leftLensCaptured);
            CaptureLens(rightLens, rightMaterialIndex, ref rightOriginal, ref rightApplied, ref rightLensCaptured);
            CaptureLight(leftSpill, ref leftSpillOriginal);
            CaptureLight(rightSpill, ref rightSpillOriginal);
            CaptureLens(leftReverseLens, leftReverseMaterialIndex, ref leftReverseOriginal, ref leftReverseApplied, ref leftReverseCaptured);
            CaptureLens(rightReverseLens, rightReverseMaterialIndex, ref rightReverseOriginal, ref rightReverseApplied, ref rightReverseCaptured);
            CaptureLight(leftReverseSpill, ref leftReverseSpillOriginal);
            CaptureLight(rightReverseSpill, ref rightReverseSpillOriginal);
            RefreshNow();
        }

        void Update()
        {
            RefreshNow();
        }

        public void RefreshNow()
        {
            BindOwners();

            PositionOn = dashboard && dashboard.HeadlightsOn;
            BrakeRequested = vehicle && vehicle.CurrentBrakeInput > brakeInputThreshold;
            // The limiter applies the same service brake above its moving speed cap.
            // Derive this from replicated semantic state, since replica WheelColliders
            // do not run the host's torque simulation.
            if (!BrakeRequested && blowout && blowout.Decelerating && vehicle.currentGear > 0
                && vehicle.SpeedKph > Mathf.Max(5f, vehicle.EffectiveMaxSpeedKph))
                BrakeRequested = true;
            BrakePower = BrakeRequested ? GetElectricalPower(brakeRequiresBattery) : 0f;
            // R is replicated already. Rolling backwards in neutral is not reverse.
            // This vehicle has no independent ignition-contact state.
            ReverseRequested = vehicle && vehicle.currentGear == -1 && vehicle.engineRunning;
            ReverseOutput = ReverseRequested ? reverseEmission * GetElectricalPower(true) : 0f;
            RightPositionContact = PositionOn && rightPositionIntermittent
                ? EvaluateRightPositionContact(SharedClock()) : 1f;

            float leftPosition = PositionOn ? positionEmission : 0f;
            float rightPosition = PositionOn ? positionEmission * RightPositionContact : 0f;
            float leftBrake = BrakePower * brakeEmission;
            float rightBrake = rightBrakeFailed ? 0f : BrakePower * brakeEmission;

            LeftOutput = Mathf.Max(leftPosition, leftBrake);
            RightOutput = Mathf.Max(rightPosition, rightBrake);

            ApplyLens(leftLens, leftMaterialIndex, leftApplied, leftLensCaptured, LeftOutput);
            ApplyLens(rightLens, rightMaterialIndex, rightApplied, rightLensCaptured, RightOutput);

            float leftSpillLevel = Mathf.Max(
                PositionOn ? positionSpillIntensity : 0f,
                BrakePower * brakeSpillIntensity);
            float rightSpillLevel = Mathf.Max(
                PositionOn ? positionSpillIntensity * RightPositionContact : 0f,
                rightBrakeFailed ? 0f : BrakePower * brakeSpillIntensity);
            ApplySpill(leftSpill, leftSpillLevel);
            ApplySpill(rightSpill, rightSpillLevel);
            ApplyReverseLens(leftReverseLens, leftReverseMaterialIndex, leftReverseApplied, leftReverseCaptured);
            ApplyReverseLens(rightReverseLens, rightReverseMaterialIndex, rightReverseApplied, rightReverseCaptured);
            float reverseLevel = reverseEmission > 0f ? ReverseOutput / reverseEmission : 0f;
            ApplyReverseSpill(leftReverseSpill, reverseLevel);
            ApplyReverseSpill(rightReverseSpill, reverseLevel);
        }

        void BindOwners()
        {
            if (!dashboard) dashboard = GetComponent<Peugeot504DashboardControls>();
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!batterySocket) batterySocket = GetComponentInChildren<VehicleBatterySocket>(true);
            if (!blowout) TryGetComponent(out blowout);
            if (!viewer) viewer = Camera.main;
        }

        float GetElectricalPower(bool requiresBattery)
        {
            if (!requiresBattery) return 1f;
            VehicleBatteryItem battery = batterySocket ? batterySocket.InstalledBattery : null;
            if (!battery || battery.ChargeNormalized < minimumBrakeCharge) return 0f;

            float fullCharge = Mathf.Max(minimumBrakeCharge, fullBrakeBrightnessCharge);
            if (fullCharge <= minimumBrakeCharge + Mathf.Epsilon) return 1f;
            return Mathf.InverseLerp(minimumBrakeCharge, fullCharge, battery.ChargeNormalized);
        }

        float EvaluateRightPositionContact(double clock)
        {
            double cycleLength = System.Math.Max(.25, rightFaultCycleSeconds);
            double shifted = clock + StableSeedOffset(rightFaultSeed, cycleLength);
            long cycle = (long)System.Math.Floor(shifted / cycleLength);
            double phase = shifted - System.Math.Floor(shifted / cycleLength) * cycleLength;
            double faultWindow = System.Math.Min(cycleLength, System.Math.Max(.05, rightFaultWindowSeconds));
            if (phase >= faultWindow) return 1f;

            double pulseLength = System.Math.Max(.02, rightFaultPulseSeconds);
            int pulse = (int)System.Math.Floor(phase / pulseLength);
            uint hash = Hash(unchecked((uint)rightFaultSeed), unchecked((uint)cycle), unchecked((uint)pulse));
            // Most pulses drop out, with an occasional brief reconnection inside the fault window.
            return hash % 5u == 0u ? 1f : rightFaultDimFactor;
        }

        static double SharedClock()
        {
            return HorrorGame.Online.OnlineAuthority.IsOnline
                ? Time.unscaledTimeAsDouble
                : Time.unscaledTimeAsDouble;
        }

        static double StableSeedOffset(int seed, double cycleLength)
        {
            uint value = unchecked((uint)seed) * 747796405u + 2891336453u;
            return (value / (double)uint.MaxValue) * cycleLength;
        }

        static uint Hash(uint seed, uint cycle, uint pulse)
        {
            uint value = seed ^ (cycle * 2246822519u) ^ (pulse * 3266489917u);
            value ^= value >> 16;
            value *= 2246822519u;
            value ^= value >> 13;
            value *= 3266489917u;
            return value ^ (value >> 16);
        }

        static void CaptureLens(
            Renderer renderer,
            int materialIndex,
            ref MaterialPropertyBlock original,
            ref MaterialPropertyBlock applied,
            ref bool captured)
        {
            captured = renderer && materialIndex >= 0 && materialIndex < renderer.sharedMaterials.Length;
            if (!captured) return;
            if (original == null) original = new MaterialPropertyBlock();
            if (applied == null) applied = new MaterialPropertyBlock();
            original.Clear();
            applied.Clear();
            renderer.GetPropertyBlock(original, materialIndex);
            renderer.GetPropertyBlock(applied, materialIndex);
        }

        void ApplyLens(
            Renderer renderer,
            int materialIndex,
            MaterialPropertyBlock properties,
            bool captured,
            float level)
        {
            if (!captured || !renderer || properties == null) return;
            properties.SetColor(emissionColorId, emissionColor * Mathf.Max(0f, level));
            renderer.SetPropertyBlock(properties, materialIndex);
        }

        static void CaptureLight(Light light, ref LightState state)
        {
            state = new LightState
            {
                light = light,
                captured = light,
                enabled = light && light.enabled,
                color = light ? light.color : Color.white,
                intensity = light ? light.intensity : 0f,
                range = light ? light.range : 0f,
                shadows = light ? light.shadows : LightShadows.None
            };
        }

        void ApplySpill(Light light, float intensity)
        {
            if (!light) return;
            light.color = spillColor;
            light.range = Mathf.Max(.1f, spillRange);
            light.shadows = LightShadows.None;
            light.intensity = Mathf.Max(0f, intensity);
            light.enabled = light.intensity > .001f && viewer
                && (viewer.transform.position - light.transform.position).sqrMagnitude
                    <= spillCullDistance * spillCullDistance;
        }

        void OnDisable()
        {
            RestoreLens(leftLens, leftMaterialIndex, leftOriginal, leftLensCaptured);
            RestoreLens(rightLens, rightMaterialIndex, rightOriginal, rightLensCaptured);
            RestoreLight(leftSpillOriginal);
            RestoreLight(rightSpillOriginal);
            RestoreLens(leftReverseLens, leftReverseMaterialIndex, leftReverseOriginal, leftReverseCaptured);
            RestoreLens(rightReverseLens, rightReverseMaterialIndex, rightReverseOriginal, rightReverseCaptured);
            RestoreLight(leftReverseSpillOriginal);
            RestoreLight(rightReverseSpillOriginal);
            leftReverseCaptured = rightReverseCaptured = false;
            ReverseRequested = false;
            ReverseOutput = 0f;
            leftLensCaptured = rightLensCaptured = false;
            PositionOn = BrakeRequested = false;
            BrakePower = LeftOutput = RightOutput = 0f;
            RightPositionContact = 1f;
        }

        void ApplyReverseLens(Renderer renderer, int slot, MaterialPropertyBlock properties, bool captured)
        {
            if (!captured || !renderer || properties == null) return;
            properties.SetColor(emissionColorId, reverseColor * ReverseOutput);
            renderer.SetPropertyBlock(properties, slot);
        }

        void ApplyReverseSpill(Light light, float level)
        {
            if (!light) return;
            light.color = reverseColor;
            light.range = Mathf.Max(.1f, reverseSpillRange);
            light.shadows = LightShadows.None;
            light.intensity = Mathf.Max(0f, level * reverseSpillIntensity);
            light.enabled = light.intensity > .001f && viewer
                && (viewer.transform.position - light.transform.position).sqrMagnitude
                    <= spillCullDistance * spillCullDistance;
        }

        static void RestoreLens(
            Renderer renderer,
            int materialIndex,
            MaterialPropertyBlock original,
            bool captured)
        {
            if (captured && renderer && original != null)
                renderer.SetPropertyBlock(original, materialIndex);
        }

        static void RestoreLight(LightState state)
        {
            if (!state.captured || !state.light) return;
            state.light.enabled = state.enabled;
            state.light.color = state.color;
            state.light.intensity = state.intensity;
            state.light.range = state.range;
            state.light.shadows = state.shadows;
        }
    }
}
