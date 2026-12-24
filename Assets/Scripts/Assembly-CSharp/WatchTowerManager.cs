using System.Collections;
using DG.Tweening;
using UnityEngine;
using UnityEngine.Animations.Rigging;
using Yarn.Unity;

public class WatchTowerManager : MonoBehaviour
{
	public enum Seq
	{
		Seq1 = 0,
		Seq2 = 1,
		Seq3 = 2,
		Seq4 = 3,
		Seq5 = 4,
		Seq6 = 5,
		Seq7 = 6,
		Seq8 = 7
	}

	public enum State
	{
		OutsideDownstairs = 0,
		OutsideUpstairs = 1,
		Inside = 2,
		OnChair = 3,
		InComputer = 4,
		OnRadio = 5,
		OnRadioStanding = 6,
		OnRadioBed = 7,
		InBed = 8,
		Talking = 9,
		UnderBed = 10
	}

	public enum Seq8Area
	{
		A = 0,
		B = 1,
		C = 2,
		D = 3,
		E = 4,
		F = 5,
		G = 6,
		H = 7,
		I = 8,
		J = 9,
		K = 10
	}

	public Seq seq;

	public float seq1Temp;

	public int seq1Wind;

	public Material defaultSkybox;

	public Color defaultFogColor;

	public float defaultFogDensity;

	public GameObject lightNight;

	public Transform directionalLight;

	public NM_Wind wind;

	public AudioSource windAS;

	public LayerMask layerMask;

	public GameObject table;

	public GameObject chair;

	public GameObject computer;

	public GameObject playerOnComputer;

	public DrivingCam movingCam;

	public FovZoom fovZoom;

	public Camera sittingCam;

	public GameObject door;

	public bool isPlayerInside;

	public bool isDoorOpen = true;

	private float closeZ = -156.6f;

	private float openZ = -63.377f;

	public AudioSource keyAS;

	public AudioSource doorOpenAS;

	public AudioSource doorCloseAS;

	public GameObject lightSwitchCollider;

	public GameObject lightSwitch;

	private float lightSwitchOnY = -41.087f;

	private float lightSwitchOffY = 6.825f;

	public Material lightSwitchBox;

	public GameObject middleLight;

	public GameObject tubeLight;

	public Material tubeLightMaterial;

	public bool isLightOn = true;

	public AudioSource switchAS;

	public GameObject generator;

	public GameObject redLight;

	public GameObject greenLight;

	public AudioSource generatorTurnOnAS;

	public AudioSource generatorRunningAS;

	public GameObject lamp;

	public Material lampMaterial;

	public Material lampMaterial2;

	public Material radioScreenMaterial;

	public TowerSunBlind[] towerSunBlinds;

	public TowerSunBlind[] towerSunBlindsSeq6Close;

	public State state;

	public bool isGeneratorOn;

	public bool isLocked;

	public GameObject radioCollider;

	public Transform radioLookAt;

	public Transform radioLookAtStanding;

	public Transform radioLookAtBed;

	private float lerpSpeed = 3f;

	public AudioSource radioAS1;

	public AudioSource radioAS2;

	public AudioSource radioStaticAS;

	public AudioSource radioUnintellegibleAS;

	public AudioSource radioBeepAS;

	public bool turnBeepAfterDialogue;

	private bool phoneClosedFirstTime;

	public GameObject stoveDoor;

	public bool isStoveOpen;

	public AudioSource stoveAS;

	public bool firstRadioConversationDone;

	private bool repeatStoveConvo;

	private bool stoveConvoDone;

	public bool firewoodConvoOnce;

	public BoxCollider woodCheck;

	public Transform woodStovePosition;

	public GameObject wood;

	public GameObject woodPrevSeq;

	public GameObject subTriggerConnorOnRadio;

	public bool toTriggerStoveConvo;

	public bool woodInStove;

	public Material radioLightMaterial;

	public GameObject radioLight;

	public bool radioLightOn;

	public bool isRadioBlinking;

	public float blinkingTimer;

	public RadioVoiceOver radioVoiceOver;

	public bool gasOnWood;

	public ParticleSystem fireStove;

	public AudioSource fireAS;

	public bool fireLit;

	public GameObject fireLight;

	public GameObject bed;

	public GameObject lightSwitchShedCollider;

	public GameObject lightSwitchShed;

	public bool isShedLightOn;

	public GameObject shedLight;

	public Material shedLightMaterial;

	public AudioSource switchShedAS;

	[HideInInspector]
	public float zScaleValueAt0 = 38f;

	[HideInInspector]
	public float zScaleValueAt100 = 76.8f;

	public Transform thermometerRedLine;

	public GameObject thermometerCollider;

	public bool askAboutReport;

	public bool reportDone;

	public bool computerFirstTime = true;

	public AudioSource windTowerAS;

	public float windInsideVolume = 0.2f;

	public float windOutsideVolume = 1f;

	public float windTransitionTime = 0.5f;

	public float ambienceLevelInside = -5f;

	public float ambienceLevelOutside;

	public GameObject woodStorage;

	public bool canPickUpWood;

	public bool insideFirstTime = true;

	public GameObject[] seq1Subs;

	public Transform clockArmHour;

	public Transform clockArmMinute;

	private float seq1ClockHour = 250.71f;

	private float seq1ClockMinute = 103.2f;

	public Radio radio;

	public GameObject microwaveDoor;

	public GameObject microwaveLight;

	private bool microwaveDoorOpen;

	public AudioSource microwaveOpenAS;

	public AudioSource microwaveCloseAS;

	public GameObject fridgeDoor;

	public GameObject fridgeLight;

	private bool openingFridgeFirstTime = true;

	public bool fridgeDoorOpen;

	public AudioSource fridgeRunningAS;

	public AudioSource fridgeOpenAS;

	public AudioSource fridgeCloseAS;

	public GameObject ovenDoor;

	public GameObject ovenLight;

	private bool ovenDoorOpen;

	public AudioSource ovenOpenAS;

	public AudioSource ovenCloseAS;

	private bool blink1once = true;

	private bool blink2once = true;

	private bool blink3once = true;

	private bool blink4once = true;

	public Anemometer anemometer;

	public bool insideShack;

	public GameObject binoculars;

	public Binoculars bino;

	public AudioClip[] keyboardSounds;

	public AudioSource keyboardAS;

	public GameObject[] outsideLights;

	public Material floodLight;

	private bool wasOutside = true;

	public PortaPotty portaPotty;

	public GameObject osborneFireFinder;

	public Gas gas;

	public bool pointingAtBed;

	public GameObject seq1UpstairsBlocker;

	public bool seqCanPee = true;

	public bool seqPeed;

	public bool canGetUpFromChair = true;

	public bool seq1AfterConvo1;

	[Header("Sequence 2")]
	public float fogDensitySeq2 = 0.018f;

	public Color fogColorSeq2;

	public Material skyboxSeq2;

	public GameObject playerInBed;

	public DrivingCam bedMovingCam;

	public FovZoom bedFovZoom;

	public Camera bedCam;

	private bool triggerConnerCheckConvo;

	private bool inPeeTrigger;

	public GameObject peeTrigger;

	public GameObject playerPee;

	[HideInInspector]
	public bool inPeeMode;

	[HideInInspector]
	public bool peed;

	public PeeTrigger peeTri;

	public GameObject badGuyFlashLight;

	public float lightIntensity = 0.35f;

	public AudioSource wolfHowlAS;

	[HideInInspector]
	public bool WolfAndLightDone;

	public GameObject WolfAndLightTrigger;

	public BadGuyWatchtower badGuy;

	public Renderer otherTower;

	public Material otherTowerOff;

	public Material otherTowerOn;

	public GameObject bedSideLampLight;

	public Material bedSideLamp;

	public AudioSource EerieStringsAudioSource;

	public GameObject[] seq2Subs;

	private float seq2ClockHour = 10.7f;

	private float seq2ClockMinute = 70.8f;

	[HideInInspector]
	public float seq2Temp;

	[HideInInspector]
	public int seq2Wind;

	public GameObject woodpileLater;

	public bool seq2OutsideFirstTime = true;

	[Header("Sequence 3")]
	public float fogDensitySeq3 = 0.018f;

	public Color fogColorSeq3;

	public Material skyboxSeq3;

	public Color ambientColorSeq3;

	public GameObject lightEvening;

	public Transform fpsPositionSeq3;

	private float seq3ClockHour = 133.7f;

	private float seq3ClockMinute = 160.92f;

	[HideInInspector]
	public float seq3Temp;

	[HideInInspector]
	public int seq3Wind;

	public AudioClip eveningAmb;

	public GameObject birdsFlock;

	public Mug mug;

	public Transform mugInHand;

	public PictureMode pictureMode;

	public GameObject playerCoffee;

	public DrivingCam playerCoffeeMovingCam;

	[HideInInspector]
	public bool seq3NextSip = true;

	[HideInInspector]
	public bool seq3NextClick;

	[HideInInspector]
	public int sips;

	[HideInInspector]
	public int clicks;

	[HideInInspector]
	public bool seq3CanGetOff;

	private bool seq3InsideFirstTime = true;

	public GameObject smoke;

	private bool seq3StandUp1Done;

	private bool seq3CampersDone;

	private bool seq3CheckSmoke;

	private bool seq3SawSmoke;

	private bool seq3StandUp2Done;

	private bool seq3CheckCampersDone;

	public GameObject laceyTrailTrigger;

	public GameObject seq3TrailBlockers;

	[Header("Sequence 4")]
	public Color fogColorSeq4;

	public Material skyboxSeq4;

	public Transform fpsPositionSeq4;

	private float seq4ClockHour = 133.7f;

	private float seq4ClockMinute = 160.92f;

	[HideInInspector]
	public float seq4Temp;

	[HideInInspector]
	public int seq4Wind;

	private bool seq4InsideFirstTime = true;

	public Casserole casserole;

	public GameObject casseroleDay1;

	public GameObject knife;

	public GameObject board;

	public GameObject stoveInsideCollider;

	public GameObject insideStovePosition;

	public AudioSource casseroleInsideStoveAS;

	[HideInInspector]
	public bool seq4CasseroleInsideStove;

	[HideInInspector]
	public bool seq4OvenLocked;

	public Material ovenMaterial;

	public AudioSource ovenRunningAS;

	public AudioSource ovenDoneAS;

	public GameObject playerInBedEating;

	public Transform casseroleParent;

	public Transform casseroleParentInsideFridge;

	public BoxCollider casseroleColliderInsideFridge;

	public AudioSource casseroleInsideFridgeAS;

	[HideInInspector]
	public bool seq4FoodCooked;

	private bool seq4FoodJustCooked;

	private bool seq4ConvoDone;

	private bool seq4Convo2Done;

	private bool seq4TextsDone;

	[HideInInspector]
	public bool seq4ReportDone;

	[HideInInspector]
	public bool seq4FoodEaten;

	private bool seq4FireLit;

	private bool seq4StandUpDone;

	public GameObject spray;

	public BearSpray bearSprayinHand;

	public AudioSource whistleShackAS;

	public AudioSource behindShackFootsteps;

	public bool seq4WhistleStopped;

	[Header("Sequence 5")]
	[HideInInspector]
	public float seq5Temp;

	[HideInInspector]
	public int seq5Wind;

	private float seq5ClockHour = 133.7f;

	private float seq5ClockMinute = 160.92f;

	public AudioSource whistlingAS;

	public AudioSource seq5PainoAS;

	public AudioSource ambLoopAS;

	public AudioSource harpAS;

	public AudioSource scaryViolinAS;

	public Cultist cultist;

	public GameObject lightSeq5;

	public GameObject playerBed;

	public GameObject playerInBedSeq5;

	public Camera playerInBedSeq5Camera;

	public DrivingCam bedMovingCamSeq5;

	public FovZoom bedFovZoomSeq5;

	public Camera bedCamSeq5;

	public GameObject skullParent;

	public GameObject[] seq5Triggers;

	public AudioSource hauntingAS;

	public AudioClip farHunt;

	public AudioClip closeHunt;

	public AudioSource glitchBeforeQuitAS;

	public AudioSource heartBeatAS;

	public AudioSource guyScreamAS;

	public AudioSource lowDeepAS;

	public AudioSource knifeStabAS;

	public GameObject sickleOnBelt;

	public GameObject sickleInHand;

	[HideInInspector]
	public bool seq5LowDeepPlayed;

	public GameObject jumpscareLight;

	private Vector3 seq5DirectionLightPosition = new Vector3(314.32f, 46.61f, 319.78f);

	private Vector3 seq5DirectionLightRotation = new Vector3(55.14f, 403.4f, 95.415f);

	public GameObject cultistFlashlight;

	public AudioSource cultistFlashlightOffAS;

	public CameraFilterPack_3D_Anomaly anomaly;

	public CameraFilterPack_Blur_Focus blurFocus;

	public CameraFilterPack_Distortion_Dream distortionDream;

	public CameraFilterPack_Real_VHS realVHS;

	public CameraFilterPack_Film_Grain filmGrain;

	public CameraFilterPack_AAA_Blood_Plus bloodPlus;

	public GameObject cheese;

	public GameObject pasta;

	public GameObject pepperoni;

	public GameObject sauce;

	public GameObject tomato;

	[HideInInspector]
	public bool seq5HarpPlayed;

	[HideInInspector]
	public bool seq5CanGetOutOfBed;

	[HideInInspector]
	public bool seq5CultistWalking;

	[HideInInspector]
	public bool seq5JumpscareHaunting;

	[HideInInspector]
	public bool seq5WaitForFarScare;

	[HideInInspector]
	public bool seq5CloseJumpscare;

	[HideInInspector]
	public bool seq5FarJumpscare;

	[HideInInspector]
	public bool seq5TriggerJumpScareWhenLook;

	public bool seq5TriggerJumpScareDownStairs;

	[HideInInspector]
	public bool seq5CultistWaiting;

	[HideInInspector]
	public bool seq5CultistGone;

	[HideInInspector]
	public bool seq5ConvoDone;

	[HideInInspector]
	public bool seq5SubsAfterConvoDone;

	[HideInInspector]
	public bool seq5SubsSkullsDone;

	[HideInInspector]
	public bool seq5AmbStopped;

	[HideInInspector]
	public bool seq5cultistOnScreen;

	[HideInInspector]
	public bool seq5SkullSeen;

	public GameObject seq5CultistGoneTrigger;

	public GameObject seq5CultistDisableTrigger;

	[Header("Sequence 6")]
	public Transform seq6FpsPosition;

	public GameObject playerBino;

	public DrivingCam playerBinoMovingCam;

	public Camera playerBinoCam;

	public GameObject seq6Binoculars;

	public ParticleSystem flarePS;

	public ParticleSystem flareLightPS;

	public GameObject flareLight;

	public AudioSource flareAS;

	private ParticleSystem.Particle[] flareLightParticles;

	[HideInInspector]
	public float seq6Temp;

	[HideInInspector]
	public int seq6Wind;

	private float seq6ClockHour = 133.7f;

	private float seq6ClockMinute = 160.92f;

	[HideInInspector]
	public bool seq6StandUpDone = true;

	[HideInInspector]
	public bool seq6BinoCleaned;

	[HideInInspector]
	public bool seq6CanGetOff = true;

	[HideInInspector]
	public bool seq6Convo1Done;

	[HideInInspector]
	public bool seq6HaveToTriggerAnxious;

	[HideInInspector]
	public bool seq6BillyOutside;

	[HideInInspector]
	public bool seq6BillyOpened;

	public bool seq6FoodEaten;

	public bool seq6ReportDone;

	[HideInInspector]
	public bool seq6CasseroleInsideMicrowave;

	[HideInInspector]
	public bool seq6MicrowaveOn;

	[HideInInspector]
	public bool seq6FireLit;

	[HideInInspector]
	public bool seq6BadGuyAppeared;

	[HideInInspector]
	public bool seq6BadGuyOnScreen;

	[HideInInspector]
	public bool seq6BadGuyJumpscareDone;

	public bool seq6PlayerInConvoTrigger;

	[HideInInspector]
	public bool seq6TalkingToBilly;

	[HideInInspector]
	public bool seq6TalkingToBadGuy;

	[HideInInspector]
	public bool seq6ConnorStandUpDone;

	[HideInInspector]
	public bool seq6ConnorConvoDone;

	public GameObject suppliesBox;

	public AudioSource mysteryBuilderAs;

	public AudioSource spookySirenAS;

	public AudioSource knockAS;

	public AudioClip[] knocks;

	public ParkRangerTower parkRanger;

	public BoxCollider casseroleColliderInsideMicrowave;

	public AudioSource casseroleInsideMicrowaveAS;

	public AudioSource microwaveLoopAS;

	public AudioSource microwaveEndAS;

	public GameObject microwaveCookingPlane;

	public BadGuyWatchTowerSeq6 badGuySeq6;

	public AudioSource jumpscareBadguyAS;

	public AudioSource heartBeatBadguyAS;

	public GameObject shackEntranceBlock;

	public GameObject[] seq6Triggers;

	public GameObject seq6TriggerAmbDown;

	public AudioSource gasp;

	public AudioSource parkRangerViolinAS;

	public GameObject seq6DownstairsBlocker;

	[Header("Sequence 7")]
	public GameObject rainPrefab;

	[HideInInspector]
	public float seq7Temp;

	[HideInInspector]
	public int seq7Wind;

	public Transform seq7PlayerPosition;

	public CameraFilterPack_Atmosphere_Rain_Pro_3D rainEffect;

	public Color seq7FogColor;

	public Material seq7SkyBox;

	[HideInInspector]
	public bool seq7UpdateDone;

	[HideInInspector]
	public bool seq7PowerOut;

	public AudioSource poweroutBeep;

	public GameObject Seq7FadeOutTrigger;

	public GameObject Seq7DrenchedSubTrigger;

	public AudioClip seq7WindAudioClip;

	[HideInInspector]
	public bool seq7Peed;

	[HideInInspector]
	public bool seq7CanPee;

	public PeeTrigger seq7peeTrigger;

	public GameObject peeStairsTrigger;

	public GameObject peeStairsBlock;

	[Header("Sequence 8")]
	public GameObject seq8TriggerTurnOffConnorLight;

	[HideInInspector]
	public float seq8Temp;

	[HideInInspector]
	public int seq8Wind;

	[HideInInspector]
	public bool seq8ConnorConvo1Done;

	[HideInInspector]
	public bool seq8ConnorConvo2Done;

	[HideInInspector]
	public bool seq8CultSeen;

	[HideInInspector]
	public bool seq8FlashWentOff;

	[HideInInspector]
	public bool seq8LookAtCultist;

	[HideInInspector]
	public bool seq8LookAtCultistUpstairs;

	[HideInInspector]
	public bool seq8LookAtCultistDone;

	[HideInInspector]
	public bool seq8TriggerJumpScare;

	public bool seq8JumpscareHaunting;

	[HideInInspector]
	public bool seq8JumpscareChasing;

	[HideInInspector]
	public bool seq8JumpscareChaseRealise;

	[HideInInspector]
	public bool seq8WaitForFarScare;

	[HideInInspector]
	public bool seq8FarJumpscare;

	[HideInInspector]
	public bool seq8CloseJumpscare;

	[HideInInspector]
	public bool seq8SeenUnderBed;

	[HideInInspector]
	public bool seq8ShiftSubOn;

	public bool seq8JumpscareHaunting2;

	public GameObject colliderDownstairs;

	public GameObject cultCamp;

	public GameObject deadGuy;

	public Transform cultViewpoint;

	public AudioSource cultNoticed;

	public GameObject seq8TriggerConnorStandUp;

	public GameObject seq8TriggerMount;

	public PictureMode seq8PictureMode;

	public GameObject seq8PlayerMount;

	public DrivingCam seq8PlayerMovingCam;

	public bool inMountArea;

	public bool mounted;

	public bool canMount;

	public AudioSource seq8WhistleAS;

	public Rig[] cultistHeads;

	public Animator[] cultistAnimators;

	public CultistCampSeq8[] cultistsInCamp;

	public GameObject playerUnderBed;

	public Transform underBedJumpscarePostion;

	public CultistSeq8 cultistSeq8;

	public GameObject seq8TriggerLookAtCultist;

	public AudioSource pissedOffAS;

	public AudioSource chaseUpstairsAS;

	public micProcess micProcess;

	public AudioClip[] doorSlamClips;

	public AudioSource doorSlamAS;

	public AudioSource doorBreakOpenAS;

	public AudioSource horrorHeartBeatAS;

	public AudioSource tensionAS;

	public AudioSource tensionBeforeTheFallAS;

	private bool isStairsFootstepsPlaying;

	public GameObject sickleOnBeltSeq8;

	public GameObject sickleInHandSeq8;

	public CameraFilterPack_3D_Anomaly anomalyUnderBed;

	public CameraFilterPack_Blur_Focus blurFocusUnderBed;

	public CameraFilterPack_Distortion_Dream distortionDreamUnderBed;

	public CameraFilterPack_Real_VHS realVHSUnderBed;

	public CameraFilterPack_Film_Grain filmGrainUnderBed;

	public CameraFilterPack_AAA_Blood_Plus bloodPlusUnderBed;

	public DrivingCam movingCamUnderBed;

	public FovZoom fovZoomUnderBed;

	public GameObject jumpScareLightUnderBed;

	public CameraShake cameraShakeUnderBed;

	public Transform underBedJumpscareViewPoint;

	public GameObject seq8TriggerCulsistDownstairsSounds;

	public CultistCrowdSeq8[] cultistCrowd;

	public CultistCrowdSeq8 cultistCrowdAttacker;

	public GameObject[] runningSoundTriggers;

	public AudioSource finalRunningAS;

	public AudioSource reliefAS;

	public AudioSource postReliefAS;

	public GameObject seq8TriggerCulsistRunningSounds;

	public GameObject[] seq8Triggers;

	public GameObject seq8TriggerStopFromGoingUp;

	[Header("Resetting Objects")]
	public GameObject flashLightPosition;

	public GameObject bagPosition;

	public GameObject compassPosition;

	public GameObject anemometerPosition;

	public GameObject binoPosition;

	public GameObject gasPosition;

	public GameObject matchBoxPosition;

	public GameObject bearSprayPosition;

	public GameObject flashLightShack;

	public GameObject compassShack;

	public GameObject anemometerShack;

	public GameObject binoShack;

	public GameObject gasShack;

	public GameObject matchBoxShack;

	public GameObject bearSprayShack;

	public GameObject flashLightPositionShack;

	public GameObject compassPositionShack;

	public GameObject anemometerPositionShack;

	public GameObject binoPositionShack;

	public GameObject gasPositionShack;

	public GameObject matchBoxPositionShack;

	public GameObject bearSprayPositionShack;

	public Seq8Area area;

