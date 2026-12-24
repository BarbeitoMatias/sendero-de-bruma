using UnityEngine;
using UnityEngine.AI;

public class BadGuyWatchtower : MonoBehaviour
{
	private NavMeshAgent navMeshAgent;

	private Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public Transform duringPeeWaypoint;

	public Transform runOffWaypoint;

	public Transform runOffWaypoint2;

	public Transform towerLookAt;

	public bool movedToPee;

	public bool movedToAway;

	public bool switchToWp2;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 1);
	}

	private void Update()
	{
		if (moving)
		{
			if (Vector3.Distance(navTarget, base.transform.position) <= 0.1f)
			{
				if (!switchToWp2)
				{
					FaceTarget(towerLookAt.position);
					moving = false;
					animator.SetInteger("State", 1);
				}
				else
				{
					switchToWp2 = false;
					SetDestination(runOffWaypoint2);
				}
			}
		}
		else
		{
			FaceTarget(towerLookAt.position);
		}
	}

	public void StartWalking()
	{
		SetDestination(duringPeeWaypoint);
		navMeshAgent.speed = 1.12f;
		movedToPee = true;
	}

	public void StartWalking2()
	{
		SetDestination(runOffWaypoint);
		movedToAway = true;
		switchToWp2 = true;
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
