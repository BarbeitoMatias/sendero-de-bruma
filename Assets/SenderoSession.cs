// NEW minimal connection for the standalone scenery prototype.
// Walking, camera effects, flashlight model, sway and switch sounds are recovered components.
using UnityEngine;
public sealed class SenderoSession:MonoBehaviour {
 public FlashLight flashlight;
 public AudioSource[] ambience;
 [System.NonSerialized] public int flashlightPresses, movementFrames;
 void Start(){var g=GameManager.instance;g.audioMixer.SetFloat("Game",0);g.audioMixer.SetFloat("Ambience",-5);foreach(var a in ambience)if(a&&a.clip&&!a.isPlaying)a.Play();Application.runInBackground=true;}
 void Update(){if(SenderoJuliaGreeting.ConversationActive)return;if(Input.GetKey(KeyCode.W))movementFrames++;var g=GameManager.instance;if(Input.GetKeyDown(KeyCode.Escape)){g.isPaused=!g.isPaused;if(g.isPaused){Cursor.lockState=CursorLockMode.None;Cursor.visible=true;}else g.HideCursor();}if((Input.GetKeyDown(KeyCode.F)||(UnityEngine.InputSystem.Keyboard.current!=null&&UnityEngine.InputSystem.Keyboard.current.fKey.wasPressedThisFrame))&&!g.isPaused&&(!(flashlight is SenderoScratchFlashlight heldLamp)||!heldLamp.IsDropped)){flashlightPresses++;if(flashlight.isOn)flashlight.TurnFlashlightOff();else flashlight.TurnFlashlightOn();}}
}
