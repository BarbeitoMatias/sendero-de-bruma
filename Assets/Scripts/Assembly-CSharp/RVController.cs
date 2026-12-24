using System.Collections;
using DG.Tweening;
using UnityEngine;
using UnityEngine.SceneManagement;

public class RVController : MonoBehaviour
{
	public enum RVState
	{
		WaitingForInput = 0,
		DrivingRV = 1,
		StoppedRV = 2,
		GotUp = 3
	}

	public Rigidbody rigidbody;

	public float maxRPM = 300f;

	private float currentVelocity;

	private float maxVelocity = 2f;

	private float maxReverseVelocity = 2f;

	private float accelerateValue = 0.1f;

	private float decelerateValue = 0.2f;

	private float speed;

	public Transform steeringHandle;

	public float handelingFactor = 3f;

	public Transform door;

	public Transform doorCollider;

	public float doorOpenAngle;

	public float doorClosedAngle;

	public Transform doorKnobInside;

	public Transform doorKnobOutside;

	public LayerMask doorMask;

	public bool isDoorOpen;

	private bool isDoorMoving;

	[SerializeField]
	private WheelCollider frontRight;

	[SerializeField]
	private WheelCollider frontLeft;

	[SerializeField]
	private WheelCollider backRight;

	[SerializeField]
	private WheelCollider backLeft;

	[SerializeField]
	private Transform frontRightTransform;

	[SerializeField]
	private Transform frontLeftTransform;

	[SerializeField]
	private Transform backRightTransform;

	[SerializeField]
	private Transform backLeftTransform;

	public float acceleration = 500f;

	public float breakingForce = 300f;

	public float maxTurnAngle = 15f;

	public float currentAcceleration;

	public float currentBreakForce;

	public float currentTurnAngle;

	public Transform needleRpm;

	public Transform needleSpeed;

	public Transform needleFuel;

	public float rpmMinAngle;

	public float rpmMaxAngle;

	public float speedMinAngle;

	public float speedMaxAngle;

	public float fuelMinAngle;

	public float fuelMaxAngle;

	public bool playerInsideRV = true;

	public GameObject driverSeatCollider;

	public GameObject hornCollider;

	public AudioSource HornAudioSource;

	public AudioSource doorAudioSource;

	public AudioClip doorClose;

	public AudioClip doorOpen;

	public AudioSource rvIdleAudioSource;

	public AudioSource rvAccelerateAudioSource;

	public AudioSource rvStartAudioSource;

	public AudioSource rvEndAudioSource;

	public bool justPressedAcc;

	public MeshRenderer dashboard;

	public Material dashboardEmissive;

	public Material dashboardNonEmissive;

	public Material redEmissive;

	public Material redNonEmissive;

	public bool justSatDown;

	public bool isPlayingRev;

	public float comShift = -0.9f;

	public Radio radio;

	public GameObject headLight1;

	public GameObject headLight2;

	public GameObject breakLight1;

	public GameObject breakLight2;

	public MeshRenderer rvExternal;

	public Material rvExternalEmissive;

	public Material rvExternalNonEmissive;

	public bool isCloseToDestination;

	public bool rvSlowDown;

	public BoxCollider boundsCollider;

	public GameObject bag;

	public bool bagOutsideRV;

	public DrivingCam drivingCam;

	public FovZoom fov;

	public GameObject lookAtDiner;

	public GameObject lookAtTrailGate;

	public GameObject lookAtParking;

	private float lerpSpeed = 3f;

	public RVState rvState;

	public float avgRPM;

	public Transform fPTransform;

	public Transform bathroomDoor;

	public AudioSource bathroomDoorAS;

	public AudioSource bathroomDoorJammedAS;

	public bool isBathroomDoorOpen;

	private float bathroomDoorClosedZ = -1.442f;

	private float bathroomDoorOpenZ = -1.073f;

	public bool bathroomDoorJammed;

	public bool ignoreControls;

	public bool getUpTextOn;

	public bool insideRvAmb = true;

	public bool isDoorClosedForTrailEnd;

