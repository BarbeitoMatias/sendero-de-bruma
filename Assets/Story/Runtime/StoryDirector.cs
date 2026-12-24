using System;using System.Linq;using System.Collections.Generic;using UnityEngine;using UnityEngine.InputSystem;using HorrorGame.Online;using HorrorGame.Vehicles;
namespace Sendero.Story {
 [DefaultExecutionOrder(-1500)] public sealed partial class StoryDirector:MonoBehaviour {
  public static StoryDirector Instance{get;private set;} public StorySceneBindings bindings;public bool storyEnabled=true;
  public TextAsset script;public string houseName="Mirta",destination="Bariloche";public float doorScareDelay=1,clapWait=3,bedSeconds=3,drinkSeconds=2;
#if UNITY_EDITOR || DEVELOPMENT_BUILD
  [NonSerialized]public float verificationLineSeconds;
#endif
  public StoryFrame frame=new StoryFrame();public string diagnostic="";public bool Active=>storyEnabled&&frame.progress!=null&&frame.progress.phase!=StoryPhase.Lobby;
  public StoryProgress State=>frame.progress;public bool Authority=>!network||network.IsAuthority;public int LocalId=>network?network.LocalId:0;
  StoryProgression progression;StoryBook book;SenderoStoryNetwork network;StoryHouseNavigation navigation;
  readonly HashSet<Transform> deliveredBags=new HashSet<Transform>();
  readonly List<StoryConversation> conversations=new List<StoryConversation>();readonly Dictionary<string,float> timers=new Dictionary<string,float>();
  readonly Dictionary<int,Vector2> holds=new Dictionary<int,Vector2>();readonly Dictionary<int,string> holdTargets=new Dictionary<int,string>();
  readonly Dictionary<int,float> taskTimers=new Dictionary<int,float>();readonly Dictionary<int,HorrorGrabbable> bagsHeld=new Dictionary<int,HorrorGrabbable>();
  float phaseAge,nextSnapshot,parkingStable;int conversationNumber,seenImpact,elderWaypoint;string initializedRun="",shownConversation="";bool previousPause,ownsPause,doorInputBefore;Vector3[] bagRest;
  bool[] toolActive;VehicleWheelTool[] tools;SenderoDoorInteraction oldDoorInput;bool frozen;bool punctureReached,radioReached;bool radioPaused;float lastLineAge;
  StoryConversation VisibleConversation=>conversations.FirstOrDefault(c=>c.active&&c.owner==LocalId)??(conversations.Any(c=>c.active&&c.owner>=0)?null:conversations.FirstOrDefault(c=>c.active&&c.owner<0));
  // Queued dialogue must not consume reading time or fire callbacks while it is hidden.
  bool ConversationCanProgress(StoryConversation c)=>c.active&&conversations.FirstOrDefault(x=>x.active&&x.owner==c.owner)==c&&(c.owner>=0||!conversations.Any(x=>x.active&&x.owner>=0));
  public static bool OwnsInteraction=>Instance&&Instance.Active&&(Instance.frozen||Instance.VisibleConversation!=null||Instance.aimedTarget||Instance.virtualAction!="");
  public static bool MayLeaveVehicle(int id){var d=Instance;if(!d||!d.Active)return true;var s=d.State;if(s.phase==StoryPhase.Breakdown&&d.frame.vehicleStopping)return false;if(s.phase==StoryPhase.Gate)return id==s.gateKeeper;return s.phase!=StoryPhase.Parking&&s.phase!=StoryPhase.Travel;}
  public static bool MayJoin=>!Instance||!Instance.Active;
  void Awake(){Instance=this;book=script?JsonUtility.FromJson<StoryBook>(script.text):null;}
  void Start(){BindNetwork();if(bindings){oldDoorInput=bindings.player.GetComponentInChildren<SenderoDoorInteraction>();doorInputBefore=oldDoorInput&&oldDoorInput.enabled;}CaptureInitialItems();var args=Environment.GetCommandLineArgs();if(args.Contains("--story-solo"))StartStory(StoryMode.Solo);}
  void BindNetwork(){if(network==SenderoStoryNetwork.Instance)return;if(network){network.CommandReceived-=ReceiveCommand;network.SnapshotReceived-=ReceiveSnapshot;network.PeerDisconnected-=Disconnected;}network=SenderoStoryNetwork.Instance;if(network){network.CommandReceived+=ReceiveCommand;network.SnapshotReceived+=ReceiveSnapshot;network.PeerDisconnected+=Disconnected;}}
  void Update(){BindNetwork();if(!bindings||book==null)return;if(Authority&&Active&&progression!=null){TickAuthority(Time.unscaledDeltaTime);if(Time.unscaledTime>=nextSnapshot){nextSnapshot=Time.unscaledTime+.1f;Publish();}}if(!Authority&&network&&!string.IsNullOrEmpty(network.LastSnapshot)&&initializedRun=="")ReceiveSnapshot(network.LastSnapshot);if(Active&&State.mode==StoryMode.Cooperative&&network&&!network.IsOnline){ResetToLobby("La partida terminó. Podés volver a crear o unirte a una sala.");return;}if(!Active)return;PrepareLocal();Present();InputUpdate();}
  public bool StartStory(StoryMode mode){BindNetwork();if(!Authority||!bindings||book==null||Active)return false;var peers=Peers();if(mode==StoryMode.Cooperative&&(peers.Count<2||peers.Count>4||!network.IsOnline||peers.Any(p=>!p.ready))){diagnostic="Creá o uní la partida por IP (F9); hacen falta2a4 jugadores conectados.";return false;}if(mode==StoryMode.Solo&&network&&network.IsOnline){diagnostic="Salí de la partida online antes de iniciar el modo individual.";return false;}if(bindings.wheelService.MissingRoadWheel||bindings.wheelService.RequiresParkLock){diagnostic="Terminá la reparación pendiente en exploración libre antes de iniciar la historia.";return false;}int[] ids=mode==StoryMode.Solo?new[]{LocalId}:peers.Select(p=>p.id).OrderBy(i=>i).ToArray();progression=new StoryProgression(mode,ids);frame=new StoryFrame{run=Guid.NewGuid().ToString("N"),progress=progression.State};conversations.Clear();timers.Clear();holds.Clear();holdTargets.Clear();taskTimers.Clear();deliveredBags.Clear();punctureReached=radioReached=false;parkingStable=0;phaseAge=0;ResetArrivalDriving();RestoreInitialItems();foreach(var door in bindings.doors)if(door)door.ApplyImmediate(false);
   bindings.blowout.Cancel();bindings.blowout.armOnStart=false;bindings.blowout.SetWheelHealthy(true);var start=bindings.Target("car-start");if(start){bindings.car.transform.SetPositionAndRotation(start.transform.position,start.transform.rotation);var rb=bindings.car.GetComponent<Rigidbody>();if(rb){rb.velocity=Vector3.zero;rb.angularVelocity=Vector3.zero;}}bindings.car.SetHandbrake(true);bindings.car.StopEngine(true);SetPhase(StoryPhase.Travel);PrepareLocal();if(OnlineSession.Current&&network.IsOnline)OnlineSession.Current.SeatStoryGroup();Publish();return true;}
  List<StoryPeer> Peers(){if(network)return network.Peers;return new List<StoryPeer>{new StoryPeer{id=0,position=bindings.player.transform.position,rotation=bindings.player.transform.rotation,seated=bindings.occupants.LocalPlayerSeated,ready=true}};}
  StoryPeer Peer(int id)=>Peers().FirstOrDefault(p=>p.id==id);
  bool Near(int id,Transform point,float radius){var p=Peer(id);if(p==null||!point)return false;var d=p.position-point.position;return Mathf.Abs(d.y)<2.3f&&new Vector2(d.x,d.z).magnitude<=radius;}
  bool AllNear(Transform target,float radius)=>State.actors.Count>0&&State.actors.All(a=>Near(a.id,target,radius)&&!(Peer(a.id)?.seated??true));
  int SceneNumber(int coop,int solo)=>State.mode==StoryMode.Solo?solo:coop;
  StorySceneText Scene(int number)=>number==90?RoadsideSpeech():number==91?SearchSpeech():number==92?SignSpeech():book.Find(State.mode,number);
  StoryConversation Talk(int scene,int start=0,int end=-1,string after="",int owner=-1){var definition=Scene(scene);if(definition==null||definition.dialogue==null||start>=definition.dialogue.Length||(end>=0&&end<=start)){FinishTalk(after,owner);return null;}var c=new StoryConversation{key=frame.run+":"+(++conversationNumber),scene=scene,start=start,line=start,end=end<0?definition.dialogue.Length:Math.Min(end,definition.dialogue.Length),owner=owner,after=after,active=true};BeginTurn(c);conversations.Add(c);return c;}
  void NextLine(StoryConversation c){if(!c.active)return;c.line++;c.page=0;c.responseSpoken=false;c.age=0;while(c.line<c.end&&!LineApplicable(c))c.line++;if(c.line>=c.end){c.active=false;FinishTalk(c.after,c.owner);}else BeginTurn(c);}
  bool LineApplicable(StoryConversation c){if(State.mode==StoryMode.Solo)return true;if(c.scene==11&&c.line==2)return State.actors.Count>=4;if((c.scene==11&&c.line==1||c.scene==13&&c.line==1)&&State.actors.Count<3)return false;return true;}
  float LineDuration(StoryConversation c){
#if UNITY_EDITOR || DEVELOPMENT_BUILD
   if(verificationLineSeconds>0)return verificationLineSeconds;
#endif
return AutomaticPhraseDuration(c);}
  void Later(string key,float seconds){timers[key]=Time.unscaledTime+seconds;}
  void SetPhase(StoryPhase phase){State.phase=phase;State.step=0;State.revision++;phaseAge=0;switch(phase){
   case StoryPhase.Gate:if(State.mode==StoryMode.Cooperative)Talk(4,0,3);break;
   case StoryPhase.Parking:if(State.mode==StoryMode.Cooperative)Talk(5,0,1);break;
   case StoryPhase.FrontDoor:Talk(SceneNumber(6,4),0,State.mode==StoryMode.Solo?0:1);break;
   case StoryPhase.Apology:Talk(SceneNumber(7,5),0,State.mode==StoryMode.Solo?5:-1,"invitation");break;
   case StoryPhase.Invitation:Talk(SceneNumber(8,5),State.mode==StoryMode.Solo?5:0,-1,"follow");break;
   case StoryPhase.Follow:StartElderRoute(bindings.elderUpRoute);break;
   case StoryPhase.HallGather:break;
   case StoryPhase.Beds:if(State.mode==StoryMode.Cooperative)Talk(10,0,3);StartElderRoute(bindings.elderDownRoute);break;
   case StoryPhase.AssignTasks:progression.AssignTasks();if(State.mode==StoryMode.Cooperative)Talk(11,0,-1,"tasks");else FinishTalk("tasks",LocalId);break;
   case StoryPhase.Phone:Talk(SceneNumber(15,10),0,State.mode==StoryMode.Solo?1:2);break;
   case StoryPhase.Barbecue:PlaceElder(bindings.living.position+Vector3.right*1.5f,true);Talk(SceneNumber(16,11),0,-1,"retire");break;
   case StoryPhase.Retire:StartElderRoute(bindings.elderRestRoute);break;
  }}
  void FinishTalk(string after,int owner){if(owner>=0&&progression.Get(owner)==null)return;switch(after){case "radio":State.radioFinished=true;ResumeRadio();break;case "breakdown":SetPhase(StoryPhase.Detour);Talk(91);break;case "clap-wait":Later("clap-second",clapWait);break;case "clap-open":Later("gate-permission",clapWait);break;case "knock-second":Later("knock-second",2.6f);break;case "knock-open":Later("knock-open",2);break;case "door-scare":frame.doorRevealAt=Clock+doorScareDelay;frame.impact++;frame.impactOwner=-1;frame.impactAt=frame.doorRevealAt;Later("door-scare",doorScareDelay);break;case "apology":SetPhase(StoryPhase.Apology);break;case "invitation":SetPhase(StoryPhase.Invitation);break;case "follow":SetPhase(StoryPhase.Follow);break;case "beds":SetPhase(StoryPhase.Beds);break;case "assignment":SetPhase(StoryPhase.AssignTasks);break;case "tasks":SetPhase(StoryPhase.Tasks);foreach(var a in State.actors)StartPersonal(a);break;case "kitchen-ready":progression.Get(owner).taskStep=12;break;case "drink-done":progression.Get(owner).drinkDialogueDone=true;progression.Get(owner).taskStep=18;break;case "bath-window":taskTimers[owner]=Time.unscaledTime+3;break;case "bath-clean":progression.Get(owner).taskStep=22;break;case "no-signal":SetPhase(StoryPhase.Barbecue);break;case "retire":SetPhase(StoryPhase.Retire);break;}}
  public void ReceiveCommand(int id,string action,string target,int value){if(!Authority)return;if(action=="start"){if(id==0)StartStory(value==0?StoryMode.Solo:StoryMode.Cooperative);return;}if(!Active||progression==null||progression.Get(id)==null)return;var actor=progression.Get(id);
   if(action=="advance"){if(!waitForDialogueInput)return;var c=conversations.FirstOrDefault(x=>x.active&&x.key==target&&PresentedValue(x)==value&&(x.owner<0||x.owner==id));if(c!=null&&ConversationCanProgress(c)&&id==ConversationInputActor(c)&&c.age>=.08f)AdvancePresented(c);return;}
   var t=bindings.Target(target);if(action=="use"&&t&&target!="drink-use"&&!Near(id,t.transform,t.radius+.35f))return;
   if(action=="hold-begin"&&t&&TargetAvailable(id,target)){holds[id]=new Vector2(Time.unscaledTime,3);holdTargets[id]=target;return;}
   if(action=="hold-cancel"){holds.Remove(id);holdTargets.Remove(id);return;}
   if(action=="hold-finish"){if(!t||!holds.TryGetValue(id,out var h)||holdTargets[id]!=target||Time.unscaledTime-h.x<bedSeconds-.1f||!Near(id,t.transform,t.radius+.35f))return;holds.Remove(id);holdTargets.Remove(id);if(target.StartsWith("bed-")){int n=t.index;if(actor.room*2+actor.bed==n&&progression.MarkBedMade(id,bedSeconds)){bindings.SetBedPrepared(n,true);State.revision++;}}return;}
   if(action!="use"||!t||!TargetAvailable(id,target))return;
   if(target=="inspect-wheel"&&State.phase==StoryPhase.Breakdown){Talk(SceneNumber(2,2),0,State.mode==StoryMode.Solo?1:-1,"breakdown");State.step=1;}
   else if(target=="sign"&&State.phase==StoryPhase.Detour){State.step=1;Talk(92,0,-1,"sign-read");}
   else if(target=="gate-clap"){PlayClap();if(State.step==0){State.step=1;Talk(SceneNumber(4,3),State.mode==StoryMode.Solo?0:3,State.mode==StoryMode.Solo?1:4,"clap-wait");}else if(State.step==2){State.step=3;Talk(SceneNumber(4,3),State.mode==StoryMode.Solo?1:5,State.mode==StoryMode.Solo?2:6,"clap-open");}}
   else if(target=="gate-open"){if(!RequestDoorState(bindings.gate,true))return;State.gateOpen=true;State.step=5;}
   else if(target=="front-knock"){PlayKnock();if(State.step==0){State.step=1;Talk(SceneNumber(6,4),State.mode==StoryMode.Solo?0:1,State.mode==StoryMode.Solo?1:2,"knock-second");}else if(State.step==2){State.step=3;Talk(SceneNumber(6,4),State.mode==StoryMode.Solo?1:2,State.mode==StoryMode.Solo?2:3,"knock-open");}}
   else if(target=="front-open"){if(!RequestDoorState(bindings.frontDoor,true))return;State.step=5;Talk(SceneNumber(6,4),State.mode==StoryMode.Solo?2:4,State.mode==StoryMode.Solo?3:6,"door-scare");}
   else if(target=="talk-kitchen"){actor.taskStep=11;Talk(SceneNumber(12,8),0,State.mode==StoryMode.Solo?3:4,"kitchen-ready",id);}
   else if(target=="fridge-open"){if(!RequestDoorState(bindings.fridgeDoor,true))return;frame.fridgeOpen=true;actor.taskStep=13;}
   else if(target.StartsWith("drink-")&&target!="drink-use"){if(TakeDrink(id,t.index)){actor.personalLine=t.index;actor.taskStep=14;}}
   else if(target=="drink-use"){actor.taskStep=15;taskTimers[id]=Time.unscaledTime+drinkSeconds;}
   else if(target=="fridge-close"){if(!RequestDoorState(bindings.fridgeDoor,false))return;frame.fridgeOpen=false;actor.fridgeScared=true;actor.taskStep=17;PlaceElder(bindings.fridgeReveal.position,true);Impact(id);Talk(SceneNumber(12,8),State.mode==StoryMode.Solo?3:4,-1,"drink-done",id);}
   else if(target=="bag-pickup")PickBag(id);
   else if(target.StartsWith("bag-drop-"))DeliverBag(id);
   else if(target=="toilet"){actor.taskStep=20;Talk(SceneNumber(14,9),0,1,"bath-window",id);}
   else if(target=="clean"){actor.taskStep=23;taskTimers[id]=Time.unscaledTime+2;}
   else if(target=="sink"){actor.taskStep=24;taskTimers[id]=Time.unscaledTime+2;}
   else if(target=="phone"){State.step=1;Talk(SceneNumber(15,10),State.mode==StoryMode.Solo?1:2,-1,"no-signal");}
   else if(target.StartsWith("door:")){var d=t.GetComponentInParent<SenderoDoor>();if(d)d.Interact();}
   State.revision++;
  }
  static bool RequestDoorState(SenderoDoor door,bool open){return door&&(door.isOpen==open||(!door.moving&&door.Toggle()&&door.isOpen==open));}
  public bool TargetAvailable(int id,string target){if(!Active||State.phase==StoryPhase.Complete)return target.StartsWith("door:");var a=State.actors.Find(x=>x.id==id);if(a==null)return false;if(conversations.Any(c=>c.active&&(c.owner<0||c.owner==id)))return false;switch(target){
   case "inspect-wheel":return State.phase==StoryPhase.Breakdown&&State.step==0&&frame.roadsideReady&&!frame.vehicleStopping&&bindings.car.SpeedKph<1;case "sign":return State.phase==StoryPhase.Detour&&State.step==0;
   case "gate-clap":return State.phase==StoryPhase.Gate&&id==State.gateKeeper&&(State.step==0||State.step==2);
   case "gate-open":return State.phase==StoryPhase.Gate&&id==State.gateKeeper&&State.step==4;
   case "front-knock":return State.phase==StoryPhase.FrontDoor&&id==State.gateKeeper&&(State.step==0||State.step==2);
   case "front-open":return State.phase==StoryPhase.FrontDoor&&id==State.gateKeeper&&State.step==4;
   case "talk-kitchen":return CurrentTask(a)==StoryTasks.Drink&&a.taskStep==10&&Vector3.Distance(bindings.originalJulia.transform.position,bindings.kitchen.position)<2;
   case "fridge-open":return CurrentTask(a)==StoryTasks.Drink&&a.taskStep==12;
   case "drink-use":return CurrentTask(a)==StoryTasks.Drink&&a.taskStep==14;
   case "fridge-close":return CurrentTask(a)==StoryTasks.Drink&&a.taskStep==16&&a.drinkConsumed;
   case "bag-pickup":return CurrentTask(a)==StoryTasks.Luggage&&!a.bagPicked;
   case "toilet":return CurrentTask(a)==StoryTasks.Bathroom&&a.taskStep==19;
   case "clean":return CurrentTask(a)==StoryTasks.Bathroom&&a.taskStep==22;
   case "sink":return CurrentTask(a)==StoryTasks.Bathroom&&a.taskStep==25;
   case "phone":return State.phase==StoryPhase.Phone&&State.step==0;
  }if(target.StartsWith("bed-")){var t=bindings.Target(target);return State.phase==StoryPhase.Beds&&t&&a.room*2+a.bed==t.index&&!a.bedMade;}if(target.StartsWith("drink-"))return CurrentTask(a)==StoryTasks.Drink&&a.taskStep==13;if(target.StartsWith("bag-drop-"))return CurrentTask(a)==StoryTasks.Luggage&&a.bagPicked&&!a.bagDelivered&&target=="bag-drop-"+a.room;return target.StartsWith("door:")&&State.phase>=StoryPhase.Follow;}
  void TickAuthority(float dt){TickDialogueMode();phaseAge+=dt;foreach(var heldId in holds.Keys.ToArray()){if(!holdTargets.TryGetValue(heldId,out var targetId)||!bindings.Target(targetId)||!Near(heldId,bindings.Target(targetId).transform,2.9f)){holds.Remove(heldId);holdTargets.Remove(heldId);}}foreach(var paused in conversations.Where(x=>x.active&&!ConversationCanProgress(x)))paused.age=0;foreach(var c in conversations.Where(ConversationCanProgress).ToArray()){if(AutomaticConversation(c)&&PlayerLine(c)&&!c.responseSpoken){c.responseSpoken=true;c.age=0;State.revision++;}c.age+=dt;if(AutomaticConversation(c)&&c.age>=LineDuration(c))AdvancePresented(c);}foreach(var key in timers.Where(p=>Time.unscaledTime>=p.Value).Select(p=>p.Key).ToArray()){timers.Remove(key);Timed(key);}TickElder();
   switch(State.phase){case StoryPhase.Travel:TickTravelArrival();break;
   case StoryPhase.Breakdown:TickRoadsideStop(dt);break;
   case StoryPhase.Detour:if(State.step==1&&!conversations.Any(c=>c.active)&&Vector3.Distance(bindings.car.transform.position,bindings.gateArrival.position)<9&&bindings.car.SpeedKph<3)SetPhase(StoryPhase.Gate);break;
   case StoryPhase.Gate:if(State.gateOpen&&Vector3.Distance(bindings.car.transform.position,bindings.parking.position)<14)SetPhase(StoryPhase.Parking);break;
   case StoryPhase.Parking:TickGuidedParking(dt);break;
   case StoryPhase.FrontGather:foreach(var a in State.actors)a.atFront=Near(a.id,bindings.frontGather,2.4f)&&Vector3.Dot(Peer(a.id).position-bindings.behindDoorReveal.position,bindings.originalJulia.entryPlane.forward)>.65f;if(State.actors.All(a=>a.atFront)&&AllNear(bindings.frontGather,2.4f)&&!conversations.Any(c=>c.active))SetPhase(StoryPhase.FrontDoor);break;
   case StoryPhase.Follow:if(ElderRouteComplete)SetPhase(StoryPhase.HallGather);break;
   case StoryPhase.HallGather:if(State.step==0&&AllNear(bindings.hallGather,5)){State.step=1;Talk(SceneNumber(9,6),0,-1,"beds");}break;
   case StoryPhase.Beds:TickBeds();break;
   case StoryPhase.Tasks:TickTasks();break;
   case StoryPhase.LivingGather:foreach(var a in State.actors)a.atLiving=Near(a.id,bindings.living,3.5f);if(AllNear(bindings.living,3.5f))SetPhase(StoryPhase.Phone);break;
   case StoryPhase.Retire:if(ElderRouteComplete)SetPhase(StoryPhase.Complete);break;
  }
  }
  void Timed(string key){switch(key){case "clap-second":if(State.mode==StoryMode.Cooperative)Talk(4,4,5);State.step=2;break;case "gate-permission":Talk(SceneNumber(4,3),State.mode==StoryMode.Solo?2:6,State.mode==StoryMode.Solo?3:8);State.step=4;break;case "knock-second":State.step=2;break;case "knock-open":if(State.mode==StoryMode.Cooperative)Talk(6,3,4);State.step=4;break;case "door-scare":PlaceElder(bindings.behindDoorReveal.position,true);State.step=6;Talk(SceneNumber(6,4),State.mode==StoryMode.Solo?3:6,-1,"apology");break;}}
  void TickBeds(){foreach(var a in State.actors){if(Peer(a.id)==null)continue;if(a.room<0){for(int n=0;n<2;n++){var target=bindings.Target("room-"+n);var peer=Peer(a.id);if(target&&peer!=null&&AreaContains(target,peer.position)){for(int bed=0;bed<2;bed++)if(progression.TryAssignBed(a.id,n,bed))break;}}}a.exitedRoom=a.bedMade&&Near(a.id,bindings.hallGather,5)&&!State.actors.Any(other=>other.id==a.id&&AreaContains(bindings.Target("room-"+other.room),Peer(a.id).position));}if(progression.AllBedsReady&&progression.AllActorsExitedRooms&&!conversations.Any(c=>c.active)){SetPhase(StoryPhase.Rooms);if(State.mode==StoryMode.Cooperative)Talk(10,3,-1,"assignment");else SetPhase(StoryPhase.AssignTasks);}}
  bool AreaContains(StoryWorldTarget t,Vector3 position){if(!t)return false;var b=t.GetComponent<BoxCollider>();return b?b.bounds.Contains(position):Vector3.Distance(t.transform.position,position)<2;}
  int CurrentTask(StoryActorProgress a){if(State==null||State.phase!=StoryPhase.Tasks)return 0;int pending=a.tasks&~a.completedTasks;if((pending&1)!=0)return 1;if((pending&2)!=0)return 2;if((pending&4)!=0)return 4;return 0;}
  void StartPersonal(StoryActorProgress a){int task=CurrentTask(a);if(task==1){a.taskStep=0;if(!a.bagDelivered)Talk(SceneNumber(13,7),0,State.mode==StoryMode.Solo?1:(State.actors.Count>=3?2:1),"",a.id);}else if(task==2){if(a.fridgeScared&&a.drinkConsumed){if(a.drinkDialogueDone)a.taskStep=18;else{a.taskStep=17;Talk(SceneNumber(12,8),State.mode==StoryMode.Solo?3:4,-1,"drink-done",a.id);}}else a.taskStep=a.drinkConsumed?16:10;}else if(task==4)a.taskStep=a.bathFinished?26:a.bathScared?22:19;}
  void TickTasks(){foreach(var a in State.actors.ToArray()){a.atLiving=Near(a.id,bindings.living,3.5f);if(taskTimers.TryGetValue(a.id,out var deadline)&&Time.unscaledTime>=deadline){taskTimers.Remove(a.id);if(a.taskStep==15){ConsumeDrink(a.id);a.drinkConsumed=true;a.taskStep=16;}else if(a.taskStep==20){if(!a.bathScared){a.bathScared=true;Impact(a.id);}a.taskStep=21;Talk(SceneNumber(14,9),1,-1,"bath-clean",a.id);}else if(a.taskStep==23)a.taskStep=25;else if(a.taskStep==24){a.bathFinished=true;a.taskStep=26;}}
    var held=Actor(a.id)?.HeldObject;if(CurrentTask(a)==1&&held&&bindings.bags.Any(b=>b&&held.transform==b)){a.bagPicked=true;bagsHeld[a.id]=held;}
    int current=CurrentTask(a);if(current!=0&&(current!=StoryTasks.Drink||a.drinkDialogueDone)&&progression.TryCompleteTask(a.id,current)){a.taskStep=0;StartPersonal(a);}}
   if(progression.AllTasksComplete&&!conversations.Any(c=>c.active))SetPhase(StoryPhase.LivingGather);
  }
  public static bool MayPickup(PlayerObjectInteraction actor,HorrorGrabbable item){var d=Instance;if(!d||!d.Active||!item)return true;if(OnlineSession.Current&&OnlineSession.Current.IsApplyingAuthoritativeHeld(actor,item))return true;var a=d.State.actors.FirstOrDefault(p=>d.Actor(p.id)==actor);if(a==null)return false;if(d.bindings.bags.Any(b=>b==item.transform))return d.CurrentTask(a)==StoryTasks.Luggage&&!a.bagDelivered&&!d.deliveredBags.Contains(item.transform)&&d.bindings.trunk.IsOpen;if(d.bindings.drinks.Any(t=>t==item.transform))return d.CurrentTask(a)==StoryTasks.Drink&&a.taskStep==13&&d.frame.fridgeOpen;return true;}
  PlayerObjectInteraction Actor(int id){return OnlineSession.Current&&OnlineSession.Current.InSession?OnlineSession.Current.ActorForStory(id):id==LocalId?bindings.player.interaction:null;}
  void PickBag(int id){var actor=Actor(id);if(!actor)return;foreach(var item in bindings.bags){if(!item)continue;var grab=item.GetComponent<HorrorGrabbable>();if(bindings.trunk.IsOpen&&!deliveredBags.Contains(item)&&Vector3.Distance(item.position,bindings.Target("bag-pickup").transform.position)<3&&grab&&!grab.IsHeld&&actor.TryPickupFromStorage(grab)){progression.Get(id).bagPicked=true;bagsHeld[id]=grab;break;}}}
  void DeliverBag(int id){var a=progression.Get(id);var actor=Actor(id);if(actor==null||!actor.HeldObject||!bindings.bags.Any(b=>b==actor.HeldObject.transform)||a.room<0)return;var item=actor.HeldObject;actor.TryDrop();item.transform.position=bindings.bagDropPoints[a.room].position+Vector3.up*.2f;a.bagDelivered=true;deliveredBags.Add(item.transform);bagsHeld.Remove(id);Talk(SceneNumber(13,7),State.mode==StoryMode.Solo?1:2,-1,"",id);}
  bool TakeDrink(int id,int index){var actor=Actor(id);if(actor&&index>=0&&index<bindings.drinks.Length){var item=bindings.drinks[index].GetComponent<HorrorGrabbable>();return item&&actor.TryPickup(item);}return false;}
  void ConsumeDrink(int id){var actor=Actor(id);var a=progression.Get(id);if(actor&&actor.HeldObject&&bindings.drinks.Any(d=>d==actor.HeldObject.transform)){var item=actor.HeldObject;actor.TryDrop();item.gameObject.SetActive(false);}else if(a.personalLine>=0&&a.personalLine<bindings.drinks.Length)bindings.drinks[a.personalLine].gameObject.SetActive(false);}
  void Disconnected(int id){if(!Authority||!Active||progression==null||progression.Get(id)==null)return;var previous=State.actors.ToDictionary(a=>a.id,a=>CurrentTask(a));holds.Remove(id);holdTargets.Remove(id);taskTimers.Remove(id);conversations.RemoveAll(c=>c.owner==id);if(bagsHeld.TryGetValue(id,out var orphan)&&orphan&&!deliveredBags.Contains(orphan.transform))RestoreInitialItem(orphan.transform);bagsHeld.Remove(id);progression.RemoveActor(id);foreach(var a in State.actors){int next=CurrentTask(a);if(previous.TryGetValue(a.id,out var before)&&before!=next){conversations.RemoveAll(c=>c.owner==a.id);taskTimers.Remove(a.id);var actor=Actor(a.id);if(actor&&actor.HeldObject&&bindings.drinks.Any(t=>t==actor.HeldObject.transform)){var item=actor.HeldObject;actor.TryDrop();RestoreInitialItem(item.transform);}a.taskStep=0;StartPersonal(a);}if(!a.bagDelivered&&!(Actor(a.id)?.HeldObject))a.bagPicked=false;}Publish();}
  double Clock=>network&&network.IsOnline?Mirror.NetworkTime.time:Time.unscaledTime;
  void Impact(int owner){frame.impact++;frame.impactOwner=owner;frame.impactAt=Clock;}
  void Publish(){frame.automaticDialogue=!waitForDialogueInput;State.dialogueActive=conversations.Any(c=>c.active);frame.doorMask=0;if(bindings.doors!=null)for(int i=0;i<bindings.doors.Length&&i<31;i++)if(bindings.doors[i].isOpen)frame.doorMask|=1<<i;frame.conversations=conversations.Where(c=>c.active).ToArray();frame.progress=progression.State;if(bindings.originalJulia){frame.elderPosition=bindings.originalJulia.transform.position;frame.elderRotation=bindings.originalJulia.transform.rotation;}network?.BroadcastSnapshot(JsonUtility.ToJson(frame));}
  void ReceiveSnapshot(string json){if(Authority||string.IsNullOrEmpty(json))return;try{var incoming=JsonUtility.FromJson<StoryFrame>(json);if(incoming?.progress==null||incoming.progress.version!=1)return;frame=incoming;conversations.Clear();if(incoming.conversations!=null)conversations.AddRange(incoming.conversations);}catch(Exception e){diagnostic="Estado narrativo inválido: "+e.Message;}}
  void OnDestroy(){if(bindings&&bindings.car){bindings.car.SetStoryBrake(0);bindings.car.SetStoryDriving(false,0,0,0);bindings.car.SetStoryCruiseLimit(0);}if(network){network.CommandReceived-=ReceiveCommand;network.SnapshotReceived-=ReceiveSnapshot;network.PeerDisconnected-=Disconnected;}if(bindings&&bindings.dialogue)bindings.dialogue.StoryConfirm=null;if(ownsPause&&GameManager.instance)GameManager.instance.isPaused=previousPause;if(Instance==this)Instance=null;}
 }
}
