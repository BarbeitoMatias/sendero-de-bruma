// New Built-in integration of the recovered CabinNightLighting intensity/cull logic.
// Original vehicle fill Light objects, positions, colors, ranges and base levels are reused.
// The source global atmosphere director remains in B1; Sendero keeps its own environment.
using UnityEngine;
public sealed class SenderoVehicleLocalLighting:MonoBehaviour {
 public Camera viewer;public Light[] fills;public float[] baseIntensities;
 public float cullDistance=28f,multiplier=1f;float next;float[] previous;bool[] enabledBefore;
 void OnEnable(){if(fills==null)return;previous=new float[fills.Length];enabledBefore=new bool[fills.Length];for(int i=0;i<fills.Length;i++)if(fills[i]){previous[i]=fills[i].intensity;enabledBefore[i]=fills[i].enabled;}next=0;}
 void LateUpdate(){if(Time.unscaledTime<next||fills==null)return;next=Time.unscaledTime+.1f;if(!viewer)viewer=Camera.main;for(int i=0;i<fills.Length;i++){var light=fills[i];if(!light)continue;light.intensity=(i<baseIntensities.Length?baseIntensities[i]:previous[i])*Mathf.Max(0,multiplier);light.enabled=viewer&&light.intensity>0&&(light.transform.position-viewer.transform.position).sqrMagnitude<=cullDistance*cullDistance;}}
 void OnDisable(){if(previous==null||fills==null)return;for(int i=0;i<fills.Length&&i<previous.Length;i++)if(fills[i]){fills[i].intensity=previous[i];fills[i].enabled=enabledBefore[i];}}
}
