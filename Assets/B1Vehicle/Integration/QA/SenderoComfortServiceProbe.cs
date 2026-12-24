#if UNITY_EDITOR
// TEMPORARY EDITOR-ONLY QA. Install under Assets/Editor, create only in Play, then discard Play state.
// Real source interactions/PhysX run over frames. No replica APIs, fake mount states or time acceleration.
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.LowLevel;
using HorrorGame.Vehicles;
using HorrorGame.Online;

[DefaultExecutionOrder(-900)]
public sealed class SenderoComfortServiceProbe : MonoBehaviour
{
    public string mode = "wheel";
    public string directory;
    public bool destroyWhenFinished = true; public bool capturePolish;
    public bool Finished { get; private set; }
    public bool Passed { get; private set; }

    [Serializable] public sealed class Step
    {
        public string name, detail, held, driveBlock, liftPhase;
        public bool passed;
        public float elapsed, speed;
        public int boltMask;
        public Vector3 car, player;
    }
    [Serializable] public sealed class Report
    {
        public string mode, scope;
        public bool finished, passed;
        public float elapsed;
        public List<Step> steps = new List<Step>();
        public List<string> errors = new List<string>();
    }

    Peugeot504VehicleController vehicle;
    VehicleWheelService service;
    SenderoVehiclePlayerBridge bridge;
    PlayerObjectInteraction actor;
    Camera cameraView;
    CharacterController capsule;
    Collider aimTarget;
    bool holdE, begun, inputHooked, cleaned, snapshotCaptured;
    float started;
    Vector3 playerBefore;
    Quaternion rotationBefore, cameraLocalRotationBefore;
    float pitchBefore;
    bool walkingBefore;
    CursorLockMode cursorBefore;
    bool cursorVisibleBefore;
    Report report;

    // Either AddComponent then set mode before Start, or call Begin(mode) immediately.
    IEnumerator Start() { yield return null; if (!begun) Begin(mode); }
    public void Begin(string requestedMode)
    {
        if (begun) throw new InvalidOperationException("Service probe already started");
        begun = true; mode = requestedMode; capturePolish = (requestedMode == "wheel-polish" || requestedMode == "bolt-review"); started = Time.realtimeSinceStartup;
        if (string.IsNullOrEmpty(directory)) directory = Path.GetFullPath(Path.Combine(Application.dataPath, "../Evidence"));
        Directory.CreateDirectory(directory);
        report = new Report { mode = mode, scope = "Controlled API service test in real Play frames. Character is posed only for access/aim; walking and humanoid hand animation are not certified. Wheel uses original TryInteract/socket/dock methods and optional reflected InteractJack/BeginFasteners, which recheck source invariants. Hold-E is injected through the real InputSystem keyboard state. Battery discharge is the deliberate test stimulus; charger progresses with original 25-second Update. No ApplyOnlineReplica, fake repaired state or accelerated time." };
        StartCoroutine(Run());
    }

    // Flatten the nested iterators so every assertion/exception is captured in the JSON.
    IEnumerator Run()
    {
        var stack = new Stack<IEnumerator>(); stack.Push(Exercise());
        while (stack.Count > 0)
        {
            object yielded = null; bool failed = false;
            try
            {
                var top = stack.Peek();
                if (!top.MoveNext()) { stack.Pop(); continue; }
                yielded = top.Current;
            }
            catch (Exception ex) { report.errors.Add(ex.ToString()); failed = true; }
            if (failed) break;
            var nested = yielded as IEnumerator;
            if (nested != null) { stack.Push(nested); continue; }
            yield return yielded;
        }
        Finished = report.finished = true;
        Passed = report.passed = report.errors.Count == 0 && report.steps.Count > 0 && report.steps.TrueForAll(s => s.passed);
        report.elapsed = Time.realtimeSinceStartup - started;
        Cleanup(); Save();
        if (destroyWhenFinished) Destroy(gameObject);
    }

