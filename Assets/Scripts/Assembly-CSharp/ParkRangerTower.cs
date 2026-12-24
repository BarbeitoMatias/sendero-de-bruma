using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class ParkRangerTower : MonoBehaviour
{
	private NavMeshAgent navMeshAgent;

	public Animator animator;

	public Transform lookHere;

	public Vector3 lookHereAtStart;

	private Vector3 navTarget;

	private Vector3 lookPos;

	public bool conversing;

	public Light billyLight;

	public AudioSource takeSuppliesAS;

	public Transform waypointDownstairs;

	public Rig head;

	public GameObject suppliesBox;

	public bool walkingDownstairs;

	public AudioSource footsteps;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 4);
	}

	private void Update()
	{
		if (walkingDownstairs && Vector3.Distance(navTarget, base.transform.position) <= 1f)
		{
			base.gameObject.SetActive(value: false);
		}
	}

	public IEnumerator LightOnBilly()
	{
		yield return new WaitForSeconds(1f);
		float timer = 0f;
		while (timer < 3f)
		{
			timer += Time.deltaTime;
			float intensity = Mathf.Lerp(0f, 0.35f, timer / 3f);
			billyLight.intensity = intensity;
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

	public void WalkDownstairs()
	{
		footsteps.Play();
		walkingDownstairs = true;
		SetDestination(waypointDownstairs);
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
}
