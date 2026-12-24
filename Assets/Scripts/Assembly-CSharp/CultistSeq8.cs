using System.Collections;
using UnityEngine;
using UnityEngine.AI;
using UnityEngine.Animations.Rigging;

public class CultistSeq8 : MonoBehaviour
{
	public enum Area
	{
		A = 0,
		B = 1,
		C = 2,
		D = 3,
		E = 4,
		F = 5,
		G = 6,
		H = 7,
		I = 8,
		J = 9,
		K = 10
	}

	[HideInInspector]
	public NavMeshAgent navMeshAgent;

	[HideInInspector]
	public Animator animator;

	private Vector3 navTarget;

	private Vector3 lookPos;

	private bool moving;

	public AudioSource footstepsStairs;

	public AudioSource footstepsInside;

	public AudioSource whistlingAS;

	public AudioSource knifeStabAS;

	public AudioSource realizeAS;

	public bool faceTarget;

	private Transform lookAt;

	private Transform lookAtHead;

	public Rig head;

	public Rig arm;

	public Transform outsideDoorWaypoint;

	public Transform lookInDoor;

	public Transform i1Waypoint;

	public Transform lookInI1;

	public Transform i2Waypoint;

	public Transform lookInI2;

	public Transform i3Waypoint;

	public Transform lookInI3;

	public Transform xWaypoint;

	public Transform lookInX;

	public Transform j1Waypoint;

	public Transform lookInJ1;

	public Transform j2Waypoint;

	public Transform lookInJ2;

	public Transform j3Waypoint;

	public Transform lookInJ3;

	public Transform yWaypoint;

	public Transform lookInY;

	public GameObject flashLight;

	public bool isRunning;

	private bool jumpscareMovement;

	private Vector3 playerforwardPos;

	private float yPos;

	public AudioSource woodCreakAS;

	public AudioClip[] woodCreakClips;

	private bool stairsUpFootstepsStarted;

	private bool stairsDownFootstepsStarted;

	private bool followingPlayer;

	public bool isGoingToX;

	public bool isAtX;

	public Transform portaPottyStartPos;

	public AudioSource grassFootsteps;

	public AudioSource runningOnStairsAS;

	public AudioSource runningOnGrassAS;

	public bool isChase;

	public float chaseSpeed = 2f;

	public GameObject sickle;

	public Area area;

	public bool isFacingUnderBed;

	[Space(20f)]
	[Header("TEST ONLY")]
	public bool speedUpCultit;

	public TestingWatchTower testing;

	public int frameCount = 30;

	private void Awake()
	{
		navMeshAgent = GetComponent<NavMeshAgent>();
		animator = GetComponent<Animator>();
		animator.SetInteger("State", 3);
		if (TestingWatchTower.instance.testingState != TestingWatchTower.TestingState.StartSequence8CultistAtX)
		{
			RunUpstairs();
		}
	}