    IEnumerator Exercise()
    {
        Need(Application.isPlaying, "Play required");
        vehicle = FindObjectOfType<Peugeot504VehicleController>();
        service = vehicle.GetComponent<VehicleWheelService>();
        bridge = FindObjectOfType<SenderoVehiclePlayerBridge>();
        Need(vehicle && service && bridge && bridge.interaction && bridge.vehiclePlayer, "Vehicle, service and player bridge required");
        actor = bridge.interaction; cameraView = bridge.vehiclePlayer.eyes;
        capsule = bridge.GetComponent<CharacterController>();
        Need(cameraView && capsule && Keyboard.current != null, "Camera, capsule and InputSystem keyboard required");
        Need(!vehicle.occupantSystem.HasAnyOccupants, "Run parked with every occupant outside");
        Need(!actor.HeldObject, "Start with empty hands");
        Need(Time.timeScale > .99f && Time.timeScale < 1.01f, "Real-time scale 1 required");
        Need(!OnlineAuthority.InputBlocked && !OnlineAuthority.IsClientReplica, "Local unblocked offline authority required");
        playerBefore = bridge.transform.position; rotationBefore = bridge.transform.rotation;
        cameraLocalRotationBefore = cameraView.transform.localRotation; pitchBefore = bridge.walking.rotationX;
        walkingBefore = bridge.walking.enabled; cursorBefore = Cursor.lockState; cursorVisibleBefore = Cursor.visible;
        snapshotCaptured = true;
        vehicle.StopEngine(); vehicle.SetHandbrake(true); vehicle.ClearExternalInput();
        var dash = vehicle.GetComponent<Peugeot504DashboardControls>(); if (dash) dash.SetHeadlights(false);
        for (int n = 0; n < 4; n++) vehicle.occupantSystem.DoorForQA(n).SetOpen(false);
        Cursor.lockState = CursorLockMode.Locked; Cursor.visible = false;
        InputSystem.onBeforeUpdate += BeforeInput; inputHooked = true;
        yield return Wait(() => vehicle.SpeedKph <= .35f && vehicle.occupantSystem.AllCabinDoorsClosed, 7, "parked preconditions");
        Log("initial parked state", true, "Stopped through source APIs; brake on, engine/lights off, all occupants out and four doors closed.");
        if (mode == "wheel-comfort" || mode == "wheel" || mode == "wheel-polish" || mode == "bolt-review") yield return Wheel();
        else if (mode == "battery") yield return Battery();
        else throw new ArgumentException("Expected mode wheel or battery");
    }

