using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class CultistCampSeq8 : MonoBehaviour
{
	public Animator animator;

	public bool facePlayer;

	public Rig Head;

	public bool isLeader;

	public AudioSource gaspAS;

	public NavMeshAgent navMesh;

	private void Start()
	{
		animator = GetComponent<Animator>();
		if (isLeader)
		{
			animator.SetInteger("State", 1);
		}
		navMesh = GetComponent<NavMeshAgent>();
	}

	private void Update()
	{
		if (facePlayer)
		{
			FaceTarget(GameManager.instance.firstPersonController.transform.position);
		}
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 7f * Time.deltaTime);
	}
}
