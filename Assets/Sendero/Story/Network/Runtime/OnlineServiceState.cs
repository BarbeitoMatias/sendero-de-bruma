using System;
using System.Collections.Generic;
using HorrorGame.Vehicles;
using UnityEngine;
using Object = UnityEngine.Object;

namespace HorrorGame.Online
{
    // Explicit wire contracts: identifiers are supplied by the host's stable identity registry.
    // No CLR type names, field names, reflection setters or executable payloads travel on the wire.
    [Serializable] public sealed class OnlineBatteryState { public string id, socket, charger; public float charge; public Vector3 scale; }
    [Serializable] public sealed class OnlineBatterySocketState { public string id, battery; }
    [Serializable] public sealed class OnlineChargerState { public string id, battery; public bool powered; }
    [Serializable] public sealed class OnlineChargerPowerState { public string id; public bool supply, plugged, switchedOn; }
    [Serializable] public sealed class OnlineWheelState { public string id, socket; public bool punctured; public Vector3 scale; }
    [Serializable] public sealed class OnlineWheelSocketState { public string id, wheel; public bool groundValid; }
    [Serializable] public sealed class OnlineToolState { public string id, dock, service, home; public Vector3 scale; }
    [Serializable] public sealed class OnlineToolDockState { public string id, tool; }
    [Serializable] public sealed class OnlineWheelServiceState
    {
        public string id, jack, rememberedJack, rememberedWrench, removedWheel;
        public bool capRemoved, reinstalling, removedWheelRested, cleanupRequired, fastenerBusy, tightening, frontRightFlat;
        public int securedBolts, activeBolt;
        public float fastenerProgress;
    }
    [Serializable] public sealed class OnlineJackState
    {
        public string id;
        public int phase;
        public float progress, motionTime;
        public Vector3 groundFoot;
        public Quaternion groundRotation;
    }
    [Serializable] public sealed class OnlineServiceSnapshot
    {
        public int version = 1;
        public List<OnlineBatteryState> batteryItems = new List<OnlineBatteryState>();
        public List<OnlineBatterySocketState> batterySockets = new List<OnlineBatterySocketState>();
        public List<OnlineChargerState> chargers = new List<OnlineChargerState>();
        public List<OnlineChargerPowerState> powers = new List<OnlineChargerPowerState>();
        public List<OnlineWheelState> wheels = new List<OnlineWheelState>();
        public List<OnlineWheelSocketState> wheelSockets = new List<OnlineWheelSocketState>();
        public List<OnlineToolState> tools = new List<OnlineToolState>();
        public List<OnlineToolDockState> toolDocks = new List<OnlineToolDockState>();
        public List<OnlineWheelServiceState> services = new List<OnlineWheelServiceState>();
        public List<OnlineJackState> jacks = new List<OnlineJackState>();
    }

    public enum OnlineServiceAction { BatterySocket, Charger, WheelService, WheelSocket, ToolDock, ChargerSwitch, DischargeBattery }
    [Serializable] public sealed class OnlineServiceCommand
    {
        public OnlineServiceAction action;
        public string target;
        public bool value;
    }

    public static class OnlineServiceState
    {
        static T Get<T>(Func<string, Object> resolve, string id) where T : Component
        {
            if (string.IsNullOrEmpty(id)) return null;
            Object value = resolve(id);
            if (value is T typed) return typed;
            if (value is GameObject go) return go.GetComponent<T>();
            if (value is Component component) return component.GetComponent<T>();
            return null;
        }
        static string Id(Func<Object, string> encode, Object value) => value ? encode(value) : string.Empty;
        static T[] All<T>() where T : Object => UnityEngine.Object.FindObjectsOfType<T>(true);

