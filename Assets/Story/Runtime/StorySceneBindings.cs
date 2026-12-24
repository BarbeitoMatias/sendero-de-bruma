using System;using UnityEngine;using HorrorGame.Vehicles;
namespace Sendero.Story {
 [Serializable]public sealed class StoryBedVisual {
  public Transform bed,usePoint;public int room;public GameObject[] madeVisuals,looseVisuals;
  public void SetPrepared(bool prepared){if(madeVisuals!=null)foreach(var v in madeVisuals)if(v)v.SetActive(prepared);if(looseVisuals!=null)foreach(var v in looseVisuals)if(v)v.SetActive(!prepared);}
 }
 // References to the existing scene and recovered art. This component does not replace vehicle/door/character ownership.
 public sealed class StorySceneBindings:MonoBehaviour {
  public Peugeot504VehicleController car;public Peugeot504FlatTire flat;public VehicleBlowoutSequence blowout;public VehicleWheelService wheelService;public Peugeot504OccupantSystem occupants;public Peugeot504Stereo stereo;public Peugeot504TrunkController trunk;
  public SenderoVehiclePlayerBridge player;public SenderoDoor gate,frontDoor,fridgeDoor;public SenderoJuliaGreeting originalJulia,originalSecond;public SenderoIronbarkDialogue dialogue;
  public SenderoDoor[] doors;public Transform house,radioTrigger,punctureTrigger,gateArrival,parking,frontGather,hallGather,kitchen,living,toilet,sink,bathWindow,fridgeReveal,behindDoorReveal,elderRest;
  public Transform[] elderUpRoute,elderDownRoute,elderRestRoute;public StoryWorldTarget[] targets;public Transform[] rooms,beds,bedUsePoints,bags,bagDropPoints,drinks;public StoryBedVisual[] bedVisuals;
  public AudioSource fridgeHum;public AudioClip windowKnock,radioNotice;public Transform fridgeLeaf;public Renderer[] luggageVisuals;public string[] resourceNotes;
  void Awake(){if(!car||bags==null)return;foreach(var bag in bags){if(!bag)continue;foreach(var a in bag.GetComponentsInChildren<Collider>(true))foreach(var other in car.GetComponentsInChildren<Collider>(true))if(a!=other&&!other.transform.IsChildOf(bag))Physics.IgnoreCollision(a,other,true);}}
  public StoryWorldTarget Target(string id){if(targets!=null)foreach(var t in targets)if(t&&t.id==id)return t;return null;}
  public void SetBedPrepared(int index,bool prepared){if(bedVisuals!=null&&index>=0&&index<bedVisuals.Length&&bedVisuals[index]!=null)bedVisuals[index].SetPrepared(prepared);}
 }
}
