using HorrorGame.Vehicles;
using UnityEngine;

// New integration adapter. Clips and their spatial settings come from the
// recovered Ironbark RV; vehicle, ignition and occupancy remain the B1 systems.
// This component only observes those systems and controls its four sources.
[DisallowMultipleComponent]
[DefaultExecutionOrder(950)]
public sealed class SenderoVehicleEngineAudio : MonoBehaviour
{
    [Header("Original B1 state")]
    public Peugeot504VehicleController vehicle;
    public Peugeot504DashboardControls dashboard;
    public Peugeot504OccupantSystem occupants;

    [Header("Recovered Ironbark audio sources")]
    public AudioSource idleSource;
    public AudioSource accelerationSource;
    public AudioSource startSource;
    public AudioSource handbrakeSource;

    [Header("Original RV levels")]
    [Range(0f, 1f)] public float idleVolume = .2f;
    [Range(0f, 1f)] public float forwardVolume = 1f;
    [Range(0f, 1f)] public float reverseVolume = .6f;
    [Range(0f, 1f)] public float accelerationVolume = 1f;
    [Range(0f, 1f)] public float startVolume = 1f;
    [Range(0f, 1f)] public float handbrakeVolume = 1f;
    [Min(.01f)] public float fadeSeconds = 1f;

    [Header("Runtime playback event counters")]
    public uint starts;
    public uint accelerationEvents;
    public uint handbrakeEvents;

    bool previousRunning;
    bool previousHealthyCranking;
    bool previousAccelerating;
    bool previousHandbrake;
    bool startAnnouncedForAttempt;
    float idleFadeFrom;
    float idleFadeTarget;
    float idleFadeElapsed;

    void OnEnable()
    {
        ResolveReferences();
        StopAllSources();
        PrepareSource(idleSource, true);
        PrepareSource(accelerationSource, false);
        PrepareSource(startSource, false);
        PrepareSource(handbrakeSource, false);

        // Capture the real baseline. Enabling the adapter is not an ignition or
        // handbrake event and must not create a startup one-shot.
        previousRunning = vehicle && vehicle.engineRunning;
        previousHandbrake = vehicle && vehicle.handbrakeEngaged;
        previousHealthyCranking = HealthyCranking();
        previousAccelerating = CanPlayAcceleration();
        startAnnouncedForAttempt = previousHealthyCranking;
        idleFadeFrom = idleFadeTarget = idleVolume;
        idleFadeElapsed = 0f;
        if (idleSource) idleSource.volume = idleVolume;
    }

    void ResolveReferences()
    {
        if (!vehicle) vehicle = GetComponentInParent<Peugeot504VehicleController>();
        if (!vehicle) return;
        if (!dashboard) dashboard = vehicle.GetComponent<Peugeot504DashboardControls>();
        if (!occupants) occupants = vehicle.occupantSystem;
        if (!occupants) occupants = vehicle.GetComponent<Peugeot504OccupantSystem>();
    }

    static void PrepareSource(AudioSource source, bool loop)
    {
        if (!source) return;
        source.playOnAwake = false;
        source.loop = loop;
        source.pitch = 1f;
        // Clip, mixer, 3D blend, attenuation and transforms are authored outside
        // this adapter. It does not create sources, clips or synthesized sound.
    }

    bool HealthyCranking()
    {
        return vehicle && dashboard && dashboard.IsEngineStarting
            && string.IsNullOrEmpty(vehicle.BatteryStartBlockReason);
    }

    bool CanPlayAcceleration()
    {
        return vehicle && vehicle.engineRunning
            && vehicle.CurrentThrottleInput > .1f && vehicle.currentGear != 0
            && !vehicle.handbrakeEngaged && vehicle.CanDriveNow;
    }

    bool DriverOccupiesSeat()
    {
        return vehicle && vehicle.DriverActive && occupants
            && (occupants.LocalSeatIndex == 0 || occupants.GetOccupant(0));
    }

    void LateUpdate()
    {
        if (!vehicle)
        {
            StopAllSources();
            return;
        }

        bool running = vehicle.engineRunning;
        bool healthyCranking = HealthyCranking();
        bool accelerating = CanPlayAcceleration();

        if (healthyCranking && !previousHealthyCranking && !running)
            AnnounceStart();

        // StartEngine() is also a valid original API path (for external input).
        // Do not replay the one-shot when a dashboard attempt already announced it.
        if (running && !previousRunning && !startAnnouncedForAttempt)
            AnnounceStart();

        if (running)
        {
            if (idleSource)
            {
                PrepareSource(idleSource, true);
                if (!idleSource.isPlaying && CanPlay(idleSource))
                {
                    idleSource.volume = idleVolume;
                    idleFadeFrom = idleFadeTarget = idleVolume;
                    idleFadeElapsed = 0f;
                    idleSource.Play();
                }

                float target = idleVolume;
                if (vehicle.CurrentThrottleInput > .1f)
                {
                    if (vehicle.currentGear > 0) target = forwardVolume;
                    else if (vehicle.currentGear < 0) target = reverseVolume;
                }
                FadeIdle(target);
            }

            if (accelerating && !previousAccelerating
                && PlayOneShotSource(accelerationSource, accelerationVolume))
                accelerationEvents++;
        }
        else
        {
            StopSource(idleSource);
            StopSource(accelerationSource);
            if (!healthyCranking)
            {
                StopSource(startSource);
                startAnnouncedForAttempt = false;
            }
        }

        // This clip is the recovered handbrake, not an engine-stop recording.
        if (vehicle.handbrakeEngaged && !previousHandbrake && DriverOccupiesSeat()
            && PlayOneShotSource(handbrakeSource, handbrakeVolume))
            handbrakeEvents++;

        previousRunning = running;
        previousHealthyCranking = healthyCranking;
        previousAccelerating = accelerating;
        previousHandbrake = vehicle.handbrakeEngaged;
    }

    void AnnounceStart()
    {
        startAnnouncedForAttempt = true;
        if (PlayOneShotSource(startSource, startVolume)) starts++;
    }

    void FadeIdle(float target)
    {
        target = Mathf.Clamp01(target);
        if (!Mathf.Approximately(target, idleFadeTarget))
        {
            idleFadeFrom = idleSource.volume;
            idleFadeTarget = target;
            idleFadeElapsed = 0f;
        }
        idleFadeElapsed += Time.deltaTime;
        idleSource.volume = Mathf.Lerp(idleFadeFrom, idleFadeTarget,
            Mathf.Clamp01(idleFadeElapsed / Mathf.Max(.01f, fadeSeconds)));
    }

    static bool CanPlay(AudioSource source)
    {
        return source && source.enabled && source.gameObject.activeInHierarchy
            && source.clip;
    }

    static bool PlayOneShotSource(AudioSource source, float volume)
    {
        if (!CanPlay(source)) return false;
        PrepareSource(source, false);
        source.volume = Mathf.Clamp01(volume);
        source.Play();
        return true;
    }

    static void StopSource(AudioSource source)
    {
        if (source) source.Stop();
    }

    void StopAllSources()
    {
        StopSource(idleSource);
        StopSource(accelerationSource);
        StopSource(startSource);
        StopSource(handbrakeSource);
    }

    void OnDisable()
    {
        StopAllSources();
    }
}
