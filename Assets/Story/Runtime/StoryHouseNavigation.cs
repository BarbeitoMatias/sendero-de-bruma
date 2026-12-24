using System.Linq;using System.Collections.Generic;using UnityEngine;using UnityEngine.AI;
namespace Sendero.Story {
 // Navigation is built from the existing physical house; no geometry or controller is replaced.
 public sealed class StoryHouseNavigation:MonoBehaviour {
  public NavMeshData baked;public NavMeshData Data=>data;NavMeshData data;NavMeshDataInstance instance;public NavMeshAgent agent;public bool Ready=>instance.valid;
  public bool Build(Transform house,Transform actor){Halt();RemovePreview();
   var sources=new List<NavMeshBuildSource>();
   foreach(var c in house.GetComponentsInChildren<Collider>(true)){
    if(!c.enabled||c.isTrigger||c.transform.IsChildOf(actor)||c.GetComponentInParent<SenderoDoor>()||c.transform.GetComponentsInParent<Transform>().Any(t=>t.name.ToLowerInvariant().Contains("door")))continue;
    if(c is MeshCollider m&&m.sharedMesh)sources.Add(new NavMeshBuildSource{shape=NavMeshBuildSourceShape.Mesh,sourceObject=m.sharedMesh,transform=m.transform.localToWorldMatrix,area=0});
    else if(c is BoxCollider b)sources.Add(new NavMeshBuildSource{shape=NavMeshBuildSourceShape.Box,size=b.size,transform=b.transform.localToWorldMatrix*Matrix4x4.Translate(b.center),area=0});
   }
   if(sources.Count==0)return false;var settings=NavMesh.GetSettingsByID(0);settings.agentRadius=.22f;settings.agentHeight=1.7f;settings.agentClimb=.36f;settings.agentSlope=48;settings.overrideVoxelSize=true;settings.voxelSize=.08f;
   data=baked?baked:NavMeshBuilder.BuildNavMeshData(settings,sources,new Bounds(house.position+Vector3.up*2,new Vector3(55,24,45)),Vector3.zero,Quaternion.identity);
   if(!data)return false;instance=NavMesh.AddNavMeshData(data);agent=actor.GetComponent<NavMeshAgent>();if(!agent)agent=actor.gameObject.AddComponent<NavMeshAgent>();agent.enabled=false;agent.radius=.22f;agent.height=1.7f;agent.speed=1;agent.angularSpeed=240;agent.acceleration=5;agent.stoppingDistance=.16f;return true;
  }
  public void RemovePreview(){if(instance.valid)instance.Remove();}
  public bool Go(Vector3 destination){if(!Ready)return false;if(!agent.enabled){if(!NavMesh.SamplePosition(agent.transform.position,out var start,2,NavMesh.AllAreas))return false;agent.transform.position=start.position;agent.enabled=true;}if(!NavMesh.SamplePosition(destination,out var end,1.5f,NavMesh.AllAreas))return false;return agent.SetDestination(end.position);}
  public bool Arrived=>agent&&agent.enabled&&!agent.pathPending&&agent.pathStatus==NavMeshPathStatus.PathComplete&&agent.remainingDistance<=.24f;
  public void Halt(){if(agent&&agent.enabled){agent.ResetPath();agent.enabled=false;}}
  void OnDestroy(){if(instance.valid)instance.Remove();if(data&&!baked)Destroy(data);}
 }
}