	private void Awake()
	{
		if (PlayerPrefs.GetInt("FromMenu", 0) == 1)
		{
			Object.FindAnyObjectByType<TestingWatchTower>().inTestMode = false;
			PlayerPrefs.SetInt("FromMenu", 0);
		}
	}

	private void Start()
	{
		int num = PlayerPrefs.GetInt("StartSeq", 1);
		PlayerPrefs.SetInt("StartSeq", 1);
		switch (num)
		{
		case 1:
			Seq1Start();
			break;
		case 3:
			TestingWatchTower.instance.SetBagAndFlashLight();
			seq = Seq.Seq3;
			GameManager.instance.audioMixer.SetFloat("Game", -80f);
			StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro3());
			break;
		case 4:
			seq = Seq.Seq4;
			Seq4Start();
			break;
		case 5:
			seq = Seq.Seq5;
			GameManager.instance.audioMixer.SetFloat("Game", -80f);
			TestingWatchTower.instance.SetBagAndFlashLight();
			StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro5());
			break;
		case 6:
			seq = Seq.Seq6;
			GameManager.instance.audioMixer.SetFloat("Game", -80f);
			TestingWatchTower.instance.SetBagAndFlashLight();
			StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro6());
			break;
		case 8:
			seq = Seq.Seq8;
			GameManager.instance.audioMixer.SetFloat("Game", -80f);
			TestingWatchTower.instance.SetBagAndFlashLight();
			StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro8());
			break;
		}
	}

	private void Update()
	{
		if (GameManager.instance.isPaused)
		{
			return;
		}
		if (seq != Seq.Seq1 && seq != Seq.Seq2)
		{
			if (seq == Seq.Seq3)
			{
				Seq3Update();
				if (seq3CheckSmoke)
				{
					Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(smoke.transform.position);
					if (vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f && !(vector.z > 0f))
					{
					}
				}
			}
			else if (seq == Seq.Seq4)
			{
				Seq4Update();
			}
			else if (seq == Seq.Seq5)
			{
				Seq5Update();
			}
			else if (seq == Seq.Seq6)
			{
				Seq6Update();
			}
			else if (seq == Seq.Seq7)
			{
				Seq7Update();
			}
			else if (seq == Seq.Seq8)
			{
				Seq8Update();
			}
		}
		SeqAllUpdate();
	}

	public void Seq1Start()
	{
		seq1Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq1Temp *= 10f;
		seq1Temp = (int)seq1Temp;
		seq1Temp /= 10f;
		seq1Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq1Temp);
		state = State.OutsideDownstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "FlashlightUse");
		isLocked = true;
		isLightOn = false;
		isDoorOpen = false;
		middleLight.SetActive(value: false);
		tubeLight.SetActive(value: false);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 0f);
		TurnOffRadioLight();
		shedLight.SetActive(value: false);
		shedLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windTowerAS.volume = windOutsideVolume;
		bedSideLamp.DisableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: false);
		woodStorage.GetComponent<BoxCollider>().enabled = false;
		GameObject[] array2 = seq2Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq1ClockHour + 35f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq1ClockMinute - 20f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		PlayerPrefs.SetInt("FirstNight", 1);
		StartCoroutine(GameManager.instance.uIManager.FadeInWithIntro());
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		MonoBehaviour.print("seq1 start is triggered");
		array2 = outsideLights;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		floodLight.DisableKeyword("_EMISSION");
		StartCoroutine(Seq1StartSub());
		canGetUpFromChair = true;
	}

	public IEnumerator Seq1StartSub()
	{
		yield return new WaitForSeconds(5f);
		if (seq == Seq.Seq1)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq1LongHike"));
		}
	}

	public void Seq2Start()
	{
		seq2Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq2Temp *= 10f;
		seq2Temp = (int)seq2Temp;
		seq2Temp /= 10f;
		seq2Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq2Temp);
		state = State.InBed;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		osborneFireFinder.tag = "Untagged";
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		windTowerAS.volume = windInsideVolume;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: false);
		playerInBed.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		TurnOffRadioLight();
		RenderSettings.fogDensity = fogDensitySeq2;
		RenderSettings.fogColor = fogColorSeq2;
		RenderSettings.skybox = skyboxSeq2;
		triggerConnerCheckConvo = true;
		peeTrigger.SetActive(value: true);
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		playerInBed.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCam.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		PlayUnintellegible();
		otherTower.material = otherTowerOff;
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		array2 = seq2Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		GameManager.instance.watchTowerManager.reportDone = true;
		anemometer.GlowOffInstant();
		woodpileLater.SetActive(value: true);
		lampMaterial2.SetFloat("_Brightness", 0f);
		middleLight.SetActive(value: false);
		toTriggerStoveConvo = false;
		lightSeq5.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: false);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		seq2OutsideFirstTime = true;
		gas.ClearPS();
		GameManager.instance.uIManager.computerManager.ResetComputer();
		ResetObjects();
		FloodLightsBackOn();
		RadioLightStopBlinking();
		seq1UpstairsBlocker.SetActive(value: true);
		seqPeed = false;
		woodInStove = true;
		canGetUpFromChair = true;
	}

	public void Seq3Start()
	{
		seq3Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq3Temp *= 10f;
		seq3Temp = (int)seq3Temp;
		seq3Temp /= 10f;
		seq3Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq3Temp);
		state = State.OutsideUpstairs;
		lightNight.SetActive(value: false);
		lightEvening.SetActive(value: true);
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].OpenAtStart();
		}
		osborneFireFinder.tag = "Untagged";
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		seq3InsideFirstTime = true;
		middleLight.SetActive(value: false);
		tubeLight.SetActive(value: false);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windTowerAS.volume = windOutsideVolume;
		lamp.SetActive(value: false);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 3.23f);
		bedSideLamp.DisableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: false);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		RenderSettings.fogDensity = fogDensitySeq3;
		RenderSettings.fogColor = fogColorSeq3;
		RenderSettings.skybox = skyboxSeq3;
		RenderSettings.ambientLight = ambientColorSeq3;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Sip");
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOnY, 0f), 0.3f);
		otherTower.material = otherTowerOn;
		fireAS.Stop();
		fireLight.SetActive(value: false);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: false);
		GameManager.instance.uIManager.computerManager.taskbar7PM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		array2 = seq2Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq3ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(22.919998f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		GameManager.instance.playerFP.transform.position = fpsPositionSeq3.position;
		GameManager.instance.playerFP.transform.localEulerAngles = new Vector3(0f, 378f, 0f);
		birdsFlock.SetActive(value: true);
		mugInHand.gameObject.SetActive(value: true);
		StartCoroutine(Seq3StartSub());
		seq3NextSip = true;
		seq3NextClick = false;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: false);
		pictureMode.gameObject.SetActive(value: true);
		playerCoffee.SetActive(value: true);
		GameManager.instance.ambienceAudioSource.clip = eveningAmb;
		GameManager.instance.ambienceAudioSource.Play();
		GameManager.instance.cricketsAudioSource.Stop();
		AudioSource[] cricketsExtraAudioSource = GameManager.instance.cricketsExtraAudioSource;
		for (int i = 0; i < cricketsExtraAudioSource.Length; i++)
		{
			cricketsExtraAudioSource[i].Stop();
		}
		radio.PlaySeq3();
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		TurnOffRadioLight();
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		PlayerPrefs.SetInt("SmokeWoods", 1);
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.objectsParent.SetActive(value: false);
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: false);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.reportDone = false;
		anemometer.GlowOffInstant();
		array2 = outsideLights;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		floodLight.DisableKeyword("_EMISSION");
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		badGuy.gameObject.SetActive(value: false);
		lightSeq5.SetActive(value: false);
		EerieStringsAudioSource.Stop();
		GameManager.instance.ambiencePianoAudioSource.Stop();
		gas.ClearPS();
		RadioLightStopBlinking();
		GameManager.instance.uIManager.computerManager.ResetComputer();
		ResetObjects();
		GameManager.instance.itemPickUp.MugInHand();
		seq3TrailBlockers.SetActive(value: true);
		seq1UpstairsBlocker.SetActive(value: false);
		seqPeed = false;
		woodInStove = true;
		WolfAndLightTrigger.SetActive(value: false);
		canGetUpFromChair = true;
	}

	public IEnumerator Seq3StartSub()
	{
		yield return new WaitForSeconds(5f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "TimeMelts"));
	}

	public void Seq4Start()
	{
		seq4Temp = Random.Range(46f, 51f);
		seq4Temp *= 10f;
		seq4Temp = (int)seq4Temp;
		seq4Temp /= 10f;
		seq4Wind = Random.Range(17, 22);
		SetTemperatureAtStart(seq4Temp);
		GameManager.instance.playerFP.transform.position = fpsPositionSeq4.position;
		GameManager.instance.playerFP.transform.localEulerAngles = new Vector3(0f, 64f, 0f);
		RenderSettings.fogColor = fogColorSeq4;
		RenderSettings.skybox = skyboxSeq4;
		state = State.OutsideDownstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].OpenAtStart();
		}
		osborneFireFinder.tag = "Untagged";
		isLocked = false;
		isLightOn = true;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		seq3InsideFirstTime = true;
		middleLight.SetActive(value: true);
		tubeLight.SetActive(value: true);
		tubeLightMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windTowerAS.volume = windOutsideVolume;
		lightSwitchBox.DisableKeyword("_EMISSION");
		lamp.SetActive(value: true);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 3.23f);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOnY, 0f), 0.3f);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		TurnOffRadioLight();
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		bedSideLamp.DisableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: false);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		array2 = seq2Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq1ClockHour + 35f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq1ClockMinute - 20f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.objectsParent.SetActive(value: false);
		radio.StopAtStart();
		StartCoroutine(GameManager.instance.uIManager.FadeIn());
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: false);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.gameObject.SetActive(value: true);
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		GameManager.instance.watchTowerManager.reportDone = false;
		GameManager.instance.uIManager.computerManager.taskbar11PM.gameObject.SetActive(value: true);
		woodStorage.GetComponent<BoxCollider>().enabled = true;
		canPickUpWood = true;
		clockArmHour.localEulerAngles = new Vector3(0f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(-112.5f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		anemometer.GlowOffInstant();
		wasOutside = false;
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		gas.ClearPS();
		FloodLightsBackOn();
		PlayerPrefs.SetInt("Seq4", 1);
		GameManager.instance.itemPickUp.bag.transform.parent = null;
		GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
		GameManager.instance.itemPickUp.bag = null;
		GameManager.instance.itemPickUp.inHandBag = false;
		GameManager.instance.itemPickUp.inHand = false;
		int num = PlayerPrefs.GetInt("InHandFlashlight", 0);
		int num2 = PlayerPrefs.GetInt("InHandSpray", 0);
		PlayerPrefs.SetInt("InHandFlashlight", 0);
		PlayerPrefs.SetInt("InHandSpray", 0);
		if (num == 0)
		{
			GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
			GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
			GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
			GameManager.instance.itemPickUp.flashLight.ForceTurnOff();
			GameManager.instance.itemPickUp.flashLight.inHand = false;
			GameManager.instance.itemPickUp.flashLightItem = null;
			GameManager.instance.itemPickUp.flashLight = null;
			GameManager.instance.itemPickUp.inHandFlashlight = false;
			GameManager.instance.itemPickUp.inHand = false;
		}
		if (num2 == 1)
		{
			spray.SetActive(value: false);
			GameManager.instance.itemPickUp.SprayInHandWatchTower();
		}
		whistleShackAS.Play();
		seqPeed = false;
		woodInStove = false;
		canGetUpFromChair = true;
	}

	public void Seq5Start()
	{
		seq5Temp = Random.Range(46f, 51f);
		seq5Temp *= 10f;
		seq5Temp = (int)seq5Temp;
		seq5Temp /= 10f;
		seq5Wind = Random.Range(21, 28);
		directionalLight.transform.position = seq5DirectionLightPosition;
		directionalLight.transform.localEulerAngles = seq5DirectionLightRotation;
		SetTemperatureAtStart(seq5Temp);
		GameManager.instance.playerFP.transform.position = fpsPositionSeq4.position;
		GameManager.instance.playerFP.transform.localEulerAngles = new Vector3(0f, 64f, 0f);
		state = State.InBed;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		osborneFireFinder.tag = "Untagged";
		cultist.gameObject.SetActive(value: true);
		lightSeq5.SetActive(value: true);
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		middleLight.SetActive(value: false);
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		windTowerAS.volume = windInsideVolume;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: false);
		GameManager.instance.playerFP.transform.position = playerBed.transform.position;
		playerInBedSeq5.SetActive(value: true);
		lamp.SetActive(value: false);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 0f);
		TurnOffRadioLight();
		triggerConnerCheckConvo = true;
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCamSeq5.enabled = false;
		bedFovZoomSeq5.enabled = true;
		playerInBedSeq5.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCamSeq5.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		otherTower.material = otherTowerOff;
		bedSideLamp.DisableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: false);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		array2 = seq2Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		GameManager.instance.ambienceAudioSource.Stop();
		GameManager.instance.ambienceSeq5AudioSource.Play();
		array2 = seq5Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		cheese.SetActive(value: false);
		pasta.SetActive(value: false);
		pepperoni.SetActive(value: false);
		sauce.SetActive(value: false);
		tomato.SetActive(value: false);
		woodpileLater.SetActive(value: true);
		casseroleDay1.SetActive(value: false);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.transform.parent = casseroleParentInsideFridge;
		casserole.transform.localPosition = Vector3.zero;
		casserole.transform.localEulerAngles = Vector3.zero;
		casserole.HalfEaten();
		casserole.gameObject.SetActive(value: true);
		if (casserole.GetComponent<Rigidbody>() != null)
		{
			casserole.GetComponent<Rigidbody>().isKinematic = true;
		}
		cultistFlashlight.SetActive(value: true);
		seq5CultistGoneTrigger.SetActive(value: true);
		seq5CultistDisableTrigger.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: false);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		PlayerPrefs.SetInt("SomethingStrange", 1);
		radio.StopAtStart();
		gas.ClearPS();
		GameManager.instance.uIManager.computerManager.ResetComputer();
		ResetObjects();
		FloodLightsBackOn();
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
		seqPeed = false;
		woodInStove = true;
		canGetUpFromChair = true;
	}

	public void Seq6Start()
	{
		seq6Temp = Random.Range(54f, 59f);
		seq6Temp *= 10f;
		seq6Temp = (int)seq6Temp;
		seq6Temp /= 10f;
		seq6Wind = Random.Range(23, 28);
		SetTemperatureAtStart(seq6Temp);
		wind.WindSpeed = 120f;
		state = State.OutsideUpstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].OpenAtStart();
		}
		array = towerSunBlindsSeq6Close;
		foreach (TowerSunBlind obj in array)
		{
			obj.CloseAtStart();
			obj.GetComponent<BoxCollider>().enabled = false;
		}
		osborneFireFinder.tag = "Untagged";
		isLocked = false;
		isLightOn = true;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		middleLight.SetActive(value: true);
		tubeLight.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windTowerAS.volume = windOutsideVolume;
		lightSwitchBox.DisableKeyword("_EMISSION");
		lamp.SetActive(value: true);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 3.23f);
		radioScreenMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Seq6BinoUse");
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOnY, 0f), 0.3f);
		otherTower.material = otherTowerOn;
		tubeLightMaterial.EnableKeyword("_EMISSION");
		ResetStove();
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar7PM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(17.100006f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(67.9f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		GameManager.instance.playerFP.transform.position = seq6FpsPosition.position;
		GameManager.instance.playerFP.transform.localEulerAngles = new Vector3(0f, 180f, 0f);
		GameManager.instance.firstPersonController.gameObject.SetActive(value: false);
		playerBino.SetActive(value: true);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		TurnOffRadioLight();
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.objectsParent.SetActive(value: false);
		ovenMaterial.DisableKeyword("_EMISSION");
		knife.SetActive(value: false);
		board.SetActive(value: false);
		GameManager.instance.watchTowerManager.reportDone = false;
		anemometer.GlowOffInstant();
		flarePS.gameObject.SetActive(value: true);
		flareAS.gameObject.SetActive(value: true);
		cheese.SetActive(value: false);
		pasta.SetActive(value: false);
		pepperoni.SetActive(value: false);
		sauce.SetActive(value: false);
		tomato.SetActive(value: false);
		woodStorage.GetComponent<BoxCollider>().enabled = false;
		casseroleDay1.SetActive(value: false);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.transform.parent = casseroleParentInsideFridge;
		casserole.transform.localPosition = Vector3.zero;
		casserole.transform.localEulerAngles = Vector3.zero;
		casserole.HalfEaten();
		casserole.isCold = true;
		if (casserole.GetComponent<Rigidbody>() != null)
		{
			casserole.GetComponent<Rigidbody>().isKinematic = true;
		}
		casserole.gameObject.SetActive(value: true);
		GameManager.instance.firstPersonController.crouchHeight = 1.5f;
		GameManager.instance.firstPersonController.crouchingCenter.y = 0.15f;
		woodStorage.GetComponent<BoxCollider>().enabled = true;
		canPickUpWood = true;
		array2 = seq6Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		lightSeq5.SetActive(value: false);
		seq5CultistGoneTrigger.SetActive(value: false);
		seq5CultistDisableTrigger.SetActive(value: false);
		PlayerPrefs.SetInt("LostHiker", 1);
		whistlingAS.Stop();
		seq5PainoAS.Stop();
		ambLoopAS.Stop();
		harpAS.Stop();
		scaryViolinAS.Stop();
		hauntingAS.Stop();
		glitchBeforeQuitAS.Stop();
		knifeStabAS.Stop();
		guyScreamAS.Stop();
		lowDeepAS.Stop();
		heartBeatAS.Stop();
		radio.StopAtStart();
		skullParent.SetActive(value: false);
		GameManager.instance.ambienceAudioSource.Play();
		GameManager.instance.ambienceSeq5AudioSource.Stop();
		gas.ClearPS();
		GameManager.instance.uIManager.computerManager.ResetComputer();
		ResetObjects();
		GameManager.instance.itemPickUp.BinoInHand();
		FloodLightsBackOn();
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
		seqPeed = false;
		woodInStove = false;
		fireStove.Stop(withChildren: true);
		fireAS.Stop();
		fireLight.SetActive(value: false);
		fireLit = false;
		gasOnWood = false;
		stoveDoor.transform.DOLocalRotate(new Vector3(-90f, 0f, 0f), 0.5f);
		woodCheck.enabled = false;
		isStoveOpen = false;
		RenderSettings.fogColor = defaultFogColor;
		RenderSettings.fogDensity = defaultFogDensity;
		RenderSettings.skybox = defaultSkybox;
		seq6DownstairsBlocker.SetActive(value: true);
		canGetUpFromChair = true;
	}

	public void Seq7Start()
	{
		seq = Seq.Seq7;
		seq7Temp = Random.Range(54f, 59f);
		seq7Temp *= 10f;
		seq7Temp = (int)seq7Temp;
		seq7Temp /= 10f;
		seq7Wind = Random.Range(21, 28);
		SetTemperatureAtStart(seq7Temp);
		state = State.OnChair;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].OpenAtStart();
		}
		osborneFireFinder.tag = "Untagged";
		isLocked = false;
		isLightOn = true;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		middleLight.SetActive(value: true);
		tubeLight.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		windTowerAS.volume = windInsideVolume;
		lightSwitchBox.DisableKeyword("_EMISSION");
		lamp.SetActive(value: true);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 3.23f);
		radioScreenMaterial.EnableKeyword("_EMISSION");
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOnY, 0f), 0.3f);
		otherTower.material = otherTowerOn;
		tubeLightMaterial.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar7PM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.objectsParent.SetActive(value: false);
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		woodStorage.GetComponent<BoxCollider>().enabled = false;
		casseroleDay1.SetActive(value: true);
		woodStorage.GetComponent<BoxCollider>().enabled = true;
		canPickUpWood = true;
		rainPrefab.SetActive(value: true);
		RenderSettings.fogColor = seq7FogColor;
		RenderSettings.fogDensity = 0.01f;
		RenderSettings.skybox = seq7SkyBox;
		rainEffect.enabled = true;
		clockArmHour.localEulerAngles = new Vector3(-4.899994f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(162.9f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		GameManager.instance.playerFP.transform.position = seq7PlayerPosition.position;
		GameManager.instance.playerFP.transform.localEulerAngles = new Vector3(0f, 180f, 0f);
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.watchTowerManager.playerOnComputer.SetActive(value: true);
		Seq7DrenchedSubTrigger.SetActive(value: true);
		woodpileLater.SetActive(value: true);
		fridgeRunningAS.Stop();
		windAS.clip = seq7WindAudioClip;
		windInsideVolume = 0.2f;
		windOutsideVolume = 1f;
		wind.WindSpeed = 120f;
		wind.Turbulence = 1f;
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		PlayerPrefs.SetInt("Abandoned", 1);
		radio.StopAtStart();
		array2 = seq6Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		computer.GetComponent<BoxCollider>().enabled = false;
		gas.ClearPS();
		GameManager.instance.uIManager.computerManager.ResetComputer();
		ResetObjects();
		FloodLightsBackOn();
		suppliesBox.SetActive(value: false);
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
		cheese.SetActive(value: false);
		pasta.SetActive(value: false);
		pepperoni.SetActive(value: false);
		sauce.SetActive(value: false);
		tomato.SetActive(value: false);
		seqPeed = false;
		woodInStove = true;
		canGetUpFromChair = false;
		GameManager.instance.uIManager.controlsText.text = "";
	}

	public void Seq8Start()
	{
		seq8Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq8Temp *= 10f;
		seq8Temp = (int)seq8Temp;
		seq8Temp /= 10f;
		seq8Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq8Temp);
		state = State.InBed;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		osborneFireFinder.tag = "Untagged";
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		windInsideVolume = 0.1f;
		windOutsideVolume = 0.25f;
		windTowerAS.volume = windInsideVolume;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: false);
		playerInBed.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		playerInBed.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCam.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		TurnOffRadioLight();
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		woodpileLater.SetActive(value: true);
		lampMaterial2.SetFloat("_Brightness", 0f);
		middleLight.SetActive(value: false);
		wind.WindSpeed = 20f;
		wind.Turbulence = 1f;
		seq8TriggerTurnOffConnorLight.SetActive(value: true);
		colliderDownstairs.SetActive(value: true);
		cultCamp.SetActive(value: true);
		if (PlayerPrefs.GetInt("CamperDead", 0) == 1)
		{
			deadGuy.SetActive(value: true);
		}
		seq8PictureMode.gameObject.SetActive(value: true);
		GameManager.instance.ambienceAudioSource.Stop();
		GameManager.instance.ambienceSeq8AudioSource.Play();
		seq8TriggerMount.SetActive(value: true);
		array2 = seq8Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		rainPrefab.SetActive(value: false);
		rainEffect.enabled = false;
		RenderSettings.fogColor = defaultFogColor;
		RenderSettings.fogDensity = defaultFogDensity;
		RenderSettings.skybox = defaultSkybox;
		GameManager.instance.playerFP.transform.position = TestingWatchTower.instance.playerBed.transform.position;
		GameManager.instance.uIManager.computerManager.defaultScreen.SetActive(value: false);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: false);
		lightSeq5.SetActive(value: true);
		computer.GetComponent<BoxCollider>().enabled = true;
		gas.ClearPS();
		GameManager.instance.uIManager.computerManager.ResetComputer();
		ResetObjects();
		FloodLightsBackOn();
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
		cheese.SetActive(value: false);
		pasta.SetActive(value: false);
		pepperoni.SetActive(value: false);
		sauce.SetActive(value: false);
		tomato.SetActive(value: false);
		seqPeed = false;
		woodInStove = true;
		canGetUpFromChair = true;
	}

	public void SeqAllUpdate()
	{
		if (state == State.OutsideDownstairs)
		{
			if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition)
			{
				if (hitInfo.collider.gameObject == generator && hitInfo.distance < 1.8f && !isGeneratorOn)
				{
					if (seq == Seq.Seq1)
					{
						StartCoroutine(GameManager.instance.uIManager.FadeStartGenerator());
						generator.tag = "Untagged";
					}
					else if (seq == Seq.Seq7)
					{
						if (GameManager.instance.itemPickUp.inHandGas)
						{
							seq7CanPee = true;
							peeStairsTrigger.SetActive(value: true);
							peeStairsBlock.SetActive(value: true);
							StartCoroutine(GameManager.instance.uIManager.FadeStartGenerator());
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7NeededGas"), 5f);
						}
					}
				}
				else if (hitInfo.collider.gameObject == lightSwitchShedCollider)
				{
					if (!isGeneratorOn)
					{
						return;
					}
					if (!isShedLightOn)
					{
						shedLight.SetActive(value: true);
						shedLightMaterial.EnableKeyword("_EMISSION");
						lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, -41.087f, 0f), 0.3f);
						isShedLightOn = true;
					}
					else
					{
						shedLight.SetActive(value: false);
						shedLightMaterial.DisableKeyword("_EMISSION");
						lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
						isShedLightOn = false;
					}
					switchShedAS.Play();
				}
				else if (hitInfo.distance < 2f && hitInfo.collider.gameObject == seq7peeTrigger.gameObject)
				{
					if (!portaPotty.playerHiddenInside)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "DoorWasOpen"));
						return;
					}
					if (seq != Seq.Seq7 && !seqPeed)
					{
						seqPeed = true;
						seq7peeTrigger.StartPee();
					}
					else if (seq != Seq.Seq7 && seqPeed)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "IWasDoneWithIt"));
					}
				}
				else if (hitInfo.collider.gameObject == woodStorage && canPickUpWood && hitInfo.distance < 1.8f)
				{
					if (seq == Seq.Seq6)
					{
						if (!seq6FoodEaten)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6Hungry"), 5f);
							return;
						}
						if (!seq6ReportDone)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6Report"), 5f);
							return;
						}
						if (!seq6BadGuyAppeared)
						{
							if (!GameManager.instance.itemPickUp.inHand)
							{
								GameManager.instance.itemPickUp.WoodInHand();
							}
							seq6BadGuyAppeared = true;
							badGuySeq6.gameObject.SetActive(value: true);
							shackEntranceBlock.SetActive(value: true);
							return;
						}
						if (!GameManager.instance.itemPickUp.inHand)
						{
							GameManager.instance.itemPickUp.WoodInHand();
						}
					}
					else if (seq == Seq.Seq4)
					{
						if (!GameManager.instance.itemPickUp.inHand)
						{
							GameManager.instance.itemPickUp.WoodInHand();
							if (!seq4WhistleStopped)
							{
								seq4WhistleStopped = true;
								StartCoroutine(Seq4StopWhistlePlayFootsteps());
							}
						}
					}
					else if (!GameManager.instance.itemPickUp.inHand)
					{
						GameManager.instance.itemPickUp.WoodInHand();
					}
				}
			}
		}
		else if (state == State.OutsideUpstairs)
		{
			if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo2, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition)
			{
				if (hitInfo2.collider.gameObject == door && hitInfo2.distance < 1.8f)
				{
					if (isLocked)
					{
						keyAS.Play();
						GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
						GameManager.instance.uIManager.objectsParent.SetActive(value: false);
						isLocked = false;
					}
					else if (isDoorOpen)
					{
						CloseDoor();
					}
					else
					{
						OpenDoor();
					}
				}
				else if (hitInfo2.collider.gameObject == skullParent && hitInfo2.distance < 1.8f && seq == Seq.Seq5)
				{
					if (!seq5SubsSkullsDone)
					{
						seq5SubsSkullsDone = true;
						StartCoroutine(TriggerSeq5SkullSubs());
					}
				}
				else
				{
					TowerSunBlind[] array = towerSunBlinds;
					foreach (TowerSunBlind towerSunBlind in array)
					{
						if (hitInfo2.collider.gameObject == towerSunBlind.gameObject && hitInfo2.distance < 1.8f)
						{
							if (!towerSunBlind.isOpen)
							{
								towerSunBlind.Open();
							}
							else
							{
								towerSunBlind.Close();
							}
						}
					}
				}
				if (hitInfo2.distance < 2f && hitInfo2.collider.gameObject == peeTri.gameObject && !peeTri.isPeeing && inPeeMode)
				{
					if (!peed)
					{
						peeTri.StartPeeTower();
					}
					else if (peed)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "IWasDoneWithIt"));
					}
				}
			}
			if (!inPeeMode && inPeeTrigger && GameManager.instance.inputHandler.spaceInput && !peed && !GameManager.instance.uIManager.inTransition)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToPee());
			}
			else if (inPeeMode && GameManager.instance.inputHandler.spaceInput && peeTri.isPeeDone && !GameManager.instance.uIManager.inTransition)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToFPSFromPee());
			}
		}
		else if (state == State.Inside)
		{
			Ray ray = Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition);
			if (Physics.Raycast(ray, out var hitInfo3, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition)
			{
				if ((hitInfo3.collider.gameObject == table || hitInfo3.collider.gameObject == chair || hitInfo3.collider.gameObject == radioCollider) && hitInfo3.distance < 1.8f && !seq8TriggerJumpScare)
				{
					if (seq != Seq.Seq6)
					{
						StartCoroutine(GameManager.instance.uIManager.FadeToComputer());
						table.tag = "Untagged";
						state = State.OnChair;
					}
					else if (isDoorOpen)
					{
						if (Random.value > 0.5f)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NotComfortableOpenDoor"), 5f);
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ParanoiaCloseDoor"), 5f);
						}
					}
					else
					{
						StartCoroutine(GameManager.instance.uIManager.FadeToComputer());
						table.tag = "Untagged";
						state = State.OnChair;
					}
				}
				else if (hitInfo3.collider.gameObject == computer && hitInfo3.distance < 1.8f && !GameManager.instance.uIManager.inTransition)
				{
					if (!isGeneratorOn)
					{
						if (seq == Seq.Seq7 && seq7PowerOut)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						}
						return;
					}
					if (seq != Seq.Seq6)
					{
						StartCoroutine(GameManager.instance.uIManager.FadeDirectlyToComputerUI());
						table.tag = "Untagged";
						state = State.InComputer;
					}
					else if (isDoorOpen)
					{
						if (Random.value > 0.5f)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NotComfortableOpenDoor"), 5f);
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ParanoiaCloseDoor"), 5f);
						}
					}
					else
					{
						StartCoroutine(GameManager.instance.uIManager.FadeDirectlyToComputerUI());
						table.tag = "Untagged";
						state = State.InComputer;
					}
				}
				else if (hitInfo3.collider.gameObject == door && hitInfo3.distance < 1.8f)
				{
					if (seq == Seq.Seq8 && !seq8ConnorConvo1Done)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ConnorOnRadio"), 5f);
						return;
					}
					if (isDoorOpen)
					{
						CloseDoor();
					}
					else
					{
						OpenDoor();
					}
				}
				else if (hitInfo3.collider.gameObject == microwaveDoor && hitInfo3.distance < 1.8f)
				{
					if (!isGeneratorOn)
					{
						if (seq == Seq.Seq7 && seq7PowerOut)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						}
						return;
					}
					if (seq == Seq.Seq6 && seq6MicrowaveOn)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6FoodHeating"));
						return;
					}
					if (!microwaveDoorOpen)
					{
						OpenMicrowave();
					}
					else
					{
						CloseMicrowave();
					}
				}
				else if (hitInfo3.collider.gameObject == fridgeDoor && hitInfo3.distance < 1.8f && GameManager.instance.inputHandler.mouseInteraction)
				{
					if (!isGeneratorOn)
					{
						if (seq == Seq.Seq7 && seq7PowerOut)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						}
						return;
					}
					if (!fridgeDoorOpen)
					{
						if (openingFridgeFirstTime)
						{
							openingFridgeFirstTime = false;
							GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Crouch");
						}
						OpenFridge();
					}
					else
					{
						GameManager.instance.uIManager.controlsText.text = "";
						CloseFridge();
					}
					GameManager.instance.inputHandler.mouseInteraction = false;
				}
				else if (hitInfo3.collider.gameObject == ovenDoor && hitInfo3.distance < 1.8f)
				{
					if (!isGeneratorOn)
					{
						if (seq == Seq.Seq7 && seq7PowerOut)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						}
						return;
					}
					if (!ovenDoorOpen)
					{
						OpenOven();
					}
					else
					{
						CloseOven();
					}
				}
				else if (hitInfo3.collider.gameObject == lightSwitchCollider && hitInfo3.distance < 1.8f)
				{
					if (seq7PowerOut && seq == Seq.Seq7)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						return;
					}
					switchAS.Play();
					if (!isGeneratorOn)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						return;
					}
					if (isLightOn)
					{
						middleLight.SetActive(value: false);
						tubeLight.SetActive(value: false);
						lightSwitch.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
						tubeLightMaterial.DisableKeyword("_EMISSION");
						lightSwitchBox.EnableKeyword("_EMISSION");
						lampMaterial2.SetFloat("_Brightness", 0f);
					}
					else if (seq == Seq.Seq1 || seq == Seq.Seq3 || seq == Seq.Seq4 || seq == Seq.Seq6 || seq == Seq.Seq7)
					{
						middleLight.SetActive(value: true);
						tubeLight.SetActive(value: true);
						lightSwitch.transform.DOLocalRotate(new Vector3(0f, -41.087f, 0f), 0.3f);
						tubeLightMaterial.EnableKeyword("_EMISSION");
						lightSwitchBox.DisableKeyword("_EMISSION");
						lampMaterial2.SetFloat("_Brightness", 3.23f);
					}
					else
					{
						middleLight.SetActive(value: true);
						middleLight.GetComponent<Light>().intensity = lightIntensity;
						lightSwitch.transform.DOLocalRotate(new Vector3(0f, -41.087f, 0f), 0.3f);
						lightSwitchBox.DisableKeyword("_EMISSION");
						lampMaterial2.SetFloat("_Brightness", 3.23f);
					}
					isLightOn = !isLightOn;
				}
				else if (hitInfo3.collider.gameObject == stoveDoor && hitInfo3.distance < 1.8f)
				{
					if (toTriggerStoveConvo && seq == Seq.Seq1 && !stoveConvoDone)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NoFirewood"));
						toTriggerStoveConvo = false;
						stoveConvoDone = true;
						repeatStoveConvo = false;
						StartCoroutine(GameManager.instance.watchTowerManager.TriggerStoveConvo());
						subTriggerConnorOnRadio.SetActive(value: true);
					}
					if (!isStoveOpen)
					{
						stoveDoor.transform.DOLocalRotate(new Vector3(-90f, 100f, 0f), 0.5f);
						if (GameManager.instance.itemPickUp.inHandWood)
						{
							woodCheck.enabled = true;
						}
					}
					else
					{
						stoveDoor.transform.DOLocalRotate(new Vector3(-90f, 0f, 0f), 0.5f);
						woodCheck.enabled = false;
					}
					isStoveOpen = !isStoveOpen;
					stoveAS.Play();
				}
				else if (hitInfo3.collider.gameObject == woodCheck.gameObject && hitInfo3.distance < 1.8f && isStoveOpen && !woodInStove && GameManager.instance.itemPickUp.inHandWood)
				{
					woodInStove = true;
					GameManager.instance.itemPickUp.WoodToStove();
				}
				else if (hitInfo3.collider.gameObject == bed && hitInfo3.distance < 1.8f && !GameManager.instance.uIManager.inTransition)
				{
					if (seq == Seq.Seq1)
					{
						bool flag = AllBlindsClosed();
						if (!reportDone)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ReportTonight"));
						}
						else if (!fireLit)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GettingCold"));
						}
						else if (!flag)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseBoards"));
						}
						else if (isDoorOpen)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseDoor"));
						}
						else if (reportDone && fireLit && !isDoorOpen && flag)
						{
							StartCoroutine(GameManager.instance.uIManager.FadeToSleep(2));
						}
					}
					else if (seq == Seq.Seq2)
					{
						if (!peed)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "StillPee"));
						}
						else if (isDoorOpen)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseDoor"));
						}
						else
						{
							StartCoroutine(GameManager.instance.uIManager.FadeToSleep(3));
						}
					}
					else if (seq == Seq.Seq4)
					{
						if (GameManager.instance.itemPickUp.inHandCasserole)
						{
							StartCoroutine(GameManager.instance.uIManager.FadeFromFpsToEatingInBed());
							return;
						}
						bool flag2 = AllBlindsClosed();
						if (!seq4ConvoDone)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4Connor"));
						}
						else if (!seq4FoodEaten)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4Hungry"));
						}
						else if (!seq4FireLit)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4LightFire"));
						}
						else if (!seq4ReportDone)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4Report"));
						}
						else if (!flag2)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseBoards"));
						}
						else if (isDoorOpen)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseDoor"));
						}
						else if (seq4ConvoDone && seq4FoodEaten && seq4FireLit && seq4ReportDone && !isDoorOpen && flag2)
						{
							StartCoroutine(GameManager.instance.uIManager.FadeToSleep(5));
						}
					}
					else if (seq == Seq.Seq5)
					{
						if (seq5CultistGone)
						{
							if (!seq5SkullSeen)
							{
								if (Random.value > 0.5f)
								{
									GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "BeingWatched"));
								}
								else
								{
									GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "PresenceOutside"));
								}
							}
							else if (!seq5ConvoDone)
							{
								GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq5Connor"));
							}
							else if (isDoorOpen)
							{
								GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseDoor"));
							}
							else
							{
								StartCoroutine(GameManager.instance.uIManager.FadeToSleep(6));
							}
						}
					}
					else if (seq == Seq.Seq6)
					{
						if (GameManager.instance.itemPickUp.inHandCasserole)
						{
							casserole.StopPS();
							StartCoroutine(GameManager.instance.uIManager.FadeFromFpsToEatingInBed());
							return;
						}
						if (!seq6FoodEaten)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4Hungry"));
						}
						else if (!seq6ReportDone)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4Report"));
						}
						else if (!seq6FireLit)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq4LightFire"));
						}
						else if (isDoorOpen)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CloseDoor"));
						}
						else if (!seq6ConnorConvoDone)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6ConnnorOnLine"));
						}
						else if (seq6BillyOpened && seq6FoodEaten && seq6ReportDone && !isDoorOpen)
						{
							StartCoroutine(GameManager.instance.uIManager.FadeToSleep(7));
						}
					}
					else if (seq == Seq.Seq8)
					{
						if (!seq8FlashWentOff)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq8CheckCamp"));
						}
						else if (!seq8TriggerJumpScare)
						{
							GameManager.instance.uIManager.controlsText.text = "";
							StartCoroutine(GameManager.instance.uIManager.FadeFromFpsToUnderBed());
						}
					}
				}
				else if (hitInfo3.collider.gameObject == thermometerCollider && hitInfo3.distance < 1.8f)
				{
					if (seq == Seq.Seq1)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckTemp") + " " + seq1Temp + "°F");
					}
					else if (seq == Seq.Seq2)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckTemp") + " " + seq2Temp + "°F");
					}
					else if (seq == Seq.Seq3)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckTemp") + " " + seq3Temp + "°F");
					}
					else if (seq == Seq.Seq4)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckTemp") + " " + seq4Temp + "°F");
					}
					else if (seq == Seq.Seq5)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckTemp") + " " + seq5Temp + "°F");
					}
					else if (seq == Seq.Seq6)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckTemp") + " " + seq6Temp + "°F");
					}
				}
				else if (hitInfo3.collider.gameObject == radio.gameObject && hitInfo3.distance < 1.8f)
				{
					if (!isGeneratorOn)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						return;
					}
					if (radio.isStopped)
					{
						radio.Play();
					}
					else
					{
						radio.Stop();
					}
				}
				else if (hitInfo3.collider.gameObject == osborneFireFinder.gameObject && hitInfo3.distance < 1.8f && seq == Seq.Seq1)
				{
					StartCoroutine(OsborneSubs());
				}
			}
			if (seq == Seq.Seq1 || seq == Seq.Seq2 || seq == Seq.Seq3 || seq == Seq.Seq4)
			{
				if (Physics.Raycast(ray, out hitInfo3, 20f, layerMask) && !GameManager.instance.uIManager.inTransition)
				{
					if (hitInfo3.collider.gameObject == bed && hitInfo3.distance < 1.8f && !GameManager.instance.uIManager.inTransition)
					{
						pointingAtBed = true;
						GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Sleep");
					}
					else if (pointingAtBed)
					{
						pointingAtBed = false;
						GameManager.instance.uIManager.controlsText.text = "";
					}
				}
			}
			else if (Physics.Raycast(ray, out hitInfo3, 20f, layerMask) && !GameManager.instance.uIManager.inTransition)
			{
				if (hitInfo3.collider.gameObject == bed && hitInfo3.distance < 1.8f && !GameManager.instance.uIManager.inTransition)
				{
					pointingAtBed = true;
					GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "SleepHide");
					if (GameManager.instance.inputHandler.mouseRightClickDown)
					{
						GameManager.instance.uIManager.inTransition = true;
						GameManager.instance.uIManager.controlsText.text = "";
						StartCoroutine(GameManager.instance.uIManager.FadeFromFpsToUnderBed());
					}
				}
				else if (pointingAtBed)
				{
					pointingAtBed = false;
					GameManager.instance.uIManager.controlsText.text = "";
				}
			}
		}
		else if (state == State.OnChair)
		{
			if (GameManager.instance.isConversing)
			{
				return;
			}
			if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo4, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition)
			{
				if (hitInfo4.collider.gameObject == computer && hitInfo4.distance < 1.8f)
				{
					if (!isGeneratorOn)
					{
						if (seq == Seq.Seq7 && seq7PowerOut)
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						}
						else
						{
							GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						}
					}
					else
					{
						GameManager.instance.uIManager.controlsText.text = "";
						StartCoroutine(GameManager.instance.uIManager.FadeToComputerUI());
						state = State.InComputer;
					}
					return;
				}
				if (hitInfo4.collider.gameObject == radioCollider && hitInfo4.distance < 1.8f && !GameManager.instance.isConversing)
				{
					if (seq == Seq.Seq7 && seq7PowerOut)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7PowerOut"));
						return;
					}
					if (!isGeneratorOn)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GeneratorOn"));
						return;
					}
					state = State.OnRadio;
					StartRadio();
					return;
				}
			}
			if (GameManager.instance.inputHandler.spaceInput && !GameManager.instance.uIManager.inTransition && canGetUpFromChair)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToFPSTower());
				state = State.Inside;
				GameManager.instance.uIManager.controlsText.text = "";
				table.tag = "Clickable";
			}
		}
		else if (state == State.InComputer)
		{
			if (Input.GetKeyDown(KeyCode.Escape) && !GameManager.instance.uIManager.inTransition && GameManager.instance.uIManager.computerManager.zombieFocused && !GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				Debug.Log("Exit focus");
				GameManager.instance.uIManager.computerManager.ShowCursor();
				GameManager.instance.uIManager.computerManager.zombieFocused = false;
				Cursor.visible = false;
				Cursor.lockState = CursorLockMode.Confined;
			}
			else if (Input.GetKeyDown(KeyCode.Escape) && !GameManager.instance.uIManager.inTransition && GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				Debug.Log("Exit fullscreen");
				MinigameManager.instance.ExitFullScreen();
				GameManager.instance.uIManager.computerManager.zombieFullScreen = false;
			}
			else if (Input.GetKeyDown(KeyCode.Escape) && GameManager.instance.uIManager.computerManager.canGetup && !GameManager.instance.uIManager.inTransition && !GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				Debug.Log("Exit COmputer");
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
				StartCoroutine(GameManager.instance.uIManager.FadeToComputer());
				state = State.OnChair;
				GameManager.instance.volume.enabled = true;
			}
			if (Input.anyKeyDown && !Input.GetKeyDown(KeyCode.Mouse0) && !Input.GetKeyDown(KeyCode.Mouse1))
			{
				keyboardAS.PlayOneShot(keyboardSounds[Random.Range(0, keyboardSounds.Length)]);
			}
		}
		else if (state == State.OnRadio)
		{
			sittingCam.fieldOfView = Mathf.Lerp(sittingCam.fieldOfView, 40f, Time.deltaTime * lerpSpeed);
			Vector3 forward = radioLookAt.transform.position - sittingCam.transform.parent.position;
			sittingCam.transform.parent.rotation = Quaternion.Lerp(sittingCam.transform.parent.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
		}
		else if (state == State.OnRadioStanding)
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, 40f, Time.deltaTime * lerpSpeed);
			Vector3 forward2 = radioLookAtStanding.transform.position - GameManager.instance.fpCamera.transform.position;
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward2), Time.deltaTime * lerpSpeed);
		}
		else if (state == State.OnRadioBed)
		{
			bedCam.fieldOfView = Mathf.Lerp(bedCam.fieldOfView, 40f, Time.deltaTime * 1f);
			Vector3 forward3 = radioLookAtBed.transform.position - bedCam.transform.parent.position;
			bedCam.transform.parent.rotation = Quaternion.Lerp(bedCam.transform.parent.rotation, Quaternion.LookRotation(forward3), Time.deltaTime * 1f);
		}
		else if (state == State.InBed && !GameManager.instance.uIManager.inTransition)
		{
			if (GameManager.instance.inputHandler.spaceInput && !GameManager.instance.isConversing)
			{
				if (seq == Seq.Seq2 || seq == Seq.Seq8)
				{
					GameManager.instance.uIManager.controlsText.text = "";
					StartCoroutine(GameManager.instance.uIManager.FadeToFPSFromBed());
				}
				else if (seq == Seq.Seq5)
				{
					if (seq5CanGetOutOfBed)
					{
						GameManager.instance.uIManager.controlsText.text = "";
						StartCoroutine(GameManager.instance.uIManager.FadeToFPSFromBed());
					}
				}
				else if (!casserole.isEating)
				{
					GameManager.instance.uIManager.controlsText.text = "";
					StartCoroutine(GameManager.instance.uIManager.FadeToFPSFromBedEating());
				}
			}
		}
		else if (state == State.Talking)
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, 40f, Time.deltaTime * lerpSpeed);
			Vector3 forward4 = parkRanger.lookHere.transform.position - GameManager.instance.fpCamera.transform.position;
			if (seq6TalkingToBilly)
			{
				forward4 = parkRanger.lookHere.transform.position - GameManager.instance.fpCamera.transform.position;
			}
			else if (seq6TalkingToBadGuy)
			{
				forward4 = badGuySeq6.lookHere.transform.position - GameManager.instance.fpCamera.transform.position;
			}
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward4), Time.deltaTime * lerpSpeed);
		}
		else if (state == State.UnderBed && !GameManager.instance.uIManager.inTransition && !seq8SeenUnderBed)
		{
			if (GameManager.instance.inputHandler.spaceInput)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToFPSFromUnderBed());
			}
			if (micProcess.shouted)
			{
				MonoBehaviour.print("Player shouted under the bed");
			}
		}
		if (isRadioBlinking)
		{
			blinkingTimer += Time.deltaTime;
			if (blinkingTimer > 1f)
			{
				blinkingTimer = 0f;
				blink1once = true;
				blink2once = true;
				blink3once = true;
				blink4once = true;
				radioBeepAS.Play();
			}
			if (blinkingTimer > 0.09f && blink1once)
			{
				blink1once = false;
				TurnOnRadioLight();
			}
			else if (blinkingTimer > 0.15f && blink2once)
			{
				TurnOffRadioLight();
				blink2once = false;
			}
			else if (blinkingTimer > 0.21f && blink3once)
			{
				TurnOnRadioLight();
				blink3once = false;
			}
			else if (blinkingTimer > 0.28f && blink4once)
			{
				TurnOffRadioLight();
				blink4once = false;
			}
		}
	}

	public void Seq3Update()
	{
		if (seq3CanGetOff && Input.GetKeyDown(KeyCode.Space))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToFPSCoffee());
			seq3CanGetOff = false;
			GameManager.instance.watchTowerManager.mug.enabled = false;
		}
	}

	public void Seq4Update()
	{
		RaycastHit hitInfo2;
		if (state == State.Inside)
		{
			if (!Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) || !GameManager.instance.inputHandler.mouseLeftClickDown || GameManager.instance.uIManager.inTransition)
			{
				return;
			}
			Debug.Log(hitInfo.collider.gameObject.name);
			if (hitInfo.collider.gameObject == casserole.gameObject && hitInfo.distance < 1.8f)
			{
				if (casserole.allIngredientsIn)
				{
					return;
				}
				if (!GameManager.instance.itemPickUp.inHand && !casserole.casseroleEmpty)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "MissingIngredient1"), 5f);
				}
				if (!seq4ConvoDone && (GameManager.instance.itemPickUp.inHandCheese || GameManager.instance.itemPickUp.inHandTomato || GameManager.instance.itemPickUp.inHandSauce || GameManager.instance.itemPickUp.inHandPasta || GameManager.instance.itemPickUp.inHandPepperoni || GameManager.instance.itemPickUp.inHandFridgeFood))
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HungryButReport"), 5f);
					return;
				}
				if (GameManager.instance.itemPickUp.inHandCheese)
				{
					GameManager.instance.itemPickUp.inHand = false;
					GameManager.instance.itemPickUp.inHandCount--;
					GameManager.instance.itemPickUp.currentItem.transform.parent = null;
					GameManager.instance.itemPickUp.currentItem.gameObject.SetActive(value: false);
					GameManager.instance.itemPickUp.inHandCheese = false;
					casserole.pointLight.SetActive(value: true);
					casserole.SetCheese();
					GameManager.instance.uIManager.controlsText.text = "";
				}
				else if (GameManager.instance.itemPickUp.inHandTomato)
				{
					GameManager.instance.itemPickUp.inHand = false;
					GameManager.instance.itemPickUp.inHandCount--;
					GameManager.instance.itemPickUp.currentItem.transform.parent = null;
					GameManager.instance.itemPickUp.currentItem.gameObject.SetActive(value: false);
					GameManager.instance.itemPickUp.inHandTomato = false;
					casserole.pointLight.SetActive(value: true);
					casserole.SetTomato();
					GameManager.instance.uIManager.controlsText.text = "";
				}
				else if (GameManager.instance.itemPickUp.inHandSauce)
				{
					GameManager.instance.itemPickUp.inHand = false;
					GameManager.instance.itemPickUp.inHandCount--;
					GameManager.instance.itemPickUp.currentItem.transform.parent = null;
					GameManager.instance.itemPickUp.currentItem.gameObject.SetActive(value: false);
					GameManager.instance.itemPickUp.inHandSauce = false;
					casserole.pointLight.SetActive(value: true);
					casserole.SetSauce();
					GameManager.instance.uIManager.controlsText.text = "";
				}
				else if (GameManager.instance.itemPickUp.inHandPasta)
				{
					GameManager.instance.itemPickUp.inHand = false;
					GameManager.instance.itemPickUp.inHandCount--;
					GameManager.instance.itemPickUp.currentItem.transform.parent = null;
					GameManager.instance.itemPickUp.currentItem.gameObject.SetActive(value: false);
					GameManager.instance.itemPickUp.inHandPasta = false;
					casserole.pointLight.SetActive(value: true);
					casserole.SetPasta();
					GameManager.instance.uIManager.controlsText.text = "";
				}
				else if (GameManager.instance.itemPickUp.inHandPepperoni)
				{
					GameManager.instance.itemPickUp.inHand = false;
					GameManager.instance.itemPickUp.inHandCount--;
					GameManager.instance.itemPickUp.currentItem.transform.parent = null;
					GameManager.instance.itemPickUp.currentItem.gameObject.SetActive(value: false);
					GameManager.instance.itemPickUp.inHandPepperoni = false;
					casserole.pointLight.SetActive(value: true);
					casserole.SetPepperoni();
					GameManager.instance.uIManager.controlsText.text = "";
				}
				else if (GameManager.instance.itemPickUp.inHandFridgeFood && GameManager.instance.itemPickUp.inHand)
				{
					if (Random.value > 0.5f)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WrongIngredient1"), 5f);
					}
					else
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WrongIngredient2"), 5f);
					}
				}
				if (!GameManager.instance.itemPickUp.inHand && casserole.casseroleEmpty)
				{
					StartCoroutine(CasseroleFirstSub());
				}
			}
			else if (hitInfo.collider.gameObject == stoveInsideCollider && GameManager.instance.itemPickUp.inHandCasserole && ovenDoorOpen && hitInfo.distance < 1.8f)
			{
				casserole.isPickable = false;
				casserole.transform.parent = null;
				casserole.transform.position = insideStovePosition.transform.position;
				casserole.transform.rotation = insideStovePosition.transform.rotation;
				casseroleInsideStoveAS.Play();
				seq4CasseroleInsideStove = true;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.itemPickUp.inHandCount--;
				GameManager.instance.itemPickUp.inHandCasserole = false;
				casseroleColliderInsideFridge.enabled = false;
			}
			else if (hitInfo.collider.gameObject == casseroleColliderInsideFridge.gameObject && hitInfo.distance < 1.8f && GameManager.instance.itemPickUp.inHandCasserole && seq4FoodEaten)
			{
				casseroleInsideFridgeAS.Play();
				casserole.transform.parent = casseroleParentInsideFridge;
				casserole.transform.localPosition = Vector3.zero;
				casserole.transform.localEulerAngles = Vector3.zero;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.itemPickUp.inHandCount--;
				GameManager.instance.itemPickUp.inHandCasserole = false;
				casseroleColliderInsideFridge.enabled = false;
			}
		}
		else if (state == State.InBed && Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out hitInfo2, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition && hitInfo2.collider.gameObject == casserole.gameObject && hitInfo2.distance < 1.8f)
		{
			casserole.Eat();
			if (casserole.finishedInt == 4)
			{
				seq4FoodEaten = true;
			}
		}
	}

	public void Seq5Update()
	{
		Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(cultist.viewPoint.position);
		seq5cultistOnScreen = vector.z > 0f && vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f;
		if (seq5TriggerJumpScareWhenLook && seq5cultistOnScreen && cultist.area != Cultist.Area.A && cultist.area != Cultist.Area.F)
		{
			seq5TriggerJumpScareWhenLook = false;
			if (cultist.state == Cultist.State.Hiding)
			{
				HuntTriggeredNear();
			}
			else if (cultist.state == Cultist.State.Walking)
			{
				HuntTriggeredFar();
				Debug.Log("line 2689");
			}
			else
			{
				HuntTriggered();
				Debug.Log("line 2695");
			}
		}
		if (seq5TriggerJumpScareDownStairs && seq5cultistOnScreen && cultist.area == Cultist.Area.F)
		{
			seq5TriggerJumpScareDownStairs = false;
			HuntTriggered();
			Debug.Log("line 2701");
		}
		if (!seq5HarpPlayed)
		{
			if (bedMovingCamSeq5.xRotation > -50f && bedMovingCamSeq5.yRotation > 10f && bedMovingCamSeq5.yRotation < 50f)
			{
				seq5HarpPlayed = true;
				StartCoroutine(BedGetUp());
			}
			if (cultistFlashlight.activeSelf)
			{
				Vector3 vector2 = playerInBedSeq5Camera.WorldToViewportPoint(cultist.flashLightViewPoint.position);
				if (vector2.z > 0f && vector2.x > 0f && vector2.x < 1f && vector2.y > 0f && vector2.y < 1f)
				{
					cultistFlashlightOffAS.Play();
					cultistFlashlight.SetActive(value: false);
				}
			}
		}
		if (!seq5JumpscareHaunting || seq5WaitForFarScare)
		{
			return;
		}
		cultist.FollowPlayer();
		if (Vector3.Distance(cultist.transform.position, GameManager.instance.playerFP.transform.position) < 1.5f)
		{
			seq5JumpscareHaunting = false;
			cultist.navMeshAgent.enabled = false;
			StartCoroutine(PerformJumpscareAtRun());
			if (seq5FarJumpscare)
			{
				StartCoroutine(FadeAudioSource.StartFade(hauntingAS, 2f, 0.01f));
			}
		}
	}

	public void Seq6Update()
	{
		if (seq6CanGetOff && Input.GetKeyDown(KeyCode.Space) && seq6BinoCleaned)
		{
			StartCoroutine(GameManager.instance.uIManager.FadeToFPSFromBino());
			seq6CanGetOff = false;
		}
		if (state == State.OutsideDownstairs)
		{
			Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(badGuySeq6.viewPoint.position);
			seq6BadGuyOnScreen = vector.z > 0f && vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f;
			if (seq6BadGuyOnScreen && !seq6BadGuyJumpscareDone && seq6BadGuyAppeared && seq6PlayerInConvoTrigger)
			{
				seq6BadGuyJumpscareDone = true;
				StartCoroutine(BadGuyJumpscare());
			}
		}
		else if (state == State.Inside)
		{
			if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition && hitInfo.collider.gameObject == casseroleColliderInsideMicrowave.gameObject && microwaveDoorOpen && GameManager.instance.itemPickUp.inHandCasserole && casserole.isCold)
			{
				casserole.isPickable = false;
				casserole.transform.parent = casseroleColliderInsideMicrowave.transform;
				casserole.transform.localPosition = Vector3.zero;
				casserole.transform.localEulerAngles = Vector3.zero;
				casseroleInsideMicrowaveAS.Play();
				seq6CasseroleInsideMicrowave = true;
				GameManager.instance.itemPickUp.inHand = false;
				GameManager.instance.itemPickUp.inHandCount--;
				GameManager.instance.itemPickUp.inHandCasserole = false;
				casseroleColliderInsideMicrowave.enabled = false;
			}
		}
		else
		{
			if (state != State.InBed || !Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo2, 20f, layerMask) || !GameManager.instance.inputHandler.mouseLeftClickDown || GameManager.instance.uIManager.inTransition || !(hitInfo2.collider.gameObject == casserole.gameObject) || !(hitInfo2.distance < 1.8f))
			{
				return;
			}
			casserole.Eat();
			if (casserole.finishedInt == 8)
			{
				seq6FoodEaten = true;
				if (seq6ReportDone)
				{
					woodStorage.GetComponent<BoxCollider>().enabled = true;
					canPickUpWood = true;
					seq6DownstairsBlocker.SetActive(value: false);
				}
			}
		}
	}

	public void Seq7Update()
	{
		if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition && hitInfo.distance < 2f && hitInfo.collider.gameObject == seq7peeTrigger.gameObject && !seq7peeTrigger.isPeeing && seq7CanPee)
		{
			if (!portaPotty.playerHiddenInside)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "DoorWasOpen"));
			}
			else if (!seq7Peed)
			{
				seq7Peed = true;
				peeStairsTrigger.SetActive(value: false);
				peeStairsBlock.SetActive(value: false);
				seq7peeTrigger.StartPee();
			}
			else
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "IWasDoneWithIt"));
			}
		}
	}

	public void Seq8Update()
	{
		if (state == State.OutsideUpstairs)
		{
			if (!seq8CultSeen)
			{
				Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(cultViewpoint.position);
				bool flag = vector.z > 0f && vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f;
				if (bino.binocularsActive && GameManager.instance.fpCamera.fieldOfView < 12f && flag)
				{
					seq8CultSeen = true;
					StartCoroutine(Seq8CultSeen());
				}
			}
			if (inMountArea && !mounted && !seq8FlashWentOff && seq8CultSeen && canMount && Input.GetKeyDown(KeyCode.Space))
			{
				Debug.Log("1");
				mounted = true;
				bino.BinoDownForce();
				StartCoroutine(GameManager.instance.uIManager.FadeToMount());
			}
			if (seq8FlashWentOff && mounted && Input.GetKeyDown(KeyCode.Space))
			{
				Debug.Log("2");
				mounted = false;
				StartCoroutine(GameManager.instance.uIManager.FadeBackFromMount());
			}
		}
		if (seq8LookAtCultist)
		{
			Vector3 forward = cultistSeq8.transform.position + (Vector3.up * 0.8f - Vector3.forward * 0.2f) - GameManager.instance.fpCamera.transform.position;
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * 10f);
		}
		if (seq8LookAtCultistDone && !seq8TriggerJumpScare)
		{
			Vector3 vector2 = GameManager.instance.fpCamera.WorldToViewportPoint(cultistSeq8.transform.position + Vector3.up * 1.4f);
			Debug.DrawLine(cultistSeq8.transform.position, cultistSeq8.transform.position + Vector3.up * 1.4f, Color.red);
			bool flag2 = vector2.z > 0f && vector2.x > 0f && vector2.x < 1f && vector2.y > 0f && vector2.y < 1f;
			if ((state == State.OutsideUpstairs || state == State.OutsideDownstairs) && !portaPotty.playerHiddenInside)
			{
				if ((cultistSeq8.area == CultistSeq8.Area.A || cultistSeq8.area == CultistSeq8.Area.B || cultistSeq8.area == CultistSeq8.Area.C || cultistSeq8.area == CultistSeq8.Area.D || cultistSeq8.area == CultistSeq8.Area.E || cultistSeq8.area == CultistSeq8.Area.G || cultistSeq8.area == CultistSeq8.Area.H || cultistSeq8.area == CultistSeq8.Area.I || cultistSeq8.area == CultistSeq8.Area.J || cultistSeq8.area == CultistSeq8.Area.K) && (flag2 || seq8JumpscareChasing) && area == (Seq8Area)cultistSeq8.area)
				{
					Seq8JumpscareInitialize();
				}
				if (cultistSeq8.area == CultistSeq8.Area.E && area == Seq8Area.D && (flag2 || seq8JumpscareChasing))
				{
					Seq8JumpscareInitialize();
				}
				if (cultistSeq8.area == CultistSeq8.Area.F && area == Seq8Area.D)
				{
					Seq8JumpscareInitialize();
				}
				if (cultistSeq8.area == CultistSeq8.Area.D && area == Seq8Area.E)
				{
					Seq8JumpscareInitialize();
				}
				if (cultistSeq8.isGoingToX && area == Seq8Area.D && !seq8JumpscareChaseRealise)
				{
					seq8TriggerCulsistDownstairsSounds.SetActive(value: true);
					seq8JumpscareChaseRealise = true;
					Seq8TriggerChase();
				}
				else if (cultistSeq8.isAtX && area == Seq8Area.C && !seq8JumpscareChaseRealise)
				{
					seq8TriggerCulsistDownstairsSounds.SetActive(value: true);
					seq8JumpscareChaseRealise = true;
					Seq8TriggerChase();
					cultistSeq8.UpdateHeadRig(cultistSeq8.head, 1f, 0.1f);
				}
			}
			else if (state == State.OutsideDownstairs && portaPotty.playerHiddenInside)
			{
				if (portaPotty.micProcess.shouted && cultistSeq8.area == CultistSeq8.Area.J)
				{
					Seq8JumpscareInitialize();
				}
			}
			else if (state == State.Inside)
			{
				if (isDoorOpen && flag2 && cultistSeq8.area == CultistSeq8.Area.D)
				{
					Seq8JumpscareInitialize();
				}
				else if (flag2 && cultistSeq8.area == CultistSeq8.Area.F)
				{
					Seq8JumpscareInitialize();
				}
			}
			else if (state == State.UnderBed)
			{
				if (micProcess.shouted && !seq8SeenUnderBed)
				{
					if (cultistSeq8.area == CultistSeq8.Area.F)
					{
						seq8SeenUnderBed = true;
						Seq8JumpscareInitialize();
						cultistSeq8.LookAtPlayerUnderBed();
					}
					else if (cultistSeq8.area == CultistSeq8.Area.D && isDoorOpen)
					{
						seq8SeenUnderBed = true;
						Seq8JumpscareInitialize();
						cultistSeq8.LookAtPlayerUnderBed();
					}
				}
			}
			else if ((state == State.OnChair || state == State.InComputer) && cultistSeq8.area == CultistSeq8.Area.F)
			{
				GameManager.instance.uIManager.controlsText.text = "";
				table.tag = "Clickable";
				GameManager.instance.volume.enabled = true;
				StartCoroutine(GameManager.instance.uIManager.FadeFromComputerForJumpscare());
				state = State.Inside;
			}
		}
		if (seq8JumpscareHaunting && !seq8WaitForFarScare)
		{
			if (state == State.UnderBed)
			{
				cultistSeq8.FollowPlayerUnderBed();
				if (Vector3.Distance(cultistSeq8.transform.position, underBedJumpscarePostion.position) < 0.05f)
				{
					cultistSeq8.UpdateHeadRig(cultistSeq8.head, 0f, 0.1f);
					seq8JumpscareHaunting = false;
					cultistSeq8.navMeshAgent.enabled = false;
					StartCoroutine(Seq8PerformJumpscareUnderBed());
					if (seq8FarJumpscare)
					{
						StartCoroutine(FadeAudioSource.StartFade(hauntingAS, 2f, 0.01f));
					}
				}
			}
			else
			{
				cultistSeq8.FollowPlayer();
				if (Vector3.Distance(cultistSeq8.transform.position, GameManager.instance.playerFP.transform.position) < 1.5f)
				{
					seq8JumpscareHaunting = false;
					cultistSeq8.navMeshAgent.enabled = false;
					StartCoroutine(Seq8PerformJumpscareAtRun());
					if (seq8FarJumpscare)
					{
						StartCoroutine(FadeAudioSource.StartFade(hauntingAS, 2f, 0.01f));
					}
				}
			}
		}
		if (seq8JumpscareHaunting2)
		{
			cultistCrowdAttacker.FollowPlayer();
			if (Vector3.Distance(cultistCrowdAttacker.transform.position, GameManager.instance.playerFP.transform.position) < 1.5f)
			{
				seq8JumpscareHaunting2 = false;
				cultistCrowdAttacker.navMeshAgent.enabled = false;
				StartCoroutine(Seq8PerformJumpscareAtRunCrowd());
			}
		}
		if (GameManager.instance.isDead && state == State.UnderBed)
		{
			movingCamUnderBed.enabled = false;
			Vector3 forward2 = underBedJumpscareViewPoint.transform.position - movingCamUnderBed.transform.parent.position;
			movingCamUnderBed.transform.parent.rotation = Quaternion.Lerp(movingCamUnderBed.transform.parent.rotation, Quaternion.LookRotation(forward2), Time.deltaTime * 10f);
			movingCamUnderBed.transform.localRotation = Quaternion.Lerp(movingCamUnderBed.transform.localRotation, Quaternion.Euler(-61f, 0f, 0f), Time.deltaTime * 10f);
		}
		_ = seq8JumpscareChasing;
		if (seq8ShiftSubOn && Input.GetKeyDown(KeyCode.LeftShift))
		{
			seq8ShiftSubOn = false;
			GameManager.instance.uIManager.controlsText.text = "";
		}
	}

	private IEnumerator StartMicrowave()
	{
		seq6MicrowaveOn = true;
		microwaveLoopAS.Play();
		microwaveCookingPlane.SetActive(value: true);
		microwaveLight.SetActive(value: true);
		yield return new WaitForSeconds(20f);
		microwaveLoopAS.Stop();
		microwaveEndAS.Play();
		microwaveCookingPlane.SetActive(value: false);
		seq6MicrowaveOn = false;
		casserole.isCold = false;
		casserole.isPickable = true;
		casserole.PlayPS();
	}

	private IEnumerator BedGetUp()
	{
		yield return new WaitForSeconds(0.5f);
		if (bedMovingCamSeq5.xRotation > -50f && bedMovingCamSeq5.yRotation > 10f && bedMovingCamSeq5.yRotation < 50f)
		{
			cultist.StartWalkingEarly();
			harpAS.Play();
			whistlingAS.Stop();
			yield return new WaitForSeconds(1.5f);
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
			seq5CanGetOutOfBed = true;
			yield return new WaitForSeconds(3.5f);
			seq5PainoAS.Play();
			ambLoopAS.Play();
		}
		else
		{
			seq5HarpPlayed = false;
		}
	}

	private IEnumerator CasseroleFirstSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Starving"), 3f);
		yield return new WaitForSeconds(3f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Recipe"), 5f);
	}

	private IEnumerator CookingTimer()
	{
		StartCoroutine(TriggerSeq4StandConvo());
		yield return new WaitForSeconds(30f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && seq4ReportDone)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		ovenDoneAS.Play();
		yield return new WaitForSeconds(ovenDoneAS.clip.length);
		seq4OvenLocked = false;
		stoveInsideCollider.SetActive(value: false);
		ovenMaterial.DisableKeyword("_EMISSION");
		StartCoroutine(FadeAudioSource.FadeToZeroAndReset(ovenRunningAS, 1f));
		casserole.FinishBaking();
		seq4CasseroleInsideStove = false;
		casserole.isPickable = true;
		seq4FoodJustCooked = true;
		seq4FoodCooked = true;
	}

	public void OpenDoor()
	{
		AmbienceSetOpenDoor();
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, openZ), 0.5f);
		doorOpenAS.Play();
		isDoorOpen = true;
		if (seq == Seq.Seq5)
		{
			seq5SkullSeen = true;
			if (seq5JumpscareHaunting || seq5CultistGone)
			{
				return;
			}
			seq5AmbStopped = true;
			seq5PainoAS.Stop();
			ambLoopAS.Stop();
			harpAS.Stop();
			scaryViolinAS.Stop();
			fireAS.Stop();
			generatorRunningAS.Stop();
			fridgeRunningAS.Stop();
			whistlingAS.Stop();
			GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
			if (!seq5CultistWalking)
			{
				GameManager.instance.watchTowerManager.cultist.StartWalking();
				cultist.HideAroundCorner();
				seq5CultistWalking = true;
			}
			if (!seq5JumpscareHaunting)
			{
				if (seq5CultistWalking && (cultist.area == Cultist.Area.D || cultist.area == Cultist.Area.B) && cultist.state == Cultist.State.Walking)
				{
					cultist.StandAndWait();
					seq5CultistWaiting = true;
				}
				else if (seq5CultistWalking && cultist.area == Cultist.Area.E && cultist.state == Cultist.State.Walking)
				{
					seq5TriggerJumpScareWhenLook = true;
				}
				else if (seq5CultistWalking && cultist.area == Cultist.Area.B && cultist.state == Cultist.State.Walking)
				{
					seq5TriggerJumpScareWhenLook = true;
				}
				else if (seq5CultistWalking && cultist.area == Cultist.Area.F && cultist.state == Cultist.State.Walking)
				{
					seq5TriggerJumpScareDownStairs = true;
				}
				else if (seq5CultistWalking && cultist.area == Cultist.Area.E && cultist.state == Cultist.State.Crouched)
				{
					HuntTriggeredCrouched();
				}
				else if (seq5CultistWalking && (cultist.area == Cultist.Area.C || cultist.area == Cultist.Area.A) && cultist.state == Cultist.State.Walking)
				{
					cultist.HideAroundCorner();
				}
				else if (seq5CultistWalking && cultist.state == Cultist.State.WaitingAfterRitual)
				{
					cultist.StandAndWait();
					seq5CultistWaiting = true;
				}
			}
		}
		else if (seq == Seq.Seq6 && seq6BillyOutside && !seq6BillyOpened)
		{
			seq6BillyOpened = true;
			StartCoroutine(parkRanger.LightOnBilly());
			StartCoroutine(StartParkRangerConvo());
			seq6TriggerAmbDown.SetActive(value: true);
			parkRangerViolinAS.Stop();
		}
	}

	public void CloseDoor()
	{
		doorCloseAS.Play();
		isDoorOpen = false;
		if (seq == Seq.Seq5)
		{
			if (!seq5JumpscareHaunting && !seq5CultistGone)
			{
				if (((seq5CultistWalking && cultist.state == Cultist.State.Hiding) || cultist.hidingAroundCorner) && !cultist.ritualDone)
				{
					cultist.StartWalking();
				}
				else if (cultist.ritualDone)
				{
					cultist.WalkDownstairs();
				}
			}
			if (seq5AmbStopped)
			{
				if (state == State.Inside)
				{
					seq5AmbStopped = false;
					door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f).onComplete = AmbienceFadeCloseDoor;
				}
				else
				{
					door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f);
				}
			}
			else
			{
				door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f).onComplete = AmbienceSetCloseDoor;
			}
		}
		else
		{
			door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.5f).onComplete = AmbienceSetCloseDoor;
		}
	}

	public void AmbienceSetOpenDoor()
	{
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
	}

	public void AmbienceSetCloseDoor()
	{
		if (state == State.Inside)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		}
		else
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		}
	}

	public void AmbienceFadeCloseDoor()
	{
		fireAS.Play();
		fireAS.volume = 0f;
		StartCoroutine(FadeAudioSource.StartFade(fireAS, 1f, 1f));
		fridgeRunningAS.Play();
		fridgeRunningAS.volume = 0f;
		StartCoroutine(FadeAudioSource.StartFade(fridgeRunningAS, 1f, 1f));
		generatorRunningAS.Play();
		generatorRunningAS.volume = 0f;
		StartCoroutine(FadeAudioSource.StartFade(generatorRunningAS, 1f, 1f));
		ambLoopAS.Play();
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 1f, ambienceLevelInside));
	}

	public void CultistOpenDoor()
	{
		if (seq5JumpscareHaunting && !isDoorOpen)
		{
			OpenDoor();
		}
	}

	public void OpenMicrowave()
	{
		microwaveDoor.transform.DOLocalRotate(new Vector3(-90f, 90f, 0f), 0.5f);
		microwaveDoorOpen = true;
		microwaveOpenAS.Play();
		if (seq != Seq.Seq7 || !seq7PowerOut)
		{
			microwaveLight.SetActive(value: true);
		}
	}

	public void CloseMicrowave()
	{
		microwaveDoor.transform.DOLocalRotate(new Vector3(-90f, 0f, 0f), 0.5f).onComplete = CloseMicrowaveLight;
		microwaveDoorOpen = false;
		microwaveCloseAS.Play();
	}

	public void CloseMicrowaveLight()
	{
		if (!microwaveDoorOpen)
		{
			microwaveLight.SetActive(value: false);
		}
		if (seq6CasseroleInsideMicrowave && !microwaveDoorOpen && !seq6MicrowaveOn && casserole.isCold)
		{
			StartCoroutine(StartMicrowave());
		}
	}

	public void OpenFridge()
	{
		fridgeDoor.transform.DOLocalRotate(new Vector3(0f, -90f, 0f), 0.5f);
		fridgeDoorOpen = true;
		if (seq != Seq.Seq7 || !seq7PowerOut)
		{
			fridgeLight.SetActive(value: true);
			fridgeOpenAS.Play();
			fridgeRunningAS.volume = 1f;
		}
	}

	public void CloseFridge()
	{
		fridgeDoor.transform.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.5f).onComplete = CloseFridgeLight;
		fridgeDoorOpen = false;
		fridgeCloseAS.Play();
		fridgeRunningAS.volume = 0.5f;
	}

	public void CloseFridgeLight()
	{
		if (!fridgeDoorOpen)
		{
			fridgeLight.SetActive(value: false);
		}
	}

	public void OpenOven()
	{
		if (!seq4OvenLocked)
		{
			ovenDoor.transform.DOLocalRotate(new Vector3(90f, 0f, 0f), 0.5f);
			ovenDoorOpen = true;
			ovenOpenAS.Play();
			if (seq != Seq.Seq7 || !seq7PowerOut)
			{
				ovenLight.SetActive(value: true);
				if (seq4FoodJustCooked)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "SmellsGood"), 5f);
					seq4FoodJustCooked = false;
				}
			}
		}
		else
		{
			StartCoroutine(CheckOverAndReport());
		}
		IEnumerator CheckOverAndReport()
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckingOven"), 5f);
			yield return new WaitForSeconds(5f);
			if (!seq4ReportDone)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ReportMeantime"), 5f);
			}
		}
	}

	public void CloseOven()
	{
		if (seq4CasseroleInsideStove)
		{
			seq4OvenLocked = true;
			ovenDoor.transform.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.5f).onComplete = TurnOnOven;
			StartCoroutine(CookingTimer());
		}
		else
		{
			ovenDoor.transform.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.5f).onComplete = CloseOvenLight;
		}
		ovenDoorOpen = false;
		ovenCloseAS.Play();
	}

	public void CloseOvenLight()
	{
		if (!ovenDoorOpen)
		{
			ovenLight.SetActive(value: false);
		}
	}

	public void TurnOnOven()
	{
		ovenMaterial.EnableKeyword("_EMISSION");
		ovenRunningAS.Play();
		ovenRunningAS.volume = 0f;
		StartCoroutine(FadeAudioSource.StartFade(ovenRunningAS, 1f, 1f));
	}

	public void PlayerInside()
	{
		if (insideFirstTime && seq == Seq.Seq1)
		{
			insideFirstTime = false;
			StartCoroutine(FirstTimeSubs());
			if (!GameManager.instance.itemPickUp.inHandBag)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "BagOutside"));
			}
		}
		isPlayerInside = true;
		wasOutside = false;
		state = State.Inside;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].gameObject.tag = "Untagged";
		}
		lightSwitchCollider.tag = "Clickable";
		if (GameManager.instance.itemPickUp.inHandAnemometer && !GameManager.instance.itemPickUp.anemometer.isStopped)
		{
			GameManager.instance.itemPickUp.anemometer.StopCoroutines();
			StartCoroutine(GameManager.instance.itemPickUp.anemometer.StopMoving());
		}
		StartCoroutine(FadeAudioSource.StartFade(windTowerAS, windTransitionTime, windInsideVolume));
		if (seq == Seq.Seq3 && seq3InsideFirstTime)
		{
			seq3InsideFirstTime = false;
			StartCoroutine(TriggerSeq3Convo());
		}
		else if (seq == Seq.Seq3 && seq3CheckSmoke)
		{
			seq3CheckSmoke = false;
			seq3SawSmoke = true;
			StartCoroutine(TriggerSeq3Stand2Convo());
		}
		if (seq == Seq.Seq4 && seq4InsideFirstTime)
		{
			seq4InsideFirstTime = false;
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ConnorReportCampsite"), 5f, 2f);
		}
		GameManager.instance.audioMixer.SetFloat("Radio", 0f);
	}

	public void PlayerOutside()
	{
		isPlayerInside = false;
		wasOutside = true;
		state = State.OutsideUpstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].gameObject.tag = "Clickable";
		}
		lightSwitchCollider.tag = "Untagged";
		if (GameManager.instance.itemPickUp.inHandAnemometer && GameManager.instance.itemPickUp.anemometer.isStopped)
		{
			GameManager.instance.itemPickUp.anemometer.StopCoroutines();
			StartCoroutine(GameManager.instance.itemPickUp.anemometer.StartMoving());
		}
		StartCoroutine(FadeAudioSource.StartFade(windTowerAS, windTransitionTime, windOutsideVolume));
		GameManager.instance.audioMixer.SetFloat("Radio", -5f);
		if (seq == Seq.Seq2 && peed)
		{
			badGuy.gameObject.SetActive(value: true);
		}
		else if (seq == Seq.Seq5 && !seq5CultistGone)
		{
			if (!seq5LowDeepPlayed)
			{
				seq5LowDeepPlayed = true;
				lowDeepAS.Play();
			}
			if (seq5CultistWaiting && seq5cultistOnScreen)
			{
				seq5CultistWaiting = false;
				HuntTriggeredNear();
			}
		}
		if (seq == Seq.Seq2 && seq2OutsideFirstTime)
		{
			Debug.Log("SEQ2 subs");
			seq2OutsideFirstTime = false;
			StartCoroutine(Seq2FirstTimeSubs());
		}
	}

	public void PlayerDownstairs()
	{
		state = State.OutsideDownstairs;
		if (seq == Seq.Seq2)
		{
			badGuy.gameObject.SetActive(value: false);
		}
		else if (seq == Seq.Seq3 && seq3CheckCampersDone && !GameManager.instance.itemPickUp.inHandSpray)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "BearSpray"));
		}
		else if (seq == Seq.Seq8 && !seq8FlashWentOff)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq8CheckCampsite"));
		}
	}

	public IEnumerator StartGenerator()
	{
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorTurnOnAS.Play();
		yield return new WaitForSeconds(0.5f);
		generatorRunningAS.Play();
	}

	public void ConversationConnor()
	{
		StartCoroutine(_ConversationConnor());
		IEnumerator _ConversationConnor()
		{
			yield return new WaitForSeconds(5f);
			seq1UpstairsBlocker.SetActive(value: true);
			if (GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				MinigameManager.instance.ExitFullScreen();
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
			}
			else
			{
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
			}
			GameManager.instance.uIManager.computerManager.ExitComputer();
			GameManager.instance.uIManager.computerManager.computerBackgroundAS.Stop();
			yield return new WaitForEndOfFrame();
			firstRadioConversationDone = true;
			state = State.OnRadio;
			GameManager.instance.onComputer = false;
			GameManager.instance.uIManager.computerUI.gameObject.SetActive(value: false);
			GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
			movingCam.enabled = false;
			fovZoom.enabled = false;
			GameManager.instance.uIManager.controlsText.text = "";
			GameManager.instance.ShowCursor();
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("Radiostart");
			toTriggerStoveConvo = true;
			repeatStoveConvo = true;
			TurnOnRadioLight();
			GameManager.instance.uIManager.computerManager.canGetup = true;
			seq1AfterConvo1 = true;
		}
	}

	public void ConversationConnorFinal()
	{
		if (fireLit)
		{
			StartCoroutine(_ConversationConnorFinal());
		}
		IEnumerator _ConversationConnorFinal()
		{
			yield return new WaitForSeconds(3f);
			if (GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				MinigameManager.instance.ExitFullScreen();
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
			}
			else
			{
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
			}
			GameManager.instance.uIManager.computerManager.ExitComputer();
			yield return new WaitForEndOfFrame();
			firstRadioConversationDone = true;
			state = State.OnRadio;
			GameManager.instance.onComputer = false;
			GameManager.instance.uIManager.computerUI.gameObject.SetActive(value: false);
			GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
			movingCam.enabled = false;
			fovZoom.enabled = false;
			GameManager.instance.uIManager.controlsText.text = "";
			GameManager.instance.uIManager.computerManager.canGetup = true;
			GameManager.instance.ShowCursor();
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("ReportDone2");
			TurnOnRadioLight();
		}
	}

	public IEnumerator FirstTimeSubs()
	{
		yield return new WaitForSeconds(1f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq1Cabin"), 6f);
		yield return new WaitForSeconds(6f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq1Home"), 6f);
	}

	public IEnumerator Seq2FirstTimeSubs()
	{
		yield return new WaitForSeconds(1f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq2FirstNight"), 7f);
		yield return new WaitForSeconds(7f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq2LeftAlone"), 6f);
	}

	public IEnumerator OsborneSubs()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Osborne1"), 7f);
		yield return new WaitForSeconds(7f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Osborne2"), 5f);
	}

	public void StandUpConvo()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Stove");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
	}

	public void StandUpConvo2()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Smoke");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		TurnOnRadioLight();
	}

	public IEnumerator StartBedConvo()
	{
		GameManager.instance.isConversing = true;
		BedConvo();
		yield return new WaitForSeconds(0.1f);
	}

	public void BedConvo()
	{
		GameManager.instance.phone.ClosePhone();
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		state = State.OnRadioBed;
		GameManager.instance.uIManager.StartDialogue("Unintellegible");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		TurnOnRadioLight();
	}

	public void Seq3StartConvo()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Seq3Start");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
		seq3StandUp1Done = true;
	}

	public IEnumerator TriggerSeq3Stand2Convo()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "SmokeCampfire"));
		yield return new WaitForSeconds(2f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		Seq3Stand2Convo();
	}

	public void Seq3Stand2Convo()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Confirm");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
		seq3StandUp2Done = true;
		seq3CheckSmoke = false;
	}

	public void Seq3WrongTrailSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq3WrongTrail"));
	}

	public IEnumerator TriggerSeq4StandConvo()
	{
		yield return new WaitForSeconds(12f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		Seq4StandConvo();
	}

	public IEnumerator Seq4StopWhistlePlayFootsteps()
	{
		whistleShackAS.Stop();
		behindShackFootsteps.Play();
		yield return new WaitForSeconds(8f);
		StartCoroutine(FadeAudioSource.FadeToZeroAndReset(behindShackFootsteps, 3f));
	}

	public void Seq4StandConvo()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Seq4StandUp");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
		seq4StandUpDone = true;
	}

	private void StartRadio()
	{
		if (GameManager.instance.isConversing)
		{
			return;
		}
		radioVoiceOver.radioVOAS.gameObject.SetActive(value: true);
		movingCam.enabled = false;
		fovZoom.enabled = false;
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.ShowCursor();
		GameManager.instance.isConversing = true;
		if (firstRadioConversationDone && seq == Seq.Seq1)
		{
			if (stoveConvoDone && !fireLit && !firewoodConvoOnce)
			{
				firewoodConvoOnce = true;
				canPickUpWood = true;
				woodStorage.GetComponent<BoxCollider>().enabled = true;
				subTriggerConnorOnRadio.SetActive(value: false);
				seq1UpstairsBlocker.SetActive(value: false);
				GameManager.instance.uIManager.StartDialogue("Firewood");
			}
			else if (askAboutReport)
			{
				askAboutReport = false;
				if (reportDone)
				{
					GameManager.instance.uIManager.StartDialogue("ReportDone");
					otherTower.material = otherTowerOff;
				}
				else
				{
					GameManager.instance.uIManager.StartDialogue("Report");
					otherTower.material = otherTowerOff;
				}
			}
			else if (repeatStoveConvo)
			{
				GameManager.instance.uIManager.StartDialogue("Stove");
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq2)
		{
			if (triggerConnerCheckConvo)
			{
				triggerConnerCheckConvo = false;
				GameManager.instance.uIManager.StartDialogue("ConnorCheck");
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq3)
		{
			if (seq3StandUp1Done && !seq3CampersDone)
			{
				seq3CampersDone = true;
				seq3CheckSmoke = true;
				GameManager.instance.uIManager.StartDialogue("Campers");
				smoke.SetActive(value: true);
			}
			else if (seq3StandUp2Done && !seq3CheckCampersDone)
			{
				seq3CheckCampersDone = true;
				GameManager.instance.uIManager.StartDialogue("CheckCampers");
				laceyTrailTrigger.SetActive(value: true);
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq4)
		{
			if (!seq4ConvoDone)
			{
				seq4ConvoDone = true;
				GameManager.instance.uIManager.StartDialogue("Seq4Start");
			}
			else if (seq4StandUpDone && !seq4Convo2Done)
			{
				otherTower.material = otherTowerOff;
				seq4Convo2Done = true;
				if (seq4ReportDone)
				{
					GameManager.instance.uIManager.StartDialogue("Seq4LastReportDone");
				}
				else
				{
					GameManager.instance.uIManager.StartDialogue("Seq4Last");
				}
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq5)
		{
			if (!seq5ConvoDone && seq5CultistGone && seq5SkullSeen)
			{
				seq5ConvoDone = true;
				GameManager.instance.uIManager.StartDialogue("Seq5Start");
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq6)
		{
			if (!seq6Convo1Done && seq6StandUpDone)
			{
				seq6Convo1Done = true;
				GameManager.instance.uIManager.StartDialogue("Hiker1");
			}
			else if (seq6Convo1Done && seq6HaveToTriggerAnxious)
			{
				seq6HaveToTriggerAnxious = false;
				GameManager.instance.uIManager.StartDialogue("Hiker2");
			}
			else if (seq6ConnorStandUpDone && !seq6ConnorConvoDone)
			{
				seq6ConnorConvoDone = true;
				GameManager.instance.uIManager.StartDialogue("Seq6Connor");
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq7)
		{
			if (!seq7UpdateDone)
			{
				GameManager.instance.uIManager.StartDialogue("Seq7AskAgain");
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else if (seq == Seq.Seq8)
		{
			if (!seq8ConnorConvo1Done)
			{
				seq8ConnorConvo1Done = true;
				seq8TriggerConnorStandUp.SetActive(value: true);
				GameManager.instance.uIManager.StartDialogue("Seq8SitDown");
			}
			else if (!seq8ConnorConvo2Done)
			{
				GameManager.instance.uIManager.StartDialogue("Seq8SitDownLoop");
			}
			else
			{
				GameManager.instance.uIManager.StartDialogue("Nothing");
			}
		}
		else
		{
			GameManager.instance.uIManager.StartDialogue("Nothing");
		}
		RadioLightStopBlinking();
		TurnOnRadioLight();
	}

	[YarnCommand("ExitRadio")]
	public void ExitRadio()
	{
		radioVoiceOver.radioVOAS.clip = null;
		radioVoiceOver.radioVOAS.gameObject.SetActive(value: false);
		if (state == State.OnRadio)
		{
			state = State.OnChair;
			movingCam.enabled = true;
			fovZoom.enabled = true;
		}
		else if (state == State.OnRadioBed)
		{
			state = State.InBed;
			bedMovingCam.enabled = true;
			bedFovZoom.enabled = true;
		}
		else
		{
			state = State.Inside;
			GameManager.instance.firstPersonController.enabled = true;
			if (wasOutside)
			{
				state = State.OutsideUpstairs;
			}
		}
		GameManager.instance.HideCursor();
		GameManager.instance.isConversing = false;
		GameManager.instance.uIManager.EndDialogue();
		TurnOffRadioLight();
		StartCoroutine(StopStaticNextFrame());
		if (GameManager.instance.itemPickUp.inHandCompass || GameManager.instance.itemPickUp.inHandMatchbox || GameManager.instance.itemPickUp.inHandBinoculars || GameManager.instance.itemPickUp.inHandMug || GameManager.instance.itemPickUp.inHandAnemometer)
		{
			StartCoroutine(FovReturn());
		}
		if (state == State.InBed)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
			if (seq == Seq.Seq2)
			{
				GameManager.instance.ambiencePianoAudioSource.Play();
			}
		}
		if (seq == Seq.Seq4 && !seq4TextsDone && seq4ConvoDone)
		{
			seq4TextsDone = true;
			StartCoroutine(TriggerSeq4Texts());
		}
		else if (seq == Seq.Seq5 && !seq5SubsAfterConvoDone && seq5ConvoDone)
		{
			seq5SubsAfterConvoDone = true;
			StartCoroutine(TriggerSeq5Subs());
		}
		if (seq == Seq.Seq1 && seq1AfterConvo1)
		{
			seq1AfterConvo1 = false;
			StartCoroutine(TriggerStoveConvoLater());
		}
		if (turnBeepAfterDialogue)
		{
			turnBeepAfterDialogue = false;
			RadioLightStartBlinking();
		}
	}

	private IEnumerator FovReturn()
	{
		GameManager.instance.firstPersonController.canZoomIn = true;
		while (GameManager.instance.fpCamera.fieldOfView < 60f)
		{
			yield return null;
		}
		GameManager.instance.firstPersonController.canZoomIn = false;
	}

	private IEnumerator StopStaticNextFrame()
	{
		yield return new WaitForEndOfFrame();
		StopStatic();
	}

	[YarnCommand("PlaySFX1")]
	public void PlaySFX1()
	{
		radioAS1.Play();
	}

	[YarnCommand("PlaySFX2")]
	public void PlaySFX2()
	{
		radioAS2.Play();
	}

	[YarnCommand("PlayStatic")]
	public void PlayStatic()
	{
		radioStaticAS.Play();
		Debug.Log("playing static");
	}

	[YarnCommand("StopStatic")]
	public void StopStatic()
	{
		radioStaticAS.Stop();
		Debug.Log("Stop static");
	}

	[YarnCommand("TestStatic")]
	public void TestStatic()
	{
		radioStaticAS.Play();
		Debug.Log("Test static");
	}

	[YarnCommand("Blink")]
	public void Blink()
	{
		RadioLightStartBlinking();
	}

	public void PlayUnintellegible()
	{
		radioUnintellegibleAS.Play();
	}

	[YarnCommand("StopUnintellegible")]
	public void StopUnintellegible()
	{
		radioUnintellegibleAS.Stop();
	}

	public IEnumerator TriggerStoveConvo()
	{
		yield return new WaitForSeconds(1f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		StandUpConvo();
	}

	public IEnumerator TriggerStoveConvoLater()
	{
		Debug.Log("TriggerStoveConvoLater");
		yield return new WaitForSeconds(30f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		if (toTriggerStoveConvo && seq == Seq.Seq1 && !stoveConvoDone)
		{
			toTriggerStoveConvo = false;
			stoveConvoDone = true;
			StandUpConvo();
		}
	}

	public IEnumerator TriggerSeq3Convo()
	{
		yield return new WaitForSeconds(1f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		Seq3StartConvo();
	}

	public IEnumerator ShowPeeSub()
	{
		yield return new WaitForSeconds(4f);
		bool waitTillNotConvo = true;
		while (waitTillNotConvo)
		{
			if (!GameManager.instance.isConversing)
			{
				waitTillNotConvo = false;
			}
			yield return null;
		}
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "pee"));
	}

	public IEnumerator TriggerSeq4Texts()
	{
		yield return new WaitForSeconds(12f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		GameManager.instance.uIManager.notifSystem.CreateNotif(0);
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "EscToRead");
	}

	public void TurnOnRadioLight()
	{
		radioVoiceOver.radioVOAS.gameObject.SetActive(value: true);
		radioLight.SetActive(value: true);
		radioLightMaterial.EnableKeyword("_EMISSION");
		radioLightOn = true;
	}

	public void TurnOffRadioLight()
	{
		radioLight.SetActive(value: false);
		radioLightMaterial.DisableKeyword("_EMISSION");
		radioLightOn = false;
	}

	public void RadioLightStartBlinking()
	{
		isRadioBlinking = true;
		blinkingTimer = 0f;
		blink1once = true;
		blink2once = true;
		blink3once = true;
		blink4once = true;
		radioBeepAS.Play();
	}

	public void RadioLightStopBlinking()
	{
		isRadioBlinking = false;
		blinkingTimer = 0f;
		blink1once = true;
		blink2once = true;
		blink3once = true;
		blink4once = true;
		radioBeepAS.Play();
	}

	public void LightFireInStove()
	{
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLit = true;
		fireLight.SetActive(value: true);
		if (seq == Seq.Seq1)
		{
			StartCoroutine(TriggerStandUpConvo2());
		}
		else if (seq == Seq.Seq4)
		{
			seq4FireLit = true;
		}
		else if (seq == Seq.Seq6)
		{
			seq6FireLit = true;
			StartCoroutine(TriggerSeq6StandUpConvoConnor());
		}
	}

	public IEnumerator TriggerStandUpConvo2()
	{
		yield return new WaitForSeconds(5f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		StandUpConvo2();
		askAboutReport = true;
	}

	public void SetTemperatureAtStart(float temp)
	{
		thermometerRedLine.localScale = new Vector3(100f, 100f, (zScaleValueAt100 - zScaleValueAt0) * temp / 100f + zScaleValueAt0);
	}

	public bool AllBlindsClosed()
	{
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			if (array[i].isOpen)
			{
				return false;
			}
		}
		return true;
	}

	public void PeeTriggerEnter()
	{
		if (!peed)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "SpacePee");
			inPeeTrigger = true;
		}
	}

	public void PeeTriggerExit()
	{
		if (!peed)
		{
			GameManager.instance.uIManager.controlsText.text = "";
			inPeeTrigger = false;
		}
	}

	public void WolfSoundAndLight()
	{
		if (peed && !WolfAndLightDone)
		{
			WolfAndLightDone = true;
			StartCoroutine(_WolfSoundAndLight());
			WolfAndLightTrigger.SetActive(value: false);
		}
	}

	public IEnumerator _WolfSoundAndLight()
	{
		wolfHowlAS.Play();
		yield return new WaitForSeconds(3f);
		bool lookingAtLight = false;
		while (!lookingAtLight)
		{
			Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(badGuy.transform.position);
			lookingAtLight = ((vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f && vector.z > 0f) ? true : false);
			if (badGuy.movedToAway)
			{
				lookingAtLight = true;
			}
			yield return null;
		}
		if (!badGuy.movedToAway)
		{
			badGuyFlashLight.SetActive(value: true);
		}
		yield return new WaitForSeconds(3.5f);
		if (!badGuy.movedToAway)
		{
			badGuyFlashLight.SetActive(value: false);
		}
	}

	public void PhoneClosedSub()
	{
		if (!phoneClosedFirstTime && seq == Seq.Seq1)
		{
			phoneClosedFirstTime = true;
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NoReception"));
		}
	}

	public void InsideShack()
	{
		insideShack = true;
		if (seq != Seq.Seq6)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		}
		else if (!seq6FoodEaten || !seq6ReportDone || seq6BadGuyJumpscareDone)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
		}
	}

	public void OutsideShack()
	{
		if (seq != Seq.Seq6)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		}
		else if (!seq6FoodEaten || !seq6ReportDone || seq6BadGuyJumpscareDone)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		}
	}

	public void FadeToNextScene()
	{
		if (seq == Seq.Seq3 && seq3CheckCampersDone && !GameManager.instance.itemPickUp.inHandSpray)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "BearSpray"));
			return;
		}
		if (GameManager.instance.itemPickUp.inHandFlashlight)
		{
			PlayerPrefs.SetInt("InHandFlashlight", 1);
		}
		else
		{
			PlayerPrefs.SetInt("InHandFlashlight", 0);
		}
		GameManager.instance.uIManager.FadeOut("Camping");
	}

	public void StartGeneratorAtStart()
	{
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
	}

	public void ResetStove()
	{
		wood.SetActive(value: false);
		if (woodPrevSeq != null)
		{
			woodPrevSeq.SetActive(value: false);
		}
		woodpileLater.SetActive(value: false);
		fireAS.Stop();
		fireLight.SetActive(value: false);
		fireStove.Stop(withChildren: true);
	}

	public void ResetObjects()
	{
		GameManager.instance.itemPickUp.inHand = false;
		if (GameManager.instance.itemPickUp.flashLightItem != null)
		{
			GameManager.instance.itemPickUp.flashLightItem.transform.parent = null;
			GameManager.instance.itemPickUp.flashLightItem.transform.position = flashLightPosition.transform.position;
			GameManager.instance.itemPickUp.flashLight.TurnFlashlightOff();
			GameManager.instance.itemPickUp.flashLight.inHand = false;
			GameManager.instance.itemPickUp.flashLightItem = null;
			GameManager.instance.itemPickUp.flashLight = null;
			GameManager.instance.itemPickUp.inHandFlashlight = false;
		}
		if (GameManager.instance.itemPickUp.bag != null)
		{
			GameManager.instance.itemPickUp.bag.transform.parent = null;
			GameManager.instance.itemPickUp.bag.transform.position = bagPosition.transform.position;
			GameManager.instance.itemPickUp.bag = null;
			GameManager.instance.itemPickUp.inHandBag = false;
		}
		if (GameManager.instance.itemPickUp.compass != null)
		{
			GameManager.instance.itemPickUp.compass.transform.parent = null;
			GameManager.instance.itemPickUp.compass.transform.position = compassPosition.transform.position;
			GameManager.instance.itemPickUp.compass.transform.localRotation = compassPosition.transform.localRotation;
			GameManager.instance.itemPickUp.compass = null;
			GameManager.instance.itemPickUp.inHandCompass = false;
		}
		if ((bool)GameManager.instance.itemPickUp.anemometer)
		{
			GameManager.instance.itemPickUp.anemometer.transform.parent = null;
			GameManager.instance.itemPickUp.anemometer.transform.position = anemometerPosition.transform.position;
			GameManager.instance.itemPickUp.anemometer.transform.localRotation = anemometerPosition.transform.localRotation;
			GameManager.instance.itemPickUp.anemometer = null;
			GameManager.instance.itemPickUp.inHandAnemometer = false;
		}
		if ((bool)GameManager.instance.itemPickUp.binocularsModel && seq != Seq.Seq6)
		{
			GameManager.instance.itemPickUp.binocularsModel.transform.parent = null;
			GameManager.instance.itemPickUp.binocularsModel.transform.position = binoPosition.transform.position;
			GameManager.instance.itemPickUp.binocularsModel.transform.localRotation = binoPosition.transform.localRotation;
			GameManager.instance.itemPickUp.binocularsModel = null;
			GameManager.instance.itemPickUp.inHandBinoculars = false;
		}
		gas.transform.parent = null;
		gas.transform.position = gasPosition.transform.position;
		gas.transform.localRotation = gasPosition.transform.localRotation;
		GameManager.instance.itemPickUp.inHandGas = false;
		if ((bool)GameManager.instance.itemPickUp.matchBox)
		{
			GameManager.instance.itemPickUp.matchBox.transform.parent = null;
			GameManager.instance.itemPickUp.matchBox.transform.position = matchBoxPosition.transform.position;
			GameManager.instance.itemPickUp.matchBox.transform.localRotation = matchBoxPosition.transform.localRotation;
			GameManager.instance.itemPickUp.matchBox = null;
			GameManager.instance.itemPickUp.inHandMatchbox = false;
		}
		if ((bool)GameManager.instance.itemPickUp.spray)
		{
			GameManager.instance.itemPickUp.spray.transform.parent = null;
			GameManager.instance.itemPickUp.spray.transform.position = bearSprayPosition.transform.position;
			GameManager.instance.itemPickUp.spray.transform.localRotation = bearSprayPosition.transform.localRotation;
			GameManager.instance.itemPickUp.spray = null;
			GameManager.instance.itemPickUp.inHandSpray = false;
		}
		if (GameManager.instance.itemPickUp.wood != null && GameManager.instance.itemPickUp.inHandWood)
		{
			GameManager.instance.itemPickUp.wood.transform.parent = null;
			GameManager.instance.itemPickUp.wood.SetActive(value: false);
			GameManager.instance.itemPickUp.wood = null;
			GameManager.instance.itemPickUp.inHandWood = false;
		}
		flashLightShack.transform.parent = null;
		flashLightShack.transform.position = flashLightPositionShack.transform.position;
		flashLightShack.transform.localRotation = flashLightPositionShack.transform.localRotation;
		compassShack.transform.parent = null;
		compassShack.transform.position = compassPositionShack.transform.position;
		compassShack.transform.localRotation = compassPositionShack.transform.localRotation;
		anemometerShack.transform.parent = null;
		anemometerShack.transform.position = anemometerPositionShack.transform.position;
		anemometerShack.transform.localRotation = anemometerPositionShack.transform.localRotation;
		binoShack.transform.parent = null;
		binoShack.transform.position = binoPositionShack.transform.position;
		binoShack.transform.localRotation = binoPositionShack.transform.localRotation;
		gasShack.transform.parent = null;
		gasShack.transform.position = gasPositionShack.transform.position;
		gasShack.transform.localRotation = gasPositionShack.transform.localRotation;
		matchBoxShack.transform.parent = null;
		matchBoxShack.transform.position = matchBoxPositionShack.transform.position;
		matchBoxShack.transform.localRotation = matchBoxPositionShack.transform.localRotation;
		bearSprayShack.transform.parent = null;
		bearSprayShack.transform.position = bearSprayPositionShack.transform.position;
		bearSprayShack.transform.localRotation = bearSprayPositionShack.transform.localRotation;
	}

	public void StopAllSeq1AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
	}

	public void StopAllSeq2AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
		EerieStringsAudioSource.Stop();
		wolfHowlAS.Stop();
	}

	public void StopAllSeq3AudioSources()
	{
		Debug.Log("StopAllSeq3AudioSources");
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
	}

	public void StopAllSeq4AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
	}

	public void StopAllSeq5AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
		whistlingAS.Stop();
		seq5PainoAS.Stop();
		ambLoopAS.Stop();
		harpAS.Stop();
		scaryViolinAS.Stop();
		hauntingAS.Stop();
		glitchBeforeQuitAS.Stop();
		knifeStabAS.Stop();
		guyScreamAS.Stop();
		lowDeepAS.Stop();
		heartBeatAS.Stop();
		radio.StopAtStart();
	}

	public void StopAllSeq6AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
		mysteryBuilderAs.Stop();
		spookySirenAS.Stop();
		knockAS.Stop();
		parkRangerViolinAS.Stop();
		microwaveLoopAS.Stop();
		jumpscareBadguyAS.Stop();
		heartBeatBadguyAS.Stop();
		gasp.Stop();
	}

	public void StopAllSeq7AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 2.5f, -80f));
	}

	public void StopAllSeq8AudioSources()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
	}

	public void TriggerCultistWalkAround()
	{
		StartCoroutine(_TriggerCultistWalkAround());
		IEnumerator _TriggerCultistWalkAround()
		{
			bool done = false;
			while (!done)
			{
				if (seq5CultistWalking)
				{
					done = true;
				}
				if (GameManager.instance.firstPersonController.transform.localEulerAngles.y > 0f && GameManager.instance.firstPersonController.transform.localEulerAngles.y < 70f)
				{
					GameManager.instance.watchTowerManager.cultist.StartWalking();
					done = true;
					seq5CultistWalking = true;
				}
				yield return null;
			}
			yield return new WaitForSeconds(1.5f);
			if (!isDoorOpen)
			{
				scaryViolinAS.Play();
			}
			yield return new WaitForSeconds(0.5f);
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq5VeryStrange"));
		}
	}

	public void HuntTriggered()
	{
		whistlingAS.Stop();
		cultist.faceTarget = false;
		GameManager.instance.ambienceSeq5AudioSource.Stop();
		seq5JumpscareHaunting = true;
		cultist.StopWalking();
		if (Vector3.Distance(cultist.transform.position, GameManager.instance.playerFP.transform.position) < 4f)
		{
			hauntingAS.clip = closeHunt;
			hauntingAS.loop = false;
			hauntingAS.Play();
			seq5CloseJumpscare = true;
			seq5WaitForFarScare = false;
			StartCoroutine(EnableCameraShake());
			cultist.realizeAS.Play();
			cultist.UpdateHeadRig(cultist.head, 1f, 0.25f);
			sickleOnBelt.SetActive(value: false);
			sickleInHand.SetActive(value: true);
		}
		else
		{
			seq5FarJumpscare = true;
			seq5WaitForFarScare = true;
			StartCoroutine(WaitForFarScare());
			cultist.realizeAS.Play();
			cultist.navMeshAgent.speed = 0f;
		}
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
	}

	public void HuntTriggeredNear()
	{
		whistlingAS.Stop();
		cultist.faceTarget = false;
		GameManager.instance.ambienceSeq5AudioSource.Stop();
		seq5JumpscareHaunting = true;
		cultist.StopWalking();
		hauntingAS.clip = closeHunt;
		hauntingAS.loop = false;
		hauntingAS.Play();
		seq5CloseJumpscare = true;
		seq5WaitForFarScare = false;
		GameManager.instance.cameraShake.enabled = true;
		cultist.realizeAS.Play();
		cultist.UpdateHeadRig(cultist.head, 1f, 0.25f);
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		sickleOnBelt.SetActive(value: false);
		sickleInHand.SetActive(value: true);
	}

	public void HuntTriggeredFar()
	{
		whistlingAS.Stop();
		cultist.faceTarget = false;
		GameManager.instance.ambienceSeq5AudioSource.Stop();
		seq5JumpscareHaunting = true;
		cultist.StopWalking();
		seq5FarJumpscare = true;
		seq5WaitForFarScare = true;
		StartCoroutine(WaitForFarScare());
		cultist.realizeAS.Play();
		cultist.navMeshAgent.speed = 0f;
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
	}

	private IEnumerator EnableCameraShake()
	{
		yield return new WaitForSeconds(0.2f);
		if (!GameManager.instance.isDead)
		{
			GameManager.instance.cameraShake.enabled = true;
		}
	}

	private IEnumerator WaitForFarScare()
	{
		cultist.LookAtPlayer();
		float timer = 0f;
		while (timer < 1f)
		{
			timer += Time.deltaTime;
			yield return null;
			cultist.LookAtPlayer();
		}
		hauntingAS.clip = farHunt;
		hauntingAS.loop = true;
		hauntingAS.Play();
		seq5WaitForFarScare = false;
		cultist.UpdateHeadRig(cultist.head, 1f, 0.25f);
		StartCoroutine(EnableCameraShake());
		sickleOnBelt.SetActive(value: false);
		sickleInHand.SetActive(value: true);
	}

	public void HuntTriggeredCrouched()
	{
		cultist.faceTarget = false;
		GameManager.instance.ambienceSeq5AudioSource.Stop();
		cultist.StandUp();
		seq5FarJumpscare = true;
		seq5WaitForFarScare = true;
		StartCoroutine(WaitForFarScare());
		cultist.navMeshAgent.speed = 0f;
		seq5JumpscareHaunting = true;
		cultist.realizeAS.Play();
		cultist.UpdateHeadRig(cultist.head, 1f, 0.25f);
	}

	private IEnumerator PerformJumpscareAtRun()
	{
		GameManager.instance.cameraShake.enabled = false;
		jumpscareLight.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		GameManager.instance.isDead = true;
		GameManager.instance.phone.ClosePhone();
		GameManager.instance.phone.enabled = false;
		anomaly.enabled = true;
		blurFocus.enabled = true;
		distortionDream.enabled = true;
		realVHS.enabled = true;
		filmGrain.enabled = true;
		bloodPlus.enabled = true;
		GameManager.instance.firstPersonController.enabled = false;
		cultist.JumpScarePose();
		cultist.footsteps.Stop();
		yield return new WaitForSeconds(0.1f);
		glitchBeforeQuitAS.Play();
		heartBeatAS.Play();
		cultist.JumpscareMove();
		knifeStabAS.Play();
		yield return new WaitForSeconds(0.1f);
		guyScreamAS.Play();
		yield return new WaitForSeconds(10f);
		GameManager.instance.Death();
	}

	public void JumpScareWhenLook(bool trigger)
	{
		if (!seq5JumpscareHaunting)
		{
			seq5TriggerJumpScareWhenLook = trigger;
		}
	}

	public void JumpScareDownStairs(bool trigger)
	{
		if (!seq5JumpscareHaunting && cultist.area == Cultist.Area.F)
		{
			seq5TriggerJumpScareDownStairs = trigger;
		}
	}

	public IEnumerator TriggerSeq5Subs()
	{
		yield return new WaitForSeconds(1f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ConnorDidntMakeSense"));
		yield return new WaitForSeconds(5f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NotMuchElse"));
	}

	public IEnumerator TriggerSeq5BedSubs()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WhatToMake"));
		yield return new WaitForSeconds(5f);
		if (!seq5ConvoDone)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ContactConnor"));
		}
	}

	public IEnumerator TriggerSeq5SkullSubs()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WhatToMake"));
		yield return new WaitForSeconds(5f);
		if (!seq5ConvoDone)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ContactConnor"));
		}
	}

	public void Seq5CultistGone()
	{
		ambLoopAS.Stop();
		seq5CultistGone = true;
	}

	public IEnumerator ShootFlareGun()
	{
		yield return new WaitForSeconds(2f);
		flareAS.Play();
		flarePS.Play();
		StartCoroutine(ParticleLight());
		StartCoroutine(TriggerSeq6StandConvo());
	}

	public IEnumerator ParticleLight()
	{
		flareLight.SetActive(value: true);
		flareLightParticles = new ParticleSystem.Particle[1];
		while (!flareLightPS.isPlaying)
		{
			flareLight.SetActive(value: true);
			yield return null;
		}
		flareLightPS.GetParticles(flareLightParticles, 1);
		flareLight.transform.position = flareLightParticles[0].position;
		float timer = 0f;
		float timer2 = 0f;
		LensFlare light = flareLight.GetComponent<LensFlare>();
		while (timer < flareLightPS.startLifetime)
		{
			timer += Time.deltaTime;
			flareLight.SetActive(value: true);
			flareLightPS.GetParticles(flareLightParticles, 1);
			flareLight.transform.position = flareLightParticles[0].position;
			if (timer > flareLightPS.startLifetime - 0.5f)
			{
				timer2 += Time.deltaTime;
				light.brightness = Mathf.Lerp(1.57f, 0.5f, timer2 * 2f);
			}
			yield return null;
		}
		timer = 0f;
		while ((double)timer < 0.1)
		{
			timer += Time.deltaTime;
			light.brightness = Mathf.Lerp(0.5f, 0f, timer * 10f);
			yield return null;
		}
		flareLight.SetActive(value: false);
	}

	public IEnumerator TriggerSeq6StandConvo()
	{
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		yield return new WaitForSeconds(2f);
		waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		if (!seq6Convo1Done)
		{
			Seq6StandConvo();
		}
	}

	public void Seq6StandConvo()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Seq6Start");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
		seq6StandUpDone = true;
	}

	[YarnCommand("AnxiousConvo")]
	public void AnxiousConvo()
	{
		seq6HaveToTriggerAnxious = true;
		StartCoroutine(TriggerSeq6Stand2Convo());
	}

	public IEnumerator TriggerSeq6Stand2Convo()
	{
		yield return new WaitForSeconds(20f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside || state == State.OnChair || state == State.InComputer)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		if (!seq6HaveToTriggerAnxious)
		{
			yield break;
		}
		if (state == State.Inside)
		{
			Seq6StandConvo2();
		}
		else if (state == State.OnChair)
		{
			Seq6StandConvo2OnChair();
		}
		else if (state == State.InComputer)
		{
			if (GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				MinigameManager.instance.ExitFullScreen();
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
			}
			else
			{
				GameManager.instance.uIManager.computerManager.CloseZombieGameWindow();
			}
			GameManager.instance.uIManager.computerManager.ExitComputer();
			yield return new WaitForEndOfFrame();
			firstRadioConversationDone = true;
			state = State.OnRadio;
			GameManager.instance.onComputer = false;
			GameManager.instance.uIManager.computerUI.gameObject.SetActive(value: false);
			GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
			movingCam.enabled = false;
			fovZoom.enabled = false;
			GameManager.instance.uIManager.controlsText.text = "";
			GameManager.instance.ShowCursor();
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("Anxious");
			repeatStoveConvo = true;
			TurnOnRadioLight();
		}
	}

	public void Seq6StandConvo2()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Anxious");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
		seq6StandUpDone = true;
	}

	public void Seq6StandConvo2OnChair()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadio;
		GameManager.instance.uIManager.StartDialogue("Anxious");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		turnBeepAfterDialogue = true;
		TurnOnRadioLight();
		seq6StandUpDone = true;
		movingCam.enabled = false;
		fovZoom.enabled = false;
	}

	public void Seq6BlockerSub()
	{
		if (!seq6FoodEaten)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6Hungry"), 5f);
		}
		else if (!seq6ReportDone)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq6Report"), 5f);
		}
	}

	[YarnCommand("PlayMysteryBuilder")]
	public void PlayMysteryBuilder()
	{
		mysteryBuilderAs.Play();
	}

	[YarnCommand("PlaySpookySiren")]
	public void PlaySpookySiren()
	{
		spookySirenAS.Play();
	}

	[YarnCommand("PlayScaryViolin")]
	public void PlayScaryViolin()
	{
		scaryViolinAS.Play();
	}

	[YarnCommand("StartKnocking")]
	public void StartKnocking()
	{
		parkRangerViolinAS.Play();
		StartCoroutine(_StartKnocking());
		IEnumerator Knock()
		{
			knockAS.clip = knocks[Random.Range(0, knocks.Length)];
			knockAS.Play();
			yield return new WaitForSeconds(Random.Range(2f, 3.5f));
			if (!isDoorOpen)
			{
				StartCoroutine(Knock());
			}
		}
		IEnumerator _StartKnocking()
		{
			parkRanger.gameObject.SetActive(value: true);
			yield return new WaitForSeconds(1f);
			GameManager.instance.uIManager.EndDialogue();
			fireAS.Stop();
			generatorRunningAS.Stop();
			fridgeRunningAS.Stop();
			scaryViolinAS.Stop();
			spookySirenAS.Stop();
			mysteryBuilderAs.Stop();
			GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
			ExitRadio();
			state = State.OnChair;
			StartCoroutine(Knock());
			seq6BillyOutside = true;
		}
	}

	public IEnumerator StartParkRangerConvo()
	{
		state = State.Talking;
		GameManager.instance.firstPersonController.enabled = false;
		yield return new WaitForSeconds(1f);
		movingCam.enabled = false;
		fovZoom.enabled = false;
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.ShowCursor();
		GameManager.instance.isConversing = true;
		GameManager.instance.uIManager.StartDialogue("Seq6Billy");
		GameManager.instance.firstPersonController.enabled = false;
		parkRanger.UpdateHeadRig(1f, 0.25f);
		seq6TalkingToBilly = true;
	}

	[YarnCommand("TakeSupplies")]
	public void TakeSupplies()
	{
		StartCoroutine(GameManager.instance.uIManager.FadeTakeSupplies());
	}

	[YarnCommand("BillyLookAround")]
	public void BillyLookAround()
	{
		parkRanger.animator.SetTrigger("Looking Around");
	}

	[YarnCommand("ExitConvo")]
	public void ExitParkRangerConvo()
	{
		state = State.Inside;
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.HideCursor();
		GameManager.instance.isConversing = false;
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.uIManager.EndDialogue();
		if (seq6TalkingToBilly)
		{
			parkRanger.UpdateHeadRig(0f, 0.25f);
			parkRanger.WalkDownstairs();
		}
		else if (seq6TalkingToBadGuy)
		{
			badGuySeq6.UpdateHeadRig(0f, 0.25f);
			badGuySeq6.WalkAway();
			shackEntranceBlock.SetActive(value: false);
			SetLayerAllChildren(badGuySeq6.transform, 0);
			StartCoroutine(TriggerSeq6BadGuySub());
			state = State.OutsideDownstairs;
			seq6TriggerAmbDown.SetActive(value: false);
		}
		seq6TalkingToBilly = false;
		seq6TalkingToBadGuy = false;
	}

	[YarnCommand("AmbToZero")]
	public void AmbToZero()
	{
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 2.5f, ambienceLevelInside));
		badGuySeq6.animator.SetTrigger("Point");
	}

	public void AmbToNegative16()
	{
		if (seq6FoodEaten && seq6ReportDone)
		{
			StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 2.5f, -16f));
		}
	}

	public IEnumerator BadGuyJumpscare()
	{
		badGuySeq6.StartJumpscare();
		shackEntranceBlock.SetActive(value: true);
		jumpscareBadguyAS.Play();
		StartCoroutine(badGuySeq6.LightOn());
		StartCoroutine(StopHeartbeat());
		gasp.Play();
		yield return new WaitForSeconds(6f);
		while (!seq6PlayerInConvoTrigger)
		{
			yield return null;
		}
		StartCoroutine(StartBadGuyConvo());
	}

	public IEnumerator StopHeartbeat()
	{
		heartBeatBadguyAS.Play();
		yield return new WaitForSeconds(15f);
		StartCoroutine(FadeAudioSource.FadeToZeroAndReset(heartBeatBadguyAS, 1f));
	}

	public void BadGuyConvoTrigger(bool trigger)
	{
		seq6PlayerInConvoTrigger = trigger;
	}

	public IEnumerator StartBadGuyConvo()
	{
		state = State.Talking;
		yield return new WaitForSeconds(1f);
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.ShowCursor();
		GameManager.instance.isConversing = true;
		GameManager.instance.uIManager.StartDialogue("Seq6BadGuy");
		GameManager.instance.firstPersonController.enabled = false;
		badGuySeq6.UpdateHeadRig(1f, 0.25f);
		seq6TalkingToBadGuy = true;
	}

	private void SetLayerAllChildren(Transform root, int layer)
	{
		root.gameObject.layer = layer;
		Transform[] componentsInChildren = root.GetComponentsInChildren<Transform>(includeInactive: true);
		for (int i = 0; i < componentsInChildren.Length; i++)
		{
			componentsInChildren[i].gameObject.layer = layer;
		}
	}

	public IEnumerator TriggerSeq6BadGuySub()
	{
		yield return new WaitForSeconds(3f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CreepyVibes"), 5f);
	}

	public IEnumerator TriggerSeq6StandUpConvoConnor()
	{
		yield return new WaitForSeconds(5f);
		bool waitTillInside = true;
		while (waitTillInside)
		{
			if (state == State.Inside && state != State.OnChair && state != State.InComputer && !GameManager.instance.uIManager.inTransition)
			{
				waitTillInside = false;
			}
			yield return null;
		}
		Seq6StandUpConvoConnor();
		seq6ConnorStandUpDone = true;
	}

	public void Seq6StandUpConvoConnor()
	{
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Seq6ConnorStandUp");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		TurnOnRadioLight();
	}

	[YarnCommand("CamperNotDead")]
	public void CamperNotDead()
	{
		PlayerPrefs.SetInt("CamperDead", 0);
	}

	[YarnCommand("CamperDead")]
	public void CamperDead()
	{
		PlayerPrefs.SetInt("CamperDead", 1);
	}

	public IEnumerator Seq7ConvoAtStart()
	{
		yield return new WaitForSeconds(1f);
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadio;
		GameManager.instance.uIManager.StartDialogue("Seq7Connor");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		movingCam.enabled = false;
		fovZoom.enabled = false;
		TurnOnRadioLight();
		computer.GetComponent<BoxCollider>().enabled = true;
		canGetUpFromChair = true;
	}

	public void PowerBack()
	{
		middleLight.SetActive(value: true);
		tubeLight.SetActive(value: true);
		tubeLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchBox.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 1f);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		GameObject[] array = outsideLights;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SetActive(value: true);
		}
		floodLight.EnableKeyword("_EMISSION");
		Seq7FadeOutTrigger.SetActive(value: true);
	}

	public void FloodLightsBackOn()
	{
		GameObject[] array = outsideLights;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SetActive(value: true);
		}
		floodLight.EnableKeyword("_EMISSION");
	}

	public void PowerOut()
	{
		StartCoroutine(_PowerOut());
		IEnumerator _PowerOut()
		{
			yield return new WaitForSeconds(3f);
			seq7PowerOut = true;
			middleLight.SetActive(value: false);
			tubeLight.SetActive(value: false);
			tubeLightMaterial.DisableKeyword("_EMISSION");
			lightSwitchBox.EnableKeyword("_EMISSION");
			lampMaterial2.SetFloat("_Brightness", 0f);
			lamp.SetActive(value: false);
			lampMaterial.DisableKeyword("_EMISSION");
			bedSideLamp.DisableKeyword("_EMISSION");
			bedSideLampLight.SetActive(value: false);
			radioScreenMaterial.DisableKeyword("_EMISSION");
			GameManager.instance.uIManager.computerManager.PowerOut();
			GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelInside);
			state = State.OnChair;
			GameManager.instance.onComputer = false;
			GameManager.instance.uIManager.computerUI.gameObject.SetActive(value: false);
			GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
			movingCam.enabled = true;
			fovZoom.enabled = true;
			isGeneratorOn = false;
			redLight.SetActive(value: true);
			greenLight.SetActive(value: false);
			generatorRunningAS.Stop();
			poweroutBeep.Play();
			generator.tag = "Clickable";
			shedLight.SetActive(value: false);
			shedLightMaterial.DisableKeyword("_EMISSION");
			GameObject[] array = outsideLights;
			for (int i = 0; i < array.Length; i++)
			{
				array[i].SetActive(value: false);
			}
			floodLight.DisableKeyword("_EMISSION");
			GameManager.instance.HideCursor();
			yield return new WaitForSeconds(0.5f);
			middleLight.SetActive(value: true);
			tubeLight.SetActive(value: true);
			tubeLightMaterial.EnableKeyword("_EMISSION");
			lightSwitchBox.DisableKeyword("_EMISSION");
			lampMaterial2.SetFloat("_Brightness", 0f);
			lamp.SetActive(value: true);
			lampMaterial.EnableKeyword("_EMISSION");
			bedSideLamp.EnableKeyword("_EMISSION");
			bedSideLampLight.SetActive(value: true);
			yield return new WaitForSeconds(0.5f);
			middleLight.SetActive(value: false);
			tubeLight.SetActive(value: false);
			tubeLightMaterial.DisableKeyword("_EMISSION");
			lightSwitchBox.EnableKeyword("_EMISSION");
			lampMaterial2.SetFloat("_Brightness", 0f);
			lamp.SetActive(value: false);
			lampMaterial.DisableKeyword("_EMISSION");
			bedSideLamp.DisableKeyword("_EMISSION");
			bedSideLampLight.SetActive(value: false);
			yield return new WaitForSeconds(0.5f);
			middleLight.SetActive(value: true);
			tubeLight.SetActive(value: true);
			tubeLightMaterial.EnableKeyword("_EMISSION");
			lightSwitchBox.DisableKeyword("_EMISSION");
			lampMaterial2.SetFloat("_Brightness", 0f);
			lamp.SetActive(value: true);
			lampMaterial.EnableKeyword("_EMISSION");
			bedSideLamp.EnableKeyword("_EMISSION");
			bedSideLampLight.SetActive(value: true);
			yield return new WaitForSeconds(0.6f);
			middleLight.SetActive(value: false);
			tubeLight.SetActive(value: false);
			tubeLightMaterial.DisableKeyword("_EMISSION");
			lightSwitchBox.EnableKeyword("_EMISSION");
			lampMaterial2.SetFloat("_Brightness", 0f);
			lamp.SetActive(value: false);
			lampMaterial.DisableKeyword("_EMISSION");
			bedSideLamp.DisableKeyword("_EMISSION");
			bedSideLampLight.SetActive(value: false);
		}
	}

	public void Seq7FadeOut()
	{
		StartCoroutine(GameManager.instance.uIManager.FadeOutSeq7());
	}

	public void Seq7DrenchedSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq7Drenched"));
	}

	public void PeeStairsSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "PeeStairs"));
	}

	public void DisableStairBlocker()
	{
		seq8TriggerStopFromGoingUp.SetActive(value: false);
	}

	public void Seq8RunSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq8MakeARun"));
	}

	public IEnumerator StartBedConvoSeq8()
	{
		GameManager.instance.isConversing = true;
		BedConvoSeq8();
		yield return new WaitForSeconds(0.1f);
	}

	public void BedConvoSeq8()
	{
		GameManager.instance.phone.ClosePhone();
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		state = State.OnRadioBed;
		GameManager.instance.uIManager.StartDialogue("Seq8Connor");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		TurnOnRadioLight();
	}

	public void Seq8StandUpConvoConnor()
	{
		seq8ConnorConvo2Done = true;
		GameManager.instance.phone.ClosePhone();
		state = State.OnRadioStanding;
		GameManager.instance.uIManager.StartDialogue("Seq8StandUp");
		GameManager.instance.isConversing = true;
		GameManager.instance.ShowCursor();
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.enabled = false;
		TurnOnRadioLight();
	}

	public void TurnOffConnorLight()
	{
		otherTower.material = otherTowerOff;
	}

	public IEnumerator Seq8CultSeenSubs()
	{
		canMount = true;
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq8DidntKnow"), 5f);
		yield return new WaitForSeconds(5f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq8TakeEvidence"), 5f);
		yield return new WaitForSeconds(7f);
		if (inMountArea && !mounted)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "TakePhoto");
		}
	}

	public IEnumerator Seq8CultSeen()
	{
		yield return new WaitForSeconds(3f);
		bool exit = false;
		while (!exit)
		{
			Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(cultViewpoint.position);
			bool flag = vector.z > 0f && vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f;
			Debug.Log("bino.binocularsActive " + bino.binocularsActive + "fieldOfView " + GameManager.instance.fpCamera.fieldOfView + "cultCampOnScreen " + flag);
			if (bino.binocularsActive && GameManager.instance.fpCamera.fieldOfView < 12f && flag)
			{
				StartCoroutine(Seq8CultSeenSubs());
				cultNoticed.Play();
				exit = true;
			}
			yield return null;
		}
		yield return new WaitForSeconds(3f);
		seq8WhistleAS.Play();
	}

	public void Seq8Mount(bool inMount)
	{
		inMountArea = inMount;
		if (inMountArea && seq8CultSeen && !seq8FlashWentOff && canMount)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "TakePhoto");
		}
		if (!inMountArea && seq8CultSeen && canMount)
		{
			GameManager.instance.uIManager.controlsText.text = "";
		}
	}

	public void Seq8CultistEnableAndLookAt()
	{
		StartCoroutine(_Seq8CultistEnableAndLookAt());
		IEnumerator _Seq8CultistEnableAndLookAt()
		{
			colliderDownstairs.SetActive(value: false);
			cultNoticed.Stop();
			scaryViolinAS.Stop();
			cultistSeq8.gameObject.SetActive(value: true);
			seq8LookAtCultist = true;
			GameManager.instance.firstPersonController.enabled = false;
			pissedOffAS.Play();
			yield return new WaitForSeconds(5f);
			GameManager.instance.firstPersonController.enabled = true;
			seq8LookAtCultist = false;
			seq8LookAtCultistDone = true;
		}
	}

	public void DoorSlam()
	{
		doorSlamAS.clip = doorSlamClips[Random.Range(0, doorSlamClips.Length)];
		doorSlamAS.Play();
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, -148.6f), 0.05f);
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, closeZ), 0.05f).SetDelay(0.05f);
	}

	public void DoorSlamOpen()
	{
		door.transform.DOLocalRotate(new Vector3(-90f, 0f, openZ), 0.3f);
		doorOpenAS.Play();
		isDoorOpen = true;
		doorBreakOpenAS.Play();
		pissedOffAS.Stop();
	}

	public void EnterArea(int i)
	{
		switch (i)
		{
		case 0:
			area = Seq8Area.A;
			break;
		case 1:
			area = Seq8Area.B;
			break;
		case 2:
			area = Seq8Area.C;
			break;
		case 3:
			area = Seq8Area.D;
			break;
		case 4:
			area = Seq8Area.E;
			break;
		case 5:
			area = Seq8Area.F;
			break;
		case 6:
			area = Seq8Area.G;
			break;
		case 7:
			area = Seq8Area.H;
			break;
		case 8:
			area = Seq8Area.I;
			break;
		case 9:
			area = Seq8Area.J;
			break;
		case 10:
			area = Seq8Area.K;
			break;
		}
	}

	public void Seq8JumpscareInitialize()
	{
		seq8TriggerJumpScare = true;
		cultistSeq8.isChase = false;
		if (Vector3.Distance(GameManager.instance.playerFP.transform.position, cultistSeq8.transform.position) < 3f)
		{
			hauntingAS.clip = closeHunt;
			Seq8HuntTriggeredClose();
		}
		else
		{
			hauntingAS.clip = farHunt;
			Seq8HuntTriggeredFar();
		}
		GameManager.instance.isConversing = true;
	}

	public void Seq8HuntTriggeredFar()
	{
		StopAllCoroutines();
		cultistSeq8.StopAllCoroutines();
		seq8JumpscareChasing = false;
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		if (cultistSeq8.footstepsStairs.isPlaying)
		{
			isStairsFootstepsPlaying = true;
		}
		cultistSeq8.realizeAS.Play();
		cultistSeq8.whistlingAS.Stop();
		finalRunningAS.Stop();
		cultistSeq8.HideFlashLight();
		cultistSeq8.faceTarget = false;
		GameManager.instance.ambienceSeq8AudioSource.Stop();
		seq8JumpscareHaunting = true;
		cultistSeq8.StopWalking();
		seq8FarJumpscare = true;
		seq8WaitForFarScare = true;
		StartCoroutine(Seq8WaitForFarScare());
		cultistSeq8.navMeshAgent.speed = 0f;
		pissedOffAS.Stop();
		chaseUpstairsAS.Stop();
		cultistSeq8.runningOnGrassAS.Stop();
		cultistSeq8.runningOnStairsAS.Stop();
		cultistSeq8.sickle.SetActive(value: true);
	}

	public void Seq8HuntTriggeredClose()
	{
		StopAllCoroutines();
		cultistSeq8.StopAllCoroutines();
		seq8JumpscareChasing = false;
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		if (cultistSeq8.footstepsStairs.isPlaying)
		{
			isStairsFootstepsPlaying = true;
		}
		cultistSeq8.whistlingAS.Stop();
		cultistSeq8.HideFlashLight();
		cultistSeq8.faceTarget = false;
		GameManager.instance.ambienceSeq8AudioSource.Stop();
		seq8JumpscareHaunting = true;
		cultistSeq8.StopWalking();
		seq8FarJumpscare = true;
		seq8WaitForFarScare = true;
		cultistSeq8.navMeshAgent.speed = 0f;
		pissedOffAS.Stop();
		finalRunningAS.Stop();
		chaseUpstairsAS.Stop();
		cultistSeq8.runningOnGrassAS.Stop();
		cultistSeq8.runningOnStairsAS.Stop();
		cultistSeq8.sickle.SetActive(value: true);
		if (state == State.UnderBed)
		{
			cultistSeq8.isFacingUnderBed = true;
			cultistSeq8.LookAtPlayerUnderBed();
		}
		else
		{
			cultistSeq8.LookAtPlayer();
		}
		cultistSeq8.footstepsStairs.Pause();
		hauntingAS.loop = false;
		hauntingAS.Play();
		if (isStairsFootstepsPlaying)
		{
			cultistSeq8.footstepsStairs.Play();
		}
		seq8WaitForFarScare = false;
		cultistSeq8.UpdateHeadRig(cultistSeq8.head, 1f, 0.25f);
		sickleOnBeltSeq8.SetActive(value: false);
		sickleInHand.SetActive(value: true);
		if (!GameManager.instance.isDead)
		{
			StartCoroutine(EnableCameraShake());
			StartCoroutine(EnableCameraShakeUnderBed());
		}
	}

	private IEnumerator Seq8WaitForFarScare()
	{
		if (state == State.UnderBed)
		{
			cultistSeq8.isFacingUnderBed = true;
			cultistSeq8.LookAtPlayerUnderBed();
		}
		else
		{
			cultistSeq8.LookAtPlayer();
		}
		cultistSeq8.footstepsStairs.Pause();
		cultistSeq8.runningOnGrassAS.Stop();
		cultistSeq8.runningOnStairsAS.Stop();
		float timer = 0f;
		while (timer < 1f)
		{
			timer += Time.deltaTime;
			yield return null;
			if (state == State.UnderBed)
			{
				cultistSeq8.LookAtPlayerUnderBed();
			}
			else
			{
				cultistSeq8.LookAtPlayer();
			}
		}
		hauntingAS.loop = true;
		hauntingAS.Play();
		if (isStairsFootstepsPlaying)
		{
			cultistSeq8.footstepsStairs.Play();
		}
		seq8WaitForFarScare = false;
		cultistSeq8.UpdateHeadRig(cultistSeq8.head, 1f, 0.25f);
		sickleOnBeltSeq8.SetActive(value: false);
		sickleInHand.SetActive(value: true);
		if (!GameManager.instance.isDead)
		{
			StartCoroutine(EnableCameraShake());
			StartCoroutine(EnableCameraShakeUnderBed());
		}
	}

	private IEnumerator Seq8PerformJumpscareAtRun()
	{
		GameManager.instance.cameraShake.enabled = false;
		cultistSeq8.footstepsStairs.Stop();
		jumpscareLight.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		GameManager.instance.isDead = true;
		GameManager.instance.phone.ClosePhone();
		GameManager.instance.phone.enabled = false;
		anomaly.enabled = true;
		blurFocus.enabled = true;
		distortionDream.enabled = true;
		realVHS.enabled = true;
		filmGrain.enabled = true;
		bloodPlus.enabled = true;
		GameManager.instance.firstPersonController.enabled = false;
		cultistSeq8.JumpScarePose();
		cultistSeq8.footstepsStairs.Stop();
		cultistSeq8.footstepsInside.Stop();
		cultistSeq8.runningOnGrassAS.Stop();
		cultistSeq8.runningOnStairsAS.Stop();
		yield return new WaitForSeconds(0.1f);
		glitchBeforeQuitAS.Play();
		heartBeatAS.Play();
		cultistSeq8.JumpscareMove();
		cultistSeq8.knifeStabAS.Play();
		yield return new WaitForSeconds(0.1f);
		guyScreamAS.Play();
		yield return new WaitForSeconds(10f);
		GameManager.instance.Death();
	}

	private IEnumerator Seq8PerformJumpscareUnderBed()
	{
		cameraShakeUnderBed.enabled = false;
		cultistSeq8.footstepsStairs.Stop();
		jumpScareLightUnderBed.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		GameManager.instance.isDead = true;
		GameManager.instance.phone.ClosePhone();
		GameManager.instance.phone.enabled = false;
		anomalyUnderBed.enabled = true;
		blurFocusUnderBed.enabled = true;
		distortionDreamUnderBed.enabled = true;
		realVHSUnderBed.enabled = true;
		filmGrainUnderBed.enabled = true;
		bloodPlusUnderBed.enabled = true;
		movingCamUnderBed.enabled = false;
		fovZoomUnderBed.enabled = false;
		cultistSeq8.JumpScarePoseUnderBed();
		cultistSeq8.footstepsStairs.Stop();
		cultistSeq8.footstepsInside.Stop();
		yield return new WaitForSeconds(0.1f);
		glitchBeforeQuitAS.Play();
		heartBeatAS.Play();
		cultistSeq8.knifeStabAS.Play();
		yield return new WaitForSeconds(0.1f);
		guyScreamAS.Play();
		yield return new WaitForSeconds(10f);
		GameManager.instance.Death();
	}

	private IEnumerator EnableCameraShakeUnderBed()
	{
		yield return new WaitForSeconds(0.2f);
		if (!GameManager.instance.isDead)
		{
			cameraShakeUnderBed.enabled = true;
		}
	}

	public void LookAtCultist(float duration)
	{
		StartCoroutine(_LookAtCultist(duration));
		IEnumerator _LookAtCultist(float seconds)
		{
			seq8LookAtCultist = true;
			GameManager.instance.firstPersonController.enabled = false;
			yield return new WaitForSeconds(seconds);
			seq8LookAtCultist = false;
			GameManager.instance.firstPersonController.enabled = true;
		}
	}

	public void Seq8TriggerChase()
	{
		StartCoroutine(_Seq8TriggerChase());
		IEnumerator _Seq8TriggerChase()
		{
			seq8JumpscareChaseRealise = true;
			cultistSeq8.realizeAS.Play();
			cultistSeq8.LookAtPlayer();
			float timer = 0f;
			while (timer < 1f)
			{
				timer += Time.deltaTime;
				cultistSeq8.LookAtPlayer();
				yield return null;
			}
			seq8JumpscareChasing = true;
			cultistSeq8.isChase = true;
			cultistSeq8.GoToJ1Early();
			cultistSeq8.UpdateHeadRig(cultistSeq8.head, 0f, 0.5f);
			cultistSeq8.runningOnStairsAS.Play();
			seq8TriggerCulsistRunningSounds.SetActive(value: true);
			LookAtCultist(1f);
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ShiftToSprint");
			seq8ShiftSubOn = true;
			StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 1f, 0f));
			foreach (FirstPersonController.GroundType groundType in GameManager.instance.firstPersonController.GroundTypes)
			{
				groundType.sprintSpeed = 3f;
			}
			GameManager.instance.firstPersonController.GroundTypes[3].sprintSpeed = 3.1f;
			GameManager.instance.firstPersonController.GroundTypes[4].sprintSpeed = 3.1f;
			GameManager.instance.firstPersonController.sprintSpeed = 3f;
			GameManager.instance.firstPersonController.sprintBobSpeed = 20f;
			GameManager.instance.firstPersonController.sprintBobAmount = 0.03f;
			GameManager.instance.firstPersonController.iSprintBobSpeed = 20f;
			GameManager.instance.firstPersonController.iSprintBobAmount = 0.03f;
			chaseUpstairsAS.Play();
			cultistSeq8.isGoingToX = false;
			cultistSeq8.isAtX = false;
		}
	}

	public void StopChase()
	{
		seq8JumpscareChasing = false;
		GameManager.instance.firstPersonController.GroundTypes[1].sprintSpeed = 3.5f;
		GameManager.instance.firstPersonController.GroundTypes[3].sprintSpeed = 3.5f;
		GameManager.instance.firstPersonController.GroundTypes[4].sprintSpeed = 3.5f;
		cultistSeq8.GoToJ1();
	}

	public void HeartBeatAndNoAmb()
	{
		horrorHeartBeatAS.volume = 0f;
		horrorHeartBeatAS.Play();
		StartCoroutine(FadeAudioSource.StartFade(GameManager.instance.watchTowerManager.horrorHeartBeatAS, 3f, 0.5f));
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 1f, -80f));
	}

	public void HeartBeatStopAndAmb()
	{
		if (!seq8JumpscareHaunting && !seq8JumpscareHaunting2)
		{
			StartCoroutine(WaitHeartBeatStopAndAmb());
		}
	}

	private IEnumerator WaitHeartBeatStopAndAmb()
	{
		if (!seq8JumpscareHaunting && !seq8JumpscareHaunting2 && !seq8FarJumpscare)
		{
			reliefAS.Play();
		}
		yield return new WaitForSeconds(2f);
		if (!seq8JumpscareHaunting && !seq8JumpscareHaunting2)
		{
			StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 1f, -5f));
			StartCoroutine(FadeAudioSource.FadeToZeroAndReset(GameManager.instance.watchTowerManager.horrorHeartBeatAS, 1f));
		}
		yield return new WaitForSeconds(3f);
		if (!seq8JumpscareHaunting && !seq8JumpscareHaunting2 && !seq8FarJumpscare)
		{
			postReliefAS.volume = 0f;
			postReliefAS.Play();
			StartCoroutine(FadeAudioSource.StartFade(postReliefAS, 1f, 1f));
		}
		GameManager.instance.firstPersonController.GroundTypes[1].sprintSpeed = 4f;
		GameManager.instance.firstPersonController.GroundTypes[3].sprintSpeed = 4f;
		GameManager.instance.firstPersonController.GroundTypes[4].sprintSpeed = 4f;
	}

	public void CrowdJumpScare()
	{
		finalRunningAS.Stop();
		postReliefAS.Stop();
		CultistCrowdSeq8[] array = cultistCrowd;
		foreach (CultistCrowdSeq8 obj in array)
		{
			obj.gameObject.SetActive(value: true);
			obj.UpdateHeadRig(obj.head, 1f, 0.25f);
		}
	}

	public void CrowdMoveToPlayer()
	{
		CultistCrowdSeq8[] array = cultistCrowd;
		foreach (CultistCrowdSeq8 obj in array)
		{
			obj.FollowPlayer();
			obj.followPlayer = true;
		}
	}

	public void Seq8HuntTriggeredCrowd()
	{
		StopAllCoroutines();
		cultistSeq8.StopAllCoroutines();
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		if (cultistSeq8.footstepsStairs.isPlaying)
		{
			isStairsFootstepsPlaying = true;
		}
		GameManager.instance.ambienceSeq8AudioSource.Stop();
		cultistCrowdAttacker.StopWalking();
		Seq8WaitForFarScareCrowd();
		cultistSeq8.navMeshAgent.speed = 0f;
		pissedOffAS.Stop();
		chaseUpstairsAS.Stop();
	}

	public void Seq8WaitForFarScareCrowd()
	{
		cultistCrowdAttacker.LookAtPlayer();
		hauntingAS.loop = true;
		hauntingAS.Play();
		cultistCrowdAttacker.UpdateHeadRig(cultistCrowdAttacker.head, 1f, 0.25f);
		cultistCrowdAttacker.FollowPlayer();
		cultistCrowdAttacker.followPlayer = true;
		cultistCrowdAttacker.sickle.SetActive(value: true);
		seq8JumpscareHaunting2 = true;
		if (!GameManager.instance.isDead)
		{
			StartCoroutine(EnableCameraShakeUnderBed());
		}
	}

	private IEnumerator Seq8PerformJumpscareAtRunCrowd()
	{
		GameManager.instance.cameraShake.enabled = false;
		jumpscareLight.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		GameManager.instance.isDead = true;
		GameManager.instance.phone.ClosePhone();
		GameManager.instance.phone.enabled = false;
		anomaly.enabled = true;
		blurFocus.enabled = true;
		distortionDream.enabled = true;
		realVHS.enabled = true;
		filmGrain.enabled = true;
		bloodPlus.enabled = true;
		GameManager.instance.firstPersonController.enabled = false;
		cultistCrowdAttacker.JumpScarePose();
		cultistCrowdAttacker.grassRunAS.Stop();
		yield return new WaitForSeconds(0.1f);
		glitchBeforeQuitAS.Play();
		heartBeatAS.Play();
		cultistCrowdAttacker.JumpscareMove();
		cultistCrowdAttacker.knifeStabAS.Play();
		yield return new WaitForSeconds(0.1f);
		guyScreamAS.Play();
		yield return new WaitForSeconds(10f);
		GameManager.instance.Death();
	}

	public void TriggerOutro()
	{
		StartCoroutine(GameManager.instance.uIManager.FadeOutSeq8());
	}

	public void ConversationConnorNoTime()
	{
		if (state == State.OnChair)
		{
			firstRadioConversationDone = true;
			state = State.OnRadio;
			GameManager.instance.onComputer = false;
			GameManager.instance.uIManager.computerUI.gameObject.SetActive(value: false);
			GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
			movingCam.enabled = false;
			fovZoom.enabled = false;
			GameManager.instance.uIManager.controlsText.text = "";
			GameManager.instance.ShowCursor();
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("Radiostart");
			toTriggerStoveConvo = true;
			repeatStoveConvo = true;
			TurnOnRadioLight();
		}
	}

	public void Seq6StartTesting()
	{
		seq6Temp = Random.Range(54f, 59f);
		seq6Temp *= 10f;
		seq6Temp = (int)seq6Temp;
		seq6Temp /= 10f;
		seq6Wind = Random.Range(21, 28);
		SetTemperatureAtStart(seq6Temp);
		wind.WindSpeed = 120f;
		state = State.OutsideUpstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].OpenAtStart();
		}
		array = towerSunBlindsSeq6Close;
		foreach (TowerSunBlind obj in array)
		{
			obj.CloseAtStart();
			obj.GetComponent<BoxCollider>().enabled = false;
		}
		isLocked = false;
		isLightOn = true;
		isDoorOpen = false;
		seq3InsideFirstTime = true;
		middleLight.SetActive(value: true);
		tubeLight.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", -16f);
		windTowerAS.volume = windOutsideVolume;
		lightSwitchBox.DisableKeyword("_EMISSION");
		lamp.SetActive(value: true);
		lampMaterial.DisableKeyword("_EMISSION");
		lampMaterial2.SetFloat("_Brightness", 3.23f);
		radioScreenMaterial.EnableKeyword("_EMISSION");
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOnY, 0f), 0.3f);
		otherTower.material = otherTowerOn;
		tubeLightMaterial.EnableKeyword("_EMISSION");
		fireAS.Stop();
		fireLight.SetActive(value: false);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar7PM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(17.100006f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(67.9f, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.objectsParent.SetActive(value: false);
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: false);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.reportDone = false;
		anemometer.GlowOffInstant();
		flarePS.gameObject.SetActive(value: true);
		flareAS.gameObject.SetActive(value: true);
		cheese.SetActive(value: false);
		pasta.SetActive(value: false);
		pepperoni.SetActive(value: false);
		sauce.SetActive(value: false);
		tomato.SetActive(value: false);
		woodStorage.GetComponent<BoxCollider>().enabled = true;
		canPickUpWood = true;
		casseroleDay1.SetActive(value: false);
		knife.SetActive(value: false);
		board.SetActive(value: false);
		casserole.gameObject.SetActive(value: true);
		casserole.transform.parent = casseroleParentInsideFridge;
		casserole.transform.localPosition = Vector3.zero;
		casserole.transform.localEulerAngles = Vector3.zero;
		casserole.HalfEaten();
		casserole.isCold = true;
		GameManager.instance.firstPersonController.crouchHeight = 1.5f;
		GameManager.instance.firstPersonController.crouchingCenter.y = 0.15f;
		state = State.OutsideDownstairs;
		GameManager.instance.uIManager.controlsText.text = "";
		seq6FoodEaten = true;
		seq6ReportDone = true;
		array2 = seq6Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		ResetStove();
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
	}

	public void Seq8StartOutside()
	{
		seq8Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq8Temp *= 10f;
		seq8Temp = (int)seq8Temp;
		seq8Temp /= 10f;
		seq8Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq8Temp);
		state = State.OutsideUpstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windInsideVolume = 0.1f;
		windOutsideVolume = 0.25f;
		windTowerAS.volume = windInsideVolume;
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		playerInBed.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCam.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		woodpileLater.SetActive(value: true);
		lampMaterial2.SetFloat("_Brightness", 0f);
		middleLight.SetActive(value: false);
		wind.WindSpeed = 20f;
		wind.Turbulence = 1f;
		seq8TriggerTurnOffConnorLight.SetActive(value: true);
		colliderDownstairs.SetActive(value: true);
		cultCamp.SetActive(value: true);
		seq8PictureMode.gameObject.SetActive(value: true);
		GameManager.instance.ambienceAudioSource.Stop();
		GameManager.instance.ambienceSeq8AudioSource.Play();
		seq8ConnorConvo1Done = true;
		seq8ConnorConvo2Done = true;
		GameManager.instance.itemPickUp.BinoInHandFps();
		seq8TriggerMount.SetActive(value: true);
		array2 = seq8Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
	}

	public void Seq8StartAfterFlash()
	{
		seq8Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq8Temp *= 10f;
		seq8Temp = (int)seq8Temp;
		seq8Temp /= 10f;
		seq8Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq8Temp);
		state = State.OutsideUpstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windInsideVolume = 0.1f;
		windOutsideVolume = 0.25f;
		windTowerAS.volume = windInsideVolume;
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		playerInBed.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCam.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		woodpileLater.SetActive(value: true);
		lampMaterial2.SetFloat("_Brightness", 0f);
		middleLight.SetActive(value: false);
		wind.WindSpeed = 20f;
		wind.Turbulence = 1f;
		seq8TriggerTurnOffConnorLight.SetActive(value: true);
		colliderDownstairs.SetActive(value: true);
		cultCamp.SetActive(value: true);
		if (PlayerPrefs.GetInt("CamperDead", 0) == 1)
		{
			deadGuy.SetActive(value: true);
		}
		seq8PictureMode.gameObject.SetActive(value: true);
		GameManager.instance.ambienceAudioSource.Stop();
		GameManager.instance.ambienceSeq8AudioSource.Play();
		seq8ConnorConvo1Done = true;
		seq8ConnorConvo2Done = true;
		GameManager.instance.itemPickUp.BinoInHandFps();
		seq8TriggerMount.SetActive(value: true);
		seq8CultSeen = true;
		seq8FlashWentOff = true;
		seq8TriggerLookAtCultist.SetActive(value: true);
		array2 = seq8Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
	}

	public void Seq8StartCultistAtX()
	{
		seq8Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq8Temp *= 10f;
		seq8Temp = (int)seq8Temp;
		seq8Temp /= 10f;
		seq8Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq8Temp);
		state = State.OutsideUpstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windInsideVolume = 0.1f;
		windOutsideVolume = 0.25f;
		windTowerAS.volume = windInsideVolume;
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		playerInBed.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCam.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		woodpileLater.SetActive(value: true);
		lampMaterial2.SetFloat("_Brightness", 0f);
		middleLight.SetActive(value: false);
		wind.WindSpeed = 20f;
		wind.Turbulence = 1f;
		seq8TriggerTurnOffConnorLight.SetActive(value: true);
		colliderDownstairs.SetActive(value: true);
		cultCamp.SetActive(value: true);
		if (PlayerPrefs.GetInt("CamperDead", 0) == 1)
		{
			deadGuy.SetActive(value: true);
		}
		seq8PictureMode.gameObject.SetActive(value: true);
		GameManager.instance.ambienceAudioSource.Stop();
		GameManager.instance.ambienceSeq8AudioSource.Play();
		seq8ConnorConvo1Done = true;
		seq8ConnorConvo2Done = true;
		GameManager.instance.itemPickUp.BinoInHandFps();
		seq8TriggerMount.SetActive(value: false);
		seq8CultSeen = true;
		seq8FlashWentOff = true;
		seq8TriggerLookAtCultist.SetActive(value: false);
		cultistSeq8.transform.position = cultistSeq8.xWaypoint.position;
		cultistSeq8.gameObject.SetActive(value: true);
		cultistSeq8.animator.SetInteger("State", 0);
		cultistSeq8.isAtX = true;
		cultistSeq8.HideFlashLight();
		cultistSeq8.StartAtX();
		seq8JumpscareChaseRealise = false;
		seq8LookAtCultistDone = true;
		seq8TriggerJumpScare = false;
		colliderDownstairs.SetActive(value: false);
		seq8TriggerCulsistDownstairsSounds.SetActive(value: true);
		array2 = seq8Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
	}

	public void Seq8StartPortaPotty()
	{
		seq8Temp = Random.Range(GameManager.instance.seq1MinTemp, GameManager.instance.seq1MaxTemp);
		seq8Temp *= 10f;
		seq8Temp = (int)seq8Temp;
		seq8Temp /= 10f;
		seq8Wind = (int)Random.Range(GameManager.instance.seq1MinWind, GameManager.instance.seq1MaxWind);
		SetTemperatureAtStart(seq8Temp);
		state = State.OutsideDownstairs;
		TowerSunBlind[] array = towerSunBlinds;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].CloseAtStart();
		}
		isLocked = false;
		isLightOn = false;
		isDoorOpen = false;
		tubeLight.SetActive(value: false);
		lightSwitch.transform.DOLocalRotate(new Vector3(0f, lightSwitchOffY, 0f), 0.3f);
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		windInsideVolume = 0.1f;
		windOutsideVolume = 0.25f;
		windTowerAS.volume = windInsideVolume;
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.firstPersonController.transform.eulerAngles = new Vector3(0f, 17.91f, 0f);
		bedMovingCam.enabled = false;
		bedFovZoom.enabled = false;
		playerInBed.transform.localEulerAngles = new Vector3(0f, 30f, 0f);
		bedMovingCam.transform.localEulerAngles = new Vector3(-90f, 0f, 0f);
		bedSideLamp.EnableKeyword("_EMISSION");
		bedSideLampLight.SetActive(value: true);
		tubeLightMaterial.DisableKeyword("_EMISSION");
		lightSwitchBox.EnableKeyword("_EMISSION");
		fireStove.Play(withChildren: true);
		fireAS.Play();
		fireLight.SetActive(value: true);
		isStoveOpen = false;
		GameManager.instance.uIManager.computerManager.taskbar3AM.gameObject.SetActive(value: true);
		GameObject[] array2 = seq1Subs;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: false);
		}
		clockArmHour.localEulerAngles = new Vector3(seq2ClockHour, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		clockArmMinute.localEulerAngles = new Vector3(seq2ClockMinute, clockArmHour.localEulerAngles.y, clockArmHour.localEulerAngles.z);
		isGeneratorOn = true;
		redLight.SetActive(value: false);
		greenLight.SetActive(value: true);
		lamp.SetActive(value: true);
		lampMaterial.EnableKeyword("_EMISSION");
		radioScreenMaterial.EnableKeyword("_EMISSION");
		shedLight.SetActive(value: true);
		shedLightMaterial.EnableKeyword("_EMISSION");
		lightSwitchShed.transform.DOLocalRotate(new Vector3(0f, 6.825f, 0f), 0.3f);
		isShedLightOn = true;
		generatorRunningAS.Play();
		radio.StopAtStart();
		ovenMaterial.DisableKeyword("_EMISSION");
		casseroleDay1.SetActive(value: true);
		knife.SetActive(value: true);
		board.SetActive(value: true);
		casserole.gameObject.SetActive(value: false);
		anemometer.GlowOffInstant();
		woodpileLater.SetActive(value: true);
		lampMaterial2.SetFloat("_Brightness", 0f);
		middleLight.SetActive(value: false);
		wind.WindSpeed = 20f;
		wind.Turbulence = 1f;
		seq8TriggerTurnOffConnorLight.SetActive(value: true);
		colliderDownstairs.SetActive(value: true);
		cultCamp.SetActive(value: true);
		if (PlayerPrefs.GetInt("CamperDead", 0) == 1)
		{
			deadGuy.SetActive(value: true);
		}
		seq8PictureMode.gameObject.SetActive(value: true);
		GameManager.instance.ambienceAudioSource.Stop();
		GameManager.instance.ambienceSeq8AudioSource.Play();
		seq8ConnorConvo1Done = true;
		seq8ConnorConvo2Done = true;
		GameManager.instance.itemPickUp.BinoInHandFps();
		seq8TriggerMount.SetActive(value: false);
		seq8CultSeen = true;
		seq8FlashWentOff = true;
		seq8TriggerLookAtCultist.SetActive(value: false);
		cultistSeq8.transform.position = cultistSeq8.portaPottyStartPos.position;
		cultistSeq8.gameObject.SetActive(value: true);
		cultistSeq8.animator.SetInteger("State", 10);
		cultistSeq8.HideFlashLight();
		cultistSeq8.GoToJ1();
		seq8JumpscareChaseRealise = false;
		seq8LookAtCultistDone = true;
		seq8TriggerJumpScare = false;
		colliderDownstairs.SetActive(value: false);
		StartCoroutine(portaPotty.waitRelease(closing: true));
		portaPotty.wait = true;
		portaPotty.playerHiddenInside = true;
		seq8TriggerCulsistDownstairsSounds.SetActive(value: true);
		array2 = runningSoundTriggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		foreach (FirstPersonController.GroundType groundType in GameManager.instance.firstPersonController.GroundTypes)
		{
			groundType.sprintSpeed = 3f;
		}
		GameManager.instance.firstPersonController.GroundTypes[3].sprintSpeed = 3f;
		GameManager.instance.firstPersonController.sprintSpeed = 3f;
		GameManager.instance.firstPersonController.sprintBobSpeed = 20f;
		GameManager.instance.firstPersonController.sprintBobAmount = 0.03f;
		array2 = seq8Triggers;
		for (int i = 0; i < array2.Length; i++)
		{
			array2[i].SetActive(value: true);
		}
		foreach (GameObject message in GameManager.instance.uIManager.notifSystem.list[0].messages)
		{
			message.SetActive(value: true);
		}
		foreach (GameObject message2 in GameManager.instance.uIManager.notifSystem.list[1].messages)
		{
			message2.SetActive(value: true);
		}
	}
}
