using System.Collections;
using UnityEngine;

public class TrailEndManager : MonoBehaviour
{
	public CultistTrailEnd cultist;

	public AudioSource chaseAS;

	public AudioSource hauntingAS;

	public bool cultistChasing;

	public bool cultistHaunting;

	public bool waitForFarScare;

	public GameObject jumpscareLight;

	public AudioSource heartBeatAS;

	public AudioSource glitchBeforeQuitAS;

	public AudioSource guyScreamAS;

	public CameraFilterPack_3D_Anomaly anomaly;

	public CameraFilterPack_Blur_Focus blurFocus;

	public CameraFilterPack_Distortion_Dream distortionDream;

	public CameraFilterPack_Real_VHS realVHS;

	public CameraFilterPack_Film_Grain filmGrain;

	public CameraFilterPack_AAA_Blood_Plus bloodPlus;

	private bool seq8ShiftSubOn;

	public bool isPlayerInsideTheRV;

	public RVController rv;

	private bool outroCalled;

	public AudioSource hardKnocksAS;

	private bool playerCaught;

	public AudioSource postriserDuringOutro;

	public GameObject cabinDoor;

	public AudioSource postRiser;

	public AudioSource runningSound;

	private void Start()
	{
		GameManager.instance.rVController.rvState = RVController.RVState.GotUp;
		GameManager.instance.rVController.TurnOffLights();
		GameManager.instance.playerDrive.SetActive(value: false);
	}

	private void Update()
	{
		if (cultistChasing)
		{
			cultist.FollowPlayer();
			if (Vector3.Distance(cultist.transform.position, GameManager.instance.playerFP.transform.position) < 5.5f)
			{
				HuntTriggeredFar();
				playerCaught = true;
			}
		}
		if (seq8ShiftSubOn && Input.GetKey(KeyCode.LeftShift))
		{
			seq8ShiftSubOn = false;
			GameManager.instance.uIManager.controlsText.text = "";
		}
		if (cultistHaunting && !waitForFarScare)
		{
			cultist.FollowPlayer();
			if (Vector3.Distance(cultist.transform.position, GameManager.instance.playerFP.transform.position) < 1.5f)
			{
				cultistHaunting = false;
				cultist.navMeshAgent.enabled = false;
				StartCoroutine(PerformJumpscareAtRun());
				StartCoroutine(FadeAudioSource.StartFade(hauntingAS, 2f, 0.01f));
			}
		}
		if (Input.GetKeyDown(KeyCode.L))
		{
			StartCoroutine(GameManager.instance.uIManager.FadeOutWithOutro());
			StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 1f, -80f));
		}
		if (isPlayerInsideTheRV && rv.isDoorClosedForTrailEnd && !cultistHaunting && !outroCalled && !playerCaught)
		{
			StartCoroutine(OutroWait());
			StopCultist();
			outroCalled = true;
		}
		if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition && hitInfo.collider.gameObject == cabinDoor && hitInfo.distance < 1.8f)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ItWasLocked"));
		}
	}

	private IEnumerator OutroWait()
	{
		yield return new WaitForSeconds(1f);
		StartCoroutine(GameManager.instance.uIManager.FadeOutWithOutro());
		hardKnocksAS.Play();
		yield return new WaitForSeconds(3f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 12f, -80f));
		postriserDuringOutro.Play();
		StartCoroutine(FadeAudioSource.StartFade(postriserDuringOutro, 12f, 0.5f));
	}

	public void TriggerCultist()
	{
		cultist.gameObject.SetActive(value: true);
		cultist.runningOnGrassAS.Play();
		chaseAS.Play();
		postRiser.Stop();
		runningSound.Stop();
		StartCoroutine(_TriggerCultist());
		IEnumerator _TriggerCultist()
		{
			yield return new WaitForSeconds(0.5f);
			GameManager.instance.firstPersonController.enabled = false;
			float timer = 0f;
			while (timer < 3f)
			{
				timer += Time.deltaTime;
				GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, 40f, Time.deltaTime * 3f);
				Vector3 forward = cultist.lookAtHead.transform.position - GameManager.instance.fpCamera.transform.position;
				GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * 6f);
				yield return null;
			}
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ShiftToSprint");
			GameManager.instance.firstPersonController.GroundTypes[1].sprintSpeed = 4f;
			GameManager.instance.firstPersonController.GroundTypes[3].sprintSpeed = 4f;
			seq8ShiftSubOn = true;
			GameManager.instance.firstPersonController.enabled = true;
			cultistChasing = true;
		}
	}

	public void HuntTriggeredFar()
	{
		cultist.StopAllCoroutines();
		cultistHaunting = true;
		cultistChasing = false;
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		cultist.faceTarget = false;
		GameManager.instance.ambienceAudioSource.Stop();
		chaseAS.Stop();
		cultist.animator.SetInteger("State", 0);
		waitForFarScare = true;
		cultist.navMeshAgent.speed = 0f;
		cultist.runningOnGrassAS.Stop();
		StartCoroutine(Seq8WaitForFarScare());
	}

	private IEnumerator Seq8WaitForFarScare()
	{
		cultist.LookAtPlayer();
		cultist.runningOnGrassAS.Stop();
		float timer = 0f;
		while (timer < 1f)
		{
			timer += Time.deltaTime;
			cultist.LookAtPlayer();
			yield return null;
		}
		hauntingAS.loop = true;
		hauntingAS.Play();
		waitForFarScare = false;
		cultist.UpdateHeadRig(cultist.head, 1f, 0.25f);
		cultist.sickleOnBelt.SetActive(value: false);
		cultist.sickleInHand.SetActive(value: true);
		cultist.animator.SetInteger("State", 10);
		if (!GameManager.instance.isDead)
		{
			StartCoroutine(EnableCameraShake());
		}
		cultistHaunting = true;
		cultistChasing = false;
		cultist.navMeshAgent.speed = 6f;
	}

	private IEnumerator EnableCameraShake()
	{
		yield return new WaitForSeconds(0.2f);
		if (!GameManager.instance.isDead)
		{
			GameManager.instance.cameraShake.enabled = true;
		}
	}

	private IEnumerator PerformJumpscareAtRun()
	{
		GameManager.instance.cameraShake.enabled = false;
		cultist.runningOnGrassAS.Stop();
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
		cultist.runningOnGrassAS.Stop();
		yield return new WaitForSeconds(0.1f);
		glitchBeforeQuitAS.Play();
		heartBeatAS.Play();
		cultist.JumpscareMove();
		cultist.knifeStabAS.Play();
		yield return new WaitForSeconds(0.1f);
		guyScreamAS.Play();
		yield return new WaitForSeconds(10f);
		GameManager.instance.Death();
	}

	public void StopCultist()
	{
		cultistHaunting = false;
		cultistChasing = false;
		cultist.StopWalking();
		cultist.runningOnGrassAS.Stop();
	}

	public void PlayerRVEnter()
	{
		isPlayerInsideTheRV = true;
	}

	public void PlayerRVExit()
	{
		isPlayerInsideTheRV = false;
	}
}