    IEnumerator Wheel()
    {
        var flat = vehicle.GetComponent<Peugeot504FlatTire>();
        var burst = vehicle.GetComponent<VehicleBlowoutSequence>();
        Need(flat && burst && service.roadSocket && service.spareSocket && service.jackLift, "Complete original repair system required");
        var originalWheel = service.roadSocket.InstalledWheel;
        var spare = service.spareSocket.InstalledWheel;
        Need(originalWheel && spare && originalWheel != spare && !spare.punctured, "Two separate original wheels, healthy spare required");
        Need(burst.Trigger(), "Original blowout Trigger rejected stimulus");
        yield return Wait(() => flat.IsFrontRightFlat && originalWheel.punctured, 4, "blowout flat state");
        Log("puncture", true, "Original VehicleBlowoutSequence.Trigger; mounted physical wheel is punctured.");
        Need(vehicle.GetComponent<Peugeot504TrunkController>().SetOpen(true), "Trunk SetOpen rejected");
        yield return Wait(() => vehicle.GetComponent<Peugeot504TrunkController>().IsOpen, 5, "trunk fully open");

        yield return DockAction(service.jackDock, vehicle.transform.right - vehicle.transform.forward, () => actor.HeldObject && actor.HeldObject.GetComponent<VehicleWheelTool>() == service.jackDock.initialTool, "take jack from trunk");
        if(mode=="wheel-comfort") { yield return ComfortLight("jack"); }
        if(capturePolish) { yield return new WaitForEndOfFrame(); ScreenCapture.CaptureScreenshot(Path.Combine(directory,"polish-jack-held.png")); yield return new WaitForSeconds(.6f); }
        yield return Aim(service.jackTargetCollider, vehicle.transform.right, () => HasServiceContext(), "jack placement access");
        bool consumed = service.TryInteract(cameraView, actor);
        if (!service.JackDeployed)
        {
            Invoke(service, "InteractJack", actor);
            Log("controlled API fallback", service.JackDeployed, "Reflected original InteractJack(actor); source placement, stopped and held-tool checks retained.");
        }
        Need(consumed || service.JackDeployed, "Service did not consume jack placement");
        Need(service.JackDeployed && service.jackLift.Phase == VehicleJackLift.LiftPhase.Placed && !actor.HeldObject, "Jack was not physically placed");
        Log("place jack", true, "Source jack detached from hand; cap automatic; original lift is Placed.");
        holdE = false; yield return new WaitForSecondsRealtime(.25f);
        holdE = true;
        yield return Wait(() => service.jackLift.Raised, service.jackLift.raiseSeconds + 9, "hold E to raise", () => service.GetRaiseBlockReason() + " / " + service.jackLift.PlacementBlockReason);
        holdE = false; yield return new WaitForSecondsRealtime(.12f);
        Need(service.jackLift.ContactValid, "Raised jack has no source support contact");
        Log("raise with held E", true, "Original UpdateJackHold/VehicleJackLift; timed real frames and measured support contact.");

        if(capturePolish) { yield return new WaitForEndOfFrame(); ScreenCapture.CaptureScreenshot(Path.Combine(directory,"polish-jack-raised.png")); yield return new WaitForSeconds(.6f); }
        yield return DockAction(service.wrenchDock, vehicle.transform.right - vehicle.transform.forward, () => HeldToolKind(VehicleWheelTool.ToolKind.Wrench), "take wrench from trunk");
        if(mode=="wheel-comfort") { yield return ComfortLight("wrench"); }
        for (int i = 0; i < 4; i++) { yield return Bolt(i, false); if(mode=="bolt-review") yield break; }
        Need(service.SecuredBoltMask == 0, "Four bolts were not removed");
        yield return DockAction(service.wrenchRest, vehicle.transform.right, () => !actor.HeldObject && service.wrenchRest.InstalledTool, "rest wrench beside car");
        if(mode=="wheel-comfort"){var lamp=UnityEngine.Object.FindObjectOfType<SenderoScratchFlashlight>();Need(!actor.TryPickupFromStorage(originalWheel.Grabbable)&&service.roadSocket.InstalledWheel==originalWheel,"Wheel must remain mounted until light is dropped");lamp.Drop();yield return new WaitForSeconds(.6f);Need(lamp.IsDropped,"Light drop before wheel transfer failed");Log("two hands for wheel",true,"Equipped light rejects wheel before detachment; explicit drop permits original wheel service.");}
        yield return SocketAction(service.roadSocket, vehicle.transform.right, () => !service.roadSocket.InstalledWheel && actor.HeldObject == originalWheel.Grabbable, "remove punctured wheel");
        Need(service.RemovedWheel == originalWheel && service.MissingRoadWheel, "Removal did not notify original service");
        yield return SocketAction(service.wheelRest, vehicle.transform.right, () => service.wheelRest.InstalledWheel == originalWheel && !actor.HeldObject && service.RemovedWheelWasRested, "rest old wheel in marked place");
        yield return SocketAction(service.spareSocket, vehicle.transform.right - vehicle.transform.forward, () => !service.spareSocket.InstalledWheel && actor.HeldObject == spare.Grabbable, "take original spare");
        yield return SocketAction(service.roadSocket, vehicle.transform.right, () => service.roadSocket.InstalledWheel == spare && !actor.HeldObject, "install healthy spare");
        Need(service.Reinstalling && service.SecuredBoltMask == 0, "New wheel must still require original four bolts");
        yield return DockAction(service.wrenchRest, vehicle.transform.right, () => HeldToolKind(VehicleWheelTool.ToolKind.Wrench), "retrieve wrench from rest");
        for (int i = 0; i < 4; i++) yield return Bolt(i, true);
        Need(service.AllBoltsSecured && !service.CapRemoved && service.CleanupRequired, "Original fastening completion state missing");
        yield return DockAction(service.wrenchDock, vehicle.transform.right - vehicle.transform.forward, () => !actor.HeldObject && service.wrenchDock.InstalledTool, "store wrench in trunk");
        yield return SocketAction(service.wheelRest, vehicle.transform.right, () => actor.HeldObject == originalWheel.Grabbable && !service.wheelRest.InstalledWheel, "retrieve old wheel for storage");
        yield return SocketAction(service.spareSocket, vehicle.transform.right - vehicle.transform.forward, () => service.spareSocket.InstalledWheel == originalWheel && !actor.HeldObject, "store old wheel in spare home");
        yield return Aim(service.jackTargetCollider, vehicle.transform.right, () => HasServiceContext(), "lowering jack access");
        yield return null;
        service.TryInteract(cameraView, actor);
        if (service.jackLift.Raised)
        {
            Invoke(service, "InteractJack", actor);
            Log("controlled lowering API fallback", service.jackLift.Phase == VehicleJackLift.LiftPhase.Lowering, "Reflected original InteractJack(actor), no phase assignment.");
        }
        yield return Wait(() => !service.JackDeployed && HeldToolKind(VehicleWheelTool.ToolKind.Jack), service.jackLift.lowerSeconds + 10, "lower, seat suspension and retrieve jack");
        yield return DockAction(service.jackDock, vehicle.transform.right - vehicle.transform.forward, () => !actor.HeldObject && service.jackDock.InstalledTool, "store jack in trunk");
        yield return new WaitForSeconds(.5f);
        Need(service.roadSocket.InstalledWheel == spare && !flat.IsFrontRightFlat && !spare.punctured, "Final mounted wheel not healthy");
        Need(service.spareSocket.InstalledWheel == originalWheel && originalWheel.punctured, "Old physical punctured wheel was not preserved in trunk");
        Need(service.AllBoltsSecured && !service.JackDeployed && !actor.HeldObject, "Repair cleanup incomplete");
        if(mode=="wheel-comfort"){var lamp=UnityEngine.Object.FindObjectOfType<SenderoScratchFlashlight>();Need(lamp.TryCollect(actor),"Light did not recover after wheel service");yield return ComfortLight("repair-complete");}
        Need(string.IsNullOrEmpty(service.GetDriveBlockReason()), "Drive remains blocked: " + service.GetDriveBlockReason());
        Log("repair final invariants", true, "Same two physical wheels swapped; four bolts secured, cap restored, jack and wrench home, old wheel stored, healthy tire and no drive lock.");
    }

