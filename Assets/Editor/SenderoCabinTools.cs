// New transfer/placement tooling. All visible house geometry comes from Scratch Creek/Parsonage.
using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UnityEditor;
using UnityEngine.SceneManagement;
using UnityEditor.SceneManagement;
namespace Sendero { public static partial class Tools {
 const string CabinSource="Assets/ScratchCabin/SourceCabin.unity";
 const string CabinPrefab="Assets/ScratchCabin/Cabana principal de Scratch Creek.prefab";
 const string CabinName="Cabaña principal · Scratch Creek (Parsonage)";
 [MenuItem("Sendero/Ver cabaña de Scratch Creek")] public static void ViewCabin(){CabinReview("editor");}
 static Transform Child(Transform root,string path)=>root.Find(path);
 static Scene CabinSourceScene(){var s=SceneManager.GetSceneByPath(CabinSource);return s.IsValid()&&s.isLoaded?s:EditorSceneManager.OpenScene(CabinSource,OpenSceneMode.Additive);}
 public static string CabinInspect(){
  var scene=CabinSourceScene();var root=scene.GetRootGameObjects().Single();var rows=new List<string>();
  rows.Add("Source root="+root.name+" at="+root.transform.position+" scale="+root.transform.lossyScale);
  foreach(string path in new[]{"SC_House","Porch","Doors and windows/FrontDoorFrame","Doors and windows/BackDoorFrame"}){var t=root.transform.Find(path);rows.Add(path+" position="+t.position+" forward="+t.forward);}
  rows.Add("MeshRenderers="+root.GetComponentsInChildren<MeshRenderer>(true).Length+" meshesNull="+root.GetComponentsInChildren<MeshFilter>(true).Count(f=>!f.sharedMesh));
  var mats=root.GetComponentsInChildren<Renderer>(true).SelectMany(r=>r.sharedMaterials).Where(m=>m).Distinct().ToArray();rows.Add("Materials="+mats.Length+" unsupported="+string.Join(",",mats.Where(m=>!m.shader||!m.shader.isSupported).Select(m=>m.name)));
  foreach(var group in root.GetComponentsInChildren<Light>(true).GroupBy(l=>l.type+"/"+l.lightmapBakeType+"/"+l.isActiveAndEnabled))rows.Add("Lights "+group.Key+" count="+group.Count());
  File.WriteAllLines(Path.Combine(Dir,"cabin-source-inspection.txt"),rows);return string.Join("\n",rows);
 }
 public static string CabinConvert(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var main=SceneManager.GetActiveScene();var source=CabinSourceScene();SceneManager.SetActiveScene(source);
  var binding=JsonUtility.FromJson<CabinBinding>(File.ReadAllText("Assets/ScratchCabin/Lighting/bindings.json"));
  var originalRenderers=source.GetRootGameObjects().SelectMany(o=>o.GetComponentsInChildren<Renderer>(true)).ToDictionary(r=>(long)GlobalObjectId.GetGlobalObjectIdSlow(r).targetObjectId);
  var batched=new HashSet<long>(originalRenderers.Where(k=>k.Value is MeshRenderer&&new SerializedObject(k.Value).FindProperty("m_StaticBatchInfo.subMeshCount").intValue>0).Select(k=>k.Key));
  string result=CabinDebatch.Run();var root=source.GetRootGameObjects().Single();
  var geometry=root.GetComponentsInChildren<Renderer>(true).Where(r=>r.enabled&&r.gameObject.activeInHierarchy).Select(r=>new CabinGeometry{path=PathOf(r.transform),center=r.bounds.center,size=r.bounds.size,min=r.bounds.min,max=r.bounds.max}).ToArray();File.WriteAllText(Path.Combine(Dir,"cabin-original-geometry.json"),JsonUtility.ToJson(new CabinGeometryReport{geometry=geometry},true));
  foreach(var renderer in root.GetComponentsInChildren<Renderer>(true)){renderer.lightmapIndex=-1;renderer.realtimeLightmapIndex=-1;renderer.lightProbeUsage=UnityEngine.Rendering.LightProbeUsage.BlendProbes;renderer.reflectionProbeUsage=UnityEngine.Rendering.ReflectionProbeUsage.BlendProbes;}
  var lightBinding=root.AddComponent<SenderoCabinLighting>();lightBinding.colors=binding.colors.Select(p=>AssetDatabase.LoadAssetAtPath<Texture2D>(AssetDatabase.GUIDToAssetPath(p.guid))).ToArray();
  lightBinding.receivers=binding.receivers.Select(row=>new SenderoCabinLighting.Receiver{target=originalRenderers[row.id],map=row.index,scaleOffset=batched.Contains(row.id)?new Vector4(1,1,0,0):row.scaleOffset}).ToArray();
  int receiverCount=lightBinding.receivers.Length;lightBinding.Apply();PrefabUtility.SaveAsPrefabAsset(root,CabinPrefab);EditorSceneManager.CloseScene(source,true);SceneManager.SetActiveScene(main);AssetDatabase.SaveAssets();return result+" Prefab saved; original baked receivers="+receiverCount;
 }
 public static string CabinPlace(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");if(Objects().Any(o=>o.name==CabinName))throw new Exception("House already placed; refusing duplicate");
  var prefab=AssetDatabase.LoadAssetAtPath<GameObject>(CabinPrefab);if(!prefab)throw new Exception("Convert source first");
  var root=(GameObject)PrefabUtility.InstantiatePrefab(prefab,SceneManager.GetActiveScene());root.name=CabinName;
  var shell=Child(root.transform,"SC_House");var front=Child(root.transform,"Doors and windows/FrontDoorFrame");
  var renders=shell.GetComponentsInChildren<MeshRenderer>(true).Where(r=>r.enabled&&r.gameObject.activeInHierarchy).ToArray();var bounds=renders[0].bounds;foreach(var r in renders)bounds.Encapsulate(r.bounds);
  var sourceFront=front.position;var outward=(sourceFront-bounds.center);outward.y=0;
  // Match the facade to the driveway arrival from the south, retaining the original scale.
  float turn=Vector3.SignedAngle(outward,Vector3.back,Vector3.up);root.transform.Rotate(Vector3.up,turn,Space.World);
  var movedBounds=renders[0].bounds;foreach(var r in renders)movedBounds.Encapsulate(r.bounds);
  Vector3 threshold=front.position;var destination=new Vector3(382,HouseSiteBase+1.05f,320.5f);root.transform.position+=destination-threshold;
  var reserve=Objects().FirstOrDefault(o=>o.name.StartsWith("Reserva para tu caba"));if(reserve){reserve.name="Centro del terreno · cabaña colocada";reserve.SetActive(false);}
  EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());EditorSceneManager.SaveScene(SceneManager.GetActiveScene());AssetDatabase.SaveAssets();Selection.activeGameObject=root;
  var final=renders[0].bounds;foreach(var r in renders)final.Encapsulate(r.bounds);
  var report=new CabinPlacement{sourceScene="Scratch Creek/Parsonage",sourceRoot="House Stuff",position=root.transform.position,rotation=root.transform.eulerAngles,scale=root.transform.localScale,frontDoor=front.position,backDoor=Child(root.transform,"Doors and windows/BackDoorFrame").position,shellCenter=final.center,shellSize=final.size,objects=root.GetComponentsInChildren<Transform>(true).Length,renderers=root.GetComponentsInChildren<Renderer>(true).Length,colliders=root.GetComponentsInChildren<Collider>(true).Length};
  File.WriteAllText(Path.Combine(Dir,"cabin-placement.json"),JsonUtility.ToJson(report,true));return JsonUtility.ToJson(report,true);
 }
 [Serializable]class CabinPlacement{public string sourceScene,sourceRoot;public Vector3 position,rotation,scale,frontDoor,backDoor,shellCenter,shellSize;public int objects,renderers,colliders;}
 [Serializable]class CabinGeometry{public string path;public Vector3 center,size,min,max;}
 [Serializable]class CabinGeometryReport{public CabinGeometry[] geometry;}
 [Serializable]class CabinBinding{public CabinBindingRow[] receivers;public CabinTexturePtr[] colors;}
 [Serializable]class CabinBindingRow{public long id;public int index;public Vector4 scaleOffset;}
 [Serializable]class CabinTexturePtr{public string guid;}
 [Serializable]class CabinColliderConfig{public CabinColliderRow[] colliders;}
 [Serializable]class CabinColliderRow{public long id;public int type,index,direction,cookingOptions;public int[] chain;public string path;public Vector3 center,size;public float radius,height;public bool convex,enabled,isTrigger;}
 public static string CabinColliders(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var root=Objects().Single(o=>o.name==CabinName);var config=JsonUtility.FromJson<CabinColliderConfig>(File.ReadAllText("Assets/ScratchCabin/collider-original-fields.json"));int n=0;
  foreach(var row in config.colliders){var t=root.transform;foreach(int i in row.chain)t=t.GetChild(i);var type=row.type==65?typeof(BoxCollider):row.type==136?typeof(CapsuleCollider):typeof(MeshCollider);var collider=(Collider)t.GetComponents(type)[row.index];
   if(collider is BoxCollider){var box=(BoxCollider)collider;box.center=row.center;box.size=row.size;}
   else if(collider is CapsuleCollider){var capsule=(CapsuleCollider)collider;capsule.center=row.center;capsule.radius=row.radius;capsule.height=row.height;capsule.direction=row.direction;}
   else if(collider is MeshCollider){var mesh=(MeshCollider)collider;mesh.convex=row.convex;mesh.cookingOptions=(MeshColliderCookingOptions)row.cookingOptions;}
   collider.enabled=row.enabled;collider.isTrigger=row.isTrigger;EditorUtility.SetDirty(collider);n++;
  }
  Physics.SyncTransforms();EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());EditorSceneManager.SaveScene(SceneManager.GetActiveScene());AssetDatabase.SaveAssets();return "Restored exact original shapes and flags for "+n+" colliders from source YAML; Unity 6 to 2021 compatibility correction.";
 }
 public static string CabinFit(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var root=Objects().Single(o=>o.name==CabinName);var front=Child(root.transform,"Doors and windows/FrontDoorFrame");
  root.transform.rotation=Quaternion.Euler(0,90,0);root.transform.position+=new Vector3(382,HouseSiteBase+1.05f,320.5f)-front.position;
  int meshFixes=0,lodFixes=0;foreach(var f in root.GetComponentsInChildren<MeshFilter>(true).Where(f=>!f.sharedMesh)){var sibling=f.transform.parent.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(s=>s.sharedMesh);if(!sibling)throw new Exception("No original LOD mesh for "+PathOf(f.transform));f.sharedMesh=sibling.sharedMesh;meshFixes++;}
  var groups=root.GetComponentsInChildren<LODGroup>(true);foreach(var group in groups){var lods=group.GetLODs();bool dirty=false;for(int i=0;i<lods.Length;i++){var before=lods[i].renderers;var after=before.Where(r=>r&&r.GetComponentInParent<LODGroup>()==group).Distinct().ToArray();if(after.Length!=before.Length){lodFixes+=before.Length-after.Length;lods[i].renderers=after;dirty=true;}}if(dirty){group.SetLODs(lods);group.RecalculateBounds();}}
  root.GetComponent<SenderoCabinLighting>().Apply();EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());EditorSceneManager.SaveScene(SceneManager.GetActiveScene());AssetDatabase.SaveAssets();
  string result="Facade faces south; original scale retained. Reused original LOD0 mesh for "+meshFixes+" empty garbage-bag LODs; removed "+lodFixes+" duplicate/non-owning LOD references.";File.WriteAllText(Path.Combine(Dir,"cabin-fit.txt"),result);return result;
 }
 public static string CabinFinish(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var root=Objects().Single(o=>o.name==CabinName);PrefabUtility.ApplyPrefabInstance(root,InteractionMode.AutomatedAction);
  root.GetComponent<SenderoCabinLighting>().Apply();EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());EditorSceneManager.SaveScene(SceneManager.GetActiveScene());AssetDatabase.SaveAssets();
  var rs=Child(root.transform,"SC_House").GetComponentsInChildren<MeshRenderer>(true).Where(r=>r.enabled&&r.gameObject.activeInHierarchy).ToArray();var bounds=rs[0].bounds;foreach(var r in rs)bounds.Encapsulate(r.bounds);
  var report=new CabinPlacement{sourceScene="Scratch Creek/Parsonage",sourceRoot="House Stuff",position=root.transform.position,rotation=root.transform.eulerAngles,scale=root.transform.localScale,frontDoor=Child(root.transform,"Doors and windows/FrontDoorFrame").position,backDoor=Child(root.transform,"Doors and windows/BackDoorFrame").position,shellCenter=bounds.center,shellSize=bounds.size,objects=root.GetComponentsInChildren<Transform>(true).Length,renderers=root.GetComponentsInChildren<Renderer>(true).Length,colliders=root.GetComponentsInChildren<Collider>(true).Length};File.WriteAllText(Path.Combine(Dir,"cabin-placement.json"),JsonUtility.ToJson(report,true));return "Corrected prefab and scene saved; "+CabinCheck();
 }
 public static string CabinCenter(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var root=Objects().Single(o=>o.name==CabinName);var rs=Child(root.transform,"SC_House").GetComponentsInChildren<MeshRenderer>(true).Where(r=>r.enabled&&r.gameObject.activeInHierarchy).ToArray();var bounds=rs[0].bounds;foreach(var r in rs)bounds.Encapsulate(r.bounds);
  root.transform.position+=new Vector3(ClearingCenter.x-bounds.center.x,0,ClearingCenter.y-bounds.center.z);return CabinFinish();
 }
 public static string CabinReview(string value){
  var house=Objects().FirstOrDefault(o=>o.name==CabinName);if(!house)throw new Exception("House missing");
  var front=Child(house.transform,"Doors and windows/FrontDoorFrame");
  if(value=="editor"){Selection.activeGameObject=house;if(SceneView.lastActiveSceneView){var v=SceneView.lastActiveSceneView;v.sceneLighting=false;v.sceneViewState.showFog=false;v.drawGizmos=false;v.LookAt(front.position+Vector3.up*3+Vector3.forward*7,Quaternion.Euler(23,0,0),24);}return "House selected";}
  var player=Objects().FirstOrDefault(o=>o.name=="Jugador original Ironbark");var cc=player.GetComponent<CharacterController>();cc.enabled=false;
  Vector3 pos=front.position+Vector3.back*(value=="near"?7:22);pos.y=Terrain.activeTerrain.SampleHeight(pos)+Terrain.activeTerrain.transform.position.y+.88f;
  player.transform.position=pos;var camera=player.GetComponentInChildren<Camera>(true);var look=front.position+Vector3.up*3-camera.transform.position;player.transform.rotation=Quaternion.Euler(0,Quaternion.LookRotation(look).eulerAngles.y,0);camera.transform.localRotation=Quaternion.Euler(Quaternion.LookRotation(look).eulerAngles.x,0,0);cc.enabled=true;return "Review pose "+player.transform.position;
 }
 public static string CabinCheck(){
  var root=Objects().Single(o=>o.name==CabinName);var all=root.GetComponentsInChildren<Transform>(true);var missing=all.Sum(t=>GameObjectUtility.GetMonoBehavioursWithMissingScriptCount(t.gameObject));var renderers=root.GetComponentsInChildren<Renderer>(true);var mats=renderers.SelectMany(r=>r.sharedMaterials).Distinct().ToArray();
  var errors=new List<string>();if(missing>0)errors.Add("Missing scripts "+missing);
  foreach(var r in renderers)if(r.sharedMaterials.Any(m=>!m||!m.shader||!m.shader.isSupported))errors.Add("Material "+PathOf(r.transform));
  foreach(var f in root.GetComponentsInChildren<MeshFilter>(true))if(!f.sharedMesh)errors.Add("Mesh "+PathOf(f.transform));
  foreach(var r in root.GetComponentsInChildren<MeshRenderer>(true)){var so=new SerializedObject(r);if(so.FindProperty("m_StaticBatchInfo.subMeshCount").intValue>0)errors.Add("Unconverted batch "+PathOf(r.transform));}
  var text="Play="+EditorApplication.isPlaying+" objects="+all.Length+" renderers="+renderers.Length+" materials="+mats.Length+" missingScripts="+missing+" errors="+errors.Count+"\n"+string.Join("\n",errors);File.WriteAllText(Path.Combine(Dir,"cabin-check.txt"),text);return text;
 }
 public static string CabinGeometryCheck(){
  var root=Objects().Single(o=>o.name==CabinName);var rows=root.GetComponentsInChildren<Renderer>(true).Where(r=>r.enabled&&r.gameObject.activeInHierarchy).Select(r=>new CabinGeometry{path=PathOf(r.transform),center=r.bounds.center,size=r.bounds.size,min=r.bounds.min,max=r.bounds.max}).ToArray();File.WriteAllText(Path.Combine(Dir,"cabin-world-geometry.json"),JsonUtility.ToJson(new CabinGeometryReport{geometry=rows},true));
  var cols=root.GetComponentsInChildren<Collider>(true).Where(c=>c.enabled&&!c.isTrigger&&c.gameObject.activeInHierarchy).Select(c=>new CabinGeometry{path=PathOf(c.transform),center=c.bounds.center,size=c.bounds.size,min=c.bounds.min,max=c.bounds.max}).ToArray();File.WriteAllText(Path.Combine(Dir,"cabin-world-colliders.json"),JsonUtility.ToJson(new CabinGeometryReport{geometry=cols},true));
  var text=new List<string>();Physics.SyncTransforms();for(float z=297;z<=327;z+=1){var hits=Physics.RaycastAll(new Vector3(382,22,z),Vector3.down,30,~0,QueryTriggerInteraction.Ignore).OrderBy(h=>h.distance).Take(4);text.Add(z+" "+string.Join(" | ",hits.Select(h=>h.point.y.ToString("F3")+" "+PathOf(h.transform))));}
  File.WriteAllLines(Path.Combine(Dir,"cabin-approach-ground.txt"),text);return string.Join("\n",text);
 }
 public static string CabinDaylight(){
  if(EditorApplication.isPlaying)throw new Exception("Edit mode required");var root=Objects().Single(o=>o.name==CabinName);var front=Child(root.transform,"Doors and windows/FrontDoorFrame");
  var temporary=new GameObject("Temporary house diagnostic camera");var camera=temporary.AddComponent<Camera>();camera.transform.position=front.position+new Vector3(0,9,-18);camera.transform.LookAt(front.position+new Vector3(3,3,8));camera.fieldOfView=57;camera.farClipPlane=220;
  bool fog=RenderSettings.fog;var ambient=RenderSettings.ambientLight;var sun=RenderSettings.sun;float intensity=sun.intensity;var old=RenderTexture.active;var rt=RenderTexture.GetTemporary(1440,900,24);var tex=new Texture2D(1440,900,TextureFormat.RGB24,false);
  try{RenderSettings.fog=false;RenderSettings.ambientLight=new Color(.38f,.4f,.42f);sun.intensity=.75f;camera.targetTexture=rt;camera.Render();RenderTexture.active=rt;tex.ReadPixels(new Rect(0,0,1440,900),0,0);tex.Apply();var p=Path.Combine(Dir,"cabin-daylight-diagnostic.png");File.WriteAllBytes(p,tex.EncodeToPNG());return p+"; temporary daylight only";}
  finally{RenderSettings.fog=fog;RenderSettings.ambientLight=ambient;sun.intensity=intensity;RenderTexture.active=old;camera.targetTexture=null;RenderTexture.ReleaseTemporary(rt);UnityEngine.Object.DestroyImmediate(tex);UnityEngine.Object.DestroyImmediate(temporary);}
 }
 }}


