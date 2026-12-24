#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;using System.IO;using System.Linq;using System.Collections.Generic;using UnityEngine;using HorrorGame.Online;
namespace Sendero.Story {
 public sealed class StoryNetworkProbe:MonoBehaviour {
  [Serializable]class Report{public bool finished,passed,host,connected,seated,snapshot,earlyGateRejected,disconnectObserved,heldBagVisible,heldDrinkVisible,clapObserved,knockObserved,impactObserved,leftCarObserved,gestureObserved,responseSpokenObserved,responseTurnVisible,automaticDialogueObserved,responseOptionHidden,normalDialogueComplete;public int desired,localId,roster,acks,radioPhrases,normalResponsePhrases,normalRevealedPhrases;public float minimumNormalHold;public List<string> normalPhraseTexts=new List<string>(),normalPhraseHolds=new List<string>();public string phase,status,rosterReady,error,attachment,scope="Actual Mirror/Telepathy peers in separate local processes. Initial shared story/vehicle seats, rejected out-of-order command and roster update on departure. Not a complete multiplayer playthrough.";}
  Report report;string output;int desired;bool host,full;float until,nextAck,started,leaveAt,nextProgress;bool initialized,acked,departed,completed;int initialMaximum=-1;SenderoStoryNetwork net;StoryDirector director;HashSet<int> acknowledgements=new HashSet<int>();
  string normalKey="",normalText="";float normalFullyRevealedAt=-1;bool normalCompleted;
  [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]static void Bootstrap(){var args=Environment.GetCommandLineArgs();if(!args.Contains("--story-network-probe"))return;new GameObject("Temporary standalone network verification").AddComponent<StoryNetworkProbe>();}
  void Start(){var args=Environment.GetCommandLineArgs();desired=2;for(int i=0;i<args.Length;i++){if(args[i]=="--story-peer-count"&&i+1<args.Length)int.TryParse(args[++i],out desired);if(args[i]=="--story-report"&&i+1<args.Length)output=args[++i];}full=args.Contains("--story-full-probe");host=args.Contains("-km66-host");if(string.IsNullOrEmpty(output))output=Path.Combine(Application.persistentDataPath,"story-network-probe.json");report=new Report{host=host,desired=desired};until=Time.unscaledTime+(full?360:65);Save();}
  void Update(){if(completed)return;try{net=SenderoStoryNetwork.Instance;director=StoryDirector.Instance;if(!net||!director)return;if(!initialized){net.CommandReceived+=Command;initialized=true;}if(Time.unscaledTime>until)throw new Exception("Peer/bootstrap timeout: "+net.Status+" count="+net.Peers.Count+" phase="+(director.State==null?"Lobby":director.State.phase.ToString()));
   if(host&&!director.Active&&net.IsOnline&&net.Peers.Count==desired&&net.Peers.All(p=>p.ready)){director.verificationLineSeconds=full?0:.15f;if(!director.StartStory(StoryMode.Cooperative))throw new Exception("Cooperative start rejected: "+director.diagnostic);started=Time.unscaledTime;if(full)new GameObject("Temporary full cooperative flow").AddComponent<StoryCooperativePlayProbe>();}
   if(Time.unscaledTime>=nextProgress){nextProgress=Time.unscaledTime+1;report.phase=director.State==null?"none":director.State.phase.ToString();report.status=net.Status;report.rosterReady=string.Join(",",net.Peers.Select(p=>p.id+":"+p.ready));Save();}if(!director.Active)return;report.localId=net.LocalId;report.roster=director.State.actors.Count;report.connected=net.IsOnline;report.snapshot=report.snapshot||(director.State.mode==StoryMode.Cooperative&&director.State.actors.Count==desired&&director.State.actors.Select(a=>a.id).Distinct().Count()==desired);if(initialMaximum<0&&director.State.actors.Count==desired)initialMaximum=director.State.actors.Max(a=>a.id);report.seated=report.seated||director.bindings.occupants.LocalPlayerSeated;report.earlyGateRejected=!director.State.gateOpen&&director.State.phase==StoryPhase.Travel;
   var localActor=OnlineSession.Current.ActorForStory(net.LocalId);var held=localActor?localActor.HeldObject:null;report.attachment=OnlineSession.Current.StoryAttachmentDiagnostics;report.leftCarObserved|=director.State.phase>=StoryPhase.FrontDoor&&!director.bindings.occupants.LocalPlayerSeated&&!localActor.VehiclePocketed;report.heldBagVisible|=held&&director.bindings.bags.Any(b=>b==held.transform);report.heldDrinkVisible|=held&&director.bindings.drinks.Any(b=>b==held.transform);var localGesture=director.bindings.player.GetComponent<StoryArrivalGesture>();var remoteGesture=UnityEngine.Object.FindObjectsOfType<OnlineAvatarView>().Where(a=>a.peerId==director.State.gateKeeper).Select(a=>a.GetComponent<StoryArrivalGesture>()).FirstOrDefault();report.gestureObserved|=director.State.gateKeeper==net.LocalId?(localGesture&&localGesture.Bursts>=2):(remoteGesture&&remoteGesture.Bursts>=2);report.clapObserved|=director.frame.clapCount>=2;report.knockObserved|=director.frame.knockCount>=2;report.impactObserved|=director.frame.impact>0;
   if(full){if(director.State.phase==StoryPhase.Complete){report.finished=true;var mine=director.State.actors.Single(a=>a.id==net.LocalId);report.passed=report.snapshot&&report.seated&&report.leftCarObserved&&report.responseSpokenObserved&&report.responseTurnVisible&&report.automaticDialogueObserved&&report.responseOptionHidden&&report.normalDialogueComplete&&report.radioPhrases==5&&report.normalResponsePhrases==2&&report.normalRevealedPhrases==7&&report.gestureObserved&&report.clapObserved&&report.knockObserved&&report.impactObserved&&((mine.tasks&StoryTasks.Luggage)==0||report.heldBagVisible)&&((mine.tasks&StoryTasks.Drink)==0||report.heldDrinkVisible)&&director.State.actors.All(a=>a.tasks!=0&&a.tasks==a.completedTasks);report.scope="Actual connected local processes: five radio phrases and two first-player reply phrases observed at normal speed, automatically, without Confirm/RevealAll; each fully revealed and held before change (100 ms transport allowance). Remaining narrative/task flow uses accelerated subtitle timing and host-controlled physical setup. Not human movement, remote internet or complete cinematic acceptance.";if(!report.passed)report.error="Final state, normal automatic phrase playback or local held-object verification failed. "+report.attachment;completed=true;Save();}return;}
   if(!host&&report.snapshot&&report.seated&&report.earlyGateRejected&&Time.unscaledTime>=nextAck){nextAck=Time.unscaledTime+.5f;if(!acked){net.SendCommand("use","gate-open",0);acked=true;}else net.SendCommand("qa-ack","initial-state",desired);Save();}
   if(host){report.acks=acknowledgements.Count;if(report.snapshot&&report.seated&&acknowledgements.Count==desired-1&&leaveAt==0){leaveAt=Time.unscaledTime+2;Save();}if(leaveAt>0&&Time.unscaledTime>=leaveAt){report.disconnectObserved=director.State.actors.Count==desired-1&&net.Peers.Count==desired-1;if(report.disconnectObserved){report.finished=true;report.passed=report.connected&&report.seated&&report.earlyGateRejected&&report.acks==desired-1;completed=true;Save();}}}
   else if(acked){int maximum=initialMaximum;if(net.LocalId==maximum&&!departed&&Time.unscaledTime>nextAck+2){departed=true;} // Explicit departure is coordinated below after all acknowledgements.
    if(!departed&&Time.unscaledTime-started>10&&started>0){}
    if(started==0)started=Time.unscaledTime;
    if(net.LocalId==maximum&&Time.unscaledTime-started>7){report.finished=true;report.passed=report.connected&&report.snapshot&&report.seated&&report.earlyGateRejected;Save();completed=true;net.Leave();}
    else if(director.State.actors.Count==desired-1){report.disconnectObserved=true;report.finished=true;report.passed=report.connected&&report.seated&&report.earlyGateRejected;completed=true;Save();}
   }
  }catch(Exception e){report.error=e.ToString();report.finished=true;report.passed=false;completed=true;Save();}}
  // All Update calls (including the director's Show and the presenter's typewriter) have
  // completed before observing. This avoids mistaking component update order for a cut.
  void LateUpdate(){if(!full||completed||!director||!director.Active)return;try{ObserveNormalDialogue();}catch(Exception e){report.error=e.ToString();report.finished=true;report.passed=false;completed=true;Save();}}
  void ObserveNormalDialogue(){
   if(normalCompleted)return;
   var c=director.frame.conversations?.FirstOrDefault(x=>x.active&&x.scene==1);
   bool observed=c!=null&&c.line<=1;
   string key=observed?c.key+":"+c.line+":"+c.phrase:"";
   if(key!=normalKey){
    FinishNormalPhrase();
    normalKey=key;normalFullyRevealedAt=-1;
    if(!observed){
     if(report.radioPhrases>0){
      if(report.radioPhrases!=5||report.normalResponsePhrases!=2||report.normalRevealedPhrases!=7)throw new Exception("Normal automatic radio/reply sequence skipped a phrase: radio="+report.radioPhrases+", reply="+report.normalResponsePhrases+", revealed="+report.normalRevealedPhrases);
      normalCompleted=report.normalDialogueComplete=true;Save();
     }
     return;
    }
    normalText=director.ConversationText(c);
    if(c.line==0)report.radioPhrases++;else report.normalResponsePhrases++;
    report.normalPhraseTexts.Add(key+" | "+normalText);Save();
   }
   if(!observed)return;
   var presenter=director.bindings.dialogue;
   if(!director.frame.automaticDialogue||director.ManualDialogue)throw new Exception("Initial dialogue is not automatic: "+key);
   report.automaticDialogueObserved=true;
   if(presenter.IsResponse||presenter.choiceAvailable||presenter.optionPanel&&presenter.optionPanel.alpha>.01f)throw new Exception("Automatic phrase exposed a response/next option: "+key);
   if(!presenter.canvas||!presenter.canvas.enabled||presenter.CurrentText!=normalText)throw new Exception("Automatic phrase not visible in presenter: "+key+" expected="+normalText+" visible="+presenter.CurrentText);
   if(c.line==1){if(!c.responseSpoken)throw new Exception("Automatic player reply still awaits a choice: "+key);report.responseSpokenObserved=true;report.responseTurnVisible=true;report.responseOptionHidden=true;}
   if(presenter.IsFullyRevealed&&normalFullyRevealedAt<0)normalFullyRevealedAt=Time.unscaledTime;
  }
  void FinishNormalPhrase(){
   if(string.IsNullOrEmpty(normalKey))return;
   if(normalFullyRevealedAt<0)throw new Exception("Normal phrase changed before it was fully revealed: "+normalKey+" | "+normalText);
   float hold=Time.unscaledTime-normalFullyRevealedAt;
   // Snapshots can move a remote presentation boundary by one 100 ms broadcast interval.
   if(hold+.1f<Mathf.Max(.5f,director.automaticReadHold))throw new Exception("Normal phrase had insufficient reading hold: "+normalKey+" hold="+hold);
   report.minimumNormalHold=report.normalRevealedPhrases==0?hold:Mathf.Min(report.minimumNormalHold,hold);
   report.normalRevealedPhrases++;report.normalPhraseHolds.Add(normalKey+" | hold="+hold.ToString("F3",System.Globalization.CultureInfo.InvariantCulture)+"s");
  }
  void Command(int id,string action,string target,int value){if(host&&action=="qa-ack"&&value==desired&&id!=net.LocalId)acknowledgements.Add(id);}
  void Save(){Directory.CreateDirectory(Path.GetDirectoryName(output));File.WriteAllText(output,JsonUtility.ToJson(report,true));}
  void OnDestroy(){if(net&&initialized)net.CommandReceived-=Command;}
 }
}
#endif