    IEnumerator ComfortLight(string label){var lamp=UnityEngine.Object.FindObjectOfType<SenderoScratchFlashlight>();lamp.TurnFlashlightOn();yield return new WaitForSeconds(.25f);Need(!lamp.IsDropped&&lamp.lightComp.activeInHierarchy&&lamp.GetComponentsInChildren<Renderer>(true).Any(r=>r.enabled),"Light not visible during "+label);yield return new WaitForEndOfFrame();ScreenCapture.CaptureScreenshot(Path.Combine(directory,"comfort-repair-"+label+".png"));Log("dual light "+label,true,"Original service camera/held tool with equipped visible flashlight and active beam.");}
    IEnumerator Bolt(int index, bool tightening)
    {
        int mask = service.SecuredBoltMask;
        yield return Aim(service.boltTargets[index], vehicle.transform.right, () => service.FindAimedBolt(cameraView, actor) == index, "bolt " + index + " aim");
        yield return null;
        service.TryInteract(cameraView, actor);
        if (!service.FastenerBusy)
        {
            Invoke(service, "BeginFasteners", cameraView, actor, index);
            Log("controlled fastener API fallback", service.FastenerBusy, "Reflected original BeginFasteners(camera,actor," + index + "); original held wrench, jack, side, aim and order checks retained.");
        }
        Need(service.FastenerBusy && service.ActiveBoltIndex == index, "Original fastener did not begin for bolt " + index);
        if(mode=="wheel-comfort"&&index==0&&!tightening){yield return new WaitForSeconds(.25f);yield return ComfortLight("bolt-view");}
        if(capturePolish && index==0 && !tightening) { yield return new WaitForSeconds(.45f); yield return new WaitForEndOfFrame(); ScreenCapture.CaptureScreenshot(Path.Combine(directory,"polish-bolt-turning.png")); CaptureBoltState(); }
        yield return Wait(() => !service.FastenerBusy, VehicleWheelService.SecondsPerBolt + 3, "timed bolt " + index);
        int expected = tightening ? mask | (1 << index) : mask & ~(1 << index);
        Need(service.SecuredBoltMask == expected, "Bolt failed/cancelled: wanted mask " + expected + " got " + service.SecuredBoltMask);
        Log((tightening ? "tighten" : "remove") + " bolt " + index, true, "Original timed fastener; mask " + mask + " -> " + expected);
    }