	private void Update()
	{
		if (isFacingUnderBed)
		{
			LookAtPlayerUnderBed();
		}
		if (moving && !GameManager.instance.watchTowerManager.seq8JumpscareHaunting && Vector3.Distance(navTarget, base.transform.position) <= 0.4f)
		{
			moving = false;
			faceTarget = true;
			if (lookAt == lookInDoor)
			{
				animator.SetInteger("State", 0);
				if (!GameManager.instance.watchTowerManager.isDoorOpen)
				{
					StartCoroutine(KnockOnDoor());
				}
				else if (GameManager.instance.watchTowerManager.isDoorOpen)
				{
					StartCoroutine(ComeInside());
				}
			}
			else if (lookAt == lookInI1)
			{
				animator.SetInteger("State", 2);
				animator.applyRootMotion = true;
				woodCreakAS.clip = woodCreakClips[0];
				woodCreakAS.Play();
				StartCoroutine(GoToI2());
			}
			else if (lookAt == lookInI2)
			{
				animator.SetInteger("State", 7);
				animator.applyRootMotion = true;
				woodCreakAS.clip = woodCreakClips[1];
				woodCreakAS.Play();
				StartCoroutine(GoToI3());
			}
			else if (lookAt == lookInI3)
			{
				animator.SetInteger("State", 8);
				animator.applyRootMotion = true;
				woodCreakAS.clip = woodCreakClips[2];
				woodCreakAS.Play();
				GameManager.instance.watchTowerManager.lowDeepAS.Play();
				StartCoroutine(GoToX());
				GameManager.instance.watchTowerManager.lowDeepAS.Play();
			}
			else if (lookAt == lookInX)
			{
				animator.SetInteger("State", 0);
				isGoingToX = false;
				isAtX = true;
				GameManager.instance.watchTowerManager.reliefAS.Play();
				StartCoroutine(ReachedX());
			}
			else if (lookAt == lookInJ1)
			{
				StartCoroutine(GoToJ2());
				animator.SetInteger("State", 2);
				animator.applyRootMotion = true;
				runningOnGrassAS.Stop();
				GameManager.instance.watchTowerManager.lowDeepAS.Play();
				StartCoroutine(FadeAudioSource.FadeToZeroAndReset(GameManager.instance.watchTowerManager.chaseUpstairsAS, 1f));
			}
			else if (lookAt == lookInJ2)
			{
				StartCoroutine(GoToJ3());
				animator.SetInteger("State", 7);
				animator.applyRootMotion = true;
			}
			else if (lookAt == lookInJ3)
			{
				StartCoroutine(GoToShed());
				animator.SetInteger("State", 2);
				animator.applyRootMotion = true;
				GameManager.instance.watchTowerManager.lowDeepAS.Play();
			}
			else if (lookAt == lookInY)
			{
				animator.SetInteger("State", 12);
				animator.applyRootMotion = true;
			}
			else if (lookAt == null)
			{
				faceTarget = false;
				animator.SetInteger("State", 0);
			}
			footstepsInside.Stop();
			footstepsStairs.Stop();
			grassFootsteps.Stop();
		}
		if (faceTarget)
		{
			FaceTarget(lookAt.position);
		}
		if (jumpscareMovement)
		{
			playerforwardPos = GameManager.instance.playerFP.transform.position + GameManager.instance.playerFP.transform.forward * 0.7f;
			base.transform.position = Vector3.MoveTowards(base.gameObject.transform.position, playerforwardPos, 6.5f * Time.deltaTime);
			base.transform.position = new Vector3(base.gameObject.transform.position.x, yPos, base.gameObject.transform.position.z);
			FaceTarget(GameManager.instance.playerFP.transform.position);
		}
	}

	public void LookAtPlayer()
	{
		FaceTarget(GameManager.instance.playerFP.transform.position);
	}

	public void LookAtPlayerUnderBed()
	{
		FaceTarget(GameManager.instance.watchTowerManager.playerUnderBed.transform.position);
	}

	public void StopWalking()
	{
		moving = false;
		animator.SetInteger("State", 0);
	}

	public void RunUpstairs()
	{
		isRunning = true;
		SetDestination(outsideDoorWaypoint);
		lookAt = lookInDoor;
	}

	public void FollowPlayer()
	{
		frameCount++;
		if (frameCount > 10)
		{
			frameCount = 0;
			isRunning = true;
			followingPlayer = true;
			SetDestination(GameManager.instance.playerFP.transform, true);
		}
	}

	public void FollowPlayerChase()
	{
		frameCount++;
		if (frameCount > 30)
		{
			frameCount = 0;
			isRunning = true;
			followingPlayer = false;
			SetDestination(GameManager.instance.playerFP.transform, true);
		}
	}

	public void FollowPlayerUnderBed()
	{
		isRunning = true;
		followingPlayer = true;
		SetDestination(GameManager.instance.watchTowerManager.underBedJumpscarePostion, true);
	}

	public void JumpScarePose()
	{
		moving = false;
		animator.SetInteger("State", 6);
	}

	public void JumpScarePoseUnderBed()
	{
		moving = false;
		animator.SetInteger("State", 11);
	}

