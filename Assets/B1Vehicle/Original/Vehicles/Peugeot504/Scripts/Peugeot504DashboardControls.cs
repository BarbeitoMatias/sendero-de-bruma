using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(850)]
    public sealed class Peugeot504DashboardControls : MonoBehaviour
    {
        [Header("References")]
        public Peugeot504VehicleController vehicle;
        public Peugeot504OccupantSystem occupants;
        public Light leftHeadlight;
        public Light rightHeadlight;
        public Light leftHeadlightFill;
        public Light rightHeadlightFill;

        [Header("Aged yellow headlights")]
        public float beamIntensity = 150f;
        public float fillIntensity = 42f;
        public Vector2 rightFaultInterval = new Vector2(9f, 22f);
        public Vector2 rightFaultDuration = new Vector2(.45f, 1.15f);
        public Renderer leftLens;
        public Renderer rightLens;
        public Color lensEmissionColor = new Color(1f, .82f, .48f);
        [Min(0f)] public float lensEmissionIntensity = 1.25f;

        [Header("Aimed dashboard interaction")]
        public Peugeot504DashboardButton[] buttons;
        [Min(.5f)] public float dashboardInteractionDistance = 1.15f;

        [Header("Keyboard controls")]
        public Key ignitionKey = Key.I;
        public Key headlightsKey = Key.L;
        public Key handbrakeKey = Key.Space;
        [Min(.25f)] public float engineStartHoldSeconds = 1.20f;

        float engineHoldTime;
        bool onlineStarting;
        bool onlineIgnitionPending;
        float onlineGestureRequested;
        float onlineStartTime;
        float onlineRightFault = 1f;
        bool engineStartTriggered;
        bool aimedEngineStartActive;
        bool legacyCranking;
        bool ignitionWasDown;
        bool headlightsWasDown;
        bool headlightsOn;
        bool ignitionTurningOff;
        bool neutralAfterIgnition;
        float nextRightFault;
        float rightFaultStarted = -100f;
        float rightFaultLength;
        MaterialPropertyBlock lensProperties;
        readonly RaycastHit[] dashboardHits = new RaycastHit[24];

        public bool HeadlightsOn => headlightsOn;
        public bool IsEngineStarting => onlineStarting || aimedEngineStartActive || legacyCranking;
        public bool IsIgnitionTurningOff => ignitionTurningOff;
        public bool IsEngineStopping => ignitionTurningOff || neutralAfterIgnition
            || (vehicle && vehicle.IsShutdownNeutralShifting);
        public float EngineHoldProgress => Mathf.Clamp01(
            engineHoldTime / Mathf.Max(.1f, EngineStartAttemptSeconds));
        float EngineStartAttemptSeconds => vehicle && !string.IsNullOrEmpty(vehicle.BatteryStartBlockReason)
            ? .95f : engineStartHoldSeconds;
        bool CanAdvanceStartTimer => !vehicle || string.IsNullOrEmpty(vehicle.BatteryStartBlockReason)
            || CanMoveIgnitionVisual();

        void Awake() => Initialize();
        void OnEnable() => Initialize();

        public void Initialize()
        {
            if (!vehicle) vehicle = GetComponent<Peugeot504VehicleController>();
            if (!occupants) occupants = GetComponent<Peugeot504OccupantSystem>();
            SetHeadlights(headlightsOn);
        }

        void Update()
        {
            Initialize();
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
            {
                var clientKeys = Keyboard.current;
                if (CanUseDashboardHotkeys() && !HorrorGame.Online.OnlineAuthority.InputBlocked && clientKeys != null)
                {
                    if (clientKeys[ignitionKey].wasPressedThisFrame) RequestOnlineIgnitionGesture();
                    if (clientKeys[headlightsKey].wasPressedThisFrame)
                    {
                        RequestOccupantGesture(Peugeot504DashboardButtonKind.Headlights);
                        HorrorGame.Online.OnlineAuthority.TrySendVehicleAction((int)HorrorGame.Online.OnlineVehicleAction.Headlights);
                    }
                }
                if (onlineIgnitionPending)
                {
                    if (!occupants || occupants.LocalSeatIndex != 0 || Time.unscaledTime - onlineGestureRequested > 3f)
                        onlineIgnitionPending = false;
                    else if (CanMoveIgnitionVisual())
                    {
                        onlineIgnitionPending = false;
                        HorrorGame.Online.OnlineAuthority.TrySendVehicleAction((int)HorrorGame.Online.OnlineVehicleAction.Ignition);
                    }
                }
                return;
            }
            if (onlineStarting)
            {
                engineHoldTime = Time.unscaledTime - onlineStartTime;
                if (engineHoldTime >= EngineStartAttemptSeconds)
                {
                    onlineStarting = false;
                    if (vehicle) vehicle.StartEngine();
                }
            }

            UpdateEngineShutdown();

            var kb = Keyboard.current;
            if (!CanUseDashboardHotkeys() || kb == null)
            {
                ResetInputEdges();
                return;
            }

            bool ignitionDown = kb[ignitionKey].isPressed;
            bool ignitionPressed = ignitionDown && !ignitionWasDown && !IsEngineStopping;
            if (ignitionPressed && !RequestOccupantGesture(Peugeot504DashboardButtonKind.Engine))
                ignitionPressed = false;

            if (vehicle && vehicle.engineRunning)
            {
                aimedEngineStartActive = false;
                legacyCranking = false;
                engineHoldTime = 0f;
                engineStartTriggered = false;
                if (ignitionPressed)
                    BeginEngineShutdown();
            }
            else if (aimedEngineStartActive)
            {
                legacyCranking = false;
                if (CanAdvanceStartTimer) engineHoldTime += Time.deltaTime;
                if (engineHoldTime >= Mathf.Max(.25f, EngineStartAttemptSeconds))
                {
                    if (vehicle) vehicle.StartEngine();
                    aimedEngineStartActive = false;
                    engineHoldTime = EngineStartAttemptSeconds;
                }
            }
            else if (ignitionPressed)
            {
                legacyCranking = true;
                engineHoldTime = 0f;
            }
            else if (legacyCranking)
            {
                if (CanAdvanceStartTimer) engineHoldTime += Time.deltaTime;
                if (engineHoldTime >= Mathf.Max(.25f, EngineStartAttemptSeconds))
                {
                    if (vehicle) vehicle.StartEngine();
                    legacyCranking = false;
                    engineHoldTime = EngineStartAttemptSeconds;
                }
            }
            else
            {
                legacyCranking = false;
                engineHoldTime = 0f;
                engineStartTriggered = false;
            }

            bool headlightsDown = kb[headlightsKey].isPressed;
            if (headlightsDown && !headlightsWasDown)
                SetHeadlights(!headlightsOn);

            ignitionWasDown = ignitionDown;
            headlightsWasDown = headlightsDown;
        }

        void ResetInputEdges()
        {
            aimedEngineStartActive = false;
            legacyCranking = false;
            // A remote driver's attempt continues even when this machine has
            // no local driver using the dashboard keyboard.
            if (!onlineStarting) engineHoldTime = 0f;
            engineStartTriggered = false;
            ignitionWasDown = false;
            headlightsWasDown = false;
        }

        public void RequestOnlineIgnition()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica || !vehicle) return;
            if (vehicle.engineRunning) { onlineStarting = false; vehicle.StopEngine(); return; }
            if (onlineStarting) { onlineStarting = false; return; }
            onlineStarting = true;
            onlineStartTime = Time.unscaledTime;
            engineHoldTime = 0f;
        }

        public void RequestOnlineIgnitionGesture()
        {
            if (onlineIgnitionPending || !RequestOccupantGesture(Peugeot504DashboardButtonKind.Engine)) return;
            onlineIgnitionPending = true;
            onlineGestureRequested = Time.unscaledTime;
        }

        public float OnlineRightHeadlightBrightness => rightHeadlight && beamIntensity > 0f
            ? Mathf.Clamp01(rightHeadlight.intensity / beamIntensity) : 1f;

        public void ApplyOnlineState(bool on, bool starting, float progress, float rightBrightness)
        {
            headlightsOn = on;
            onlineStarting = starting;
            engineHoldTime = Mathf.Clamp01(progress) * EngineStartAttemptSeconds;
            onlineRightFault = Mathf.Clamp01(rightBrightness);
            if (leftHeadlight) leftHeadlight.enabled = on;
            if (rightHeadlight) rightHeadlight.enabled = on;
            if (leftHeadlightFill) leftHeadlightFill.enabled = on;
            if (rightHeadlightFill) rightHeadlightFill.enabled = on;
        }

        bool CanUseDashboardHotkeys()
        {
            return occupants
                && occupants.LocalSeatIndex == 0
                && !occupants.IsSeatTransitioning
                && !Peugeot504OpeningGesture.IsBusy(occupants)
                && Cursor.lockState == CursorLockMode.Locked;
        }

        bool CanUseDashboardInteraction()
        {
            return occupants
                && (occupants.LocalSeatIndex == 0 || occupants.LocalSeatIndex == 1)
                && !occupants.IsSeatTransitioning
                && !Peugeot504OpeningGesture.IsBusy(occupants)
                && Cursor.lockState == CursorLockMode.Locked;
        }

        bool CanUseDashboardControl(Peugeot504DashboardButtonKind kind)
        {
            return CanUseDashboardInteraction()
                && (occupants.LocalSeatIndex == 0 || kind == Peugeot504DashboardButtonKind.Headlights);
        }

        public bool IsAimed(Camera cam, Transform player)
        {
            Peugeot504DashboardButton button;
            return IsAimed(cam, player, out button);
        }

        public bool IsAimed(
            Camera cam,
            Transform player,
            out Peugeot504DashboardButton button)
        {
            button = null;
            if (!cam || !CanUseDashboardInteraction()) return false;

            Ray ray = new Ray(cam.transform.position, cam.transform.forward);
            int count = Physics.RaycastNonAlloc(
                ray,
                dashboardHits,
                dashboardInteractionDistance,
                Physics.AllLayers,
                QueryTriggerInteraction.Collide);
            SortHitsByDistance(count);

            for (int i = 0; i < count; i++)
            {
                Collider hitCollider = dashboardHits[i].collider;
                if (!hitCollider) continue;

                Transform hitTransform = hitCollider.transform;
                if (player && (hitTransform == player || hitTransform.IsChildOf(player)))
                    continue;

                Peugeot504DashboardButton candidate =
                    hitCollider.GetComponentInParent<Peugeot504DashboardButton>();
                if (candidate && candidate.owner == this)
                {
                    // Copilot may reach the light switch through aimed E only.
                    // The ignition still blocks the ray and never becomes usable.
                    if (!CanUseDashboardControl(candidate.kind)) return false;
                    // Flat controls are usable from their front face. The projecting
                    // ignition key can also be reached from above or beside the column.
                    // Occluding colliders still consume the ray below.
                    if (candidate.kind != Peugeot504DashboardButtonKind.Engine && Vector3.Dot(
                        cam.transform.position - candidate.transform.position,
                        candidate.transform.forward) >= -.003f)
                        return false;

                    button = candidate;
                    return true;
                }

                if (hitCollider.isTrigger)
                    continue;

                return false;
            }

            return false;
        }

        public bool TryInteract(Camera cam, Transform player)
        {
            Peugeot504DashboardButton button;
            if (!IsAimed(cam, player, out button)) return false;

            if (button.kind == Peugeot504DashboardButtonKind.Engine)
            {
                if (IsEngineStopping) return true;
                if (!RequestOccupantGesture(Peugeot504DashboardButtonKind.Engine)) return false;
                if (vehicle && vehicle.engineRunning)
                {
                    CancelEngineStart();
                    BeginEngineShutdown();
                }
                else if (IsEngineStarting)
                {
                    CancelEngineStart();
                }
                else if (vehicle)
                {
                    engineHoldTime = 0f;
                    engineStartTriggered = false;
                    aimedEngineStartActive = true;
                }
            }
            else
            {
                SetHeadlights(!headlightsOn);
            }

            return true;
        }

        public string GetPrompt(Camera cam, Transform player)
        {
            Peugeot504DashboardButton button;
            if (!IsAimed(cam, player, out button)) return string.Empty;

            if (button.kind == Peugeot504DashboardButtonKind.Headlights)
                return headlightsOn ? "E  Apagar luces" : "E  Encender luces";
            if (IsEngineStopping) return "Apagando motor...";
            if (vehicle && vehicle.engineRunning)
                return "E  Apagar motor";
            if (IsEngineStarting)
                return "E  Cancelar arranque";
            return "E  Girar llave";
        }

        public float GetVisualAngle(Peugeot504DashboardButtonKind kind)
        {
            if (kind == Peugeot504DashboardButtonKind.Headlights)
                return headlightsOn ? 12f : -12f;
            if (ignitionTurningOff) return 0f;
            if (IsEngineStarting) return 62f;
            return vehicle && vehicle.engineRunning ? 30f : 0f;
        }

        public bool CanMoveIgnitionVisual()
        {
            if (!occupants || occupants.LocalSeatIndex != 0 || !vehicle) return true;
            var pose = vehicle.GetComponent<Peugeot504DriverPose>();
            return !pose || !pose.Active || !pose.IgnitionGesturePending || pose.IgnitionHandReady;
        }

        void CancelEngineStart()
        {
            aimedEngineStartActive = false;
            legacyCranking = false;
            engineHoldTime = 0f;
            engineStartTriggered = false;
        }

        void BeginEngineShutdown()
        {
            CancelEngineStart();
            ignitionTurningOff = true;
        }

        void UpdateEngineShutdown()
        {
            if (!ignitionTurningOff && !neutralAfterIgnition) return;
            if (!vehicle || !occupants || occupants.LocalSeatIndex != 0 || occupants.IsSeatTransitioning)
            {
                ignitionTurningOff = neutralAfterIgnition = false;
                return;
            }
            var pose = vehicle.GetComponent<Peugeot504DriverPose>();
            if (ignitionTurningOff)
            {
                if (pose && pose.Active)
                {
                    if (!pose.IgnitionGesturePending)
                    {
                        ignitionTurningOff = false;
                        return;
                    }
                    if (!pose.IgnitionHandReady) return;
                }
                foreach (var button in buttons)
                    if (button && button.kind == Peugeot504DashboardButtonKind.Engine
                        && Mathf.Abs(Mathf.DeltaAngle(button.DisplayedAngle, 0f)) > .5f) return;
                // The hand has turned the real key; keep the selected gear until
                // that gesture has released the right hand for the gear lever.
                ignitionTurningOff = false;
                vehicle.StopEngine(false);
                neutralAfterIgnition = vehicle.automaticTransmission && vehicle.currentGear != 0;
            }
            if (neutralAfterIgnition && (!pose || !pose.Active || !pose.IgnitionGesturePending))
            {
                neutralAfterIgnition = false;
                vehicle.BeginShutdownNeutralShift();
            }
        }

        void OnDisable()
        {
            onlineIgnitionPending = false;
            onlineStarting = false;
            ResetInputEdges();
            ignitionTurningOff = neutralAfterIgnition = false;
        }

        void SortHitsByDistance(int count)
        {
            for (int i = 1; i < count; i++)
            {
                RaycastHit value = dashboardHits[i];
                int j = i - 1;
                while (j >= 0 && dashboardHits[j].distance > value.distance)
                {
                    dashboardHits[j + 1] = dashboardHits[j];
                    j--;
                }
                dashboardHits[j + 1] = value;
            }
        }

        public void SetHeadlights(bool on)
        {
            if (on != headlightsOn)
            {
                RequestOccupantGesture(Peugeot504DashboardButtonKind.Headlights);
                nextRightFault = Time.time + Random.Range(rightFaultInterval.x, rightFaultInterval.y);
                rightFaultStarted = -100f;
            }
            headlightsOn = on;
            if (leftHeadlight) leftHeadlight.enabled = on;
            if (rightHeadlight) rightHeadlight.enabled = on;
            if (leftHeadlightFill) leftHeadlightFill.enabled = on;
            if (rightHeadlightFill) rightHeadlightFill.enabled = on;
        }

        bool RequestOccupantGesture(Peugeot504DashboardButtonKind kind)
        {
            if (!Application.isPlaying || !vehicle || buttons == null || !CanUseDashboardControl(kind)) return false;
            var pose = vehicle.GetComponent<Peugeot504DriverPose>();
            if (!pose || !pose.Active) return true;
            foreach (var button in buttons)
            {
                if (!button || button.kind != kind) continue;
                Transform target = button.animatedPart
                    ? button.animatedPart.Find(kind == Peugeot504DashboardButtonKind.Engine ? "KeyBow" : "RockerCap")
                    : null;
                return pose.RequestDashboardGesture(kind == Peugeot504DashboardButtonKind.Engine ? "Ignition" : "Lights",
                    target ? target : button.animatedPart ? button.animatedPart : button.transform);
            }
            return false;
        }

        void LateUpdate()
        {
            float fault = HorrorGame.Online.OnlineAuthority.IsClientReplica ? onlineRightFault : 1f;
            if (headlightsOn && !HorrorGame.Online.OnlineAuthority.IsClientReplica)
            {
                if (Time.time >= nextRightFault)
                {
                    rightFaultStarted = Time.time;
                    rightFaultLength = Random.Range(rightFaultDuration.x, rightFaultDuration.y);
                    nextRightFault = Time.time + rightFaultLength
                        + Random.Range(rightFaultInterval.x, rightFaultInterval.y);
                }
                float age = Time.time - rightFaultStarted;
                if (age >= 0f && age < rightFaultLength)
                {
                    float flicker = Mathf.Sin(age * 47f) * Mathf.Sin(age * 83f);
                    float recovery = Mathf.SmoothStep(0f, 1f,
                        Mathf.InverseLerp(rightFaultLength * .65f, rightFaultLength, age));
                    fault = Mathf.Lerp(flicker > .12f ? .5f : .04f, 1f, recovery);
                }
            }
            if (leftHeadlight) leftHeadlight.intensity = beamIntensity;
            if (rightHeadlight) rightHeadlight.intensity = beamIntensity * fault;
            if (leftHeadlightFill) leftHeadlightFill.intensity = fillIntensity;
            if (rightHeadlightFill) rightHeadlightFill.intensity = fillIntensity * fault;
            UpdateLens(leftLens, headlightsOn ? 1f : 0f);
            UpdateLens(rightLens, headlightsOn ? fault : 0f);
        }

        void UpdateLens(Renderer lens, float brightness)
        {
            if (!lens) return;
            if (lensProperties == null) lensProperties = new MaterialPropertyBlock();
            lens.GetPropertyBlock(lensProperties);
            lensProperties.SetColor("_EmissionColor", lensEmissionColor * (brightness * lensEmissionIntensity));
            lens.SetPropertyBlock(lensProperties);
        }
    }
}