    IEnumerator Battery()
    {
        var socket = vehicle.GetComponentInChildren<VehicleBatterySocket>(true);
        var station = FindObjectsOfType<VehicleBatteryCharger>().FirstOrDefault(s => s.simple && s.simple.enabled);
        Need(socket && socket.InstalledBattery && station && station.simple && station.powerControl, "Installed original battery and active simple charging station required");
        var battery = socket.InstalledBattery;
        Need(!station.DockedBattery, "Charging station must start empty");
        battery.Discharge();
        Need(battery.ChargeNormalized == 0 && !vehicle.engineRunning, "Original Discharge stimulus failed");
        Log("battery discharge stimulus", true, "Original battery.Discharge(); no forced ready/repaired state.");
        Need(socket.hood.SetOpen(true), "Hood SetOpen rejected");
        yield return Wait(() => socket.hood.IsOpen, 5, "hood fully open");
        yield return Aim(battery.GetComponent<BoxCollider>(), vehicle.transform.forward, () => socket.TryGetContext(cameraView, actor, out _), "battery removal access");
        Need(socket.TryInteract(cameraView, actor), "Battery removal interaction not consumed");
        yield return Wait(() => !socket.InstalledBattery && actor.HeldObject == battery.GetComponent<HorrorGrabbable>(), 2, "battery physically removed into hand");
        Log("remove battery", true, "Original socket.TryInteract; original battery identity held.");
        yield return Aim(station.simple.placementTarget, -station.transform.forward, () => SimpleContext(station.simple, "Colocar"), "charger placement access");
        holdE = true; yield return null;
        Need(station.simple.TryInteract(cameraView, actor), "Simple charger placement not consumed");
        yield return Wait(() => station.DockedBattery == battery && !actor.HeldObject, station.simple.holdSeconds + 4, "hold E to place battery");
        holdE = false; yield return new WaitForSecondsRealtime(.2f);
        Need(station.ClampsConnected && station.simple.LeadsConnected, "Original automatic leads did not connect");
        Log("place on simple charger", true, "Original held-E SimpleCharger path; original SimplePlaceBattery handoff, identity and automatic leads verified.");
        yield return Aim(station.powerControl.powerButtonTarget, -station.transform.forward, () => SimpleContext(station.simple, "Encender"), "charger switch access");
        yield return null;
        Need(station.simple.TryInteract(cameraView, actor), "Charger switch interaction not consumed");
        Need(station.powerControl.SwitchOn && station.powerControl.IsOn && station.IsCharging, "Charger failed original power preconditions");
        float atCharge = Time.realtimeSinceStartup;
        yield return new WaitForSecondsRealtime(1.2f);
        Need(battery.ChargeNormalized > .01f && battery.ChargeNormalized < .25f, "Charge must rise gradually with real source Update");
        Log("charging in real time", true, "Measured partial charge=" + battery.ChargeNormalized + "; source duration=" + station.chargeSeconds);
        yield return Wait(() => station.IsReady, station.chargeSeconds + 8, "full real-time battery charge");
        Need(Time.realtimeSinceStartup - atCharge >= Mathf.Max(1, station.chargeSeconds) - 1.5f, "Ready occurred faster than original charge interval");
        Need(station.DockedBattery == battery && battery.ChargeNormalized >= .99999f, "Wrong battery or incomplete charge");
        Log("battery fully charged", true, "Source Update ran for " + (Time.realtimeSinceStartup - atCharge) + " real seconds; charge=" + battery.ChargeNormalized);
        yield return Aim(battery.GetComponent<BoxCollider>(), -station.transform.forward, () => SimpleContext(station.simple, "Recoger") || SimpleContext(station.simple, "Retirar"), "charged battery retrieval access");
        holdE = true; yield return null;
        Need(station.simple.TryInteract(cameraView, actor), "Retrieve battery not consumed");
        yield return Wait(() => !station.DockedBattery && actor.HeldObject == battery.GetComponent<HorrorGrabbable>(), station.simple.retrieveSeconds + 4, "hold E to retrieve charged battery");
        holdE = false; yield return new WaitForSecondsRealtime(.2f);
        Need(!station.powerControl.SwitchOn && !battery.Charger, "Retrieval did not disconnect/switch off charger");
        Log("retrieve charged battery", true, "Original held-E retrieve and WorkbenchRetrieveBattery handoff, not replica API.");
        yield return Aim(socket.socketTarget, vehicle.transform.forward, () => socket.TryGetContext(cameraView, actor, out _), "battery reinstallation access");
        Need(socket.TryInteract(cameraView, actor), "Battery reinstall not consumed");
        yield return Wait(() => socket.InstalledBattery == battery && !actor.HeldObject, 2, "original battery reinstalled");
        Need(battery.ChargeNormalized >= .99999f && !station.DockedBattery, "Battery identity/charge was lost during transfer");
        vehicle.StartEngine();
        yield return Wait(() => vehicle.engineRunning, 4, "engine with charged battery");
        vehicle.StopEngine();
        Log("battery final invariants", true, "Same physical battery discharged, removed, charged over original duration and reinstalled; original StartEngine succeeded.");
    }

