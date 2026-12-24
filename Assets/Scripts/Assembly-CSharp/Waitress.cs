using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;
using Yarn.Unity;

public class Waitress : MonoBehaviour
{
	public enum State
	{
		RandomWalking = 0,
		ApproachPlayer = 1,
		TalkToPlayerAtStart = 2,
		TalkToPlayer = 3,
		GoToKitchen = 4,
		Waiting = 5,
		ComeFromKitchen = 6,
		FinishEating = 7,
		GetCheck = 8
	}

	private NavMeshAgent navMeshAgent;

	public Transform[] beforeIntroWaypoints;

	public Transform[] waypoints;

	public Transform kitchenWaypoint;

	public Transform checkWaypoint;

	private int animTime = 4;

	public Animator animator;

	private bool go;

	public bool moving;

	public int maxAnimations = 2;

	private Vector3 lookPos;

	private Vector3 navTarget;

	public Transform lookHere;

	public Transform lookHereSeat;

	private float distance;

	public bool conversing;

	private float lerpSpeed = 3f;

	private float fovAtStart;

	public Rig arm;

	public Rig head1;

	public Rig head2;

	public Transform headSittingTarget;

	public GameObject oldTray;

	public GameObject orderTray;

	public GameObject burger;

	public GameObject sandwich;

	public GameObject meatball;

	public GameObject soda;

	public GameObject coffee;

	public GameObject slush;

	public LayerMask layerMask;

	public AudioSource footsteps;

	public State state;

	public AudioSource hmmAudioSource;

	private bool hasPlayedSfx;

	public bool gettingCheck;

	public bool puttingFoodDown;

