using UnityEngine;

namespace HorrorGame.Vehicles
{
    public enum Peugeot504StereoControlKind
    {
        Power,
        Previous,
        Next,
        PlayPause,
        Volume,
        VolumeDown,
        VolumeUp
    }

    [DisallowMultipleComponent]
    public sealed class Peugeot504StereoControl : MonoBehaviour
    {
        const float PressDepth = .0015f;
        const float PressDuration = .12f;

        public Peugeot504Stereo stereo;
        public Peugeot504StereoControlKind kind;

        Vector3 restLocalPosition;
        float pressStarted = -100f;
        bool calibrated;

        void Awake()
        {
            Calibrate();
            ResolveStereo();
        }

        void OnEnable()
        {
            Calibrate();
            ResolveStereo();
        }

        void ResolveStereo()
        {
            if (!stereo) stereo = GetComponentInParent<Peugeot504Stereo>();
        }

        void Calibrate()
        {
            if (calibrated) return;
            restLocalPosition = transform.localPosition;
            calibrated = true;
        }

        public void Activate()
        {
            ResolveStereo();
            if (!stereo) return;
            AnimatePress();
            stereo.Activate(kind);
        }

        public void AnimatePress()
        {
            pressStarted = Time.unscaledTime;
        }

        void LateUpdate()
        {
            if (!calibrated) Calibrate();

            float age = Time.unscaledTime - pressStarted;
            float press = 0f;
            if (age >= 0f && age < PressDuration)
            {
                float half = PressDuration * .5f;
                press = age < half ? age / half : 1f - (age - half) / half;
                press = Mathf.SmoothStep(0f, 1f, press);
            }
            transform.localPosition = restLocalPosition + Vector3.forward * (PressDepth * press);
        }
    }
}
