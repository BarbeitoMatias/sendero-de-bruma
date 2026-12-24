using System;
using System.IO;
using System.Linq;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using UnityEngine.EventSystems;
using UnityEditor;
using UnityEditor.Events;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;
using TMPro;

namespace Sendero
{
    public static partial class Tools
    {
        public static string StoryPolishDialogue()
        {
            if (EditorApplication.isPlaying) throw new Exception("Saved Edit scene required");
            var d = Objects().Select(o => o.GetComponent<SenderoIronbarkDialogue>()).Where(x => x).Distinct().Single();
            var bold = AssetDatabase.LoadAssetAtPath<TMP_FontAsset>("Assets/Resources/fonts & materials/dogicapixelbold SDF.asset");
            var regular = AssetDatabase.LoadAssetAtPath<TMP_FontAsset>("Assets/Resources/fonts & materials/dogicapixel SDF.asset");
            if (!bold || !regular || !d.line || !d.option || !d.optionPanel || !d.button) throw new Exception("Recovered dialogue references missing");
            Directory.CreateDirectory("Assets/Story/Data");
            d.canvas.renderMode = RenderMode.ScreenSpaceOverlay;
            d.canvas.sortingOrder = 50;
            var scaler = d.canvas.GetComponent<CanvasScaler>();
            if (!scaler) scaler = d.canvas.gameObject.AddComponent<CanvasScaler>();
            scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
            scaler.referenceResolution = new Vector2(800, 600);
            scaler.matchWidthOrHeight = 0;
            var spanish=StorySpanishFallback();bold=StoryFontCopy(bold,"Assets/Story/Data/Ironbark Spanish Subtitle.asset",spanish);regular=StoryFontCopy(regular,"Assets/Story/Data/Ironbark Spanish Response.asset",spanish);
            SetRecoveredText(d.line, bold, "Assets/Story/Data/Dialogue Ironbark White.mat", 15.1f, FontStyles.Bold, Color.white, -2.13f);
            SetRecoveredText(d.option, regular, "Assets/Story/Data/Dialogue Ironbark Response.mat", 11.82f, FontStyles.Underline, new Color(.9254902f, .8901961f, .3960784f, 1), 0);
            d.charactersPerSecond = 30;
            d.subtitleWidth = 510f;
            d.responseWidth = 510f;
            d.subtitleLeft = .19f;
            d.responseLeft = .19f;
            d.subtitleBottom = .18f;
            d.responseBottom = .09f;
            foreach (var group in d.line.GetComponentsInParent<CanvasGroup>(true)) { group.alpha = 1; EditorUtility.SetDirty(group); }
            d.optionPanel.alpha = 1;
            d.optionPanel.ignoreParentGroups = true;
            d.button.transition = Selectable.Transition.None; // Recovered OptionView transition is None, so unavailable status never tints yellow to grey.
            d.button.targetGraphic = d.option;
            var navigation = d.button.navigation;
            navigation.mode = Navigation.Mode.None;
            d.button.navigation = navigation;
            var background = d.optionPanel.GetComponent<Image>();
            if (background) { background.color = Color.clear; background.raycastTarget = true; EditorUtility.SetDirty(background); }
            d.line.raycastTarget = false;
            d.option.raycastTarget = true;
            var hover = d.button.transform.Find("Fondo al señalar · original Ironbark");
            if (!hover)
            {
                var go = new GameObject("Fondo al señalar · original Ironbark", typeof(RectTransform), typeof(CanvasRenderer), typeof(Image));
                hover = go.transform;
                hover.SetParent(d.button.transform, false);
                hover.SetAsFirstSibling();
            }
            var hoverRect = (RectTransform)hover;
            hoverRect.anchorMin = Vector2.zero; hoverRect.anchorMax = Vector2.one;
            hoverRect.offsetMin = new Vector2(-6, -2); hoverRect.offsetMax = new Vector2(6, 2);
            hover.GetComponent<Image>().color = new Color(0, 0, 0, .5019608f);
            hover.GetComponent<Image>().raycastTarget = false;
            hover.gameObject.SetActive(false);
            var trigger = d.button.GetComponent<EventTrigger>();
            if (!trigger) trigger = d.button.gameObject.AddComponent<EventTrigger>();
            if (trigger.triggers == null) trigger.triggers = new List<EventTrigger.Entry>();
            AddDialogueHover(trigger, EventTriggerType.PointerEnter, hover.gameObject, true);
            AddDialogueHover(trigger, EventTriggerType.PointerExit, hover.gameObject, false);
            if (d.characterSound)
            {
                d.characterSound.enabled = true; d.characterSound.playOnAwake = false;
                d.characterSound.volume = .4f; d.characterSound.spatialBlend = 0;
                var clip = AssetDatabase.LoadAssetAtPath<AudioClip>("Assets/AudioClip/dialogue pop.ogg");
                if (clip) d.characterSound.clip = clip;
                EditorUtility.SetDirty(d.characterSound);
            }
            // Set a temporary string solely to calculate serialized geometry, then leave the saved canvas empty/inactive.
            d.Show("Buenas noches.", "Continuar [E]");
            d.Hide();
            foreach (var obj in new UnityEngine.Object[] { d, d.canvas, scaler, d.line, d.option, d.optionPanel, d.button, trigger, hover, d.line.rectTransform, d.option.rectTransform, d.optionPanel.transform }) EditorUtility.SetDirty(obj);
            EditorSceneManager.MarkSceneDirty(SceneManager.GetActiveScene());
            string notes = "Source: recovered Ironbark Yarn.Unity.View (30 chars/s, useFadeEffect=false, mark #00000090, represented by separate per-line backing quads to avoid TMP mark rendering over glyphs in this editor), OptionView and GameObject/Dialogue.prefab (yellow .9254902/.8901961/.3960784, underlined11.82, no Selectable transition, hover-only black .5019608). Subtitle bold15.1, character spacing-2.13, reference800x600, original widths361.099/479.06; this adaptation uses510 for Spanish text. Overlay anchors reconstruct the lower-screen band observed in original playmode-dialogue-working.png (subtitle about82% down, option about89% down); adaptive height is a new compatibility layout for long Spanish PDF lines, not a claim that the camera-space source hierarchy was copied verbatim. White material instances are derived copies; recovered font materials remain untouched. Manual story timing is owned by StoryDirector. Runtime keeps glyph alpha1, neutral flat UI material, lineSpacing40 for recovered font metrics, manual pagination and separate background quads.";
            File.WriteAllText(Path.Combine(Dir, "story-dialogue-polish.txt"), notes);
            return notes;
        }

