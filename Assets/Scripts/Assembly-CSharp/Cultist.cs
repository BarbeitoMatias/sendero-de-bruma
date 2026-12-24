using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class Cultist : MonoBehaviour
{
	public enum Area
	{
		A = 0,
		B = 1,
		C = 2,
		D = 3,
		E = 4,
		F = 5
	}

	public enum State
	{
		Hiding = 0,
		Walking = 1,
		Crouched = 2,
		WaitingAfterRitual = 3,
		GoDownstairs = 4
	}

	[HideInInspector]
	public NavMeshAgent navMeshAgent;

	private Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public Transform waypointEarly;

	public Transform waypoint1;

	public Transform waypoint1_5;

	public Transform waypoint2;

	public Transform waypoint2_5;

	private Transform lookAt;

	public Transform lookIn1;

	public Transform lookIn1_5;

	public Transform lookIn2;

	public Transform lookIn3;

	public AudioSource footsteps;

	public AudioSource dropAnimalAS;

	public AudioSource crackingAS;

	public AudioSource realizeAS;

	public bool faceTarget;

	private bool walkingEarly;

	private bool walking1;

	public bool jumpscareMovement;

	private Vector3 playerforwardPos;

	private float yPos;

	public Transform viewPoint;

	public Transform flashLightViewPoint;

	public Rig head;

	public MultiAimConstraint constraint;

	public bool ritualDone;

	public bool walkDownstairs;

	public bool hidingAroundCorner;

	public Area area;

	public State state;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 3);
	}

	private void Update()
	{
		if (moving && Vector3.Distance(navTarget, base.transform.position) <= 0.1f)
		{
			moving = false;
			animator.SetInteger("State", 0);
			footsteps.Stop();
			faceTarget = true;
			if (lookAt == lookIn1)
			{
				walkingEarly = true;
			}
			else if (lookAt == lookIn2)
			{
				walking1 = true;
				StartCoroutine(DropAnimal());
			}
			else if (lookAt == lookIn1_5)
			{
				state = State.Hiding;
				animator.SetInteger("State", -1);
				UpdateHeadRig(head, 1f, 0.25f);
			}
			else if (lookAt == lookIn3)
			{
				if (!walkDownstairs)
				{
					faceTarget = true;
					animator.SetInteger("State", -1);
					state = State.WaitingAfterRitual;
					GameManager.instance.watchTowerManager.whistlingAS.Play();
					UpdateHeadRig(head, 1f, 0.25f);
				}
			}
			else if (lookAt == null)
			{
				faceTarget = false;
				GameManager.instance.watchTowerManager.seq5CultistGone = true;
				base.gameObject.SetActive(value: false);
			}
		}
		if (faceTarget)
		{
			FaceTarget(lookAt.position);
		}
		if (jumpscareMovement)
		{
			playerforwardPos = GameManager.instance.playerFP.transform.position + GameManager.instance.playerFP.transform.forward * 0.7f;
			base.transform.position = Vector3.MoveTowards(base.gameObject.transform.position, playerforwardPos, 6.5f * Time.deltaTime);
			base.transform.position = new Vector3(base.gameObject.transform.position.x, yPos, base.gameObject.transform.position.z);
			FaceTarget(GameManager.instance.playerFP.transform.position);
		}
	}

	public void JumpscareMove()
	{
		yPos = base.gameObject.transform.position.y;
		jumpscareMovement = true;
	}

	public void StartWalkingEarly()
	{
		SetDestination(waypointEarly);
		footsteps.Play();
		lookAt = lookIn1;
	}

	public void StartWalking()
	{
		SetDestination(waypoint1);
		footsteps.Play();
		faceTarget = false;
		lookAt = lookIn2;
		state = State.Walking;
		hidingAroundCorner = false;
		UpdateHeadRig(head, 0f, 0.25f);
	}

	public void StartWalking2()
	{
		SetDestination(waypoint2);
		footsteps.Play();
		footsteps.volume = 0.5f;
		faceTarget = false;
		lookAt = null;
		hidingAroundCorner = false;
		UpdateHeadRig(head, 0f, 0.25f);
	}

	public void HideAroundCorner()
	{
		SetDestination(waypoint1_5);
		footsteps.Play();
		faceTarget = false;
		lookAt = lookIn1_5;
		hidingAroundCorner = true;
	}

	public void StandAndWait()
	{
		footsteps.Stop();
		faceTarget = false;
		animator.SetInteger("State", 0);
		moving = false;
		state = State.Hiding;
		navMeshAgent.enabled = false;
		hidingAroundCorner = false;
	}

	private IEnumerator DropAnimal()
	{
		yield return new WaitForSeconds(0.5f);
		state = State.Crouched;
		faceTarget = false;
		animator.SetInteger("State", 4);
		crackingAS.Play();
		yield return new WaitForSeconds(2f);
		dropAnimalAS.Play();
		yield return new WaitForSeconds(5f);
		GameManager.instance.watchTowerManager.skullParent.SetActive(value: true);
		yield return new WaitForSeconds(7f);
		if (!jumpscareMovement)
		{
			ritualDone = true;
			crackingAS.Stop();
			WalkDownstairs();
		}
	}

	public void WalkDownstairs()
	{
		walkDownstairs = true;
		if (ritualDone)
		{
			animator.SetInteger("State", 0);
			state = State.Walking;
			StartWalking2();
		}
	}

	public void StopWalking()
	{
		moving = false;
		animator.SetInteger("State", 0);
	}

	public void JumpScarePose()
	{
		moving = false;
		animator.SetInteger("State", 6);
	}

	public void StandUp()
	{
		animator.SetInteger("State", 0);
		moving = false;
	}

	public void FollowPlayer()
	{
		SetDestination(GameManager.instance.playerFP.transform, true);
	}

	public void LookAtPlayer()
	{
		FaceTarget(GameManager.instance.playerFP.transform.position);
	}

	private void SetDestination(Transform target, bool? run = null)
	{
		navMeshAgent.enabled = true;
		moving = true;
		lookPos = target.position + target.forward;
		if (!run.HasValue || run == false)
		{
			animator.SetInteger("State", 1);
			animator.applyRootMotion = false;
		}
		else
		{
			animator.SetInteger("State", 5);
			navMeshAgent.speed = 4f;
			animator.applyRootMotion = true;
		}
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

	public void EnterArea(int i)
	{
		switch (i)
		{
		case 1:
			area = Area.A;
			break;
		case 2:
			area = Area.B;
			break;
		case 3:
			area = Area.C;
			break;
		case 4:
			area = Area.D;
			break;
		case 5:
			area = Area.E;
			break;
		case 6:
			area = Area.F;
			break;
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
}
