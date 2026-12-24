using System.Collections;
using DG.Tweening;
using UnityEngine;
using UnityEngine.SceneManagement;

public class TestingWatchTower : MonoBehaviour
{
	public enum TestingState
	{
		StartAtStart = 0,
		StartInRoom = 1,
		StartSequence2 = 2,
		StartSequence3 = 3,
		StartSequence4 = 4,
		StartSequence4Upstairs = 5,
		StartSequence5 = 6,
		StartSequence6 = 7,
		StartSequence6Jumpscare = 8,
		StartSequence7 = 9,
		StartSequence8 = 10,
		StartSequence8Outside = 11,
		StartSequence8AfterFlash = 12,
		StartSequence8CultistAtX = 13,
		StartSequence8PortaPotty = 14
	}

	public static TestingWatchTower instance;

	public bool inTestMode = true;

	public bool skipStartText;

	public bool skipBootUp;

	public TestingState testingState;

	private bool oneFrameLater;

	public GameObject playerInRoom;

	public GameObject playerBed;

	public GameObject flashLightPosition;

	public GameObject bagPosition;

	public GameObject playerOutsideShack;

	public GameObject playerOutsideUpstairs;

	public GameObject playerInPortaPotty;

	private void Start()
	{
		instance = this;
		if (inTestMode)
		{
			oneFrameLater = false;
			switch (testingState)
			{
			case TestingState.StartInRoom:
				GameManager.instance.playerFP.transform.position = playerInRoom.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.watchTowerManager.OpenDoor();
				GameManager.instance.watchTowerManager.StartGeneratorAtStart();
				break;
			case TestingState.StartSequence2:
				GameManager.instance.playerFP.transform.position = playerBed.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence3:
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence5:
				GameManager.instance.playerFP.transform.position = playerBed.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence6:
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence6Jumpscare:
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence7:
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence8:
				GameManager.instance.playerFP.transform.position = playerBed.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				break;
			case TestingState.StartSequence8Outside:
				GameManager.instance.playerFP.transform.position = playerOutsideUpstairs.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.watchTowerManager.OpenDoor();
				break;
			case TestingState.StartSequence8AfterFlash:
				GameManager.instance.playerFP.transform.position = playerOutsideUpstairs.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.watchTowerManager.OpenDoor();
				break;
			case TestingState.StartSequence8CultistAtX:
				GameManager.instance.playerFP.transform.position = playerOutsideUpstairs.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.watchTowerManager.OpenDoor();
				break;
			case TestingState.StartSequence8PortaPotty:
				GameManager.instance.playerFP.transform.position = playerInPortaPotty.transform.position;
				GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
				GameManager.instance.uIManager.objectsParent.SetActive(value: false);
				GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
				GameManager.instance.itemPickUp.bag.transform.parent = null;
				GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
				GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
				GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
				GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
				GameManager.instance.itemPickUp.bag = null;
				GameManager.instance.itemPickUp.flashLightItem = null;
				GameManager.instance.itemPickUp.flashLight = null;
				GameManager.instance.itemPickUp.inHandFlashlight = false;
				GameManager.instance.itemPickUp.inHandBag = false;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.watchTowerManager.OpenDoor();
				GameManager.instance.watchTowerManager.portaPotty.isPlayerInside = true;
				GameManager.instance.watchTowerManager.portaPotty.Close();
				break;
			case TestingState.StartAtStart:
			case TestingState.StartSequence4:
			case TestingState.StartSequence4Upstairs:
				break;
			}
		}
	}

