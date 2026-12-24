// Integration tooling for the user's complete Peugeot 504 from the separate B1 project.
using System;using System.IO;using System.Linq;using UnityEngine;using UnityEditor;using UnityEditor.SceneManagement;
namespace Sendero {public static partial class Tools {
 public static string PrepareVehicleImport(){if(EditorApplication.isPlaying)throw new Exception("Stop Play first");EditorSceneManager.SaveOpenScenes();var settings=new SerializedObject(AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/ProjectSettings.asset")[0]);var input=settings.FindProperty("activeInputHandler");if(input==null)throw new Exception("Input backend setting unavailable");input.intValue=2;settings.ApplyModifiedPropertiesWithoutUndo();AssetDatabase.SaveAssets();EditorApplication.delayCall+=()=>EditorApplication.Exit(0);return "Saved project. Enabling both original and vehicle input backends; editor closes for compatibility import and restart.";}
}}
