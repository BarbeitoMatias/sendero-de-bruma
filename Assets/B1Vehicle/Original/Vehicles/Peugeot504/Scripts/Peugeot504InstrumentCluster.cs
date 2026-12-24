using UnityEngine;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    public sealed class Peugeot504InstrumentCluster : MonoBehaviour
    {
        public Peugeot504VehicleController vehicle;
        public Transform speedNeedle;
        public Transform rpmNeedle;
        [Range(0f, 1f)] public float fuelLevel = .58f;
        public float speedMaximumKph = 160f;
        public float response = 9f;

        float shownSpeed;
        float shownRpm;

        void Awake()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
        }

        void LateUpdate()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!vehicle) return;

            float blend = 1f - Mathf.Exp(-Mathf.Max(.1f, response) * Time.deltaTime);
            shownSpeed = Mathf.Lerp(shownSpeed, Mathf.Abs(vehicle.SpeedKph), blend);
            float targetRpm = vehicle.engineRunning ? vehicle.engineRPM : 0f;
            shownRpm = Mathf.Lerp(shownRpm, targetRpm, blend);

            // Both dials sweep clockwise from the lower-left stop to lower-right.
            SetNeedle(speedNeedle, Mathf.InverseLerp(0f, speedMaximumKph, shownSpeed));
            SetNeedle(rpmNeedle, Mathf.InverseLerp(0f, vehicle.redlineRPM, shownRpm));
        }

        static void SetNeedle(Transform needle, float normalized)
        {
            if (!needle) return;
            needle.localRotation = Quaternion.Euler(0f, 0f, Mathf.Lerp(130f, -130f, Mathf.Clamp01(normalized)));
        }
    }
}
