using UnityEngine;

namespace HorrorGame.Vehicles
{
    // Optional runtime-only effect. VehicleController remains the sole owner
    // of input, clutch and WheelCollider torque.
    [DisallowMultipleComponent]
    public sealed class Peugeot504RearLaunch : MonoBehaviour
    {
        const float ChargeSeconds = .40f;
        const float Duration = 1.60f;
        Peugeot504VehicleController vehicle;
        float charge, elapsed = -1f;
        ParticleSystem leftSmoke, rightSmoke;
        Material smokeMaterial;

        public bool Active => isActiveAndEnabled && elapsed >= 0f;
        public float ChargeNormalized => Mathf.Clamp01(charge / ChargeSeconds);
        public int TriggerCount { get; private set; }
        public int ParticleCount => (leftSmoke ? leftSmoke.particleCount : 0)
            + (rightSmoke ? rightSmoke.particleCount : 0);
        public float TorqueMultiplier => Active
            ? 1f + .80f * Mathf.SmoothStep(0f, 1f, elapsed / .25f)
                * (1f - Mathf.SmoothStep(0f, 1f, (elapsed - .70f) / .90f))
            : 1f;

        public void Bind(Peugeot504VehicleController owner) => vehicle = owner;

        bool CanDriveLaunch => vehicle && vehicle.DriverActive && !vehicle.ExternalInputActive
            && vehicle.automaticTransmission && vehicle.engineRunning && vehicle.currentGear == 1
            && vehicle.CurrentBrakeInput < .001f && vehicle.CurrentThrottleInput > .55f
            && string.IsNullOrEmpty(vehicle.GetDriveBlockReason());

        bool BothRearGrounded => vehicle.rearLeftCollider && vehicle.rearRightCollider
            && vehicle.rearLeftCollider.GetGroundHit(out _)
            && vehicle.rearRightCollider.GetGroundHit(out _);

        public void HandbrakeChanged(bool wasEngaged, bool engaged)
        {
            if (engaged) Cancel();
            else if (wasEngaged && ChargeNormalized >= .999f && CanDriveLaunch
                && vehicle.SpeedKph < 1f && vehicle.engineRPM >= 2000f && BothRearGrounded)
            {
                elapsed = 0f;
                TriggerCount++;
            }
            charge = 0f;
        }

        public void Tick(float dt)
        {
            if (!vehicle || !isActiveAndEnabled) return;
            if (vehicle.handbrakeEngaged && CanDriveLaunch && vehicle.SpeedKph < 1f
                && vehicle.engineRPM >= 2000f && BothRearGrounded)
                charge = Mathf.Min(ChargeSeconds, charge + dt);
            else charge = 0f;

            if (Active)
            {
                if (!CanDriveLaunch || vehicle.handbrakeEngaged || vehicle.SpeedKph > 12f)
                    Cancel();
                else
                {
                    elapsed += dt;
                    if (elapsed >= Duration) Cancel();
                }
            }
            UpdateSmoke(vehicle.rearLeftCollider, ref leftSmoke, "RearLeft_LaunchSmoke");
            UpdateSmoke(vehicle.rearRightCollider, ref rightSmoke, "RearRight_LaunchSmoke");
        }

        void UpdateSmoke(WheelCollider wheel, ref ParticleSystem smoke, string name)
        {
            bool emit = Active && wheel && !vehicle.handbrakeEngaged
                && vehicle.CurrentClutchInput < .95f && wheel.motorTorque > 1f
                && wheel.GetGroundHit(out _);
            if (emit && !smoke) smoke = CreateSmoke(name);
            if (!smoke) return;
            var emission = smoke.emission;
            emission.enabled = emit;
            if (emit && wheel.GetGroundHit(out var hit))
            {
                smoke.transform.SetPositionAndRotation(hit.point + hit.normal * .035f,
                    Quaternion.LookRotation(hit.normal, vehicle.transform.forward));
                emission.rateOverTime = 70f * (1f - .55f * Mathf.Clamp01(elapsed / Duration));
                if (!smoke.isPlaying) smoke.Play();
            }
        }

        ParticleSystem CreateSmoke(string name)
        {
            if (!smokeMaterial)
            {
                var shader = Resources.Load<Shader>("RearTireSmokeV33");
                if (!shader) return null;
                smokeMaterial = new Material(shader) { name = "RearTireSmoke_Runtime" };
            }
            var go = new GameObject(name);
            go.transform.SetParent(transform, false);
            var smoke = go.AddComponent<ParticleSystem>();
            smoke.Stop(true, ParticleSystemStopBehavior.StopEmittingAndClear);
            var main = smoke.main;
            main.playOnAwake = false;
            main.loop = true;
            main.duration = 2f;
            main.simulationSpace = ParticleSystemSimulationSpace.World;
            main.startLifetime = new ParticleSystem.MinMaxCurve(.70f, 1.05f);
            main.startSpeed = new ParticleSystem.MinMaxCurve(.18f, .38f);
            main.startSize = new ParticleSystem.MinMaxCurve(.16f, .28f);
            main.startRotation = new ParticleSystem.MinMaxCurve(0f, Mathf.PI * 2f);
            main.startColor = new Color(.56f, .57f, .58f, .36f);
            main.gravityModifier = -.025f;
            main.maxParticles = 80;
            var emission = smoke.emission;
            emission.enabled = false;
            var shape = smoke.shape;
            shape.enabled = true;
            shape.shapeType = ParticleSystemShapeType.Cone;
            shape.angle = 30f;
            shape.radius = .065f;
            var size = smoke.sizeOverLifetime;
            size.enabled = true;
            size.size = new ParticleSystem.MinMaxCurve(1f,
                new AnimationCurve(new Keyframe(0f, .65f), new Keyframe(.5f, 1.5f), new Keyframe(1f, 2.7f)));
            var color = smoke.colorOverLifetime;
            color.enabled = true;
            var gradient = new Gradient();
            gradient.SetKeys(new[] { new GradientColorKey(Color.white, 0f),
                new GradientColorKey(Color.white, 1f) },
                new[] { new GradientAlphaKey(0f, 0f), new GradientAlphaKey(1f, .12f),
                    new GradientAlphaKey(.55f, .60f), new GradientAlphaKey(0f, 1f) });
            color.color = gradient;
            var renderer = go.GetComponent<ParticleSystemRenderer>();
            renderer.sharedMaterial = smokeMaterial;
            renderer.renderMode = ParticleSystemRenderMode.Billboard;
            renderer.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            renderer.receiveShadows = false;
            return smoke;
        }

        public void StopLaunch() { charge = 0f; Cancel(); }

        void Cancel()
        {
            elapsed = -1f;
            if (leftSmoke) { var e = leftSmoke.emission; e.enabled = false; }
            if (rightSmoke) { var e = rightSmoke.emission; e.enabled = false; }
        }

        void OnDisable()
        {
            charge = 0f;
            Cancel();
            if (leftSmoke) { Destroy(leftSmoke.gameObject); leftSmoke = null; }
            if (rightSmoke) { Destroy(rightSmoke.gameObject); rightSmoke = null; }
            if (smokeMaterial) { Destroy(smokeMaterial); smokeMaterial = null; }
        }
    }
}
