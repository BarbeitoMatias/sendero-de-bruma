// Reuses the recovered Ironbark Dogica fonts, marked subtitle, yellow option and 30-character typewriter.
// Story progression owns when a line may advance; this presenter never expires a line.
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;
using TMPro;

public sealed class SenderoIronbarkDialogue : MonoBehaviour
{
    public Canvas canvas;
    public TextMeshProUGUI line, option;
    public Button button;
    public CanvasGroup optionPanel;
    public AudioSource characterSound;
    public SenderoJuliaGreeting greeting;
    [System.NonSerialized] public System.Action StoryConfirm;

    [Min(1)] public float charactersPerSecond = 30;
    public float subtitleWidth = 361.099f, responseWidth = 479.06f;
    [Range(0,1)] public float subtitleLeft = .318f, responseLeft = .338f;
    [Range(0,1)] public float subtitleBottom = .18f, responseBottom = .09f;
    public bool choiceAvailable;

    string current = "", lastSpoken = "";
    float age, nextSound;
    Sendero.Story.DialogueSpeechTiming timing;
    int shown, characterCount, confirmedFrame = -1;
    bool responseMode, storyInteractable = true;
    public bool IsFullyRevealed => responseMode || characterCount == 0 || shown >= characterCount && (timing==null || age>=timing.duration);
    public bool IsTyping => !responseMode && !IsFullyRevealed;
    public int RevealedCharacters=>shown;
    public float SpeechDuration=>timing==null?0:timing.duration;
    public bool ReadyForNext => canvas && canvas.enabled && IsFullyRevealed && choiceAvailable && storyInteractable;
    public bool IsResponse => responseMode;
    public string CurrentText => responseMode && option ? option.text : current;

    void OnEnable() { if (Application.isPlaying && button) button.onClick.AddListener(Confirm); }
    void OnDisable() { if (button) button.onClick.RemoveListener(Confirm); }

    public void Show(string text, string choice, bool restart = false)
    {
        text = text ?? "";
        if (StoryConfirm == null) storyInteractable = true;
        bool changed = restart || text != current || responseMode;
        responseMode = false;
        current = lastSpoken = text;
        if (line)
        {
            line.color = Color.white;
            line.alpha = 1;
            if (changed)
            {
                age = 0;
                shown = 0;
                line.text = text;
                line.maxVisibleCharacters = 0;
                line.ForceMeshUpdate(true, true);
                characterCount = line.textInfo.characterCount;
                var visible=new char[characterCount];for(int i=0;i<visible.Length;i++)visible[i]=line.textInfo.characterInfo[i].character;timing=Sendero.Story.DialogueSpeechTiming.Build(new string(visible),charactersPerSecond);
            }
        }
        SetChoice(choice);
        if (canvas) canvas.enabled = true;
        LayoutContent();
        UpdateChoice();
    }

    // The option is only a proposal. The director confirms it first, then Show presents the player speaking it as its own turn.
    public void ShowResponse(string response)
    {
        if (StoryConfirm == null) storyInteractable = true;
        responseMode = true;
        if (line)
        {
            line.color = Color.white;
            line.alpha = 1;
            line.text = lastSpoken;
            line.maxVisibleCharacters = int.MaxValue;
        }
        SetChoice(response);
        if (canvas) canvas.enabled = true;
        LayoutContent();
        UpdateChoice();
    }

    void SetChoice(string choice)
    {
        choiceAvailable = !string.IsNullOrEmpty(choice);
        if (option)
        {
            option.text = choice ?? "";
            option.color = new Color(.9254902f, .8901961f, .3960784f, 1);
            option.alpha = 1;
        }
    }

    public void SetStoryInteractable(bool value)
    {
        storyInteractable = value;
        UpdateChoice();
    }

    public void RevealAll()
    {
        shown = characterCount;
        age = timing==null?characterCount/Mathf.Max(1,charactersPerSecond):timing.duration;
        if (line) { line.alpha = 1; line.maxVisibleCharacters = int.MaxValue; }
        UpdateChoice();
    }

    public void Hide()
    {
        if (canvas) canvas.enabled = false;
        current = lastSpoken = "";
        age = 0; shown = characterCount = 0;timing=null;
        responseMode = false; storyInteractable = true; choiceAvailable = false;
        if (line) line.text = "";
        if (option) option.text = "";
        UpdateChoice();
    }

    public void Confirm()
    {
        if (!canvas || !canvas.enabled || !storyInteractable || confirmedFrame == Time.frameCount) return;
        if (!IsFullyRevealed) { confirmedFrame=Time.frameCount;RevealAll(); return; }
        if (!ReadyForNext) return;
        confirmedFrame = Time.frameCount;
        if (StoryConfirm != null) StoryConfirm();
        else if (greeting) greeting.Confirm();
    }

