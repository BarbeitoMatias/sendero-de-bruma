using System.Collections;
using DG.Tweening;
using TMPro;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;
using UnityEngine.Video;

public class ComputerManager : MonoBehaviour
{
	public enum SmileyText
	{
		Startup = 0,
		Console = 1,
		Minigame = 2,
		Report = 3,
		Map = 4,
		Random = 5
	}

	public Canvas parentCanvas;

	public Canvas cursorCanvas;

	public RectTransform cursor;

	public Sprite normalCursor;

	public Sprite loadingCursor;

	public AudioSource clickAS;

	public AudioClip[] clicks;

	public bool clickSound = true;

	public AudioSource computerBackgroundAS;

	public GameObject bootUpParent;

	public GameObject bootUpHeader;

	public RectTransform textBlock;

	public RectTransform bar3;

	public TMP_Text cmdText;

	public TMP_Text azcText;

	public TMP_Text _1;

	public TMP_Text startingRainbow;

	public TMP_Text _2;

	public GameObject desktopParent;

	public RectTransform desktopBackground;

	public RectTransform taskbar;

	public RectTransform taskbar3AM;

	public RectTransform taskbar7PM;

	public RectTransform taskbar11PM;

	public RectTransform[] icons;

	public bool canGetup;

	public bool isDesktopOn;

	public bool bootUpDone;

	private Texture2D screenCapture;

	public GameObject screen;

	public Material screenMaterial;

	public GameObject startUpParent;

	public GameObject loading;

	public AudioSource beepAS;

	public AudioSource startupAS;

	public GameObject formWindow;

	private bool formOpen;

	public TMP_InputField formDate;

	public TMP_InputField formTime;

	public TMP_InputField temperatureInput;

	public GameObject tempEmpty;

	public TMP_InputField windSpeedInput;

	public GameObject windEmpty;

	public TMP_Dropdown weatherCondition;

	public TMP_InputField campersAssisted;

	public GameObject campersAssistedEmpty;

	public TMP_InputField reportedBy;

	public GameObject reportedByEmpty;

	public TMP_InputField time;

	public GameObject sheetsWindow;

	private bool sheetsOpen;

	public TMP_Text inputname;

	public TMP_Text inputTemp;

	public TMP_Text inputWind;

	public TMP_Text inputTime;

	public TMP_Text inputWeather;

	public TMP_Text inputCampers;

	public GameObject row8Blank;

	public GameObject row8Updated;

	public GameObject sheetsWindowSeq4;

	private bool sheetsOpenSeq4;

	public TMP_Text inputnameSeq4;

	public TMP_Text inputTempSeq4;

	public TMP_Text inputWindSeq4;

	public TMP_Text inputTimeSeq4;

	public TMP_Text inputWeatherSeq4;

	public TMP_Text inputCampersSeq4;

	public GameObject sheetsWindowSeq6;

	private bool sheetsOpenSeq6;

	public TMP_Text inputnameSeq6;

	public TMP_Text inputTempSeq6;

	public TMP_Text inputWindSeq6;

	public TMP_Text inputTimeSeq6;

	public TMP_Text inputWeatherSeq6;

	public TMP_Text inputCampersSeq6;

	public GameObject reportPopUpWindow;

	public GameObject seq1Text;

	public GameObject seq4Text;

	public GameObject seq6Text;

	private bool reportPopUpOpen;

	public GameObject serverDownPopUpWindow;

	private bool serverDownPopUpOpen;

	public GameObject serverMismatchPopUpWindow;

	private bool serverMismatchPopUpOpen;

	public GameObject mapViewerWindow;

	private bool mapViewerOpen;

	public AudioSource errorAS;

	public AudioSource pingAS;

	public AudioSource formSubmittedAS;

	public RawImage zombieRawImage;

	public RawImage blackScreen;

	public GameObject zombiePopUpWindow;

	private bool zombiePopUpOpen;

	public bool zombieFocused = true;

	public bool zombieFullScreen;

	public GameObject playButton;

	public GameObject exitButton;

	public GameObject playAgain;

	public GameObject smile;

	public GameObject smileTextBox;

	public setAsLastSibling smileSetAsLastSibling;

	public TMP_Text smileText;

	public Animator smileAnimator;

	private float idleTimer = 5f;

	public bool smileEnabled = true;

	private bool achTriggered;

	private bool smileClicked;

	public AudioSource smileAS;

	public AudioClip[] smileClips;

	private float clickTimer;

	private bool canClick;

	public GameObject terminalWindow;

	private bool terminalOpen;

	public VideoPlayer videoPlayer;

	public Slider videoSlider;

	public Slider volumeSlider;

	public bool videoOpen;

	public bool videoValueChanged;

	public GameObject videoWindow;

	private bool videoWindowOpen;

	private bool videoSilderValueChanging;

	public RawImage videoImage;

	public Image playVideo;

	public Sprite playClicked;

	public Sprite playNotClicked;

	public Image pauseVideoButton;

	public Sprite pauseClicked;

