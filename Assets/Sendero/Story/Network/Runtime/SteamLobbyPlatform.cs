using System;using UnityEngine;
namespace HorrorGame.Online {
 // LAN integration adapter. The untouched original Steam platform source is preserved outside Assets.
 public sealed class SteamLobbyPlatform:MonoBehaviour {
  public OnlineSteamSettings settings=new OnlineSteamSettings();public event Action<ulong> LobbyHosted;public event Action<ulong,ulong> LobbyJoined;public event Action HostDeparted;public event Action<string> Failure;public event Action<bool> OverlayChanged;
  public bool Ready=>false;public ulong LobbyId=>0;public ulong LocalSteamId=>0;public string PersonaName=>Environment.UserName;public bool Busy=>false;public string Status=>"Steam no está integrado en esta revisión. Usá Crear partida IP o Unirse por IP.";
  public bool TryInitialize()=>false;public bool RetryInitialize()=>false;public void CreatePrivateLobby(){Failure?.Invoke(Status);}public void InviteFriends(){Failure?.Invoke(Status);}public void JoinLobby(ulong id){Failure?.Invoke(Status);}public void LeaveLobby(){}
 }
}
