using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class CultistTrailEnd : MonoBehaviour
{
	[HideInInspector]
	public NavMeshAgent navMeshAgent;

	[HideInInspector]
	public Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public AudioSource whistlingAS;

	public AudioSource knifeStabAS;

	public AudioSource realizeAS;

	public bool faceTarget;

	private Transform lookAt;

	public Transform lookAtHead;

	public Rig head;

	public Rig arm;

	public GameObject flashLight;

	public bool isRunning;

	private bool jumpscareMovement;

	private Vector3 playerforwardPos;

	private float yPos;

	private bool followingPlayer;

	public AudioSource runningOnGrassAS;

	public bool isChase;

	public GameObject sickleInHand;

	public GameObject sickleOnBelt;

	public TrailEndManager trailEndManager;

	public int frameCount = 30;

	private void Awake()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 5);
		isRunning = true;
		FollowPlayer();
	}

	private void Update()
	{
		if (moving && Vector3.Distance(navTarget, base.transform.position) <= 0.4f)
		{
			moving = false;
			faceTarget = true;
			if (lookAt == null)
			{
				faceTarget = false;
				animator.SetInteger("State", 0);
			}
			runningOnGrassAS.Stop();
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
		if (trailEndManager.cultistChasing)
		{
			SetDestination(GameManager.instance.playerFP.transform, true);
		}
		if (trailEndManager.cultistHaunting)
		{
			SetDestination(GameManager.instance.playerFP.transform, true);
		}
	}

	public void LookAtPlayer()
	{
		FaceTarget(GameManager.instance.playerFP.transform.position);
	}

	public void LookAtPlayerUnderBed()
	{
		FaceTarget(GameManager.instance.watchTowerManager.playerUnderBed.transform.position);
	}

	public void StopWalking()
	{
		moving = false;
		navMeshAgent.speed = 0f;
		navMeshAgent.Stop();
		animator.SetInteger("State", 0);
	}

	public void FollowPlayer()
	{
		frameCount++;
		if (frameCount > 10)
		{
			frameCount = 0;
			isRunning = true;
			followingPlayer = true;
			SetDestination(GameManager.instance.playerFP.transform, true);
		}
	}

	public void FollowPlayerChase()
	{
		frameCount++;
		if (frameCount > 30)
		{
			frameCount = 0;
			isRunning = true;
			followingPlayer = false;
			SetDestination(GameManager.instance.playerFP.transform, true);
		}
	}

	public void FollowPlayerUnderBed()
	{
		isRunning = true;
		followingPlayer = true;
		SetDestination(GameManager.instance.watchTowerManager.underBedJumpscarePostion, true);
	}

	public void JumpScarePose()
	{
		moving = false;
		animator.SetInteger("State", 6);
	}

	public void JumpScarePoseUnderBed()
	{
		moving = false;
		animator.SetInteger("State", 11);
	}

	private void SetDestination(Transform target, bool? run = null)
	{
		Debug.Log("setdestation to " + target.name);
		faceTarget = false;
		navMeshAgent.enabled = true;
		moving = true;
		lookPos = target.position + target.forward;
		animator.applyRootMotion = true;
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
		if (isRunning)
		{
			if (followingPlayer)
			{
				_ = followingPlayer;
			}
		}
		else
		{
			animator.SetInteger("State", 1);
			navMeshAgent.speed = 1f;
			animator.applyRootMotion = false;
		}
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 7f * Time.deltaTime);
	}

	public void JumpscareMove()
	{
		yPos = base.gameObject.transform.position.y;
		jumpscareMovement = true;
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
