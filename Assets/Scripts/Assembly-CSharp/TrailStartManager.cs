using System.Collections;
using DG.Tweening;
using UnityEngine;

public class TrailStartManager : MonoBehaviour
{
	public enum State
	{
		Normal = 0,
		Jumpscare = 1
	}

	public Transform guardHouseDoor;

	public LayerMask layerMask;

	public bool guardHouseDoorOpen;

	public AudioSource doorOpenAS;

	public AudioSource doorCloseAS;

	public GameObject doorPoint;

	public ParkRangerTrailStart parkRanger;

	public BadGuyFootsteps badGuyFootsteps;

	public GameObject bagGuy;

	private float lerpSpeed = 5f;

	public AudioSource gaspAS;

	public AudioSource jumpscareAS;

	public Light jumpscareLight;

	public TrailStartConvoTrigger trailStartConvoTrigger;

	public bool waitingForConvoTrigger;

	public GameObject invisibleWall;

	public bool jsDone;

	public bool KeysRecieved;

	public bool flashLightRecieved;

	public bool bagInhand;

	public bool isPlayerInside;

	public AudioSource nonFatalHeartbeatAS;

	public State state;

	[HideInInspector]
	public bool lockedJumpscare;

	private void Awake()
	{
		if (PlayerPrefs.GetInt("FromMenu", 0) == 1)
		{
			Object.FindAnyObjectByType<TestingStartTrail>().inTestMode = false;
			PlayerPrefs.SetInt("FromMenu", 0);
		}
	}

	private void Start()
	{
		GameManager.instance.audioMixer.SetFloat("Ambience", -5f);
		PlayerPrefs.SetInt("Billy", 1);
	}

	private void Update()
	{
		switch (state)
		{
		case State.Normal:
		{
			if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && hitInfo.distance < 1.5f && hitInfo.collider.gameObject == guardHouseDoor.gameObject)
			{
				if (!guardHouseDoorOpen)
				{
					OpenGuardHouseDoor();
				}
				else
				{
					CloseGuardHouseDoor();
				}
			}
			break;
		}
		case State.Jumpscare:
			if (lockedJumpscare)
			{
				Vector3 forward = parkRanger.lookHere.position - GameManager.instance.fpCamera.transform.position;
				GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * 10f);
			}
			if (waitingForConvoTrigger && trailStartConvoTrigger.isPlayerIn)
			{
				waitingForConvoTrigger = false;
				GameManager.instance.uIManager.StartDialogue("TrailStart");
				parkRanger.LookHereDeparent();
				parkRanger.TalkToPlayer();
				lockedJumpscare = true;
				GameManager.instance.firstPersonController.enabled = false;
				parkRanger.state = ParkRangerTrailStart.State.JumpscareTalkToPlayer;
				lockedJumpscare = true;
			}
			break;
		}
	}

	public void OpenGuardHouseDoor()
	{
		guardHouseDoor.DOLocalRotate(new Vector3(0f, 90f, 0f), 0.5f);
		doorOpenAS.Play();
		guardHouseDoorOpen = true;
		GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
	}

	public void CloseGuardHouseDoor()
	{
		guardHouseDoor.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.5f);
		doorCloseAS.Play();
		guardHouseDoorOpen = false;
		if (isPlayerInside)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", -5f);
		}
		else
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
		}
	}

	public void TriggerJumpScare()
	{
		StartCoroutine(JumpScare());
	}

	public IEnumerator JumpScare()
	{
		state = State.Jumpscare;
		parkRanger.StartJumpScare();
		jumpscareAS.Play();
		StartCoroutine(HeartBeat());
		float timer = 0f;
		yield return new WaitForSeconds(0.3f);
		Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(doorPoint.transform.position);
		if (vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f && vector.z > 0f)
		{
			lockedJumpscare = true;
			GameManager.instance.firstPersonController.enabled = false;
		}
		else
		{
			lockedJumpscare = false;
		}
		gaspAS.Play();
		invisibleWall.SetActive(value: false);
		yield return new WaitForSeconds(1f);
		while (timer < 3f)
		{
			timer += Time.deltaTime;
			float intensity = Mathf.Lerp(0f, 0.35f, timer / 3f);
			jumpscareLight.intensity = intensity;
			yield return null;
		}
		if (lockedJumpscare)
		{
			GameManager.instance.uIManager.StartDialogue("TrailStart");
			parkRanger.TalkToPlayer();
			parkRanger.LookHereDeparent();
			parkRanger.lookHere.parent = parkRanger.transform.parent;
		}
		else if (trailStartConvoTrigger.isPlayerIn)
		{
			waitingForConvoTrigger = false;
			GameManager.instance.uIManager.StartDialogue("TrailStart");
			parkRanger.LookHereDeparent();
			parkRanger.TalkToPlayer();
			lockedJumpscare = true;
			GameManager.instance.firstPersonController.enabled = false;
			parkRanger.lookHere.parent = parkRanger.transform.parent;
		}
		else
		{
			waitingForConvoTrigger = true;
			parkRanger.state = ParkRangerTrailStart.State.JumpscareTalkToPlayer;
		}
	}

	private IEnumerator HeartBeat()
	{
		nonFatalHeartbeatAS.Play();
		yield return new WaitForSeconds(6f);
		StartCoroutine(FadeAudioSource.FadeToZeroAndReset(nonFatalHeartbeatAS, 1f));
	}

	public void FadeToNextScene()
	{
		if (flashLightRecieved && GameManager.instance.itemPickUp.inHandBag)
		{
			GameManager.instance.uIManager.FadeOut("Watchtower");
		}
		else if (GameManager.instance.rVController.bagOutsideRV)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GetBag"));
		}
		else
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "BagRV"));
		}
	}

	public void PlayerInside()
	{
		isPlayerInside = true;
	}

	public void PlayerOutside()
	{
		isPlayerInside = false;
	}

	public void CheckFootSteps()
	{
		if (flashLightRecieved && GameManager.instance.itemPickUp.inHandBag)
		{
			badGuyFootsteps.StartFootsteps();
		}
	}

	public void StopFoosteps()
	{
		badGuyFootsteps.StopFootsteps();
	}

	public IEnumerator BadGuy()
	{
		GameManager.instance.trailStartManager.bagGuy.SetActive(value: true);
		yield return new WaitForSeconds(20f);
		GameManager.instance.trailStartManager.bagGuy.SetActive(value: false);
	}
}
