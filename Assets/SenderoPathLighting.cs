// NEW distance management for the newly composed route. Original artwork and Light colours remain recovered.
using UnityEngine;
[DisallowMultipleComponent]
public sealed class SenderoPathLighting:MonoBehaviour {
 public Light[] routeLights;
 public Transform viewer;
 [Min(0)] public float shadowsDistance=35;
 [Min(1)] public float fullLightDistance=85;
 [Min(1)] public float fadeDistance=115;
 float[] intensities;
 float nextUpdate;
 void Awake(){intensities=new float[routeLights.Length];for(int i=0;i<routeLights.Length;i++)if(routeLights[i])intensities[i]=routeLights[i].intensity;}
 void LateUpdate(){if(Time.unscaledTime<nextUpdate)return;nextUpdate=Time.unscaledTime+.15f;if(!viewer){var c=Camera.main;if(c)viewer=c.transform;else return;}
 for(int i=0;i<routeLights.Length;i++){var l=routeLights[i];if(!l)continue;float distance=Vector3.Distance(viewer.position,l.transform.position);float weight=1-Mathf.SmoothStep(0,1,Mathf.InverseLerp(fullLightDistance,Mathf.Max(fullLightDistance+1,fadeDistance),distance));l.enabled=weight>.001f;l.intensity=intensities[i]*weight;l.shadows=distance<shadowsDistance?LightShadows.Soft:LightShadows.None;}}
}
