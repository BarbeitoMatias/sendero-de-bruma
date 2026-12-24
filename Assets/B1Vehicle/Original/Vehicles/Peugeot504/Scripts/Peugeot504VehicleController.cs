using UnityEngine;
using UnityEngine.InputSystem;
using HorrorGame.Online;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    public sealed class Peugeot504VehicleController : MonoBehaviour
    {
        [Header("Core")]
        public Rigidbody body;
        public Peugeot504OccupantSystem occupantSystem;
        public Peugeot504TrunkController trunkController;
        public WheelCollider frontLeftCollider;
        public WheelCollider frontRightCollider;
        public WheelCollider rearLeftCollider;
        public WheelCollider rearRightCollider;

        [Header("Visuals")]
        public Transform frontLeftVisual;
        public Transform frontRightVisual;
        public Transform rearLeftVisual;
        public Transform rearRightVisual;
        public Transform steeringWheelVisual;
        public Transform gearLeverVisual;
        public Transform handbrakeLeverVisual;
        [Range(15f, 55f)] public float handbrakeRaisedDegrees = 38f;
        public Transform acceleratorPedalVisual;
        public Transform brakePedalVisual;
        public Transform clutchPedalVisual;

        [Header("Steering")]
        [Range(1f, 45f)] public float maxSteerAngle = 18f;
        [Range(35f, 540f)] public float steeringWheelVisualDegrees = 58f;
        public float steeringResponse = 2.8f;
        public bool progressiveSteering;public float steeringDegreesPerSecond=24f;float physicalSteer;

        [Header("Transmission")]
        public float idleRPM = 850f;
        public float redlineRPM = 6000f;
        public float maxEngineTorque = 40f;
        public float finalDriveRatio = 3.90f;
        public float reverseRatio = 3.42f;
        public float firstRatio = 3.54f;
        public float secondRatio = 2.10f;
        public float thirdRatio = 1.36f;
        public float fourthRatio = 1.00f;
        public float fifthRatio = 0.82f;
        public float drivetrainEfficiency = 0.86f;
        public float serviceBrakeTorque = 900f;
        public float handbrakeTorque = 4500f;
        public float maxSpeedKph = 18f;
        [Min(.1f)] public float throttleResponse = .40f;
        [Range(-1, 5)] public int currentGear = 0;
        public float engineRPM = 850f;
        [Range(0f, 1f)] public float clutchInput;
        public bool handbrakeEngaged = true;
        public bool engineRunning = false;

        [Header("Automatic transmission")]
        public bool automaticTransmission = true;
        [Range(.18f, .8f)] public float automaticShiftDuration = .65f;
        public float reverseEngageMaxSpeedKph = 1.5f;
        public float maxReverseSpeedKph = 12f;

        [Header("Input")]
        public bool readKeyboardInput = false;
        public bool showDriverHUD = true;

        float steerInput;
        float throttleInput;
        float brakeInput;
        bool externalInput;
        bool onlineDriverInput;
        float onlineSpeedKph;
        float onlineSteering, onlineThrottle, onlineBrake, onlineClutch, onlineInputTime;
        bool onlineHandbrakeHeld, onlineIgnitionHeld, onlineHandbrakeWasHeld, onlineIgnitionWasHeld;
        bool driverActive;
        Peugeot504FlatTire flatTire;
        VehicleBlowoutSequence blowoutSequence;
        Peugeot504RearLaunch rearLaunch;
        bool visualsCached;
        bool driveAttemptWasDown;
        string driverThought;
        float driverThoughtUntil;
        GUIStyle controlsStyle;
        GUIStyle thoughtStyle;

        const string DriverControls =
            "W / S     Acelerar / retroceder\n" +
            "A / D     Girar\n" +
            "E         Interactuar\n" +
            "I / L     Motor / luces\n" +
            "Espacio   Freno de mano";

        bool automaticShiftActive;
        bool automaticShiftSwitched;
        float automaticShiftTimer;
        float automaticShiftStallTime;
        int automaticShiftFrom;
        int automaticShiftTo;
        bool automaticDriveRequested;
        int pendingDriveDirection;
        float directionStoppedTime;
        const float DirectionStopKph = .12f;
        const float DirectionStopDwell = .12f;
        const float AutomaticShiftRecoverySeconds = 2.5f;
        bool shutdownNeutralShiftActive;
        public bool IsShutdownNeutralShifting => shutdownNeutralShiftActive;
        public int AutomaticShiftRecoveryCount { get; private set; }

        bool ignitionKeyWasDown;
        bool handbrakeKeyWasDown;
        bool shiftUpKeyWasDown;
        bool shiftDownKeyWasDown;
        bool gear0KeyWasDown;
        bool gear1KeyWasDown;
        bool gear2KeyWasDown;
        bool gear3KeyWasDown;
        bool gear4KeyWasDown;
        bool gear5KeyWasDown;
        bool reverseKeyWasDown;

        Quaternion steeringWheelRest;
        Quaternion gearLeverRest;
        Quaternion handbrakeRest;
        Quaternion acceleratorPedalRest;
        Quaternion brakePedalRest;
        Quaternion clutchPedalRest;

        WheelVisualBinding flBinding, frBinding, rlBinding, rrBinding;

        struct WheelVisualBinding
        {
            public Transform visual;
            public WheelCollider collider;
            public Quaternion rotationOffset;

            public WheelVisualBinding(Transform visual, WheelCollider collider)
            {
                this.visual = visual;
                this.collider = collider;
                rotationOffset = visual && collider
                    ? Quaternion.Inverse(collider.transform.rotation) * visual.rotation
                    : Quaternion.identity;
            }
        }

        void Awake()
        {
            InitializeForQA();
        }

        void OnEnable()
        {
            CacheWheelBindings();
            CacheVisualRests();
        }

        public void InitializeForQA()
        {
            if (!body) body = GetComponent<Rigidbody>();
            if (!occupantSystem) occupantSystem = GetComponent<Peugeot504OccupantSystem>();
            if (!trunkController) trunkController = GetComponent<Peugeot504TrunkController>();
            CacheWheelBindings();
            CacheVisualRests();
            if (Application.isPlaying)
            {
                rearLaunch = GetComponent<Peugeot504RearLaunch>();
                if (!rearLaunch) rearLaunch = gameObject.AddComponent<Peugeot504RearLaunch>();
                rearLaunch.Bind(this);
            }
            engineRPM = Mathf.Clamp(engineRPM, idleRPM, redlineRPM);
        }

        void CacheWheelBindings()
        {
            flBinding = new WheelVisualBinding(frontLeftVisual, frontLeftCollider);
            frBinding = new WheelVisualBinding(frontRightVisual, frontRightCollider);
            rlBinding = new WheelVisualBinding(rearLeftVisual, rearLeftCollider);
            rrBinding = new WheelVisualBinding(rearRightVisual, rearRightCollider);
        }

        void CacheVisualRests()
        {
            if (visualsCached) return;
            if (steeringWheelVisual) steeringWheelRest = steeringWheelVisual.localRotation;
            if (gearLeverVisual) gearLeverRest = gearLeverVisual.localRotation;
            if (handbrakeLeverVisual) handbrakeRest = handbrakeLeverVisual.localRotation;
            if (acceleratorPedalVisual) acceleratorPedalRest = acceleratorPedalVisual.localRotation;
            if (brakePedalVisual) brakePedalRest = brakePedalVisual.localRotation;
            if (clutchPedalVisual) clutchPedalRest = clutchPedalVisual.localRotation;
            visualsCached = true;
        }

        void Update()
        {
            if(!OnlineAuthority.IsClientReplica&&storyDriving){steerInput=storySteer;throttleInput=storyThrottle;brakeInput=storyDrivingBrake;clutchInput=0;handbrakeEngaged=false;if(currentGear<=0)currentGear=1;if(!engineRunning)StartEngine();UpdateControlVisuals();return;}
            if (OnlineAuthority.IsClientReplica)
            {
                if (driverActive && !OnlineAuthority.InputBlocked && Keyboard.current != null
                    && Keyboard.current.spaceKey.wasPressedThisFrame)
                    OnlineAuthority.TrySendVehicleAction((int)HorrorGame.Online.OnlineVehicleAction.Handbrake);
                UpdateControlVisuals();
                return;
            }
            if (driverActive && !onlineDriverInput && OnlineAuthority.InputBlocked)
            {
                steerInput=throttleInput=0f;brakeInput=clutchInput=1f;
                UpdateControlVisuals();
                return;
            }
            if (onlineDriverInput)
            {
                bool fresh = Time.unscaledTime - onlineInputTime < 1f;
                if (automaticTransmission)
                    ReadAutomaticIntent(fresh ? onlineSteering : 0f,
                        fresh && onlineThrottle > .01f, fresh && onlineThrottle < -.01f);
                else
                {
                    steerInput = Mathf.MoveTowards(steerInput, fresh ? onlineSteering : 0f, steeringResponse * Time.deltaTime);
                    throttleInput = fresh ? Mathf.Clamp01(onlineThrottle) : 0f;
                    brakeInput = fresh ? onlineBrake : 1f;
                    clutchInput = fresh ? onlineClutch : 1f;
                }
                brakeInput = Mathf.Max(brakeInput, fresh ? onlineBrake : 1f);
                if (Rising(fresh && onlineHandbrakeHeld, ref onlineHandbrakeWasHeld)) ToggleHandbrake();
                if (Rising(fresh && onlineIgnitionHeld, ref onlineIgnitionWasHeld))
                {
                    var dashboard = GetComponent<Peugeot504DashboardControls>();
                    if (dashboard) dashboard.RequestOnlineIgnition();
                    else ToggleIgnition();
                }
            }
            if (driverActive && readKeyboardInput && !externalInput)
                CheckBlockedDriveAttempt();
            else
                driveAttemptWasDown = false;

            if (readKeyboardInput && driverActive && !externalInput && !onlineDriverInput)
            {
                if (automaticTransmission) ReadAutomaticKeyboard();
                else ReadManualKeyboard();
                ReadHandbrakeKeyboard();
            }

            if (automaticTransmission && driverActive && !externalInput)
            {
                UpdateAutomaticShift(Time.deltaTime);
                if (!automaticShiftActive)
                {
                    bool hold = ShouldHoldAutomaticClutch();
                    clutchInput = Mathf.MoveTowards(clutchInput, hold ? 1f : 0f,
                        Time.deltaTime * (hold ? 4f : 1.25f));
                }
            }
            if (brakeInput > .001f) throttleInput = 0f;
            UpdateControlVisuals();
            if (rearLaunch) rearLaunch.Tick(Time.deltaTime);
        }

        void OnDisable()
        {
            if (rearLaunch) rearLaunch.StopLaunch();
            if (rearLeftCollider) rearLeftCollider.motorTorque = 0f;
            if (rearRightCollider) rearRightCollider.motorTorque = 0f;
        }

        void CheckBlockedDriveAttempt()
        {
            var kb = Keyboard.current;
            bool driveDown = kb != null &&
                (kb.wKey.isPressed || kb.sKey.isPressed ||
                 kb.upArrowKey.isPressed || kb.downArrowKey.isPressed);
            if (driveDown && !driveAttemptWasDown)
                ShowBlockedActionThought();
            driveAttemptWasDown = driveDown;
        }

        void ShowBlockedActionThought()
        {
            string reason = GetDriveBlockReason();
            if (string.IsNullOrEmpty(reason)) return;

            driverThought = reason.StartsWith("Falta ")
                ? "Tengo que " + reason.Substring(6).ToLowerInvariant() + " antes de avanzar."
                : reason;
            driverThoughtUntil = Time.unscaledTime + 3f;
        }

        void FixedUpdate()
        {
            if (OnlineAuthority.IsClientReplica) return;
            ApplyPhysics();
            UpdateEngineRPM(Time.fixedDeltaTime);
            SyncWheelVisuals();
        }

        bool ShouldHoldAutomaticClutch()
        {
            if (brakeInput > .001f) return true;
            if (engineRunning && currentGear != 0 && (handbrakeEngaged || !automaticDriveRequested))
                return true;
            var dashboard = GetComponent<Peugeot504DashboardControls>();
            return dashboard && dashboard.IsEngineStopping && currentGear != 0 && clutchInput > .999f;
        }

        float PlanarSpeedKph => body
            ? Vector3.ProjectOnPlane(body.velocity, transform.up).magnitude * 3.6f : 0f;

        void ReadAutomaticKeyboard()
        {
            var kb = Keyboard.current;
            automaticDriveRequested = false;
            if (kb == null)
            {
                steerInput = throttleInput = brakeInput = 0f;
                pendingDriveDirection = 0;
                directionStoppedTime = 0f;
                return;
            }

            float steerTarget = 0f;
            if (kb.aKey.isPressed || kb.leftArrowKey.isPressed) steerTarget -= 1f;
            if (kb.dKey.isPressed || kb.rightArrowKey.isPressed) steerTarget += 1f;
            bool forwardHeld = kb.wKey.isPressed || kb.upArrowKey.isPressed;
            bool reverseHeld = kb.sKey.isPressed || kb.downArrowKey.isPressed;
            ReadAutomaticIntent(steerTarget, forwardHeld, reverseHeld);
        }

        void ReadAutomaticIntent(float steerTarget, bool forwardHeld, bool reverseHeld)
        {
            automaticDriveRequested = false;
            steerInput = Mathf.MoveTowards(steerInput, steerTarget, steeringResponse * Time.deltaTime);
            int requestedDirection = forwardHeld == reverseHeld ? 0 : forwardHeld ? 1 : -1;
            float signedSpeedKph = CurrentForwardSpeed() * 3.6f;

            if (!engineRunning)
            {
                throttleInput = 0f;
                brakeInput = reverseHeld ? 1f : 0f;
                pendingDriveDirection = 0;
                directionStoppedTime = 0f;
                return;
            }

            brakeInput = forwardHeld && reverseHeld ? 1f : 0f;
            if (pendingDriveDirection != requestedDirection)
            {
                pendingDriveDirection = 0;
                directionStoppedTime = 0f;
            }
            if (requestedDirection != 0)
            {
                bool selectingRequestedDirection = automaticShiftActive
                    && System.Math.Sign(automaticShiftTo) == requestedDirection;
                bool oppositeGear = currentGear * requestedDirection < 0 && !selectingRequestedDirection;
                bool oppositeMotion = signedSpeedKph * requestedDirection < -DirectionStopKph;
                if (pendingDriveDirection == 0 && (oppositeGear || oppositeMotion))
                {
                    pendingDriveDirection = requestedDirection;
                    directionStoppedTime = 0f;
                }
                if (pendingDriveDirection != 0)
                {
                    // Keep braking through the direction-change gesture. Never
                    // use reverse torque to stop a car that is still rolling forward.
                    brakeInput = 1f;
                    // Direction changes care about travel along the car's axis. A
                    // small lateral suspension/terrain drift must not hold the box
                    // between first and reverse forever, while a real slide still
                    // has to slow below the ordinary engage limit.
                    bool stoppedForDirectionChange = Mathf.Abs(signedSpeedKph) <= DirectionStopKph
                        && PlanarSpeedKph <= reverseEngageMaxSpeedKph;
                    directionStoppedTime = stoppedForDirectionChange
                        ? directionStoppedTime + Time.deltaTime : 0f;
                    if (directionStoppedTime >= DirectionStopDwell && !automaticShiftActive)
                    {
                        if (System.Math.Sign(currentGear) != requestedDirection)
                            BeginAutomaticShift(requestedDirection);
                        else
                            pendingDriveDirection = 0;
                    }
                }
                else
                {
                    automaticDriveRequested = true;
                    if (!automaticShiftActive && System.Math.Sign(currentGear) != requestedDirection
                        && Mathf.Abs(signedSpeedKph) <= reverseEngageMaxSpeedKph)
                        BeginAutomaticShift(requestedDirection);
                }
            }

            // Released input stops the accelerator immediately; the clutch then
            // disengages for coasting. Only the press has a gradual throttle rise.
            throttleInput = brakeInput > .001f || !automaticDriveRequested ? 0f
                : Mathf.MoveTowards(throttleInput, 1f, Mathf.Max(.1f, throttleResponse) * Time.deltaTime);
            if (!automaticShiftActive && currentGear > 0 && brakeInput < .01f
                && automaticDriveRequested && !handbrakeEngaged)
            {
                int target = ResolveAutomaticForwardGear(Mathf.Abs(signedSpeedKph), currentGear);
                if (target != currentGear) BeginAutomaticShift(target);
            }
        }

        int ResolveAutomaticForwardGear(float speedKph, int gear)
        {
            gear = Mathf.Clamp(gear, 1, 5);
            float currentDrivetrainRpm = EstimateEngineRpmForGear(speedKph, gear);
            float upshiftRpm = Mathf.Lerp(1650f, 1900f, Mathf.Clamp01(throttleInput));

            if (gear < 5 && currentDrivetrainRpm >= upshiftRpm)
                return gear + 1;

            if (gear > 1)
            {
                float lowerGearRpm = EstimateEngineRpmForGear(speedKph, gear - 1);
                float downshiftRpm = Mathf.Lerp(900f, 1050f, Mathf.Clamp01(throttleInput));
                // The second condition gives the box real hysteresis: it will not
                // immediately request the lower gear that it has just shifted out of.
                if (currentDrivetrainRpm <= downshiftRpm && lowerGearRpm <= upshiftRpm - 350f)
                    return gear - 1;
            }

            return gear;
        }

        void BeginAutomaticShift(int targetGear)
        {
            targetGear = Mathf.Clamp(targetGear, -1, 5);
            if (automaticShiftActive || targetGear == currentGear) return;
            automaticShiftActive = true;
            automaticShiftSwitched = false;
            automaticShiftTimer = 0f;
            automaticShiftStallTime = 0f;
            automaticShiftFrom = currentGear;
            automaticShiftTo = targetGear;
        }

        void UpdateAutomaticShift(float dt)
        {
            if (!automaticShiftActive)
                return;
            var pose = GetComponent<Peugeot504DriverPose>();
            if (pose && pose.Active && !onlineDriverInput && pose.DashboardAction == "Ignition" && pose.IgnitionGesturePending)
                return;
            automaticShiftTimer += dt;
            bool animated = pose && pose.Active && !onlineDriverInput;
            bool selectionReady = animated
                ? pose.GearVisualTo == automaticShiftTo && pose.GearVisualBlend >= .999f
                : automaticShiftTimer >= Mathf.Max(.5f, automaticShiftDuration);
            if (!automaticShiftSwitched)
            {
                clutchInput = Mathf.MoveTowards(clutchInput, 1f, dt * 4f);
                bool waitingForPose = clutchInput >= .999f
                    && (!selectionReady || (animated && !pose.ClutchFootReady));
                automaticShiftStallTime = waitingForPose
                    ? automaticShiftStallTime + dt : 0f;
                if (clutchInput >= .999f && selectionReady && (!animated || pose.ClutchFootReady))
                {
                    currentGear = automaticShiftTo;
                    automaticShiftSwitched = true;
                    automaticShiftStallTime = 0f;
                }
                else if (automaticShiftStallTime >= AutomaticShiftRecoverySeconds)
                {
                    RecoverStalledAutomaticShift();
                }
                return;
            }
            bool handFinished = !animated || (!pose.GearGesturePending && pose.GearVisualTo == automaticShiftTo);
            if (!handFinished)
            {
                clutchInput = 1f;
                automaticShiftStallTime += dt;
                if (automaticShiftStallTime >= AutomaticShiftRecoverySeconds)
                    RecoverStalledAutomaticShift();
                return;
            }
            automaticShiftStallTime = 0f;
            if (ShouldHoldAutomaticClutch())
            {
                clutchInput = 1f;
                automaticShiftActive = false;
            }
            else
            {
                clutchInput = Mathf.MoveTowards(clutchInput, 0f, dt * 1.25f);
                if (clutchInput <= .001f) automaticShiftActive = false;
            }
            if (!automaticShiftActive) shutdownNeutralShiftActive = false;
        }

        void RecoverStalledAutomaticShift()
        {
            // The visual pose normally completes long before this guard. If its
            // readiness/contact signal is lost, finish the requested gate with the
            // clutch still fully down; the ordinary clutch controller releases it
            // afterwards and DriverPose can finish its visual gesture independently.
            currentGear = automaticShiftTo;
            clutchInput = 1f;
            automaticShiftActive = false;
            automaticShiftSwitched = false;
            automaticShiftStallTime = 0f;
            shutdownNeutralShiftActive = false;
            AutomaticShiftRecoveryCount++;
        }

        void ReadHandbrakeKeyboard()
        {
            // Use the same driver/input ownership as W/S in either transmission
            // mode. Dashboard cursor/gesture gating must not swallow this release.
            var kb = Keyboard.current;
            var dashboard = GetComponent<Peugeot504DashboardControls>();
            Key binding = dashboard ? dashboard.handbrakeKey : Key.Space;
            if (Rising(kb != null && kb[binding].isPressed, ref handbrakeKeyWasDown))
                ToggleHandbrake();
        }

        void ReadManualKeyboard()
        {
            var kb = Keyboard.current;
            if (kb == null)
            {
                steerInput = throttleInput = brakeInput = clutchInput = 0f;
                ResetDiscreteInputEdges();
                return;
            }

            float steerTarget = 0f;
            if (kb.aKey.isPressed || kb.leftArrowKey.isPressed) steerTarget -= 1f;
            if (kb.dKey.isPressed || kb.rightArrowKey.isPressed) steerTarget += 1f;
            steerInput = Mathf.MoveTowards(steerInput, steerTarget, steeringResponse * Time.deltaTime);

            throttleInput = (kb.wKey.isPressed || kb.upArrowKey.isPressed) ? 1f : 0f;
            brakeInput = (kb.sKey.isPressed || kb.downArrowKey.isPressed) ? 1f : 0f;
            if (brakeInput > .001f) throttleInput = 0f;
            clutchInput = (kb.cKey.isPressed || kb.leftShiftKey.isPressed) ? 1f : 0f;
            if (brakeInput > .001f) clutchInput = 1f;

            // Use explicit rising-edge tracking instead of wasPressedThisFrame so
            // vehicle controls stay reliable even if input focus/update timing changes.
            var dashboard = GetComponent<Peugeot504DashboardControls>();
            if (Rising(kb.iKey.isPressed, ref ignitionKeyWasDown)
                && (!dashboard || !dashboard.isActiveAndEnabled))
                ToggleIgnition();

            if (Rising(kb.xKey.isPressed, ref shiftUpKeyWasDown))
                ShiftUp();
            if (Rising(kb.zKey.isPressed, ref shiftDownKeyWasDown))
                ShiftDown();

            // Direct gear selection still requires the clutch.
            if (Rising(kb.digit0Key.isPressed, ref gear0KeyWasDown)) SetGear(0, false);
            if (Rising(kb.digit1Key.isPressed, ref gear1KeyWasDown)) SetGear(1, false);
            if (Rising(kb.digit2Key.isPressed, ref gear2KeyWasDown)) SetGear(2, false);
            if (Rising(kb.digit3Key.isPressed, ref gear3KeyWasDown)) SetGear(3, false);
            if (Rising(kb.digit4Key.isPressed, ref gear4KeyWasDown)) SetGear(4, false);
            if (Rising(kb.digit5Key.isPressed, ref gear5KeyWasDown)) SetGear(5, false);
            if (Rising(kb.vKey.isPressed, ref reverseKeyWasDown)) SetGear(-1, false);
        }

        static bool Rising(bool current, ref bool previous)
        {
            bool pressed = current && !previous;
            previous = current;
            return pressed;
        }

        void ResetDiscreteInputEdges()
        {
            ignitionKeyWasDown = false;
            handbrakeKeyWasDown = false;
            shiftUpKeyWasDown = false;
            shiftDownKeyWasDown = false;
            gear0KeyWasDown = false;
            gear1KeyWasDown = false;
            gear2KeyWasDown = false;
            gear3KeyWasDown = false;
            gear4KeyWasDown = false;
            gear5KeyWasDown = false;
            reverseKeyWasDown = false;
        }

        float storyBrakeOverride;
        float storyCruiseLimit;
        public void SetStoryCruiseLimit(float limit){storyCruiseLimit=Mathf.Max(0,limit);}
        bool storyDriving;float storySteer,storyThrottle,storyDrivingBrake;
        public bool StoryDriving=>storyDriving;
        public void SetStoryDriving(bool active,float steering,float throttle,float brake){if(OnlineAuthority.IsClientReplica)return;storyDriving=active;storySteer=Mathf.Clamp(steering,-1,1);storyThrottle=Mathf.Clamp01(throttle);storyDrivingBrake=Mathf.Clamp01(brake);}
        public void SetStoryBrake(float brake){storyBrakeOverride=Mathf.Clamp01(brake);}
        public float StoryBrakeOverride=>storyBrakeOverride;

        void ApplyPhysics()
        {
            float forwardLimit = EffectiveMaxSpeedKph;
            float reverseLimit = EffectiveMaxReverseSpeedKph;
            bool closureBlocked = !string.IsNullOrEmpty(GetDriveBlockReason());
            float limit=maxSteerAngle;
            if(progressiveSteering){float speed=body.velocity.magnitude;float lateralLimit=Mathf.Atan(5f*2.77f/Mathf.Max(speed*speed,1))*Mathf.Rad2Deg;limit=Mathf.Min(Mathf.Lerp(maxSteerAngle,7f,Mathf.InverseLerp(10,50,SpeedKph)),lateralLimit);}
            float steer = Mathf.Clamp(steerInput, -1f, 1f) * limit;
            if(progressiveSteering){physicalSteer=Mathf.MoveTowards(physicalSteer,steer,steeringDegreesPerSecond*Time.fixedDeltaTime);steer=physicalSteer;}
            if (frontLeftCollider) frontLeftCollider.steerAngle = steer;
            if (!blowoutSequence) TryGetComponent(out blowoutSequence);
            float damagedWheelOffset = blowoutSequence ? blowoutSequence.DamagedWheelSteerOffset : 0f;
            if (frontRightCollider) frontRightCollider.steerAngle = Mathf.Clamp(steer + damagedWheelOffset,
                -maxSteerAngle, maxSteerAngle);

            float ratio = GetGearRatio(currentGear);
            float clutchEngagement = 1f - Mathf.Clamp01(clutchInput);
            float torqueFactor = EvaluateTorqueFactor(engineRPM);
            float wheelTorque = 0f;

            if (engineRunning && currentGear != 0 && Mathf.Abs(ratio) > 0.001f && engineRPM < redlineRPM * 1.01f)
            {
                float automaticTorqueCut = automaticShiftActive && !automaticShiftSwitched ? 0f : 1f;
                wheelTorque = Mathf.Clamp01(throttleInput)
                    * automaticTorqueCut
                    * EffectiveEngineTorque
                    * ratio
                    * finalDriveRatio
                    * drivetrainEfficiency
                    * clutchEngagement
                    * torqueFactor
                    * 0.5f
                    * (rearLaunch ? rearLaunch.TorqueMultiplier : 1f);

                if (body && SpeedKph > forwardLimit && Mathf.Sign(wheelTorque) == Mathf.Sign(CurrentForwardSpeed()))
                    wheelTorque = 0f;
            }

            float signedKph = CurrentForwardSpeed() * 3.6f;
            bool forwardOverspeed = currentGear > 0 && signedKph > Mathf.Max(5f, forwardLimit);
            bool reverseOverspeed = currentGear == -1
                && signedKph < -Mathf.Max(5f, reverseLimit);
            if (forwardOverspeed || reverseOverspeed || closureBlocked || handbrakeEngaged || brakeInput > .001f || storyBrakeOverride > .001f)
                wheelTorque = 0f;

            if (rearLeftCollider) rearLeftCollider.motorTorque = wheelTorque;
            if (rearRightCollider) rearRightCollider.motorTorque = wheelTorque;

            float service = Mathf.Clamp01(Mathf.Max(brakeInput,storyBrakeOverride)) * serviceBrakeTorque;
            if (reverseOverspeed)
                service = Mathf.Max(service, serviceBrakeTorque * .45f);
            if (forwardOverspeed)
                service = Mathf.Max(service, serviceBrakeTorque * .38f);
            if (closureBlocked)
                service = Mathf.Max(service, serviceBrakeTorque);
            if (frontLeftCollider) frontLeftCollider.brakeTorque = service;
            if (frontRightCollider) frontRightCollider.brakeTorque = service;

            float rearBrake = Mathf.Max(service, handbrakeEngaged ? handbrakeTorque : 0f);
            if (closureBlocked)
                rearBrake = Mathf.Max(rearBrake, handbrakeTorque);
            if (rearLeftCollider) rearLeftCollider.brakeTorque = rearBrake;
            if (rearRightCollider) rearRightCollider.brakeTorque = rearBrake;
        }

        void UpdateEngineRPM(float dt)
        {
            if (!engineRunning)
            {
                engineRPM = Mathf.MoveTowards(engineRPM, 0f, redlineRPM * 1.8f * dt);
                return;
            }
            float freeRev = Mathf.Lerp(idleRPM, redlineRPM * 0.96f, Mathf.Clamp01(throttleInput));
            float ratio = Mathf.Abs(GetGearRatio(currentGear));

            if (automaticShiftActive)
            {
                // Follow the ratio change itself instead of treating the automatic
                // clutch as a free-rev request. This prevents the false 4-6k flare.
                float ratioBlend = Mathf.SmoothStep(0f, 1f,
                    Mathf.InverseLerp(.28f, .72f, AutomaticShiftProgress));
                ratio = Mathf.Lerp(
                    Mathf.Abs(GetGearRatio(automaticShiftFrom)),
                    Mathf.Abs(GetGearRatio(automaticShiftTo)),
                    ratioBlend);
            }

            float rollingKph = Mathf.Abs(CurrentForwardSpeed()) * 3.6f;
            float drivetrainRpm = EstimateEngineRpm(rollingKph, ratio);
            float target;

            if (currentGear == 0 && !automaticShiftActive)
            {
                target = freeRev;
            }
            else if (automaticShiftActive || automaticTransmission)
            {
                // A small load rise makes launch readable while the rolling-speed
                // calculation remains authoritative once the car is moving.
                float loadedRpm = Mathf.Max(drivetrainRpm, idleRPM + Mathf.Clamp01(throttleInput) * 220f);
                // A held clutch permits free revs (including with the handbrake).
                // Keep the ratio-based anti-flare behavior during the shift gesture.
                target = automaticShiftActive ? loadedRpm
                    : Mathf.Lerp(loadedRpm, freeRev, Mathf.Clamp01(clutchInput));
            }
            else
            {
                target = Mathf.Lerp(drivetrainRpm, freeRev, Mathf.Clamp01(clutchInput));
            }

            target = Mathf.Clamp(target, idleRPM, redlineRPM);
            float rpmResponse = automaticShiftActive ? 1800f : (target > engineRPM ? 2400f : 3000f);
            engineRPM = Mathf.MoveTowards(engineRPM, target, rpmResponse * dt);
        }

        float EstimateEngineRpmForGear(float speedKph, int gear)
        {
            return EstimateEngineRpm(speedKph, Mathf.Abs(GetGearRatio(gear)));
        }

        float EstimateEngineRpm(float speedKph, float ratio)
        {
            if (ratio <= .001f)
                return idleRPM;

            float radius = 0f;
            int count = 0;
            if (rearLeftCollider) { radius += rearLeftCollider.radius; count++; }
            if (rearRightCollider) { radius += rearRightCollider.radius; count++; }
            radius = count > 0 ? radius / count : .31f;
            radius = Mathf.Clamp(radius, .15f, .65f);

            float metresPerSecond = Mathf.Abs(speedKph) / 3.6f;
            float wheelRpm = metresPerSecond / (2f * Mathf.PI * radius) * 60f;
            return Mathf.Max(idleRPM, wheelRpm * ratio * finalDriveRatio);
        }

        float EvaluateTorqueFactor(float rpm)
        {
            float n = Mathf.InverseLerp(idleRPM, redlineRPM, rpm);
            if (n < 0.35f) return Mathf.Lerp(0.72f, 1f, n / 0.35f);
            return Mathf.Lerp(1f, 0.52f, (n - 0.35f) / 0.65f);
        }

        VehicleWheelService wheelService;

        public string GetDriveBlockReason()
        {
            if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
            if (wheelService && wheelService.enabled)
            {
                string wheelReason = wheelService.GetDriveBlockReason();
                if (!string.IsNullOrEmpty(wheelReason)) return wheelReason;
            }
            if (!occupantSystem) occupantSystem = GetComponent<Peugeot504OccupantSystem>();
            if (!trunkController) trunkController = GetComponent<Peugeot504TrunkController>();

            if (occupantSystem)
            {
                if (occupantSystem.doorFrontLeft && !occupantSystem.doorFrontLeft.IsClosed)
                    return "Falta cerrar la puerta del conductor";
                if (occupantSystem.doorFrontRight && !occupantSystem.doorFrontRight.IsClosed)
                    return "Falta cerrar la puerta del acompañante";
                if (occupantSystem.doorRearLeft && !occupantSystem.doorRearLeft.IsClosed)
                    return "Falta cerrar la puerta trasera izquierda";
                if (occupantSystem.doorRearRight && !occupantSystem.doorRearRight.IsClosed)
                    return "Falta cerrar la puerta trasera derecha";
            }

            if (trunkController && !trunkController.IsClosed)
                return "Falta cerrar el baúl";

            return string.Empty;
        }

        public bool CanDriveNow => string.IsNullOrEmpty(GetDriveBlockReason());

        float CurrentForwardSpeed()
        {
            if (!body) return 0f;
            return Vector3.Dot(body.velocity, transform.forward);
        }

        float GetGearRatio(int gear)
        {
            switch (gear)
            {
                case -1: return -reverseRatio;
                case 1: return firstRatio;
                case 2: return secondRatio;
                case 3: return thirdRatio;
                case 4: return fourthRatio;
                case 5: return fifthRatio;
                default: return 0f;
            }
        }

        public bool ShiftUp()
        {
            if (clutchInput < 0.70f) return false;
            int next = Mathf.Clamp(currentGear + 1, -1, 5);
            return SetGear(next, false);
        }

        public bool ShiftDown()
        {
            if (clutchInput < 0.70f) return false;
            int next = Mathf.Clamp(currentGear - 1, -1, 5);
            return SetGear(next, false);
        }

        public bool SetGear(int gear, bool force)
        {
            if (shutdownNeutralShiftActive && !force) return false;
            gear = Mathf.Clamp(gear, -1, 5);
            if (!force && clutchInput < 0.70f) return false;
            if (!force && gear == -1 && body && body.velocity.magnitude * 3.6f > 2f) return false;
            currentGear = gear;
            return true;
        }

        public void StartEngine()
        {
            if (shutdownNeutralShiftActive) return;
            string batteryReason = BatteryStartBlockReason;
            if (!string.IsNullOrEmpty(batteryReason))
            {
                driverThought = batteryReason;
                driverThoughtUntil = Time.unscaledTime + 4f;
                var test = GetComponent<VehicleBatteryStoryTest>();
                if (test) test.ShowStatus(batteryReason);
                return;
            }
            if (!wheelService) wheelService = GetComponent<VehicleWheelService>();
            if (wheelService && wheelService.isActiveAndEnabled
                && !string.IsNullOrEmpty(wheelService.GetDriveBlockReason()))
            {
                ShowBlockedActionThought();
                return;
            }
            ShowBlockedActionThought();
            engineRunning = true;
            engineRPM = Mathf.Max(engineRPM, idleRPM);

            if (automaticTransmission && driverActive && currentGear == 0)
                BeginAutomaticShift(1);
        }

        public void StopEngine(bool selectNeutral = true)
        {
            engineRunning = false;
            throttleInput = 0f;
            automaticShiftActive = automaticShiftSwitched = false;
            automaticShiftStallTime = 0f;
            if (selectNeutral)
            {
                clutchInput = 0f;
                shutdownNeutralShiftActive = false;
            }

            if (selectNeutral && automaticTransmission && driverActive)
            {
                currentGear = 0;
            }
        }

        public void BeginShutdownNeutralShift()
        {
            if (engineRunning || !automaticTransmission || !driverActive || currentGear == 0) return;
            automaticShiftActive = automaticShiftSwitched = false;
            shutdownNeutralShiftActive = true;
            BeginAutomaticShift(0);
        }

        public void ToggleIgnition()
        {
            if (engineRunning) StopEngine();
            else StartEngine();
        }

        public void SetHandbrake(bool engaged)
        {
            bool wasEngaged = handbrakeEngaged;
            handbrakeEngaged = engaged;
            if (wasEngaged != engaged && rearLaunch)
                rearLaunch.HandbrakeChanged(wasEngaged, engaged);
        }

        public void ToggleHandbrake()
        {
            SetHandbrake(!handbrakeEngaged);
        }
        public string GearLabel
        {
            get
            {
                if (currentGear < 0) return "R";
                if (currentGear == 0) return "N";
                return currentGear.ToString();
            }
        }

        void SyncWheelVisuals()
        {
            SyncWheel(flBinding);
            SyncWheel(frBinding);
            SyncWheel(rlBinding);
            SyncWheel(rrBinding);
        }

        static void SyncWheel(WheelVisualBinding b)
        {
            if (!b.visual || !b.collider) return;
            b.collider.GetWorldPose(out var pos, out var rot);
            b.visual.SetPositionAndRotation(pos, rot * b.rotationOffset);
        }

        void UpdateControlVisuals()
        {
            CacheVisualRests();

            if (steeringWheelVisual)
            {
                float angle = Mathf.Clamp(steerInput, -1f, 1f) * steeringWheelVisualDegrees;
                // The steering column points along the wheel's local Z axis.
                // Rotating around local Y made the wheel tip sideways instead of spin.
                steeringWheelVisual.localRotation = steeringWheelRest * Quaternion.AngleAxis(angle, Vector3.forward);
            }

            if (acceleratorPedalVisual)
                acceleratorPedalVisual.localRotation = acceleratorPedalRest * Quaternion.AngleAxis(-10f * Mathf.Clamp01(throttleInput), Vector3.right);
            if (brakePedalVisual)
                brakePedalVisual.localRotation = brakePedalRest * Quaternion.AngleAxis(-12f * Mathf.Clamp01(brakeInput), Vector3.right);
            if (clutchPedalVisual)
                clutchPedalVisual.localRotation = clutchPedalRest * Quaternion.AngleAxis(-12f * Mathf.Clamp01(clutchInput), Vector3.right);
            if (handbrakeLeverVisual)
            {
                var pose = occupantSystem ? occupantSystem.driverPose : null;
                float pull = pose && pose.Active && occupantSystem.LocalSeatIndex == 0
                    ? pose.HandbrakeVisualBlend : handbrakeEngaged ? 1f : 0f;
                ApplyHandbrakeVisual(pull);
            }

            if (gearLeverVisual)
            {
                var pose = occupantSystem ? occupantSystem.driverPose : null;
                if (pose && pose.Active && occupantSystem.LocalSeatIndex == 0)
                    ApplyGearLeverVisual(pose.GearVisualFrom, pose.GearVisualTo, pose.GearVisualBlend);
                else ApplyGearLeverVisual(currentGear, currentGear, 1f);
            }
        }

        internal void ApplyGearLeverVisual(int from, int to, float blend)
        {
            if (!gearLeverVisual) return;
            CacheVisualRests();
            Vector2 start = GearLeverOffset(from);
            Vector2 end = GearLeverOffset(to);
            float t = Mathf.Clamp01(blend);
            // Cross-column changes pass through the neutral gate while the hand
            // stays attached to the knob. Same-column changes move directly.
            Vector2 h;
            if (Mathf.Abs(start.x - end.x) > 1f)
            {
                if (t < .3f) h = Vector2.Lerp(start, new Vector2(start.x, 0f), t / .3f);
                else if (t < .7f) h = Vector2.Lerp(new Vector2(start.x, 0f), new Vector2(end.x, 0f), (t - .3f) / .4f);
                else h = Vector2.Lerp(new Vector2(end.x, 0f), end, (t - .7f) / .3f);
            }
            else h = Vector2.Lerp(start, end, t);
            gearLeverVisual.localRotation = gearLeverRest * Quaternion.Euler(h.y, h.x, 0f);
        }

        internal void ApplyHandbrakeVisual(float pull)
        {
            if (!handbrakeLeverVisual) return;
            CacheVisualRests();
            // Imported local X is the transverse hinge. Negative rotation lifts
            // the forward grip; the authored rest is the released, lowered position.
            handbrakeLeverVisual.localRotation = handbrakeRest
                * Quaternion.AngleAxis(-handbrakeRaisedDegrees * Mathf.Clamp01(pull), Vector3.right);
        }

        Vector2 GearLeverOffset(int gear)
        {
            switch (gear)
            {
                case -1: return new Vector2(11f, -9f);
                case 1: return new Vector2(-10f, 8f);
                case 2: return new Vector2(-10f, -8f);
                case 3: return new Vector2(0f, 8f);
                case 4: return new Vector2(0f, -8f);
                case 5: return new Vector2(10f, 8f);
                default: return Vector2.zero;
            }
        }

        public void SetDriverActive(bool active)
        {
            onlineDriverInput = false;
            driverActive = active;
            readKeyboardInput = active;
            externalInput = false;
            steerInput = throttleInput = brakeInput = clutchInput = 0f;
            automaticShiftActive = false;
            automaticShiftSwitched = false;
            automaticShiftTimer = 0f;
            automaticShiftStallTime = 0f;
            shutdownNeutralShiftActive = false;
            automaticDriveRequested = false;
            pendingDriveDirection = 0;
            directionStoppedTime = 0f;
            ResetDiscreteInputEdges();

            // Occupancy transfers input ownership only. Ignition, RPM, gear
            // and handbrake are vehicle state and survive exit/re-entry.
        }

        public void SetExternalInput(float steering, float throttle, float brake)
        {
            externalInput = true;
            driverActive = false;
            if (!engineRunning) StartEngine();
            steerInput = Mathf.Clamp(steering, -1f, 1f);
            throttleInput = Mathf.Clamp01(throttle);
            brakeInput = Mathf.Clamp01(brake);
            if (brakeInput > .001f) throttleInput = 0f;
            clutchInput = 0f;
            handbrakeEngaged = false;
            if (currentGear == 0) currentGear = 1;
        }

        public void SetExternalManualInput(float steering, float throttle, float brake, float clutch, int gear, bool handbrake)
        {
            externalInput = true;
            driverActive = false;
            steerInput = Mathf.Clamp(steering, -1f, 1f);
            throttleInput = Mathf.Clamp01(throttle);
            brakeInput = Mathf.Clamp01(brake);
            if (brakeInput > .001f) throttleInput = 0f;
            clutchInput = Mathf.Clamp01(clutch);
            currentGear = Mathf.Clamp(gear, -1, 5);
            handbrakeEngaged = handbrake;
        }

        public void ClearExternalInput()
        {
            externalInput = false;
            steerInput = throttleInput = brakeInput = clutchInput = 0f;
        }

        // Unlike QA external/manual input, remote intent follows the existing
        // automatic direction, clutch, torque and gear-selection implementation.
        public void SetOnlineDriverInput(float steering, float signedThrottle, float brake,
            float clutch, bool handbrakeHeld, bool ignitionHeld)
        {
            if (OnlineAuthority.IsClientReplica) return;
            if (!onlineDriverInput)
            {
                onlineDriverInput = true;
                onlineHandbrakeWasHeld = onlineIgnitionWasHeld = false;
            }
            driverActive = true;
            externalInput = false;
            readKeyboardInput = false;
            onlineSteering = Mathf.Clamp(steering, -1f, 1f);
            onlineThrottle = Mathf.Clamp(signedThrottle, -1f, 1f);
            onlineBrake = Mathf.Clamp01(brake);
            onlineClutch = Mathf.Clamp01(clutch);
            onlineHandbrakeHeld = handbrakeHeld;
            onlineIgnitionHeld = ignitionHeld;
            onlineInputTime = Time.unscaledTime;
        }

        public void StopOnlineDriverInput()
        {
            if (!onlineDriverInput) return;
            onlineDriverInput = false;
            SetDriverActive(false);
            brakeInput = 1f;
        }

        public void ApplyOnlineControls(float steering, float throttle, float brake, float clutch)
        {
            steerInput = Mathf.Clamp(steering, -1f, 1f);
            throttleInput = Mathf.Clamp01(throttle);
            brakeInput = Mathf.Clamp01(brake);
            clutchInput = Mathf.Clamp01(clutch);
            UpdateControlVisuals();
        }

        // Replica bodies are kinematic: their velocity is not the host's speed.
        // Only semantic state received from the authoritative host sets this value.
        public void ApplyOnlineSpeedKph(float speedKph)
        {
            if (!OnlineAuthority.IsClientReplica || float.IsNaN(speedKph) || float.IsInfinity(speedKph)) return;
            onlineSpeedKph = Mathf.Clamp(speedKph, 0f, 500f);
        }

        public void SimulatePhysicsStepForQA() => ApplyPhysics();

        public void SyncVisualsForQA()
        {
            SyncWheelVisuals();
            UpdateControlVisuals();
        }

        void OnGUI()
        {
            if (!showDriverHUD || !driverActive || !Application.isPlaying || (Sendero.Story.StoryDirector.Instance&&Sendero.Story.StoryDirector.Instance.Active&&Sendero.Story.StoryDirector.Instance.ConversationVisible))
                return;

            if (controlsStyle == null)
            {
                controlsStyle = new GUIStyle(GUI.skin.label)
                {
                    fontSize = 16
                };
                thoughtStyle = new GUIStyle(GUI.skin.label)
                {
                    alignment = TextAnchor.MiddleCenter,
                    fontSize = 17,
                    fontStyle = FontStyle.Italic
                };
            }
            controlsStyle.normal.textColor = Color.white;
            thoughtStyle.normal.textColor = Color.white;

            Rect controls = new Rect(16f, Screen.height - 140f, 282f, 124f);
            Color previous = GUI.color;
            Color previousContent = GUI.contentColor;
            GUI.color = new Color(0f, 0f, 0f, .46f);
            GUI.DrawTexture(controls, Texture2D.whiteTexture);
            GUI.color = Color.white;
            GUI.contentColor = Color.white;
            GUI.Label(new Rect(controls.x + 12f, controls.y + 8f,
                controls.width - 24f, controls.height - 16f), DriverControls, controlsStyle);

            if (!string.IsNullOrEmpty(driverThought) && Time.unscaledTime < driverThoughtUntil)
            {
                float width = Mathf.Min(560f, Screen.width - 32f);
                Rect subtitle = new Rect((Screen.width - width) * .5f,
                    Screen.height - 70f, width, 40f);
                GUI.color = new Color(0f, 0f, 0f, .58f);
                GUI.DrawTexture(subtitle, Texture2D.whiteTexture);
                GUI.color = Color.white;
                GUI.Label(subtitle, driverThought, thoughtStyle);
            }

            GUI.color = previous;
            GUI.contentColor = previousContent;
        }

        Peugeot504FlatTire ActiveFlatTire
        {
            get
            {
                if (!flatTire) TryGetComponent(out flatTire);
                return flatTire && flatTire.isActiveAndEnabled ? flatTire : null;
            }
        }

        float EffectiveSpeedLimit(float healthyLimit)
        {
            if (!blowoutSequence) TryGetComponent(out blowoutSequence);
            if (healthyLimit == maxSpeedKph && blowoutSequence && blowoutSequence.isActiveAndEnabled
                && blowoutSequence.Decelerating) return Mathf.Min(healthyLimit, blowoutSequence.SpeedLimit);
            var puncture = ActiveFlatTire;
            return puncture ? Mathf.Lerp(healthyLimit,
                Mathf.Min(healthyLimit, Mathf.Max(5f, puncture.flatMaxSpeedKph)), puncture.Deflation01)
                : healthyLimit;
        }

        // Authored healthy limits are never overwritten, including after repair/disable.
        public float EffectiveEngineTorque
        {
            get
            {
                if (!blowoutSequence) TryGetComponent(out blowoutSequence);
                return blowoutSequence && blowoutSequence.isActiveAndEnabled ? blowoutSequence.EngineTorque : maxEngineTorque;
            }
        }
        public float EffectiveMaxSpeedKph => storyCruiseLimit>0?Mathf.Min(storyCruiseLimit,EffectiveSpeedLimit(maxSpeedKph)):EffectiveSpeedLimit(maxSpeedKph);
        public float EffectiveMaxReverseSpeedKph => EffectiveSpeedLimit(maxReverseSpeedKph);
        public Vector3 CabinRideOffsetWorld
        {
            get
            {
                var puncture = ActiveFlatTire;
                return puncture ? puncture.CabinRideOffsetWorld : Vector3.zero;
            }
        }

        public string BatteryStartBlockReason
        {
            get
            {
                var socket = GetComponentInChildren<VehicleBatterySocket>(true);
                if (!socket) return string.Empty;
                if (!socket.InstalledBattery) return "Falta la batería. El motor no puede arrancar.";
                return socket.InstalledBattery.CanStartEngine ? string.Empty : "Batería descargada. Necesito cargarla.";
            }
        }

        public float SpeedKph => OnlineAuthority.IsClientReplica
            ? onlineSpeedKph : body ? body.velocity.magnitude * 3.6f : 0f;
        public float CurrentSteerInput => steerInput;
        public float CurrentThrottleInput => throttleInput;
        public float CurrentBrakeInput => brakeInput;
        public float CurrentClutchInput => clutchInput;
        public bool DriverActive => driverActive;
        public bool ExternalInputActive => externalInput;
        public bool AutomaticShiftActive => automaticShiftActive;
        public int AutomaticShiftTarget => automaticShiftTo;
        public float AutomaticShiftProgress
        {
            get
            {
                if (!automaticShiftActive) return 0f;
                if (automaticShiftSwitched) return .72f + .28f * (1f - clutchInput);
                var pose = GetComponent<Peugeot504DriverPose>();
                return pose && pose.Active && !onlineDriverInput && pose.GearVisualTo == automaticShiftTo
                    ? .28f + .44f * pose.GearVisualBlend : .28f * clutchInput;
            }
        }
    }
}