	public bool firstConvoDone;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		state = State.RandomWalking;
		MoveAtRandom();
		fovAtStart = GameManager.instance.fpCamera.fieldOfView;
		head1.weight = 0f;
		head2.weight = 0f;
		firstConvoDone = false;
	}

	private void Update()
	{
		switch (state)
		{
		case State.RandomWalking:
			if ((double)Vector3.Distance(navTarget, base.transform.position) <= 0.1)
			{
				FaceTarget(lookPos);
				if (go)
				{
					moving = false;
					StartCoroutine(Reached());
					go = false;
				}
			}
			if (firstConvoDone)
			{
				GeneralDialogue();
			}
			break;
		case State.ApproachPlayer:
		{
			Transform destination = ((GameManager.instance.dinerManager.dinerState != DinerManager.DinerState.PlayerSeated) ? GameManager.instance.playerFP.transform : GameManager.instance.dinerManager.activeBooth.waitressHere.transform);
			SetDestination(destination);
			footsteps.Play();
			if (Vector3.Distance(navTarget, base.transform.position) <= 1.5f)
			{
				FaceTarget(lookPos);
				StartTalkToPlayer();
			}
			break;
		}
		case State.TalkToPlayerAtStart:
			if (conversing)
			{
				if (GameManager.instance.dinerManager.dinerState == DinerManager.DinerState.PlayerSeated)
				{
					GameManager.instance.dinerManager.activeBooth.camera.fieldOfView = Mathf.Lerp(GameManager.instance.dinerManager.activeBooth.camera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
					Vector3 forward = lookHereSeat.position - GameManager.instance.dinerManager.activeBooth.movingCam.transform.position;
					GameManager.instance.dinerManager.activeBooth.movingCam.transform.rotation = Quaternion.Lerp(GameManager.instance.dinerManager.activeBooth.movingCam.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
					FaceTarget(GameManager.instance.dinerManager.activeBooth.camera.transform.position);
				}
				else
				{
					GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
					Vector3 forward = lookHere.position - GameManager.instance.fpCamera.transform.position;
					GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
					FaceTarget(GameManager.instance.playerFP.transform.position);
				}
			}
			break;
		case State.TalkToPlayer:
		{
			GameManager.instance.dinerManager.activeBooth.camera.fieldOfView = Mathf.Lerp(GameManager.instance.dinerManager.activeBooth.camera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
			Vector3 forward2 = lookHereSeat.position - GameManager.instance.dinerManager.activeBooth.movingCam.transform.position;
			GameManager.instance.dinerManager.activeBooth.movingCam.transform.rotation = Quaternion.Lerp(GameManager.instance.dinerManager.activeBooth.movingCam.transform.rotation, Quaternion.LookRotation(forward2), Time.deltaTime * lerpSpeed);
			FaceTarget(GameManager.instance.dinerManager.activeBooth.camera.transform.position);
			break;
		}
		case State.GoToKitchen:
			if (!((double)Vector3.Distance(navTarget, base.transform.position) <= 0.1))
			{
				break;
			}
			FaceTarget(lookPos);
			if (go)
			{
				moving = false;
				SetFoodTray();
				go = false;
				if (GameManager.instance.dinerManager.dinerState == DinerManager.DinerState.PlayerSeated && GameManager.instance.dinerManager.playerPeed)
				{
					state = State.ComeFromKitchen;
				}
				else
				{
					state = State.Waiting;
				}
			}
			footsteps.Stop();
			break;
		case State.ComeFromKitchen:
			SetDestination(GameManager.instance.dinerManager.activeBooth.waitressHere.transform);
			footsteps.Play();
			if (!(Vector3.Distance(navTarget, base.transform.position) <= 1.5f))
			{
				break;
			}
			if (gettingCheck)
			{
				FaceTarget(GameManager.instance.dinerManager.activeBooth.movingCam.transform.position);
				state = State.TalkToPlayer;
				StartBillConversation();
				gettingCheck = false;
			}
			else
			{
				if (!puttingFoodDown)
				{
					puttingFoodDown = true;
					StartCoroutine(PutDownFood());
				}
				FaceTarget(GameManager.instance.dinerManager.activeBooth.waitressHere.transform.position);
			}
			footsteps.Stop();
			break;
		case State.FinishEating:
			SetDestination(GameManager.instance.dinerManager.activeBooth.waitressHere.transform);
			footsteps.Play();
			if (Vector3.Distance(navTarget, base.transform.position) <= 1.5f)
			{
				FaceTarget(GameManager.instance.dinerManager.activeBooth.movingCam.transform.position);
				StartFinishEatingConversation();
			}
			break;
		case State.GetCheck:
			SetDestination(checkWaypoint);
			footsteps.Play();
			if (Vector3.Distance(navTarget, base.transform.position) <= 0.5f)
			{
				state = State.Waiting;
				animator.SetInteger("State", 1);
				footsteps.Stop();
				FaceTarget(checkWaypoint.position);
				StartCoroutine(GetCheckWait());
			}
			break;
		case State.Waiting:
			break;
		}
	}

	public void StartApproachState()
	{
		state = State.ApproachPlayer;
		go = true;
		moving = true;
		Transform destination = ((GameManager.instance.dinerManager.dinerState != DinerManager.DinerState.PlayerSeated) ? GameManager.instance.playerFP.transform : GameManager.instance.dinerManager.activeBooth.waitressHere.transform);
		SetDestination(destination);
		footsteps.Play();
		if (!hasPlayedSfx)
		{
			hmmAudioSource.Play();
			hasPlayedSfx = true;
		}
	}

	public void StartTalkToPlayer()
	{
		StopAllCoroutines();
		state = State.TalkToPlayerAtStart;
		if (GameManager.instance.dinerManager.dinerState == DinerManager.DinerState.PlayerSeated)
		{
			TakeOrder();
		}
		else
		{
			StartConversation();
			firstConvoDone = true;
		}
		GameManager.instance.uIManager.controlsText.text = "";
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 3f * Time.deltaTime);
	}

	private IEnumerator Reached()
	{
		int randAnim = Random.Range(1, maxAnimations + 1);
		animator.SetInteger("State", randAnim);
		footsteps.Stop();
		yield return new WaitForSeconds(animTime);
		if (moving)
		{
			yield break;
		}
		if (Random.Range(0, 2) == 0)
		{
			if (!moving)
			{
				MoveAtRandom();
			}
			yield break;
		}
		int num = Random.Range(1, maxAnimations);
		if (num == randAnim)
		{
			StartCoroutine(Reached());
			yield break;
		}
		animator.SetInteger("State", num);
		yield return new WaitForSeconds(animTime);
		if (!moving)
		{
			StartCoroutine(Reached());
		}
	}

	public void MoveAtRandom()
	{
		go = true;
		if (!GameManager.instance.dinerManager.waitressIntroDone)
		{
			int num = Random.Range(1, beforeIntroWaypoints.Length);
			moving = true;
			Transform transform = beforeIntroWaypoints[num];
			SetDestination(transform);
			footsteps.Play();
			beforeIntroWaypoints[num] = beforeIntroWaypoints[0];
			beforeIntroWaypoints[0] = transform;
		}
		else
		{
			int num = Random.Range(1, waypoints.Length);
			moving = true;
			Transform transform = waypoints[num];
			SetDestination(transform);
			footsteps.Play();
			waypoints[num] = waypoints[0];
			waypoints[0] = transform;
		}
	}

	private void SetDestination(Transform target)
	{
		footsteps.Play();
		lookPos = target.position + target.forward;
		animator.SetInteger("State", 0);
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
	}

	public void StartConversation()
	{
		if (!GameManager.instance.isConversing)
		{
			GameManager.instance.phone.ClosePhone();
			animator.SetInteger("State", 1);
			GameManager.instance.firstPersonController.enabled = false;
			GameManager.instance.ShowCursor();
			moving = false;
			conversing = true;
			navMeshAgent.isStopped = true;
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("DinerStart");
			GameManager.instance.dinerManager.TurnOnSeats();
			UpdateHeadRig(head1, 1f, 0.25f);
			GameManager.instance.dinerManager.waitressIntroDone = true;
		}
		footsteps.Stop();
	}

	public void StartFinishEatingConversation()
	{
		if (!GameManager.instance.isConversing)
		{
			GameManager.instance.phone.ClosePhone();
			animator.SetInteger("State", 1);
			GameManager.instance.dinerManager.activeBooth.movingCam.enabled = false;
			GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = false;
			GameManager.instance.ShowCursor();
			moving = false;
			conversing = true;
			navMeshAgent.isStopped = true;
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("AfterEating");
			UpdateHeadRig(head2, 1f, 1f);
			state = State.TalkToPlayer;
		}
		footsteps.Stop();
	}

	public void StartBillConversation()
	{
		if (!GameManager.instance.isConversing)
		{
			GameManager.instance.phone.ClosePhone();
			animator.SetInteger("State", 1);
			GameManager.instance.dinerManager.activeBooth.movingCam.enabled = false;
			GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = false;
			GameManager.instance.ShowCursor();
			moving = false;
			conversing = true;
			navMeshAgent.isStopped = true;
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("Check");
			UpdateHeadRig(head2, 1f, 1f);
			state = State.TalkToPlayer;
		}
		footsteps.Stop();
	}

	public void TakeOrder()
	{
		if (!GameManager.instance.isConversing)
		{
			GameManager.instance.phone.ClosePhone();
			animator.SetInteger("State", 1);
			GameManager.instance.dinerManager.activeBooth.movingCam.enabled = false;
			GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = false;
			GameManager.instance.ShowCursor();
			moving = false;
			conversing = true;
			navMeshAgent.isStopped = true;
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("DinerOrder");
			UpdateHeadRig(head2, 1f, 1f);
			GameManager.instance.dinerManager.waitressOrderTaken = true;
		}
		footsteps.Stop();
	}

	public IEnumerator GetCheckWait()
	{
		yield return new WaitForSeconds(3f);
		SetDestination(GameManager.instance.dinerManager.activeBooth.waitressHere.transform);
		footsteps.Play();
		state = State.ComeFromKitchen;
		gettingCheck = true;
	}

	[YarnCommand("ExitConversation")]
	public void ExitConversation(string? state = null)
	{
		if (state == null)
		{
			conversing = false;
			GameManager.instance.firstPersonController.enabled = true;
			if (GameManager.instance.dinerManager.activeBooth != null)
			{
				GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
			}
			GameManager.instance.HideCursor();
			GameManager.instance.isConversing = false;
			GameManager.instance.uIManager.EndDialogue();
			StartRandomWalk();
			GameManager.instance.dinerManager.TurnNPCDialogueOn();
		}
		else
		{
			switch (state)
			{
			case "take_order":
				conversing = false;
				GameManager.instance.firstPersonController.enabled = true;
				if (GameManager.instance.dinerManager.activeBooth != null)
				{
					GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
					GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = true;
				}
				GameManager.instance.HideCursor();
				GameManager.instance.isConversing = false;
				GameManager.instance.uIManager.EndDialogue();
				StartRandomWalk();
				GameManager.instance.dinerManager.waitressOrderTaken = false;
				StartCoroutine(ComebackTakeOrder());
				break;
			case "kitchen":
			{
				conversing = false;
				GameManager.instance.firstPersonController.enabled = true;
				if (GameManager.instance.dinerManager.activeBooth != null)
				{
					GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
					GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = true;
				}
				GameManager.instance.HideCursor();
				GameManager.instance.isConversing = false;
				GameManager.instance.uIManager.EndDialogue();
				StartGoToKitchen();
				GameManager.instance.dinerManager.waitressOrderTaken = true;
				if (!GameManager.instance.dinerManager.playerPeed)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HabitPee"), 5f, 3f);
					StartCoroutine(GameManager.instance.dinerManager._PeeSub());
				}
				if (GameManager.instance.dinerManager.playerPeed)
				{
					GameManager.instance.dinerManager.playerLockedToSeat = true;
				}
				if (GameManager.instance.dinerManager.originalBooth == null)
				{
					GameManager.instance.dinerManager.originalBooth = GameManager.instance.dinerManager.activeBooth;
					if (GameManager.instance.dinerManager.originalBooth.LightLod1 != null)
					{
						GameManager.instance.dinerManager.originalBooth.LightLod1.material = GameManager.instance.dinerManager.originalBooth.turnOnMaterial;
						GameManager.instance.dinerManager.originalBooth.LightLod2.material = GameManager.instance.dinerManager.originalBooth.turnOnMaterial;
						GameManager.instance.dinerManager.originalBooth.lightTop.SetActive(value: true);
					}
				}
				DinerBooth[] booths = GameManager.instance.dinerManager.booths;
				foreach (DinerBooth dinerBooth in booths)
				{
					if (dinerBooth != GameManager.instance.dinerManager.activeBooth)
					{
						dinerBooth.seatCollider.SetActive(value: false);
					}
				}
				break;
			}
			case "get_check":
				conversing = false;
				GameManager.instance.firstPersonController.enabled = true;
				if (GameManager.instance.dinerManager.activeBooth != null)
				{
					GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
					GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = true;
				}
				GameManager.instance.HideCursor();
				GameManager.instance.isConversing = false;
				GameManager.instance.uIManager.EndDialogue();
				GameManager.instance.dinerManager.playerWaitingForCheck = true;
				GameManager.instance.dinerManager.waitressOrderTaken = true;
				StartGetCheck();
				break;
			case "Check_paid":
				conversing = false;
				GameManager.instance.firstPersonController.enabled = true;
				if (GameManager.instance.dinerManager.activeBooth != null)
				{
					GameManager.instance.dinerManager.activeBooth.movingCam.enabled = true;
					GameManager.instance.dinerManager.activeBooth.fovZoom.enabled = true;
				}
				GameManager.instance.HideCursor();
				GameManager.instance.isConversing = false;
				GameManager.instance.uIManager.EndDialogue();
				StartRandomWalk();
				GameManager.instance.dinerManager.playerLockedToSeat = false;
				GameManager.instance.dinerManager.dinerDone = true;
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
				StartCoroutine(GameManager.instance.uIManager.HideControlsIn(5f, F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp")));
				break;
			}
		}
		UpdateHeadRig(head1, 0f, 0.25f);
		UpdateHeadRig(head2, 0f, 1f);
	}

	[YarnCommand("PayCheck")]
	public void PayCheck()
	{
		GameManager.instance.uIManager.EndDialogue();
		StartCoroutine(GameManager.instance.uIManager.FadePayCheck());
	}

	public void StartRandomWalk()
	{
		StopAllCoroutines();
		state = State.RandomWalking;
		MoveAtRandom();
		navMeshAgent.isStopped = false;
		UpdateHeadRig(head1, 0f, 0.25f);
		UpdateHeadRig(head2, 0f, 1f);
	}

	public void StartGoToKitchen()
	{
		state = State.GoToKitchen;
		navMeshAgent.isStopped = false;
		go = true;
		moving = true;
		SetDestination(kitchenWaypoint);
		footsteps.Play();
	}

	public void StartGoFinishEating()
	{
		state = State.FinishEating;
		navMeshAgent.isStopped = false;
		go = true;
		moving = true;
	}

	public void StartGetCheck()
	{
		animator.SetInteger("State", 0);
		state = State.GetCheck;
		navMeshAgent.isStopped = false;
		go = true;
		moving = true;
		SetDestination(checkWaypoint);
		footsteps.Play();
	}

	public IEnumerator PutDownFood()
	{
		animator.SetInteger("State", 1);
		yield return new WaitForSeconds(0.5f);
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.dinerManager.activeBooth.foodTray.SetFoodTray();
		orderTray.SetActive(value: false);
		arm.weight = 0f;
		yield return new WaitForSeconds(0.5f);
		MoveAtRandom();
		state = State.RandomWalking;
		footsteps.Play();
	}

	public IEnumerator PlayerEntered()
	{
		yield return new WaitForSeconds(1f);
		StartApproachState();
		UpdateHeadRig(head1, 1f, 1f);
	}

	public IEnumerator PlayerSat()
	{
		yield return new WaitForSeconds(1f);
		if (!GameManager.instance.dinerManager.waitressOrderTaken)
		{
			StartApproachState();
		}
	}

	public IEnumerator ComebackTakeOrder()
	{
		yield return new WaitForSeconds(10f);
		if (GameManager.instance.dinerManager.dinerState == DinerManager.DinerState.PlayerSeated)
		{
			StartApproachState();
		}
	}

	public void UpdateHeadRig(Rig head, float weight, float duration)
	{
		StartCoroutine(_UpdateHeadRig(head, weight, duration));
	}

	private IEnumerator _UpdateHeadRig(Rig head, float weight, float duration)
	{
		float timer = 0f;
		float initialWeight = head.weight;
		while (timer < duration)
		{
			timer += Time.deltaTime;
			float weight2 = Mathf.Lerp(initialWeight, weight, timer / duration);
			head.weight = weight2;
			yield return null;
		}
		head.weight = weight;
	}

	public void SetFoodTray()
	{
		oldTray.SetActive(value: false);
		orderTray.SetActive(value: true);
		float foodOrder = GameManager.instance.dinerManager.foodOrder;
		if (foodOrder != 1f)
		{
			if (foodOrder != 2f)
			{
				if (foodOrder == 3f)
				{
					meatball.SetActive(value: true);
				}
			}
			else
			{
				sandwich.SetActive(value: true);
			}
		}
		else
		{
			burger.SetActive(value: true);
		}
		foodOrder = GameManager.instance.dinerManager.drinkOrder;
		if (foodOrder != 1f)
		{
			if (foodOrder != 2f)
			{
				if (foodOrder == 3f)
				{
					slush.SetActive(value: true);
				}
			}
			else
			{
				coffee.SetActive(value: true);
			}
		}
		else
		{
			soda.SetActive(value: true);
		}
	}

	public void GeneralDialogue()
	{
		if (GameManager.instance.dinerManager.dinerState == DinerManager.DinerState.PlayerInside && Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && hitInfo.distance < 1.5f && hitInfo.collider.gameObject == base.gameObject)
		{
			if (!GameManager.instance.isConversing)
			{
				StopAllCoroutines();
				GameManager.instance.phone.ClosePhone();
				animator.SetInteger("State", 1);
				GameManager.instance.firstPersonController.enabled = false;
				GameManager.instance.ShowCursor();
				moving = false;
				conversing = true;
				navMeshAgent.isStopped = true;
				GameManager.instance.isConversing = true;
				GameManager.instance.uIManager.StartDialogue("General");
				UpdateHeadRig(head1, 1f, 0.25f);
				state = State.TalkToPlayerAtStart;
				GameManager.instance.uIManager.controlsText.text = "";
			}
			footsteps.Stop();
		}
	}

	[YarnCommand("WaitressPoint")]
	public void WaitressPoint()
	{
		animator.SetTrigger("Point");
	}
}
