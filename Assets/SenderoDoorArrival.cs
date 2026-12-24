// New local arrival sequence. The door motion, sounds, UI fonts and NPC assets are recovered.
using UnityEngine;
public sealed class SenderoDoorArrival : MonoBehaviour {
 public enum Stage { FirstReady,FirstKnocking,FirstWaiting,FirstThought,SecondReady,SecondKnocking,SecondWaiting,SecondThought,Unlocked }
 public SenderoDoor door;public SenderoIronbarkDialogue dialogue;public AudioSource knocks;public AudioClip singleKnock;
 public float knockSpacing=.30f,firstWait=2.6f,secondWait=1.3f,firstThoughtSeconds=2.1f,secondThoughtSeconds=2.5f;
 public string firstThought="No hay nadie.",secondThought="Voy a probar si está abierto.";
 [System.NonSerialized]public Stage stage=Stage.FirstReady;
 [System.NonSerialized]public int bursts,knockCount;[System.NonSerialized]public float firstStarted=-1,secondStarted=-1,unlockedAt=-1;
 float age;int hitIndex;bool ownsText;
 public bool ReadyToOpen=>stage==Stage.Unlocked;
 public string Prompt=>stage==Stage.FirstReady?"E / clic · Tocar la puerta":stage==Stage.SecondReady?"E / clic · Volver a tocar":stage==Stage.Unlocked?"E / clic · Probar si esta abierto":stage==Stage.FirstKnocking||stage==Stage.SecondKnocking?"Llamando a la puerta...":"Esperando una respuesta...";
 public bool TryKnock(){if(stage!=Stage.FirstReady&&stage!=Stage.SecondReady)return false;if(!door||door.isOpen||!knocks||!singleKnock)return false;bool first=stage==Stage.FirstReady;stage=first?Stage.FirstKnocking:Stage.SecondKnocking;age=0;hitIndex=0;bursts++;if(first)firstStarted=Time.time;else secondStarted=Time.time;HideThought();return true;}
 void Update(){if(GameManager.instance&&GameManager.instance.isPaused)return;age+=Time.deltaTime;
  if(stage==Stage.FirstKnocking||stage==Stage.SecondKnocking){int count=stage==Stage.FirstKnocking?3:4;while(hitIndex<count&&age>=hitIndex*knockSpacing){knocks.PlayOneShot(singleKnock);knockCount++;hitIndex++;}if(hitIndex==count&&age>=(count-1)*knockSpacing+singleKnock.length+.1f)Change(stage==Stage.FirstKnocking?Stage.FirstWaiting:Stage.SecondWaiting);return;}
  if(stage==Stage.FirstWaiting&&age>=firstWait){Change(Stage.FirstThought);ShowThought(firstThought);}
  else if(stage==Stage.FirstThought&&age>=firstThoughtSeconds){HideThought();Change(Stage.SecondReady);}
  else if(stage==Stage.SecondWaiting&&age>=secondWait){Change(Stage.SecondThought);ShowThought(secondThought);}
  else if(stage==Stage.SecondThought&&age>=secondThoughtSeconds){HideThought();Change(Stage.Unlocked);unlockedAt=Time.time;}
 }
 void Change(Stage value){stage=value;age=0;}
 void ShowThought(string text){if(dialogue){dialogue.Show(text,"");ownsText=true;}}
 void HideThought(){if(ownsText&&dialogue)dialogue.Hide();ownsText=false;}
 void OnDisable(){HideThought();if(knocks)knocks.Stop();}
}
