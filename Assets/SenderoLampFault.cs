// NEW behaviour requested for this scenario; recovered lamp art and nominal light values remain original.
using UnityEngine;
public sealed class SenderoLampFault:MonoBehaviour {
 public enum Behaviour{Stable,LooseContact,SlowOutage}
 public Behaviour behaviour;public Light lamp;public Renderer fixture;public AudioSource hum;
 public float nominalIntensity=2,phase;public int emissionSlot=1;
 [System.NonSerialized]public int transitions;[System.NonSerialized]public float minimum=1,maximum;
 MaterialPropertyBlock block;Color emission,color;float humVolume;bool wasOn=true,initialized;
 void Awake(){block=new MaterialPropertyBlock();var m=fixture.sharedMaterials[emissionSlot];emission=m.GetColor("_EmissionColor");color=m.GetColor("_Color");humVolume=hum?hum.volume:0;initialized=true;}
 public float ValueAt(float seconds){
  if(behaviour==Behaviour.Stable)return 1;
  float t=Mathf.Repeat(seconds+phase,behaviour==Behaviour.SlowOutage?31:17);
  if(behaviour==Behaviour.SlowOutage){if(t<13)return 1;if(t<14)return 1-(t-13);if(t<23)return 0;if(t<25)return (t-23)/2;return 1;}
  if(t<9)return 1;if(t<9.24f)return 0;if(t<9.62f)return .78f;if(t<10.01f)return 0;if(t<10.7f)return 1;if(t<11.13f)return .08f;return 1;
 }
 void Update(){float v=ValueAt(Time.time);minimum=Mathf.Min(minimum,v);maximum=Mathf.Max(maximum,v);bool on=v>.2f;if(on!=wasOn){transitions++;wasOn=on;}lamp.intensity=nominalIntensity*v;
  fixture.GetPropertyBlock(block,emissionSlot);block.SetColor("_EmissionColor",emission*v);block.SetColor("_Color",Color.Lerp(new Color(.055f,.04f,.03f,1),color,v));fixture.SetPropertyBlock(block,emissionSlot);if(hum)hum.volume=humVolume*v;
 }
 void OnDisable(){if(!initialized)return;if(lamp)lamp.intensity=nominalIntensity;if(fixture&&block!=null)fixture.SetPropertyBlock(null,emissionSlot);if(hum)hum.volume=humVolume;}
}
