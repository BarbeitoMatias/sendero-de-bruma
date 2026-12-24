using UnityEngine;
using UnityEngine.AI;

public class ZombieTest : MonoBehaviour
{
	public enum State
	{
		Wait = 0,
		Run = 1,
		Attack = 2,
		Die = 3
	}

	public AudioSource gruntAS;

	public AudioSource splatterAS;

	private NavMeshAgent navMeshAgent;

	private Animator animator;

	private Vector3 navTarget;

	public State state;

	public float gruntTimer;

	public AudioClip[] clips;

	public AudioClip deathClip;

	public bool isDead;

	public int shotsHit;

	private NavMeshPath path;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 0);
		state = State.Run;
		path = new NavMeshPath();
	}

	private void Update()
	{
		if (isDead)
		{
			return;
		}
		gruntTimer -= Time.deltaTime;
		if (gruntTimer <= 0f)
		{
			gruntTimer = Random.Range(1.5f, 5.5f);
			gruntAS.clip = clips[Random.Range(0, clips.Length)];
			gruntAS.Play();
		}
		switch (state)
		{
		case State.Wait:
			if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) <= 1.7f)
			{
				state = State.Attack;
				animator.SetInteger("State", 1);
				navMeshAgent.enabled = false;
				FaceTarget(MinigameManager.instance.fpc.transform.position);
			}
			else if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) >= 1.7f)
			{
				state = State.Run;
				SetDestination(MinigameManager.instance.fpc.transform);
				animator.SetInteger("State", 0);
				animator.applyRootMotion = true;
			}
			break;
		case State.Run:
			SetDestination(MinigameManager.instance.fpc.transform);
			if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) <= 1.7f)
			{
				state = State.Attack;
				animator.SetInteger("State", 1);
				navMeshAgent.enabled = false;
				FaceTarget(MinigameManager.instance.fpc.transform.position);
			}
			break;
		case State.Attack:
			if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) >= 1.7f)
			{
				state = State.Run;
				SetDestination(MinigameManager.instance.fpc.transform);
				animator.SetInteger("State", 0);
				animator.applyRootMotion = true;
			}
			break;
		case State.Die:
			break;
		}
	}

	private void SetDestination(Transform target)
	{
		navMeshAgent.enabled = true;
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

	public void Die()
	{
		navMeshAgent.enabled = false;
		isDead = true;
		state = State.Die;
		animator.SetInteger("State", 2);
		splatterAS.Play();
		gruntAS.clip = deathClip;
		gruntAS.Play();
		GetComponent<BoxCollider>().enabled = false;
	}

	public void Hit()
	{
		animator.SetTrigger("Hit");
		state = State.Wait;
		navMeshAgent.enabled = false;
	}

	public void ReturnToState()
	{
		if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) <= 1.5f)
		{
			state = State.Attack;
			animator.SetInteger("State", 1);
			navMeshAgent.enabled = false;
		}
		else
		{
			state = State.Run;
			SetDestination(MinigameManager.instance.fpc.transform);
			animator.SetInteger("State", 0);
			animator.applyRootMotion = true;
		}
	}
}
