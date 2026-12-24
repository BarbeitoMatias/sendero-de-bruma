using UnityEngine;
using UnityEngine.InputSystem;
using System.Collections.Generic;

namespace HorrorGame.Vehicles
{
    /// <summary>Fixed bench session. Lake owns locomotion/view, interaction owns props,
    /// and PlayerWorkbenchHandPose owns only the right arm and fingers.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(100)]
    public sealed class VehicleBatteryWorkbench : MonoBehaviour
    {
        public VehicleBatteryCharger station;
        public Vector3 standLocal = new Vector3(-.05f, 0, -.73f);
        public Vector3 focusLocal = new Vector3(.23f, 1.20f, -.23f);
        public Vector3 eyeLocal = new Vector3(.55f, 1.78f, 0);
        public float fieldOfView = 42f, entryDistance = 3.5f;
        public static VehicleBatteryWorkbench Active { get; private set; }
        public LakeFirstPerson Player { get; private set; }
        public PlayerObjectInteraction Interaction { get; private set; }
        public PlayerWorkbenchHandPose HandPose { get; private set; }
        public bool IsActive => Active == this && Player;
        public bool OwnsRightHand => IsActive && phase != Phase.Walking && phase != Phase.PlacingBattery;
        public Vector3 RightWristPosition => Interaction && Interaction.WorkstationHandHeld && Interaction.HandIKTarget
            ? Interaction.HandIKTarget.position : wristPosition;
        public Quaternion RightWristRotation => Interaction && Interaction.WorkstationHandHeld && Interaction.HandIKTarget
            ? Interaction.HandIKTarget.rotation : wristRotation;
        public float HandWeight => OwnsRightHand ? 1 : 0;
        public float GripAmount { get; private set; }
        public float PointAmount { get; private set; }
        public string CurrentPhase => phase.ToString();
        public float ActionProgress { get; private set; }
        public string Feedback { get; private set; }
        public float LastIndexContactError { get; private set; }
        public int IndexContactFrame { get; private set; }
        public bool IsPressContact => phase == Phase.PressingSwitch && clock >= .40f;
        public void ReportIndexContact(Vector3 actualTip)
        {
            if (!IsPressContact || !station.powerControl.switchRocker) return;
            LastIndexContactError = Vector3.Distance(actualTip, station.powerControl.switchRocker.position - transform.forward * .012f);
            IndexContactFrame = Time.frameCount;
        }
        enum Phase { Idle, Walking, PlacingBattery, Working, ReachingClamp, ClosingGrip, LiftingClamp, AttachingClamp, PressingSwitch, ReturningHand }
        Phase phase;
        Camera view;
        Transform goal;
        FlashlightAnimatorParameter flashlight;
        bool wasOccupied, wasEquipped, wasLit, handsClaimed, pressed;
        bool raisedCarry;
        Vector3 carryAnchorBefore;
        float started, clock, feedbackUntil;
        int version;
        BatteryChargerClamp selected, hoverClamp, hoverTerminal;
        bool hoverSwitch, hoverBattery;
        Vector3 wristPosition, motionFrom, motionTo;
        Quaternion wristRotation, turnFrom, turnTo;
        readonly RaycastHit[] hits = new RaycastHit[96];
        readonly Queue<Vector3> approach = new Queue<Vector3>();
        Quaternion GripFrame => Quaternion.LookRotation(transform.forward - transform.up * .35f, -transform.up);

        void Awake() { if (!station) station = GetComponent<VehicleBatteryCharger>(); }

        public bool TryGetContext(Camera camera, PlayerObjectInteraction owner, out string prompt)
        {
            prompt = string.Empty;
            if (!isActiveAndEnabled || !station || !camera || !owner) return false;
            if (IsActive) { if (owner != Interaction) return false; prompt = "Esc  Salir de la mesa"; return true; }
            if (Active || owner.VehiclePocketed) return false;
            Ray ray = new Ray(camera.transform.position, camera.transform.forward);
            int count = Physics.RaycastNonAlloc(ray, hits, entryDistance, ~0, QueryTriggerInteraction.Ignore);
            float nearest = float.MaxValue; Collider first = null;
            for (int i = 0; i < count; i++)
            {
                var c = hits[i].collider;
                if (!c || c.transform.IsChildOf(owner.transform) || BatteryChargerCablePhysics.IsCableCollider(c)
                    || owner.HeldObject && c.transform.IsChildOf(owner.HeldObject.transform)) continue;
                if (hits[i].distance < nearest) { nearest = hits[i].distance; first = c; }
            }
            if (!first || !first.transform.IsChildOf(transform)) return false;
            var floorClip = first.GetComponentInParent<BatteryChargerClamp>();
            if (floorClip && transform.InverseTransformPoint(floorClip.transform.position).y < .85f) return false;
            var heldClip = owner.HeldObject ? owner.HeldObject.GetComponent<BatteryChargerClamp>() : null;
            prompt = owner.HeldObject && !owner.HeldObject.GetComponent<VehicleBatteryItem>() && (!heldClip || heldClip.station != station)
                ? "Soltá el objeto para trabajar en la mesa" : "E  Trabajar en la mesa";
            return true;
        }

