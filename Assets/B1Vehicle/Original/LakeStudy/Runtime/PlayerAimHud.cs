using UnityEngine;
using HorrorGame.Vehicles;

// Lives beside movement so disabling movement while seated does not hide aim/UI.
[DisallowMultipleComponent]
public sealed class PlayerAimHud : MonoBehaviour
{
    public LakeFirstPerson player;
    public Peugeot504OccupantSystem occupants;
    public float dotSize = 5f;
    Texture2D dot;
    GUIStyle actionStyle, keyStyle, hintStyle;
    PlayerObjectInteraction objectInteraction;
    HorrorHingedDoor aimedDoor;

    public bool RadioControlsVisible
    {
        get
        {
            return Application.isPlaying && Cursor.lockState == CursorLockMode.Locked
                && player && player.eyes && occupants && occupants.stereo
                && !occupants.HasPendingInteraction && !Peugeot504OpeningGesture.IsBusy(occupants)
                && occupants.stereo.IsAimed(player.eyes, player.transform);
        }
    }

    void Awake()
    {
        if (!player) player = GetComponent<LakeFirstPerson>();
        objectInteraction = GetComponent<PlayerObjectInteraction>();
        EnsureDot();
    }

    void Update()
    {
        aimedDoor = null;
        if (Cursor.lockState != CursorLockMode.Locked || !objectInteraction || RadioControlsVisible)
            return;
        objectInteraction.TryGetAimedDoor(out aimedDoor);
    }

    void EnsureDot()
    {
        if (dot) return;
        const int size = 32;
        dot = new Texture2D(size, size, TextureFormat.RGBA32, false)
        {
            name = "AimDot", hideFlags = HideFlags.HideAndDontSave,
            filterMode = FilterMode.Bilinear, wrapMode = TextureWrapMode.Clamp
        };
        var pixels = new Color[size * size];
        for (int y = 0; y < size; y++) for (int x = 0; x < size; x++)
        {
            float distance = Vector2.Distance(new Vector2(x + .5f, y + .5f), Vector2.one * 16f);
            float alpha = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(12f, 15f, distance));
            float fill = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(9f, 11.5f, distance));
            pixels[y * size + x] = Color.Lerp(new Color(.02f,.02f,.02f,alpha * .8f),new Color(.94f,.94f,.90f,alpha),fill);
        }
        dot.SetPixels(pixels); dot.Apply(false, true);
    }

    void EnsureStyles()
    {
        if (actionStyle != null) return;
        actionStyle = new GUIStyle(GUI.skin.label)
        {
            alignment = TextAnchor.MiddleCenter, fontSize = 16,
            normal = { textColor = new Color(.94f,.94f,.90f) }
        };
        keyStyle = new GUIStyle(actionStyle) { fontSize = 12, fontStyle = FontStyle.Bold };
        keyStyle.normal.textColor = new Color(.32f,.80f,.84f);
        hintStyle = new GUIStyle(actionStyle) { fontSize = 13 };
        hintStyle.normal.textColor = new Color(.85f,.86f,.83f,.9f);
    }

    void OnGUI()
    {
        if (!Application.isPlaying || Cursor.lockState != CursorLockMode.Locked
            || !player || !player.eyes || !player.eyes.isActiveAndEnabled) return;
        EnsureDot(); EnsureStyles();
        Color old = GUI.color; int depth = GUI.depth;
        GUI.depth = -20; GUI.color = Color.white;
        if (RadioControlsVisible)
        {
            float cardWidth = Mathf.Min(192f,(Screen.width-56f)/3f);
            float left = (Screen.width-cardWidth*3f-16f)*.5f;
            float height = Screen.height < 420 ? 42f : 58f;
            float top = Screen.height-(Screen.height < 420 ? 26f : 58f)-height-26f;
            DrawCard(new Rect(left,top,cardWidth,height),"E",occupants.stereo.IsPowered ? "Apagar radio" : "Encender radio");
            DrawCard(new Rect(left+cardWidth+8f,top,cardWidth,height),"RUEDA ↓","Bajar volumen");
            DrawCard(new Rect(left+(cardWidth+8f)*2f,top,cardWidth,height),"RUEDA ↑","Subir volumen");
            GUI.Label(new Rect(left,top+height+4f,cardWidth*3f+16f,22f),"Clic derecho · Cambiar emisora",hintStyle);
        }
        else if (aimedDoor)
        {
            GUI.Label(new Rect((Screen.width-210f)*.5f,
                Screen.height*.5f+18f,210f,22f),
                aimedDoor.IsOpen ? "E · Cerrar puerta" : "E · Abrir puerta",hintStyle);
        }
        GUI.color = Color.white;
        GUI.DrawTexture(new Rect((Screen.width-dotSize)*.5f,(Screen.height-dotSize)*.5f,dotSize,dotSize),dot);
        GUI.color = old; GUI.depth = depth;
    }

    void DrawCard(Rect rect,string key,string action)
    {
        GUI.color = new Color(.015f,.019f,.021f,.82f);
        GUI.DrawTexture(rect,Texture2D.whiteTexture);
        GUI.color = new Color(.12f,.46f,.49f,.75f);
        GUI.DrawTexture(new Rect(rect.x,rect.y,rect.width,1f),Texture2D.whiteTexture);
        GUI.color = Color.white;
        GUI.Label(new Rect(rect.x,rect.y+2f,rect.width,18f),key,keyStyle);
        GUI.Label(new Rect(rect.x,rect.y+20f,rect.width,rect.height-20f),action,actionStyle);
    }

    void OnDestroy(){if (dot) Destroy(dot);}
}
