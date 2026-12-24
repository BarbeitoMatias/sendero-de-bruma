using UnityEngine;
using UnityEngine.InputSystem;
namespace HorrorGame.Online
{
    [DefaultExecutionOrder(1400)]
    public sealed class OnlineMenu:MonoBehaviour
    {
        public OnlineSession session;bool open;string address="127.0.0.1",lobby="";bool initialized,wasReady,ownsPause,previousPause;
        void Awake(){session=GetComponent<OnlineSession>();session.ReturnedToMenu+=reason=>{open=true;initialized=false;wasReady=false;};session.steam.Failure+=reason=>open=true;}
        void Update(){if(!initialized){initialized=true;open=!session.InSession;}
            if(session.ReadyToPlay&&!wasReady)Resume();wasReady=session.ReadyToPlay;
            if(!OnlineAuthority.AdminPanelOpen&&Keyboard.current!=null&&Keyboard.current.f9Key.wasPressedThisFrame){if(open)Resume();else open=true;}
            OnlineAuthority.MenuOpen=open;
            var player=OnlineAuthority.LocalPlayer?OnlineAuthority.LocalPlayer:UnityEngine.Object.FindObjectOfType<LakeFirstPerson>();
            if(player&&open)player.SetGameplayCursorLocked(false);
            var gm=GameManager.instance;if(gm){if(open&&!ownsPause){previousPause=gm.isPaused;ownsPause=true;}if(open)gm.isPaused=true;else if(ownsPause){gm.isPaused=previousPause;ownsPause=false;}}
        }
        public void CloseForStory(){Resume();}
        void Resume(){open=false;OnlineAuthority.MenuOpen=false;var p=OnlineAuthority.LocalPlayer?OnlineAuthority.LocalPlayer:UnityEngine.Object.FindObjectOfType<LakeFirstPerson>();if(p)p.SetGameplayCursorLocked(true);}
        void OnGUI(){if(!open){GUI.Label(new Rect(12,12,420,25),session.InSession?"Sendero de Bruma · online · F9 menú":"F9 · multijugador");return;}var r=new Rect((Screen.width-470)/2,(Screen.height-370)/2,470,370);GUILayout.BeginArea(r,GUI.skin.box);GUILayout.Label("Sendero de Bruma · Cooperativo por IP");GUILayout.Label(session.Status);GUILayout.Space(12);if(!session.InSession){GUILayout.Label("2 a 4 jugadores. Todos deben usar la misma versión.");address=GUILayout.TextField(address);if(GUILayout.Button("Crear partida IP / local",GUILayout.Height(34))){session.HostLocal();if(session.InSession)Resume();}if(GUILayout.Button("Unirse por IP",GUILayout.Height(34))){session.JoinLocal(address);if(session.InSession)Resume();}GUILayout.Space(8);if(GUILayout.Button("Jugar individual"))Resume();GUILayout.Label("Para otra PC necesitás una dirección accesible del anfitrión. Steam/invitaciones no están integrados en esta revisión.");}else{GUILayout.Label(session.PeerCount+" / 4 jugadores");if(GUILayout.Button("Volver al juego"))Resume();if(GUILayout.Button(Mirror.NetworkServer.active?"Terminar partida":"Abandonar partida"))session.Leave();}GUILayout.Label("F9 abre o cierra este menú.");GUILayout.EndArea();}
    }
    public static class OnlineBootstrap
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Start(){if(OnlineSession.Current)return;var p=UnityEngine.Object.FindObjectOfType<LakeFirstPerson>();if(!p)return;OnlineAuthority.LocalPlayer=p;var root=new GameObject("Sendero_Online");root.AddComponent<SteamLobbyPlatform>();root.AddComponent<OnlineSession>();root.AddComponent<OnlineMenu>();if(!Sendero.Story.SenderoStoryNetwork.Instance)root.AddComponent<Sendero.Story.SenderoStoryNetwork>();}
    }
}