        public bool TryEnter(Camera camera, PlayerObjectInteraction owner)
        {
            if (IsActive) return owner == Interaction;
            if (!TryGetContext(camera, owner, out _)) return false;
            if (owner.HeldObject)
            {
                var carriedClip = owner.HeldObject.GetComponent<BatteryChargerClamp>();
                if (carriedClip && carriedClip.station == station) { owner.TryDrop(); station.PrepareWorkbench(); }
                else if (!owner.HeldObject.GetComponent<VehicleBatteryItem>() || station.DockedBattery) return true;
            }
            var player = owner.GetComponent<LakeFirstPerson>();
            var grabAnimator = owner.GetComponentInChildren<PlayerObjectGrabAnimation>();
            var animator = grabAnimator ? grabAnimator.GetComponent<Animator>() : null;
            if (!player || !animator || !animator.isHuman) return false;
            Vector3 destination = transform.TransformPoint(standLocal);
            destination.y = player.transform.position.y;
            approach.Clear();
            Vector3 localPlayer = transform.InverseTransformPoint(player.transform.position);
            float side = localPlayer.x < 0 ? -1f : 1f;
            if (localPlayer.z > .40f)
            {
                // The mains pole occupies the rear-right corner. Approach the
                // clear left aisle instead of cutting between pole and bench.
                side = -1;
                approach.Enqueue(transform.TransformPoint(new Vector3(localPlayer.x, 0, 1.20f)));
                approach.Enqueue(transform.TransformPoint(new Vector3(side * 1.65f, 0, 1.20f)));
            }
            if (localPlayer.z > -.70f) approach.Enqueue(transform.TransformPoint(new Vector3(side * 1.65f, 0, -.73f)));
            approach.Enqueue(destination);
            destination = approach.Dequeue(); destination.y = player.transform.position.y;
            if (!player.BeginWorkstation(this, destination, transform.rotation,
                transform.TransformPoint(focusLocal), eyeLocal, fieldOfView)) return false;
            Player = player; Interaction = owner; view = camera; Active = this; version++;
            if (owner.HeldObject && owner.holdAnchor)
            { carryAnchorBefore = owner.holdAnchor.localPosition; var carry = carryAnchorBefore; carry.y = 0; owner.holdAnchor.localPosition = carry; raisedCarry = true; }
            HandPose = animator.GetComponent<PlayerWorkbenchHandPose>();
            if (!HandPose) HandPose = animator.gameObject.AddComponent<PlayerWorkbenchHandPose>();
            flashlight = animator.GetComponent<FlashlightAnimatorParameter>();
            if (flashlight) { wasOccupied = flashlight.VehicleHandsOccupied; wasEquipped = flashlight.Equipped; wasLit = flashlight.LightRequested; }
            if (!goal) { goal = new GameObject("Runtime_WorkbenchGoal").transform; goal.SetParent(transform, false); }
            phase = Phase.Walking; started = Time.time; Feedback = null;
            Cursor.lockState = CursorLockMode.None; Cursor.visible = true;
            return true;
        }

