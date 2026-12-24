// Independent camera-border filter; does not edit the recovered VHS presets.
using UnityEngine;using UnityEngine.UI;using UnityEngine.EventSystems;
[RequireComponent(typeof(Camera))]
public sealed class SenderoCameraBorders:MonoBehaviour {
 public enum BorderMode{Off,Soft,Strong}
 public BorderMode mode;public Material material;public SenderoNightToggle night;public Button button;public Text label;
 void OnEnable(){if(Application.isPlaying&&button)button.onClick.AddListener(Toggle);Refresh();}
 void Update(){if(Input.GetKeyDown(KeyCode.B)&&!SenderoJuliaGreeting.ConversationActive)Toggle();}
 public void Toggle(){mode=(BorderMode)(((int)mode+1)%3);Refresh();if(EventSystem.current)EventSystem.current.SetSelectedGameObject(null);}
 void Refresh(){if(label)label.text=mode==BorderMode.Off?"BORDES: NO  [B]":mode==BorderMode.Soft?"BORDES: SUAVES  [B]":"BORDES: INTENSOS  [B]";}
 void OnRenderImage(RenderTexture source,RenderTexture destination){float exposure=night?night.ScreenExposure:1;if(!material||(mode==BorderMode.Off&&exposure==1)){Graphics.Blit(source,destination);return;}material.SetFloat("_Strength",mode==BorderMode.Strong?.94f:mode==BorderMode.Soft?.55f:0);material.SetFloat("_Start",mode==BorderMode.Strong?.38f:.83f);material.SetFloat("_End",mode==BorderMode.Strong?1.10f:1.13f);material.SetFloat("_Exposure",exposure);Graphics.Blit(source,destination,material);}
 void OnDisable(){if(button)button.onClick.RemoveListener(Toggle);}
}