        /// <summary>Semantic snapshot at a low rate. Poses and held ownership use the separate pose/claim protocol.</summary>
        public static OnlineServiceSnapshot Capture(Func<Object, string> encode)
        {
            if (encode == null) throw new ArgumentNullException(nameof(encode));
            var state = new OnlineServiceSnapshot();
            foreach (var item in All<VehicleBatteryItem>()) state.batteryItems.Add(new OnlineBatteryState
            { id = Id(encode, item), socket = Id(encode, item.MountedSocket), charger = Id(encode, item.Charger), charge = item.ChargeNormalized, scale = item.transform.localScale });
            foreach (var socket in All<VehicleBatterySocket>()) state.batterySockets.Add(new OnlineBatterySocketState
            { id = Id(encode, socket), battery = Id(encode, socket.InstalledBattery) });
            foreach (var station in All<VehicleBatteryCharger>()) state.chargers.Add(new OnlineChargerState
            { id = Id(encode, station), battery = Id(encode, station.DockedBattery), powered = station.Powered });
            foreach (var power in All<VehicleBatteryChargerPower>()) state.powers.Add(new OnlineChargerPowerState
            { id = Id(encode, power), supply = power.SupplyAvailable, plugged = power.Plugged, switchedOn = power.SwitchOn });
            foreach (var item in All<VehicleWheelItem>()) state.wheels.Add(new OnlineWheelState
            { id = Id(encode, item), socket = Id(encode, item.MountedSocket), punctured = item.punctured, scale = item.transform.localScale });
            foreach (var socket in All<VehicleWheelSocket>()) state.wheelSockets.Add(new OnlineWheelSocketState
            { id = Id(encode, socket), wheel = Id(encode, socket.InstalledWheel), groundValid = socket.OnlineGroundPoseValid });
            foreach (var tool in All<VehicleWheelTool>()) state.tools.Add(new OnlineToolState
            { id = Id(encode, tool), dock = Id(encode, tool.MountedDock), service = Id(encode, tool.DeployedService), home = Id(encode, tool.HomeDock), scale = tool.transform.localScale });
            foreach (var dock in All<VehicleWheelToolDock>()) state.toolDocks.Add(new OnlineToolDockState
            { id = Id(encode, dock), tool = Id(encode, dock.InstalledTool) });
            foreach (var service in All<VehicleWheelService>())
            {
                var flat = service.vehicle ? service.vehicle.GetComponent<Peugeot504FlatTire>() : null;
                state.services.Add(new OnlineWheelServiceState
                { id = Id(encode, service), jack = Id(encode, service.JackTool), rememberedJack = Id(encode, service.OnlineServiceJack), rememberedWrench = Id(encode, service.OnlineServiceWrench), removedWheel = Id(encode, service.RemovedWheel),
                    capRemoved = service.CapRemoved, securedBolts = service.SecuredBoltMask, reinstalling = service.Reinstalling, removedWheelRested = service.RemovedWheelWasRested, cleanupRequired = service.CleanupRequired,
                    fastenerBusy = service.FastenerBusy, activeBolt = service.ActiveBoltIndex, fastenerProgress = service.ActiveBoltProgress, tightening = service.OnlineFastenerTightening, frontRightFlat = flat && flat.IsFrontRightFlat });
            }
            foreach (var jack in All<VehicleJackLift>()) state.jacks.Add(new OnlineJackState
            { id = Id(encode, jack), phase = (int)jack.Phase, progress = jack.Progress, motionTime = jack.MotionTimeNormalized, groundFoot = jack.GroundFoot, groundRotation = jack.GroundRotation });
            return state;
        }

