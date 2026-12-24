// NEW recovery adapter/data catalog. Contents are the recovered original tables.
using System;
using System.Linq;
using System.Reflection;
using UnityEngine;
using UnityEngine.AddressableAssets;
using UnityEngine.Localization;
using UnityEngine.Localization.Settings;
using UnityEngine.Localization.Tables;
using UnityEngine.ResourceManagement.AsyncOperations;
namespace IronbarkRecovery {
 public sealed class RecoveredLocalizationCatalog:ScriptableObject {
  public LocalizationSettings settings;
  public Locale[] locales;
  public StringTable[] tables;
 }
 public static class RecoveredLocalizationRuntime {
  [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
  public static void Bind(){
   var catalog=Resources.Load<RecoveredLocalizationCatalog>("IronbarkLocalizationCatalog");if(!catalog||!catalog.settings){Debug.LogError("Recovered localization catalog is absent");return;}
   var settings=catalog.settings;LocalizationSettings.Instance=settings;settings.ResetState();var locales=settings.GetAvailableLocales() as LocalesProvider;if(locales==null)throw new Exception("Original LocalesProvider absent");locales.ResetState();foreach(var locale in catalog.locales.Where(l=>l))locales.AddLocale(locale);
   AsyncOperationHandle completed=Addressables.ResourceManager.CreateCompletedOperation<object>(null,null);typeof(LocalesProvider).GetField("m_LoadOperation",BindingFlags.Instance|BindingFlags.NonPublic).SetValue(locales,(AsyncOperationHandle?)completed);
   var database=settings.GetStringDatabase();database.ResetState();var baseType=database.GetType().BaseType;var register=baseType.GetMethod("RegisterTableOperation",BindingFlags.Instance|BindingFlags.NonPublic);int count=0;
   var englishDialogue=catalog.tables.FirstOrDefault(t=>t&&t.SharedData&&t.SharedData.TableCollectionName=="Dialogue"&&t.LocaleIdentifier.Code=="en");int englishFallbacks=0;
   foreach(var table in catalog.tables.Where(t=>t&&t.SharedData)){
    var registeredTable=table.SharedData.TableCollectionName=="Dialogue"?RecoveredDialogueFallback.Prepare(table,englishDialogue,ref englishFallbacks):table;
    var handle=Addressables.ResourceManager.CreateCompletedOperation(registeredTable,(string)null);register.Invoke(database,new object[]{handle,table.LocaleIdentifier,table.SharedData.TableCollectionName});count++;
   }
   Debug.Log("IRONBARK_ORIGINAL_ENGLISH_FALLBACK missing entries="+englishFallbacks+"; original editable tables unchanged");
   baseType.GetField("m_PreloadOperationHandle",BindingFlags.Instance|BindingFlags.NonPublic).SetValue(database,completed);var assetDatabase=settings.GetAssetDatabase();assetDatabase.GetType().BaseType.GetField("m_PreloadOperationHandle",BindingFlags.Instance|BindingFlags.NonPublic).SetValue(assetDatabase,completed);
   var selected=catalog.locales.FirstOrDefault(l=>l&&l.Identifier.Code=="es")??catalog.locales.FirstOrDefault(l=>l&&l.Identifier.Code=="en");if(selected)settings.SetSelectedLocale(selected);
   Debug.Log("IRONBARK_RECOVERED_LOCALIZATION tables="+count+" locales="+catalog.locales.Length+" selected="+(selected?selected.Identifier.Code:"none"));
  }
 }
}