	private void SetDestination(Transform target, bool? run = null)
	{
		faceTarget = false;
		navMeshAgent.enabled = true;
		moving = true;
		lookPos = target.position + target.forward;
		animator.applyRootMotion = true;
		navTarget = target.position;
		navMeshAgent.SetDestination(navTarget);
		if (isRunning)
		{
			if (!followingPlayer)
			{
				animator.SetInteger("State", 5);
				if (testing.inTestMode && speedUpCultit)
				{
					navMeshAgent.speed = 8f;
				}
				else
				{
					navMeshAgent.speed = 3.5f;
				}
				if (isChase)
				{
					navMeshAgent.speed = chaseSpeed;
				}
			}
			else if (followingPlayer)
			{
				animator.SetInteger("State", 10);
				navMeshAgent.speed = 7f;
			}
		}
		else
		{
			animator.SetInteger("State", 1);
			navMeshAgent.speed = 1f;
			animator.applyRootMotion = false;
		}
	}

	private void FaceTarget(Vector3 destination)
	{
		Vector3 forward = destination - base.transform.position;
		forward.y = 0f;
		Quaternion b = Quaternion.LookRotation(forward);
		base.transform.rotation = Quaternion.Slerp(base.transform.rotation, b, 7f * Time.deltaTime);
	}

	public void JumpscareMove()
	{
		yPos = base.gameObject.transform.position.y;
		jumpscareMovement = true;
	}

	public void EnterArea(int i)
	{
		switch (i)
		{
		case 0:
			area = Area.A;
			break;
		case 1:
			area = Area.B;
			break;
		case 2:
			area = Area.C;
			break;
		case 3:
			area = Area.D;
			break;
		case 4:
			area = Area.E;
			break;
		case 5:
			area = Area.F;
			break;
		case 6:
			area = Area.G;
			break;
		case 7:
			area = Area.H;
			break;
		case 8:
			area = Area.I;
			break;
		case 9:
			area = Area.J;
			break;
		case 10:
			area = Area.K;
			break;
		}
	}

	public void UpdateHeadRig(Rig head, float weight, float duration)
	{
		StartCoroutine(_UpdateHeadRig(head, weight, duration));
	}

	private IEnumerator _UpdateHeadRig(Rig head, float weight, float duration)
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

	public IEnumerator KnockOnDoor()
	{
		animator.SetInteger("State", 9);
		yield return new WaitForSeconds(0.5f);
		animator.SetInteger("State", 0);
		GameManager.instance.watchTowerManager.DoorSlam();
		if (testing.inTestMode && speedUpCultit)
		{
			yield return new WaitForSeconds(Random.Range(1, 5));
			animator.SetInteger("State", 9);
			yield return new WaitForSeconds(0.5f);
			animator.SetInteger("State", 0);
			GameManager.instance.watchTowerManager.DoorSlam();
		}
		else
		{
			yield return new WaitForSeconds(Random.Range(1, 5));
			animator.SetInteger("State", 9);
			yield return new WaitForSeconds(0.5f);
			animator.SetInteger("State", 0);
			GameManager.instance.watchTowerManager.DoorSlam();
			yield return new WaitForSeconds(Random.Range(1, 5));
			animator.SetInteger("State", 9);
			yield return new WaitForSeconds(0.5f);
			animator.SetInteger("State", 0);
			GameManager.instance.watchTowerManager.DoorSlam();
			yield return new WaitForSeconds(Random.Range(1, 5));
			animator.SetInteger("State", 9);
			yield return new WaitForSeconds(0.5f);
			animator.SetInteger("State", 0);
			GameManager.instance.watchTowerManager.DoorSlam();
			yield return new WaitForSeconds(Random.Range(1, 5));
			animator.SetInteger("State", 9);
			yield return new WaitForSeconds(0.5f);
			animator.SetInteger("State", 0);
			GameManager.instance.watchTowerManager.DoorSlam();
			yield return new WaitForSeconds(Random.Range(1, 5));
			animator.SetInteger("State", 9);
			yield return new WaitForSeconds(0.5f);
			animator.SetInteger("State", 0);
		}
		GameManager.instance.watchTowerManager.DoorSlamOpen();
		StartCoroutine(ComeInside());
	}

