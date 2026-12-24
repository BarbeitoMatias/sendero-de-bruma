// New selectable presets around the recovered VHS component. Original shader/code is unchanged.
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.EventSystems;
public sealed class SenderoVhsToggle:MonoBehaviour {
 public enum VhsMode { Desactivado=0, Suave=1, Medio=3, Original=2 }
 public postVHSPro effect;
 public Button button;
 public Text label;
 public VhsMode mode=VhsMode.Medio;
 [System.NonSerialized] public int toggles;
 [System.Serializable] sealed class Settings {
  public float bleed,grain,jitterH,jitterV,signalNoise,tapeNoise,lineNoise,feedback,fisheye,noiseRows;
  public bool stretch,twitchH,twitchV;
  public static Settings Capture(postVHSPro e){return new Settings{bleed=e.bleedAmount,grain=e.filmGrainAmount,jitterH=e.jitterHAmount,jitterV=e.jitterVAmount,signalNoise=e.signalNoiseAmount,tapeNoise=e.tapeNoiseAmount,lineNoise=e.lineNoiseAmount,feedback=e.feedbackAmount,fisheye=e.fisheyeBend,noiseRows=e.noiseLinesNum,stretch=e.stretchOn,twitchH=e.twitchHOn,twitchV=e.twitchVOn};}
  public void Apply(postVHSPro e){e.bleedAmount=bleed;e.filmGrainAmount=grain;e.jitterHAmount=jitterH;e.jitterVAmount=jitterV;e.signalNoiseAmount=signalNoise;e.tapeNoiseAmount=tapeNoise;e.lineNoiseAmount=lineNoise;e.feedbackAmount=feedback;e.fisheyeBend=fisheye;e.noiseLinesNum=noiseRows;e.stretchOn=stretch;e.twitchHOn=twitchH;e.twitchVOn=twitchV;}
 }
 [SerializeField] Settings originalSettings;
 [SerializeField] bool originalEnabled=true;
 [SerializeField] bool originalCaptured;
 public void CaptureOriginalPreset(){if(!effect)return;originalSettings=Settings.Capture(effect);originalEnabled=effect.enabled;originalCaptured=true;}
 void OnEnable(){if(!Application.isPlaying||!effect||!button)return;if(!originalCaptured)CaptureOriginalPreset();button.onClick.AddListener(ToggleVhs);SetMode(mode);}
 void Update(){if(Input.GetKeyDown(KeyCode.V))ToggleVhs();}
 public void ToggleVhs(){SetMode(mode==VhsMode.Desactivado?VhsMode.Suave:mode==VhsMode.Suave?VhsMode.Medio:mode==VhsMode.Medio?VhsMode.Original:VhsMode.Desactivado);toggles++;if(EventSystem.current)EventSystem.current.SetSelectedGameObject(null);}
 public void SetMode(VhsMode value){if(!effect)return;if(!originalCaptured)CaptureOriginalPreset();originalSettings.Apply(effect);mode=value;if(mode==VhsMode.Suave||mode==VhsMode.Medio){bool middle=mode==VhsMode.Medio;float amount=middle?.7f:.4f;effect.bleedAmount*=amount;effect.filmGrainAmount*=amount;effect.jitterHAmount*=middle?.675f:.35f;effect.jitterVAmount*=middle?.675f:.35f;effect.signalNoiseAmount*=amount;effect.tapeNoiseAmount*=middle?.675f:.35f;effect.lineNoiseAmount*=middle?.65f:.3f;effect.feedbackAmount*=amount;effect.fisheyeBend*=middle?.75f:.5f;float softRows=Mathf.Max(originalSettings.noiseRows,480);effect.noiseLinesNum=middle?Mathf.Lerp(originalSettings.noiseRows,softRows,.5f):softRows;effect.stretchOn=false;effect.twitchHOn=false;effect.twitchVOn=false;}effect.enabled=mode!=VhsMode.Desactivado;RefreshLabel();}
 public void RefreshLabel(){if(label)label.text="VHS: "+mode.ToString().ToUpperInvariant()+"  [V]";}
 void OnDisable(){if(button)button.onClick.RemoveListener(ToggleVhs);if(effect&&originalCaptured&&originalSettings!=null){originalSettings.Apply(effect);effect.enabled=originalEnabled;}}
}
