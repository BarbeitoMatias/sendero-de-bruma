using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;
using Yarn.Unity;

public class BadGuyDiner : MonoBehaviour
{
	public enum State
	{
		Sitting = 0,
		Talking = 1,
		GoToWait = 2,
		Waiting = 3,
		GoingToWashroom = 4,
		InWashroom = 5
	}

	private NavMeshAgent navMeshAgent;

	private Animator animator;

	public Transform getUpTransform;

	public Transform washroomWaypoint;

	public Transform waitWaypoint;

	public Transform waitAim;

	private bool go;

	public bool moving;

	private Vector3 lookPos;

	private Vector3 navTarget;

	public Transform lookHere;

	private float distance;

	public bool conversing;

	private float lerpSpeed = 3f;

	private float fovAtStart;

	public State state;

	public LayerMask layerMask;

	public Rig head;

	public bool staredOnce;

	public float amplitudeX = 1f;

	public float frequencyX = 1f;

	public float amplitudeY = 1f;

	public float frequencyY = 1f;

	public float amplitudeHeadX = 1f;

	public float frequencyHeadX = 1f;

	public float amplitudeHeadY = 1f;

	public float frequencyHeadY = 1f;

	public float amplitudeArmX = 1f;

	public float frequencyArmX = 1f;

	public float amplitudeArmY = 1f;

	public float frequencyArmY = 1f;

	private Vector3 refPos;

	public Transform headPosition;

	public Transform spine;

	public Transform arm1;

	public Transform arm2;

	private Vector3 refPos2;

	public Vector3 refAngle;

	public Vector3 refAngleHead;

	public Vector3 refAngleArm1;

	public Vector3 refAngleArm2;

	public bool applyHeadMovement;

