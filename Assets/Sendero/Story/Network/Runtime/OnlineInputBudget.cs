using UnityEngine;
namespace HorrorGame.Online
{
    /// <summary>Bounded bursts absorb network jitter without granting distance per packet.</summary>
    public sealed class OnlineInputBudget
    {
        float packetTime,movementTime,packets=8,distance=.75f;
        public void Reset(float now){packetTime=movementTime=now;packets=8;distance=.75f;}
        public bool TakePacket(float now)
        {
            packets=Mathf.Min(8,packets+Mathf.Max(0,now-packetTime)*30);packetTime=now;
            if(packets<1)return false;packets-=1;return true;
        }
        public bool TakeMovement(float now,Vector3 from,Vector3 to,bool seated)
        {
            float elapsed=Mathf.Clamp(now-movementTime,0,1);
            distance=Mathf.Min(7.75f,distance+elapsed*7);movementTime=now;
            if(seated)return true;
            float travelled=new Vector2(to.x-from.x,to.z-from.z).magnitude;
            if(travelled>distance)return false;distance-=travelled;return true;
        }
    }
}