	public Sprite pauseNotClicked;

	public Image stopVideoButton;

	public Sprite stopClicked;

	public Sprite stopNotClicked;

	public ConsoleManager consoleManager;

	public GameObject updatedBG;

	public GameObject defaultScreen;

	public GameObject passwordTextField;

	public TMP_InputField inputPassword;

	public GameObject wrongPassword;

	public bool inPassword;

	public bool passwordEntered;

	public GameObject[] allWindows;

	public bool atLogin;

	public bool canManuallyExitFromComputer;

	public GameObject videoWindowPlant;

	public VideoController videoControllerPlant;

	private bool videoWindowPlantOpen;

	public GameObject videoWindowRoss;

	public VideoController videoControllerRoss;

	private bool videoWindowRossOpen;

	public GameObject videoWindowCat;

	public VideoController videoControllerCat;

	private bool videoWindowCatOpen;

	public GameObject driveWindow;

	private bool driveOpen;

	public RectTransform mapContent;

	public float zoomValue = 1f;

	private void Start()
	{
		screenCapture = new Texture2D(Screen.width, Screen.height, TextureFormat.RGB24, mipChain: false);
		inputPassword.inputType = TMP_InputField.InputType.Password;
		atLogin = false;
	}

	private void Update()
	{
		if ((Input.GetKeyDown(KeyCode.KeypadEnter) || Input.GetKeyDown(KeyCode.Return)) && inPassword)
		{
			Debug.Log("passowrd enter");
			if (inputPassword.text == "ironbark11")
			{
				passwordEntered = true;
				inPassword = false;
				pingAS.Play();
			}
			else
			{
				wrongPassword.SetActive(value: true);
				errorAS.Play();
			}
		}
		if (isDesktopOn)
		{
			RectTransformUtility.ScreenPointToLocalPointInRectangle(parentCanvas.transform as RectTransform, Input.mousePosition, parentCanvas.worldCamera, out var localPoint);
			Vector3 position = parentCanvas.transform.TransformPoint(localPoint);
			cursor.transform.position = position;
			if ((Input.GetMouseButtonDown(0) || Input.GetMouseButtonDown(1)) && clickSound)
			{
				StartCoroutine(Click());
			}
			idleTimer -= Time.deltaTime;
			if (idleTimer <= 0f)
			{
				idleTimer = Random.Range(5f, 15f);
				smileAnimator.SetTrigger("Blink");
			}
		}
		if (videoOpen)
		{
			if (!videoSilderValueChanging)
			{
				videoSlider.value = (float)videoPlayer.frame / (float)videoPlayer.frameCount;
			}
			if ((double)videoSlider.value > 0.99 && !achTriggered)
			{
				GameObject gameObject = GameObject.FindGameObjectWithTag("SteamManager");
				if ((bool)gameObject)
				{
					gameObject.GetComponent<steamAch>().UnlockAchievement("TOPOFTHEMORNIN");
				}
				achTriggered = true;
				MonoBehaviour.print("jack achivement should be called");
			}
		}
		if (!canClick)
		{
			clickTimer -= Time.deltaTime;
			if (clickTimer < 0f)
			{
				clickTimer = 0f;
				canClick = true;
			}
		}
	}

	public void VideoValueChanged()
	{
		StartCoroutine(_VideoValueChanged());
		IEnumerator _VideoValueChanged()
		{
			videoOpen = false;
			_ = videoSlider.value;
			_ = videoPlayer.frameCount;
			videoSlider.value = (float)videoPlayer.frame / (float)videoPlayer.frameCount;
			if (!videoPlayer.isPlaying)
			{
				videoPlayer.Play();
			}
			yield return new WaitForEndOfFrame();
			videoOpen = true;
		}
	}

	public void VideoSliderDown()
	{
		videoSilderValueChanging = true;
		videoPlayer.Pause();
		MonoBehaviour.print("slider down");
	}

	public void VideoSliderUp()
	{
		float f = videoSlider.value * (float)videoPlayer.frameCount;
		videoPlayer.frame = Mathf.CeilToInt(f);
		videoPlayer.Play();
		videoSilderValueChanging = false;
		MonoBehaviour.print("slider up");
	}

	public void ToggleSmile()
	{
		idleTimer = Random.Range(5f, 15f);
		if (smileEnabled)
		{
			SmileDisappear();
		}
		else
		{
			SmileAppear();
		}
	}

	public void SmileAppear()
	{
		smileEnabled = true;
		smile.gameObject.SetActive(value: true);
		smile.transform.localScale = Vector3.zero;
		smile.transform.DOScale(new Vector3(1f, 1f, 1f), 0.5f).SetEase(Ease.OutBounce);
	}

	public void SmileDisappear()
	{
		smileEnabled = false;
		smile.transform.localScale = Vector3.one;
		smile.transform.DOScale(new Vector3(0f, 0f, 0f), 0.5f).SetEase(Ease.InBack).onComplete = SmileDisable;
	}

	public void SmileDisable()
	{
		smile.gameObject.SetActive(value: false);
	}

