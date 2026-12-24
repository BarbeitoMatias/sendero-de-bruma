using System;using System.Linq;using System.Collections.Generic;using UnityEngine;using Mirror;
namespace HorrorGame.Online
{
    [Serializable] public sealed class OnlineDynamicLight {public uint id;public int owner;public Vector3 position;public Quaternion rotation;}
    [Serializable] public sealed class OnlineLightInventory {public int peer;public bool has;}
    public sealed class OnlineDroppedLight:MonoBehaviour
    {
        public int owner;public uint id;
        public bool TryCollect(PlayerObjectInteraction actor)=>OnlineSession.Current&&OnlineSession.Current.CollectLight(this,actor);
    }
    public sealed class OnlineLights:MonoBehaviour
    {
        public OnlineSession session;GameObject template;FlashlightAnimatorParameter local;uint next=100000;
        readonly Dictionary<uint,OnlineDroppedLight> dropped=new Dictionary<uint,OnlineDroppedLight>();
        public readonly Dictionary<int,bool> inventory=new Dictionary<int,bool>();
        public void Bind(OnlineSession s)
        {
            session=s;local=OnlineAuthority.LocalPlayer.GetComponentInChildren<FlashlightAnimatorParameter>();inventory[0]=local&&local.HasFlashlight;
            if(!local||!local.HeldProp)return;template=Instantiate(local.HeldProp.gameObject,transform);template.name="Inactive_Flashlight_Template";template.SetActive(false);foreach(var c in template.GetComponentsInChildren<MonoBehaviour>(true))Destroy(c);foreach(var l in template.GetComponentsInChildren<Light>(true))Destroy(l);foreach(var r in template.GetComponentsInChildren<Rigidbody>(true))Destroy(r);
        }
        GameObject Clone(Vector3 p,Quaternion q,bool replica)
        {
            if(!template)return null;var go=Instantiate(template);go.name="NetworkDroppedFlashlight";go.transform.SetParent(null,true);go.transform.SetPositionAndRotation(p,q);var collider=go.GetComponent<BoxCollider>();if(!collider)collider=go.AddComponent<BoxCollider>();var renderer=go.GetComponentsInChildren<Renderer>(true).FirstOrDefault();if(renderer){collider.center=go.transform.InverseTransformPoint(renderer.bounds.center);var size=renderer.bounds.size;var scale=go.transform.lossyScale;collider.size=new Vector3(size.x/Mathf.Max(.001f,Mathf.Abs(scale.x)),size.y/Mathf.Max(.001f,Mathf.Abs(scale.y)),size.z/Mathf.Max(.001f,Mathf.Abs(scale.z)));}var body=go.GetComponent<Rigidbody>();if(!body)body=go.AddComponent<Rigidbody>();body.mass=.45f;body.isKinematic=replica;body.useGravity=!replica;go.SetActive(true);return go;
        }
        public bool Drop(int peer,Transform hand,Vector3 direction)
        {
            if(!Mirror.NetworkServer.active||!hand||!inventory.TryGetValue(peer,out bool has)||!has)return false;var go=Clone(hand.position+direction*.18f,hand.rotation,false);if(!go)return false;inventory[peer]=false;Register(go,peer,++next);return true;
        }
        void Register(GameObject go,int owner,uint id){var light=go.GetComponent<OnlineDroppedLight>();if(!light)light=go.AddComponent<OnlineDroppedLight>();light.owner=owner;light.id=id;dropped[id]=light;session.world.AddDynamic(go,id);}
        public void ScanHostLocal()
        {
            if(!NetworkServer.active||!local)return;inventory[0]=local.HasFlashlight;
            if(!local.HasFlashlight&&local.HeldProp&&local.HeldProp.GetComponent<DroppedFlashlightPickup>()&&!local.HeldProp.GetComponent<OnlineDroppedLight>())Register(local.HeldProp.gameObject,0,++next);
            foreach(var pair in dropped.ToArray())if(!pair.Value||(pair.Value.owner==0&&local.HasFlashlight&&pair.Value.transform==local.HeldProp)){session.world.RemoveDynamic(pair.Key);if(pair.Value)Destroy(pair.Value);dropped.Remove(pair.Key);}
        }
        public OnlineDynamicLight[] Capture()=>dropped.Values.Where(l=>l).Select(l=>new OnlineDynamicLight{id=l.id,owner=l.owner,position=l.transform.position,rotation=l.transform.rotation}).ToArray();
        public OnlineLightInventory[] CaptureInventory()=>inventory.Select(p=>new OnlineLightInventory{peer=p.Key,has=p.Value}).ToArray();
        public void RemovePeer(int peer)
        {
            inventory.Remove(peer);
            foreach(var pair in dropped.Where(p=>p.Value&&p.Value.owner==peer).ToArray())
            {session.world.RemoveDynamic(pair.Key);Destroy(pair.Value.gameObject);dropped.Remove(pair.Key);}
        }
        public void Apply(OnlineDynamicLight[] states,OnlineLightInventory[] owners,int localPeer)
        {
            if(NetworkServer.active)return;if(states==null)states=Array.Empty<OnlineDynamicLight>();var ids=new HashSet<uint>(states.Select(s=>s.id));foreach(var pair in dropped.ToArray())if(!ids.Contains(pair.Key)){session.world.RemoveDynamic(pair.Key);if(pair.Value)Destroy(pair.Value.gameObject);dropped.Remove(pair.Key);}
            foreach(var s in states)if(!dropped.ContainsKey(s.id)){var go=Clone(s.position,s.rotation,true);if(go)Register(go,s.owner,s.id);}
            if(owners!=null)foreach(var o in owners){inventory[o.peer]=o.has;if(o.peer==localPeer)local?.ApplyOnlineInventory(o.has);}
        }
        public bool Collect(OnlineDroppedLight light,PlayerObjectInteraction actor)
        {
            if(!NetworkServer.active||!light||!actor||Vector3.Distance(actor.view.transform.position,light.transform.position)>actor.pickupReach)return false;
            if(light.owner==0){var pickup=light.GetComponent<DroppedFlashlightPickup>();if(!pickup)return false;local.CollectDroppedFlashlight(pickup);inventory[0]=true;session.world.RemoveDynamic(light.id);dropped.Remove(light.id);Destroy(light);return true;}
            inventory[light.owner]=true;session.world.RemoveDynamic(light.id);dropped.Remove(light.id);Destroy(light.gameObject);return true;
        }
        void OnDestroy(){foreach(var light in dropped.Values)if(light&&light.owner!=0)Destroy(light.gameObject);}
    }
}
