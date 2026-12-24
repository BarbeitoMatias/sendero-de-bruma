using System.Collections;
using DG.Tweening;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;
using Yarn.Unity;

public class ParkRangerTrailStart : MonoBehaviour
{
	public enum State
	{
		Hiding = 0,
		JumpscareMoveToPlayer = 1,
		JumpscareTalkToPlayer = 2,
		GoToChair = 3,
		OnChair = 4,
		GoToPlayer = 5,
		TalkToPlayer = 6,
		GoToGate = 7,
		OnGate = 8,
		Standing = 9,
		GoToChairFinal = 10
	}

	private NavMeshAgent navMeshAgent;

	private Animator animator;

	public Transform lookHere;

	public Vector3 lookHereAtStart;

	private Vector3 navTarget;

	public bool conversing;

	private float lerpSpeed = 3f;

	private float fovAtStart;

	public Rig head;

	public Rig rightArm;

	public Rig leftArm;

	private bool go;

	public bool moving;

	public State state;

	private Vector3 lookPos;

	public Transform targetPos1;

	public bool pos1 = true;

	public Transform targetPos2;

	public GameObject gun;

	public Transform chairWaypoint;

	public Transform chairTransform;

	public Transform chairGetUpTransform;

	public Transform gateWaypoint;

	public Transform gate;

	private bool finalConvo;

	private bool finalConvo2;

	private bool canTriggerStandingConvo;

	public MeshRenderer monitorScreen;

	public Material material1;

	public Material material2;

	public AudioSource keysAS;

	public AudioSource gateAS;

	private string controlsText;

