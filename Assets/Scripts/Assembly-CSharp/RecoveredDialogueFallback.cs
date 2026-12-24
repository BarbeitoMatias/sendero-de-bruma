// NEW narrow data-loading repair. Only original recovered English text is used.
// Original editable translation tables remain unchanged; no translation invented.
using System.Linq;
using UnityEngine;
using UnityEngine.Localization.Tables;
namespace IronbarkRecovery {
 public static class RecoveredDialogueFallback {
  public static StringTable Prepare(StringTable table,StringTable english,ref int count){
   if(!table||!english||table==english||table.SharedData!=english.SharedData)return table;
   var absent=english.Values.Where(e=>table.GetEntry(e.KeyId)==null).ToArray();if(absent.Length==0)return table;
   var runtime=Object.Instantiate(table);runtime.name=table.name+" [original English fallback in memory]";
   foreach(var entry in absent){var copy=runtime.AddEntry(entry.KeyId,entry.LocalizedValue);foreach(var metadata in entry.MetadataEntries)copy.AddMetadata(metadata);count++;}
   return runtime;
  }
 }
}
