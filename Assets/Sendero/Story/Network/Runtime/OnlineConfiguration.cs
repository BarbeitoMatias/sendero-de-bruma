using UnityEngine;
namespace HorrorGame.Online
{
    [CreateAssetMenu(menuName="KM66/Online configuration")]
    public sealed class OnlineConfiguration:ScriptableObject
    {
        public OnlineSteamSettings steam=new OnlineSteamSettings();
    }
}
