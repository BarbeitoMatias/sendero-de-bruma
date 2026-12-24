#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;using System.Linq;using System.IO;using UnityEngine;
namespace Sendero.Story {
 [DefaultExecutionOrder(4000)]public sealed class StoryDeerProbe:MonoBehaviour {
  [Serializable]class Report{public bool finished,passed,seated,look,animated,sound,cleared,noRepeat,noCollision,brakeObserved,brakeReleased,stoppedThroughout=true;public int starts;public float minimumDistance,lookError,maximumCrossingSpeed,approachSpeed,scale;public string error,scope="Controlled physical car approach; real service-brake stop before close recovered animated deer, camera/audio/collider checks. No full human driving claim.";}
  public float testSpeedKph=25;public string scenario="normal";
  [Serializable]class ReactionReport{public bool noEarlyCamera=true,noEarlyBrake=true,noEarlySound=true,movingBeforeReaction,stoppedAfterReaction;public int preReactionSamples;public float firstVisibleSpeed,reactionAge,reactionLateral,testSpeed,vehicleMaximum,speedAtReaction,speedAtCenter=-1,spatialSpeedAtCenter,verticalSpeedAtCenter,hoodGap=-99,soundHeadAngle=-1,soundDelay,rootDistanceError;public string scenario;}
  ReactionReport reaction=new ReactionReport();
  StoryDeerCrossing c;StoryDirector d;Report r=new Report();float begun,until;bool initialized,done,shot,reacted,earlyShot;string output;Vector3 boneBefore;Transform bone;bool standalone;
  [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]static void Boot(){if(Environment.GetCommandLineArgs().Contains("--story-deer-probe"))new GameObject("Temporary deer network QA").AddComponent<StoryDeerProbe>();}
  void Start(){c=FindObjectOfType<StoryDeerCrossing>();d=StoryDirector.Instance;until=Time.unscaledTime+60;var args=Environment.GetCommandLineArgs();standalone=args.Contains("--story-deer-probe");int speed=Array.IndexOf(args,"--story-deer-speed");if(speed>=0){if(args[speed+1]=="max")testSpeedKph=-1;else if(args[speed+1]=="coast"||args[speed+1]=="brake"||args[speed+1]=="stopped")scenario=args[speed+1];else testSpeedKph=float.Parse(args[speed+1],System.Globalization.CultureInfo.InvariantCulture);}reaction.scenario=scenario;reaction.vehicleMaximum=d.bindings.car.maxSpeedKph;reaction.testSpeed=testSpeedKph<0?reaction.vehicleMaximum:testSpeedKph;int at=Array.IndexOf(args,"--story-report");output=at>=0?args[at+1]:Path.Combine(Application.dataPath,"../Evidence/deer-hood-"+(testSpeedKph<0?"max":scenario)+".json");r.scope="Controlled car approach, optional coasting/manual brake before animal arrives; bonnet-relative crossing, geometry gap, head-aligned sting and reactive stop. Not human/Internet acceptance; detail in companion reaction.json.";}
  void Update(){if(done)return;try{if(Time.unscaledTime>until)throw new Exception("Deer verification timed out");var net=SenderoStoryNetwork.Instance;
   if(!initialized&&(!standalone||net&&net.IsOnline&&net.Peers.Count==2&&net.Peers.All(x=>x.ready))){if(d.Authority){Need(d.StartStory(standalone?StoryMode.Cooperative:StoryMode.Solo),"Start rejected");d.State.phase=StoryPhase.Detour;var b=d.bindings;var point=c.triggerPoint.position-c.roadForward*(scenario=="stopped"?4:18);point.y=Terrain.activeTerrain.SampleHeight(point)+Terrain.activeTerrain.transform.position.y+.4f;b.car.body.position=point;b.car.body.rotation=Quaternion.LookRotation(c.roadForward);b.car.SetHandbrake(false);if(scenario=="stopped")b.car.SetStoryBrake(1);}initialized=true;begun=Time.unscaledTime;}
   if(!initialized)return;
   bool early=scenario=="stopped"||scenario!="normal"&&d.frame.deerAt>0&&c.Clock>=d.frame.deerAt-.15;
   if(d.Authority&&early&&scenario=="brake"&&!c.Braking)d.bindings.car.SetStoryBrake(1);
   if(d.Authority&&!early&&Time.unscaledTime-begun<6&&!c.Braking&&(d.frame.deerAt<=0||c.Clock<d.frame.deerReactAt)){d.bindings.car.body.velocity=c.roadForward*(reaction.testSpeed/3.6f);d.bindings.car.GetComponentInChildren<HorrorGame.Vehicles.Peugeot504DashboardControls>().SetHeadlights(true);}
  }catch(Exception e){Fail(e);}}
  void LateUpdate(){if(done||!initialized)return;try{r.seated|=d.bindings.occupants.LocalPlayerSeated;r.starts=c.starts;r.brakeObserved|=c.Braking;if(c.starts==0)r.approachSpeed=Mathf.Max(r.approachSpeed,d.bindings.car.SpeedKph);
   if(c.Running){r.sound|=c.sting.isPlaying;r.maximumCrossingSpeed=Mathf.Max(r.maximumCrossingSpeed,d.bindings.car.SpeedKph);r.stoppedThroughout&=d.bindings.car.SpeedKph<.8f;r.scale=c.deer.transform.localScale.x;
    if(c.sting.isPlaying&&reaction.soundHeadAngle<0){reaction.soundHeadAngle=c.HeadAngle;reaction.soundDelay=(float)(c.Clock-d.frame.deerReactAt);}
    Vector3 forward=Vector3.ProjectOnPlane(d.bindings.car.transform.forward,Vector3.up).normalized;Vector3 delta=c.deer.transform.position-d.bindings.car.transform.position;float side=Mathf.Abs(Vector3.Dot(delta,Vector3.Cross(Vector3.up,forward)));reaction.rootDistanceError=Mathf.Max(reaction.rootDistanceError,Mathf.Abs(Vector3.Dot(delta,forward)-c.minimumLead));
    if(side<.45f&&reaction.speedAtCenter<0){reaction.spatialSpeedAtCenter=d.bindings.car.SpeedKph;reaction.verticalSpeedAtCenter=Mathf.Abs(d.bindings.car.body.velocity.y)*3.6f;reaction.speedAtCenter=Vector3.ProjectOnPlane(d.bindings.car.body.velocity,Vector3.up).magnitude*3.6f;float nearest=999;foreach(var skin in c.deer.GetComponentsInChildren<SkinnedMeshRenderer>()){var mesh=new Mesh();skin.BakeMesh(mesh);foreach(var v in mesh.vertices)nearest=Mathf.Min(nearest,Vector3.Dot(skin.transform.TransformPoint(v)-d.bindings.car.transform.position,forward));Destroy(mesh);}reaction.hoodGap=nearest-c.hoodFront;}
    if(reaction.firstVisibleSpeed==0)reaction.firstVisibleSpeed=d.bindings.car.SpeedKph;
    if(c.Clock<d.frame.deerReactAt-.035){reaction.preReactionSamples++;reaction.movingBeforeReaction|=d.bindings.car.SpeedKph>reaction.testSpeed*.6f;reaction.noEarlyCamera&=!c.Looking;reaction.noEarlyBrake&=!c.Braking;reaction.noEarlySound&=!c.sting.isPlaying;
#if UNITY_EDITOR
     if(!earlyShot&&c.Clock>d.frame.deerAt+.25){earlyShot=true;ScreenCapture.CaptureScreenshot(Path.Combine(Application.dataPath,"../Evidence/deer-reaction-before.png"));}
#endif
    }
    if(c.Braking&&!reacted){reacted=true;reaction.speedAtReaction=d.bindings.car.SpeedKph;reaction.reactionAge=(float)(c.Clock-d.frame.deerAt);reaction.reactionLateral=side;}
#if UNITY_EDITOR
    if(!shot&&c.Clock>d.frame.deerAt+.8){shot=true;ScreenCapture.CaptureScreenshot(Path.Combine(Application.dataPath,"../Evidence/deer-crossing.png"));}
#endif
    var transforms=c.deer.GetComponentsInChildren<Transform>();if(!bone){bone=transforms.FirstOrDefault(t=>t.name.Contains("Leg")||t.name.Contains("Knee"));if(!bone)bone=transforms.Last();boneBefore=bone.localEulerAngles;}
    r.animated|=Quaternion.Angle(Quaternion.Euler(boneBefore),bone.localRotation)>.1f;
    if(c.Looking){float angle=Vector3.Angle(d.bindings.player.vehiclePlayer.eyes.transform.forward,c.head.position-d.bindings.player.vehiclePlayer.eyes.transform.position);r.look|=angle<3;r.lookError=angle;}
   }
   if(reacted&&c.Braking&&d.bindings.car.SpeedKph<.8f)reaction.stoppedAfterReaction=true;
   if(c.starts>0&&c.Clock>d.frame.deerAt+c.runSeconds+.8f){r.brakeReleased=!c.Braking&&(!d.Authority||d.bindings.car.StoryBrakeOverride==(scenario=="brake"||scenario=="stopped"?1:0));r.cleared=!c.deer.activeSelf&&!c.Looking;r.noCollision=c.deer.GetComponentsInChildren<Collider>(true).Length==0;r.minimumDistance=c.ClosestCarDistance;r.noRepeat=c.starts==1;r.finished=true;r.passed=r.seated&&r.look&&r.animated&&r.sound&&r.cleared&&r.noRepeat&&r.noCollision&&r.brakeObserved&&r.brakeReleased&&reaction.stoppedAfterReaction&&reaction.noEarlyCamera&&reaction.noEarlyBrake&&reaction.noEarlySound&&reaction.preReactionSamples>0&&reaction.hoodGap>.1f&&reaction.hoodGap<1.5f&&reaction.rootDistanceError<.1f&&reaction.soundHeadAngle<=28&&reaction.speedAtCenter>=0&&(!d.Authority||reaction.speedAtCenter<1)&& (scenario!="normal"||reaction.movingBeforeReaction)&& (scenario=="normal"||reaction.speedAtReaction<reaction.testSpeed*.95f);done=true;if(!r.passed)r.error="Bonnet gap, early braking/coasting, head cue or stop timing assertion failed";Save();}
  }catch(Exception e){Fail(e);}}
  void Need(bool value,string message){if(!value)throw new Exception(message);}void Fail(Exception e){r.finished=true;r.passed=false;r.error=e.ToString();done=true;Save();}void Save(){Directory.CreateDirectory(Path.GetDirectoryName(output));File.WriteAllText(output,JsonUtility.ToJson(r,true));File.WriteAllText(Path.ChangeExtension(output,"reaction.json"),JsonUtility.ToJson(reaction,true));}
 }
}
#endif
