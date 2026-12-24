// New composition tooling. Props and audio come from the two local recoveries.
using System;using System.IO;using System.Linq;using System.Collections.Generic;using UnityEngine;using UnityEditor;using UnityEditor.SceneManagement;using UnityEngine.SceneManagement;
namespace Sendero {public static partial class Tools {
 public static string AtmosphereInventory(){
  if(EditorApplication.isPlaying)throw new Exception("Stop Play first");var lines=new List<string>();var main=SceneManager.GetActiveScene();var house=Objects().Single(o=>o.name==CabinName);
  foreach(string p in new[]{"Doors and windows/FrontDoorFrame","Doors and windows/FrontDoorFrame/DoorMain","Doors and windows/BackDoorFrame","SC_House/FloorPorch"}){var t=house.transform.Find(p);lines.Add(p+" pos="+t.position+" forward="+t.forward);foreach(var r in t.GetComponentsInChildren<MeshRenderer>(true).Take(2))lines.Add("bounds "+PathOf(r.transform)+" "+r.bounds);}
  var fp=Objects().Select(o=>o.GetComponent<FirstPersonController>()).First(x=>x);lines.Add("Footsteps volume="+fp.volume+" groups="+string.Join(";",fp.GroundTypes.Select(g=>g.name+":"+g.phyMat?.name+":"+string.Join(",",g.footstepSounds.Where(c=>c).Select(c=>c.name)))));
  foreach(var a in Objects().SelectMany(o=>o.GetComponents<AudioSource>()))lines.Add("AUDIO "+PathOf(a.transform)+" clip="+a.clip?.name+" volume="+a.volume+" loop="+a.loop+" enabled="+a.enabled+" active="+a.gameObject.activeInHierarchy+" spatial="+a.spatialBlend+" mixer="+a.outputAudioMixerGroup?.name);
  var fl=Objects().SelectMany(o=>o.GetComponents<FlashLight>()).First();lines.Add("Flashlight on="+fl.onClip?.name+" off="+fl.offClip?.name+" source="+PathOf(fl.transform));foreach(var l in fl.lightComp.GetComponentsInChildren<Light>(true))lines.Add("Flashlight light "+l.type+" intensity="+l.intensity+" range="+l.range+" mask="+l.cullingMask+" pos="+l.transform.position+" forward="+l.transform.forward);
  var sc=EditorSceneManager.OpenScene("Assets/Scenes/Trail Start.unity",OpenSceneMode.Additive);SceneManager.SetActiveScene(main);try{
   foreach(string p in new[]{"TRAIL GATE","Fence & Signs/Fence_1_1 (4)","Fence & Signs/sign_1","Misc Boards/Trail_Blue_Sign (1)","Misc Boards/welcome_sign","Old Scene Stuff/Barriers & Signs/warning_sign"}){var t=sc.GetRootGameObjects().SelectMany(o=>o.GetComponentsInChildren<Transform>(true)).FirstOrDefault(t=>PathOf(t)==p);if(!t){lines.Add("MISSING "+p);continue;}lines.Add("PROP "+p+" pos="+t.position+" scale="+t.lossyScale);foreach(var r in t.GetComponentsInChildren<MeshRenderer>(true).Take(5))lines.Add("  "+r.name+" "+r.bounds);}
  }finally{EditorSceneManager.CloseScene(sc,true);SceneManager.SetActiveScene(main);house.GetComponent<SenderoCabinLighting>().Apply();}
  File.WriteAllLines(Path.Combine(Dir,"atmosphere-inventory.txt"),lines);return string.Join("\n",lines);
 }
 public static string AtmosphereHouseViews(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var root=Objects().Single(o=>o.name==CabinName);var rs=root.transform.Find("SC_House").GetComponentsInChildren<Renderer>(true).Where(r=>r.enabled&&r.gameObject.activeInHierarchy).ToArray();var bounds=rs[0].bounds;foreach(var r in rs)bounds.Encapsulate(r.bounds);
  var g=new GameObject("Temporary house orientation review");var cam=g.AddComponent<Camera>();cam.fieldOfView=58;cam.farClipPlane=180;var light=g.AddComponent<Light>();light.type=LightType.Directional;light.intensity=.6f;
  var old=RenderTexture.active;var rt=RenderTexture.GetTemporary(1000,700,24);var tex=new Texture2D(1000,700,TextureFormat.RGB24,false);bool fog=RenderSettings.fog;
  try{RenderSettings.fog=false;cam.targetTexture=rt;for(int i=0;i<4;i++){var dir=Quaternion.Euler(0,i*90,0)*Vector3.back;cam.transform.position=bounds.center+dir*28+Vector3.up*4;cam.transform.LookAt(bounds.center+Vector3.up*.5f);cam.Render();RenderTexture.active=rt;tex.ReadPixels(new Rect(0,0,1000,700),0,0);tex.Apply();File.WriteAllBytes(Path.Combine(Dir,"house-orientation-"+i+".png"),tex.EncodeToPNG());}return "Four diagnostic house viewpoints captured; temporary fill light, no gameplay lighting changes";}
  finally{RenderSettings.fog=fog;RenderTexture.active=old;cam.targetTexture=null;RenderTexture.ReleaseTemporary(rt);UnityEngine.Object.DestroyImmediate(tex);UnityEngine.Object.DestroyImmediate(g);}
 }
}}