        /// <summary>Trusted host snapshot only. Does not call gameplay interaction, hold, animation or notification APIs.</summary>
        public static void ApplyReplica(OnlineServiceSnapshot state, Func<string, Object> resolve)
        {
            if (state == null || state.version != 1 || resolve == null) return;
            if (state.batterySockets != null) foreach (var s in state.batterySockets)
                Get<VehicleBatterySocket>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleBatteryItem>(resolve, s.battery));
            if (state.chargers != null) foreach (var s in state.chargers)
                Get<VehicleBatteryCharger>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleBatteryItem>(resolve, s.battery), s.powered);
            if (state.batteryItems != null) foreach (var s in state.batteryItems)
                Get<VehicleBatteryItem>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleBatterySocket>(resolve, s.socket), Get<VehicleBatteryCharger>(resolve, s.charger), s.charge, s.scale);
            if (state.powers != null) foreach (var s in state.powers)
                Get<VehicleBatteryChargerPower>(resolve, s.id)?.ApplyOnlineReplica(s.supply, s.plugged, s.switchedOn);
            if (state.wheelSockets != null) foreach (var s in state.wheelSockets)
                Get<VehicleWheelSocket>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleWheelItem>(resolve, s.wheel), s.groundValid);
            if (state.wheels != null) foreach (var s in state.wheels)
                Get<VehicleWheelItem>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleWheelSocket>(resolve, s.socket), s.punctured, s.scale);
            if (state.toolDocks != null) foreach (var s in state.toolDocks)
                Get<VehicleWheelToolDock>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleWheelTool>(resolve, s.tool));
            if (state.tools != null) foreach (var s in state.tools)
                Get<VehicleWheelTool>(resolve, s.id)?.ApplyOnlineReplica(Get<VehicleWheelToolDock>(resolve, s.dock), Get<VehicleWheelService>(resolve, s.service), Get<VehicleWheelToolDock>(resolve, s.home), s.scale);
            if (state.services != null) foreach (var s in state.services)
            {
                var service = Get<VehicleWheelService>(resolve, s.id);
                if (!service) continue;
                service.ApplyOnlineReplica(Get<VehicleWheelTool>(resolve, s.jack), Get<VehicleWheelTool>(resolve, s.rememberedJack), Get<VehicleWheelTool>(resolve, s.rememberedWrench),
                    s.capRemoved, s.securedBolts, s.reinstalling, Get<VehicleWheelItem>(resolve, s.removedWheel), s.removedWheelRested, s.cleanupRequired, s.fastenerBusy, s.activeBolt, s.fastenerProgress, s.tightening);
                var flat = service.vehicle ? service.vehicle.GetComponent<Peugeot504FlatTire>() : null;
                if (flat && flat.IsFrontRightFlat != s.frontRightFlat) flat.SetFrontRightFlat(s.frontRightFlat);
            }
            if (state.jacks != null) foreach (var s in state.jacks)
            {
                if (s.phase < 0 || s.phase > (int)VehicleJackLift.LiftPhase.Returning) continue;
                Get<VehicleJackLift>(resolve, s.id)?.ApplyOnlineReplica((VehicleJackLift.LiftPhase)s.phase, s.progress, s.motionTime, s.groundFoot, s.groundRotation);
            }
        }

        /// <summary>Host-side execution after sender identity/sequence/rate validation. Each existing interaction revalidates target reach/LOS and prerequisites.</summary>
        public static bool Execute(OnlineServiceCommand command, Func<string, Object> resolve, PlayerObjectInteraction actor, Camera view)
        {
            if (command == null || resolve == null || !actor || !view || OnlineAuthority.IsClientReplica) return false;
            switch (command.action)
            {
                case OnlineServiceAction.BatterySocket:
                    var batterySocket = Get<VehicleBatterySocket>(resolve, command.target);
                    return batterySocket && batterySocket.TryInteract(view, actor);
                case OnlineServiceAction.Charger:
                    var charger = Get<VehicleBatteryCharger>(resolve, command.target);
                    return charger && charger.TryInteract(view, actor);
                case OnlineServiceAction.WheelService:
                    var service = Get<VehicleWheelService>(resolve, command.target);
                    return service && service.TryInteract(view, actor);
                case OnlineServiceAction.WheelSocket:
                    var socket = Get<VehicleWheelSocket>(resolve, command.target);
                    return socket && socket.TryInteract(view, actor, socket.vehicle ? socket.vehicle.GetComponent<BoxCollider>() : null);
                case OnlineServiceAction.ToolDock:
                    var dock = Get<VehicleWheelToolDock>(resolve, command.target);
                    return dock && dock.TryInteract(view, actor, dock.vehicle ? dock.vehicle.GetComponent<BoxCollider>() : null);
                case OnlineServiceAction.ChargerSwitch:
                    var power = Get<VehicleBatteryChargerPower>(resolve, command.target);
                    // Route through the full station aim validator; a remote cannot toggle by object ID alone.
                    return power && power.station && power.station.TryInteract(view, actor);
                // Discharge is intentionally not a client-authorized gameplay command.
                default: return false;
            }
        }
    }
}