	public IEnumerator ComeInside()
	{
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		GameManager.instance.watchTowerManager.pissedOffAS.Stop();
		yield return new WaitForSeconds(1f);
		whistlingAS.Play();
		GameManager.instance.ambienceSeq8AudioSource2.Play();
		GameManager.instance.watchTowerManager.tensionAS.Play();
		GameManager.instance.watchTowerManager.tensionBeforeTheFallAS.Play();
		GameManager.instance.watchTowerManager.horrorHeartBeatAS.volume = 0f;
		GameManager.instance.watchTowerManager.horrorHeartBeatAS.Play();
		StartCoroutine(FadeAudioSource.StartFade(GameManager.instance.watchTowerManager.horrorHeartBeatAS, 5f, 0.5f));
		isRunning = false;
		SetDestination(i1Waypoint);
		footstepsInside.Play();
		lookAt = lookInI1;
		faceTarget = false;
	}

	public IEnumerator GoToI2()
	{
		yield return new WaitForSeconds(4.79f);
		isRunning = false;
		SetDestination(i2Waypoint);
		footstepsInside.Play();
		lookAt = lookInI2;
		faceTarget = false;
	}

	public IEnumerator GoToI3()
	{
		yield return new WaitForSeconds(4.79f);
		isRunning = false;
		SetDestination(i3Waypoint);
		footstepsInside.Play();
		lookAt = lookInI3;
		faceTarget = false;
	}

	public IEnumerator GoToX()
	{
		yield return new WaitForSeconds(4.79f);
		isRunning = false;
		footstepsInside.Play();
		SetDestination(xWaypoint);
		lookAt = lookInX;
		isGoingToX = true;
	}

	public void GoToJ1Early()
	{
		isRunning = true;
		SetDestination(j1Waypoint);
		lookAt = lookInJ1;
		faceTarget = false;
	}

	public void GoToJ1()
	{
		whistlingAS.Play();
		isRunning = true;
		SetDestination(j1Waypoint);
		lookAt = lookInJ1;
		faceTarget = false;
	}

	public IEnumerator GoToJ2()
	{
		yield return new WaitForSeconds(4.79f);
		isRunning = false;
		SetDestination(j2Waypoint);
		grassFootsteps.Play();
		lookAt = lookInJ2;
		faceTarget = false;
		GameManager.instance.watchTowerManager.seq8TriggerStopFromGoingUp.SetActive(value: true);
	}

	public IEnumerator GoToJ3()
	{
		yield return new WaitForSeconds(4.79f);
		isRunning = false;
		SetDestination(j3Waypoint);
		grassFootsteps.Play();
		lookAt = lookInJ3;
		faceTarget = false;
	}

	public IEnumerator GoToShed()
	{
		yield return new WaitForSeconds(4.79f);
		isRunning = false;
		SetDestination(yWaypoint);
		lookAt = lookInY;
		grassFootsteps.Play();
	}

	public void HideFlashLight()
	{
		flashLight.SetActive(value: false);
		UpdateHeadRig(arm, 0f, 0.1f);
	}

	public void StartStairsFootsteps()
	{
		if (lookAt == lookInDoor && !stairsUpFootstepsStarted)
		{
			stairsUpFootstepsStarted = true;
			footstepsStairs.Play();
		}
	}

	public void StartAtX()
	{
		lookAt = lookInX;
		faceTarget = true;
	}

	public void StartAtPortaPotty()
	{
		lookAt = lookInX;
		faceTarget = true;
	}

	private IEnumerator ReachedX()
	{
		yield return new WaitForSeconds(2f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Ambience", 1f, 0f));
		StartCoroutine(FadeAudioSource.FadeToZeroAndReset(GameManager.instance.watchTowerManager.horrorHeartBeatAS, 1f));
	}
}