	public IEnumerator ShowSmileText(SmileyText smileyText)
	{
		yield return new WaitForSeconds(1.5f);
		switch (smileyText)
		{
		case SmileyText.Startup:
			smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Startup");
			break;
		case SmileyText.Console:
			smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Console");
			break;
		case SmileyText.Minigame:
			smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Minigame");
			break;
		case SmileyText.Report:
			smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Report");
			break;
		case SmileyText.Map:
			smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Map");
			break;
		case SmileyText.Random:
			switch (Random.Range(1, 11))
			{
			case 1:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random1");
				break;
			case 2:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random2");
				break;
			case 3:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random3");
				break;
			case 4:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random4");
				break;
			case 5:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random5");
				break;
			case 6:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random6");
				break;
			case 7:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random7");
				break;
			case 8:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random8");
				break;
			case 9:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random9");
				break;
			case 10:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random10");
				break;
			}
			break;
		}
		smileSetAsLastSibling.LastSibling();
		smileTextBox.SetActive(value: true);
		smileTextBox.transform.localScale = Vector3.zero;
		smileTextBox.transform.DOScale(new Vector3(1f, 1f, 1f), 0.5f).SetEase(Ease.OutQuad).SetDelay(0.3f);
		smileAnimator.SetTrigger("Rotate");
		smileClicked = false;
		smileAS.clip = smileClips[Random.Range(0, smileClips.Length - 1)];
		smileAS.Play();
	}

	public void SmileClick()
	{
		if (canClick)
		{
			canClick = false;
			clickTimer = 2f;
			switch (Random.Range(1, 10))
			{
			case 1:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random1");
				break;
			case 2:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random2");
				break;
			case 3:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random3");
				break;
			case 4:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random4");
				break;
			case 5:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random5");
				break;
			case 6:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random6");
				break;
			case 7:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random7");
				break;
			case 8:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random8");
				break;
			case 9:
				smileText.text = F2FLocalizedText.GetLocalizedText("ep4_smiley", "Random9");
				break;
			}
			smileSetAsLastSibling.LastSibling();
			smileTextBox.SetActive(value: true);
			smileTextBox.transform.localScale = Vector3.zero;
			smileTextBox.transform.DOScale(new Vector3(1f, 1f, 1f), 0.5f).SetEase(Ease.OutQuad).SetDelay(0.3f);
			smileAnimator.SetTrigger("Rotate");
			smileClicked = true;
			smileAS.clip = smileClips[Random.Range(0, smileClips.Length - 1)];
			smileAS.Play();
		}
	}

	public void CursorSet()
	{
		Cursor.visible = false;
		Cursor.lockState = CursorLockMode.Confined;
	}

	public void PowerOut()
	{
		computerBackgroundAS.Stop();
		screen.SetActive(value: false);
		defaultScreen.SetActive(value: false);
	}

	public void ExitComputer()
	{
		computerBackgroundAS.Stop();
		StartCoroutine(CapturePhoto());
	}

	private IEnumerator Click()
	{
		clickSound = false;
		clickAS.clip = clicks[Random.Range(0, clicks.Length - 1)];
		clickAS.pitch = Random.Range(0.95f, 1.05f);
		clickAS.Play();
		yield return new WaitForSeconds(0.05f);
		clickSound = true;
	}

