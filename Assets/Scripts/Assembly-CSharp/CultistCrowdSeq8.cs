using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class CultistCrowdSeq8 : MonoBehaviour
{
	[HideInInspector]
	public NavMeshAgent navMeshAgent;

	[HideInInspector]
	public Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public bool faceTarget;

	private Transform lookAt;

	private Transform lookAtHead;

	public Rig head;

	public bool isRunning;

	private bool followingPlayer;

	private bool jumpscareMovement;

	private Vector3 playerforwardPos;

	private float yPos;

	public Transform goToP;

	public bool mainAttacker;

	public bool atStartPoint;

	public bool stopLooking;

	public bool followPlayer;

	public AudioSource knifeStabAS;

	public AudioSource grassRunAS;

	public GameObject sickle;

	public int frameCount = 30;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 0);
		isRunning = true;
		SetDestination(goToP);
	}

	private void Update()
	{
		if (!stopLooking)
		{
			LookAtPlayer();
		}
		if (moving && !GameManager.instance.watchTowerManager.seq8JumpscareHaunting)
		{
			if (!atStartPoint)
			{
				if (Vector3.Distance(navTarget, base.transform.position) <= 0.4f)
				{
					moving = false;
					faceTarget = true;
					faceTarget = false;
					animator.SetInteger("State", 0);
					if (mainAttacker && !atStartPoint)
					{
						StartCoroutine(StartJumpscare());
					}
					grassRunAS.Stop();
					atStartPoint = true;
				}
			}
			else if (atStartPoint && !mainAttacker && Vector3.Distance(navTarget, base.transform.position) <= 4f)
			{
				grassRunAS.Stop();
				moving = false;
				faceTarget = true;
				faceTarget = false;
				animator.SetInteger("State", 0);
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

	public void LookAtPlayer()
	{
		FaceTarget(GameManager.instance.playerFP.transform.position);
	}

	public void StopWalking()
	{
		moving = false;
		animator.SetInteger("State", 0);
	}

	private IEnumerator StartJumpscare()
	{
		yield return new WaitForSeconds(2f);
		GameManager.instance.watchTowerManager.Seq8HuntTriggeredCrowd();
	}

	public void FollowPlayer()
	{
		frameCount++;
		if (frameCount > 30)
		{
			frameCount = 0;
			isRunning = true;
			followingPlayer = true;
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
		faceTarget = false;
		navMeshAgent.enabled = true;
		moving = true;
		lookPos = target.position + target.forward;
		animator.applyRootMotion = true;
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
		if (isRunning)
		{
			if (!followingPlayer)
			{
				animator.SetInteger("State", 5);
				navMeshAgent.speed = 5f;
			}
			else if (followingPlayer)
			{
				animator.SetInteger("State", 10);
				navMeshAgent.speed = 7f;
			}
		}
		else
		{
			animator.SetInteger("State", 1);
			navMeshAgent.speed = 1f;
			animator.applyRootMotion = false;
		}
		if (!grassRunAS.isPlaying)
		{
			grassRunAS.Play();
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
