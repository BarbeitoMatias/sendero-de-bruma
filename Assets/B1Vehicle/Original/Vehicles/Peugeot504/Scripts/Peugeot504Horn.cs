using UnityEngine;

namespace HorrorGame.Vehicles
{
    // The centre pad remains part of the rotating steering wheel. Only its small
    // trigger is interactive; the existing wheel mesh and steering stay unchanged.
    [DisallowMultipleComponent]
    public sealed class Peugeot504Horn : MonoBehaviour
    {
        public Peugeot504OccupantSystem occupants;
        public Collider padTarget;
        [Min(.5f)] public float interactionDistance = 1.25f;
        [Range(0f, 1f)] public float volume = .5f;

        readonly RaycastHit[] hits = new RaycastHit[24];
        AudioSource source;
        AudioClip hornClip;
        public uint OnlineSequence { get; private set; }
        public void PlayOnlineHorn(bool countEvent = true)
        {
            if (countEvent) OnlineSequence++;
            if (source && hornClip) source.PlayOneShot(hornClip, volume);
        }

        void Awake()
        {
            if (!occupants) occupants = GetComponent<Peugeot504OccupantSystem>();
            source = GetComponent<AudioSource>();
            if (!source) source = gameObject.AddComponent<AudioSource>();
            source.playOnAwake = false;
            source.spatialBlend = .8f;
            source.minDistance = 1.5f;
            source.maxDistance = 24f;
            source.rolloffMode = AudioRolloffMode.Logarithmic;
            hornClip = BuildClip();
        }

        public bool IsAimed(Camera camera, Transform player)
        {
            if (!camera || !padTarget || !occupants
                || occupants.LocalSeatIndex != 0 || occupants.IsSeatTransitioning
                || Peugeot504OpeningGesture.IsBusy(occupants)
                || Cursor.lockState != CursorLockMode.Locked)
                return false;

            int count = Physics.RaycastNonAlloc(camera.transform.position,
                camera.transform.forward, hits, interactionDistance,
                Physics.AllLayers, QueryTriggerInteraction.Collide);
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
                if (!hit) continue;
                if (player && (hit.transform == player || hit.transform.IsChildOf(player)))
                    continue;
                if (hit == padTarget) return true;
                if (!hit.isTrigger) return false;
            }
            return false;
        }

        public bool TryInteract(Camera camera, Transform player)
        {
            if (!IsAimed(camera, player)) return false;
            PlayOnlineHorn();
            return true;
        }

        public string GetPrompt(Camera camera, Transform player)
        {
            return IsAimed(camera, player) ? "E / Clic  -  Bocina" : string.Empty;
        }

        static AudioClip BuildClip()
        {
            const int rate = 22050;
            const float duration = .52f;
            int count = Mathf.RoundToInt(rate * duration);
            var samples = new float[count];
            for (int i = 0; i < count; i++)
            {
                float t = i / (float)rate;
                float attack = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01(t / .025f));
                float release = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01((duration - t) / .11f));
                float pitchA = 2f * Mathf.PI * 330f * t;
                float pitchB = 2f * Mathf.PI * 392f * t;
                samples[i] = (Mathf.Sin(pitchA) * .38f
                    + Mathf.Sin(pitchA * 2f) * .10f
                    + Mathf.Sin(pitchB) * .35f
                    + Mathf.Sin(pitchB * 2f) * .08f) * attack * release;
            }
            var clip = AudioClip.Create("Peugeot504_Horn", count, 1, rate, false);
            clip.SetData(samples, 0);
            return clip;
        }
    }
}