	public IEnumerator BootUp()
	{
		defaultScreen.SetActive(value: false);
		if ((!TestingWatchTower.instance.skipBootUp || !TestingWatchTower.instance.inTestMode) && (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1 || GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq2 || GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq5 || GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq8))
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", -15f);
			if (!atLogin)
			{
				yield return new WaitForSeconds(0.5f);
				bootUpParent.SetActive(value: true);
				yield return new WaitForSeconds(0.2f);
				textBlock.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.2f);
				bar3.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.2f);
				cmdText.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.4f);
				cmdText.text = "Cmd>";
				yield return new WaitForSeconds(0.4f);
				cmdText.text = "Cmd> _";
				yield return new WaitForSeconds(0.4f);
				cmdText.text = "Cmd>";
				yield return new WaitForSeconds(0.4f);
				cmdText.text = "Cmd> _";
				yield return new WaitForSeconds(0.4f);
				cmdText.text = "Cmd>";
				yield return new WaitForSeconds(0.4f);
				cmdText.text = "Cmd> _";
				yield return new WaitForSeconds(0.4f);
				bootUpHeader.SetActive(value: false);
				cmdText.gameObject.SetActive(value: false);
				bar3.gameObject.SetActive(value: false);
				textBlock.gameObject.SetActive(value: false);
				yield return new WaitForSeconds(0.4f);
				azcText.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.4f);
				azcText.text = "initializing AZC...";
				yield return new WaitForSeconds(0.4f);
				azcText.text = "initializing AZC..._";
				yield return new WaitForSeconds(0.4f);
				azcText.text = "initializing AZC...";
				yield return new WaitForSeconds(0.4f);
				azcText.gameObject.SetActive(value: false);
				yield return new WaitForSeconds(0.4f);
				_1.gameObject.SetActive(value: true);
				beepAS.Play();
				yield return new WaitForSeconds(0.4f);
				_1.gameObject.SetActive(value: false);
				yield return new WaitForSeconds(0.4f);
				_1.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.4f);
				_1.gameObject.SetActive(value: false);
				startingRainbow.gameObject.SetActive(value: true);
				_2.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.4f);
				_2.gameObject.SetActive(value: false);
				yield return new WaitForSeconds(0.4f);
				_2.gameObject.SetActive(value: true);
				beepAS.Play();
				yield return new WaitForSeconds(0.4f);
				_2.gameObject.SetActive(value: false);
				yield return new WaitForSeconds(0.4f);
				_2.gameObject.SetActive(value: true);
				yield return new WaitForSeconds(0.4f);
				_2.gameObject.SetActive(value: false);
				startingRainbow.gameObject.SetActive(value: false);
				bootUpParent.SetActive(value: false);
				yield return new WaitForSeconds(1f);
			}
			startUpParent.SetActive(value: true);
			inPassword = true;
			cursor.gameObject.SetActive(value: true);
			CursorSet();
			isDesktopOn = true;
			canGetup = true;
			atLogin = true;
			while (!passwordEntered)
			{
				yield return null;
			}
			yield return new WaitForSeconds(0.5f);
			canGetup = false;
			atLogin = false;
			wrongPassword.SetActive(value: false);
			inputPassword.gameObject.SetActive(value: false);
			yield return new WaitForSeconds(1f);
			loading.SetActive(value: true);
			yield return new WaitForSeconds(5f);
			cursor.gameObject.SetActive(value: true);
			startupAS.Play();
			yield return new WaitForSeconds(0.4f);
			startUpParent.SetActive(value: false);
			yield return new WaitForSeconds(2f);
		}
		cursor.gameObject.SetActive(value: true);
		canGetup = true;
		bootUpDone = true;
		desktopParent.SetActive(value: true);
		CursorSet();
		isDesktopOn = true;
		yield return new WaitForSeconds(0.5f);
		RectTransform[] array = icons;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].gameObject.SetActive(value: true);
			yield return new WaitForSeconds(0.05f);
		}
		StartCoroutine(ShowSmileText(SmileyText.Startup));
	}

	public IEnumerator UpdateSystem()
	{
		RectTransform[] array = icons;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].gameObject.SetActive(value: false);
		}
		yield return new WaitForSeconds(0.1f);
		updatedBG.SetActive(value: true);
		yield return new WaitForSeconds(0.5f);
		RectTransform[] array2 = icons;
		for (int j = 0; j < array2.Length; j++)
		{
			array2[j].gameObject.SetActive(value: true);
			yield return new WaitForSeconds(0.05f);
		}
	}

	private IEnumerator CapturePhoto()
	{
		yield return new WaitForEndOfFrame();
		Rect source = new Rect(0f, 0f, Screen.width, Screen.height);
		screenCapture.ReadPixels(source, 0, 0, recalculateMipMaps: false);
		screenCapture.Apply();
		ApplyTexture();
	}

	private void ApplyTexture()
	{
		screenMaterial.mainTexture = screenCapture;
		screenMaterial.SetTexture("_EmissionMap", screenCapture);
	}

	public void CheckSubmit()
	{
		StartCoroutine(_CheckSubmit());
	}

	public IEnumerator _CheckSubmit()
	{
		bool playError = false;
		bool showSub = false;
		bool showSubOnWrongWeather = false;
		if (temperatureInput.text == "")
		{
			playError = true;
			tempEmpty.SetActive(value: true);
		}
		else
		{
			tempEmpty.SetActive(value: false);
		}
		if (windSpeedInput.text == "")
		{
			playError = true;
			windEmpty.SetActive(value: true);
		}
		else
		{
			windEmpty.SetActive(value: false);
		}
		if (campersAssisted.text == "")
		{
			playError = true;
			campersAssistedEmpty.SetActive(value: true);
		}
		else
		{
			campersAssistedEmpty.SetActive(value: false);
		}
		if (reportedBy.text == "")
		{
			playError = true;
			reportedByEmpty.SetActive(value: true);
		}
		else
		{
			reportedByEmpty.SetActive(value: false);
		}
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			if (temperatureInput.text != GameManager.instance.watchTowerManager.seq1Temp.ToString() || windSpeedInput.text != GameManager.instance.watchTowerManager.seq1Wind.ToString())
			{
				showSub = true;
			}
			else if (weatherCondition.value != 2)
			{
				showSubOnWrongWeather = true;
			}
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
		{
			if (temperatureInput.text != GameManager.instance.watchTowerManager.seq4Temp.ToString() || windSpeedInput.text != GameManager.instance.watchTowerManager.seq4Wind.ToString())
			{
				showSub = true;
			}
			else if (weatherCondition.value != 0)
			{
				showSubOnWrongWeather = true;
			}
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
		{
			if (temperatureInput.text != GameManager.instance.watchTowerManager.seq6Temp.ToString() || windSpeedInput.text != GameManager.instance.watchTowerManager.seq6Wind.ToString())
			{
				showSub = true;
			}
			else if (weatherCondition.value != 3)
			{
				showSubOnWrongWeather = true;
			}
		}
		if (playError)
		{
			errorAS.Play();
		}
		else if (showSub)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "MistakeReport"));
		}
		else if (showSubOnWrongWeather)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "RightWeatherCondition"));
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			inputname.text = reportedBy.text;
			inputTime.text = time.text;
			inputTemp.text = temperatureInput.text;
			inputWind.text = windSpeedInput.text;
			inputCampers.text = campersAssisted.text;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
		{
			inputnameSeq4.text = reportedBy.text;
			inputTimeSeq4.text = time.text;
			inputTempSeq4.text = temperatureInput.text;
			inputWindSeq4.text = windSpeedInput.text;
			inputCampersSeq4.text = campersAssisted.text;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
		{
			inputnameSeq6.text = reportedBy.text;
			inputTimeSeq6.text = time.text;
			inputTempSeq6.text = temperatureInput.text;
			inputWindSeq6.text = windSpeedInput.text;
			inputCampersSeq6.text = campersAssisted.text;
		}
		yield return new WaitForSeconds(0.2f);
		if (!playError && !showSub && !showSubOnWrongWeather)
		{
			CloseFormWindow();
		}
		yield return new WaitForSeconds(0.5f);
		if (!playError && !showSub && !showSubOnWrongWeather)
		{
			if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
			{
				GameManager.instance.watchTowerManager.reportDone = true;
				GameManager.instance.watchTowerManager.ConversationConnorFinal();
				OpenReportPopUpWindow();
			}
			else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
			{
				GameManager.instance.watchTowerManager.seq4ReportDone = true;
				seq1Text.SetActive(value: false);
				seq4Text.SetActive(value: true);
				OpenReportPopUpWindow();
			}
			else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
			{
				GameManager.instance.watchTowerManager.seq6ReportDone = true;
				seq1Text.SetActive(value: false);
				seq6Text.SetActive(value: true);
				OpenReportPopUpWindow();
				if (GameManager.instance.watchTowerManager.seq6FoodEaten)
				{
					GameManager.instance.watchTowerManager.woodStorage.GetComponent<BoxCollider>().enabled = true;
					GameManager.instance.watchTowerManager.canPickUpWood = true;
					GameManager.instance.watchTowerManager.seq6DownstairsBlocker.SetActive(value: false);
				}
			}
			yield return new WaitForSeconds(0.3f);
			if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
			{
				OpenSheetsWindow();
			}
			else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
			{
				OpenSheetsWindowSeq4();
			}
			else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
			{
				OpenSheetsWindowSeq6();
			}
		}
		yield return new WaitForSeconds(8f);
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1 && sheetsOpen && !showSub && !showSubOnWrongWeather)
		{
			row8Blank.SetActive(value: false);
			row8Updated.SetActive(value: true);
		}
	}

	public void OpenFormWindow()
	{
		if (formOpen)
		{
			return;
		}
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq3)
		{
			OpenServerDownPopUpWindow();
			return;
		}
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq7)
		{
			OpenServerMismatchPopUpWindow();
			return;
		}
		if (GameManager.instance.watchTowerManager.reportDone && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			OpenSheetsWindow();
			return;
		}
		if (GameManager.instance.watchTowerManager.seq4ReportDone && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
		{
			OpenSheetsWindowSeq4();
			return;
		}
		if (GameManager.instance.watchTowerManager.seq6ReportDone && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
		{
			OpenSheetsWindowSeq6();
			return;
		}
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			formDate.text = "6/11/2002\u200b";
			formTime.text = "11:32 pm\u200b";
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
		{
			Debug.Log("Date changed");
			formDate.text = "6/12/2002\u200b";
			formTime.text = "9:07 pm\u200b";
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
		{
			formDate.text = "6/13/2002\u200b";
			formTime.text = "8:34 pm\u200b";
		}
		formOpen = true;
		formWindow.SetActive(value: true);
		formWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
		formWindow.transform.DOScale(1f, 0.2f);
		if (!GameManager.instance.watchTowerManager.firstRadioConversationDone && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			GameManager.instance.watchTowerManager.firstRadioConversationDone = true;
			GameManager.instance.watchTowerManager.ConversationConnor();
			canGetup = false;
		}
		StartCoroutine(ShowSmileText(SmileyText.Report));
	}

	public void CloseFormWindow()
	{
		if (formOpen)
		{
			formOpen = false;
			formWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			formWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableForm;
		}
	}

	public void OpenSheetsWindow()
	{
		if (!sheetsOpen)
		{
			sheetsOpen = true;
			sheetsWindow.SetActive(value: true);
			sheetsWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			sheetsWindow.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseSheetsWindow()
	{
		if (sheetsOpen)
		{
			sheetsOpen = false;
			sheetsWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			sheetsWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableSheets;
		}
	}

	public void OpenSheetsWindowSeq4()
	{
		if (!sheetsOpenSeq4)
		{
			sheetsOpenSeq4 = true;
			sheetsWindowSeq4.SetActive(value: true);
			sheetsWindowSeq4.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			sheetsWindowSeq4.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseSheetsWindowSeq4()
	{
		if (sheetsOpenSeq4)
		{
			sheetsOpenSeq4 = false;
			sheetsWindowSeq4.transform.localScale = new Vector3(1f, 1f, 1f);
			sheetsWindowSeq4.transform.DOScale(0.4f, 0.2f).onComplete = DisableSheetsSeq4;
		}
	}

	public void OpenSheetsWindowSeq6()
	{
		if (!sheetsOpenSeq6)
		{
			sheetsOpenSeq6 = true;
			sheetsWindowSeq6.SetActive(value: true);
			sheetsWindowSeq6.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			sheetsWindowSeq6.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseSheetsWindowSeq6()
	{
		if (sheetsOpenSeq6)
		{
			sheetsOpenSeq6 = false;
			sheetsWindowSeq6.transform.localScale = new Vector3(1f, 1f, 1f);
			sheetsWindowSeq6.transform.DOScale(0.4f, 0.2f).onComplete = DisableSheetsSeq6;
		}
	}

	public void OpenReportPopUpWindow()
	{
		if (!reportPopUpOpen)
		{
			formSubmittedAS.Play();
			reportPopUpOpen = true;
			reportPopUpWindow.SetActive(value: true);
			reportPopUpWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			reportPopUpWindow.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseReportPopUpWindow()
	{
		if (reportPopUpOpen)
		{
			reportPopUpOpen = false;
			reportPopUpWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			reportPopUpWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableReportPopUp;
		}
	}

	public void OpenServerMismatchPopUpWindow()
	{
		if (!serverDownPopUpOpen)
		{
			errorAS.Play();
			serverDownPopUpOpen = true;
			serverDownPopUpWindow.SetActive(value: true);
			serverDownPopUpWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			serverDownPopUpWindow.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseServerMismatchPopUpWindow()
	{
		if (serverMismatchPopUpOpen)
		{
			serverMismatchPopUpOpen = false;
			serverMismatchPopUpWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			serverMismatchPopUpWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableServerDownPopUp;
		}
	}

	public void OpenServerDownPopUpWindow()
	{
		if (!serverMismatchPopUpOpen)
		{
			errorAS.Play();
			serverMismatchPopUpOpen = true;
			serverMismatchPopUpWindow.SetActive(value: true);
			serverMismatchPopUpWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			serverMismatchPopUpWindow.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseServerDownPopUpWindow()
	{
		if (serverDownPopUpOpen)
		{
			serverDownPopUpOpen = false;
			serverDownPopUpWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			serverDownPopUpWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableServerMismatchPopUp;
		}
	}

	public void OpenMapWindow()
	{
		if (!mapViewerOpen)
		{
			mapViewerOpen = true;
			mapViewerWindow.SetActive(value: true);
			mapViewerWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			mapViewerWindow.transform.DOScale(1f, 0.2f);
			StartCoroutine(ShowSmileText(SmileyText.Map));
		}
	}

	public void CloseDriveWindow()
	{
		if (driveOpen)
		{
			driveOpen = false;
			driveWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			driveWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableDrive;
		}
	}

	public void OpenDriveWindow()
	{
		if (!driveOpen)
		{
			driveOpen = true;
			driveWindow.SetActive(value: true);
			driveWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			driveWindow.transform.DOScale(1f, 0.2f);
		}
	}

	public void CloseMapWindow()
	{
		if (mapViewerOpen)
		{
			mapViewerOpen = false;
			mapViewerWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			mapViewerWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableMap;
		}
	}

	public void OpenTerminalWindow()
	{
		if (!terminalOpen)
		{
			terminalOpen = true;
			terminalWindow.SetActive(value: true);
			terminalWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			terminalWindow.transform.DOScale(1f, 0.2f);
			consoleManager.OpenConsole();
			StartCoroutine(ShowSmileText(SmileyText.Console));
		}
	}

	public void CloseTerminalWindow()
	{
		if (terminalOpen)
		{
			terminalOpen = false;
			terminalWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			terminalWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableTerminal;
			consoleManager.ResetConsole();
		}
	}

	public void OpenVideoWindow()
	{
		if (!videoWindowOpen)
		{
			videoWindowOpen = true;
			videoWindow.SetActive(value: true);
			videoWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			videoWindow.transform.DOScale(1f, 0.2f).onComplete = StartVideo;
		}
	}

	public void StartVideo()
	{
		PlayVideo();
		videoOpen = true;
		videoImage.color = Color.white;
		playVideo.sprite = playClicked;
		stopVideoButton.sprite = stopNotClicked;
		pauseVideoButton.sprite = pauseNotClicked;
	}

	public void CloseVideoWindow()
	{
		if (videoWindowOpen)
		{
			videoWindowOpen = false;
			videoWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			videoWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableVideo;
		}
	}

	public void DisableVideo()
	{
		videoWindow.SetActive(value: false);
		videoImage.color = Color.black;
	}

	public void PlayVideo()
	{
		videoPlayer.Play();
		videoImage.color = Color.white;
		playVideo.sprite = playClicked;
		stopVideoButton.sprite = stopNotClicked;
		pauseVideoButton.sprite = pauseNotClicked;
		videoOpen = true;
	}

	public void PauseVideo()
	{
		videoPlayer.Pause();
		playVideo.sprite = playNotClicked;
		stopVideoButton.sprite = stopNotClicked;
		pauseVideoButton.sprite = pauseClicked;
	}

	public void StopVideo()
	{
		videoPlayer.Stop();
		videoOpen = false;
		videoImage.color = Color.black;
		playVideo.sprite = playNotClicked;
		stopVideoButton.sprite = stopClicked;
		pauseVideoButton.sprite = pauseNotClicked;
		videoSlider.value = 0f;
	}

	public void ChangeVideoVolume()
	{
		videoPlayer.SetDirectAudioVolume(0, volumeSlider.value);
	}

	public void DisableForm()
	{
		formWindow.SetActive(value: false);
	}

	public void DisableSheets()
	{
		sheetsWindow.SetActive(value: false);
	}

	public void DisableReportPopUp()
	{
		reportPopUpWindow.SetActive(value: false);
	}

	public void DisableTerminal()
	{
		terminalWindow.SetActive(value: false);
	}

	public void DisableMap()
	{
		mapViewerWindow.SetActive(value: false);
	}

	public void DisableDrive()
	{
		driveWindow.SetActive(value: false);
	}

	public void DisableZombieGameWindow()
	{
		zombiePopUpWindow.SetActive(value: false);
	}

	public void DisableServerMismatchPopUp()
	{
		serverDownPopUpWindow.SetActive(value: false);
	}

	public void DisableServerDownPopUp()
	{
		serverMismatchPopUpWindow.SetActive(value: false);
	}

	public void DisableSheetsSeq4()
	{
		sheetsWindowSeq4.SetActive(value: false);
	}

	public void DisableSheetsSeq6()
	{
		sheetsWindowSeq6.SetActive(value: false);
	}

	public void OpenZombieGameWindow()
	{
		if (!zombiePopUpOpen)
		{
			zombiePopUpOpen = true;
			zombiePopUpWindow.SetActive(value: true);
			zombiePopUpWindow.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			zombiePopUpWindow.transform.DOScale(1f, 0.2f).onComplete = OpenZombie;
			StartCoroutine(ShowSmileText(SmileyText.Minigame));
			canGetup = false;
		}
	}

	public void CloseZombieGameWindow()
	{
		if (zombiePopUpOpen)
		{
			zombiePopUpOpen = false;
			zombiePopUpWindow.transform.localScale = new Vector3(1f, 1f, 1f);
			zombiePopUpWindow.transform.DOScale(0.4f, 0.2f).onComplete = DisableZombieGameWindow;
			CloseZombie();
			ShowCursor();
		}
	}

	public void OpenZombie()
	{
		StartCoroutine(_OpenZombie());
	}

	public IEnumerator _OpenZombie()
	{
		AsyncOperation operation = SceneManager.LoadSceneAsync("Zombie Game", LoadSceneMode.Additive);
		while (!operation.isDone)
		{
			yield return null;
		}
		GameManager.instance.uIManager.computerManager.blackScreen.gameObject.SetActive(value: false);
		SceneManager.SetActiveScene(SceneManager.GetSceneByName("Zombie Game"));
		GameManager.instance.volume.enabled = false;
		MinigameManager.instance.ExitFullScreen();
		zombieFocused = true;
		playButton.SetActive(value: true);
		exitButton.SetActive(value: true);
		playAgain.SetActive(value: false);
		canGetup = true;
	}

	public void CloseZombie()
	{
		SceneManager.UnloadSceneAsync("Zombie Game");
		GameManager.instance.volume.enabled = true;
		GameManager.instance.uIManager.computerManager.blackScreen.gameObject.SetActive(value: true);
	}

	public void ZombieFullScreen()
	{
		zombieFullScreen = true;
		parentCanvas.gameObject.SetActive(value: false);
		MinigameManager.instance.FullScreen();
		MinigameManager.instance.firstPersonController.enabled = true;
	}

	public void ShowCursor()
	{
		zombieFocused = false;
		cursorCanvas.gameObject.SetActive(value: true);
		MinigameManager.instance.firstPersonController.enabled = false;
	}

	public void HideCursor()
	{
		if (!MinigameManager.instance.inMenu)
		{
			zombieFocused = true;
			Cursor.visible = false;
			Cursor.lockState = CursorLockMode.Locked;
			cursorCanvas.gameObject.SetActive(value: false);
			MinigameManager.instance.firstPersonController.enabled = true;
			Debug.Log("hide cursor");
		}
	}

	public void EnterPlay()
	{
		Debug.Log("Enter Play");
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.playGameIcon.enabled = true;
		}
	}

	public void ExitPlay()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.playGameIcon.enabled = false;
		}
	}

	public void Play()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.StartGame();
			playButton.SetActive(value: false);
			exitButton.SetActive(value: false);
			playAgain.SetActive(value: false);
			cursorCanvas.gameObject.SetActive(value: false);
		}
	}

	public void EnterExit()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.exitIcon.enabled = true;
		}
	}

	public void ExitExit()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.exitIcon.enabled = false;
		}
	}

	public void EnterPlayAgain()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.playAgainIcon.enabled = true;
		}
	}

	public void ExitPlayAgain()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.playAgainIcon.enabled = false;
		}
	}

	public void Restart()
	{
		if (MinigameManager.instance != null)
		{
			MinigameManager.instance.RestartGame();
			playButton.SetActive(value: false);
			exitButton.SetActive(value: false);
			playAgain.SetActive(value: false);
			cursorCanvas.gameObject.SetActive(value: false);
		}
	}

	public void PasswordEnter()
	{
		if (inputPassword.text == "ironbark11")
		{
			passwordEntered = true;
			inPassword = false;
			pingAS.Play();
		}
		else
		{
			wrongPassword.SetActive(value: true);
			errorAS.Play();
		}
	}

	public void OpenVideoWindowPlant()
	{
		if (!videoWindowPlantOpen)
		{
			videoWindowPlantOpen = true;
			videoWindowPlant.SetActive(value: true);
			videoWindowPlant.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			videoWindowPlant.transform.DOScale(1f, 0.2f).onComplete = videoControllerPlant.StartVideo;
		}
	}

	public void CloseVideoWindowPlant()
	{
		if (videoWindowPlantOpen)
		{
			videoWindowPlantOpen = false;
			videoWindowPlant.transform.localScale = new Vector3(1f, 1f, 1f);
			videoWindowPlant.transform.DOScale(0.4f, 0.2f).onComplete = DisableVideoPlant;
		}
	}

	public void DisableVideoPlant()
	{
		videoWindowPlant.SetActive(value: false);
		videoControllerPlant.videoImage.color = Color.black;
	}

	public void OpenVideoWindowRoss()
	{
		if (!videoWindowRossOpen)
		{
			videoWindowRossOpen = true;
			videoWindowRoss.SetActive(value: true);
			videoWindowRoss.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			videoWindowRoss.transform.DOScale(1f, 0.2f).onComplete = videoControllerRoss.StartVideo;
		}
	}

	public void CloseVideoWindowRoss()
	{
		if (videoWindowRossOpen)
		{
			videoWindowRossOpen = false;
			videoWindowRoss.transform.localScale = new Vector3(1f, 1f, 1f);
			videoWindowRoss.transform.DOScale(0.4f, 0.2f).onComplete = DisableVideoRoss;
		}
	}

	public void DisableVideoRoss()
	{
		videoWindowRoss.SetActive(value: false);
		videoControllerRoss.videoImage.color = Color.black;
	}

	public void OpenVideoWindowCat()
	{
		if (!videoWindowCatOpen)
		{
			videoWindowCatOpen = true;
			videoWindowCat.SetActive(value: true);
			videoWindowCat.transform.localScale = new Vector3(0.4f, 0.4f, 0.4f);
			videoWindowCat.transform.DOScale(1f, 0.2f).onComplete = videoControllerCat.StartVideo;
		}
	}

	public void CloseVideoWindowCat()
	{
		if (videoWindowCatOpen)
		{
			videoWindowCatOpen = false;
			videoWindowCat.transform.localScale = new Vector3(1f, 1f, 1f);
			videoWindowCat.transform.DOScale(0.4f, 0.2f).onComplete = DisableVideoCat;
		}
	}

	public void DisableVideoCat()
	{
		videoWindowCat.SetActive(value: false);
		videoControllerCat.videoImage.color = Color.black;
	}

	public void ZoomOut()
	{
		if (zoomValue > 1f)
		{
			zoomValue -= 0.25f;
			mapContent.localScale = new Vector3(zoomValue, zoomValue, 1f);
		}
	}

	public void ZoomIn()
	{
		if (zoomValue < 2f)
		{
			zoomValue += 0.25f;
			mapContent.localScale = new Vector3(zoomValue, zoomValue, 1f);
		}
	}

	public void ResetComputer()
	{
		GameObject[] array = allWindows;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SetActive(value: false);
		}
		zombiePopUpOpen = false;
		formOpen = false;
		mapViewerOpen = false;
		terminalOpen = false;
		sheetsOpenSeq4 = false;
		sheetsOpenSeq6 = false;
		sheetsOpen = false;
		serverMismatchPopUpOpen = false;
		serverDownPopUpOpen = false;
		reportPopUpOpen = false;
		videoOpen = false;
		videoWindowOpen = false;
		atLogin = false;
	}
}
