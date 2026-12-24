using System;
using System.Linq;
using System.Collections.Generic;
using System.Security.Cryptography;
using System.Text;
using UnityEngine;
using Object=UnityEngine.Object;
namespace HorrorGame.Online
{
    public sealed class OnlineWorldRegistry
    {
        public readonly Dictionary<uint,OnlineEntityId> entities=new Dictionary<uint,OnlineEntityId>();
        readonly Dictionary<string,OnlineEntityId> stable=new Dictionary<string,OnlineEntityId>();
        readonly HashSet<uint> mutable=new HashSet<uint>();
        readonly Dictionary<uint,OnlineEntityPose> sent=new Dictionary<uint,OnlineEntityPose>();
        sealed class BodyState{public bool kinematic;public RigidbodyInterpolation interpolation;}
        readonly Dictionary<Rigidbody,BodyState> bodyStates=new Dictionary<Rigidbody,BodyState>();
        readonly Dictionary<uint,OnlineEntityPose> targets=new Dictionary<uint,OnlineEntityPose>();
        readonly Dictionary<uint,uint> receivedTicks=new Dictionary<uint,uint>();
        public string Manifest {get;private set;}
        public void Bind(bool replica)
        {
            entities.Clear();stable.Clear();sent.Clear();targets.Clear();receivedTicks.Clear();mutable.Clear();uint next=1;
            foreach(var id in UnityEngine.Object.FindObjectsOfType<OnlineEntityId>(true).Where(x=>x.gameObject.scene.IsValid()).OrderBy(x=>x.persistentId,StringComparer.Ordinal))
            {
                if(string.IsNullOrEmpty(id.persistentId)||stable.ContainsKey(id.persistentId))throw new InvalidOperationException("Missing/duplicate network identity: "+id.name);
                id.runtimeId=next++;entities.Add(id.runtimeId,id);stable.Add(id.persistentId,id);
                var rb=id.GetComponent<Rigidbody>();if(replica&&rb){bodyStates[rb]=new BodyState{kinematic=rb.isKinematic,interpolation=rb.interpolation};rb.isKinematic=true;rb.interpolation=RigidbodyInterpolation.None;}
            }
            Capture(false);
            if(entities.Count==0)throw new InvalidOperationException("Network scene identities have not been baked.");
            using(var hash=SHA256.Create())Manifest=BitConverter.ToString(hash.ComputeHash(Encoding.UTF8.GetBytes(string.Join("\n",stable.Keys)))).Replace("-","");
        }
        public string Encode(Object value){if(!value)return "";var c=value as Component;var go=value as GameObject??(c?c.gameObject:null);var id=go?go.GetComponent<OnlineEntityId>():null;return id?id.persistentId:"";}
        public Object Resolve(string id)=>!string.IsNullOrEmpty(id)&&stable.TryGetValue(id,out var value)?value.gameObject:null;
        public uint Number(Component c){var id=c?c.GetComponent<OnlineEntityId>():null;return id?id.runtimeId:0;}
        public HorrorGrabbable Grab(uint id)=>entities.TryGetValue(id,out var e)?e.GetComponent<HorrorGrabbable>():null;
        public OnlineEntityPose[] Capture(bool full,bool keyframe=false)
        {
            var result=new List<OnlineEntityPose>();foreach(var pair in entities){var e=pair.Value;if(!e)continue;var t=e.transform;var parent=t.parent?t.parent.GetComponent<OnlineEntityId>():null;var rb=e.GetComponent<Rigidbody>();var pose=new OnlineEntityPose{id=pair.Key,parent=parent?parent.runtimeId:0,position=parent?t.localPosition:t.position,rotation=parent?t.localRotation:t.rotation,scale=t.localScale,flags=(byte)((e.gameObject.activeSelf?1:0)|(rb&&rb.isKinematic?2:0))};
                bool known=sent.TryGetValue(pair.Key,out var old);bool changed=!known||old.parent!=pose.parent||old.flags!=pose.flags||(old.position-pose.position).sqrMagnitude>.000001f||Quaternion.Angle(old.rotation,pose.rotation)>.15f||(old.scale-pose.scale).sqrMagnitude>.000001f;if(known&&changed)mutable.Add(pair.Key);if(full||changed||keyframe&&mutable.Contains(pair.Key)){result.Add(pose);if(!full)sent[pair.Key]=pose;}}
            return result.ToArray();
        }
        // Reliable keyframes and unreliable deltas share this revision clock.
        // Ordering belongs to each entity, because unrelated chunks may arrive reversed.
        public void Accept(OnlineEntityPose[] poses,uint tick)
        {
            if(poses==null||poses.Length>3000)return;
            foreach(var p in poses)
                if(entities.ContainsKey(p.id)&&(!receivedTicks.TryGetValue(p.id,out var previous)||tick>previous)
                    &&OnlinePoseCodec.Finite(p.position)&&OnlinePoseCodec.Finite(p.rotation)
                    &&OnlinePoseCodec.Finite(p.scale)&&p.scale.sqrMagnitude<100000)
                {targets[p.id]=p;receivedTicks[p.id]=tick;}
        }
        public void Apply(float blend,HorrorGrabbable localHeld)
        {
            foreach(var pair in targets){if(!entities.TryGetValue(pair.Key,out var e)||!e)continue;var t=e.transform;bool held=localHeld&&(t==localHeld.transform||t.IsChildOf(localHeld.transform));if(held)continue;var p=pair.Value;Transform parent=p.parent!=0&&entities.TryGetValue(p.parent,out var par)&&par?par.transform:null;
                if(t.parent!=parent)t.SetParent(parent,true);if(e.gameObject.activeSelf!=((p.flags&1)!=0))e.gameObject.SetActive((p.flags&1)!=0);
                if(parent){t.localPosition=Vector3.Lerp(t.localPosition,p.position,blend);t.localRotation=Quaternion.Slerp(t.localRotation,p.rotation,blend);}else{t.position=Vector3.Lerp(t.position,p.position,blend);t.rotation=Quaternion.Slerp(t.rotation,p.rotation,blend);}t.localScale=p.scale;
                var rb=e.GetComponent<Rigidbody>();if(rb&&!rb.isKinematic)rb.isKinematic=true;
            }
        }
        public void AddDynamic(GameObject go,uint number)
        {
            var id=go.GetComponent<OnlineEntityId>();if(!id)id=go.AddComponent<OnlineEntityId>();id.persistentId="dynamic:"+number;id.runtimeId=number;mutable.Add(number);entities[number]=id;stable[id.persistentId]=id;
        }
        public void RemoveDynamic(uint number)
        {
            if(entities.TryGetValue(number,out var id)){stable.Remove(id.persistentId);entities.Remove(number);targets.Remove(number);receivedTicks.Remove(number);sent.Remove(number);if(id)UnityEngine.Object.Destroy(id);}
        }
        public void Restore(){foreach(var pair in bodyStates)if(pair.Key){pair.Key.isKinematic=pair.Value.kinematic;pair.Key.interpolation=pair.Value.interpolation;}bodyStates.Clear();targets.Clear();receivedTicks.Clear();}
    }
}



