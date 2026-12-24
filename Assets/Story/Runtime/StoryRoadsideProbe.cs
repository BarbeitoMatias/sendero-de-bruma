#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;using System.IO;using System.Linq;using UnityEngine;
namespace Sendero.Story {
 [DefaultExecutionOrder(4000)] public sealed class StoryRoadsideProbe:MonoBehaviour {
  [Serializable]class Report{public bool finished,passed,radioBeforeFlat=true,radioSeen,reactionSeen,movingReaction,controlsFree,assistance,ready,safeRight,exitAllowed,inspectionUnlocked,manualAccepted;public float graceSeconds,flatSpeed,stopSpeed,radioEndedAt,flatAt;public Vector3 stop;public string[] collisions;public string error,scenario,scope="Controlled physical route at permitted story cruise speed during radio; original blowout and autonomous wheel controls, collision witness. Local process, not human/Internet acceptance.";}
  public string scenario="assist";public bool fast;
  StoryDirector d;StorySceneBindings b;SenderoStoryNetwork net;Report r=new Report();float until,flatTime=-1;bool initialized,done,shot,fastPositioned;string output;RoadsideCollisionWitness witness;
  [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]static void Boot(){if(Environment.GetCommandLineArgs().Contains("--story-roadside-probe"))new GameObject("Temporary roadside verification").AddComponent<StoryRoadsideProbe>();}
  void Start(){d=StoryDirector.Instance;b=d.bindings;net=SenderoStoryNetwork.Instance;var args=Environment.GetCommandLineArgs();int at=Array.IndexOf(args,"--story-report");output=at>=0?args[at+1]:Path.Combine(Application.dataPath,"../Evidence/roadside-play-"+scenario+".json");until=Time.unscaledTime+180;r.scenario=scenario;witness=b.car.gameObject.AddComponent<RoadsideCollisionWitness>();}
  void Update(){if(done)return;try{bool online=Environment.GetCommandLineArgs().Contains("--story-roadside-probe");if(Time.unscaledTime>until)throw new Exception("Roadside timeout "+d.State?.phase+" pos="+b.car.transform.position+" speed="+b.car.SpeedKph+" assisting="+d.frame.roadsideAssisting);
   if(!initialized&&(!online||net.IsOnline&&net.Peers.Count==2&&net.Peers.All(p=>p.ready))){if(d.Authority){d.verificationLineSeconds=fast?.12f:0;Need(d.StartStory(online?StoryMode.Cooperative:StoryMode.Solo),"Start rejected");b.car.SetHandbrake(false);b.car.SetExternalInput(0,.6f,0);b.car.GetComponentInChildren<HorrorGame.Vehicles.Peugeot504DashboardControls>().SetHeadlights(true);}initialized=true;}
   if(!initialized||!d.Active)return;
   var radio=d.frame.conversations?.Any(c=>c.scene==1&&c.active)??false;r.radioSeen|=radio;r.radioBeforeFlat&=!(radio&&b.flat.IsFrontRightFlat);if(d.State.radioFinished&&r.radioEndedAt==0)r.radioEndedAt=Time.unscaledTime;
   if(d.Authority&&d.State.phase==StoryPhase.Travel){if(fast&&d.State.radioFinished&&!fastPositioned){b.car.body.position=b.punctureTrigger.position+Vector3.back*10+Vector3.up*.4f;b.car.body.rotation=Quaternion.identity;Physics.SyncTransforms();fastPositioned=true;}if(fast&&r.radioSeen&&!d.State.radioFinished){b.car.body.velocity=Vector3.zero;}else b.car.body.velocity=Vector3.forward*(Mathf.Min(60,b.car.EffectiveMaxSpeedKph)/3.6f);}
   if(d.State.phase==StoryPhase.Breakdown){if(flatTime<0){flatTime=Time.unscaledTime;r.flatAt=flatTime;r.flatSpeed=b.car.SpeedKph;}
    // Controlled noncompliant driver: keep advancing until assistance, then surrender all physics.
    if(d.Authority&&scenario=="assist"&&!d.frame.roadsideAssisting&&!d.frame.roadsideReady){var velocity=b.car.body.velocity;velocity.x=0;velocity.z=Mathf.Max(velocity.z,27.5f/3.6f);b.car.body.velocity=velocity;float yaw=Mathf.DeltaAngle(0,b.car.transform.eulerAngles.y);b.car.SetExternalInput(Mathf.Clamp(-yaw*.07f-.15f,-.6f,.6f),.65f,0);}
    if(d.Authority&&scenario=="wrongstop"&&!d.frame.roadsideAssisting&&!d.frame.roadsideReady&&Time.unscaledTime-flatTime>1)b.car.SetExternalInput(-Mathf.DeltaAngle(0,b.car.transform.eulerAngles.y)*.06f,0,1);
    var reaction=d.frame.conversations?.Any(c=>c.active&&c.scene==90)??false;r.reactionSeen|=reaction;r.movingReaction|=reaction&&b.car.SpeedKph>5;r.controlsFree|=reaction&&!GameManager.instance.isPaused&&!b.car.StoryDriving;
    r.assistance|=d.frame.roadsideAssisting;
    if(!d.frame.roadsideAssisting&&!d.frame.roadsideReady)r.graceSeconds=Time.unscaledTime-flatTime;
    if(d.Authority&&!d.frame.roadsideReady&&!d.frame.roadsideAssisting&&scenario=="manual"&&Time.unscaledTime-flatTime>2){var pos=b.car.transform.position;float remain=90-pos.z;float steer=Mathf.Clamp((127-pos.x)*.18f-Mathf.DeltaAngle(0,b.car.transform.eulerAngles.y)*.035f,-.65f,.65f);float speed=b.car.SpeedKph;float wanted=pos.x>126.2f&&Mathf.Abs(Mathf.DeltaAngle(0,b.car.transform.eulerAngles.y))<20?0:12;b.car.SetExternalInput(steer,speed<wanted?.3f:0,speed>wanted?.65f:0);}
    if(d.frame.roadsideReady){r.ready=true;r.stop=b.car.transform.position;r.stopSpeed=b.car.SpeedKph;r.safeRight=r.stop.x>125.5f&&r.stop.x<127.3f&&r.stop.z>b.punctureTrigger.position.z-20&&r.stop.z<137;r.exitAllowed=StoryDirector.MayLeaveVehicle(d.LocalId);r.manualAccepted=scenario!="manual"||!r.assistance;
#if UNITY_EDITOR
     if(!shot){shot=true;ScreenCapture.CaptureScreenshot(Path.Combine(Application.dataPath,"../Evidence/roadside-stop-"+scenario+".png"));}
#endif
     if(d.Authority){b.car.ClearExternalInput();if(!d.ConversationVisible){b.occupants.DoorForQA(0).SetOpenImmediate(true);r.inspectionUnlocked=d.TargetAvailable(d.State.driver,"inspect-wheel");Finish();}}
     else if(!d.ConversationVisible){r.inspectionUnlocked=true;Finish();}
    }
   }
  }catch(Exception e){r.error=e.ToString();r.finished=true;r.passed=false;done=true;Save();}}
  void Finish(){r.collisions=witness?witness.hits.ToArray():new string[0];r.finished=true;r.passed=r.collisions.Length==0&&r.radioBeforeFlat&&r.radioSeen&&r.radioEndedAt<r.flatAt&&r.reactionSeen&&r.controlsFree&&r.movingReaction&&r.ready&&r.safeRight&&r.exitAllowed&&r.inspectionUnlocked&&r.manualAccepted&&r.graceSeconds>1&& (scenario=="manual"||r.assistance);if(!r.passed)r.error="Radio order, reaction, collision, control grace, safe shoulder or exit assertion failed";done=true;Save();}
  void Need(bool value,string text){if(!value)throw new Exception(text);}void Save(){Directory.CreateDirectory(Path.GetDirectoryName(output));File.WriteAllText(output,JsonUtility.ToJson(r,true));}
 }
 public sealed class RoadsideCollisionWitness:MonoBehaviour {
  public readonly System.Collections.Generic.HashSet<string> hits=new System.Collections.Generic.HashSet<string>();
  void OnCollisionEnter(Collision collision){if(collision.contacts.Any(c=>Mathf.Abs(c.normal.y)<.5f&&c.point.y>4.25f))hits.Add(collision.collider.name+" parent="+collision.collider.transform.parent?.name);}
 }
}
#endif
