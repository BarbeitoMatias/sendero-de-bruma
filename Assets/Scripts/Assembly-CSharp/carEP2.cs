using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class carEP2 : MonoBehaviour
{
	private float horizontalInput;

	private float verticalInput;

	[SerializeField]
	private float currentMotorForce;

	public float motorForce;

	public float reverseMotorForce = 2f;

	public float accelerateValue;

	public float speed;

	public Transform steeringHandle;

	private bool inBreaking;

	private bool canGetOut;

	private bool initiateCarControls;

	private Image blackPanel;

	private float blackFadeTime = 1f;

	public GameObject mainPlayer;

	public GameObject carPlayer;

	private TextMeshProUGUI controlsText;

	private Rigidbody carRB;

	public Transform getOutHere;

	public Transform speedPointer;

	private float distance;

	private Ray ray;

	[HideInInspector]
	public bool inCar;

	private bool canDrive;

	private bool engineStartPlay;

	private bool breakdownLightsCalled;

	public Transform bonnet;

	public Transform carBreakdownRestT;

	public ParticleSystem batterySmoke;

	private float headLightsMaxIntensity;

	private int startTriesAtBreakdown;

	public Material carBody;

	public GameObject breakdownLights;

	public GameObject playerPurse;

	public bool lowFuel;

	[Header("HEAD LIGHTS")]
	public float headLightsGetOutIntensity = 1f;

	public bool lightsOffWhenOut;

	private bool hitCooldown;

	private bool turnOnLightWhenEnter;

	public Light light1;

	public Light light2;

	[Header("CAR POINTS (TEST ONLY)")]
	public bool startPoint;

	public bool lowFuelPoint;

	public bool gasStationPoint;

	public bool handCarPoint;

	public bool bridgeCarPoint;

	public bool breakdownCarPoint;

	public Transform StartPointT;

	public Transform lowFuelPointT;

	public Transform gasStationPointT;

	public Transform handCarPointT;

	public Transform bridgeCarPointT;

	public Transform breakdownCarPointT;

	[Header("AUDIO CLIPS")]
	public AudioSource acclerateAudiosource;

	public AudioSource idleAudiosource;

	public AudioSource handbreakAudiosource;

	public AudioSource carHitAS;

	public AudioSource engineStartAS;

	public AudioSource eerieAS;

	public AudioClip carAcclerateSound;

	public AudioClip carIdleSound;

	public AudioClip carDoorSound;

	public AudioClip handbreakSound;

	public AudioClip engineStartSound;

	public AudioClip engineFailStart;

	public AudioClip eerieSound;

	public float handelingFactor = 3f;

	public TMP_Text toDriveControlsText;

	private bool startDelayDone;

	private void Start()
	{
		carRB = GetComponent<Rigidbody>();
		blackPanel = GameObject.FindGameObjectWithTag("BlackPanel").GetComponent<Image>();
		controlsText = GameObject.FindGameObjectWithTag("ControlsText").GetComponent<TextMeshProUGUI>();
		StartCoroutine(CalcSpeed());
		startDelayDone = true;
		headLightsMaxIntensity = light1.intensity;
		batterySmoke.Stop();
		HeadLightsOn();
		toDriveControlsText.enabled = false;
	}

	private void OnEnable()
	{
	}

	private void OnDisable()
	{
	}

	private void SceneStarted()
	{
		inCar = true;
		canDrive = true;
		base.gameObject.tag = "Car";
		canGetOut = true;
		toDriveControlsText.enabled = true;
		StartCoroutine(ClearControlsText());
		if (startPoint)
		{
			base.transform.position = StartPointT.position;
		}
		if (lowFuelPoint)
		{
			base.transform.position = lowFuelPointT.position;
		}
		if (gasStationPoint)
		{
			base.transform.position = gasStationPointT.position;
			base.transform.rotation = gasStationPointT.rotation;
			motorForce = 9f;
		}
		if (handCarPoint)
		{
			base.transform.position = handCarPointT.position;
			base.transform.rotation = handCarPointT.rotation;
			motorForce = 9f;
		}
		if (bridgeCarPoint)
		{
			base.transform.position = bridgeCarPointT.position;
			base.transform.rotation = bridgeCarPointT.rotation;
			motorForce = 9f;
		}
		if (breakdownCarPoint)
		{
			base.transform.position = breakdownCarPointT.position;
			base.transform.rotation = breakdownCarPointT.rotation;
			motorForce = 6.7f;
		}
		acclerateAudiosource.volume = 0f;
		currentMotorForce = 6f;
		StartCoroutine(initiateCarControlsWait());
	}

	private IEnumerator initiateCarControlsWait()
	{
		yield return new WaitForSeconds(3f);
		initiateCarControls = true;
	}

	private void FixedUpdate()
	{
		if (canDrive)
		{
			GetInput();
			HandleSteer();
			AccelerateMotor();
			HandleMotor();
		}
	}

	private void Update()
	{
		if (currentMotorForce > 3f && speed < 10f && initiateCarControls)
		{
			currentMotorForce = 0f;
			carHitAS.Play();
			hitCooldown = true;
			StartCoroutine(HitCoolDown());
		}
		if (currentMotorForce > -0.3f && currentMotorForce < 1f)
		{
			if (!canGetOut)
			{
				canGetOut = true;
			}
		}
		else if (canGetOut)
		{
			controlsText.text = "";
			_ = (double)currentMotorForce;
			_ = 0.3;
			canGetOut = false;
		}
		if (canGetOut && inCar && Input.GetKeyDown(KeyCode.Space))
		{
			StartCoroutine(GetOut());
		}
		distance = Vector3.Distance(base.transform.position, mainPlayer.transform.position);
		ray = Camera.main.ScreenPointToRay(Input.mousePosition);
		if (Input.GetButtonDown("Fire1") && distance < 4f && Physics.Raycast(ray, out var hitInfo) && hitInfo.collider.gameObject == base.gameObject && !inCar)
		{
			CarClicked();
		}
	}

	private void CarClicked()
	{
		if (PlayerPrefs.GetInt("LogsSettled") == 1)
		{
			StartCoroutine(GetIn());
		}
		else if (PlayerPrefs.GetInt("LogMoved") != 1 && (PlayerPrefs.GetInt("NorwoodAlert") != 1 || lowFuel || PlayerPrefs.GetInt("ItemBought") != 0))
		{
			StartCoroutine(GetIn());
		}
	}

	private IEnumerator GetIn()
	{
		blackPanel.CrossFadeAlpha(1f, blackFadeTime, ignoreTimeScale: true);
		inCar = true;
		yield return new WaitForSeconds(blackFadeTime + 0.5f);
		canDrive = true;
		if (turnOnLightWhenEnter)
		{
			if (turnOnLightWhenEnter)
			{
				light1.intensity = headLightsMaxIntensity;
				light2.intensity = headLightsMaxIntensity;
				HeadLightsOn();
			}
			else
			{
				light1.intensity = headLightsMaxIntensity;
				light2.intensity = headLightsMaxIntensity;
			}
			turnOnLightWhenEnter = false;
		}
		handbreakAudiosource.clip = carDoorSound;
		if ((bool)handbreakAudiosource)
		{
			handbreakAudiosource.Play();
		}
		mainPlayer.SetActive(value: false);
		carPlayer.SetActive(value: true);
		base.gameObject.tag = "Car";
		canGetOut = true;
		playerPurse.SetActive(value: true);
		blackPanel.CrossFadeAlpha(0f, blackFadeTime, ignoreTimeScale: true);
		verticalInput = 0f;
		horizontalInput = 0f;
	}

	private IEnumerator GetOut()
	{
		inCar = false;
		startDelayDone = false;
		canDrive = false;
		blackPanel.CrossFadeAlpha(1f, blackFadeTime, ignoreTimeScale: true);
		handbreakAudiosource.clip = handbreakSound;
		if ((bool)handbreakAudiosource)
		{
			handbreakAudiosource.Play();
		}
		yield return new WaitForSeconds(blackFadeTime + 0.5f);
		playerPurse.SetActive(value: false);
		if (startTriesAtBreakdown >= 2)
		{
			bonnet.transform.localEulerAngles = new Vector3(-45f, 0f, 0f);
			base.transform.position = carBreakdownRestT.position;
			base.transform.rotation = carBreakdownRestT.rotation;
		}
		if (light1.enabled)
		{
			if (lightsOffWhenOut)
			{
				HeadLightsOff();
			}
			else
			{
				light1.intensity = headLightsGetOutIntensity;
				light2.intensity = headLightsGetOutIntensity;
			}
			turnOnLightWhenEnter = true;
		}
		if (breakdownLightsCalled)
		{
			HeadLightsOff();
			carBody.SetColor("_EmissionColor", Color.white);
		}
		mainPlayer.transform.position = getOutHere.position;
		mainPlayer.transform.eulerAngles = new Vector3(0f, getOutHere.eulerAngles.y, 0f);
		carPlayer.SetActive(value: false);
		mainPlayer.SetActive(value: true);
		engineStartPlay = true;
		base.gameObject.tag = "Clickable";
		controlsText.text = "";
		blackPanel.CrossFadeAlpha(0f, blackFadeTime, ignoreTimeScale: true);
		if (PlayerPrefs.GetInt("LogsNoticed") == 1 && PlayerPrefs.GetInt("LogMoved") == 0)
		{
			StartCoroutine(BarrierNoticeSubs());
		}
	}

	public void HeadLightsOff()
	{
		light1.enabled = false;
		light2.enabled = false;
		carBody.SetColor("_EmissionColor", Color.black);
	}

	public void HeadLightsOn()
	{
		light1.enabled = true;
		light2.enabled = true;
		carBody.SetColor("_EmissionColor", Color.white);
	}

	private IEnumerator BarrierNoticeSubs()
	{
		yield return new WaitForSeconds(4f);
	}

	private void HandleSteer()
	{
		float num = horizontalInput * currentMotorForce * handelingFactor;
		float num2 = horizontalInput * Mathf.Abs(currentMotorForce) * 3f;
		Quaternion quaternion = Quaternion.Euler(base.transform.up * num * Time.fixedDeltaTime);
		carRB.MoveRotation(carRB.rotation * quaternion);
		Quaternion b = Quaternion.Euler(steeringHandle.localRotation.x, steeringHandle.localRotation.y, num2 * -3f);
		steeringHandle.localRotation = Quaternion.Lerp(steeringHandle.localRotation, b, 6f * Time.fixedDeltaTime);
	}

	private void AccelerateMotor()
	{
		if (currentMotorForce < motorForce * verticalInput)
		{
			currentMotorForce += accelerateValue * Time.fixedDeltaTime;
		}
		else
		{
			currentMotorForce -= accelerateValue * Time.fixedDeltaTime;
		}
		if (currentMotorForce > reverseMotorForce * -1f)
		{
			currentMotorForce -= accelerateValue * 2f * Time.fixedDeltaTime;
		}
		if (currentMotorForce > 0f)
		{
			currentMotorForce -= accelerateValue * Time.fixedDeltaTime;
		}
		else if (currentMotorForce < 0f)
		{
			currentMotorForce += accelerateValue * Time.fixedDeltaTime;
		}
	}

	private void HandleMotor()
	{
		Vector3 vector = base.transform.forward * currentMotorForce * Time.fixedDeltaTime;
		HandleSpeedPointer();
		carRB.MovePosition(base.transform.position + vector);
	}

	private void HandleSpeedPointer()
	{
		Quaternion b = Quaternion.Euler(speedPointer.localRotation.x, speedPointer.localRotation.y, -96.5f - speed);
		speedPointer.localRotation = Quaternion.Lerp(speedPointer.localRotation, b, 2f * Time.fixedDeltaTime);
	}

	private IEnumerator CalcSpeed()
	{
		bool isPlaying = true;
		while (isPlaying)
		{
			Vector3 prevPos = base.transform.position;
			yield return new WaitForFixedUpdate();
			speed = Vector3.Distance(base.transform.position, prevPos) / Time.fixedDeltaTime * 10f;
		}
	}

	private IEnumerator ClearControlsText()
	{
		yield return new WaitForSeconds(5f);
		toDriveControlsText.enabled = false;
		toDriveControlsText.gameObject.SetActive(value: false);
	}

	private void GetInput()
	{
		if (startDelayDone)
		{
			horizontalInput = Input.GetAxis("Horizontal");
			verticalInput = Input.GetAxis("Vertical");
			inBreaking = Input.GetKey(KeyCode.Space);
		}
		float axis = Input.GetAxis("Vertical");
		if (!engineStartPlay)
		{
			return;
		}
		if (PlayerPrefs.GetInt("LogsSettled") == 1)
		{
			if (Input.GetKeyDown(KeyCode.W))
			{
				engineStartAS.clip = engineFailStart;
				carBody.SetColor("_EmissionColor", Color.black);
				engineStartAS.Play();
				if (startTriesAtBreakdown == 0)
				{
					StartCoroutine(PlaySmoke());
				}
				else
				{
					_ = startTriesAtBreakdown;
					_ = 1;
				}
				startTriesAtBreakdown++;
			}
			if (!engineStartAS.isPlaying)
			{
				light1.intensity = headLightsMaxIntensity;
				light2.intensity = headLightsMaxIntensity;
				carBody.SetColor("_EmissionColor", Color.white);
			}
			else
			{
				light1.intensity = headLightsGetOutIntensity;
				light2.intensity = headLightsGetOutIntensity;
			}
		}
		else if (axis > 0f)
		{
			engineStartAS.clip = engineStartSound;
			engineStartAS.Play();
			light1.intensity = headLightsGetOutIntensity;
			light2.intensity = headLightsGetOutIntensity;
			carBody.SetColor("_EmissionColor", Color.black);
			StartCoroutine(EngineStartDelay());
			engineStartPlay = false;
		}
	}

	private void OnCollisionEnter(Collision collision)
	{
		if (collision.collider.tag == "Fence" && !hitCooldown)
		{
			carHitAS.Play();
			hitCooldown = true;
			StartCoroutine(HitCoolDown());
			Random.Range(0, 2);
		}
	}

	private IEnumerator EngineStartDelay()
	{
		yield return new WaitForSeconds(1f);
		carBody.SetColor("_EmissionColor", Color.white);
		light1.intensity = headLightsMaxIntensity;
		light2.intensity = headLightsMaxIntensity;
		startDelayDone = true;
	}

	private IEnumerator PlaySmoke()
	{
		yield return new WaitForSeconds(3f);
		eerieAS.PlayOneShot(eerieSound, 0.5f);
		batterySmoke.Play();
	}

	private IEnumerator HitCoolDown()
	{
		yield return new WaitForSeconds(3f);
		hitCooldown = false;
	}

	public void TurnOnBreakdownLights()
	{
		breakdownLights.SetActive(value: true);
		carBody.SetColor("_EmissionColor", Color.white);
		breakdownLightsCalled = true;
	}
}
