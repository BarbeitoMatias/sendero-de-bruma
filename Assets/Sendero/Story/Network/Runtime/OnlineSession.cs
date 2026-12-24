using System;
using System.Linq;
using System.Text;
using System.Collections.Generic;
using Mirror;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.InputSystem;
using HorrorGame.Vehicles;
using Object=UnityEngine.Object;
namespace HorrorGame.Online
{
    [DefaultExecutionOrder(1300)]
    public sealed class OnlineSession:NetworkManager
    {
        public static OnlineSession Current {get;private set;}
        public SteamLobbyPlatform steam;
        public string Status {get;private set;}="Sin conexión";
        public int LocalPeer {get;private set;}=-1;
        public bool InSession=>OnlineAuthority.IsOnline;
        public bool UseSteam {get;private set;}
        public bool ReadyToPlay {get;private set;}
        public int PeerCount=>NetworkServer.active?peers.Values.Count(p=>p.accepted):avatars.Count+1;
        [NonSerialized] public OnlineWorldRegistry world=new OnlineWorldRegistry();
        OnlineLights lights;
        public OnlineStoryState Story {get;private set;}
        OnlineClaimViews claimViews=new OnlineClaimViews();
        public event Action<string> ReturnedToMenu;
        readonly Dictionary<int,Peer> peers=new Dictionary<int,Peer>();
        readonly Dictionary<int,OnlineAvatarView> avatars=new Dictionary<int,OnlineAvatarView>();
        readonly Dictionary<int,uint> avatarSequences=new Dictionary<int,uint>();
        readonly HashSet<int> departedPeers=new HashSet<int>();
        readonly Dictionary<string,OnlineVehicleState> vehicles=new Dictionary<string,OnlineVehicleState>();
        readonly Quaternion[] bones=new Quaternion[OnlineAvatarView.BoneCount];readonly Vector3[] bonePositions=new Vector3[OnlineAvatarView.BoneCount];
        readonly Dictionary<uint,Fragment> fragments=new Dictionary<uint,Fragment>();
        int lastInteractionFrame=-1;float holdStarted,holdSeconds;float nextInput,nextState,nextWorld,nextKeyframe;uint inputSequence,actionSequence,stateVersion,poseTick,lastState;
        bool ending,quitting,applyingAuthoritativeHeld;float hostStarted;uint wantedHeldId;
        uint narrativeSequence;string narrativeSnapshot="",receivedNarrative="";OnlinePeerInfo[] receivedRoster=Array.Empty<OnlinePeerInfo>();
        public string NarrativeSnapshot=>NetworkServer.active?narrativeSnapshot:receivedNarrative;
        public event Action<int,string,string,int> NarrativeCommandReceived;public event Action<string> NarrativeSnapshotReceived;
        OnlineSeat? pendingSeat;float seatRequestedAt;
        [Serializable] sealed class State {public OnlineServiceSnapshot service;public OnlineVehicleSnapshot[] vehicles;public OnlineEntityPose[] poses;public uint poseTick;public int wind;public float windIntensity;public float airborneDust=1f;public OnlineDynamicLight[] lights;public OnlineLightInventory[] lightInventory;public OnlineClaimState[] claims;public OnlineStoryFlag[] story;public OnlineHingeState[] hinges;public string senderoStory;public OnlinePeerInfo[] senderoPeers;}
        sealed class Fragment {public byte[][] parts;public float started;}
        sealed class Peer
        {
            public NetworkConnectionToClient connection;public OnlineAvatarView avatar;public LakeFirstPerson motor;public PlayerObjectInteraction actor;public Camera view;
            public OnlineInput input;public uint sequence,action;public float received,lastAction,joined,nextCorrection;public bool accepted,ready,winding,rejecting;public string vehicle;public int seat=-1;public uint held;
            public uint narrativeSequence;public float nextNarrative;public OnlineInputBudget budget=new OnlineInputBudget();
        }
        public override void Awake()
        {
            if(Current&&Current!=this){Destroy(gameObject);return;}Current=this;SceneManager.sceneLoaded+=SceneLoaded;autoCreatePlayer=false;dontDestroyOnLoad=true;maxConnections=8;runInBackground=true;onlineScene="";offlineScene="";
            var initialTransport=GetComponent<TelepathyTransport>();if(!initialTransport)initialTransport=gameObject.AddComponent<TelepathyTransport>();transport=initialTransport;Transport.active=transport;
            base.Awake();if(!steam)steam=GetComponent<SteamLobbyPlatform>();if(!steam)steam=gameObject.AddComponent<SteamLobbyPlatform>();
            var config=Resources.Load<OnlineConfiguration>("KM66Online");if(config)steam.settings=JsonUtility.FromJson<OnlineSteamSettings>(JsonUtility.ToJson(config.steam));
            steam.settings.gameKey="sendero-bruma-historia";var narrative=Sendero.Story.StoryDirector.Instance?.script;if(narrative){using(var hash=System.Security.Cryptography.SHA256.Create())steam.settings.buildTag="shorter-sign-12-"+BitConverter.ToString(hash.ComputeHash(Encoding.UTF8.GetBytes(narrative.text))).Replace("-","").Substring(0,16);}
            steam.LobbyHosted+=id=>Begin(true,true,"");steam.LobbyJoined+=(id,host)=>Begin(false,true,host.ToString());steam.Failure+=reason=>Status=reason;steam.HostDeparted+=()=>Leave("El anfitrión abandonó la partida.");
            steam.OverlayChanged+=active=>{OnlineAuthority.OverlayOpen=active;};
        }
        public override void Start(){base.Start();steam.TryInitialize();string[] args=Environment.GetCommandLineArgs();for(int i=0;i<args.Length;i++){if(args[i]=="-km66-host")HostLocal();if(args[i]=="-km66-join"&&i+1<args.Length)JoinLocal(args[++i]);}}
        public void HostSteam(){if(InSession)return;if(steam.RetryInitialize())steam.CreatePrivateLobby();else Status=steam.Status;}
        public void InviteFriends(){if(UseSteam&&NetworkServer.active)steam.InviteFriends();}
        public void HostLocal(){Begin(true,false,"");}
        public void JoinLocal(string address){Begin(false,false,string.IsNullOrWhiteSpace(address)?"127.0.0.1":address);}
        void Begin(bool host,bool steamMode,string address)
        {
            if(InSession||NetworkServer.active||NetworkClient.active)return;
            if(!steamMode&&steam.Busy){Status="Esperá a que termine la operación de Steam.";return;}
            ending=false;
            try
            {
                UseSteam=steamMode;OnlineAuthority.LocalPlayer=UnityEngine.Object.FindObjectOfType<LakeFirstPerson>();if(!OnlineAuthority.LocalPlayer)throw new InvalidOperationException("No se encontró el jugador local.");
                inputSequence=actionSequence=stateVersion=poseTick=lastState=0;wantedHeldId=0;holdSeconds=0;nextInput=nextState=nextWorld=nextKeyframe=0;avatarSequences.Clear();departedPeers.Clear();fragments.Clear();world.Bind(!host);vehicles.Clear();foreach(var car in UnityEngine.Object.FindObjectsOfType<Peugeot504OccupantSystem>()){var bridge=car.GetComponent<OnlineVehicleState>();if(!bridge)bridge=car.gameObject.AddComponent<OnlineVehicleState>();bridge.Bind();car.GetComponent<VehicleBlowoutSequence>()?.ResetReplicaPresentation();vehicles[world.Encode(car)]=bridge;}
                OnlineAuthority.RemoteActor=actor=>peers.Values.Any(p=>p.actor==actor&&p.connection.connectionId!=0);
                OnlineAuthority.RemoteHeld=(actor,key)=>peers.Values.Any(p=>p.actor==actor&&Time.unscaledTime-p.received<1f&&(p.input.flags&(key==Key.E?1:0))!=0);
                OnlineAuthority.InteractionSender=()=>SendInteraction(0,0,0,0);
                OnlineAuthority.VehicleActionSender=action=>SendInteraction(1,(byte)action,0,0);
                OnlineAuthority.IsOnline=true;OnlineAuthority.IsHost=host;ReadyToPlay=host;lights=gameObject.AddComponent<OnlineLights>();lights.Bind(this);Story=gameObject.AddComponent<OnlineStoryState>();
                if(steamMode)throw new InvalidOperationException("Steam no está integrado; usá partida por IP.");
                else{var t=GetComponent<TelepathyTransport>();if(!t)t=gameObject.AddComponent<TelepathyTransport>();t.enabled=true;transport=t;}
                Transport.active=transport;ending=false;hostStarted=Time.unscaledTime;Status=host?"Creando partida…":"Conectando…";if(host)StartHost();else{networkAddress=address;StartClient();}
            }
            catch(Exception e){Leave("No se pudo iniciar: "+e.Message);Debug.LogException(e);}
        }
        public override void OnStartServer()
        {
            NetworkServer.RegisterHandler<OnlineHello>(ReceiveHello);NetworkServer.RegisterHandler<OnlineReady>((c,m)=>{if(peers.TryGetValue(c.connectionId,out var p)&&p.accepted)p.ready=m.ready;});
            NetworkServer.RegisterHandler<SenderoNarrativeCommand>(ReceiveNarrative);NetworkServer.RegisterHandler<OnlineInput>(ReceiveInput);NetworkServer.RegisterHandler<OnlineInteract>(ReceiveInteraction);
        }
        public override void OnStartClient()
        {
            NetworkClient.RegisterHandler<OnlineCorrection>(m=>{if(NetworkServer.active)return;var p=OnlineAuthority.LocalPlayer;var cc=p.GetComponent<CharacterController>();bool enabled=cc.enabled;cc.enabled=false;p.transform.SetPositionAndRotation(m.position,m.rotation);cc.enabled=enabled;});NetworkClient.RegisterHandler<OnlineWelcome>(Welcome);NetworkClient.RegisterHandler<OnlineAvatar>(ReceiveAvatar);NetworkClient.RegisterHandler<OnlinePeerLeft>(m=>RemoveAvatar(m.peer));
            NetworkClient.RegisterHandler<OnlineEnd>(m=>Leave(m.reason));NetworkClient.RegisterHandler<OnlinePose>(m=>{if(!NetworkServer.active)world.Accept(m.poses,m.tick);});
            NetworkClient.RegisterHandler<OnlineSemantic>(ReceiveSemantic);NetworkClient.RegisterHandler<OnlineHeld>(m=>wantedHeldId=m.entity);NetworkClient.RegisterHandler<OnlineSeat>(ReceiveSeat);NetworkClient.RegisterHandler<OnlineHoldCue>(m=>{holdStarted=Time.unscaledTime;holdSeconds=Mathf.Clamp(m.seconds,.1f,3);});NetworkClient.RegisterHandler<OnlineActionNotice>(m=>Status=m.text);
        }
        public override void OnServerAddPlayer(NetworkConnectionToClient connection) { Reject(connection,"Solicitud de jugador incompatible."); }
        public override void OnServerConnect(NetworkConnectionToClient connection)
        {
            peers[connection.connectionId]=new Peer{connection=connection,joined=Time.unscaledTime};
        }
        public override void OnClientConnect()
        {
            base.OnClientConnect();NetworkClient.Send(new OnlineHello{protocol=steam.settings.protocolVersion,game=steam.settings.gameKey,build=steam.settings.buildTag,manifest=world.Manifest,name=UseSteam?steam.PersonaName:Environment.UserName,steamId=UseSteam?steam.LocalSteamId:0});
        }
        void Reject(NetworkConnectionToClient c,string reason)
        {
            if(peers.TryGetValue(c.connectionId,out var p)){if(p.rejecting)return;p.rejecting=true;}
            c.Send(new OnlineEnd{reason=reason});StartCoroutine(DisconnectRejected(c));
        }
        System.Collections.IEnumerator DisconnectRejected(NetworkConnectionToClient connection)
        {
            // Mirror batches Send; disconnecting in the same frame can discard the reason.
            yield return new WaitForSecondsRealtime(.2f);
            if(NetworkServer.active&&NetworkServer.connections.TryGetValue(connection.connectionId,out var current)&&ReferenceEquals(current,connection))connection.Disconnect();
        }
        void ReceiveHello(NetworkConnectionToClient c,OnlineHello m)
        {
            if(!Sendero.Story.StoryDirector.MayJoin){Reject(c,"La historia ya empezó. Esperá a una nueva partida.");return;}
            if(!peers.TryGetValue(c.connectionId,out var p)||p.accepted||p.rejecting)return;
            if(m.protocol!=steam.settings.protocolVersion||m.game!=steam.settings.gameKey||m.build!=steam.settings.buildTag||m.manifest!=world.Manifest){Reject(c,"Versión o escena incompatible.");return;}
            if(peers.Values.Count(x=>x.accepted)>=4){Reject(c,"La partida está llena (4 jugadores).");return;}
            
            p.accepted=true;if(lights)lights.inventory[c.connectionId]=true;p.received=Time.unscaledTime;p.budget.Reset(p.received);
            Vector3 spawn=OnlineAuthority.LocalPlayer.transform.position+new Vector3((c.connectionId%3)*.75f,0,1.2f);
            if(c.connectionId!=0)CreateActor(p,c.connectionId,spawn);else p.input.position=OnlineAuthority.LocalPlayer.transform.position;
            c.Send(new OnlineWelcome{peer=c.connectionId,spawn=spawn,reason="Conectado"});SendState(c,true);Status="Partida privada · "+peers.Values.Count(x=>x.accepted)+"/4";
        }
        void Welcome(OnlineWelcome m)
        {
            LocalPeer=m.peer;if(!NetworkServer.active){var p=OnlineAuthority.LocalPlayer;var cc=p.GetComponent<CharacterController>();cc.enabled=false;p.transform.position=m.spawn;cc.enabled=true;}Status=NetworkServer.active?"Partida privada · anfitrión":"Sincronizando mundo…";if(NetworkServer.active)NetworkClient.Send(new OnlineReady{ready=true});
        }
        void CreateActor(Peer p,int id,Vector3 spawn)
        {
            p.avatar=OnlineAvatarView.Create(OnlineAuthority.LocalPlayer,id);if(!p.avatar)throw new InvalidOperationException("El cuerpo del jugador no tiene un modelo para copiar al remoto.");avatars[id]=p.avatar;var go=p.avatar.gameObject;
            go.SetActive(false);var eye=new GameObject("RemoteAuthorityEye");eye.transform.SetParent(go.transform,false);p.view=eye.AddComponent<Camera>();p.view.enabled=false;p.view.transform.localPosition=new Vector3(0,1.6f,0);
            var cc=go.AddComponent<CharacterController>();cc.height=1.78f;cc.radius=.24f;cc.center=new Vector3(0,.89f,0);cc.enabled=false;
            p.motor=go.AddComponent<LakeFirstPerson>();p.motor.eyes=p.view;p.motor.usePrototypeMovementBounds=false;
            p.actor=go.AddComponent<PlayerObjectInteraction>();p.actor.view=p.view;go.transform.position=spawn;go.SetActive(true);p.avatar.CollisionCapsule.enabled=true;p.input.position=spawn;p.input.rotation=Quaternion.identity;
        }
        bool ValidatePose(Peer p,OnlineInput m)
        {
            if(!OnlinePoseCodec.Finite(m.playerScale)||m.playerScale.sqrMagnitude<.000001f||m.playerScale.sqrMagnitude>100)return false;
            if(!OnlinePoseCodec.Finite(m.steer)||!OnlinePoseCodec.Finite(m.throttle)||!OnlinePoseCodec.Finite(m.brake)||!OnlinePoseCodec.Finite(m.clutch))return false;
            if(!OnlinePoseCodec.Finite(m.visualPosition)||m.visualPosition.sqrMagnitude>9||!OnlinePoseCodec.Finite(m.visualRotation)||!OnlinePoseCodec.Finite(m.visualScale)||m.visualScale.sqrMagnitude>100||m.visualScale.sqrMagnitude<.000001f||!OnlinePoseCodec.Finite(m.seatPosition)||!OnlinePoseCodec.Finite(m.seatRotation))return false;
            if(p.seat>=0&&vehicles.TryGetValue(p.vehicle??"",out var seatedCar)&&Vector3.Distance(m.seatPosition,seatedCar.transform.InverseTransformPoint(seatedCar.occupants.SeatTargetForQA(p.seat).position))>.8f)return false;
            if(m.sequence<=p.sequence||!OnlinePoseCodec.Finite(m.position)||!OnlinePoseCodec.Finite(m.rotation)||!OnlinePoseCodec.Finite(m.eye)||!OnlinePoseCodec.Finite(m.look)||!OnlinePoseCodec.Finite(m.velocity)||!OnlinePoseCodec.Unpack(m.pose,bones,bonePositions))return false;
            float dt=Mathf.Clamp(Time.unscaledTime-p.received,.01f,1f);if(p.connection.connectionId!=0&&p.seat<0&&Vector3.Distance(m.position,p.input.position)>7*dt+.55f){if(Time.unscaledTime>=p.nextCorrection){p.nextCorrection=Time.unscaledTime+.4f;p.connection.Send(new OnlineCorrection{position=p.input.position,rotation=p.input.rotation});}return false;}
            if(Vector3.Distance(m.eye,m.position)>2.2f)return false;
            if(p.connection.connectionId!=0&&!p.budget.TakeMovement(Time.unscaledTime,p.input.position,m.position,p.seat>=0))return false;return true;
        }
        void ReceiveInput(NetworkConnectionToClient c,OnlineInput m)
        {
            if(!peers.TryGetValue(c.connectionId,out var p)||!p.accepted||!p.budget.TakePacket(Time.unscaledTime)||!ValidatePose(p,m))return;
            m.steer=Mathf.Clamp(m.steer,-1,1);m.throttle=Mathf.Clamp(m.throttle,-1,1);m.brake=Mathf.Clamp01(m.brake);m.clutch=Mathf.Clamp01(m.clutch);
            p.input=m;p.sequence=m.sequence;p.received=Time.unscaledTime;
            if(c.connectionId!=0){if(p.seat<0)p.motor.transform.SetPositionAndRotation(m.position,m.rotation);else SenderoNetCompat.SetLocalPose(p.motor.transform,m.seatPosition,m.seatRotation);p.motor.transform.localScale=m.playerScale;p.motor.ApplyOnlineProxyVelocity(Vector3.ClampMagnitude(m.velocity,7),(m.flags&16)!=0,m.eye.y-m.position.y<1.25f,(m.flags&128)!=0);p.view.transform.SetPositionAndRotation(p.seat>=0?p.motor.transform.position+p.motor.transform.rotation*(Quaternion.Inverse(m.rotation)*(m.eye-m.position)):m.eye,p.seat>=0?p.motor.transform.rotation*Quaternion.Inverse(m.rotation)*m.look:m.look);p.avatar.ApplyRoot(m.visualPosition,m.visualRotation,m.visualScale);p.avatar.Apply(p.motor.transform.position,p.motor.transform.rotation,bones,bonePositions,(m.flags&2)!=0);p.avatar.SetEquipmentVisible((m.flags&32)!=0);p.avatar.ApplyLook(m.look);}
            if(p.seat==0&&vehicles.TryGetValue(p.vehicle??"",out var car))car.vehicle.SetOnlineDriverInput(m.steer,m.throttle,m.brake,m.clutch,(m.flags&4)!=0,(m.flags&8)!=0);
            bool seated=c.connectionId==0?vehicles.Values.Any(v=>v.occupants.LocalPlayerSeated):p.seat>=0;
            if(p.avatar)p.avatar.CollisionCapsule.enabled=!seated;
            string seatedVehicle=c.connectionId==0?vehicles.Where(v=>v.Value.occupants.LocalPlayerSeated).Select(v=>v.Key).FirstOrDefault():p.vehicle;
            foreach(var other in peers.Values)if(other.accepted&&other.connection!=c)other.connection.Send(new OnlineAvatar{peer=c.connectionId,pose=m,seated=seated,vehicle=seatedVehicle},Channels.Unreliable);
        }
        void ReceiveAvatar(OnlineAvatar message)
        {
            if(NetworkServer.active||message.peer==LocalPeer||departedPeers.Contains(message.peer)
                ||avatarSequences.TryGetValue(message.peer,out var previous)&&message.pose.sequence<=previous
                ||!OnlinePoseCodec.Unpack(message.pose.pose,bones,bonePositions))return;
            avatarSequences[message.peer]=message.pose.sequence;
            if(!avatars.TryGetValue(message.peer,out var view)){view=OnlineAvatarView.Create(OnlineAuthority.LocalPlayer,message.peer);avatars[message.peer]=view;view.CollisionCapsule.enabled=true;}
            view.CollisionCapsule.enabled=!message.seated;
            Transform parent=message.seated&&vehicles.TryGetValue(message.vehicle??"",out var car)?car.transform:null;
            if(view.transform.parent!=parent)view.transform.SetParent(parent,true);view.transform.localScale=message.pose.playerScale;
            var position=parent?parent.TransformPoint(message.pose.seatPosition):message.pose.position;
            var rotation=parent?parent.rotation*message.pose.seatRotation:message.pose.rotation;
            view.ApplyRoot(message.pose.visualPosition,message.pose.visualRotation,message.pose.visualScale);
            view.Apply(position,rotation,bones,bonePositions,(message.pose.flags&2)!=0);view.ApplyLook(message.pose.look);view.SetEquipmentVisible((message.pose.flags&32)!=0&&(!lights.inventory.TryGetValue(message.peer,out bool hasLight)||hasLight));
        }
        static SenderoScratchFlashlight SenderoLampOf(LakeFirstPerson p)=>UnityEngine.Object.FindObjectsOfType<SenderoScratchFlashlight>(true).FirstOrDefault(l=>l.bridge&&l.bridge.vehiclePlayer==p);
        public bool SendInteraction(byte kind,byte action,int index,float value)
        {
            if(kind==0&&lastInteractionFrame==Time.frameCount)return true;if(kind==0){lastInteractionFrame=Time.frameCount;if(PreviewLocalInteraction())return true;}
            if(!NetworkClient.isConnected||!ReadyToPlay)return true;NetworkClient.Send(new OnlineInteract{sequence=++actionSequence,kind=kind,action=action,index=index,value=value});return true;
        }
        bool PreviewLocalInteraction()
        {
            if(!OnlineAuthority.IsClientReplica)return false;var player=OnlineAuthority.LocalPlayer;if(!player)return false;
            foreach(var bridge in vehicles.Values){var o=bridge.occupants;if(o.LocalSeatIndex<0)continue;var view=player.eyes;
                if(o.manualWindows&&o.manualWindows.TryInteract(view,player.transform))return false;
                if(o.dashboardControls&&o.dashboardControls.IsAimed(view,player.transform,out var button)
                    &&button.kind==Peugeot504DashboardButtonKind.Engine){o.dashboardControls.RequestOnlineIgnitionGesture();return true;}
                if(o.dashboardControls&&o.dashboardControls.TryInteract(view,player.transform))return false;
                if(o.stereo&&o.stereo.TryInteract(view,player.transform))return false;
                // The original seated gesture sends the authoritative request at
                // hand contact, rather than swinging the panel before reaching it.
                if(o.TryGetOnlineTarget(view,player,o.LocalSeatIndex,out var target)&&target
                    &&target.kind==Peugeot504RayInteractableKind.Door&&target.seatIndex==o.LocalSeatIndex)
                {Peugeot504OpeningGesture.TryToggle(o,o.DoorForQA(o.LocalSeatIndex));return true;}
                if(o.sunVisors)o.sunVisors.TryInteract(view,player.transform);
            }
            return false;
        }
        public bool RequestDoor(Peugeot504DoorController door,bool open)
        {
            var owner=door.GetComponentInParent<Peugeot504OccupantSystem>();
            if(!owner||owner.LocalSeatIndex<0||owner.DoorForQA(owner.LocalSeatIndex)!=door)return false;
            return SendInteraction(3,0,owner.LocalSeatIndex,open?1:0);
        }
        void ReceiveInteraction(NetworkConnectionToClient c,OnlineInteract m)
        {
            if(!peers.TryGetValue(c.connectionId,out var p)||!p.accepted||!p.ready||!OnlinePoseCodec.Finite(m.value)||m.sequence<=p.action||Time.unscaledTime-p.lastAction<.08f)return;p.action=m.sequence;p.lastAction=Time.unscaledTime;if(c.connectionId==0)return;
            if(Time.unscaledTime-p.received>1f)return;
            if(m.kind==2){if(p.seat<0&&!p.actor.HeldObject)lights.Drop(c.connectionId,p.avatar.GripAnchor,p.view.transform.forward);return;}
            if(m.kind==1){if(p.seat>=0){if(vehicles.TryGetValue(p.vehicle??"",out var bridge))bridge.ServerExecute((OnlineVehicleAction)m.action,m.index,m.value,p.actor,p.view,p.seat);}else foreach(var bridge in vehicles.Values)if(bridge.ServerExecute((OnlineVehicleAction)m.action,m.index,m.value,p.actor,p.view,-1))break;return;}
            if(m.kind==3){if(p.seat>=0&&m.index==p.seat&&vehicles.TryGetValue(p.vehicle??"",out var bridge))bridge.occupants.DoorForQA(p.seat)?.SetOpen(m.value>.5f);return;}
            if(m.kind==4){if(p.seat>=0&&m.index==p.seat&&vehicles.TryGetValue(p.vehicle??"",out var bridge)){if(p.seat==0)bridge.vehicle.StopOnlineDriverInput();bridge.occupants.ExitCharacter(p.actor.transform);p.seat=-1;p.vehicle=null;p.input.position=p.actor.transform.position;p.connection.Send(new OnlineSeat{vehicle=world.Encode(bridge.occupants),seat=-1});}return;}
            if(m.kind!=0)return;
            ExecuteContext(p);SendState(null,false);
        }
        void ExecuteContext(Peer p)
        {
            var view=p.view;var actor=p.actor;
            if(p.seat<0&&VehicleBatteryCharger.TryGetAimedContext(view,actor,out var charger,out _)){bool placing=actor.HeldObject;charger.TryInteract(view,actor);if(charger.simple&&charger.simple.IsBusy)p.connection.Send(new OnlineHoldCue{seconds=placing?charger.simple.holdSeconds:charger.simple.retrieveSeconds});return;}
            foreach(var bridge in vehicles.Values)
            {
                var o=bridge.occupants;
                if(p.seat>=0&&p.vehicle!=world.Encode(o))continue;
                if(p.seat<0&&o.wheelService&&o.wheelService.TryInteract(view,actor))return;
                if(p.seat<0&&o.batterySocket&&o.batterySocket.TryInteract(view,actor))return;
                if(p.seat>=0&&p.vehicle==world.Encode(o))
                {
                    if(o.manualWindows&&o.manualWindows.TryOnlineWind(view,actor.transform,p.seat,true,Time.deltaTime)){p.winding=true;return;}
                    var door=o.DoorForQA(p.seat);if(Sendero.Story.StoryDirector.MayLeaveVehicle(p.connection.connectionId)&&door&&door.CanEnter&&o.TryGetOnlineExit(view,p.motor,p.seat)){if(p.seat==0)bridge.vehicle.StopOnlineDriverInput();o.ExitCharacter(actor.transform);p.seat=-1;p.vehicle=null;p.input.position=actor.transform.position;p.nextCorrection=Time.unscaledTime+1f;p.connection.Send(new OnlineSeat{vehicle=world.Encode(o),seat=-1});return;}
                }
                if(p.seat>=0&&p.vehicle==world.Encode(o))
                {
                    var dashboard=o.dashboardControls;
                    if(dashboard&&p.seat==0&&dashboard.buttons!=null)foreach(var button in dashboard.buttons)
                        if(button&&AimPart(view,actor,button.GetComponentsInChildren<Collider>(),1.4f,o.transform)){if(button.kind==Peugeot504DashboardButtonKind.Engine)dashboard.RequestOnlineIgnition();else dashboard.SetHeadlights(!dashboard.HeadlightsOn);return;}
                    if(o.stereo&&o.stereo.TryGetAimedOnlineControl(view,actor.transform,p.seat,out var stereoControl))
                    {o.stereo.ActivateOnline(stereoControl.kind);o.stereo.AnimateOnlineControl(stereoControl.kind);return;}
                    if(p.seat<2&&o.sunVisors&&o.sunVisors.panels!=null)for(int n=0;n<o.sunVisors.panels.Length;n++)
                    {var panel=o.sunVisors.panels[n];if(n==p.seat&&panel!=null&&AimPart(view,actor,new[]{panel.target},1.4f,o.transform)){o.sunVisors.ApplyOnlinePanel(n,!panel.lowered,panel.lowered?0:1);return;}}
                    if(p.seat==0&&o.horn&&AimPart(view,actor,new[]{o.horn.padTarget},1.4f,o.transform)){o.horn.PlayOnlineHorn();return;}
                }
                if(o.TryGetOnlineTarget(view,p.motor,p.seat,out var target))
                {
                    if(target&&target.owner==o)
                    {
                        if(target.kind==Peugeot504RayInteractableKind.Hood){o.hood?.Toggle();return;}
                        if(target.kind==Peugeot504RayInteractableKind.Trunk){o.trunk?.Toggle();return;}
                        if(target.kind==Peugeot504RayInteractableKind.Door){if(p.seat<0||p.seat==target.seatIndex)o.DoorForQA(target.seatIndex)?.Toggle();return;}
                        if(target.kind==Peugeot504RayInteractableKind.Seat&&p.seat<0&&o.DoorForQA(target.seatIndex).CanEnter&&o.ReserveRemoteSeat(actor.transform,target.seatIndex)){p.vehicle=world.Encode(o);p.seat=target.seatIndex;p.connection.Send(new OnlineSeat{vehicle=p.vehicle,seat=p.seat});return;}
                    }
                }
            }
            if(actor.HeldObject){actor.TryDrop();return;}
            if(Physics.Raycast(view.transform.position,view.transform.forward,out var pickup,actor.pickupReach,actor.interactionMask,QueryTriggerInteraction.Ignore))
            {var light=pickup.collider.GetComponentInParent<OnlineDroppedLight>();if(light){CollectLight(light,actor);return;}var grab=pickup.collider.GetComponentInParent<HorrorGrabbable>();if(grab)actor.TryPickup(grab);else pickup.collider.GetComponentInParent<HorrorHingedDoor>()?.TryToggle(actor.transform);}
        }
        static bool AimPart(Camera camera,PlayerObjectInteraction actor,Collider[] targets,float reach,Transform vehicle)
        {
            var ray=new Ray(camera.transform.position,camera.transform.forward);foreach(var target in targets){if(!target||!target.enabled||!target.gameObject.activeInHierarchy||!target.Raycast(ray,out var hit,reach))continue;bool blocked=false;foreach(var obstruction in Physics.RaycastAll(ray,hit.distance,~0,QueryTriggerInteraction.Ignore)){if(obstruction.collider.transform.IsChildOf(actor.transform)||obstruction.collider.transform.IsChildOf(vehicle)||obstruction.collider==target)continue;blocked=true;break;}if(!blocked)return true;}return false;
        }
        void ReceiveSeat(OnlineSeat m){if(NetworkServer.active)return;pendingSeat=m;seatRequestedAt=Time.unscaledTime;}
        OnlineClaimState[] CaptureClaims()
        {
            return world.entities.Values.Select(id=>id.GetComponent<HorrorGrabbable>()).Where(grab=>grab).Select(grab=>new OnlineClaimState{id=world.Encode(grab),canGrab=grab.canGrab,pocketed=grab.Owner&&grab.Owner.VehiclePocketed,owner=!grab.Owner?-1:grab.Owner==OnlineAuthority.LocalPlayer.GetComponent<PlayerObjectInteraction>()?0:peers.Values.Where(p=>p.actor==grab.Owner).Select(p=>p.connection.connectionId).DefaultIfEmpty(-1).First()}).ToArray();
        }
        int PeerOf(Transform actor)=>!actor?-1:actor==OnlineAuthority.LocalPlayer.transform?0:peers.Values.Where(p=>p.actor&&p.actor.transform==actor).Select(p=>p.connection.connectionId).DefaultIfEmpty(-1).First();
        Transform PlayerOf(int peer)=>peer==LocalPeer?OnlineAuthority.LocalPlayer.transform:avatars.TryGetValue(peer,out var view)&&view?view.transform:null;
        void SendState(NetworkConnectionToClient connection,bool full)
        {
            var states=vehicles.Select(pair=>{var s=pair.Value.Capture(world.Encode,PeerOf);s.id=pair.Key;return s;}).ToArray();var dto=new State{senderoStory=narrativeSnapshot,senderoPeers=CaptureNarrativePeers().ToArray(),story=Story?Story.Capture():null,hinges=world.entities.Values.Select(id=>id.GetComponent<HorrorHingedDoor>()).Where(door=>door).Select(door=>new OnlineHingeState{id=world.Encode(door),open=door.IsOpen}).ToArray(),claims=CaptureClaims(),service=OnlineServiceState.Capture(world.Encode),vehicles=states,poses=full?world.Capture(true):Time.unscaledTime>=nextKeyframe?world.Capture(false,true):null,lights=lights?lights.Capture():null,lightInventory=lights?lights.CaptureInventory():null,wind=0,windIntensity=0,airborneDust=0};
            if(connection==null&&Time.unscaledTime>=nextKeyframe)nextKeyframe=Time.unscaledTime+1;
            if(dto.poses!=null)dto.poseTick=++poseTick;
            byte[] bytes=Encoding.UTF8.GetBytes(JsonUtility.ToJson(dto));const int chunk=10000;int count=(bytes.Length+chunk-1)/chunk;if(count>128)throw new InvalidOperationException("World snapshot exceeds bounded budget");uint version=++stateVersion;
            for(int i=0;i<count;i++){int length=Math.Min(chunk,bytes.Length-i*chunk);var part=new byte[length];Buffer.BlockCopy(bytes,i*chunk,part,0,length);var message=new OnlineSemantic{version=version,index=(ushort)i,count=(ushort)count,data=part};if(connection!=null)connection.Send(message);else foreach(var p in peers.Values)if(p.accepted)p.connection.Send(message);}
        }
        void ReceiveSemantic(OnlineSemantic m)
        {
            if(NetworkServer.active||m.version<=lastState||m.count==0||m.count>128||m.index>=m.count||m.data==null||m.data.Length>10000)return;
            if(!fragments.TryGetValue(m.version,out var f)){if(fragments.Count>=4)fragments.Clear();f=new Fragment{parts=new byte[m.count][],started=Time.unscaledTime};fragments[m.version]=f;}if(f.parts.Length!=m.count)return;f.parts[m.index]=m.data;if(f.parts.Any(x=>x==null))return;
            var all=new byte[f.parts.Sum(x=>x.Length)];int offset=0;foreach(var part in f.parts){Buffer.BlockCopy(part,0,all,offset,part.Length);offset+=part.Length;}var s=JsonUtility.FromJson<State>(Encoding.UTF8.GetString(all));if(s==null)return;
            if(s.senderoPeers!=null)receivedRoster=s.senderoPeers;if(s.senderoStory!=null&&s.senderoStory!=receivedNarrative){receivedNarrative=s.senderoStory;NarrativeSnapshotReceived?.Invoke(receivedNarrative);}if(Story)Story.Apply(s.story);if(s.hinges!=null)foreach(var hinge in s.hinges)(world.Resolve(hinge.id) as GameObject)?.GetComponent<HorrorHingedDoor>()?.ApplyOnlineState(hinge.open);if(lights)lights.Apply(s.lights,s.lightInventory,LocalPeer);OnlineServiceState.ApplyReplica(s.service,world.Resolve);claimViews.Apply(s.claims,world.Resolve,LocalPeer);if(s.vehicles!=null)foreach(var car in s.vehicles)if(vehicles.TryGetValue(car.id,out var bridge))bridge.Apply(car,world.Resolve,PlayerOf,LocalPeer);if(s.poses!=null)world.Accept(s.poses,s.poseTick);lastState=m.version;fragments.Remove(m.version);
            if(!ReadyToPlay){ReadyToPlay=true;NetworkClient.Send(new OnlineReady{ready=true});Status="Conectado · "+(UseSteam?"Steam":"prueba LAN");}
        }
        public override void Update()
        {
            base.Update();
            if(!InSession)return;float now=Time.unscaledTime;
            if(!NetworkServer.active&&!ReadyToPlay&&now-hostStarted>45f){Leave("No se pudo completar la conexión o sincronización. Volvé a intentar.");return;}
            if(NetworkServer.active)
            {
                if(now-hostStarted>1f&&!transport.ServerActive()){Leave("No se pudo abrir la conexión del anfitrión. El puerto puede estar ocupado.");return;}
                if(lights)lights.ScanHostLocal();
                foreach(var p in peers.Values.ToArray())
                {
                    if(!p.accepted){if(now-p.joined>10)p.connection.Disconnect();continue;}
                    if(p.connection.connectionId!=0&&now-p.received>1f){p.input.flags=0;}
                    if(p.connection.connectionId!=0&&p.actor){uint held=world.Number(p.actor.HeldObject);if(held!=p.held){p.held=held;p.connection.Send(new OnlineHeld{entity=held});}if(p.seat>=0&&p.winding&&vehicles.TryGetValue(p.vehicle??"",out var bridge)){bool down=(p.input.flags&1)!=0;if(!down||(p.input.flags&64)!=0)bridge.occupants.manualWindows?.TryOnlineWind(p.view,p.actor.transform,p.seat,down,Time.deltaTime);if(!down)p.winding=false;}}
                }
                if(now>=nextState){nextState=now+.2f;SendState(null,false);}
                if(now>=nextWorld){nextWorld=now+.05f;var poses=world.Capture(false);uint tick=++poseTick;const int n=12;for(int i=0;i<poses.Length;i+=n){var packet=poses.Skip(i).Take(n).ToArray();foreach(var p in peers.Values)if(p.accepted)p.connection.Send(new OnlinePose{tick=tick,poses=packet},Channels.Unreliable);}}
            }
            if(!NetworkServer.active&&ReadyToPlay){if(pendingSeat.HasValue){var request=pendingSeat.Value;if(ApplyPendingSeat(request))pendingSeat=null;else if(now-seatRequestedAt>4f){pendingSeat=null;SendInteraction(4,0,request.seat,0);Status="No se pudo completar el cambio de asiento. Intentá nuevamente.";}}foreach(var car in vehicles.Values)if(car.occupants.LocalPlayerSeated&&car.occupants.manualWindows)car.occupants.manualWindows.TickControls(OnlineAuthority.LocalPlayer.eyes,OnlineAuthority.LocalPlayer.transform,!OnlineAuthority.InputBlocked&&Keyboard.current!=null&&Keyboard.current.eKey.isPressed);var pi=OnlineAuthority.LocalPlayer.GetComponent<PlayerObjectInteraction>();world.Apply(1-Mathf.Exp(-20*Time.deltaTime),pi.HeldObject);ApplyHeld(pi);}
        }
        bool ApplyPendingSeat(OnlineSeat request)
        {
            if(!vehicles.TryGetValue(request.vehicle,out var target))return false;
            var occupants=target.occupants;
            if(request.seat>=0&&Sendero.Story.StoryDirector.Instance&&Sendero.Story.StoryDirector.Instance.Active)Sendero.Story.StoryDirector.Instance.SeedLocalSeat(request.seat);
            else occupants.ApplyLocalSeat(request.seat);
            return (request.seat<0?!occupants.LocalPlayerSeated:occupants.LocalSeatIndex==request.seat)&&!occupants.HasPendingInteraction;
        }
        void ApplyHeld(PlayerObjectInteraction pi)
        {
            if(world.Number(pi.HeldObject)==wantedHeldId)return;if(pi.HeldObject)pi.DetachHeldObject();if(wantedHeldId==0)return;var item=world.Grab(wantedHeldId);if(item){bool can=item.canGrab;item.canGrab=true;applyingAuthoritativeHeld=true;try{bool attached=pi.TryPickupFromStorage(item);
#if UNITY_EDITOR || DEVELOPMENT_BUILD
lastStoryAttachment="wanted="+wantedHeldId+" item="+item.name+" attached="+attached+" pocketed="+pi.VehiclePocketed+" view="+(bool)pi.view+" active="+item.isActiveAndEnabled+" owner="+(item.Owner?item.Owner.name:"none")+" storyPermission="+Sendero.Story.StoryDirector.MayPickup(pi,item)+" sessionPeer="+LocalPeer+" localSeats="+string.Join(",",vehicles.Values.Select(v=>v.occupants.LocalSeatIndex))+" pendingSeat="+pendingSeat.HasValue;
#endif
}finally{applyingAuthoritativeHeld=false;item.canGrab=can;}}
        }
        public override void LateUpdate()
        {
            base.LateUpdate();
            if(!InSession||!NetworkClient.isConnected||!ReadyToPlay||Time.unscaledTime<nextInput)return;nextInput=Time.unscaledTime+.05f;
            var p=OnlineAuthority.LocalPlayer;if(!p||!p.eyes)return;OnlineAvatarView.Capture(p,bones,bonePositions);var k=Keyboard.current;bool paused=OnlineAuthority.InputBlocked;byte flags=0;if(!paused&&k!=null){if(k.eKey.isPressed)flags|=1;if(!OnlineAuthority.IsClientReplica&&k.spaceKey.isPressed)flags|=4;if(!OnlineAuthority.IsClientReplica&&k.iKey.isPressed)flags|=8;}
            OnlineAvatarView.CaptureRoot(p,out var visualPosition,out var visualRotation,out var visualScale);
            var seatedCar=vehicles.Values.FirstOrDefault(v=>v.occupants.LocalPlayerSeated);
            var seatPosition=seatedCar?seatedCar.transform.InverseTransformPoint(p.transform.position):Vector3.zero;
            var seatRotation=seatedCar?Quaternion.Inverse(seatedCar.transform.rotation)*p.transform.rotation:Quaternion.identity;
            var senderoLamp=SenderoLampOf(p);if(senderoLamp&&!senderoLamp.IsDropped){if(senderoLamp.isOn)flags|=2;flags|=32;}var light=p.GetComponentInChildren<FlashlightAnimatorParameter>();if(light&&light.flashlight&&light.flashlight.enabled)flags|=2;if(p.IsGrounded)flags|=16;if(p.IsRunning)flags|=128;if(light&&light.Equipped)flags|=32;foreach(var car in vehicles.Values)if(car.occupants.LocalPlayerSeated&&car.occupants.driverPose&&car.occupants.driverPose.IsWindowGripReady)flags|=64;
            float throttle=!paused&&k!=null?(k.wKey.isPressed?1:0)-(k.sKey.isPressed?1:0):0;float steer=!paused&&k!=null?(k.dKey.isPressed?1:0)-(k.aKey.isPressed?1:0):0;
            NetworkClient.Send(new OnlineInput{sequence=++inputSequence,position=p.transform.position,rotation=p.transform.rotation,eye=p.eyes.transform.position,look=p.eyes.transform.rotation,velocity=p.CurrentPlanarVelocity,pose=OnlinePoseCodec.Pack(bones,bonePositions),flags=flags,steer=steer,throttle=throttle,clutch=0,brake=0,visualPosition=visualPosition,visualRotation=visualRotation,visualScale=visualScale,seatPosition=seatPosition,seatRotation=seatRotation,playerScale=p.transform.localScale},Channels.Unreliable);
        }
        public override void OnServerDisconnect(NetworkConnectionToClient connection)
        {
            if(peers.TryGetValue(connection.connectionId,out var p)){if(p.actor){p.actor.CancelSocketPlacement();p.actor.SetVehiclePocketed(false);if(p.actor.HeldObject)p.actor.DetachHeldObject();}if(p.vehicle!=null&&vehicles.TryGetValue(p.vehicle,out var car)){if(p.seat==0)car.vehicle.StopOnlineDriverInput();car.occupants.ExitCharacter(p.actor.transform);}if(p.avatar)Destroy(p.avatar.gameObject);peers.Remove(connection.connectionId);avatars.Remove(connection.connectionId);if(lights)lights.RemovePeer(connection.connectionId);if(!ending)Status="Partida privada · "+peers.Values.Count(x=>x.accepted)+"/4";NetworkServer.SendToAll(new OnlinePeerLeft{peer=connection.connectionId});}base.OnServerDisconnect(connection);
        }
#if UNITY_EDITOR || DEVELOPMENT_BUILD
        string lastStoryAttachment="";public string StoryAttachmentDiagnostics=>lastStoryAttachment;
        public void PlaceStoryVerificationActor(int id,Vector3 position){if(!NetworkServer.active)return;if(id==0){var p=OnlineAuthority.LocalPlayer;var cc=p.GetComponent<CharacterController>();cc.enabled=false;p.transform.position=position;cc.enabled=true;Physics.SyncTransforms();return;}if(peers.TryGetValue(id,out var peer)){peer.motor.transform.position=position;peer.input.position=position;peer.budget.Reset(Time.unscaledTime);peer.nextCorrection=Time.unscaledTime+1;peer.view.transform.position=position+Vector3.up*.75f;peer.connection.Send(new OnlineCorrection{position=position,rotation=Quaternion.identity});}}
        public bool ExitStoryVerificationActor(int id){if(!NetworkServer.active||!Sendero.Story.StoryDirector.MayLeaveVehicle(id))return false;foreach(var car in vehicles.Values){if(id==0)return !car.occupants.LocalPlayerSeated||car.occupants.ExitLocalPlayer();if(peers.TryGetValue(id,out var peer)&&peer.seat>=0){car.occupants.DoorForQA(peer.seat).SetOpenImmediate(true);car.occupants.ExitCharacter(peer.actor.transform);peer.seat=-1;peer.vehicle=null;peer.connection.Send(new OnlineSeat{vehicle=world.Encode(car.occupants),seat=-1});return true;}}return false;}
        public void ExitStoryVerificationActors(){foreach(var id in peers.Keys.ToArray())ExitStoryVerificationActor(id);}

#endif
        // Replica attachment replays a host-confirmed claim. It must not re-run the earlier mission step gate,
        // because the same semantic packet can already have advanced the local progress past that step.
        public bool IsApplyingAuthoritativeHeld(PlayerObjectInteraction actor,HorrorGrabbable item)=>OnlineAuthority.IsClientReplica&&applyingAuthoritativeHeld&&wantedHeldId!=0&&actor&&actor==ActorForStory(LocalPeer)&&item&&world.Number(item)==wantedHeldId;
        public PlayerObjectInteraction ActorForStory(int id){if(OnlineAuthority.IsClientReplica)return id==LocalPeer&&OnlineAuthority.LocalPlayer?OnlineAuthority.LocalPlayer.GetComponent<PlayerObjectInteraction>():null;if(id==0)return OnlineAuthority.LocalPlayer?OnlineAuthority.LocalPlayer.GetComponent<PlayerObjectInteraction>():null;return peers.TryGetValue(id,out var peer)?peer.actor:null;}
        public void SeatStoryGroup(){if(!NetworkServer.active)return;var car=vehicles.Values.FirstOrDefault();if(!car)return;int index=0;foreach(var pair in peers.OrderBy(x=>x.Key)){if(!pair.Value.accepted)continue;if(pair.Key==0){Sendero.Story.StoryDirector.Instance?.SeedLocalSeat(index);}else{var peer=pair.Value;if(car.occupants.ReserveRemoteSeat(peer.motor.transform,index)){peer.vehicle=world.Encode(car.occupants);peer.seat=index;peer.connection.Send(new OnlineSeat{vehicle=peer.vehicle,seat=index});}}index++;}}
        public System.Collections.Generic.List<OnlinePeerInfo> CaptureNarrativePeers(){var result=new System.Collections.Generic.List<OnlinePeerInfo>();if(NetworkServer.active){foreach(var pair in peers.OrderBy(x=>x.Key)){var peer=pair.Value;if(!peer.accepted)continue;var t=pair.Key==0?OnlineAuthority.LocalPlayer.transform:peer.motor?peer.motor.transform:null;if(!t)continue;result.Add(new OnlinePeerInfo{id=pair.Key,position=t.position,rotation=t.rotation,seated=pair.Key==0?vehicles.Values.Any(v=>v.occupants.LocalPlayerSeated):peer.seat>=0,ready=peer.ready});}}else{foreach(var peer in receivedRoster){Transform t=peer.id==LocalPeer&&OnlineAuthority.LocalPlayer?OnlineAuthority.LocalPlayer.transform:avatars.TryGetValue(peer.id,out var view)&&view?view.transform:null;result.Add(new OnlinePeerInfo{id=peer.id,position=t?t.position:peer.position,rotation=t?t.rotation:peer.rotation,seated=peer.id==LocalPeer?vehicles.Values.Any(v=>v.occupants.LocalPlayerSeated):peer.seated,ready=peer.ready});}}return result;}
        public void SendNarrativeCommand(string action,string target,int value){if(string.IsNullOrWhiteSpace(action)||action.Length>64||(target??"").Length>128)return;if(NetworkServer.active){NarrativeCommandReceived?.Invoke(0,action,target??"",value);return;}if(NetworkClient.isConnected&&ReadyToPlay)NetworkClient.Send(new SenderoNarrativeCommand{sequence=++narrativeSequence,action=action,target=target??"",value=value});}
        void ReceiveNarrative(NetworkConnectionToClient c,SenderoNarrativeCommand m){if(!peers.TryGetValue(c.connectionId,out var p)||!p.accepted||!p.ready||m.sequence<=p.narrativeSequence||string.IsNullOrWhiteSpace(m.action)||m.action.Length>64||(m.target??"").Length>128||Time.unscaledTime<p.nextNarrative)return;p.narrativeSequence=m.sequence;p.nextNarrative=Time.unscaledTime+.025f;NarrativeCommandReceived?.Invoke(c.connectionId,m.action,m.target??"",m.value);}
        public void BroadcastNarrative(string json){if(!NetworkServer.active||json==null||json.Length>262144)return;narrativeSnapshot=json;}
        public bool RequestFlashlightDrop()=>SendInteraction(2,0,0,0);
        public bool CollectLight(OnlineDroppedLight light,PlayerObjectInteraction actor)
        {
            if(!light||!actor)return false;
            int peer=actor==OnlineAuthority.LocalPlayer.GetComponent<PlayerObjectInteraction>()?0:peers.Values.Where(p=>p.actor==actor).Select(p=>p.connection.connectionId).DefaultIfEmpty(-1).First();
            return peer==light.owner&&lights&&lights.Collect(light,actor);
        }
        void RemoveAvatar(int peer){departedPeers.Add(peer);avatarSequences.Remove(peer);if(avatars.TryGetValue(peer,out var avatar)&&avatar)Destroy(avatar.gameObject);avatars.Remove(peer);}
        public override void OnClientDisconnect(){if(!ending)Leave("Se perdió la conexión con el anfitrión.");}
        public override void OnClientError(TransportError error,string reason){Status=reason;}
        public override void OnServerError(NetworkConnectionToClient c,TransportError error,string reason){Status=reason;}
        public void Leave(string reason="Saliste de la partida.")
        {
            if(ending)return;ending=true;pendingSeat=null;Status=reason;if(NetworkServer.active){NetworkServer.SendToAll(new OnlineEnd{reason="El anfitrión terminó la partida."});StopHost();}else if(NetworkClient.active)StopClient();steam.LeaveLobby();world.Restore();OnlineAuthority.Reset();ReadyToPlay=false;LocalPeer=-1;
            foreach(var view in avatars.Values)if(view)Destroy(view.gameObject);avatars.Clear();avatarSequences.Clear();departedPeers.Clear();peers.Clear();fragments.Clear();if(lights)Destroy(lights);if(Story)Destroy(Story);ReturnedToMenu?.Invoke(reason);
            if(!quitting)SceneManager.LoadScene(SceneManager.GetActiveScene().name);
        }
        void OnGUI()
        {
            if(!OnlineAuthority.IsClientReplica||OnlineAuthority.MenuOpen||holdSeconds<=0)return;
            if(Keyboard.current==null||!Keyboard.current.eKey.isPressed||Time.unscaledTime-holdStarted>holdSeconds+.25f){holdSeconds=0;return;}
            var matrix=GUI.matrix;var color=GUI.color;var center=new Vector2(Screen.width*.5f,Screen.height*.5f);int lit=Mathf.CeilToInt(Mathf.Clamp01((Time.unscaledTime-holdStarted)/holdSeconds)*32);
            for(int n=0;n<32;n++){GUI.color=n<lit?new Color(.96f,.8f,.35f,.95f):new Color(.8f,.8f,.8f,.25f);GUI.matrix=matrix;GUIUtility.RotateAroundPivot(n*360/32f,center);GUI.DrawTexture(new Rect(center.x-1,center.y-19,2,4),Texture2D.whiteTexture);}GUI.matrix=matrix;GUI.color=color;
        }
        void SceneLoaded(Scene scene,LoadSceneMode mode){OnlineAuthority.LocalPlayer=UnityEngine.Object.FindObjectOfType<LakeFirstPerson>();}
        public override void OnDestroy(){SceneManager.sceneLoaded-=SceneLoaded;if(Current==this)Current=null;base.OnDestroy();}
        public override void OnApplicationQuit(){quitting=true;base.OnApplicationQuit();}
        public void ShutdownForEditorReload(){quitting=true;if(InSession||NetworkServer.active||NetworkClient.active)Leave("La sesión terminó al recargar el Editor.");}
    }
}





