	public AudioSource footsteps;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		state = State.Hiding;
		fovAtStart = GameManager.instance.fpCamera.fieldOfView;
		head.weight = 1f;
		lookHereAtStart = lookHere.localPosition;
		controlsText = "";
	}

	private void Update()
	{
		switch (state)
		{
		case State.JumpscareMoveToPlayer:
		{
			if (pos1)
			{
				float maxDistanceDelta = 3f * Time.deltaTime;
				base.transform.position = Vector3.MoveTowards(base.transform.position, targetPos1.position, maxDistanceDelta);
				FaceTarget(targetPos1.position);
				if (Vector3.Distance(targetPos1.position, base.transform.position) <= 0.5f)
				{
					pos1 = false;
				}
				break;
			}
			float maxDistanceDelta2 = 5f * Time.deltaTime;
			base.transform.position = Vector3.MoveTowards(base.transform.position, targetPos2.position, maxDistanceDelta2);
			FaceTarget(GameManager.instance.playerFP.transform.position);
			if (Vector3.Distance(targetPos2.position, base.transform.position) <= 0.1f)
			{
				state = State.JumpscareTalkToPlayer;
				animator.SetInteger("State", 1);
				animator.applyRootMotion = true;
			}
			break;
		}
		case State.JumpscareTalkToPlayer:
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
			FaceTarget(GameManager.instance.playerFP.transform.position);
			break;
		case State.GoToChair:
			if ((double)Vector3.Distance(navTarget, base.transform.position) <= 0.1)
			{
				state = State.OnChair;
				SitDown();
			}
			break;
		case State.GoToPlayer:
			SetDestination(GameManager.instance.playerFP.transform);
			if (Vector3.Distance(navTarget, base.transform.position) <= 1.5f)
			{
				FaceTarget(lookPos);
				StartTalkToPlayer();
			}
			break;
		case State.GoToGate:
			if (Vector3.Distance(navTarget, base.transform.position) <= 1f)
			{
				state = State.OnGate;
				FaceTarget(lookPos);
				StartCoroutine(OpenGate());
			}
			break;
		case State.TalkToPlayer:
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
			Vector3 forward = lookHere.position - GameManager.instance.fpCamera.transform.position;
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * 10f);
			FaceTarget(GameManager.instance.playerFP.transform.position);
			break;
		}
		case State.Standing:
			if (canTriggerStandingConvo)
			{
				Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(lookHere.position);
				if (!(vector.x > 0f) || !(vector.x < 1f) || !(vector.y > 0f) || !(vector.y < 1f) || !(vector.z > 0f))
				{
					StartTalkToPlayer();
				}
			}
			break;
		case State.GoToChairFinal:
			if ((double)Vector3.Distance(navTarget, base.transform.position) <= 0.1)
			{
				state = State.OnChair;
				SitDown();
			}
			break;
		case State.Hiding:
		case State.OnChair:
		case State.OnGate:
			break;
		}
	}

	public void StartTalkToPlayer()
	{
		StopAllCoroutines();
		state = State.TalkToPlayer;
		GameManager.instance.uIManager.controlsText.text = "";
		if (!GameManager.instance.isConversing)
		{
			GameManager.instance.phone.ClosePhone();
			animator.SetInteger("State", 1);
			footsteps.Pause();
			GameManager.instance.firstPersonController.enabled = false;
			GameManager.instance.ShowCursor();
			moving = false;
			conversing = true;
			navMeshAgent.isStopped = true;
			GameManager.instance.isConversing = true;
		}
		UpdateHeadRig(head, 1f, 0.25f);
		if (finalConvo2)
		{
			GameManager.instance.uIManager.StartDialogue("RangerAfterEnd");
		}
		else if (finalConvo)
		{
			GameManager.instance.uIManager.StartDialogue("RangerFlashLight");
		}
		else
		{
			GameManager.instance.uIManager.StartDialogue("RangerKeys");
		}
		if (GameManager.instance.uIManager.controlsText.text != "")
		{
			controlsText = GameManager.instance.uIManager.controlsText.text;
			GameManager.instance.uIManager.controlsText.text = "";
		}
	}

	public void StartJumpScare()
	{
		state = State.JumpscareMoveToPlayer;
		animator.SetInteger("State", -1);
		navMeshAgent.enabled = false;
	}

	public void TalkToPlayer()
	{
		GameManager.instance.isConversing = true;
		conversing = true;
		GameManager.instance.phone.ClosePhone();
		GameManager.instance.ShowCursor();
		lookHere.parent = base.transform.parent;
		state = State.JumpscareTalkToPlayer;
	}

	private void SetDestination(Transform target)
	{
		navMeshAgent.enabled = true;
		lookPos = target.position + target.forward;
		animator.SetInteger("State", 0);
		animator.applyRootMotion = false;
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 7f * Time.deltaTime);
	}

	[YarnCommand("ExitConversationPR")]
	public void ExitConversation(string state)
	{
		navMeshAgent.enabled = true;
		switch (state)
		{
		case "CheckComputer":
			conversing = false;
			GameManager.instance.firstPersonController.enabled = true;
			GameManager.instance.HideCursor();
			GameManager.instance.isConversing = false;
			GameManager.instance.uIManager.EndDialogue();
			UpdateHeadRig(head, 0f, 0.25f);
			navMeshAgent.isStopped = false;
			SetDestination(chairWaypoint);
			footsteps.Play();
			this.state = State.GoToChair;
			GameManager.instance.trailStartManager.state = TrailStartManager.State.Normal;
			break;
		case "OpenGate":
			conversing = false;
			GameManager.instance.firstPersonController.enabled = true;
			GameManager.instance.HideCursor();
			GameManager.instance.isConversing = false;
			GameManager.instance.uIManager.EndDialogue();
			UpdateHeadRig(head, 0f, 0.25f);
			navMeshAgent.isStopped = false;
			SetDestination(gateWaypoint);
			footsteps.Play();
			this.state = State.GoToGate;
			break;
		case "End":
			conversing = false;
			GameManager.instance.firstPersonController.enabled = true;
			GameManager.instance.HideCursor();
			GameManager.instance.isConversing = false;
			GameManager.instance.uIManager.EndDialogue();
			UpdateHeadRig(head, 0f, 0.25f);
			this.state = State.Standing;
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "FlashlightUse");
			GameManager.instance.trailStartManager.flashLightRecieved = true;
			finalConvo2 = true;
			StartCoroutine(WaitForStandingConvo());
			break;
		case "End2":
			conversing = false;
			GameManager.instance.firstPersonController.enabled = true;
			GameManager.instance.HideCursor();
			GameManager.instance.isConversing = false;
			GameManager.instance.uIManager.EndDialogue();
			UpdateHeadRig(head, 0f, 0.25f);
			navMeshAgent.isStopped = false;
			this.state = State.GoToChairFinal;
			SetDestination(chairWaypoint);
			footsteps.Play();
			finalConvo2 = true;
			StartCoroutine(SubLookedSerious());
			break;
		}
		lookHere.parent = base.transform;
		lookHere.localPosition = lookHereAtStart;
		if (controlsText != "")
		{
			GameManager.instance.uIManager.controlsText.text = controlsText;
			controlsText = "";
		}
	}

	public IEnumerator SubLookedSerious()
	{
		yield return new WaitForSeconds(2f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "LookedSerious"), 5f);
	}

	public IEnumerator WaitForStandingConvo()
	{
		canTriggerStandingConvo = false;
		yield return new WaitForSeconds(2f);
		canTriggerStandingConvo = true;
	}

	[YarnCommand("TakeKeys")]
	public void TakeKeys()
	{
		GameManager.instance.uIManager.EndDialogue();
		StartCoroutine(GameManager.instance.uIManager.FadeTakeKeys());
	}

	[YarnCommand("TakeFlashLight")]
	public void TakeFlashLight()
	{
		GameManager.instance.uIManager.EndDialogue();
		StartCoroutine(GameManager.instance.uIManager.FadeTakeFlashLight());
	}

	[YarnCommand("EnableBadGuy")]
	public void EnableBadGuy()
	{
		StartCoroutine(GameManager.instance.trailStartManager.BadGuy());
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

	public void SitDown()
	{
		navMeshAgent.enabled = false;
		animator.applyRootMotion = false;
		animator.SetInteger("State", 3);
		footsteps.Pause();
		base.transform.position = chairTransform.position;
		base.transform.localRotation = chairTransform.localRotation;
		gun.SetActive(value: false);
		rightArm.weight = 1f;
		leftArm.weight = 1f;
		base.gameObject.layer = 0;
		foreach (Transform item in base.transform)
		{
			item.gameObject.layer = 0;
		}
		monitorScreen.material = material2;
		if (!finalConvo)
		{
			StartCoroutine(SitCoroutine());
		}
	}

	private IEnumerator SitCoroutine()
	{
		yield return new WaitForSeconds(10f);
		GetUp();
	}

	public void GetUp()
	{
		monitorScreen.material = material1;
		StartCoroutine(_GetUp());
	}

	private IEnumerator _GetUp()
	{
		animator.SetInteger("State", 1);
		animator.applyRootMotion = true;
		base.transform.position = chairWaypoint.position;
		base.transform.localRotation = chairWaypoint.localRotation;
		navMeshAgent.enabled = true;
		rightArm.weight = 0f;
		leftArm.weight = 0f;
		yield return new WaitForSeconds(1f);
		go = true;
		moving = true;
		footsteps.Play();
		SetDestination(GameManager.instance.playerFP.transform);
		footsteps.Play();
		state = State.GoToPlayer;
	}

	public IEnumerator OpenGate()
	{
		animator.SetInteger("State", 1);
		footsteps.Pause();
		animator.applyRootMotion = true;
		navMeshAgent.isStopped = true;
		yield return new WaitForSeconds(0.5f);
		gate.DOLocalRotate(new Vector3(0f, 90f, 0f), 1f);
		gateAS.Play();
		yield return new WaitForSeconds(1.5f);
		navMeshAgent.isStopped = false;
		SetDestination(GameManager.instance.playerFP.transform);
		footsteps.Play();
		state = State.GoToPlayer;
		finalConvo = true;
	}

	public void LookHereDeparent()
	{
		lookHere.parent = base.transform.parent;
	}

	public void CheckOpenDoor()
	{
		if ((state == State.GoToPlayer || state == State.GoToGate || state == State.GoToChair) && !GameManager.instance.trailStartManager.guardHouseDoorOpen && !GameManager.instance.trailStartManager.isPlayerInside)
		{
			GameManager.instance.trailStartManager.OpenGuardHouseDoor();
		}
	}

	public void CheckCloseDoor()
	{
		if (state == State.GoToChairFinal)
		{
			GameManager.instance.trailStartManager.CloseGuardHouseDoor();
		}
	}
}
