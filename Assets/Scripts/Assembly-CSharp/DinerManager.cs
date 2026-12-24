using System.Collections;
using DG.Tweening;
using UnityEngine;
using Yarn.Unity;

public class DinerManager : MonoBehaviour
{
	public enum DinerState
	{
		PlayerAway = 0,
		PlayerOutside = 1,
		PlayerInside = 2,
		PlayerSeated = 3,
		InWashroom = 4
	}

	public GameObject dinerDoor;

	public LayerMask doorMask;

	public GameObject playerInside;

	public GameObject playerOutside;

	public GameObject playerSeat;

	public GameObject playerGetUpTransform;

	public GameObject playerSeatCollider;

	public Camera SeatCam;

	public DrivingCam drivingCam;

	public Waitress waitress;

	public bool canGoToWashroom = true;

	public bool canPlayerPee = true;

	public bool washroomDoorOpen;

	public GameObject washroomDoorCollider;

	public PeeTrigger peeTrigger;

	public GameObject washroomDoorNormal;

	public BadGuyDiner badGuy;

	public Transform barDoor1;

	public Transform barDoor2;

	public Transform washroomDoor;

	public float foodOrder;

	public float drinkOrder;

	public DinerState dinerState;

	private InMemoryVariableStorage variableStorage;

	public DinerBooth[] booths;

	public DinerBooth originalBooth;

	public DinerBooth activeBooth;

	public bool playerLockedToSeat;

	public bool playerSittingFirstTime = true;

	public bool waitressIntroDone;

	public bool waitressOrderTaken;

	public bool playerPeed;

	public bool badGuyWaiting;

	public bool badGuyinWashroom;

	public bool badGuyGoingToWashroom;

	public bool playerFoodRecieved;

	public bool playerEaten;

	public bool playerWaitingForCheck;

	public bool dinerDone;

	public DinerNPC[] dinerNPCs;

	public AudioSource doorOpenAS;

	public AudioSource doorCloseAS;

	public GameObject sac;

	public GameObject shovel;

	public GameObject badGuyFood;

	private void Awake()
	{
		if (PlayerPrefs.GetInt("FromMenu", 0) == 1)
		{
			Object.FindAnyObjectByType<TestingFirstScene>().inTestMode = false;
			PlayerPrefs.SetInt("FromMenu", 0);
		}
	}

	private void Start()
	{
		dinerState = DinerState.PlayerOutside;
	}

