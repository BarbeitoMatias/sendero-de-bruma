#if UNITY_EDITOR
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;
namespace Sendero {
 public static partial class Tools {
  public static string StoryDialogueAutoConfigure(){
   if(EditorApplication.isPlaying)throw new System.Exception("Saved Edit Mode required");
   var d=Object.FindObjectOfType<Sendero.Story.StoryDirector>();
   if(!d)throw new System.Exception("Story director missing");
   d.waitForDialogueInput=false;d.automaticReadHold=1.25f;d.automaticReplyDelay=.4f;
   EditorUtility.SetDirty(d);EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());
   EditorSceneManager.SaveScene(SceneManager.GetActiveScene());AssetDatabase.SaveAssets();
   string report=JsonUtility.ToJson(new AutoDialogueSettings{automatic=!d.waitForDialogueInput,readHold=d.automaticReadHold,replyDelay=d.automaticReplyDelay,scene=SceneManager.GetActiveScene().path},true);
   File.WriteAllText(Path.Combine(Dir,"dialogue-auto-settings.json"),report);return report;
  }
  [System.Serializable]class AutoDialogueSettings{public bool automatic;public float readHold,replyDelay;public string scene;}
 }
}
#endif