    IEnumerator DockAction(VehicleWheelToolDock dock, Vector3 outward, Func<bool> expected, string label)
    {
        Need(dock && dock.socketTarget, label + ": missing dock");
        yield return Aim(dock.socketTarget, outward, () => dock.TryGetContext(cameraView, actor, service.coarseVehicleHull, out _), label + " access");
        yield return null;
        Need(dock.TryInteract(cameraView, actor, service.coarseVehicleHull), label + ": interaction not consumed");
        yield return Wait(expected, 2, label);
        Log(label, true, "Original VehicleWheelToolDock.TryInteract with real aim/reach/occlusion.");
    }
    IEnumerator SocketAction(VehicleWheelSocket socket, Vector3 outward, Func<bool> expected, string label)
    {
        Need(socket && socket.socketTarget, label + ": missing socket");
        if (socket.kind == VehicleWheelSocket.SocketKind.GroundRest) Need(socket.UpdateGroundPose(), label + ": source ground placement rejected");
        yield return Aim(socket.socketTarget, outward, () => socket.TryGetContext(cameraView, actor, service.coarseVehicleHull, out _), label + " access");
        yield return null;
        Need(socket.TryInteract(cameraView, actor, service.coarseVehicleHull), label + ": interaction not consumed");
        yield return Wait(expected, 2, label);
        Log(label, true, "Original VehicleWheelSocket.TryInteract with mounted/held identity and source eligibility.");
    }
    bool HeldToolKind(VehicleWheelTool.ToolKind kind) => actor.HeldObject && actor.HeldObject.GetComponent<VehicleWheelTool>() && actor.HeldObject.GetComponent<VehicleWheelTool>().kind == kind;
    bool HasServiceContext() => service.TryGetContext(cameraView, actor, out _);
    bool SimpleContext(VehicleBatterySimpleCharger simple, string expected) => simple.TryGetContext(cameraView, actor, out var prompt) && prompt.IndexOf(expected, StringComparison.OrdinalIgnoreCase) >= 0;
    static Vector3 TargetCenter(Collider shape)
    {
        var box = shape as BoxCollider; if (box) return box.transform.TransformPoint(box.center);
        var sphere = shape as SphereCollider; if (sphere) return sphere.transform.TransformPoint(sphere.center);
        var capsuleShape = shape as CapsuleCollider; if (capsuleShape) return capsuleShape.transform.TransformPoint(capsuleShape.center);
        return shape.bounds.size.sqrMagnitude > .000001f ? shape.bounds.center : shape.transform.position;
    }

