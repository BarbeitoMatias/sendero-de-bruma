using System;using System.Collections.Generic;using System.Linq;using UnityEngine;
namespace HorrorGame.Online
{
    [Serializable] public sealed class OnlineStoryFlag {public string key;public int value;}
    [Serializable] public sealed class OnlineHingeState {public string id;public bool open;}
    public sealed class OnlineStoryState:MonoBehaviour
    {
        public event Action<string,int> Changed;
        readonly Dictionary<string,int> flags=new Dictionary<string,int>();
        public bool Set(string key,int value){if(OnlineAuthority.IsClientReplica||string.IsNullOrWhiteSpace(key)||key.Length>64)return false;if(flags.TryGetValue(key,out int old)&&old==value)return true;flags[key]=value;Changed?.Invoke(key,value);return true;}
        public int Get(string key,int fallback=0)=>flags.TryGetValue(key,out int value)?value:fallback;
        public OnlineStoryFlag[] Capture()=>flags.Select(p=>new OnlineStoryFlag{key=p.Key,value=p.Value}).ToArray();
        public void Apply(OnlineStoryFlag[] state){if(state==null||!OnlineAuthority.IsClientReplica)return;foreach(var s in state){if(s==null||string.IsNullOrWhiteSpace(s.key)||s.key.Length>64)continue;if(!flags.TryGetValue(s.key,out int old)||old!=s.value){flags[s.key]=s.value;Changed?.Invoke(s.key,s.value);}}}
    }
}
