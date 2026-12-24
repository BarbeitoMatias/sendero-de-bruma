using System.Collections;
using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.Rendering.PostProcessing;
using UnityEngine.SceneManagement;

public class GameManager : MonoBehaviour
{
	public static GameManager instance;

	public InputHandler inputHandler;

	public UIManager uIManager;

	public RVController rVController;

	public Subtitle subtitle;

	public Phone phone;

	public NotifSystem notifSystem;

	public DinerManager dinerManager;

	public TrailStartManager trailStartManager;

	public WatchTowerManager watchTowerManager;

	public CampfireManager campfireManager;

	public TrailEndManager trailEndManager;

	public ItemPickUp itemPickUp;

	public GameObject playerDrive;

	public Camera driveCamera;

	public GameObject playerFP;

	public Camera fpCamera;

	public FirstPersonController firstPersonController;

	public bool isConversing;

	[HideInInspector]
	public bool onComputer;

	public bool isPaused;

	public AudioSource ambienceAudioSource;

	public AudioSource windAudioSource;

	public AudioSource cricketsAudioSource;

	public AudioSource[] cricketsExtraAudioSource;

	public AudioSource ambiencePianoAudioSource;

	public AudioSource ambienceSeq5AudioSource;

	public AudioSource ambienceSeq8AudioSource;

	public AudioSource ambienceSeq8AudioSource2;

	public AudioMixer audioMixer;

	public bool bagInHand;

	public bool isDead;

	[HideInInspector]
	public float seq1MinTemp = 44f;

	[HideInInspector]
	public float seq1MaxTemp = 47f;

	[HideInInspector]
	public float seq1MinWind = 17f;

	[HideInInspector]
	public float seq1MaxWind = 21f;

	[HideInInspector]
	public float seq2MinWind = 22f;

	[HideInInspector]
	public float seq2MaxWind = 27f;

	public PostProcessVolume volume;

	private ColorGrading colorGrading;

	public CameraShake cameraShake;

	private void Awake()
	{
		instance = this;
	}

	public void Start()
	{
		HideCursor();
		if (SceneManager.GetActiveScene().name == "First Scene")
		{
			instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "WASDtoDrive");
			StartCoroutine(uIManager.FadeIn());
		}
		else if (SceneManager.GetActiveScene().name == "Trail Start")
		{
			StartCoroutine(uIManager.FadeInWithTrailIntro());
		}
		else if (!(SceneManager.GetActiveScene().name == "Watchtower") && !(SceneManager.GetActiveScene().name == "Camping") && SceneManager.GetActiveScene().name == "Trail End")
		{
			StartCoroutine(uIManager.FadeIn());
		}
		volume.profile.TryGetSettings<ColorGrading>(out colorGrading);
		colorGrading.gamma.value = new Vector4(colorGrading.gamma.value.x, colorGrading.gamma.value.y, colorGrading.gamma.value.x, PlayerPrefs.GetFloat("GammaCorrection", 0f));
	}

	private void Update()
	{
	}

	public void HideCursor()
	{
		Debug.Log("HideCursor");
		Cursor.visible = false;
		Cursor.lockState = CursorLockMode.Locked;
	}

	public void UnBindCursor()
	{
		Cursor.visible = false;
		Cursor.lockState = CursorLockMode.Confined;
	}

	public void ShowCursor()
	{
		Debug.Log("ShowCursor");
		Cursor.visible = true;
		Cursor.lockState = CursorLockMode.Confined;
	}

	public void LoadScene(string sceneName)
	{
		SceneManager.LoadScene(sceneName);
	}

	public void Death()
	{
		SceneManager.LoadScene("Main Menu");
	}

	public IEnumerator OpenZombie()
	{
		AsyncOperation operation = SceneManager.LoadSceneAsync("Zombie Game", LoadSceneMode.Additive);
		while (!operation.isDone)
		{
			yield return null;
		}
		SceneManager.SetActiveScene(SceneManager.GetSceneByName("Zombie Game"));
	}

	public void WentBack()
	{
		StartCoroutine(uIManager.WentBackFade());
	}

	public void WentBack2()
	{
		subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "SecondGuess"), 5f);
	}
}