    // Poses are solely test access. Never disables/removes world colliders or changes the vehicle pose.
    IEnumerator Aim(Collider target, Vector3 outward, Func<bool> context, string label)
    {
        Need(target, label + ": no collider");
        holdE = false; aimTarget = target; outward.y = 0; outward.Normalize();
        for (int angleIndex = 0; angleIndex < 5; angleIndex++)
        {
            float angle = angleIndex == 0 ? 0 : angleIndex == 1 ? 22 : angleIndex == 2 ? -22 : angleIndex == 3 ? 42 : -42;
            var side = Quaternion.AngleAxis(angle, Vector3.up) * outward;
            foreach (float distance in new[] { .95f, 1.2f, .75f, 1.45f })
            {
                var point = TargetCenter(target) + side * distance;
                if (!PoseStanding(point)) continue;
                FaceTarget(); Physics.SyncTransforms();
                yield return new WaitForSecondsRealtime(.18f);
                if (context()) { Log(label, true, "Posed standing player for access; source context and real collider ray accepted."); yield break; }
            }
        }
        throw new InvalidOperationException(label + ": no accessible aimed pose. target=" + target.name + " bounds=" + target.bounds + " player=" + bridge.transform.position);
    }
    bool PoseStanding(Vector3 near)
    {
        var terrain = Terrain.activeTerrain;
        float ground = terrain ? terrain.SampleHeight(near) + terrain.transform.position.y : vehicle.transform.position.y;
        var feet = new Vector3(near.x, ground + .06f, near.z);
        float radius = capsule.radius * .96f;
        var overlaps = Physics.OverlapCapsule(feet + Vector3.up * (radius + .05f), feet + Vector3.up * (capsule.height - radius), radius, ~0, QueryTriggerInteraction.Ignore);
        if (overlaps.Any(c => !c.transform.IsChildOf(bridge.transform) && !(c is TerrainCollider) && !(actor.HeldObject && c.transform.IsChildOf(actor.HeldObject.transform)))) return false;
        bool enabled = capsule.enabled; capsule.enabled = false;
        bridge.transform.position = feet + Vector3.up * (capsule.height * .5f - capsule.center.y);
        capsule.enabled = enabled;
        return true;
    }
    void FaceTarget()
    {
        if (!aimTarget || !cameraView || !bridge) return;
        for (int i = 0; i < 2; i++)
        {
            var look = Quaternion.LookRotation(TargetCenter(aimTarget) - cameraView.transform.position, Vector3.up);
            float pitch = Mathf.DeltaAngle(0, look.eulerAngles.x);
            bridge.transform.rotation = Quaternion.Euler(0, look.eulerAngles.y, 0);
            bridge.walking.rotationX = pitch;
            cameraView.transform.rotation = look;
        }
    }
    void Update() { if (!begun || Finished || !bridge) return; bridge.walking.enabled = false; Cursor.lockState = CursorLockMode.Locked; Cursor.visible = false; FaceTarget(); }
    void LateUpdate() { if (begun && !Finished) FaceTarget(); }
    void BeforeInput() { var keyboard = Keyboard.current; if (keyboard != null) InputSystem.QueueStateEvent(keyboard, holdE ? new KeyboardState(Key.E) : new KeyboardState()); }
    IEnumerator Wait(Func<bool> predicate, float timeout, string label, Func<string> diagnostic = null)
    {
        float until = Time.realtimeSinceStartup + timeout;
        while (!predicate())
        {
            if (Time.realtimeSinceStartup >= until) throw new TimeoutException(label + ": " + (diagnostic != null ? diagnostic() : State()));
            yield return null;
        }
    }
    static object Invoke(object target, string name, params object[] args)
    {
        var method = target.GetType().GetMethod(name, BindingFlags.Instance | BindingFlags.NonPublic);
        if (method == null) throw new MissingMethodException(target.GetType().Name, name);
        return method.Invoke(target, args);
    }
    void CaptureBoltState(){string text="";var hints=service.GetComponentInChildren<VehicleWheelServiceHints>(true);text+="ringVisible="+hints.wheelSegments.Count(r=>r&&r.enabled)+" mask="+service.SecuredBoltMask+" busy="+service.FastenerBusy+"\n";for(int i=0;i<4;i++)foreach(var r in service.boltVisuals[i].GetComponentsInChildren<Renderer>(true)){var block=new MaterialPropertyBlock();r.GetPropertyBlock(block);text+="bolt="+i+" active="+r.gameObject.activeInHierarchy+" material="+r.sharedMaterial.name+" keyword="+r.sharedMaterial.IsKeywordEnabled("_EMISSION")+" color="+block.GetColor("_Color")+" emission="+block.GetColor("_EmissionColor")+"\n";}File.WriteAllText(Path.Combine(directory,"polish-bolt-state-during.txt"),text);}
    void Need(bool value, string detail) { if (!value) { Log("assertion", false, detail); throw new InvalidOperationException(detail); } }
    string State() => "held=" + (actor && actor.HeldObject ? actor.HeldObject.name : "none") + " mask=" + (service ? service.SecuredBoltMask : -1) + " lift=" + (service && service.jackLift ? service.jackLift.Phase.ToString() : "none") + " block=" + (service ? service.GetDriveBlockReason() : "no service");
    void Log(string label, bool passed, string detail)
    {
        if (report == null) return;
        report.steps.Add(new Step { name = label, passed = passed, detail = detail, elapsed = Time.realtimeSinceStartup - started, held = actor && actor.HeldObject ? actor.HeldObject.name : "none", boltMask = service ? service.SecuredBoltMask : -1, liftPhase = service && service.jackLift ? service.jackLift.Phase.ToString() : "none", driveBlock = service ? service.GetDriveBlockReason() : "", speed = vehicle ? vehicle.SpeedKph : 0, car = vehicle ? vehicle.transform.position : Vector3.zero, player = bridge ? bridge.transform.position : Vector3.zero });
        Save();
    }
    void Save() { if (report != null && !string.IsNullOrEmpty(directory)) File.WriteAllText(Path.Combine(directory, "peugeot-service-" + mode + ".json"), JsonUtility.ToJson(report, true)); }
    void Cleanup()
    {
        if (cleaned) return; cleaned = true; holdE = false; aimTarget = null;
        if (inputHooked) { InputSystem.onBeforeUpdate -= BeforeInput; inputHooked = false; if (Keyboard.current != null) InputState.Change(Keyboard.current, new KeyboardState()); }
        if (service && service.jackLift && service.jackLift.AcceptsRaiseHold) service.jackLift.SetRaiseHeld(false);
        if (snapshotCaptured && bridge && capsule)
        {
            bool enabled = capsule.enabled; capsule.enabled = false;
            bridge.transform.SetPositionAndRotation(playerBefore, rotationBefore);
            capsule.enabled = enabled;
            if (cameraView) cameraView.transform.localRotation = cameraLocalRotationBefore;
            if (bridge.walking) { bridge.walking.rotationX = pitchBefore; bridge.walking.enabled = walkingBefore; }
        }
        if (snapshotCaptured) { Cursor.lockState = cursorBefore; Cursor.visible = cursorVisibleBefore; }
    }
    void OnDisable() { if (!begun) return; if (!Finished && report != null) { report.errors.Add("Probe interrupted before completion; test state remains in Play only. Input injection released."); report.elapsed = Time.realtimeSinceStartup - started; Save(); } Cleanup(); }
    void OnDestroy() { Cleanup(); }
}

#endif
