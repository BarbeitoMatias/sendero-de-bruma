using System.Collections;
using DG.Tweening;
using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.Rendering.PostProcessing;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class UIManagerMainMenu : MonoBehaviour
{
	public RectTransform f2fintroPanel;

	public RectTransform f2fintroPanelToPos;

	public RectTransform mmButtonsPanel;

	public RectTransform mmButtonsPanelToPos;

	public RectTransform episodesPanel;

	public RectTransform episodeInfoPanel;

	public RectTransform creditsPanel;

	public RectTransform savedPanel;

	public RectTransform optionsPanel;

	private Vector2 mmButtonsPaneliPos;

	private Vector2 f2fintroPaneliPos;

	private Vector2 episodesPaneliPos;

	private Vector2 episodesInfoPaneliPos;

	private Vector2 creditsPaneliPos;

	private Vector2 savedPaneliPos;

	private Vector2 optionsPaneliPos;

	private bool f2fintroPanelDowning;

	private bool mmButtonsPanelDowning;

	private bool episodesPanelShow;

	private bool episodeInfoPanelShow;

	private bool creditsPanelShow;

	private bool savedPanelShow;

	private bool optionsPanelShow;

	public float uiSpeed = 3f;

	public Transform camPos1;

	public Transform camPos2;

	private bool isCamPos2;

	public GameObject mainCamera;

	public Image blackPanel;

	public Image blackPanelOver;

	public float blackPanelAlpha = 0.5f;

	public float blackPanelSpeed;

	public GameObject loadingText;

	public PostProcessVolume volume;

	private ColorGrading colorGrading;

	public GameObject billyLoadSaved;

	public GameObject firstNightLoadSaved;

	public GameObject smokeWoodsNightLoadSaved;

	public GameObject seq4LoadSaved;

	public GameObject somethingStrangeLoadSaved;

	public GameObject lostHikerLoadSaved;

	public GameObject abandonedLoadSaved;

	public AudioMixer audioMixer;

	private void Start()
	{
		StartCoroutine(FadeIn());
		mmButtonsPaneliPos = mmButtonsPanel.anchoredPosition;
		f2fintroPaneliPos = f2fintroPanel.anchoredPosition;
		episodesInfoPaneliPos = episodeInfoPanel.anchoredPosition;
		episodesPaneliPos = episodesPanel.anchoredPosition;
		creditsPaneliPos = creditsPanel.anchoredPosition;
		savedPaneliPos = savedPanel.anchoredPosition;
		optionsPaneliPos = optionsPanel.anchoredPosition;
		loadingText.SetActive(value: false);
		Cursor.visible = true;
		Cursor.lockState = CursorLockMode.None;
		volume.profile.TryGetSettings<ColorGrading>(out colorGrading);
		colorGrading.gamma.value = new Vector4(colorGrading.gamma.value.x, colorGrading.gamma.value.y, colorGrading.gamma.value.x, PlayerPrefs.GetFloat("GammaCorrection", 0f));
		if (PlayerPrefs.GetInt("OpenOptions", 0) == 1)
		{
			optionsPanel.anchoredPosition = mmButtonsPaneliPos;
			mmButtonsPanel.anchoredPosition = mmButtonsPanelToPos.anchoredPosition;
			isCamPos2 = true;
			blackPanel.color = new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, blackPanelAlpha);
			mainCamera.transform.position = camPos2.position;
			mainCamera.transform.localRotation = camPos2.localRotation;
		}
		PlayerPrefs.SetInt("OpenOptions", 0);
		if (PlayerPrefs.GetInt("Billy", 0) == 1 || PlayerPrefs.GetInt("FirstNight", 0) == 1 || PlayerPrefs.GetInt("SmokeWoods", 0) == 1 || PlayerPrefs.GetInt("Seq4", 0) == 1 || PlayerPrefs.GetInt("SomethingStrange", 0) == 1 || PlayerPrefs.GetInt("LostHiker", 0) == 1 || PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			billyLoadSaved.SetActive(value: true);
		}
		if (PlayerPrefs.GetInt("FirstNight", 0) == 1 || PlayerPrefs.GetInt("SmokeWoods", 0) == 1 || PlayerPrefs.GetInt("Seq4", 0) == 1 || PlayerPrefs.GetInt("SomethingStrange", 0) == 1 || PlayerPrefs.GetInt("LostHiker", 0) == 1 || PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			firstNightLoadSaved.SetActive(value: true);
		}
		if (PlayerPrefs.GetInt("SmokeWoods", 0) == 1 || PlayerPrefs.GetInt("Seq4", 0) == 1 || PlayerPrefs.GetInt("SomethingStrange", 0) == 1 || PlayerPrefs.GetInt("LostHiker", 0) == 1 || PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			smokeWoodsNightLoadSaved.SetActive(value: true);
		}
		if (PlayerPrefs.GetInt("Seq4", 0) == 1 || PlayerPrefs.GetInt("SomethingStrange", 0) == 1 || PlayerPrefs.GetInt("LostHiker", 0) == 1 || PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			seq4LoadSaved.SetActive(value: true);
		}
		if (PlayerPrefs.GetInt("SomethingStrange", 0) == 1 || PlayerPrefs.GetInt("LostHiker", 0) == 1 || PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			somethingStrangeLoadSaved.SetActive(value: true);
		}
		if (PlayerPrefs.GetInt("LostHiker", 0) == 1 || PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			lostHikerLoadSaved.SetActive(value: true);
		}
		if (PlayerPrefs.GetInt("Abandoned", 0) == 1)
		{
			abandonedLoadSaved.SetActive(value: true);
		}
		if (TestingMainMenu.instance.inTestMode)
		{
			billyLoadSaved.SetActive(value: true);
			firstNightLoadSaved.SetActive(value: true);
			smokeWoodsNightLoadSaved.SetActive(value: true);
			seq4LoadSaved.SetActive(value: true);
			somethingStrangeLoadSaved.SetActive(value: true);
			lostHikerLoadSaved.SetActive(value: true);
			abandonedLoadSaved.SetActive(value: true);
		}
		audioMixer.SetFloat("Game", 0f);
		audioMixer.SetFloat("Ambience", 0f);
	}

	public IEnumerator FadeIn()
	{
		blackPanel.gameObject.SetActive(value: true);
		blackPanel.color = new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 1f);
		blackPanel.DOColor(new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 0f), 1.5f);
		blackPanelOver.gameObject.SetActive(value: true);
		blackPanelOver.color = new Color(blackPanelOver.color.r, blackPanelOver.color.g, blackPanelOver.color.b, 1f);
		blackPanelOver.DOColor(new Color(blackPanelOver.color.r, blackPanelOver.color.g, blackPanelOver.color.b, 0f), 1.5f);
		yield return new WaitForSeconds(1.5f);
		blackPanel.gameObject.SetActive(value: false);
		blackPanelOver.gameObject.SetActive(value: false);
	}

	private void Update()
	{
		if (isCamPos2)
		{
			CamPos2();
		}
		else
		{
			CamPos1();
		}
	}

	private void CamPos2()
	{
		mainCamera.transform.position = Vector3.Lerp(mainCamera.transform.position, camPos2.position, uiSpeed * Time.deltaTime);
		mainCamera.transform.localRotation = Quaternion.Lerp(mainCamera.transform.localRotation, camPos2.localRotation, uiSpeed * Time.deltaTime);
	}

	private void CamPos1()
	{
		mainCamera.transform.position = Vector3.Lerp(mainCamera.transform.position, camPos1.position, uiSpeed * Time.deltaTime);
		mainCamera.transform.localRotation = Quaternion.Lerp(mainCamera.transform.localRotation, camPos1.localRotation, uiSpeed * Time.deltaTime);
	}

	public void EpisodePanelShow()
	{
		episodesPanel.DOAnchorPos(mmButtonsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		f2fintroPanel.DOAnchorPos(f2fintroPanelToPos.anchoredPosition, 1.2f).SetEase(Ease.OutCubic);
		mmButtonsPanel.DOAnchorPos(mmButtonsPanelToPos.anchoredPosition, 1.2f).SetEase(Ease.OutCubic);
		episodeInfoPanel.DOAnchorPos(f2fintroPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		blackPanel.CrossFadeAlpha(blackPanelAlpha, blackPanelSpeed, ignoreTimeScale: true);
		isCamPos2 = true;
	}

	public void BackToMainMenu()
	{
		episodesPanel.DOAnchorPos(episodesPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		f2fintroPanel.DOAnchorPos(f2fintroPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		mmButtonsPanel.DOAnchorPos(mmButtonsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		episodeInfoPanel.DOAnchorPos(episodesInfoPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		blackPanel.CrossFadeAlpha(blackPanelAlpha, blackPanelSpeed, ignoreTimeScale: true);
		creditsPanel.DOAnchorPos(creditsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		optionsPanel.DOAnchorPos(optionsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		savedPanel.DOAnchorPos(savedPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		mmButtonsPanelDowning = false;
		f2fintroPanelDowning = false;
		episodesPanelShow = false;
		episodeInfoPanelShow = false;
		creditsPanelShow = false;
		isCamPos2 = false;
		savedPanelShow = false;
		optionsPanelShow = false;
		blackPanel.CrossFadeAlpha(0f, blackPanelSpeed, ignoreTimeScale: true);
	}

	public void CreditsPanelShow()
	{
		creditsPanel.DOAnchorPos(mmButtonsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		f2fintroPanel.DOAnchorPos(f2fintroPanelToPos.anchoredPosition, 1.2f).SetEase(Ease.OutCubic);
		mmButtonsPanel.DOAnchorPos(mmButtonsPanelToPos.anchoredPosition, 1.2f).SetEase(Ease.OutCubic);
		isCamPos2 = true;
		blackPanel.CrossFadeAlpha(blackPanelAlpha, blackPanelSpeed, ignoreTimeScale: true);
	}

	public void OptionsPanelShow()
	{
		optionsPanel.DOAnchorPos(mmButtonsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		mmButtonsPanel.DOAnchorPos(mmButtonsPanelToPos.anchoredPosition, 1.2f).SetEase(Ease.OutCubic);
		isCamPos2 = true;
		blackPanel.CrossFadeAlpha(blackPanelAlpha, blackPanelSpeed, ignoreTimeScale: true);
	}

	public void SavedPanelShow()
	{
		savedPanel.DOAnchorPos(mmButtonsPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		episodesPanel.DOAnchorPos(episodesPaneliPos, 1.2f).SetEase(Ease.OutCubic);
		isCamPos2 = true;
		blackPanel.CrossFadeAlpha(blackPanelAlpha, blackPanelSpeed, ignoreTimeScale: true);
	}

	public void Quit()
	{
		Application.Quit();
		MonoBehaviour.print("Application Quit");
	}

	public void LoadHomeAlone()
	{
		Application.OpenURL("https://store.steampowered.com/app/1671340/Fears_to_Fathom__Home_Alone/");
	}

	public void LoadHitchhike()
	{
		Application.OpenURL("https://store.steampowered.com/app/1763050/Fears_to_Fathom__Norwood_Hitchhike/");
	}

	public void LoadCarsonHouse()
	{
		Application.OpenURL("https://store.steampowered.com/app/2120900/Fears_to_Fathom__Carson_House/");
	}

	public void GammaMenu()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("FromMainMenu", 1);
		SceneManager.LoadScene("Gamma Correction");
	}

	public void NewGame()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("EP4 Intro");
	}

	public void LoadBilly()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("Trail Start");
	}

	public void LoadFirstNight()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("StartSeq", 1);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("Watchtower");
	}

	public void LoadSmokeWoods()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("StartSeq", 3);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("Watchtower");
	}

	public void LoadSeq4()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("InHandFlashlight", 1);
		PlayerPrefs.SetInt("InHandSpray", 1);
		PlayerPrefs.SetInt("StartSeq", 4);
		SceneManager.LoadScene("Seq 4 Intro");
	}

	public void LoadSomethingStrange()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("StartSeq", 5);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("Watchtower");
	}

	public void LoadLostHiker()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("StartSeq", 6);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("Watchtower");
	}

	public void LoadAbandoned()
	{
		loadingText.SetActive(value: true);
		PlayerPrefs.SetInt("StartSeq", 8);
		PlayerPrefs.SetInt("FromMenu", 1);
		SceneManager.LoadScene("Watchtower");
	}

	public void Discord()
	{
		Application.OpenURL("https://discord.gg/V4HdJpAzZP");
	}

	public void Twitter()
	{
		Application.OpenURL("https://twitter.com/theRayll");
	}

	public void Instagram()
	{
		Application.OpenURL("https://www.instagram.com/themukulnegi/");
	}
}