    void Update()
    {
        if (!canvas || !canvas.enabled) return;
        if (!responseMode && line)
        {
            age += Time.unscaledDeltaTime;
            int count=shown;if(timing!=null){while(count<timing.revealAt.Length&&age>=timing.revealAt[count])count++;}else count=Mathf.Min(characterCount,Mathf.FloorToInt(age*Mathf.Max(1,charactersPerSecond)));
            line.alpha = 1; // Original View.useFadeEffect is false. Do not wash white glyphs to grey while reading.
            line.maxVisibleCharacters = count;
            if (count > shown && Time.unscaledTime >= nextSound)
            {
                if (characterSound && characterSound.clip && characterSound.gameObject.activeInHierarchy)
                {
                    characterSound.enabled = true;
                    characterSound.pitch = Random.Range(.5f, 1);
                    characterSound.Play();
                }
                nextSound = Time.unscaledTime + .05f;
            }
            shown = count;
        }
        LayoutContent();
        UpdateChoice();
        UpdateHighlights();
    }

    void UpdateChoice()
    {
        bool visible = choiceAvailable && IsFullyRevealed;
        if (optionPanel)
        {
            optionPanel.alpha = visible ? 1 : 0;
            optionPanel.interactable = visible && storyInteractable;
            optionPanel.blocksRaycasts = visible && storyInteractable;
        }
        if (button) button.interactable = visible && storyInteractable;
    }

    readonly List<Image> highlights=new List<Image>();
    // TMP's recovered mark geometry draws over the main font in this editor version.
    // Separate quads preserve the original translucent per-line backing behind every font/fallback glyph.
    void UpdateHighlights()
    {
        if(!line||!canvas)return;line.ForceMeshUpdate();int count=line.textInfo.lineCount;
        for(int i=0;i<count;i++){
            if(i>=highlights.Count){var go=new GameObject("Fondo de subtítulo · línea "+i,typeof(RectTransform),typeof(CanvasRenderer),typeof(Image));go.transform.SetParent(line.transform.parent,false);go.transform.SetSiblingIndex(line.transform.GetSiblingIndex());var im=go.GetComponent<Image>();im.color=new Color(0,0,0,.56f);im.raycastTarget=false;highlights.Add(im);}
            var info=line.textInfo.lineInfo[i];bool visible=canvas.enabled&&!string.IsNullOrEmpty(line.text)&&info.characterCount>0&&info.firstCharacterIndex<line.maxVisibleCharacters;var image=highlights[i];image.enabled=visible;if(!visible)continue;
            var rt=image.rectTransform;rt.anchorMin=rt.anchorMax=line.rectTransform.anchorMin;rt.pivot=new Vector2(.5f,.5f);rt.localScale=Vector3.one;rt.rotation=line.rectTransform.rotation;rt.position=line.rectTransform.TransformPoint(new Vector3((info.lineExtents.min.x+info.lineExtents.max.x)*.5f,(info.ascender+info.descender)*.5f,0));rt.sizeDelta=new Vector2(Mathf.Max(0,info.lineExtents.max.x-info.lineExtents.min.x)+5,Mathf.Max(1,info.ascender-info.descender)+3);
        }
        for(int i=count;i<highlights.Count;i++)highlights[i].enabled=false;
    }

    // The camera-space recovered layout is represented in overlay coordinates. Height grows upwards for long Spanish lines.
    // This keeps the original lower-screen positions without ever drawing the subtitle through the option row.
    void LayoutContent()
    {
        if (!canvas || !line || !option || !optionPanel) return;
        var root = canvas.transform as RectTransform;
        if (!root || root.rect.width <= 0 || root.rect.height <= 0) return;
        float available = root.rect.width;
        float lw = Mathf.Min(subtitleWidth, available * (1 - subtitleLeft) - 24);
        float ow = Mathf.Min(responseWidth, available * (1 - responseLeft) - 24);
        float lh = Mathf.Max(23.06f, line.GetPreferredValues(line.text, lw, 10000).y + 4);
        float oh = Mathf.Max(24, option.GetPreferredValues(option.text, ow, 10000).y + 8);
        var response = optionPanel.transform as RectTransform;
        if (!response) return;
        response.anchorMin = response.anchorMax = new Vector2(responseLeft, responseBottom);
        response.pivot = Vector2.zero;
        response.anchoredPosition = Vector2.zero;
        response.sizeDelta = new Vector2(ow, oh);
        option.rectTransform.anchorMin = Vector2.zero;
        option.rectTransform.anchorMax = Vector2.one;
        option.rectTransform.pivot = new Vector2(.5f, .5f);
        option.rectTransform.anchoredPosition = Vector2.zero;
        option.rectTransform.sizeDelta = new Vector2(0, -8);
        var subtitle = line.rectTransform;
        subtitle.anchorMin = subtitle.anchorMax = new Vector2(subtitleLeft, subtitleBottom);
        subtitle.pivot = Vector2.zero;
        float minimumBottom = root.rect.height * responseBottom + oh + 8;
        float offset = choiceAvailable ? Mathf.Max(0, minimumBottom - root.rect.height * subtitleBottom) : 0;
        subtitle.anchoredPosition = new Vector2(0, offset);
        subtitle.sizeDelta = new Vector2(lw, lh);
    }
}
