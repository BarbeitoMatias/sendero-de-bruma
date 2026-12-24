using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;
using Yarn.Unity;

public class CultistCamp : MonoBehaviour
{
	public NavMeshAgent navMeshAgent;

	private Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public Transform waypoint1;

	public Transform lookAt;

	public AudioSource whistlingAS;

	public AudioSource footstepsAS;

	public bool faceTarget;

	public AudioSource scaryVoilin;

	public Rig headRig;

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
			footstepsAS.Stop();
			faceTarget = true;
		}
		if (faceTarget)
		{
			FaceTarget(lookAt.position);
		}
	}

	public void StartWhistling()
	{
		whistlingAS.Play();
	}

	[YarnCommand("MoveBehindTree")]
	public void MoveBehindTree()
	{
		SetDestination(waypoint1);
		footstepsAS.Play();
		whistlingAS.Stop();
	}

	[YarnCommand("PlayMid")]
	public void PlayMid()
	{
		scaryVoilin.Play();
	}

	private void SetDestination(Transform target, bool? run = null)
	{
		navMeshAgent.enabled = true;
		moving = true;
		lookPos = target.position + target.forward;
		animator.SetInteger("State", 0);
		animator.applyRootMotion = false;
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
		headRig.weight = 0f;
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 7f * Time.deltaTime);
	}
}
