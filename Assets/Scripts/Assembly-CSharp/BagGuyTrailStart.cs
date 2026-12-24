using System.Collections;
using UnityEngine;
using UnityEngine.AI;

public class BagGuyTrailStart : MonoBehaviour
{
	private NavMeshAgent navMeshAgent;

	private Animator animator;

	public Transform WindowWaypoint;

	public Transform WindowWaypoint2;

	private Vector3 lookPos;

	private Vector3 navTarget;

	private bool moving;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 1);
	}

	private void Update()
	{
		if (moving && Vector3.Distance(navTarget, base.transform.position) <= 1.5f)
		{
			FaceTarget(lookPos);
			moving = false;
			animator.SetInteger("State", 1);
		}
	}

	public void StartWalking()
	{
		SetDestination(WindowWaypoint);
	}

	public void StartWalkingAway()
	{
		StartCoroutine(_StartWalkingAway());
	}

	public IEnumerator _StartWalkingAway()
	{
		yield return new WaitForSeconds(10f);
		SetDestination(WindowWaypoint2);
	}

	private void SetDestination(Transform target)
	{
		moving = true;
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
}
