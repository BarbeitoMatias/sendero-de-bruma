// Local static recovered Marcus body. No runtime animation, bone or camera writer.
using UnityEngine;
[DefaultExecutionOrder(300)]public sealed class SenderoScratchBody:MonoBehaviour {
 public Transform model;public Animator animator;public CharacterController capsule;public SenderoVehiclePlayerBridge bridge;public SkinnedMeshRenderer bodySkin;public Mesh fullMesh,firstPersonMesh;
 // Historical fields kept readable by archived QA; animations are removed.
 public float standingHeight=1.65f;public int animationState;public float measuredSpeed;public bool visible;public Transform crouchPivot;public float crouchEyeOffset;public Vector3 standingHeadPosition;
#if UNITY_EDITOR
 [System.NonSerialized]public bool diagnosticMotion;
#endif
 RaycastHit[] hits=new RaycastHit[16];
 void Awake(){if(bodySkin&&firstPersonMesh)bodySkin.sharedMesh=firstPersonMesh;}
 void Update(){if(!model||!capsule||!bridge)return;bool service=bridge.vehiclePlayer&&(bridge.vehiclePlayer.ServiceReachActive||bridge.vehiclePlayer.WorkstationActive||bridge.vehiclePlayer.ServiceViewLocked);visible=!(bridge.occupants&&bridge.occupants.LocalPlayerSeated)&&!service;model.gameObject.SetActive(visible);}
 void LateUpdate(){if(!visible||!model||!capsule)return;float foot=capsule.center.y-capsule.height*.5f-capsule.skinWidth*.5f;if(capsule.isGrounded){int n=Physics.RaycastNonAlloc(transform.position+Vector3.up*.1f,Vector3.down,hits,capsule.height*.5f+.45f,Physics.DefaultRaycastLayers,QueryTriggerInteraction.Ignore);float nearest=float.PositiveInfinity;for(int i=0;i<n;i++){var h=hits[i];if(h.transform.IsChildOf(transform)||h.distance>=nearest)continue;nearest=h.distance;foot=transform.InverseTransformPoint(h.point).y;}}model.localPosition=new Vector3(0,foot,-.08f);}
 void OnDisable(){if(bodySkin&&fullMesh)bodySkin.sharedMesh=fullMesh;}
}