	private void Start()
	{
		justSatDown = false;
		rvIdleAudioSource.volume = 0.2f;
		rvState = RVState.WaitingForInput;
		currentAcceleration = 1000f;
		frontRight.motorTorque = currentAcceleration;
		frontLeft.motorTorque = currentAcceleration;
		frontRight.brakeTorque = currentBreakForce;
		frontLeft.brakeTorque = currentBreakForce;
		backRight.brakeTorque = currentBreakForce;
		backLeft.brakeTorque = currentBreakForce;
		rigidbody = GetComponent<Rigidbody>();
		rigidbody.centerOfMass = new Vector3(0f, comShift, 0f);
		getUpTextOn = true;
		if (SceneManager.GetActiveScene().name == "Trail End")
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
			insideRvAmb = false;
			rvState = RVState.GotUp;
			rvIdleAudioSource.Stop();
		}
		else
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", -10f);
			insideRvAmb = true;
		}
	}

	private void FixedUpdate()
	{
		if (justSatDown && rvState != RVState.GotUp)
		{
			if (GameManager.instance.inputHandler.verticalInput > 0f && !isPlayingRev)
			{
				GameManager.instance.uIManager.controlsText.text = "";
				isPlayingRev = true;
				StartCoroutine(RevCoroutine());
			}
			return;
		}
		if (GameManager.instance.isPaused)
		{
			currentBreakForce = breakingForce;
			frontRight.brakeTorque = currentBreakForce;
			frontLeft.brakeTorque = currentBreakForce;
			backRight.brakeTorque = currentBreakForce;
			backLeft.brakeTorque = currentBreakForce;
			return;
		}
		if (rvState == RVState.WaitingForInput)
		{
			if (frontLeft.rpm > 200f || frontRight.rpm > 200f)
			{
				currentAcceleration = 0f;
				frontRight.motorTorque = currentAcceleration;
				frontLeft.motorTorque = currentAcceleration;
			}
			else
			{
				currentAcceleration = 1000f;
				frontRight.motorTorque = currentAcceleration;
				frontLeft.motorTorque = currentAcceleration;
			}
			UpdateWheel(frontRight, frontRightTransform);
			UpdateWheel(frontLeft, frontLeftTransform);
			UpdateWheel(backRight, backRightTransform);
			UpdateWheel(backLeft, backLeftTransform);
			currentVelocity = maxVelocity;
		}
		else if (rvState == RVState.DrivingRV || rvState == RVState.StoppedRV)
		{
			HandleMotor();
			HandleSteeringWheel();
		}
		else if (rvState == RVState.GotUp)
		{
			frontRight.brakeTorque = breakingForce;
			frontLeft.brakeTorque = breakingForce;
			backRight.brakeTorque = breakingForce;
			backLeft.brakeTorque = breakingForce;
		}
		HandleNeedles();
		avgRPM = (frontLeft.rpm + frontRight.rpm) / 2f;
	}

	private void Update()
	{
		// Recovery: removed per-frame diagnostic logging; gameplay unchanged.
		if (SceneManager.GetActiveScene().name == "First Scene")
		{
			if (GameManager.instance.dinerManager.dinerState == DinerManager.DinerState.PlayerOutside && !isDoorOpen && playerInsideRV && !insideRvAmb)
			{
				GameManager.instance.audioMixer.SetFloat("Ambience", -10f);
				insideRvAmb = true;
			}
		}
		else if (!isDoorOpen && playerInsideRV && !insideRvAmb)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", -10f);
			insideRvAmb = true;
		}
		if (GameManager.instance.isPaused || ignoreControls)
		{
			return;
		}
		switch (rvState)
		{
		case RVState.WaitingForInput:
			if (GameManager.instance.inputHandler.horizontalInput != 0f || GameManager.instance.inputHandler.verticalInput != 0f)
			{
				rvState = RVState.DrivingRV;
				GameManager.instance.uIManager.controlsText.text = "";
			}
			PlayHorn();
			PlayRadio();
			break;
		case RVState.DrivingRV:
			PlayHorn();
			PlayRadio();
			break;
		case RVState.StoppedRV:
			if (GameManager.instance.inputHandler.spaceInput && !GameManager.instance.uIManager.inTransition)
			{
				rvState = RVState.GotUp;
				StartCoroutine(GameManager.instance.uIManager.FadeToFPS());
				GameManager.instance.uIManager.controlsText.text = "";
			}
			PlayHorn();
			PlayRadio();
			break;
		case RVState.GotUp:
		{
			Ray ray = Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition);
			CheckBathroomDoor();
			if (!Physics.Raycast(ray, out var hitInfo, 20f, doorMask) || !GameManager.instance.inputHandler.mouseLeftClickDown || isDoorMoving)
			{
				break;
			}
			if (hitInfo.collider.gameObject == doorCollider.gameObject && hitInfo.distance < 2f)
			{
				if (!isDoorOpen)
				{
					StartCoroutine(OpenDoor());
				}
				else
				{
					StartCoroutine(CloseDoor());
				}
			}
			else if (hitInfo.collider.gameObject == driverSeatCollider.gameObject && hitInfo.distance < 1.5f)
			{
				if (isDoorOpen)
				{
					if (Random.Range(0, 2) == 0)
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "doorOpen1"), 5f);
					}
					else
					{
						GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "doorOpen2"), 5f);
					}
				}
				else if (bagOutsideRV)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "BagOutside"), 5f);
				}
				else
				{
					StartCoroutine(GameManager.instance.uIManager.FadeToDrive());
				}
			}
			else if (hitInfo.collider.gameObject == radio.gameObject && hitInfo.distance < 1.5f)
			{
				if (!radio.isStopped)
				{
					radio.Stop();
				}
				else
				{
					radio.Play();
				}
			}
			break;
		}
		}
		if (boundsCollider.bounds.Contains(bag.transform.position))
		{
			bagOutsideRV = false;
		}
		else
		{
			bagOutsideRV = true;
		}
	}

	private void HandleMotor()
	{
		if (!rvSlowDown)
		{
			if (GameManager.instance.inputHandler.verticalInput > 0f)
			{
				if (frontLeft.rpm > maxRPM || frontRight.rpm > maxRPM)
				{
					currentAcceleration = 0f;
				}
				else
				{
					currentAcceleration = acceleration * GameManager.instance.inputHandler.verticalInput;
				}
				if (frontLeft.rpm < -20f)
				{
					currentBreakForce = breakingForce;
				}
				else
				{
					currentBreakForce = 0f;
				}
				rvState = RVState.DrivingRV;
				if (getUpTextOn)
				{
					getUpTextOn = false;
					GameManager.instance.uIManager.controlsText.text = "";
				}
				if (((frontLeft.rpm + frontRight.rpm) / 2f < 150f || rvIdleAudioSource.volume < 0.8f) && !justPressedAcc)
				{
					rvAccelerateAudioSource.Play();
					StartCoroutine(FadeAudioSource.StartFade(rvIdleAudioSource, 1f, 1f));
					justPressedAcc = true;
				}
			}
			else if (GameManager.instance.inputHandler.verticalInput < 0f)
			{
				if (avgRPM < -200f)
				{
					currentAcceleration = 0f;
				}
				else
				{
					currentAcceleration = acceleration * GameManager.instance.inputHandler.verticalInput;
				}
				if (avgRPM > 0f)
				{
					currentBreakForce = breakingForce;
				}
				else
				{
					currentBreakForce = 0f;
				}
				rvState = RVState.DrivingRV;
				if (getUpTextOn)
				{
					getUpTextOn = false;
					GameManager.instance.uIManager.controlsText.text = "";
				}
				if (justPressedAcc)
				{
					StartCoroutine(FadeAudioSource.StartFade(rvIdleAudioSource, 1f, 0.2f));
					justPressedAcc = false;
				}
			}
			else
			{
				currentBreakForce = breakingForce;
				if (currentVelocity > 0f)
				{
					currentVelocity -= decelerateValue * Time.fixedDeltaTime;
				}
				else if (currentVelocity < 0f)
				{
					currentVelocity += accelerateValue * Time.fixedDeltaTime;
				}
				if ((frontLeft.rpm + frontRight.rpm) / 2f < 10f && (frontLeft.rpm + frontRight.rpm) / 2f > -10f)
				{
					rvState = RVState.StoppedRV;
					GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
					getUpTextOn = true;
				}
				if (justPressedAcc)
				{
					StartCoroutine(FadeAudioSource.StartFade(rvIdleAudioSource, 1f, 0.2f));
					justPressedAcc = false;
				}
			}
		}
		else if (GameManager.instance.inputHandler.verticalInput > 0f)
		{
			if (avgRPM > 100f)
			{
				currentBreakForce = breakingForce;
				currentAcceleration = 0f;
			}
			else if (avgRPM > 90f && avgRPM < 100f)
			{
				currentAcceleration = 0f;
				currentBreakForce = 0f;
			}
			else
			{
				currentAcceleration = acceleration * GameManager.instance.inputHandler.verticalInput;
				currentBreakForce = 0f;
			}
			rvState = RVState.DrivingRV;
			if ((frontLeft.rpm + frontRight.rpm) / 2f < 150f && !rvAccelerateAudioSource.isPlaying && !justPressedAcc)
			{
				rvAccelerateAudioSource.Play();
				StartCoroutine(FadeAudioSource.StartFade(rvIdleAudioSource, 1f, 0.6f));
				justPressedAcc = true;
			}
		}
		else if (GameManager.instance.inputHandler.verticalInput < 0f)
		{
			if (frontLeft.rpm < -200f || frontRight.rpm < -200f)
			{
				currentAcceleration = 0f;
			}
			else
			{
				currentAcceleration = acceleration * GameManager.instance.inputHandler.verticalInput;
			}
			if (frontLeft.rpm > 20f)
			{
				currentBreakForce = breakingForce;
			}
			else
			{
				currentBreakForce = 0f;
			}
			rvState = RVState.DrivingRV;
			if (getUpTextOn)
			{
				getUpTextOn = false;
				GameManager.instance.uIManager.controlsText.text = "";
			}
			if (justPressedAcc)
			{
				StartCoroutine(FadeAudioSource.StartFade(rvIdleAudioSource, 1f, 0.2f));
				justPressedAcc = false;
			}
		}
		else
		{
			currentBreakForce = breakingForce;
			if (currentVelocity > 0f)
			{
				currentVelocity -= decelerateValue * Time.fixedDeltaTime;
			}
			else if (currentVelocity < 0f)
			{
				currentVelocity += accelerateValue * Time.fixedDeltaTime;
			}
			if ((frontLeft.rpm + frontRight.rpm) / 2f < 10f && (frontLeft.rpm + frontRight.rpm) / 2f > -10f)
			{
				rvState = RVState.StoppedRV;
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
				getUpTextOn = true;
			}
			if (justPressedAcc)
			{
				StartCoroutine(FadeAudioSource.StartFade(rvIdleAudioSource, 1f, 0.2f));
				justPressedAcc = false;
			}
		}
		frontRight.motorTorque = currentAcceleration;
		frontLeft.motorTorque = currentAcceleration;
		frontRight.brakeTorque = currentBreakForce;
		frontLeft.brakeTorque = currentBreakForce;
		backRight.brakeTorque = currentBreakForce;
		backLeft.brakeTorque = currentBreakForce;
		currentTurnAngle = maxTurnAngle * GameManager.instance.inputHandler.horizontalInput;
		frontRight.steerAngle = currentTurnAngle;
		frontLeft.steerAngle = currentTurnAngle;
		UpdateWheel(frontRight, frontRightTransform);
		UpdateWheel(frontLeft, frontLeftTransform);
		UpdateWheel(backRight, backRightTransform);
		UpdateWheel(backLeft, backLeftTransform);
	}

	private void UpdateWheel(WheelCollider col, Transform trans)
	{
		col.GetWorldPose(out var pos, out var quat);
		trans.position = pos;
		trans.rotation = quat;
	}

	private void HandleSteeringWheel()
	{
		if (GameManager.instance.inputHandler.verticalInput > 0f)
		{
			if (currentVelocity < maxVelocity * GameManager.instance.inputHandler.verticalInput)
			{
				currentVelocity += accelerateValue * Time.fixedDeltaTime;
			}
			else
			{
				currentVelocity = maxVelocity;
				currentVelocity -= accelerateValue * Time.fixedDeltaTime;
			}
		}
		else if (GameManager.instance.inputHandler.verticalInput < 0f)
		{
			if (currentVelocity > maxReverseVelocity * -1f)
			{
				currentVelocity -= decelerateValue * 2f * Time.fixedDeltaTime;
			}
		}
		else if (currentVelocity > 0f)
		{
			currentVelocity -= decelerateValue * Time.fixedDeltaTime;
		}
		else if (currentVelocity < 0f)
		{
			currentVelocity += accelerateValue * Time.fixedDeltaTime;
		}
		float num = GameManager.instance.inputHandler.horizontalInput * Mathf.Abs(currentVelocity) * 3f;
		Quaternion b = Quaternion.Euler(60.272f, steeringHandle.localRotation.y, num * -3f);
		steeringHandle.localRotation = Quaternion.Lerp(steeringHandle.localRotation, b, 6f * Time.fixedDeltaTime);
	}

	private void HandleNeedles()
	{
		float z = Mathf.Lerp(rpmMinAngle, rpmMaxAngle, (frontRight.rpm + frontLeft.rpm) / 400f);
		Quaternion b = Quaternion.Euler(needleRpm.rotation.eulerAngles.x, needleRpm.rotation.eulerAngles.y, z);
		needleRpm.rotation = Quaternion.Lerp(needleRpm.rotation, b, 2f * Time.fixedDeltaTime);
		float z2 = Mathf.Lerp(speedMinAngle, speedMaxAngle, rigidbody.velocity.magnitude / 13f);
		Quaternion b2 = Quaternion.Euler(needleSpeed.rotation.eulerAngles.x, needleSpeed.rotation.eulerAngles.y, z2);
		needleSpeed.rotation = Quaternion.Lerp(needleSpeed.rotation, b2, 2f * Time.fixedDeltaTime);
	}

	public IEnumerator OpenDoor()
	{
		isDoorClosedForTrailEnd = false;
		doorAudioSource.clip = doorOpen;
		doorAudioSource.Play();
		isDoorMoving = true;
		doorKnobInside.DOLocalRotate(new Vector3(30f, 0f, 0f), 0.5f).SetEase(Ease.InOutCubic);
		doorKnobOutside.DOLocalRotate(new Vector3(30f, 0f, 0f), 0.5f).SetEase(Ease.InOutCubic);
		if (SceneManager.GetActiveScene().name == "Trail End")
		{
			door.DOLocalRotate(new Vector3(0f, doorOpenAngle, 0f), 0.25f).SetEase(Ease.InOutCubic);
		}
		else
		{
			door.DOLocalRotate(new Vector3(0f, doorOpenAngle, 0f), 1f).SetEase(Ease.InOutCubic);
		}
		doorKnobInside.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.3f).SetEase(Ease.InOutCubic).SetDelay(0.5f);
		doorKnobOutside.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.3f).SetEase(Ease.InOutCubic).SetDelay(0.5f);
		GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
		yield return new WaitForSeconds(1f);
		isDoorMoving = false;
		isDoorOpen = true;
		insideRvAmb = false;
	}

	public IEnumerator CloseDoor()
	{
		isDoorClosedForTrailEnd = true;
		isDoorMoving = true;
		doorKnobInside.DOLocalRotate(new Vector3(30f, 0f, 0f), 0.5f).SetEase(Ease.InOutCubic);
		doorKnobOutside.DOLocalRotate(new Vector3(30f, 0f, 0f), 0.5f).SetEase(Ease.InOutCubic);
		if (SceneManager.GetActiveScene().name == "Trail End")
		{
			door.DOLocalRotate(new Vector3(0f, doorClosedAngle, 0f), 0.25f).SetEase(Ease.InCubic);
		}
		else
		{
			door.DOLocalRotate(new Vector3(0f, doorClosedAngle, 0f), 1f).SetEase(Ease.InCubic);
		}
		doorKnobInside.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.3f).SetEase(Ease.InOutCubic).SetDelay(0.5f);
		doorKnobOutside.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.3f).SetEase(Ease.InOutCubic).SetDelay(0.5f);
		yield return new WaitForSeconds(0.3f);
		doorAudioSource.clip = doorClose;
		doorAudioSource.Play();
		yield return new WaitForSeconds(0.75f);
		if (playerInsideRV)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", -10f);
			insideRvAmb = true;
		}
		else
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
			insideRvAmb = false;
		}
		isDoorMoving = false;
		isDoorOpen = false;
	}

	public IEnumerator OpenDoorBadGuy()
	{
		doorAudioSource.clip = doorOpen;
		doorAudioSource.Play();
		isDoorMoving = true;
		doorKnobInside.DOLocalRotate(new Vector3(30f, 0f, 0f), 0.5f).SetEase(Ease.InOutCubic);
		doorKnobOutside.DOLocalRotate(new Vector3(30f, 0f, 0f), 0.5f).SetEase(Ease.InOutCubic);
		door.DOLocalRotate(new Vector3(0f, doorOpenAngle, 0f), 1f).SetEase(Ease.InOutCubic);
		doorKnobInside.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.3f).SetEase(Ease.InOutCubic).SetDelay(0.5f);
		doorKnobOutside.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.3f).SetEase(Ease.InOutCubic).SetDelay(0.5f);
		yield return new WaitForSeconds(1f);
		isDoorMoving = false;
		isDoorOpen = true;
	}

	public void PlayHorn()
	{
		if (!HornAudioSource.isPlaying && Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, doorMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !isDoorMoving && hitInfo.collider.gameObject == hornCollider.gameObject)
		{
			StartCoroutine(PlayingHorn());
		}
	}

	public void PlayRadio()
	{
		if (GameManager.instance.inputHandler.mouseLeftClickDown && Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, doorMask) && hitInfo.collider.gameObject == radio.gameObject && hitInfo.distance < 1.5f)
		{
			if (!radio.isStopped)
			{
				radio.Stop();
			}
			else
			{
				radio.Play();
			}
		}
	}

	public void CheckBathroomDoor()
	{
		if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, doorMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !isDoorMoving && hitInfo.collider.gameObject == bathroomDoor.gameObject)
		{
			if (isBathroomDoorOpen)
			{
				CloseBathroomDoor();
			}
			else
			{
				OpenBathroomDoor();
			}
		}
	}

	private IEnumerator PlayingHorn()
	{
		HornAudioSource.Play();
		yield return new WaitForSeconds(0.35f);
		bool canExit = false;
		while (!canExit)
		{
			if (!GameManager.instance.inputHandler.mouseLeftClick)
			{
				canExit = true;
			}
			if (!HornAudioSource.isPlaying)
			{
				canExit = true;
			}
			yield return null;
		}
		HornAudioSource.Stop();
	}

	private IEnumerator RevCoroutine()
	{
		rvStartAudioSource.Play();
		dashboard.material = dashboardNonEmissive;
		needleFuel.GetComponent<MeshRenderer>().material = redNonEmissive;
		needleRpm.GetComponent<MeshRenderer>().material = redNonEmissive;
		needleSpeed.GetComponent<MeshRenderer>().material = redNonEmissive;
		yield return new WaitForSeconds(1f);
		dashboard.material = dashboardEmissive;
		needleFuel.GetComponent<MeshRenderer>().material = redEmissive;
		needleRpm.GetComponent<MeshRenderer>().material = redEmissive;
		needleSpeed.GetComponent<MeshRenderer>().material = redEmissive;
		justSatDown = false;
		isPlayingRev = false;
	}

	public void TurnOffLights()
	{
		headLight1.SetActive(value: false);
		headLight2.SetActive(value: false);
		breakLight1.SetActive(value: false);
		breakLight2.SetActive(value: false);
		rvExternal.material = rvExternalNonEmissive;
	}

	public void TurnOnLights()
	{
		headLight1.SetActive(value: true);
		headLight2.SetActive(value: true);
		breakLight1.SetActive(value: true);
		breakLight2.SetActive(value: true);
		rvExternal.material = rvExternalEmissive;
	}

	public void DecreaseMaxRPM()
	{
		if (GameManager.instance.dinerManager != null)
		{
			if (!GameManager.instance.dinerManager.dinerDone)
			{
				rvSlowDown = true;
			}
		}
		else
		{
			rvSlowDown = true;
		}
	}

	public void ResetMaxRPM()
	{
		rvSlowDown = false;
	}

	public void MissedDiner()
	{
		if (GameManager.instance.dinerManager != null && !GameManager.instance.dinerManager.dinerDone)
		{
			StartCoroutine(_MissedDiner());
		}
	}

	public IEnumerator _MissedDiner()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "MissedDiner"));
		yield return new WaitForSeconds(20f);
		if (rvSlowDown)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GrabFood"));
		}
	}

	public void MissedTrail()
	{
		StartCoroutine(_MissedTrail());
	}

	public IEnumerator _MissedTrail()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "MissedTrail"));
		yield return new WaitForSeconds(20f);
		if (rvSlowDown)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "DriveBack"));
		}
	}

	public void FadeOutIfDinerComplete()
	{
		if (GameManager.instance.dinerManager.dinerDone)
		{
			GameManager.instance.uIManager.FadeOut("Trail Start");
		}
	}

	public void LookAtDiner()
	{
		StartCoroutine(_LookAtDiner());
	}

	public IEnumerator _LookAtDiner()
	{
		drivingCam.enabled = false;
		fov.enabled = false;
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GetFood"));
		float timer = 0f;
		while (timer < 3f)
		{
			timer += Time.deltaTime;
			GameManager.instance.driveCamera.fieldOfView = Mathf.Lerp(GameManager.instance.driveCamera.fieldOfView, 40f, Time.deltaTime * lerpSpeed);
			Vector3 forward = lookAtDiner.transform.position - GameManager.instance.driveCamera.transform.position;
			GameManager.instance.driveCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.driveCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
			yield return null;
		}
		drivingCam.enabled = true;
		fov.enabled = true;
		timer = 0f;
		while (timer < 1f)
		{
			timer += Time.deltaTime;
			GameManager.instance.driveCamera.transform.localRotation = Quaternion.Lerp(GameManager.instance.driveCamera.transform.localRotation, Quaternion.Euler(23.52f, 0f, 0f), timer / 1f);
			yield return null;
		}
		GameManager.instance.driveCamera.transform.localRotation = Quaternion.Euler(23.52f, 0f, 0f);
	}

	public void LooseJobSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "IWasGoingToLoose"));
	}

	public void LookAtTrailGate()
	{
		StartCoroutine(_LookAtTrailGate());
	}

	public IEnumerator _LookAtTrailGate()
	{
		drivingCam.enabled = false;
		fov.enabled = false;
		float timer = 0f;
		while (timer < 3f)
		{
			timer += Time.deltaTime;
			GameManager.instance.driveCamera.fieldOfView = Mathf.Lerp(GameManager.instance.driveCamera.fieldOfView, 40f, Time.deltaTime * lerpSpeed);
			Vector3 forward = lookAtTrailGate.transform.position - GameManager.instance.driveCamera.transform.position;
			GameManager.instance.driveCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.driveCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
			yield return null;
		}
		drivingCam.enabled = true;
		fov.enabled = true;
		timer = 0f;
		while (timer < 1f)
		{
			timer += Time.deltaTime;
			GameManager.instance.driveCamera.transform.localRotation = Quaternion.Lerp(GameManager.instance.driveCamera.transform.localRotation, Quaternion.Euler(23.52f, 0f, 0f), timer / 1f);
			yield return null;
		}
		GameManager.instance.driveCamera.transform.localRotation = Quaternion.Euler(23.52f, 0f, 0f);
	}

	public void LookAtParking()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "LookAtParking"));
	}

	public void EnterDestination()
	{
		isCloseToDestination = true;
	}

	public void ExitDestination()
	{
		isCloseToDestination = false;
	}

	public void OpenBathroomDoor()
	{
		if (bathroomDoorJammed)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "DoorJammed"));
			bathroomDoorJammedAS.Play();
		}
		else
		{
			bathroomDoor.DOLocalMoveZ(bathroomDoorOpenZ, 0.5f);
			bathroomDoorAS.Play();
			isBathroomDoorOpen = true;
		}
	}

	public void CloseBathroomDoor()
	{
		bathroomDoor.DOLocalMoveZ(bathroomDoorClosedZ, 0.5f);
		isBathroomDoorOpen = false;
		bathroomDoorAS.Play();
	}
}