        void Update()
        {
            if (!IsActive) return;
            if (!Player.isActiveAndEnabled || !Interaction.isActiveAndEnabled || !station.isActiveAndEnabled
                || Keyboard.current != null && Keyboard.current.escapeKey.wasPressedThisFrame) { Exit(); return; }
            Cursor.lockState = CursorLockMode.None; Cursor.visible = true;
            clock += Time.deltaTime;
            if (Interaction.WorkstationHandHeld && Interaction.HandIKTarget)
            { wristPosition = Interaction.HandIKTarget.position; wristRotation = Interaction.HandIKTarget.rotation; }
            if (phase == Phase.Walking)
            {
                if (!Player.WorkstationArrived) { if (Time.time - started > 8f) Exit(); return; }
                if (approach.Count > 0)
                { var next = approach.Dequeue(); next.y = Player.transform.position.y; Player.SetWorkstationDestination(this, next); started = Time.time; return; }
                if (Interaction.HeldObject)
                {
                    phase = Phase.PlacingBattery; int token = version;
                    if (!station.WorkbenchPlaceBattery(Interaction, success =>
                        { if (!IsActive || token != version) return; if (success) BeginWorking(); else { Say("No hay espacio para apoyar la batería"); Exit(); } })) Exit();
                }
                else BeginWorking();
                return;
            }
            if (phase == Phase.PlacingBattery || phase == Phase.AttachingClamp) return;
            if (phase == Phase.LiftingClamp)
            {
                goal.position = Vector3.Lerp(motionFrom, motionTo, Mathf.SmoothStep(0, 1, Mathf.Clamp01(clock / .24f)));
                if (clock >= .24f && Vector3.Distance(RightWristPosition, motionTo) < .015f) phase = Phase.Working;
                return;
            }
            if (phase == Phase.ReachingClamp || phase == Phase.ReturningHand || phase == Phase.PressingSwitch)
            {
                float duration = phase == Phase.PressingSwitch ? .70f : .32f;
                float t = Mathf.Clamp01(clock / duration);
                ActionProgress = t;
                float approach = phase == Phase.PressingSwitch ? Mathf.Clamp01(t / .55f) : t;
                wristPosition = Vector3.Lerp(motionFrom, motionTo, Mathf.SmoothStep(0, 1, approach));
                wristRotation = Quaternion.Slerp(turnFrom, turnTo, Mathf.SmoothStep(0, 1, approach));
                if (phase == Phase.PressingSwitch && t >= .67f && !pressed)
                {
                    pressed = true;
                    if (!station.powerControl.SetSwitch(!station.powerControl.SwitchOn)) Say("Conectá las dos pinzas antes de encender");
                }
                if (t >= 1)
                {
                    if (phase == Phase.ReachingClamp) { phase = Phase.ClosingGrip; clock = 0; GripAmount = 1; }
                    else if (phase == Phase.PressingSwitch) ReturnHand();
                    else { phase = Phase.Working; PointAmount = 0; }
                }
                return;
            }
            if (phase == Phase.ClosingGrip)
            {
                if (clock < .18f) return;
                if (selected && selected.Connected) { station.powerControl.SetSwitch(false); selected.Connect(false); }
                if (selected)
                {
                    goal.SetPositionAndRotation(wristPosition, wristRotation);
                    Vector3 offset = selected.transform.InverseTransformPoint(wristPosition);
                    Quaternion turn = Quaternion.Inverse(selected.transform.rotation) * wristRotation;
                    if (!Interaction.TryBeginWorkbenchHold(selected.Grab, goal, offset, turn)) { Say("No puedo tomar la pinza desde acá"); GripAmount = 0; }
                    else { motionFrom = wristPosition; motionTo = ReachLimit(wristPosition + transform.up * .20f); clock = 0; phase = Phase.LiftingClamp; return; }
                }
                phase = Phase.Working; return;
            }
            UpdateHover();
            bool held = Interaction.WorkstationHandHeld;
            GripAmount = held ? 1 : 0; PointAmount = 0;
            var mouse = Mouse.current;
            if (held && mouse != null && mouse.rightButton.wasPressedThisFrame)
            { Interaction.TryDrop(); GripAmount = 0; ReturnHand(); return; }
            Vector3 desired = MouseWrist(held);
            Quaternion desiredRotation = GripFrame;
            if (held) { goal.position = desired; goal.rotation = desiredRotation; }
            else
            {
                wristPosition = Vector3.Lerp(wristPosition, desired, 1f - Mathf.Exp(-12f * Time.deltaTime));
                wristRotation = Quaternion.Slerp(wristRotation, desiredRotation, 1f - Mathf.Exp(-12f * Time.deltaTime));
            }
            if (mouse == null || !mouse.leftButton.wasPressedThisFrame) return;
            if (held)
            {
                var clip = Interaction.HeldObject.GetComponent<BatteryChargerClamp>();
                if (hoverTerminal == clip)
                {
                    Vector3 localWrist = clip.transform.InverseTransformPoint(Interaction.HandIKTarget.position);
                    Quaternion localTurn = Quaternion.Inverse(clip.transform.rotation) * Interaction.HandIKTarget.rotation;
                    Vector3 releasePosition = clip.TerminalRootPosition + clip.TerminalRotation * localWrist;
                    Quaternion releaseRotation = clip.TerminalRotation * localTurn;
                    phase = Phase.AttachingClamp; int token = version;
                    if (!station.WorkbenchAttachClamp(Interaction, clip, success =>
                    { if (!IsActive || token != version) return; if (!success) { Say("Acomodá la pinza sobre el borne"); phase = Phase.Working; GripAmount = Interaction.WorkstationHandHeld ? 1 : 0; return; } wristPosition = releasePosition; wristRotation = releaseRotation; GripAmount = 0; ReturnHand(); }))
                    { phase = Phase.Working; Say("Acercá la pinza por encima de la batería"); }
                }
                else if (hoverTerminal) Say("Esta pinza corresponde al otro borne");
                return;
            }
            if (hoverClamp) StartGrab(hoverClamp);
            else if (hoverSwitch) StartPress();
            else if (hoverBattery && station.WorkbenchRetrieveBattery(Interaction)) Exit();
        }

