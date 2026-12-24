using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;
namespace HorrorGame.Online
{
    // Offline remains the default. Only a live session can assume authority.
    public static class OnlineAuthority
    {
        public static bool IsOnline { get; internal set; }
        public static bool IsHost { get; internal set; }
        public static bool IsClientReplica => IsOnline && !IsHost;
        public static bool MenuOpen { get; internal set; }
        public static bool OverlayOpen { get; internal set; }
        public static bool AdminPanelOpen { get; internal set; }
        public static int AdminInputReleaseFrame { get; internal set; } = -1;
        public static bool InputBlocked => MenuOpen || OverlayOpen || AdminPanelOpen || AdminInputReleaseFrame == Time.frameCount;
        public static LakeFirstPerson LocalPlayer { get; internal set; }
        public static Func<PlayerObjectInteraction,bool> RemoteActor;
        public static Func<PlayerObjectInteraction,Key,bool> RemoteHeld;
        public static Func<bool> InteractionSender;
        public static Func<int,bool> VehicleActionSender;
        public static bool IsRemoteActor(PlayerObjectInteraction actor) => actor && RemoteActor != null && RemoteActor(actor);
        public static bool ReadActionHeld(PlayerObjectInteraction actor, Key key) => IsRemoteActor(actor) ? RemoteHeld != null && RemoteHeld(actor,key) : !InputBlocked && Keyboard.current != null && Keyboard.current[key].isPressed;
        public static bool TrySendInteraction() => IsClientReplica && InteractionSender != null && InteractionSender();
        public static bool TrySendVehicleAction(int action) => IsClientReplica && VehicleActionSender != null && VehicleActionSender(action);
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]
        static void Initialize(){Reset();LocalPlayer=null;}
        public static void Reset() { IsOnline=false; IsHost=false; MenuOpen=false; OverlayOpen=false; AdminPanelOpen=false; AdminInputReleaseFrame=-1; RemoteActor=null; RemoteHeld=null; InteractionSender=null; VehicleActionSender=null; }
    }
}


