using UnityEngine;
using UnityEngine.AI;

public class Zombie : MonoBehaviour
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

	public AudioSource hitAS;

	public AudioSource headshotAS;

	private NavMeshAgent navMeshAgent;

	private Animator animator;

	private Vector3 navTarget;

	public State state;

	public float gruntTimer;

	public AudioClip[] clips;

	public AudioClip deathClip;

	public AudioClip[] hitClips;

	public bool isDead;

	public int shotsHit;

	public float distanceFromPlayer;

	public float timer = 5f;

	private void Awake()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 3);
		state = State.Wait;
		distanceFromPlayer = Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position);
		navMeshAgent.enabled = false;
	}

	private void Update()
	{
		distanceFromPlayer = Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position);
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
		if (timer > 0f)
		{
			timer -= Time.deltaTime;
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
			else if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) >= 1.7f && Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) < 15f)
			{
				state = State.Run;
				navMeshAgent.enabled = true;
				SetDestination(MinigameManager.instance.fpc.transform);
				animator.SetInteger("State", 0);
				animator.applyRootMotion = true;
			}
			break;
		case State.Run:
			SetDestination(MinigameManager.instance.fpc.transform);
			if (distanceFromPlayer <= 1.7f)
			{
				state = State.Attack;
				animator.SetInteger("State", 1);
				navMeshAgent.enabled = false;
				FaceTarget(MinigameManager.instance.fpc.transform.position);
			}
			else if (distanceFromPlayer >= 15f && timer < 0f)
			{
				navMeshAgent.enabled = false;
				state = State.Wait;
			}
			break;
		case State.Attack:
			if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) >= 1.7f)
			{
				state = State.Run;
				SetDestination(MinigameManager.instance.fpc.transform);
				animator.SetInteger("State", 0);
				animator.applyRootMotion = true;
				navMeshAgent.enabled = true;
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
		MinigameManager.instance.zombiesAlive--;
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

	public void HitPlayer()
	{
		if (Vector3.Distance(MinigameManager.instance.fpc.transform.position, base.transform.position) <= 1.5f)
		{
			MinigameManager.instance.PlayerHit();
			hitAS.clip = hitClips[Random.Range(0, hitClips.Length)];
			hitAS.Play();
		}
	}
}
