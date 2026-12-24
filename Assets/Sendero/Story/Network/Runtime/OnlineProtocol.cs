using Mirror;
using UnityEngine;
namespace HorrorGame.Online
{
    public struct OnlineHello : NetworkMessage { public int protocol; public string game,build,manifest,name; public ulong steamId; }
    public struct OnlineWelcome : NetworkMessage { public int peer; public Vector3 spawn; public string reason; }
    public struct OnlineReady : NetworkMessage { public bool ready; }
    public struct OnlinePeerLeft : NetworkMessage { public int peer; }
    public struct OnlineEnd : NetworkMessage { public string reason; }
    public struct OnlineInput : NetworkMessage
    {
        public uint sequence; public Vector3 position; public Quaternion rotation;
        public Vector3 eye; public Quaternion look; public Vector3 velocity;
        public byte[] pose;
        public byte flags; public float steer,throttle,brake,clutch;
        public Vector3 visualPosition,visualScale,seatPosition,playerScale;
        public Quaternion visualRotation,seatRotation;
    }
    public struct OnlineAvatar : NetworkMessage { public int peer; public OnlineInput pose; public bool seated; public string vehicle; }
    public struct OnlineInteract : NetworkMessage { public uint sequence; public byte kind; public byte action; public int index; public float value; }
    public struct OnlineHeld : NetworkMessage { public uint entity; }
    public struct OnlineSeat : NetworkMessage { public string vehicle; public int seat; }
    public struct OnlinePose : NetworkMessage { public uint tick; public OnlineEntityPose[] poses; }
    [System.Serializable] public struct OnlineEntityPose
    {
        public uint id,parent; public Vector3 position,scale; public Quaternion rotation; public byte flags;
    }
    public struct OnlineSemantic : NetworkMessage { public uint version; public ushort index,count; public byte[] data; }
    public struct OnlineCorrection : NetworkMessage { public Vector3 position;public Quaternion rotation; }
    public struct OnlineHoldCue : NetworkMessage { public float seconds; }
    public struct OnlineActionNotice : NetworkMessage { public string text; }
}





namespace HorrorGame.Online {public struct SenderoNarrativeCommand:Mirror.NetworkMessage {public uint sequence;public string action,target;public int value;}[System.Serializable]public sealed class OnlinePeerInfo {public int id;public UnityEngine.Vector3 position;public UnityEngine.Quaternion rotation;public bool seated,ready;}}
