// Standalone port of recovered Scratch Creek Door motion/audio: original local poses,
// DOLocalRotate/DOLocalMove and original clips. Chapter locks, NPCs and Netcode are omitted.
using System;using UnityEngine;using DG.Tweening;
public sealed class SenderoDoor:MonoBehaviour {
 [Serializable]public class Leaf{public Transform hinge;public Vector3 closedEuler,openEuler,closedPosition,openPosition;public bool sliding;}
 public string displayName="Puerta";public Leaf[] leaves;public float duration=.5f,interactionDistance=2.6f;
 public AudioSource source;public AudioClip[] openSounds,closeSounds;public bool isOpen;public SenderoJuliaGreeting greeting;public SenderoDoorArrival arrival;public bool IsLocked=>(arrival&&!arrival.ReadyToOpen)||(greeting&&!greeting.CanUseDoor);
 public string InteractionPrompt=>!isOpen&&arrival&&!arrival.ReadyToOpen?arrival.Prompt:IsLocked?"Primero habla con Julia.":"E / clic · "+(isOpen?"Cerrar ":"Abrir ")+displayName;
 public bool Interact(){if(!isOpen&&arrival&&!arrival.ReadyToOpen)return arrival.TryKnock();return Toggle();}
 [NonSerialized]public int uses;[NonSerialized]public bool moving;int lastOpen=-1,lastClose=-1;Tween motion;Bounds closedBounds;
 void Awake(){ApplyImmediate(false);var r=GetComponentsInChildren<Renderer>(true);if(r.Length>0){closedBounds=r[0].bounds;foreach(var v in r)closedBounds.Encapsulate(v.bounds);}closedBounds.Expand(.12f);}
 public void ApplyImmediate(bool open){if(leaves==null)return;foreach(var l in leaves)if(l.hinge){l.hinge.DOKill();l.hinge.localRotation=Quaternion.Euler(open?l.openEuler:l.closedEuler);if(l.sliding)l.hinge.localPosition=open?l.openPosition:l.closedPosition;}isOpen=open;moving=false;}
 public bool Toggle(){if(moving||IsLocked)return false;var gm=GameManager.instance;if(isOpen&&gm&&gm.playerFP){var p=gm.playerFP.GetComponent<CharacterController>();if(p&&closedBounds.Intersects(p.bounds))return false;}
  isOpen=!isOpen;uses++;moving=true;foreach(var l in leaves){if(!l.hinge)continue;l.hinge.DOKill();motion=l.sliding?l.hinge.DOLocalMove(isOpen?l.openPosition:l.closedPosition,duration):l.hinge.DOLocalRotate(isOpen?l.openEuler:l.closedEuler,duration);motion.OnComplete(()=>moving=false);}Play(isOpen?openSounds:closeSounds,isOpen);return true;
 }
 void Play(AudioClip[] clips,bool open){if(!source||clips==null||clips.Length==0)return;int last=open?lastOpen:lastClose;int n=UnityEngine.Random.Range(0,clips.Length);if(clips.Length>1&&n==last)n=(n+1)%clips.Length;if(clips[n]&&source.gameObject.activeInHierarchy){source.enabled=true;source.PlayOneShot(clips[n]);}if(open)lastOpen=n;else lastClose=n;}
 void OnDestroy(){if(leaves!=null)foreach(var l in leaves)if(l.hinge)l.hinge.DOKill();}
}