	private void Update()
	{
		Ray ray = Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition);
		RaycastHit hitInfo;
		switch (dinerState)
		{
		case DinerState.PlayerOutside:
			if (Physics.Raycast(ray, out hitInfo, 20f, doorMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition && hitInfo.collider.gameObject == dinerDoor.gameObject && hitInfo.distance < 1.5f)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToInsideDiner());
				if (!waitressIntroDone)
				{
					TurnOffSeats();
				}
				else
				{
					TurnOnSeats();
				}
			}
			break;
		case DinerState.PlayerInside:
		{
			if (!Physics.Raycast(ray, out hitInfo, 20f, doorMask) || !GameManager.instance.inputHandler.mouseLeftClickDown || !(hitInfo.distance < 1.5f))
			{
				break;
			}
			if (hitInfo.collider.gameObject == dinerDoor.gameObject && !GameManager.instance.uIManager.inTransition && !GameManager.instance.isConversing)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToOutsideDiner());
				break;
			}
			if (hitInfo.collider.gameObject == washroomDoorCollider.gameObject && canGoToWashroom && waitressIntroDone)
			{
				if (!washroomDoorOpen)
				{
					OpenBathroomDoor();
				}
				else
				{
					CloseBathroomDoor();
				}
				break;
			}
			DinerBooth[] array = booths;
			foreach (DinerBooth dinerBooth in array)
			{
				if (hitInfo.collider.gameObject == dinerBooth.seatCollider && !GameManager.instance.isConversing)
				{
					activeBooth = dinerBooth;
					GameManager.instance.dinerManager.waitress.headSittingTarget.position = dinerBooth.movingCam.transform.position;
					StartCoroutine(GameManager.instance.uIManager.FadeToDinerSeat());
				}
			}
			break;
		}
		case DinerState.PlayerSeated:
			if (GameManager.instance.isConversing)
			{
				break;
			}
			if (GameManager.instance.inputHandler.spaceInput && !GameManager.instance.uIManager.inTransition && !playerLockedToSeat)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeToFPSDiner());
				GameManager.instance.uIManager.controlsText.text = "";
				if (waitress.state == Waitress.State.ApproachPlayer)
				{
					waitress.StartRandomWalk();
				}
			}
			activeBooth.foodTray.EatFood();
			break;
		case DinerState.InWashroom:
			if (!Physics.Raycast(ray, out hitInfo, 20f, doorMask) || !GameManager.instance.inputHandler.mouseLeftClickDown)
			{
				break;
			}
			if (hitInfo.distance < 2f && hitInfo.collider.gameObject == peeTrigger.gameObject && !peeTrigger.isPeeing)
			{
				if (canPlayerPee)
				{
					peeTrigger.StartPee();
				}
				else if (playerPeed)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "IWasDoneWithIt"));
				}
			}
			else if (hitInfo.distance < 1.5f && hitInfo.collider.gameObject == washroomDoorCollider.gameObject && canGoToWashroom)
			{
				if (!washroomDoorOpen)
				{
					OpenBathroomDoor();
				}
				else
				{
					CloseBathroomDoor();
				}
			}
			break;
		}
	}

	public void TurnOnSeats()
	{
		DinerBooth[] array = booths;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].seatCollider.SetActive(value: true);
		}
	}

	public void TurnOffSeats()
	{
		DinerBooth[] array = booths;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].seatCollider.SetActive(value: false);
		}
	}

	public void OpenBarDoors()
	{
		barDoor1.DORotate(new Vector3(0f, 87.61f, 0f), 0.5f);
		barDoor2.DORotate(new Vector3(0f, -271f, 0f), 0.5f);
	}

	public void CloseBarDoors()
	{
		barDoor1.DORotate(new Vector3(0f, 0f, 0f), 0.5f);
		barDoor2.DORotate(new Vector3(0f, -180f, 0f), 0.5f);
	}

	public void DisableWashroomCollider()
	{
		washroomDoorCollider.GetComponent<BoxCollider>();
	}

	public void OpenBathroomDoor()
	{
		washroomDoor.DOLocalRotate(new Vector3(0f, -81f, 0f), 0.5f);
		doorOpenAS.Play();
		washroomDoorOpen = true;
	}

	public void CloseBathroomDoor()
	{
		washroomDoor.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.5f);
		doorCloseAS.Play();
		washroomDoorOpen = false;
	}

	[YarnCommand("SetOrder")]
	public void SetOrder()
	{
		variableStorage = Object.FindObjectOfType<InMemoryVariableStorage>();
		variableStorage.TryGetValue<float>("$food_order", out foodOrder);
		variableStorage.TryGetValue<float>("$drink_order", out drinkOrder);
	}

	public void PlayerEnterWashroom()
	{
		dinerState = DinerState.InWashroom;
	}

	public void PlayerExitWashroom()
	{
		dinerState = DinerState.PlayerInside;
		if (playerPeed)
		{
			_ = washroomDoorOpen;
		}
	}

	public void FinishEating()
	{
		StartCoroutine(_FinishEating());
	}

	public IEnumerator _FinishEating()
	{
		yield return new WaitForSeconds(2f);
		if (!GameManager.instance.dinerManager.badGuyGoingToWashroom)
		{
			GameManager.instance.dinerManager.badGuyGoingToWashroom = true;
			GameManager.instance.dinerManager.badGuy.GetUp();
		}
		yield return new WaitForSeconds(4f);
		waitress.StartGoFinishEating();
	}

	public void TurnNPCDialogueOff()
	{
		DinerNPC[] array = dinerNPCs;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].GetComponent<BoxCollider>().enabled = false;
		}
		badGuy.GetComponent<BoxCollider>().enabled = false;
	}

	public void TurnNPCDialogueOn()
	{
		DinerNPC[] array = dinerNPCs;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].GetComponent<BoxCollider>().enabled = true;
		}
		badGuy.GetComponent<BoxCollider>().enabled = true;
	}

	public void BadGuyHides()
	{
		OpenBathroomDoor();
		StartCoroutine(GameManager.instance.rVController.OpenDoorBadGuy());
		GameManager.instance.rVController.CloseBathroomDoor();
		GameManager.instance.rVController.bathroomDoorJammed = true;
		badGuy.gameObject.SetActive(value: false);
		sac.SetActive(value: false);
		shovel.SetActive(value: false);
		badGuyFood.SetActive(value: false);
		OpenBathroomDoor();
	}

	public IEnumerator _PeeSub()
	{
		yield return new WaitForSeconds(20f);
		if (!playerPeed)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ReallyPee"), 5f);
			StartCoroutine(_PeeSub());
		}
	}
}
