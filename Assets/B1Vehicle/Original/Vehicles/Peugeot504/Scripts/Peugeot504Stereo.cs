using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(860)]
    public sealed class Peugeot504Stereo : MonoBehaviour
    {
        const float AimDistance = 1.35f;
        const float VolumeStep = .05f;

        static readonly int BaseColorId = Shader.PropertyToID("_BaseColor");
        static readonly int ColorId = Shader.PropertyToID("_Color");
        static readonly int EmissionColorId = Shader.PropertyToID("_EmissionColor");
        static readonly Color PoweredTextColor = new Color(.10f, .67f, .74f, 1f);
        static readonly Color LabelOffColor = new Color(.45f, .48f, .46f, 1f);
        static readonly Color LabelOnColor = new Color(.14f, .60f, .66f, 1f);
        static readonly Color LabelOnEmission = new Color(.01f, .08f, .09f, 1f);
        static readonly Color LitOffColor = new Color(.012f, .018f, .019f, 1f);
        static readonly Color LitOnColor = new Color(.025f, .22f, .27f, 1f);
        static readonly Color LitOnEmission = new Color(.02f, .30f, .36f, 1f);
        static readonly Color ScreenOffColor = new Color(.002f, .003f, .004f, 1f);
        static readonly Color ScreenOnColor = new Color(.008f, .028f, .029f, 1f);
        static readonly Color ScreenOnEmission = new Color(.002f, .018f, .021f, 1f);
        static readonly int[] SpectrumBandEdges = { 1, 2, 4, 7, 12, 20, 33, 52, 79, 128 };

        [Header("Vehicle")]
        public Peugeot504OccupantSystem occupants;

        [Header("Audio")]
        public AudioSource speaker;
        public AudioClip[] stations;
        public string[] stationNames;
        public string[] frequencies;

        [Header("Display")]
        public TextMesh stationDisplay;
        public TextMesh statusDisplay;
        public TextMesh volumeDisplay;
        public TextMesh[] backlitLabels;
        public Renderer[] backlitSymbols;
        public Renderer[] litParts;
        public Renderer screenSurface;
        public Transform[] spectrumBars;
        public float spectrumMaxHeight = .014f;

        [Header("Physical controls")]
        public Transform volumeKnob;
        public Quaternion volumeKnobRestRotation = Quaternion.identity;

        readonly RaycastHit[] aimHits = new RaycastHit[32];
        readonly float[] spectrumSamples = new float[128];
        MaterialPropertyBlock litProperties;
        Transform[] calibratedSpectrumBars;
        Renderer[] spectrumRenderers;
        Vector3[] spectrumRestPositions;
        Vector3[] spectrumRestScales;
        float[] spectrumLevels;
        Transform calibratedKnob;
        Quaternion knobRestRotation;
        float nextSpectrumRefresh;
        Peugeot504StereoControl powerControl;
        Peugeot504StereoControl nextControl;
        Peugeot504StereoControl volumeDownControl;
        Peugeot504StereoControl volumeUpControl;
        bool controlsCached;
        int controlsTickFrame = -1;
        bool powered;
        bool paused;
        bool muted;
        int stationIndex;
        float volume = .35f;

        public bool IsPowered => powered;
        public bool IsPaused => powered && paused;
        public bool IsMuted => muted;
        public int StationIndex => stationIndex;
        public float Volume => volume;

        void Awake()
        {
            ConfigureSpeaker();
            CaptureKnobRestRotation();
            ApplyState(false);
        }

        void OnEnable()
        {
            ConfigureSpeaker();
            CaptureKnobRestRotation();
            ApplyState(powered);
        }

        void Update()
        {
            if (!Application.isPlaying || !powered || paused || muted || !speaker
                || !speaker.isPlaying || Time.unscaledTime < nextSpectrumRefresh)
                return;

            nextSpectrumRefresh = Time.unscaledTime + .06f;
            UpdateSpectrumBars();
        }

        void ConfigureSpeaker()
        {
            if (!speaker) return;
            speaker.playOnAwake = false;
            speaker.loop = true;
            speaker.spatialBlend = 1f;
            speaker.minDistance = 1f;
            speaker.maxDistance = 14f;
            speaker.rolloffMode = AudioRolloffMode.Logarithmic;
            speaker.dopplerLevel = 0f;
            speaker.volume = muted ? 0f : volume;
        }

        void CaptureKnobRestRotation()
        {
            if (!volumeKnob || calibratedKnob == volumeKnob) return;
            calibratedKnob = volumeKnob;
            knobRestRotation = volumeKnobRestRotation;
        }

        public void SetPower(bool on)
        {
            if (powered == on)
            {
                ApplyState(on);
                return;
            }

            powered = on;
            if (!powered)
            {
                paused = false;
                if (speaker) speaker.Stop();
            }
            else
            {
                paused = false;
                PlayCurrentStation();
            }

            ApplyState(false);
        }

        public void ApplyOnlineState(bool on, bool isPaused, bool isMuted, int station, float level)
        {
            int count = StationCount();
            int nextStation = count > 0 ? Mathf.Clamp(station, 0, count - 1) : 0;
            bool changedStation = stationIndex != nextStation;
            stationIndex = nextStation;
            bool changedPower = powered != on;
            powered = on;
            muted = isMuted;
            volume = Mathf.Clamp01(level);
            if (!on) { if (speaker && speaker.isPlaying) speaker.Stop(); }
            else if (changedPower || changedStation) PlayCurrentStation();
            if (speaker && paused != isPaused)
            {
                if (isPaused) speaker.Pause();
                else speaker.UnPause();
            }
            paused = isPaused;
            ApplyState(false);
        }

        public void ActivateOnline(Peugeot504StereoControlKind kind)
        {
            switch (kind)
            {
                case Peugeot504StereoControlKind.Power: SetPower(!powered); break;
                case Peugeot504StereoControlKind.Next: Next(); break;
                case Peugeot504StereoControlKind.Previous: Previous(); break;
                case Peugeot504StereoControlKind.PlayPause: PlayPause(); break;
                case Peugeot504StereoControlKind.Volume: ToggleMute(); break;
                case Peugeot504StereoControlKind.VolumeDown: AdjustVolume(-1f); break;
                case Peugeot504StereoControlKind.VolumeUp: AdjustVolume(1f); break;
            }
        }

        public void TogglePower()
        {
            RequestOccupantRadioGesture();
            SetPower(!powered);
        }

        public void Next()
        {
            ChangeStation(1);
        }

        public void Previous()
        {
            ChangeStation(-1);
        }

        void ChangeStation(int direction)
        {
            int count = StationCount();
            stationIndex = count > 0 ? Wrap(stationIndex + direction, count) : 0;
            powered = true;
            paused = false;
            PlayCurrentStation();
            ApplyState(false);
        }

        public void PlayPause()
        {
            if (!powered)
            {
                SetPower(true);
                return;
            }

            if (paused)
            {
                paused = false;
                if (speaker)
                {
                    if (!speaker.clip)
                        PlayCurrentStation();
                    else
                        speaker.UnPause();
                }
            }
            else
            {
                paused = true;
                if (speaker) speaker.Pause();
            }

            ApplyState(false);
        }

        public void ToggleMute()
        {
            muted = !muted;
            ApplyState(false);
        }

        public void SetVolume(float value)
        {
            volume = Mathf.Clamp01(Mathf.Round(value / VolumeStep) * VolumeStep);
            ApplyState(false);
        }

        public void AdjustVolume(float direction)
        {
            if (Mathf.Approximately(direction, 0f)) return;
            if (muted) muted = false;
            SetVolume(volume + Mathf.Sign(direction) * VolumeStep);
        }

        public void Activate(Peugeot504StereoControlKind kind)
        {
            if (!CanUseStereoInteraction()) return;
            if (kind != Peugeot504StereoControlKind.Power) RequestOccupantRadioGesture();
            switch (kind)
            {
                case Peugeot504StereoControlKind.Power:
                    TogglePower();
                    break;
                case Peugeot504StereoControlKind.Previous:
                    Previous();
                    break;
                case Peugeot504StereoControlKind.Next:
                    Next();
                    break;
                case Peugeot504StereoControlKind.PlayPause:
                    PlayPause();
                    break;
                case Peugeot504StereoControlKind.Volume:
                    ToggleMute();
                    break;
                case Peugeot504StereoControlKind.VolumeDown:
                    AdjustVolume(-1f);
                    break;
                case Peugeot504StereoControlKind.VolumeUp:
                    AdjustVolume(1f);
                    break;
            }
        }

        bool CanUseStereoInteraction()
        {
            // Preserve exterior interaction. Inside, only the front two seats can
            // reach the fascia; rear-seat prompts and input must both be rejected.
            return !occupants || (occupants.LocalSeatIndex < 2
                && !occupants.IsSeatTransitioning
                && !Peugeot504OpeningGesture.IsBusy(occupants));
        }

        public bool IsAimed(Camera cam, Transform player)
        {
            if (!cam || !CanUseStereoInteraction()) return false;
            return IsAimedGeometry(cam, player);
        }

        public bool IsAimedOnline(Camera cam, Transform player, int seat)
        {
            if (!cam || !player || !occupants || seat < -1 || seat > 1) return false;
            // Remote actions must use the requesting actor's seat, rather than
            // the local host's dashboard/gesture context.
            if (seat >= 0 && occupants.GetOccupant(seat) != player) return false;
            if (seat < 0)
                for (int i = 0; i < 4; i++)
                    if (occupants.GetOccupant(i) == player) return false;
            return IsAimedGeometry(cam, player);
        }

        bool IsAimedGeometry(Camera cam, Transform player)
        {
            // The face of the DIN unit points toward local -Z. This rejects rays
            // from behind the housing before considering any of its colliders.
            if (Vector3.Dot(cam.transform.position - transform.position, transform.forward) >= -.003f)
                return false;

            Ray ray = new Ray(cam.transform.position, cam.transform.forward);
            int count = Physics.RaycastNonAlloc(
                ray,
                aimHits,
                AimDistance,
                Physics.AllLayers,
                QueryTriggerInteraction.Collide);
            SortHitsByDistance(count);

            for (int i = 0; i < count; i++)
            {
                Collider hitCollider = aimHits[i].collider;
                if (!hitCollider) continue;

                Transform hitTransform = hitCollider.transform;
                if (player && (hitTransform == player || hitTransform.IsChildOf(player)))
                    continue;

                if (hitTransform == transform || hitTransform.IsChildOf(transform))
                    return true;

                if (hitCollider.isTrigger)
                    continue;

                return false;
            }

            return false;
        }

        public bool TryGetAimedControl(
            Camera cam,
            Transform player,
            out Peugeot504StereoControl control)
        {
            control = null;
            if (!cam || !CanUseStereoInteraction()) return false;
            return TryGetAimedControlGeometry(cam, player, out control);
        }

        public bool TryGetAimedOnlineControl(
            Camera cam, Transform player, int seat, out Peugeot504StereoControl control)
        {
            control = null;
            return IsAimedOnline(cam, player, seat)
                && TryGetAimedControlGeometry(cam, player, out control);
        }

        bool TryGetAimedControlGeometry(
            Camera cam, Transform player, out Peugeot504StereoControl control)
        {
            control = null;
            Ray ray = new Ray(cam.transform.position, cam.transform.forward);
            int count = Physics.RaycastNonAlloc(
                ray,
                aimHits,
                AimDistance,
                Physics.AllLayers,
                QueryTriggerInteraction.Collide);
            SortHitsByDistance(count);

            for (int i = 0; i < count; i++)
            {
                Collider hitCollider = aimHits[i].collider;
                if (!hitCollider) continue;

                Transform hitTransform = hitCollider.transform;
                if (player && (hitTransform == player || hitTransform.IsChildOf(player)))
                    continue;

                // Stereo controls intentionally use triggers. Resolve them before
                // skipping other trigger volumes such as SeatRay helpers.
                Peugeot504StereoControl candidate =
                    hitCollider.GetComponentInParent<Peugeot504StereoControl>();
                if (candidate && candidate.stereo == this)
                {
                    control = candidate;
                    return true;
                }

                if (hitCollider.isTrigger)
                    continue;

                // The closest ordinary collider is opaque to interaction. The
                // fascia collider therefore blocks controls hidden by the radio.
                return false;
            }

            return false;
        }

        public bool TryInteract(Camera cam, Transform player)
        {
            if (!IsAimed(cam, player)) return false;
            AnimateControl(Peugeot504StereoControlKind.Power);
            TogglePower();
            return true;
        }

        public string GetPrompt(Camera cam, Transform player)
        {
            if (!IsAimed(cam, player)) return string.Empty;
            return powered ? "E Apagar radio" : "E Prender radio";
        }

        public void TickScroll(Camera cam, Transform player)
        {
            TickControls(cam, player);
        }

        public void TickControls(Camera cam, Transform player)
        {
            if (HorrorGame.Online.OnlineAuthority.InputBlocked || !IsAimed(cam, player)
                || (occupants && (occupants.IsSeatTransitioning
                    || Peugeot504OpeningGesture.IsBusy(occupants)))
                || Cursor.lockState != CursorLockMode.Locked
                || controlsTickFrame == Time.frameCount)
                return;

            controlsTickFrame = Time.frameCount;
            Mouse mouse = Mouse.current;
            if (mouse == null) return;

            float scroll = mouse.scroll.ReadValue().y;
            if (!Mathf.Approximately(scroll, 0f))
            {
                bool increase = scroll > 0f;
                bool applied = true;
                if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
                    applied = HorrorGame.Online.OnlineAuthority.TrySendVehicleAction((int)(increase
                        ? HorrorGame.Online.OnlineVehicleAction.StereoVolumeUp
                        : HorrorGame.Online.OnlineVehicleAction.StereoVolumeDown));
                else
                    AdjustVolume(increase ? 1f : -1f);
                if (applied) AnimateControl(increase
                    ? Peugeot504StereoControlKind.VolumeUp
                    : Peugeot504StereoControlKind.VolumeDown);
            }

            if (mouse.rightButton.wasPressedThisFrame)
            {
                bool applied = true;
                if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
                    applied = HorrorGame.Online.OnlineAuthority.TrySendVehicleAction(
                        (int)HorrorGame.Online.OnlineVehicleAction.StereoNext);
                else
                    Next();
                if (applied) AnimateControl(Peugeot504StereoControlKind.Next);
            }
        }

        void AnimateControl(Peugeot504StereoControlKind kind)
        {
            RequestOccupantRadioGesture();
            AnimateOnlineControl(kind);
        }

        public void AnimateOnlineControl(Peugeot504StereoControlKind kind)
        {
            CacheControls();
            Peugeot504StereoControl control = null;
            switch (kind)
            {
                case Peugeot504StereoControlKind.Power:
                    control = powerControl;
                    break;
                case Peugeot504StereoControlKind.Next:
                    control = nextControl;
                    break;
                case Peugeot504StereoControlKind.VolumeDown:
                    control = volumeDownControl;
                    break;
                case Peugeot504StereoControlKind.VolumeUp:
                    control = volumeUpControl;
                    break;
            }
            if (control) control.AnimatePress();
        }

        void RequestOccupantRadioGesture()
        {
            if (!Application.isPlaying || !occupants || !CanUseStereoInteraction()) return;
            var pose = occupants.GetComponent<Peugeot504DriverPose>();
            if (pose) pose.RequestDashboardGesture("Radio", volumeKnob ? volumeKnob : transform);
        }

        void CacheControls()
        {
            if (controlsCached) return;
            controlsCached = true;
            Peugeot504StereoControl[] controls =
                GetComponentsInChildren<Peugeot504StereoControl>(true);
            for (int i = 0; i < controls.Length; i++)
            {
                Peugeot504StereoControl control = controls[i];
                if (!control) continue;
                switch (control.kind)
                {
                    case Peugeot504StereoControlKind.Power:
                        powerControl = control;
                        break;
                    case Peugeot504StereoControlKind.Next:
                        nextControl = control;
                        break;
                    case Peugeot504StereoControlKind.VolumeDown:
                        volumeDownControl = control;
                        break;
                    case Peugeot504StereoControlKind.VolumeUp:
                        volumeUpControl = control;
                        break;
                }
            }
        }

        void SortHitsByDistance(int count)
        {
            for (int i = 1; i < count; i++)
            {
                RaycastHit value = aimHits[i];
                int j = i - 1;
                while (j >= 0 && aimHits[j].distance > value.distance)
                {
                    aimHits[j + 1] = aimHits[j];
                    j--;
                }
                aimHits[j + 1] = value;
            }
        }

        void PlayCurrentStation()
        {
            if (!speaker) return;

            AudioClip clip = ClipAt(stationIndex);
            if (speaker.clip != clip)
                speaker.clip = clip;
            speaker.volume = muted ? 0f : volume;
            if (clip) speaker.Play();
            else speaker.Stop();
        }

        void ApplyState(bool synchronizePlayback)
        {
            volume = Mathf.Clamp01(volume);
            int count = StationCount();
            stationIndex = count > 0 ? Wrap(stationIndex, count) : 0;

            if (speaker)
            {
                speaker.volume = muted ? 0f : volume;
                if (!powered)
                {
                    speaker.Stop();
                }
                else if (synchronizePlayback)
                {
                    AudioClip clip = ClipAt(stationIndex);
                    if (speaker.clip != clip) speaker.clip = clip;
                    if (clip && !speaker.isPlaying)
                    {
                        speaker.Play();
                        if (paused) speaker.Pause();
                    }
                }
            }

            RefreshAppearance();
        }

        public void RefreshAppearance()
        {
            RefreshDisplay();
            RefreshLitParts();
            RefreshKnob();
            RefreshSpectrumBars(!powered || paused || muted);
        }

        void RefreshDisplay()
        {
            if (stationDisplay)
            {
                stationDisplay.color = PoweredTextColor;
                stationDisplay.text = powered
                    ? NameAt(stationIndex) + " " + FrequencyAt(stationIndex)
                    : string.Empty;
                SetTextRendererEnabled(stationDisplay, powered);
            }
            if (statusDisplay)
            {
                statusDisplay.color = PoweredTextColor;
                statusDisplay.text = powered ? (paused ? "PAUSA" : "STEREO") : string.Empty;
                SetTextRendererEnabled(statusDisplay, powered);
            }
            if (volumeDisplay)
            {
                volumeDisplay.color = PoweredTextColor;
                volumeDisplay.text = powered
                    ? muted ? "MUTE" : "VOL " + Mathf.RoundToInt(volume * 100f)
                    : string.Empty;
                SetTextRendererEnabled(volumeDisplay, powered);
            }

            if (backlitLabels != null)
            {
                Color labelColor = powered ? LabelOnColor : LabelOffColor;
                for (int i = 0; i < backlitLabels.Length; i++)
                {
                    TextMesh label = backlitLabels[i];
                    if (label) label.color = labelColor;
                }
            }
        }

        static void SetTextRendererEnabled(TextMesh text, bool enabled)
        {
            Renderer textRenderer = text.GetComponent<Renderer>();
            if (textRenderer) textRenderer.enabled = enabled;
        }

        void RefreshLitParts()
        {
            if (litProperties == null) litProperties = new MaterialPropertyBlock();

            Color baseColor = powered ? LitOnColor : LitOffColor;
            Color emissionColor = powered ? LitOnEmission : Color.black;
            if (litParts != null)
            {
                for (int i = 0; i < litParts.Length; i++)
                    SetRendererColors(litParts[i], baseColor, emissionColor);
            }

            if (backlitSymbols != null)
            {
                Color symbolColor = powered ? LabelOnColor : LabelOffColor;
                Color symbolEmission = powered ? LabelOnEmission : Color.black;
                for (int i = 0; i < backlitSymbols.Length; i++)
                    SetRendererColors(backlitSymbols[i], symbolColor, symbolEmission);
            }

            SetRendererColors(
                screenSurface,
                powered ? ScreenOnColor : ScreenOffColor,
                powered ? ScreenOnEmission : Color.black);
        }

        void SetRendererColors(Renderer target, Color baseColor, Color emissionColor)
        {
            if (!target) return;
            target.GetPropertyBlock(litProperties);
            litProperties.SetColor(BaseColorId, baseColor);
            litProperties.SetColor(ColorId, baseColor);
            litProperties.SetColor(EmissionColorId, emissionColor);
            target.SetPropertyBlock(litProperties);
        }

        void RefreshKnob()
        {
            CaptureKnobRestRotation();
            if (!volumeKnob) return;
            float angle = Mathf.Lerp(-130f, 130f, volume);
            volumeKnob.localRotation = knobRestRotation
                * Quaternion.AngleAxis(angle, Vector3.forward);
        }

        void RefreshSpectrumBars(bool resetToBaseline)
        {
            CaptureSpectrumBars();
            if (calibratedSpectrumBars == null) return;

            for (int i = 0; i < calibratedSpectrumBars.Length; i++)
            {
                if (spectrumRenderers[i]) spectrumRenderers[i].enabled = powered;
                if (resetToBaseline) SetSpectrumBarHeight(i, BaselineForBar(i));
            }
        }

        void CaptureSpectrumBars()
        {
            int count = spectrumBars != null ? Mathf.Min(9, spectrumBars.Length) : 0;
            if (count == 0)
            {
                calibratedSpectrumBars = null;
                return;
            }

            if (calibratedSpectrumBars == null || calibratedSpectrumBars.Length != count)
            {
                calibratedSpectrumBars = new Transform[count];
                spectrumRenderers = new Renderer[count];
                spectrumRestPositions = new Vector3[count];
                spectrumRestScales = new Vector3[count];
                spectrumLevels = new float[count];
            }

            for (int i = 0; i < count; i++)
            {
                Transform bar = spectrumBars[i];
                if (calibratedSpectrumBars[i] == bar) continue;
                calibratedSpectrumBars[i] = bar;
                spectrumRenderers[i] = bar ? bar.GetComponent<Renderer>() : null;
                spectrumRestPositions[i] = bar ? bar.localPosition : Vector3.zero;
                spectrumRestScales[i] = bar ? bar.localScale : Vector3.one;
                // The saved prefab uses the off-state bar height. Recover the
                // authored maximum from its fixed bottom edge on fresh loads.
                if (bar)
                {
                    spectrumRestPositions[i].y += (spectrumMaxHeight - bar.localScale.y) * .5f;
                    spectrumRestScales[i].y = spectrumMaxHeight;
                }
                spectrumLevels[i] = BaselineForScale(spectrumRestScales[i].y);
            }
        }

        void UpdateSpectrumBars()
        {
            CaptureSpectrumBars();
            if (calibratedSpectrumBars == null) return;

            speaker.GetSpectrumData(spectrumSamples, 0, FFTWindow.BlackmanHarris);
            int count = Mathf.Min(calibratedSpectrumBars.Length, 9);
            for (int i = 0; i < count; i++)
            {
                int start = SpectrumBandEdges[i];
                int end = SpectrumBandEdges[i + 1];
                float energy = 0f;
                for (int sample = start; sample < end; sample++)
                    energy += spectrumSamples[sample];
                energy /= Mathf.Max(1, end - start);

                float baseline = BaselineForBar(i);
                float target = Mathf.Lerp(baseline, 1f,
                    Mathf.Clamp01(Mathf.Sqrt(energy) * 12f));
                spectrumLevels[i] = Mathf.Lerp(spectrumLevels[i], target, .48f);
                SetSpectrumBarHeight(i, spectrumLevels[i]);
            }
        }

        float BaselineForBar(int index)
        {
            return BaselineForScale(spectrumRestScales[index].y);
        }

        static float BaselineForScale(float maximumHeight)
        {
            return Mathf.Clamp01(.0007f / Mathf.Max(.0001f, Mathf.Abs(maximumHeight)));
        }

        void SetSpectrumBarHeight(int index, float normalizedHeight)
        {
            Transform bar = calibratedSpectrumBars[index];
            if (!bar) return;

            normalizedHeight = Mathf.Clamp01(normalizedHeight);
            spectrumLevels[index] = normalizedHeight;
            Vector3 scale = spectrumRestScales[index];
            scale.y *= normalizedHeight;
            Vector3 position = spectrumRestPositions[index];
            position.y += (scale.y - spectrumRestScales[index].y) * .5f;
            bar.localScale = scale;
            bar.localPosition = position;
        }

        int StationCount()
        {
            int clips = stations != null ? stations.Length : 0;
            int names = stationNames != null ? stationNames.Length : 0;
            int stationFrequencies = frequencies != null ? frequencies.Length : 0;
            return Mathf.Max(clips, Mathf.Max(names, stationFrequencies));
        }

        AudioClip ClipAt(int index)
        {
            return stations != null && index >= 0 && index < stations.Length
                ? stations[index]
                : null;
        }

        string NameAt(int index)
        {
            if (stationNames != null && index >= 0 && index < stationNames.Length
                && !string.IsNullOrWhiteSpace(stationNames[index]))
                return stationNames[index];
            return "EMISORA " + (index + 1);
        }

        string FrequencyAt(int index)
        {
            if (frequencies != null && index >= 0 && index < frequencies.Length
                && !string.IsNullOrWhiteSpace(frequencies[index]))
                return frequencies[index];
            return "--.-";
        }

        static int Wrap(int value, int count)
        {
            if (count <= 0) return 0;
            int result = value % count;
            return result < 0 ? result + count : result;
        }
    }
}