	private void Update()
	{
		if (!inTestMode)
		{
			return;
		}
		if (!oneFrameLater)
		{
			oneFrameLater = true;
			switch (testingState)
			{
			case TestingState.StartInRoom:
				GameManager.instance.watchTowerManager.isLocked = false;
				GameManager.instance.watchTowerManager.isLightOn = true;
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.state = WatchTowerManager.State.Inside;
				GameManager.instance.watchTowerManager.middleLight.SetActive(value: true);
				GameManager.instance.watchTowerManager.tubeLight.SetActive(value: true);
				GameManager.instance.watchTowerManager.lamp.SetActive(value: true);
				GameManager.instance.watchTowerManager.lampMaterial.EnableKeyword("_EMISSION");
				GameManager.instance.watchTowerManager.radioScreenMaterial.EnableKeyword("_EMISSION");
				GameManager.instance.watchTowerManager.lightSwitch.transform.DOLocalRotate(new Vector3(0f, -41.087f, 0f), 0.3f);
				GameManager.instance.watchTowerManager.lampMaterial2.SetFloat("_Brightness", 0f);
				GameManager.instance.uIManager.controlsText.text = "";
				GameManager.instance.watchTowerManager.isDoorOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.PlayerInside();
				GameManager.instance.watchTowerManager.windTowerAS.volume = GameManager.instance.watchTowerManager.windInsideVolume;
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				GameManager.instance.watchTowerManager.tubeLightMaterial.EnableKeyword("_EMISSION");
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				break;
			case TestingState.StartSequence2:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro2());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq2;
				GameManager.instance.watchTowerManager.Seq2Start();
				break;
			case TestingState.StartSequence3:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro3());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq3;
				GameManager.instance.watchTowerManager.Seq3Start();
				break;
			case TestingState.StartSequence4:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq4;
				GameManager.instance.watchTowerManager.Seq4Start();
				break;
			case TestingState.StartSequence4Upstairs:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq4;
				GameManager.instance.watchTowerManager.Seq4Start();
				GameManager.instance.playerFP.SetActive(value: false);
				GameManager.instance.playerFP.transform.position = playerInRoom.transform.position;
				GameManager.instance.playerFP.SetActive(value: true);
				GameManager.instance.watchTowerManager.OpenDoor();
				GameManager.instance.watchTowerManager.state = WatchTowerManager.State.Inside;
				break;
			case TestingState.StartSequence5:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro5());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq5;
				GameManager.instance.watchTowerManager.Seq5Start();
				break;
			case TestingState.StartSequence6:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro6());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq6;
				GameManager.instance.watchTowerManager.Seq6Start();
				break;
			case TestingState.StartSequence6Jumpscare:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq6;
				GameManager.instance.watchTowerManager.Seq6StartTesting();
				GameManager.instance.playerFP.SetActive(value: false);
				GameManager.instance.playerFP.transform.position = playerOutsideShack.transform.position;
				GameManager.instance.playerFP.SetActive(value: true);
				break;
			case TestingState.StartSequence7:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro7());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq6;
				GameManager.instance.watchTowerManager.Seq7Start();
				break;
			case TestingState.StartSequence8:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro8());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq8;
				GameManager.instance.watchTowerManager.Seq8Start();
				break;
			case TestingState.StartSequence8Outside:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq8;
				GameManager.instance.watchTowerManager.Seq8StartOutside();
				break;
			case TestingState.StartSequence8AfterFlash:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq8;
				GameManager.instance.watchTowerManager.Seq8StartAfterFlash();
				break;
			case TestingState.StartSequence8CultistAtX:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq8;
				GameManager.instance.watchTowerManager.Seq8StartCultistAtX();
				break;
			case TestingState.StartSequence8PortaPotty:
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.introText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				GameManager.instance.watchTowerManager.isGeneratorOn = true;
				GameManager.instance.watchTowerManager.isStoveOpen = true;
				GameManager.instance.watchTowerManager.insideFirstTime = false;
				GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq8;
				GameManager.instance.watchTowerManager.Seq8StartPortaPotty();
				break;
			}
		}
		if (Input.GetKeyDown(KeyCode.R) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene(SceneManager.GetActiveScene().name);
		}
		if (Input.GetKeyDown(KeyCode.T) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToComputerUI());
		}
		if (Input.GetKeyDown(KeyCode.M) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.watchTowerManager.StandUpConvo();
		}
		if (Input.GetKeyDown(KeyCode.N) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(OpenZombie());
		}
		if (Input.GetKeyDown(KeyCode.B) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			CloseZombie();
		}
		if (Input.GetKeyDown(KeyCode.P) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.watchTowerManager.ConversationConnorNoTime();
		}
		if (Input.GetKeyDown(KeyCode.O) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.watchTowerManager.reportDone = true;
			GameManager.instance.watchTowerManager.seq4ReportDone = true;
		}
		if (Input.GetKeyDown(KeyCode.L) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.watchTowerManager.PowerOut();
		}
		if (Input.GetKeyDown(KeyCode.I) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeOutWithOutro());
		}
		if (Input.GetKeyDown(KeyCode.Alpha2) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToSleep(2));
		}
		if (Input.GetKeyDown(KeyCode.Alpha3) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToSleep(3));
		}
		if (Input.GetKeyDown(KeyCode.Alpha5) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToSleep(5));
		}
		if (Input.GetKeyDown(KeyCode.Alpha6) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToSleep(6));
		}
		if (Input.GetKeyDown(KeyCode.Alpha7) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToSleep(7));
		}
		if (Input.GetKeyDown(KeyCode.Alpha8) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeOutSeq7());
		}
	}

	public IEnumerator OpenZombie()
	{
		AsyncOperation operation = SceneManager.LoadSceneAsync("Zombie Game", LoadSceneMode.Additive);
		while (!operation.isDone)
		{
			yield return null;
		}
		GameManager.instance.uIManager.computerManager.blackScreen.gameObject.SetActive(value: false);
		SceneManager.SetActiveScene(SceneManager.GetSceneByName("Zombie Game"));
		GameManager.instance.volume.enabled = false;
	}

	public void CloseZombie()
	{
		SceneManager.UnloadSceneAsync("Zombie Game");
		GameManager.instance.volume.enabled = true;
		GameManager.instance.uIManager.computerManager.blackScreen.gameObject.SetActive(value: true);
	}

	public void SetBagAndFlashLight()
	{
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.objectsParent.SetActive(value: false);
		GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
		GameManager.instance.itemPickUp.bag.transform.parent = null;
		GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
		GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
		GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
		GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
		GameManager.instance.itemPickUp.flashLight.inHand = false;
		GameManager.instance.itemPickUp.bag = null;
		GameManager.instance.itemPickUp.flashLightItem = null;
		GameManager.instance.itemPickUp.flashLight = null;
		GameManager.instance.itemPickUp.inHandFlashlight = false;
		GameManager.instance.itemPickUp.inHandBag = false;
		GameManager.instance.itemPickUp.inHand = false;
	}
}