        static TMP_FontAsset StorySpanishFallback(){string path="Assets/Story/Data/Public Pixel Spanish.asset";var asset=AssetDatabase.LoadAssetAtPath<TMP_FontAsset>(path);if(asset)return asset;var source=AssetDatabase.LoadAssetAtPath<Font>("Assets/Resources/fonts & materials/PublicPixel-0W6DP.ttf");if(!source)throw new Exception("Recovered Public Pixel source font missing");asset=TMP_FontAsset.CreateFontAsset(source,90,5,UnityEngine.TextCore.LowLevel.GlyphRenderMode.SDFAA,1024,1024,AtlasPopulationMode.Dynamic,true);asset.name="Public Pixel Spanish";AssetDatabase.CreateAsset(asset,path);string chars="áéíóúÁÉÍÓÚñÑüÜ¿¡…–—";if(!asset.TryAddCharacters(chars,out var missing))throw new Exception("Recovered source font cannot supply Spanish glyphs: "+missing);asset.atlasPopulationMode=AtlasPopulationMode.Static;AssetDatabase.AddObjectToAsset(asset.material,asset);foreach(var tex in asset.atlasTextures)AssetDatabase.AddObjectToAsset(tex,asset);EditorUtility.SetDirty(asset);EditorUtility.SetDirty(asset.material);foreach(var tex in asset.atlasTextures)EditorUtility.SetDirty(tex);return asset;}
        static TMP_FontAsset StoryFontCopy(TMP_FontAsset original,string path,TMP_FontAsset spanish){var copy=AssetDatabase.LoadAssetAtPath<TMP_FontAsset>(path);if(!copy){copy=UnityEngine.Object.Instantiate(original);copy.name=Path.GetFileNameWithoutExtension(path);AssetDatabase.CreateAsset(copy,path);}copy.fallbackFontAssetTable=new List<TMP_FontAsset>{spanish};foreach(var fallback in original.fallbackFontAssetTable)if(fallback&&fallback!=spanish)copy.fallbackFontAssetTable.Add(fallback);EditorUtility.SetDirty(copy);return copy;}
        static void SetRecoveredText(TextMeshProUGUI text, TMP_FontAsset font, string materialPath, float size, FontStyles style, Color color, float spacing)
        {
            var material = AssetDatabase.LoadAssetAtPath<Material>(materialPath);
            if (!material) { material = new Material(font.material); material.name = Path.GetFileNameWithoutExtension(materialPath); AssetDatabase.CreateAsset(material, materialPath); }
            if (material.HasProperty("_FaceColor")) material.SetColor("_FaceColor", Color.white);
            material.DisableKeyword("BEVEL_ON");if(material.HasProperty("_Diffuse"))material.SetFloat("_Diffuse",0);if(material.HasProperty("_Ambient"))material.SetFloat("_Ambient",1);if(material.HasProperty("_SpecularPower"))material.SetFloat("_SpecularPower",0);
            EditorUtility.SetDirty(material);
            text.font = font; text.fontSharedMaterial = material;
            text.fontSize = size; text.enableAutoSizing = false; text.fontStyle = style;
            text.faceColor=Color.white;text.outlineWidth=0;text.color = color; text.alpha = 1; text.canvasRenderer.SetColor(Color.white);
            text.enableVertexGradient = false;
            text.alignment = TextAlignmentOptions.BottomLeft;
            text.characterSpacing = spacing; text.wordSpacing = 0; text.lineSpacing = 40;
            text.enableWordWrapping = true; text.overflowMode = TextOverflowModes.Overflow;
            text.margin = Vector4.zero;
            text.rectTransform.localScale = Vector3.one;
            text.rectTransform.localRotation = Quaternion.identity;
        }

        static void AddDialogueHover(EventTrigger trigger, EventTriggerType type, GameObject target, bool active)
        {
            var entry = trigger.triggers.FirstOrDefault(e => e.eventID == type);
            if (entry == null) { entry = new EventTrigger.Entry { eventID = type }; trigger.triggers.Add(entry); }
            for (int i = 0; i < entry.callback.GetPersistentEventCount(); i++) if (entry.callback.GetPersistentTarget(i) == target) return;
            UnityEventTools.AddBoolPersistentListener(entry.callback, target.SetActive, active);
        }
    }
}