        void BeginWorking()
        {
            RestoreCarryAnchor();
            Player.SetWorkstationViewReady(this);
            if (flashlight) { flashlight.SetVehicleHandsOccupied(true); handsClaimed = true; }
            phase = Phase.Working; clock = 0;
            wristPosition = ReachLimit(transform.TransformPoint(new Vector3(.24f, 1.30f, -.45f)));
            wristRotation = GripFrame;
            goal.SetPositionAndRotation(wristPosition, wristRotation);
            station.PrepareWorkbench();
        }

        void StartGrab(BatteryChargerClamp clip)
        {
            selected = clip;
            Quaternion frame = GripFrame;
            Vector3 target = HandPose.WristForGripContact(clip.Grab.GripTransform.position, frame);
            if (!InReach(target)) { Say("La pinza está fuera del alcance; salí para recogerla"); return; }
            BeginMotion(Phase.ReachingClamp, target, frame); PointAmount = 0;
        }

        void StartPress()
        {
            Vector3 contact = station.powerControl.switchRocker.position - transform.forward * .012f;
            Quaternion frame = PalmToward(contact);
            Vector3 target = HandPose.WristForIndexContact(contact, frame);
            if (!InReach(target)) { Say("El botón está fuera del alcance"); return; }
            BeginMotion(Phase.PressingSwitch, target, frame); PointAmount = 1; GripAmount = 0; pressed = false;
        }

        void BeginMotion(Phase next, Vector3 target, Quaternion rotation)
        { motionFrom = RightWristPosition; turnFrom = RightWristRotation; motionTo = target; turnTo = rotation; phase = next; clock = 0; }
        void ReturnHand() => BeginMotion(Phase.ReturningHand, ReachLimit(transform.TransformPoint(new Vector3(.24f, 1.30f, -.45f))), GripFrame);
        Quaternion PalmToward(Vector3 target)
        { Vector3 direction = (target - HandPose.ShoulderPosition).normalized; var palm = Vector3.ProjectOnPlane(-transform.up, direction); if (palm.sqrMagnitude < .01f) palm = -transform.forward; return Quaternion.LookRotation(direction.sqrMagnitude > .001f ? direction : transform.forward, palm); }
        bool InReach(Vector3 p) => HandPose && Vector3.Distance(HandPose.ShoulderPosition, p) <= HandPose.ArmLength * .995f;
        Vector3 ReachLimit(Vector3 p)
        { Vector3 d = p - HandPose.ShoulderPosition; return HandPose.ShoulderPosition + Vector3.ClampMagnitude(d, HandPose.ArmLength * .97f); }

        Vector3 MouseWrist(bool held)
        {
            var mouse = Mouse.current;
            if (mouse == null) return wristPosition;
            Ray ray = view.ScreenPointToRay(mouse.position.ReadValue());
            if (!held)
            {
                int count = Physics.RaycastNonAlloc(ray, hits, 3f, ~0, QueryTriggerInteraction.Ignore);
                float near = float.MaxValue; Vector3 surface = wristPosition;
                for (int i = 0; i < count; i++)
                {
                    var shape = hits[i].collider;
                    if (!shape || !shape.transform.IsChildOf(transform) || BatteryChargerCablePhysics.IsCableCollider(shape)) continue;
                    if (hits[i].distance < near) { near = hits[i].distance; surface = hits[i].point + hits[i].normal * .14f; }
                }
                if (near < float.MaxValue) return ReachLimit(surface);
            }
            if (held && hoverTerminal && Interaction.HandIKTarget)
            {
                var clip = Interaction.HeldObject.GetComponent<BatteryChargerClamp>();
                if (clip == hoverTerminal) return ReachLimit(clip.TerminalRootPosition + clip.TerminalRotation * clip.transform.InverseTransformPoint(Interaction.HandIKTarget.position) + transform.up * .07f);
            }
            float height = held ? 1.40f : 1.23f;
            var plane = new Plane(transform.up, transform.TransformPoint(new Vector3(0, height, 0)));
            if (!plane.Raycast(ray, out float distance)) return wristPosition;
            var local = transform.InverseTransformPoint(ray.GetPoint(distance));
            local.x = Mathf.Clamp(local.x, -.50f, .50f); local.z = Mathf.Clamp(local.z, -.50f, .08f);
            return ReachLimit(transform.TransformPoint(local));
        }

