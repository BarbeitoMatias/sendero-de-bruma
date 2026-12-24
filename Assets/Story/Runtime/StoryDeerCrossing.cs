using UnityEngine;
using HorrorGame.Online;
namespace Sendero.Story {
 // New encounter staging; recovered Scratch Creek deer/rig/animation/audio.
 [DefaultExecutionOrder(3000)] public sealed class StoryDeerCrossing:MonoBehaviour {
  public StoryDirector director;public Transform triggerPoint;public Vector3 roadForward=Vector3.right;
  public GameObject deer;public Animator animator;public AudioSource sting,steps;
  public float triggerRadius=9,runSeconds=1.8f,halfCrossingWidth=11,minimumLead=3.5f;
  public float hoodFront=2.5f,headForwardOffset=.8f;public Transform head;
  public float HeadAngle=>head&&director?Vector3.Angle(director.bindings.car.transform.forward,Vector3.ProjectOnPlane(head.position-director.bindings.player.vehiclePlayer.eyes.transform.position,Vector3.up)):180;
  public int starts;public bool Looking{get;private set;}public float ClosestCarDistance{get;private set;}=999;
  SenderoStoryNetwork net;string run="";double observed,sounded;float nextSend;Vector3 previous;bool sampled,played,ownsBrake;float previousBrake,emergencyDeceleration;
  public bool Braking=>director&&director.frame.deerBraking;
  public double Clock=>net&&net.IsOnline?Mirror.NetworkTime.time:Time.unscaledTime;
  public bool Running=>director&&director.frame.deerAt>0&&Clock>=director.frame.deerAt&&Clock<director.frame.deerAt+runSeconds;
  void Start(){net=SenderoStoryNetwork.Instance;deer.SetActive(false);previous=director.bindings.car.transform.position;}
  void Update(){if(!director||!deer)return;net=SenderoStoryNetwork.Instance;var b=director.bindings;bool authority=!net||net.IsAuthority;
   if(authority){if(run!=director.frame.run){ReleaseBrake();run=director.frame.run;played=false;sampled=false;observed=0;}
    Vector3 p=b.car.transform.position;bool occupied=net?net.Peers.Exists(x=>x.seated):b.occupants.LocalPlayerSeated;
    Vector3 delta=p-previous;float t=delta.sqrMagnitude>.001f?Mathf.Clamp01(Vector3.Dot(triggerPoint.position-previous,delta)/delta.sqrMagnitude):0;
    float distance=Vector3.Distance(sampled?previous+delta*t:p,triggerPoint.position);
    bool approaching=Vector3.Dot(b.car.transform.forward,roadForward)>.3f;
    if(!played&&occupied&&approaching&&distance<triggerRadius&&(!director.Active||director.State.phase==StoryPhase.Detour))Begin();
    TickBrake();previous=p;sampled=true;
    if(!director.Active&&net&&net.IsOnline&&played&&Time.unscaledTime>=nextSend){nextSend=Time.unscaledTime+.1f;net.BroadcastSnapshot(JsonUtility.ToJson(director.frame));}
   }else if(net&&!string.IsNullOrEmpty(net.LastSnapshot)){var incoming=JsonUtility.FromJson<StoryFrame>(net.LastSnapshot);if(incoming!=null){director.frame.deerAt=incoming.deerAt;director.frame.deerReactAt=incoming.deerReactAt;director.frame.deerCenter=incoming.deerCenter;director.frame.deerDirection=incoming.deerDirection;director.frame.deerBraking=incoming.deerBraking;}}
   var f=director.frame;if(f.deerAt<=0){deer.SetActive(false);observed=0;return;}float age=(float)(Clock-f.deerAt);
   bool visible=age>=0&&age<runSeconds;deer.SetActive(visible);
   if(!visible){if(steps&&steps.isPlaying)steps.Stop();return;}
   if(observed!=f.deerAt){observed=f.deerAt;starts++;animator.Play("run",0,Mathf.Clamp01(age/runSeconds));if(steps)steps.Play();}
   // A vehicle-relative crossing remains at the bonnet even if the driver coasts or stops.
   // Every replica uses its replicated car, avoiding snapshot lag between car and animal.
   Vector3 forward=Vector3.ProjectOnPlane(b.car.transform.forward,Vector3.up).normalized;
   Vector3 center=b.car.transform.position+forward*minimumLead;Vector3 direction=Vector3.Cross(Vector3.up,forward).normalized;
   Vector3 point=center+direction*Mathf.Lerp(-halfCrossingWidth,halfCrossingWidth,age/runSeconds);
   var terrain=Terrain.activeTerrain;point.y=terrain.SampleHeight(point)+terrain.transform.position.y+.04f;
   deer.transform.SetPositionAndRotation(point,Quaternion.LookRotation(direction));ClosestCarDistance=Mathf.Min(ClosestCarDistance,Vector3.Distance(point,b.car.transform.position));
   if(Clock>=f.deerReactAt&&HeadAngle<=27&&sounded!=f.deerAt){sounded=f.deerAt;if(sting)sting.Play();}
  }
  void Begin(){played=true;var car=director.bindings.car;var f=director.frame;
   Vector3 forward=Vector3.ProjectOnPlane(car.transform.forward,Vector3.up).normalized;
   float headEntrySide=minimumLead*Mathf.Tan(25*Mathf.Deg2Rad)+headForwardOffset;
   float reactionAge=runSeconds*Mathf.Clamp01((halfCrossingWidth-headEntrySide)/(2*halfCrossingWidth));
   f.deerCenter=car.transform.position+forward*minimumLead;f.deerDirection=Vector3.Cross(Vector3.up,forward).normalized;
   f.deerAt=Clock+.25;f.deerReactAt=f.deerAt+reactionAge;ClosestCarDistance=999;
  }
  void TickBrake(){var f=director.frame;if(f.deerAt<=0||Clock<f.deerReactAt)return;var car=director.bindings.car;
   if(Clock>f.deerAt+runSeconds+.35f){if(ownsBrake)ReleaseBrake();return;}
   if(!ownsBrake){previousBrake=car.StoryBrakeOverride;ownsBrake=true;f.deerBraking=true;emergencyDeceleration=Mathf.Max(18,Vector3.ProjectOnPlane(car.body.velocity,Vector3.up).magnitude/.12f);}
   car.SetStoryBrake(1);
  }
  void FixedUpdate(){if(!ownsBrake||!director||!director.bindings.car.body)return;var body=director.bindings.car.body;var velocity=Vector3.ProjectOnPlane(body.velocity,Vector3.up);if(velocity.sqrMagnitude>.0001f)body.AddForce(-velocity.normalized*Mathf.Min(emergencyDeceleration,velocity.magnitude/Time.fixedDeltaTime),ForceMode.Acceleration);}
  void ReleaseBrake(){if(ownsBrake&&director&&director.bindings&&director.bindings.car)director.bindings.car.SetStoryBrake(previousBrake);ownsBrake=false;if(director)director.frame.deerBraking=false;}
  void OnDisable(){ReleaseBrake();Looking=false;if(deer)deer.SetActive(false);if(sting)sting.Stop();if(steps)steps.Stop();}
  void LateUpdate(){Looking=false;if(!director||!deer)return;var b=director.bindings;float age=(float)(Clock-director.frame.deerAt);float reactionAge=(float)(Clock-director.frame.deerReactAt);if(director.frame.deerAt<=0||reactionAge<0||age>runSeconds+.35f||!b.occupants.LocalPlayerSeated)return;
   float weight=Mathf.SmoothStep(0,1,reactionAge/.12f)*(1-Mathf.SmoothStep(0,1,(age-runSeconds)/.35f));
   Vector3 target=head?head.position:deer.transform.position+Vector3.up*1.15f;var eye=b.player.vehiclePlayer.eyes.transform;
   eye.rotation=Quaternion.Slerp(eye.rotation,Quaternion.LookRotation(target-eye.position),weight);Looking=weight>.95f;
  }
 }
}
