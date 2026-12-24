using UnityEditor;using System.Collections.Generic;using UnityEngine;using UnityEditor.Build;using UnityEditor.Rendering;using UnityEngine.Rendering;
namespace Sendero {
 // Used exclusively by StoryBuildQA for -nographics transport tests. Ordinary builds and the Editor retain every visual variant.
 public sealed class StoryQAShaderStrip:IPreprocessShaders {
  public static bool Active {get=>SessionState.GetBool("Sendero.StoryQABuild",false);set=>SessionState.SetBool("Sendero.StoryQABuild",value);}public int callbackOrder=>9999;
  public void OnProcessShader(Shader shader,ShaderSnippetData snippet,IList<ShaderCompilerData> data){if(!Active)return;while(data.Count>1)data.RemoveAt(data.Count-1);}
 }
}
