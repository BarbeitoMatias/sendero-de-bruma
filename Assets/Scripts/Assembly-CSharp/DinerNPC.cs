using System.Collections;
using UnityEngine;
using UnityEngine.Animations.Rigging;
using Yarn.Unity;

public class DinerNPC : MonoBehaviour
{
	public enum State
	{
		Normal = 0,
		Talking = 1
	}

	public string dialogueNode;

	private Animator animator;

	public LayerMask layerMask;

	public bool conversing;

	public Rig head;

	private float lerpSpeed = 3f;

	private float fovAtStart;

	public Transform lookHere;

	public AudioSource eatingAS;

	public AudioSource creepyAS;

	public State state;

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

	public Transform headPosition;

	public Transform arm1;

	public Transform arm2;

	public Vector3 refAngleHead;

	public Vector3 refAngleArm1;

	public Vector3 refAngleArm2;

	public bool applyHeadMovement;

	private void Start()
	{
		fovAtStart = GameManager.instance.fpCamera.fieldOfView;
		animator = GetComponent<Animator>();
	}

	private void Update()
	{
		if (applyHeadMovement)
		{
			HeadMovement();
		}
		if (state == State.Normal)
		{
			GeneralDialogue();
		}
		else if (state == State.Talking)
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, fovAtStart - 20f, Time.deltaTime * lerpSpeed);
			Vector3 forward = lookHere.position - GameManager.instance.fpCamera.transform.position;
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * lerpSpeed);
		}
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
			GameManager.instance.uIManager.StartDialogue(dialogueNode);
			UpdateHeadRig(head, 0.8f, 0.25f, disableAnim: true);
			state = State.Talking;
			GameManager.instance.uIManager.controlsText.text = "";
			if (GameManager.instance.dinerManager.waitress.state == Waitress.State.ApproachPlayer && !GameManager.instance.dinerManager.waitressIntroDone)
			{
				GameManager.instance.dinerManager.waitress.StartRandomWalk();
			}
			if (eatingAS != null)
			{
				eatingAS.Pause();
			}
		}
	}

	[YarnCommand("ExitConversationNPC")]
	public void ExitConversation()
	{
		conversing = false;
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.HideCursor();
		GameManager.instance.isConversing = false;
		GameManager.instance.uIManager.EndDialogue();
		UpdateHeadRig(head, 0f, 0.25f, disableAnim: true);
		animator.speed = 1f;
		state = State.Normal;
		if (!GameManager.instance.dinerManager.waitressIntroDone)
		{
			GameManager.instance.dinerManager.waitress.StartApproachState();
		}
		if (eatingAS != null)
		{
			eatingAS.Play();
		}
	}

	[YarnCommand("PlayCreepySFX")]
	public void PlayCreepyAS()
	{
		creepyAS.Play();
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
			applyHeadMovement = true;
			refAngleHead = headPosition.localEulerAngles;
			refAngleArm1 = arm1.localEulerAngles;
			refAngleArm2 = arm2.localEulerAngles;
		}
	}

	public void HeadMovement()
	{
		float num = amplitudeHeadX * (Mathf.PerlinNoise(Time.time * frequencyHeadX, 1f) - 0.5f);
		float num2 = amplitudeHeadY * (Mathf.PerlinNoise(1f, Time.time * frequencyHeadY) - 0.5f);
		float num3 = amplitudeHeadY * (Mathf.PerlinNoise(1f, Time.time * frequencyHeadY) - 0.5f);
		Vector3 vector = new Vector3(refAngleHead.x + num, refAngleHead.y + num2, refAngleHead.z + num3);
		headPosition.localRotation = Quaternion.Euler(vector.x, vector.y, vector.z);
		float num4 = amplitudeArmX * (Mathf.PerlinNoise(Time.time * frequencyArmX, 1f) - 0.5f);
		float num5 = amplitudeArmY * (Mathf.PerlinNoise(1f, Time.time * frequencyArmY) - 0.5f);
		float num6 = amplitudeArmY * (Mathf.PerlinNoise(1f, Time.time * frequencyArmY) - 0.5f);
		Vector3 vector2 = new Vector3(refAngleArm1.x + num4, refAngleArm1.y + num5, refAngleArm1.z + num6);
		arm1.localRotation = Quaternion.Euler(vector2.x, vector2.y, vector2.z);
		vector2 = new Vector3(refAngleArm2.x + num4, refAngleArm2.y + num5, refAngleArm2.z + num6);
		arm2.localRotation = Quaternion.Euler(vector2.x, vector2.y, vector2.z);
	}
}
