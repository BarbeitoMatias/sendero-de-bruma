using UnityEngine;
namespace Sendero.Story {
 public sealed class StoryWorldTarget:MonoBehaviour {
  public string id,prompt; public float radius=2.4f; public bool area; public int index; public Transform focus;
 }
 [System.Serializable] public sealed class StoryConversation {
  public string key,after; public int owner=-1,scene,start,end,line,page,phrase; public float age; public bool active,responseSpoken;
 }
 [System.Serializable] public sealed class StoryFrame {
  public bool deerBraking;public double deerAt,deerReactAt;public Vector3 deerCenter,deerDirection; public string run; public StoryProgress progress; public StoryConversation[] conversations;
  public bool roadsideReady,roadsideAssisting;
  public Vector3 elderPosition; public Quaternion elderRotation=Quaternion.identity;
  public double doorRevealAt,impactAt; public bool elderVisible,elderWalking,fridgeOpen,vehicleStopping,automaticDialogue; public int clapCount,knockCount,doorMask,impact,impactOwner=-1;
 }
}
