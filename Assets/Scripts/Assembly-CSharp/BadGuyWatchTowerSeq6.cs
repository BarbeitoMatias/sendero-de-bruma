using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class BadGuyWatchTowerSeq6 : MonoBehaviour
{
	private NavMeshAgent navMeshAgent;

	public Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public Light badGuyLight;

	public Transform viewPoint;

	public Rig head;

	public Transform lookHere;

	public bool walkingBack;

	public Transform waypoint;

	public Transform targetPos1;

	public Transform facingPosition;

	public bool runningAtStart;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 1);
	}

	private void Update()
	{
		if (runningAtStart)
		{
			float maxDistanceDelta = 3f * Time.deltaTime;
			base.transform.position = Vector3.MoveTowards(base.transform.position, targetPos1.position, maxDistanceDelta);
			FaceTarget(facingPosition.position);
			if (Vector3.Distance(targetPos1.position, base.transform.position) <= 0.5f)
			{
				runningAtStart = false;
				animator.SetInteger("State", 1);
				animator.applyRootMotion = true;
			}
		}
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 7f * Time.deltaTime);
	}

	public IEnumerator LightOn()
	{
		yield return new WaitForSeconds(1f);
		float timer = 0f;
		while (timer < 3f)
		{
			timer += Time.deltaTime;
			float intensity = Mathf.Lerp(0f, 1f, timer / 3f);
			badGuyLight.intensity = intensity;
			yield return null;
		}
	}

	public void UpdateHeadRig(float weight, float duration)
	{
		StartCoroutine(_UpdateHeadRig(weight, duration));
	}

	private IEnumerator _UpdateHeadRig(float weight, float duration)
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

	public void WalkAway()
	{
		walkingBack = true;
		SetDestination(waypoint);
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

	public void StartJumpscare()
	{
		animator.SetInteger("State", 3);
		runningAtStart = true;
	}
}
