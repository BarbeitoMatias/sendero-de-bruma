using System;using System.Collections.Generic;using System.Linq;using UnityEngine;
namespace HorrorGame.Online
{
    [Serializable]public sealed class OnlineClaimState{public string id;public int owner=-1;public bool canGrab,pocketed;}
    public sealed class OnlineClaimViews
    {
        readonly Dictionary<HorrorGrabbable,bool[]> hidden=new Dictionary<HorrorGrabbable,bool[]>();
        public void Apply(OnlineClaimState[] states,Func<string,UnityEngine.Object> resolve,int localPeer)
        {
            if(states==null)return;foreach(var s in states){var go=resolve(s.id) as GameObject;var grab=go?go.GetComponent<HorrorGrabbable>():null;if(!grab)continue;grab.canGrab=s.canGrab&&(s.owner<0||s.owner==localPeer);
                var renderers=grab.GetComponentsInChildren<Renderer>(true);
                if(s.owner==localPeer){if(hidden.TryGetValue(grab,out var visible)){for(int n=0;n<renderers.Length&&n<visible.Length;n++)renderers[n].enabled=visible[n];hidden.Remove(grab);}continue;}
                if(s.pocketed&&!hidden.ContainsKey(grab)){hidden[grab]=renderers.Select(r=>r.enabled).ToArray();foreach(var r in renderers)r.enabled=false;}
                else if(!s.pocketed&&hidden.TryGetValue(grab,out var before)){for(int n=0;n<renderers.Length&&n<before.Length;n++)renderers[n].enabled=before[n];hidden.Remove(grab);}
            }
        }
    }
}
