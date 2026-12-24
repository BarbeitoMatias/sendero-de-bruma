using System;using System.Collections.Generic;using System.Linq;using UnityEngine;using HorrorGame.Online;
namespace Sendero.Story {
 [Serializable]public sealed class StoryPeer {public int id;public Vector3 position;public Quaternion rotation=Quaternion.identity;public bool seated,ready;}
 [DefaultExecutionOrder(1350)]public sealed class SenderoStoryNetwork:MonoBehaviour {
  public static SenderoStoryNetwork Instance{get;private set;}OnlineSession session;OnlineSession bound;
  public bool IsAuthority=>!OnlineAuthority.IsClientReplica;
  public int LocalId=>session&&session.InSession?Mathf.Max(0,session.LocalPeer):0;
  public bool IsOnline=>session&&session.InSession;public bool Ready=>!IsOnline||session.ReadyToPlay;public string Status=>session?session.Status:"Sin conexión";
  public string LastSnapshot=>session?session.NarrativeSnapshot:"";
  public event Action<int,string,string,int> CommandReceived;public event Action<string> SnapshotReceived;public event Action<int> PeerDisconnected;
  readonly HashSet<int> known=new HashSet<int>();
  public List<StoryPeer> Peers {get {Bind();if(session&&session.InSession)return session.CaptureNarrativePeers().Select(p=>new StoryPeer{id=p.id,position=p.position,rotation=p.rotation,seated=p.seated,ready=p.ready}).ToList();var player=OnlineAuthority.LocalPlayer;return player?new List<StoryPeer>{new StoryPeer{id=0,position=player.transform.position,rotation=player.transform.rotation,seated=player.GetComponent<SenderoVehiclePlayerBridge>()?.occupants?.LocalPlayerSeated??false,ready=true}}:new List<StoryPeer>();}}
  void Awake(){if(Instance&&Instance!=this){Destroy(this);return;}Instance=this;Bind();}
  void Bind(){session=OnlineSession.Current;if(session==bound)return;if(bound){bound.NarrativeCommandReceived-=ReceivedCommand;bound.NarrativeSnapshotReceived-=ReceivedSnapshot;}bound=session;if(bound){bound.NarrativeCommandReceived+=ReceivedCommand;bound.NarrativeSnapshotReceived+=ReceivedSnapshot;}}
  void Update(){Bind();var current=new HashSet<int>(Peers.Select(p=>p.id));foreach(int id in known.ToArray())if(!current.Contains(id)){known.Remove(id);PeerDisconnected?.Invoke(id);}foreach(int id in current)known.Add(id);}
  void ReceivedCommand(int id,string action,string target,int value)=>CommandReceived?.Invoke(id,action,target,value);
  void ReceivedSnapshot(string json)=>SnapshotReceived?.Invoke(json);
  public void SendCommand(string action,string target,int value){Bind();if(string.IsNullOrWhiteSpace(action)||action.Length>64||(target??"").Length>128)return;if(session&&session.InSession)session.SendNarrativeCommand(action,target??"",value);else CommandReceived?.Invoke(0,action,target??"",value);}
  public void BroadcastSnapshot(string json){Bind();if(IsAuthority&&session&&session.InSession)session.BroadcastNarrative(json);}
  public void Host(){Bind();session?.HostLocal();}public void Join(string address){Bind();session?.JoinLocal(address);}public void Leave(){Bind();session?.Leave();}
  void OnDestroy(){if(bound){bound.NarrativeCommandReceived-=ReceivedCommand;bound.NarrativeSnapshotReceived-=ReceivedSnapshot;}if(Instance==this)Instance=null;}
 }
}
