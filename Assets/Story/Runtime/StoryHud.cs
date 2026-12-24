using System;using UnityEngine;using UnityEngine.UI;using TMPro;
namespace Sendero.Story {
 [DefaultExecutionOrder(3100)]public sealed class StoryHud:MonoBehaviour {
  public Canvas canvas;public TextMeshProUGUI objective,interaction,parkingLabel,chapter;public Image holdTrack,holdFill;public RectTransform[] parkingLines;
  StoryDirector director;string lastObjective="";float objectiveSince;
  void LateUpdate(){director=StoryDirector.Instance;bool active=director&&director.Active;if(canvas)canvas.enabled=active;if(!active||!canvas)return;
   string next=director.CurrentObjective;if(next!=lastObjective){lastObjective=next;objectiveSince=Time.unscaledTime;}objective.text=next;objective.alpha=Mathf.Clamp01((Time.unscaledTime-objectiveSince)/.25f);chapter.text="OBJETIVO";
   interaction.text=director.ConversationVisible?"":director.CurrentInteraction;bool held=interaction.text.Contains("%");holdTrack.enabled=holdFill.enabled=held;
   if(held){int start=interaction.text.LastIndexOf('·');int end=interaction.text.LastIndexOf('%');if(start>=0&&end>start&&float.TryParse(interaction.text.Substring(start+1,end-start-1),out var value))holdFill.fillAmount=value/100f;}
   bool parking=director.GuidedParking;parkingLabel.enabled=parking;if(parking){parkingLabel.text=director.VehicleStopping?"ESTACIONANDO…":"DETENÉ EL AUTO JUNTO A LA CASA";parkingLabel.text+="\n"+Mathf.RoundToInt(director.ParkingDistance)+" m";}
   DrawParking(parking);
  }
  void DrawParking(bool visible){if(parkingLines==null)return;foreach(var line in parkingLines)if(line)line.gameObject.SetActive(false);if(!visible)return;var b=director.bindings;var c=b.player.vehiclePlayer.eyes;var t=b.parking;float width=2.3f,length=3.8f,stub=.95f;float scale=canvas.scaleFactor;int n=0;Vector2 center=Vector2.zero;int projected=0;
   for(int x=-1;x<=1;x+=2)for(int z=-1;z<=1;z+=2){Vector3 corner=t.position+t.right*(x*width)+t.forward*(z*length);corner.y=Terrain.activeTerrain.SampleHeight(corner)+Terrain.activeTerrain.transform.position.y+.08f;var s=c.WorldToScreenPoint(corner);if(s.z<=.2f){n+=2;continue;}center+=(Vector2)s;projected++;foreach(var toward in new[]{-t.right*x,-t.forward*z}){var end=c.WorldToScreenPoint(corner+toward*stub);if(end.z>.2f)Line(n,s,end,scale);n++;}}
   if(projected>0){parkingLabel.rectTransform.anchorMin=parkingLabel.rectTransform.anchorMax=Vector2.zero;parkingLabel.rectTransform.anchoredPosition=center/projected/scale+Vector2.up*45;parkingLabel.alignment=TextAlignmentOptions.Center;}else{parkingLabel.rectTransform.anchorMin=parkingLabel.rectTransform.anchorMax=new Vector2(.5f,.65f);parkingLabel.rectTransform.anchoredPosition=Vector2.zero;}
  }
  void Line(int index,Vector3 a,Vector3 b,float scale){if(index>=parkingLines.Length||!parkingLines[index])return;var line=parkingLines[index];Vector2 first=(Vector2)a/scale,last=(Vector2)b/scale;Vector2 delta=last-first;line.gameObject.SetActive(true);line.anchorMin=line.anchorMax=Vector2.zero;line.pivot=new Vector2(.5f,.5f);line.anchoredPosition=(first+last)*.5f;line.sizeDelta=new Vector2(delta.magnitude,2.5f);line.localRotation=Quaternion.Euler(0,0,Mathf.Atan2(delta.y,delta.x)*Mathf.Rad2Deg);}
  void OnDisable(){if(canvas)canvas.enabled=false;}
 }
}
