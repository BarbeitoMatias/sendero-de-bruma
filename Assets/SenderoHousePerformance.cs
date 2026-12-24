// NEW scene integration: recover runtime static batching while preserving editable source objects.
// Baked illumination is retained; only nearby dynamic lights/shadows are scheduled.
using System.Linq;using UnityEngine;using UnityEngine.Rendering;
public sealed class SenderoHousePerformance:MonoBehaviour {
 public Transform player;public bool combineMeshes=true;public int shadowBudget=2;public float shadowDistance=10;
 [System.NonSerialized]public int combinedRenderers,liveLights,shadowLights;
 class LightState{public Light light;public bool enabled;public LightShadows shadows;public float range;}
 class ShadowState{public Renderer renderer;public ShadowCastingMode mode;public bool enabled,small;public Vector3 center;}
 LightState[] lights;ShadowState[] interior;float next;
 void Start(){lights=GetComponentsInChildren<Light>(true).Where(l=>l.bakingOutput.lightmapBakeType!=LightmapBakeType.Baked&&l.type!=LightType.Directional).Select(l=>new LightState{light=l,enabled=l.enabled,shadows=l.shadows,range=l.range}).ToArray();
  interior=GetComponentsInChildren<Renderer>(true).Where(r=>IsInterior(r.transform)).Select(r=>new ShadowState{renderer=r,mode=r.shadowCastingMode,enabled=r.enabled,small=r.bounds.size.magnitude<3.5f,center=r.bounds.center}).ToArray();
  if(combineMeshes){var objects=GetComponentsInChildren<MeshFilter>(true).Where(f=>f.sharedMesh&&f.sharedMesh.isReadable&&f.GetComponent<MeshRenderer>()&&f.gameObject.activeInHierarchy&&!f.GetComponentInParent<SenderoDoor>()&&!f.GetComponentInParent<HorrorGrabbable>()&&!f.GetComponentInParent<Animator>()&&!InsideDoorFolder(f.transform)).Select(f=>f.gameObject).Distinct().ToArray();combinedRenderers=objects.Length;if(objects.Length>0)StaticBatchingUtility.Combine(objects,gameObject);}
  UpdateLights();
 }
 bool InsideDoorFolder(Transform t){while(t&&t!=transform){if(t.name=="Doors and windows")return true;t=t.parent;}return false;}
 bool IsInterior(Transform t){while(t&&t!=transform){if(t.name=="Interior"||t.name=="Basement")return true;t=t.parent;}return false;}
 void Update(){if(Time.time<next)return;next=Time.time+.2f;UpdateLights();}
 void UpdateLights(){if(lights==null||!player)return;var near=lights.Where(s=>s.enabled&&s.light&&s.light.gameObject.activeInHierarchy).OrderBy(s=>(s.light.transform.position-player.position).sqrMagnitude).ToArray();int shadows=0;liveLights=0;
  foreach(var s in near){float distance=Vector3.Distance(s.light.transform.position,player.position);bool active=distance<Mathf.Clamp(s.range+2,6,16);s.light.enabled=active;if(!active){s.light.shadows=LightShadows.None;continue;}liveLights++;if(s.shadows!=LightShadows.None&&distance<shadowDistance&&shadows<shadowBudget){s.light.shadows=s.shadows;shadows++;}else s.light.shadows=LightShadows.None;}shadowLights=shadows;
  if(interior!=null)foreach(var s in interior)if(s.renderer&&!s.renderer.GetComponentInParent<HorrorGrabbable>()){float distance=Vector3.Distance(s.center,player.position);s.renderer.shadowCastingMode=distance<11?s.mode:ShadowCastingMode.Off;s.renderer.enabled=s.enabled&&(!s.small||distance<20);}
 }
 void OnDisable(){if(lights!=null)foreach(var s in lights)if(s.light){s.light.enabled=s.enabled;s.light.shadows=s.shadows;}if(interior!=null)foreach(var s in interior)if(s.renderer){s.renderer.shadowCastingMode=s.mode;s.renderer.enabled=s.enabled;}}
}