        static bool NearRay(Ray ray, Vector3 point, float radius)
        { float d = Vector3.Dot(point - ray.origin, ray.direction); return d > 0 && Vector3.Distance(ray.GetPoint(d), point) < radius; }
        void UpdateHover()
        {
            hoverClamp = hoverTerminal = null; hoverSwitch = hoverBattery = false;
            if (Mouse.current == null) return;
            Ray ray = view.ScreenPointToRay(Mouse.current.position.ReadValue());
            if (Interaction.WorkstationHandHeld && station.DockedBattery)
            {
                foreach (var clip in new[] { station.positiveClip, station.negativeClip })
                    if (NearRay(ray, clip.TerminalPoint, .065f)) hoverTerminal = clip;
                return;
            }
            float nearest = float.MaxValue;
            foreach (var clip in new[] { station.positiveClip, station.negativeClip })
            {
                if (!clip || !clip.Grab || clip.Grab.IsHeld) continue;
                if (clip.interactionTarget.Raycast(ray, out var hit, 3f) && hit.distance < nearest)
                { nearest = hit.distance; hoverClamp = clip; }
            }
            if (hoverClamp) return;
            hoverSwitch = station.powerControl.powerButtonTarget.Raycast(ray, out _, 3f);
            if (!hoverSwitch && station.DockedBattery)
            { var shape = station.DockedBattery.GetComponent<BoxCollider>(); hoverBattery = shape && shape.Raycast(ray, out _, 3f); }
        }

        void Say(string text) { Feedback = text; feedbackUntil = Time.time + 2.8f; }
        public void Exit()
        {
            if (!IsActive) return;
            version++;
            if (Interaction) { Interaction.CancelSocketPlacement(); if (Interaction.WorkstationHandHeld) Interaction.TryDrop(); }
            RestoreCarryAnchor();
            Player.EndWorkstation(this);
            if (handsClaimed && flashlight)
            { flashlight.SetVehicleHandsOccupied(wasOccupied); flashlight.SetEquipped(wasEquipped, true); flashlight.SetLightState(wasLit, true); }
            handsClaimed = false; Active = null; phase = Phase.Idle;
            GripAmount = PointAmount = ActionProgress = 0;
            Player = null; Interaction = null; selected = null;
        }
        void RestoreCarryAnchor() { if (raisedCarry && Interaction && Interaction.holdAnchor) Interaction.holdAnchor.localPosition = carryAnchorBefore; raisedCarry = false; }
        void OnDisable() => Exit();
        void OnDestroy() { Exit(); if (goal) Destroy(goal.gameObject); }

        void OnGUI()
        {
            if (!IsActive) return;
            string text = phase == Phase.Walking ? "Acercándose a la mesa…" : phase == Phase.PlacingBattery ? "Apoyando la batería…"
                : phase != Phase.Working ? "Acomodando la mano…"
                : Interaction.WorkstationHandHeld ? hoverTerminal ? "Clic  Conectar al borne" : "Mové la pinza al borne   ·   Clic derecho  Soltar"
                : hoverClamp ? "Clic  Tomar pinza" : hoverSwitch ? "Clic  Pulsar interruptor" : hoverBattery ? "Clic  Retirar batería" : "Mové la mano con el mouse";
            if (Time.time < feedbackUntil) text = Feedback;
            GUI.Box(new Rect(Screen.width * .5f - 250, Screen.height - 86, 500, 56), text + "\nEsc  Salir de la mesa");
            if (station.DockedBattery) GUI.Box(new Rect(20, 20, 240, 36), station.IsReady ? "Batería cargada" : station.IsCharging ? "Cargando  " + Mathf.RoundToInt(station.Progress * 100) + "%" : "Cargador apagado");
        }
    }
}
