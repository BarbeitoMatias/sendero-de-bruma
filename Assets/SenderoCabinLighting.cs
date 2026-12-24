// New binding for the original Scratch Creek lightmaps. Original GPU pixels are unchanged.
using System;
using UnityEngine;
[ExecuteAlways] public class SenderoCabinLighting:MonoBehaviour {
 [Serializable]public class Receiver{public Renderer target;public int map;public Vector4 scaleOffset;}
 public Texture2D[] colors;
 public Receiver[] receivers;
 public void Apply(){
  if(colors==null||receivers==null)return;
  var data=new LightmapData[colors.Length];for(int i=0;i<data.Length;i++)data[i]=new LightmapData{lightmapColor=colors[i]};
  LightmapSettings.lightmapsMode=LightmapsMode.NonDirectional;LightmapSettings.lightmaps=data;
  foreach(var r in receivers)if(r.target){r.target.lightmapIndex=r.map;r.target.lightmapScaleOffset=r.scaleOffset;}
 }
 void OnEnable(){Apply();}
}