	private void Start()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		state = State.Sitting;
		fovAtStart = GameManager.instance.fpCamera.fieldOfView;
		animator.SetInteger("State", 2);
		staredOnce = false;
	}

	private void Update()
	{
		if (applyHeadMovement)
		{
			HeadMovement();
		}
		switch (state)
		{
		case State.Sitting:
			GeneralDialogue();
			break;
		case State.Talking:
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
			Vector3 forward = lookHere.position - GameManager.instance.fpCamera.transform.position;
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
			break;
		}
		case State.GoToWait:
			if ((double)Vector3.Distance(navTarget, base.transform.position) <= 0.1)
			{
				FaceTarget(lookPos);
				if (go)
				{
					moving = false;
					go = false;
					state = State.Waiting;
					animator.SetInteger("State", 2);
				}
			}
			break;
		case State.Waiting:
			FaceTarget(waitAim.position);
			break;
		case State.GoingToWashroom:
		case State.InWashroom:
			break;
		}
	}

	public void GetUp()
	{
		GetComponent<BoxCollider>().enabled = true;
		navMeshAgent.enabled = true;
		base.transform.position = getUpTransform.position;
		StartWalk();
	}

	public void StartWalk()
	{
		state = State.GoingToWashroom;
		GetComponent<NavMeshAgent>().isStopped = false;
		go = true;
		moving = true;
		SetDestination(washroomWaypoint);
	}

	private void SetDestination(Transform target)
	{
		lookPos = target.position + target.forward;
		animator.SetInteger("State", 0);
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
		state = State.GoToWait;
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 3f * Time.deltaTime);
	}

	public void GeneralDialogue()
	{
		if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && hitInfo.distance < 1.5f && hitInfo.collider.gameObject == base.gameObject && !GameManager.instance.isConversing)
		{
			StopAllCoroutines();
			GameManager.instance.phone.ClosePhone();
			animator.speed = 0f;
			GameManager.instance.firstPersonController.enabled = false;
			GameManager.instance.ShowCursor();
			conversing = true;
			GameManager.instance.isConversing = true;
			GameManager.instance.uIManager.StartDialogue("Bad_Guy");
			UpdateHeadRig(head, 0.8f, 0.25f, disableAnim: true);
			state = State.Talking;
			GameManager.instance.uIManager.controlsText.text = "";
			if (GameManager.instance.dinerManager.waitress.state == Waitress.State.ApproachPlayer && !GameManager.instance.dinerManager.waitressIntroDone)
			{
				GameManager.instance.dinerManager.waitress.StartRandomWalk();
			}
		}
	}

	[YarnCommand("ExitConversationBG")]
	public void ExitConversation()
	{
		conversing = false;
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.HideCursor();
		GameManager.instance.isConversing = false;
		GameManager.instance.uIManager.EndDialogue();
		UpdateHeadRig(head, 0f, 0.25f, disableAnim: true);
		animator.speed = 1f;
		state = State.Sitting;
		if (!GameManager.instance.dinerManager.waitressIntroDone)
		{
			GameManager.instance.dinerManager.waitress.StartApproachState();
		}
	}

	[YarnCommand("HeStared")]
	public void HeStared()
	{
		Debug.Log("HeStared2");
		Debug.Log("HeStared");
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HeStared"));
		staredOnce = true;
	}

	public void UpdateHeadRig(Rig head, float weight, float duration, bool disableAnim = false)
	{
		StartCoroutine(_UpdateHeadRig(head, weight, duration, disableAnim));
	}

	private IEnumerator _UpdateHeadRig(Rig head, float weight, float duration, bool disableAnim = false)
	{
		bool later = true;
		if (!animator.enabled)
		{
			animator.enabled = true;
			later = false;
			applyHeadMovement = false;
		}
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
		if (disableAnim && later)
		{
			animator.enabled = false;
			refPos = headPosition.localPosition;
			refPos2 = spine.position;
			applyHeadMovement = true;
			refAngle = spine.localEulerAngles;
			refAngleHead = headPosition.localEulerAngles;
			refAngleArm1 = arm1.localEulerAngles;
			refAngleArm2 = arm2.localEulerAngles;
		}
	}

	public void HeadMovement()
	{
		float num = amplitudeX * (Mathf.PerlinNoise(Time.time * frequencyX, 1f) - 0.5f);
		float num2 = amplitudeY * (Mathf.PerlinNoise(1f, Time.time * frequencyY) - 0.5f);
		float num3 = amplitudeY * (Mathf.PerlinNoise(1f, Time.time * frequencyY) - 0.5f);
		_ = new Vector3(refPos.x, refPos.y, refPos.z) + headPosition.up * num2 / 10f + headPosition.right * num / 10f;
		_ = new Vector3(refPos2.x, refPos2.y, refPos2.z) + headPosition.up * num2 / 10f + headPosition.right * num / 10f;
		new Vector3(num / 10f, num2 / 10f, num3 / 10f);
		float num4 = amplitudeHeadX * (Mathf.PerlinNoise(Time.time * frequencyHeadX, 1f) - 0.5f);
		float num5 = amplitudeHeadY * (Mathf.PerlinNoise(1f, Time.time * frequencyHeadY) - 0.5f);
		float num6 = amplitudeHeadY * (Mathf.PerlinNoise(1f, Time.time * frequencyHeadY) - 0.5f);
		Vector3 vector = new Vector3(refAngleHead.x + num4, refAngleHead.y + num5, refAngleHead.z + num6);
		Debug.Log("d values" + num4 + " " + num5 + " " + num6);
		Vector3 vector2 = refAngleHead;
		Debug.Log("refAngleHead " + vector2.ToString());
		vector2 = vector;
		Debug.Log("angle " + vector2.ToString());
		headPosition.localRotation = Quaternion.Euler(vector.x, vector.y, vector.z);
		float num7 = amplitudeArmX * (Mathf.PerlinNoise(Time.time * frequencyArmX, 1f) - 0.5f);
		float num8 = amplitudeArmY * (Mathf.PerlinNoise(1f, Time.time * frequencyArmY) - 0.5f);
		float num9 = amplitudeArmY * (Mathf.PerlinNoise(1f, Time.time * frequencyArmY) - 0.5f);
		Vector3 vector3 = new Vector3(refAngleArm1.x + num7, refAngleArm1.y + num8, refAngleArm1.z + num9);
		arm1.localRotation = Quaternion.Euler(vector3.x, vector3.y, vector3.z);
		vector3 = new Vector3(refAngleArm2.x + num7, refAngleArm2.y + num8, refAngleArm2.z + num9);
		arm2.localRotation = Quaternion.Euler(vector3.x, vector3.y, vector3.z);
	}
}
