// NEW standalone input wiring for the recovered doors. No original game UI/network required.
using UnityEngine;
public sealed class SenderoDoorInteraction:MonoBehaviour {
 public Camera view;public float maximumDistance=3.2f;public SenderoDoor target;
 [System.NonSerialized]public int presses,successfulUses;public string lastUsed="";
 void Update(){target=null;var gm=GameManager.instance;if(!view||!gm||gm.isPaused)return;
  if(Physics.Raycast(view.transform.position,view.transform.forward,out var hit,maximumDistance,~0,QueryTriggerInteraction.Ignore)){var d=hit.collider.GetComponentInParent<SenderoDoor>();if(d&&hit.distance<=d.interactionDistance)target=d;}
  if((Input.GetKeyDown(KeyCode.E)||Input.GetMouseButtonDown(0)||(UnityEngine.InputSystem.Keyboard.current!=null&&UnityEngine.InputSystem.Keyboard.current.eKey.wasPressedThisFrame))&&target){presses++;if(target.Interact()){successfulUses++;lastUsed=target.displayName;}}
 }
 void OnGUI(){if(!target||GameManager.instance.isPaused)return;var r=new Rect(Screen.width*.5f-180,Screen.height-73,360,34);GUI.Box(r,target.InteractionPrompt);}
}
