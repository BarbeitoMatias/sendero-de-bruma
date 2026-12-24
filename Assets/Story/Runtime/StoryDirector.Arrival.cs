using System;using System.Linq;using UnityEngine;
namespace Sendero.Story {
 public sealed partial class StoryDirector {
  [InspectorName("Esperar E para avanzar (modo manual)")] public bool waitForDialogueInput=false;
  [Min(.5f)] public float automaticReadHold=1.25f;
  [Min(0)] public float automaticReplyDelay=.4f;
  bool lastManualDialogue;
  void TickDialogueMode(){if(lastManualDialogue==waitForDialogueInput)return;lastManualDialogue=waitForDialogueInput;foreach(var c in conversations.Where(x=>x.active))c.age=0;}
  public bool ManualDialogue=>Authority?waitForDialogueInput:!frame.automaticDialogue;
  public float parkingCaptureRadius=7f, parkingReleaseRadius=10f, parkingCaptureSpeed=20f;
  bool parkingCapture,roadsideBraking;float stoppedFor;float roadsideAge,radioCompletedAt=-1;
  public float roadsideDriverSeconds=13,roadsideAssistZ=45;
  public string punctureReaction="¡Uh! ¿Qué fue eso? Algo le pasó al auto. Voy a parar en la banquina derecha para revisar.";
  public bool RoadsideReady=>frame.roadsideReady;
  StorySceneText RoadsideSpeech()=>new StorySceneText{number=90,dialogue=new[]{new StoryUtterance{speaker=State.mode==StoryMode.Solo?"PROTAGONISTA":"CONDUCTOR",text=punctureReaction}}};
  StorySceneText SearchSpeech()=>new StorySceneText{number=91,dialogue=new[]{new StoryUtterance{speaker=State.mode==StoryMode.Solo?"PROTAGONISTA":"CONDUCTOR",text=State.mode==StoryMode.Solo?"Voy a buscar ayuda por acá. A ver si encuentro a alguien que tenga herramientas.":"Busquemos ayuda por acá. Capaz encontramos a alguien que tenga herramientas."}}};
  StorySceneText SignSpeech()=>new StorySceneText{number=92,dialogue=new[]{new StoryUtterance{speaker=State.mode==StoryMode.Solo?"PROTAGONISTA":"CONDUCTOR",text="Casa de "+houseName+"... Hay una casa por este camino. "+(State.mode==StoryMode.Solo?"Voy a preguntar si tienen un gato o alguna llave.":"Vamos a preguntar si tienen un gato o alguna llave.")}}};
  public string CurrentObjective=>Objective();
  public string CurrentInteraction=>aimedTarget?aimedTarget.prompt+(holdSent?" · "+Mathf.FloorToInt(Mathf.Clamp01((Time.unscaledTime-holdingSince)/bedSeconds)*100)+"%":"  [E]"):virtualAction=="phone"?"Revisar teléfono  [E]":virtualAction.StartsWith("bag-drop-")?"Dejar valija en tu dormitorio  [E]":virtualAction=="drink-use"?"Beber  [E]":"";
  public bool ConversationVisible=>VisibleConversation!=null;
  public bool GuidedParking=>Active&&(State.phase==StoryPhase.Parking||State.phase==StoryPhase.Gate&&State.gateOpen);
  public bool VehicleStopping=>frame.vehicleStopping;
  public float ParkingDistance=>bindings?Vector3.Distance(new Vector3(bindings.car.transform.position.x,0,bindings.car.transform.position.z),new Vector3(bindings.parking.position.x,0,bindings.parking.position.z)):0;
  public int ConversationInputActor(StoryConversation c){if(c.owner>=0)return State.actors.Any(a=>a.id==c.owner)?c.owner:State.driver;string speaker=Scene(c.scene).dialogue[c.line].speaker;
   if(State.mode==StoryMode.Solo||speaker=="CONDUCTOR")return State.driver;
   if(speaker.Contains("TRANQUERA"))return State.gateKeeper;
   if(speaker.Contains("BEBIDA"))return State.actors.FirstOrDefault(a=>(a.tasks&StoryTasks.Drink)!=0)?.id??State.gateKeeper;
   if(speaker.Contains("BAÑO"))return State.actors.FirstOrDefault(a=>(a.tasks&StoryTasks.Bathroom)!=0)?.id??State.gateKeeper;
   if(speaker.Contains("VALIJAS"))return State.actors.FirstOrDefault(a=>a.id!=State.driver&&(a.tasks&StoryTasks.Luggage)!=0)?.id??State.driver;
   if(speaker.StartsWith("AMIGO")||speaker=="OTRO AMIGO")return State.gateKeeper;
   return State.driver;
  }
  bool PlayerLine(StoryConversation c){string s=Scene(c.scene).dialogue[c.line].speaker;return s=="PROTAGONISTA"||s=="CONDUCTOR"||s.StartsWith("AMIGO")||s=="OTRO AMIGO";}
  // Semantic phrases belong to one authored turn; its callback waits for the final phrase.
  public static string[] DialoguePages(string text)=>DialoguePhraseSequence.Split(text);
  string FullTurnText(StoryConversation c)=>Scene(c.scene).dialogue[c.line].text.Replace("Bariloche",destination);
  string[] TurnPhrases(StoryConversation c)=>DialoguePhraseSequence.Split(FullTurnText(c));
  public string ConversationText(StoryConversation c){var phrases=TurnPhrases(c);return phrases[Mathf.Clamp(c.phrase,0,phrases.Length-1)];}
  string PresentedText(StoryConversation c)=>ConversationText(c);
  public int ConversationCommandValue(StoryConversation c)=>(c.line*256+c.phrase)*2+(c.responseSpoken?1:0);
  int PresentedValue(StoryConversation c)=>ConversationCommandValue(c);
  void BeginTurn(StoryConversation c){c.phrase=0;c.page=0;c.age=0;c.responseSpoken=AutomaticConversation(c)&&PlayerLine(c);}
  void AdvancePresented(StoryConversation c){if(PlayerLine(c)&&!c.responseSpoken){c.responseSpoken=true;c.age=0;State.revision++;return;}if(c.phrase+1<TurnPhrases(c).Length){c.phrase++;c.age=0;State.revision++;}else NextLine(c);}
  float AutomaticPhraseDuration(StoryConversation c){string text=PresentedText(c);float speed=bindings.dialogue?bindings.dialogue.charactersPerSecond:30;float reveal=DialogueSpeechTiming.Build(text,speed).duration;int words=text.Split(new[]{' ','\n'},StringSplitOptions.RemoveEmptyEntries).Length;float hold=Mathf.Max(automaticReadHold,Mathf.Min(2.8f,.65f+words*.09f));float reply=0;
   if(c.phrase+1==TurnPhrases(c).Length&&c.line+1<c.end){var next=new StoryConversation{scene=c.scene,line=c.line+1};if(PlayerLine(next)&&Scene(c.scene).dialogue[c.line].speaker!=Scene(c.scene).dialogue[c.line+1].speaker)reply=automaticReplyDelay;}
   // Two snapshot intervals plus a frame of grace preserve the configured reading hold on peers.
   return reveal+hold+reply+(network&&network.IsOnline?.25f:0);
  }
  bool AutomaticConversation(StoryConversation c){
#if UNITY_EDITOR || DEVELOPMENT_BUILD
   if(verificationLineSeconds>0)return true;
#endif
   return !waitForDialogueInput;
  }
  void ResetArrivalDriving(){parkingCapture=roadsideBraking=false;stoppedFor=roadsideAge=0;radioCompletedAt=-1;frame.vehicleStopping=frame.roadsideReady=frame.roadsideAssisting=false;if(bindings&&bindings.car){bindings.car.SetStoryDriving(false,0,0,0);bindings.car.SetStoryCruiseLimit(0);bindings.car.SetStoryBrake(0);}}
  void TickTravelArrival(){var car=bindings.car;Vector3 pos=car.transform.position;
   if(Vector3.Dot(pos-bindings.radioTrigger.position,bindings.radioTrigger.forward)>=0)radioReached=true;
   if(Vector3.Dot(pos-bindings.punctureTrigger.position,bindings.punctureTrigger.forward)>=0)punctureReached=true;
   if(!State.radioFinished&&!conversations.Any(c=>c.active)&&phaseAge>1&&radioReached){PauseRadio();Talk(1,0,-1,"radio");}
   if(State.radioFinished&&radioCompletedAt<0)radioCompletedAt=Time.unscaledTime;
   // The long approach normally completes the radio first; this guard also covers manual reading.
   car.SetStoryCruiseLimit(!State.radioFinished?32:0);bool pacing=!State.radioFinished&&pos.z>-25;car.SetStoryBrake(pacing?(pos.z>0?1:car.SpeedKph>12?.25f:0):0);
   if(punctureReached&&State.radioFinished&&!conversations.Any(c=>c.active)&&Time.unscaledTime-radioCompletedAt>2){car.SetStoryCruiseLimit(0);bindings.blowout.Trigger();roadsideBraking=false;roadsideAge=stoppedFor=0;frame.vehicleStopping=true;frame.roadsideReady=frame.roadsideAssisting=false;car.SetStoryBrake(0);SetPhase(StoryPhase.Breakdown);Talk(90);}
  }
  void TickRoadsideStop(float dt){if(frame.roadsideReady)return;roadsideAge+=dt;var car=bindings.car;var pos=car.transform.position;
   bool safe=pos.x>125.5f&&pos.x<127.3f&&pos.z>bindings.punctureTrigger.position.z-20&&pos.z<137&&Vector3.Dot(car.transform.forward,Vector3.forward)>.97f;
   float speed=Vector3.ProjectOnPlane(car.body.velocity,Vector3.up).magnitude*3.6f;
   stoppedFor=safe&&speed<.65f?stoppedFor+dt:0;
   if(stoppedFor>.4f&&(!roadsideBraking||pos.z>bindings.Target("roadside-stop").transform.position.z-5)){car.SetStoryDriving(false,0,0,0);StopAndPark();frame.roadsideReady=true;frame.roadsideAssisting=false;roadsideBraking=false;State.revision++;return;}
   if(!roadsideBraking&&(roadsideAge>roadsideDriverSeconds||pos.z>roadsideAssistZ||pos.x<114||pos.x>129)){roadsideBraking=true;frame.roadsideAssisting=true;State.revision++;}
   if(!roadsideBraking)return;
   var target=bindings.Target("roadside-stop").transform.position;float remaining=target.z-pos.z;float aimZ=pos.z+Mathf.Clamp(speed*.3f+5,6,12);Vector3 aim=new Vector3(target.x,pos.y,Mathf.Min(target.z+10,aimZ));Vector3 local=car.transform.InverseTransformPoint(aim);float angle=Mathf.Atan2(local.x,Mathf.Max(1,local.z))*Mathf.Rad2Deg;float steer=Mathf.Clamp(angle/16,-.7f,.7f);
   float wanted=remaining>1.5f?Mathf.Min(11,Mathf.Sqrt(Mathf.Max(0,remaining-.5f)*2)*3.6f):0;float brake=Mathf.Clamp01((speed-wanted)/5);float throttle=speed<wanted-1?.4f:0;
   car.SetStoryDriving(true,steer,throttle,brake);
  }
  void TickGuidedParking(float dt){float distance=ParkingDistance;if(!parkingCapture&&distance<=parkingCaptureRadius&&bindings.car.SpeedKph<=parkingCaptureSpeed){parkingCapture=true;stoppedFor=0;frame.vehicleStopping=true;}
   if(parkingCapture&&distance>parkingReleaseRadius){parkingCapture=false;frame.vehicleStopping=false;bindings.car.SetStoryBrake(0);}
   if(!parkingCapture)return;bindings.car.SetStoryBrake(1);if(bindings.car.SpeedKph<.6f)stoppedFor+=dt;else stoppedFor=0;
   if(stoppedFor>.45f){StopAndPark();parkingCapture=false;State.parked=true;SetPhase(StoryPhase.FrontGather);if(State.mode==StoryMode.Cooperative)Talk(5,1);else Talk(3,3);}
  }
  void StopAndPark(){var car=bindings.car;car.StopEngine(true);car.SetHandbrake(true);car.SetStoryBrake(0);frame.vehicleStopping=false;stoppedFor=0;}
  void PresentArrivalGesture(){if(frame.clapCount==heardClaps)return;heardClaps=frame.clapCount;var gesture=bindings.player.GetComponent<StoryArrivalGesture>();if(LocalId==State.gateKeeper&&gesture)gesture.PlayLocal(3);else{var peers=Peers();var peer=peers.FirstOrDefault(p=>p.id==State.gateKeeper);var avatar=UnityEngine.Object.FindObjectsOfType<HorrorGame.Online.OnlineAvatarView>().FirstOrDefault(a=>a.peerId==State.gateKeeper);if(avatar)StoryArrivalGesture.PlayRemote(avatar.transform,3);else StoryArrivalGesture.EchoAt(peer!=null?peer.position:bindings.gateArrival.position,3);}}
 }
}
