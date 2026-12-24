using System.Collections;
using DG.Tweening;
using UnityEngine;

public class ItemPickUp : MonoBehaviour
{
	public enum CurrentItemType
	{
		PickupItem = 0,
		Bag = 1,
		Binoculars = 2,
		Matchbox = 3,
		Gas = 4,
		Wood = 5,
		Anemometer = 6,
		Compass = 7,
		Mug = 8,
		Spray = 9,
		Bucket = 10,
		FridgeFood = 11,
		Casserole = 12,
		Box = 13
	}

	private Ray ray;

	public bool inHand;

	public Transform itemHere;

	public Transform playerCam;

	public GameObject currentItem;

	public GameObject flashLightItem;

	public int itemsPickCount;

	public int inHandCount;

	public CurrentItemType currentItemType;

	public AudioSource pickUpAS;

	public AudioClip pickupClip;

	public bool inHandFlashlight;

	public bool inHandBag;

	public bool inHandBinoculars;

	public bool inHandMatchbox;

	public bool inHandGas;

	public bool inHandWood;

	public bool inHandAnemometer;

	public bool inHandCompass;

	public bool inHandMug;

	public bool inHandSpray;

	public bool inHandBucket;

	public bool inHandFridgeFood;

	public bool inHandSauce;

	public bool inHandCheese;

	public bool inHandPasta;

	public bool inHandPepperoni;

	public bool inHandTomato;

	public bool inHandPea;

	public bool inHandCasserole;

	public bool inHandBox;

	public GameObject bag;

	public FlashLight flashLight;

	public Matchbox matchBox;

	public Anemometer anemometer;

	public Compass compass;

	public GameObject mug;

	public BearSpray spray;

	public WaterPot bucket;

	public GameObject box;

	[HideInInspector]
	public GameObject binocularsModel;

	[HideInInspector]
	public GameObject wood;

	[HideInInspector]
	public GameObject initialFlashLightInHand;

	public GameObject woodPilePrefab;

	private void Update()
	{
		ray = Camera.main.ScreenPointToRay(Input.mousePosition);
		RaycastHit hitInfo;
		if (!GameManager.instance.isPaused)
		{
			if (GameManager.instance.inputHandler.fDown && inHandFlashlight)
			{
				if (flashLight.isOn)
				{
					flashLight.TurnFlashlightOff();
				}
				else
				{
					flashLight.TurnFlashlightOn();
				}
			}
			if (GameManager.instance.inputHandler.mouseLeftClickDown && Physics.Raycast(ray, out hitInfo) && Vector3.Distance(hitInfo.collider.gameObject.transform.position, base.transform.position) < 1.8f && !inHandFlashlight && hitInfo.collider.gameObject.tag == "Flashlight")
			{
				flashLightItem = hitInfo.collider.gameObject;
				flashLight = flashLightItem.GetComponent<FlashLight>();
				flashLightItem.transform.parent = itemHere;
				flashLightItem.transform.localPosition = new Vector3(-0.333f, 0.0803f, 0.0754f);
				flashLightItem.transform.localRotation = Quaternion.Euler(new Vector3(614.4f, 100.23f, 458.748f));
				if ((bool)flashLightItem.GetComponent<Rigidbody>())
				{
					flashLightItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "FlashlightUse");
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandFlashlight = true;
				flashLight.inHand = true;
				if (inHandBag)
				{
					bag.transform.localPosition = new Vector3(0.15f, 0f, 0.15f);
					bag.transform.localRotation = Quaternion.Euler(new Vector3(-90f, 25.3f, 0f));
				}
			}
		}
		if (inHand && !GameManager.instance.isPaused && GameManager.instance.inputHandler.gDown)
		{
			if (currentItemType == CurrentItemType.Bag)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandBag = false;
				inHandCount--;
				if (GameManager.instance.rVController != null && !GameManager.instance.rVController.bagOutsideRV)
				{
					currentItem.transform.parent = GameManager.instance.rVController.transform;
				}
				return;
			}
			if (currentItemType == CurrentItemType.Binoculars)
			{
				if (!GameManager.instance.fpCamera.GetComponent<Binoculars>().binocularsActive)
				{
					currentItem.transform.parent = null;
					if (currentItem.GetComponent<Rigidbody>() == null)
					{
						currentItem.AddComponent<Rigidbody>();
					}
					else
					{
						currentItem.GetComponent<Rigidbody>().isKinematic = false;
					}
					GameManager.instance.uIManager.controlsText.text = "";
					currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
					if ((bool)currentItem.GetComponent<AudioSource>())
					{
						StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
					}
					inHand = false;
					inHandBinoculars = false;
					inHandCount--;
					GameManager.instance.firstPersonController.canZoomIn = true;
				}
				return;
			}
			if (currentItemType == CurrentItemType.Matchbox)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandMatchbox = false;
				inHandCount--;
				GameManager.instance.firstPersonController.canZoomIn = true;
				matchBox = currentItem.GetComponent<Matchbox>();
				return;
			}
			if (currentItemType == CurrentItemType.Gas)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandGas = false;
				inHandCount--;
				GameManager.instance.firstPersonController.canZoomIn = true;
				return;
			}
			if (currentItemType == CurrentItemType.Anemometer)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandAnemometer = false;
				inHandCount--;
				anemometer.isRotating = false;
				anemometer.GlowOffInstant();
				GameManager.instance.firstPersonController.canZoomIn = true;
				return;
			}
			if (currentItemType == CurrentItemType.Compass)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandCompass = false;
				inHandCount--;
				GameManager.instance.firstPersonController.canZoomIn = true;
				return;
			}
			if (currentItemType == CurrentItemType.Wood)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandWood = false;
				inHandCount--;
				return;
			}
			if (currentItemType == CurrentItemType.Mug)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandMug = false;
				inHandCount--;
				return;
			}
			if (currentItemType == CurrentItemType.Spray && spray.canThrow)
			{
				spray.mySequence.Kill();
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandSpray = false;
				inHandCount--;
				return;
			}
			if (currentItemType == CurrentItemType.Bucket && !bucket.isfilled)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandBucket = false;
				inHandCount--;
				GameManager.instance.campfireManager.waterColliderParent.SetActive(value: false);
				return;
			}
			if (currentItemType == CurrentItemType.Casserole)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandCasserole = false;
				inHandCount--;
				GameManager.instance.watchTowerManager.casseroleColliderInsideFridge.enabled = false;
				if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4 && GameManager.instance.watchTowerManager.seq4FoodEaten)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "FoodInFridge"), 5f);
				}
				return;
			}
			if (currentItemType == CurrentItemType.FridgeFood)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandFridgeFood = false;
				inHandSauce = false;
				inHandCheese = false;
				inHandPepperoni = false;
				inHandPasta = false;
				inHandTomato = false;
				inHandPea = false;
				inHandCount--;
				GameManager.instance.uIManager.controlsText.text = "";
				return;
			}
			if (currentItemType == CurrentItemType.Box)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandBox = false;
				inHandCount--;
				return;
			}
		}
		if (!GameManager.instance.isPaused && !GameManager.instance.isConversing && GameManager.instance.inputHandler.mouseLeftClickDown && Physics.Raycast(ray, out hitInfo) && Vector3.Distance(hitInfo.collider.gameObject.transform.position, base.transform.position) < 1.8f)
		{
			if (hitInfo.collider.gameObject.tag == "Bag")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GtoThrow");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				if (!inHandFlashlight)
				{
					currentItem.transform.localPosition = new Vector3(-0.11f, -0.067f, 0.15f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-90f, 13.33f, 0f));
				}
				else
				{
					currentItem.transform.localPosition = new Vector3(0.1452f, -0.1233f, 0.1458f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-103.325f, 48.918f, -23.049f));
				}
				currentItemType = CurrentItemType.Bag;
				inHand = true;
				inHandBag = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				bag = currentItem;
			}
			else if (hitInfo.collider.gameObject.tag == "Binoculars")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "BinocularsUse");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.15f, 0f, 0.15f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-90f, 0f, 190.3f));
				currentItemType = CurrentItemType.Binoculars;
				inHand = true;
				inHandBinoculars = true;
				binocularsModel = currentItem;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
			}
			else if (hitInfo.collider.gameObject.tag == "Matchbox")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Match");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.2659f, -0.0014f, 0.1379f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-262.087f, 17.474f, -199.076f));
				currentItemType = CurrentItemType.Matchbox;
				inHand = true;
				inHandMatchbox = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				GameManager.instance.firstPersonController.canZoomIn = false;
			}
			else if (hitInfo.collider.gameObject.tag == "Gas")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Gas");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.118f, -0.038f, 0.08f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -79.63f, 0f));
				currentItemType = CurrentItemType.Gas;
				inHand = true;
				inHandGas = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
			}
			else if (hitInfo.collider.gameObject.tag == "Wood")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Wood");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.118f, -0.038f, 0.08f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -79.63f, 0f));
				currentItemType = CurrentItemType.Wood;
				inHand = true;
				inHandWood = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				if (GameManager.instance.watchTowerManager != null && GameManager.instance.watchTowerManager.isStoveOpen)
				{
					GameManager.instance.watchTowerManager.woodCheck.enabled = true;
				}
				wood = currentItem;
				wood.GetComponent<AudioSource>().Play();
			}
			else if (hitInfo.collider.gameObject.tag == "Anemometer")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ThrowAndUse");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.0527f, 0.04f, 0.0648f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0.131f, 19.915f, 2.331f));
				anemometer = currentItem.GetComponent<Anemometer>();
				if (GameManager.instance.watchTowerManager.state == WatchTowerManager.State.Inside)
				{
					Debug.Log("NOmometr");
					anemometer.isRotating = false;
				}
				else
				{
					Debug.Log("Anemometer");
					anemometer.isRotating = true;
					StartCoroutine(anemometer.StartMoving());
				}
				currentItemType = CurrentItemType.Anemometer;
				inHand = true;
				inHandAnemometer = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				GameManager.instance.firstPersonController.canZoomIn = false;
			}
			else if (hitInfo.collider.gameObject.tag == "Compass")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ThrowAndUse");
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(-0.06676f, 0.10009f, -0.09078f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-18.7f, 34.027f, -0.014f));
				currentItemType = CurrentItemType.Compass;
				inHand = true;
				inHandCompass = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				compass = currentItem.GetComponent<Compass>();
				GameManager.instance.firstPersonController.canZoomIn = false;
			}
			else if (hitInfo.collider.gameObject.tag == "Spray")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.019f, -0.047f, -0.001f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-7.815f, 100.061f, -16.339f));
				currentItemType = CurrentItemType.Spray;
				inHand = true;
				inHandSpray = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Gas");
				spray = currentItem.GetComponent<BearSpray>();
			}
			else if (hitInfo.collider.gameObject.tag == "Mug")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(0.002000548f, -0.004999101f, -0.02399222f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-100.36f, 58.218f, -96.18799f));
				currentItemType = CurrentItemType.Mug;
				inHand = true;
				inHandMug = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
			}
			else if (hitInfo.collider.gameObject.tag == "Bucket")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(-0.135f, -0.091f, 0.091f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-82.82f, -161.242f, 172.618f));
				currentItemType = CurrentItemType.Bucket;
				inHand = true;
				inHandBucket = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				bucket = currentItem.GetComponent<WaterPot>();
				if (GameManager.instance.campfireManager.campfireOn)
				{
					GameManager.instance.campfireManager.waterColliderParent.SetActive(value: true);
				}
			}
			else if (hitInfo.collider.gameObject.tag == "Casserole" && GameManager.instance.watchTowerManager.casserole.isPickable)
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(-0.144f, 0.025f, 0.059f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-128.917f, 12.573f, -0.8220215f));
				currentItemType = CurrentItemType.Casserole;
				inHand = true;
				inHandCasserole = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				GameManager.instance.watchTowerManager.casserole.pointLight.SetActive(value: false);
				GameManager.instance.watchTowerManager.casseroleColliderInsideFridge.enabled = true;
				if (GameManager.instance.watchTowerManager.seq4FoodCooked && !GameManager.instance.watchTowerManager.seq4FoodEaten && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "EatingInBed"), 5f);
				}
				else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6 && !GameManager.instance.watchTowerManager.casserole.isCold && !GameManager.instance.watchTowerManager.seq6FoodEaten)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "EatingInBed"), 5f);
				}
			}
			else if (hitInfo.collider.gameObject.tag == "Box")
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				currentItem.transform.localPosition = new Vector3(-0.125f, -0.104f, 0.149f);
				currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -77.5f, 0f));
				currentItemType = CurrentItemType.Box;
				inHand = true;
				inHandBox = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
			}
			else if (hitInfo.collider.gameObject.tag == "FridgeFood" && GameManager.instance.inputHandler.mouseInteraction)
			{
				if (inHand)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "HandsFull"), 2f);
					return;
				}
				GameManager.instance.inputHandler.mouseInteraction = false;
				_ = GameManager.instance.watchTowerManager.fridgeDoorOpen;
				currentItem = hitInfo.collider.gameObject;
				GetItemInHand(currentItem);
				if ((bool)currentItem.GetComponent<Rigidbody>())
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = true;
				}
				if (currentItem.transform.name != "Item Picked")
				{
					itemsPickCount++;
				}
				if (currentItem.name == "Sauce")
				{
					currentItem.transform.localPosition = new Vector3(-0.0692f, 0.075f, -0.1064f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0.05f, -38.513f, 10.997f));
					inHandSauce = true;
				}
				else if (currentItem.name == "Tomatoes")
				{
					currentItem.transform.localPosition = new Vector3(-0.0798f, 0.085f, -0.1015f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-4.815f, 116.057f, -9.899f));
					inHandTomato = true;
				}
				else if (currentItem.name == "Pea")
				{
					currentItem.transform.localPosition = new Vector3(-0.0798f, 0.085f, -0.1015f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-4.815f, 116.057f, -9.899f));
					inHandPea = true;
				}
				else if (currentItem.name == "Milk")
				{
					currentItem.transform.localPosition = new Vector3(-0.08f, 0.058f, -0.084f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0.731f, 571.067f, -0.39f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "Can")
				{
					currentItem.transform.localPosition = new Vector3(-0.085f, 0.0762f, -0.1032f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(2.585f, 294.074f, 9.736f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "Pepproni")
				{
					currentItem.transform.localPosition = new Vector3(-0.0724f, 0.1264f, -0.0831f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(88.771f, 50.644f, -152.525f));
					inHandPepperoni = true;
				}
				else if (currentItem.name == "Cheese")
				{
					currentItem.transform.localPosition = new Vector3(-0.016f, 0.122f, -0.018f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(82.853f, -154.424f, -7.534f));
					inHandCheese = true;
				}
				else if (currentItem.name == "CannedFood")
				{
					currentItem.transform.localPosition = new Vector3(-0.1017f, 0.0736f, -0.0674f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-5.814f, 119.599f, 13.237f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "CannedFish")
				{
					currentItem.transform.localPosition = new Vector3(-0.0949f, 0.0784f, -0.0731f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(2.251f, -63.594f, 59.46f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "Eggs")
				{
					currentItem.transform.localPosition = new Vector3(-0.0621f, 0.081f, -0.0655f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0.05f, -58.717f, 11.988f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "MeatTray")
				{
					currentItem.transform.localPosition = new Vector3(-0.094f, 0.07f, -0.087f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(5.39f, -51.367f, 68.029f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "Ham")
				{
					currentItem.transform.localPosition = new Vector3(-0.06f, 0.075f, -0.064f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(88.107f, 271.689f, 73.767f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "FrozenPack")
				{
					currentItem.transform.localPosition = new Vector3(-0.033f, -0.041f, -0.029f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-174.374f, 42.35201f, 178.14f));
					inHandFridgeFood = true;
				}
				else if (currentItem.name == "Pasta")
				{
					currentItem.transform.localPosition = new Vector3(-0.018f, 0.019f, -0.017f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-3.895f, 208.891f, -0.606f));
					inHandPasta = true;
				}
				else if (hitInfo.collider.gameObject.tag == "Box")
				{
					currentItem = hitInfo.collider.gameObject;
					GetItemInHand(currentItem);
					if ((bool)currentItem.GetComponent<Rigidbody>())
					{
						currentItem.GetComponent<Rigidbody>().isKinematic = true;
					}
					if (currentItem.transform.name != "Item Picked")
					{
						itemsPickCount++;
					}
					currentItem.transform.localPosition = new Vector3(-0.186f, -0.008f, -0.029f);
					currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -77.5f, 0f));
					currentItemType = CurrentItemType.Mug;
					inHand = true;
					inHandMug = true;
					pickUpAS.PlayOneShot(pickupClip, 0.1f);
					inHandCount = 1;
				}
				currentItemType = CurrentItemType.FridgeFood;
				inHand = true;
				inHandFridgeFood = true;
				pickUpAS.PlayOneShot(pickupClip, 0.1f);
				inHandCount = 1;
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GtoThrow");
			}
		}
		if (inHandFlashlight && GameManager.instance.inputHandler.gDown)
		{
			flashLightItem.transform.parent = null;
			if (flashLightItem.GetComponent<Rigidbody>() == null)
			{
				flashLightItem.AddComponent<Rigidbody>();
				flashLightItem.GetComponent<Rigidbody>().collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
			}
			else
			{
				flashLightItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			flashLightItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)flashLightItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(flashLightItem.GetComponent<AudioSource>()));
			}
			flashLight.TurnFlashlightOff();
			flashLight.inHand = false;
			inHandFlashlight = false;
		}
	}

	private IEnumerator PlayAudioOnThrow(AudioSource AS)
	{
		yield return new WaitForSeconds(0.2f);
		AS.Play();
	}

	private void GetItemInHand(GameObject item)
	{
		item.transform.parent = itemHere;
		item.transform.localPosition = Vector3.zero;
		item.transform.localRotation = Quaternion.Euler(Vector3.zero);
	}

	public void TakeFlashLight()
	{
		initialFlashLightInHand.SetActive(value: true);
		flashLightItem = initialFlashLightInHand.gameObject;
		flashLight = flashLightItem.GetComponent<FlashLight>();
		flashLightItem.transform.parent = itemHere;
		flashLightItem.transform.localPosition = new Vector3(-0.333f, 0.0803f, 0.0754f);
		flashLightItem.transform.localRotation = Quaternion.Euler(new Vector3(614.4f, 100.23f, 458.748f));
		if ((bool)flashLightItem.GetComponent<Rigidbody>())
		{
			flashLightItem.GetComponent<Rigidbody>().isKinematic = true;
		}
		inHandFlashlight = true;
		flashLight.inHand = true;
		flashLight.AtStart();
		pickUpAS.PlayOneShot(pickupClip, 0.1f);
		inHandCount = 1;
	}

	public void TakeFlashLight2()
	{
		flashLight = flashLightItem.GetComponent<FlashLight>();
		flashLightItem.transform.parent = itemHere;
		flashLightItem.transform.localPosition = new Vector3(-0.333f, 0.0803f, 0.0754f);
		flashLightItem.transform.localRotation = Quaternion.Euler(new Vector3(614.4f, 100.23f, 458.748f));
		if ((bool)flashLightItem.GetComponent<Rigidbody>())
		{
			flashLightItem.GetComponent<Rigidbody>().isKinematic = true;
		}
		inHandFlashlight = true;
		flashLight.inHand = true;
		flashLight.AtStart();
		pickUpAS.PlayOneShot(pickupClip, 0.1f);
		inHandCount = 1;
	}

	public void WoodInHand()
	{
		currentItem = Object.Instantiate(woodPilePrefab);
		GetItemInHand(currentItem);
		if ((bool)currentItem.GetComponent<Rigidbody>())
		{
			currentItem.GetComponent<Rigidbody>().isKinematic = true;
		}
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Wood");
		if (currentItem.transform.name != "Item Picked")
		{
			itemsPickCount++;
		}
		currentItem.transform.localPosition = new Vector3(0.118f, -0.038f, 0.08f);
		currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -79.63f, 0f));
		currentItemType = CurrentItemType.Wood;
		inHand = true;
		inHandWood = true;
		pickUpAS.PlayOneShot(pickupClip, 0.1f);
		inHandCount = 1;
		if (GameManager.instance.watchTowerManager != null && GameManager.instance.watchTowerManager.isStoveOpen)
		{
			GameManager.instance.watchTowerManager.woodCheck.enabled = true;
		}
		wood = currentItem;
		wood.GetComponent<AudioSource>().Play();
	}

	public void WoodToStove()
	{
		currentItem.transform.parent = null;
		GameManager.instance.uIManager.controlsText.text = "";
		inHand = false;
		inHandWood = false;
		inHandCount--;
		if (GameManager.instance.watchTowerManager != null)
		{
			GameManager.instance.watchTowerManager.woodCheck.enabled = false;
		}
		wood.transform.parent = null;
		wood.SetActive(value: false);
		wood = Object.Instantiate(woodPilePrefab);
		wood.transform.parent = GameManager.instance.watchTowerManager.woodStovePosition;
		wood.transform.localPosition = Vector3.zero;
		wood.transform.localEulerAngles = Vector3.zero;
		wood.gameObject.tag = "Untagged";
		GameManager.instance.watchTowerManager.wood = wood;
		GameManager.instance.watchTowerManager.woodPrevSeq = wood;
		wood.GetComponent<AudioSource>().Play();
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NeedToLight"));
	}

	public void MugInHand()
	{
		mug = GameManager.instance.watchTowerManager.mugInHand.gameObject;
		inHand = true;
		inHandMug = true;
		currentItem = mug;
		currentItemType = CurrentItemType.Mug;
	}

	public void SprayInHand()
	{
		currentItemType = CurrentItemType.Spray;
		inHand = true;
		inHandSpray = true;
		currentItem = GameManager.instance.campfireManager.bearSpray.gameObject;
		spray = currentItem.GetComponent<BearSpray>();
	}

	public void SprayInHandWatchTower()
	{
		GameManager.instance.watchTowerManager.bearSprayinHand.gameObject.SetActive(value: true);
		currentItemType = CurrentItemType.Spray;
		inHand = true;
		inHandSpray = true;
		currentItem = GameManager.instance.watchTowerManager.bearSprayinHand.gameObject;
		spray = currentItem.GetComponent<BearSpray>();
	}

	public void CasseroleBackInHand()
	{
		GameManager.instance.watchTowerManager.casserole.transform.parent = itemHere;
		currentItem.transform.localPosition = new Vector3(-0.144f, 0.025f, 0.059f);
		currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-128.917f, 12.573f, -0.8220215f));
	}

	public void BinoInHand()
	{
		currentItemType = CurrentItemType.Binoculars;
		inHand = true;
		inHandBinoculars = true;
		binocularsModel = GameManager.instance.watchTowerManager.seq6Binoculars;
	}

	public void BinoInHandFps()
	{
		currentItemType = CurrentItemType.Binoculars;
		inHand = true;
		inHandBinoculars = true;
		binocularsModel = GameManager.instance.watchTowerManager.binoculars;
		currentItem = GameManager.instance.watchTowerManager.binoculars;
		GetItemInHand(currentItem);
		currentItem.transform.localPosition = new Vector3(0.15f, 0f, 0.15f);
		currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-90f, 0f, 190.3f));
	}

	public void BoxHand()
	{
		currentItemType = CurrentItemType.Box;
		inHand = true;
		inHandBox = true;
		currentItem = GameManager.instance.watchTowerManager.suppliesBox;
		GameManager.instance.watchTowerManager.suppliesBox.SetActive(value: true);
	}

	public void DropAllItems()
	{
		if (inHandFlashlight)
		{
			flashLightItem.transform.parent = null;
			if (flashLightItem.GetComponent<Rigidbody>() == null)
			{
				flashLightItem.AddComponent<Rigidbody>();
				flashLightItem.GetComponent<Rigidbody>().collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
			}
			else
			{
				flashLightItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			flashLightItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)flashLightItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(flashLightItem.GetComponent<AudioSource>()));
			}
			flashLight.TurnFlashlightOff();
			flashLight.inHand = false;
			inHandFlashlight = false;
		}
		if (currentItemType == CurrentItemType.Bag)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandBag = false;
			inHandCount--;
			if (GameManager.instance.rVController != null && !GameManager.instance.rVController.bagOutsideRV)
			{
				currentItem.transform.parent = GameManager.instance.rVController.transform;
			}
		}
		else if (currentItemType == CurrentItemType.Binoculars)
		{
			if (!GameManager.instance.fpCamera.GetComponent<Binoculars>().binocularsActive)
			{
				currentItem.transform.parent = null;
				if (currentItem.GetComponent<Rigidbody>() == null)
				{
					currentItem.AddComponent<Rigidbody>();
				}
				else
				{
					currentItem.GetComponent<Rigidbody>().isKinematic = false;
				}
				GameManager.instance.uIManager.controlsText.text = "";
				currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
				if ((bool)currentItem.GetComponent<AudioSource>())
				{
					StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
				}
				inHand = false;
				inHandBinoculars = false;
				inHandCount--;
				GameManager.instance.firstPersonController.canZoomIn = true;
			}
		}
		else if (currentItemType == CurrentItemType.Matchbox)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandMatchbox = false;
			inHandCount--;
			GameManager.instance.firstPersonController.canZoomIn = true;
			matchBox = currentItem.GetComponent<Matchbox>();
		}
		else if (currentItemType == CurrentItemType.Gas)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandGas = false;
			inHandCount--;
			GameManager.instance.firstPersonController.canZoomIn = true;
		}
		else if (currentItemType == CurrentItemType.Anemometer)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandAnemometer = false;
			inHandCount--;
			anemometer.isRotating = false;
			anemometer.GlowOffInstant();
			GameManager.instance.firstPersonController.canZoomIn = true;
		}
		else if (currentItemType == CurrentItemType.Compass)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandCompass = false;
			inHandCount--;
			GameManager.instance.firstPersonController.canZoomIn = true;
		}
		else if (currentItemType == CurrentItemType.Wood)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandWood = false;
			inHandCount--;
		}
		else if (currentItemType == CurrentItemType.Mug)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandMug = false;
			inHandCount--;
		}
		else if (currentItemType == CurrentItemType.Spray && spray.canThrow)
		{
			spray.mySequence.Kill();
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandSpray = false;
			inHandCount--;
		}
		else if (currentItemType == CurrentItemType.Bucket && !bucket.isfilled)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandBucket = false;
			inHandCount--;
			GameManager.instance.campfireManager.waterColliderParent.SetActive(value: false);
		}
		else if (currentItemType == CurrentItemType.Casserole)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandCasserole = false;
			inHandCount--;
			GameManager.instance.watchTowerManager.casseroleColliderInsideFridge.enabled = false;
			if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4 && GameManager.instance.watchTowerManager.seq4FoodEaten)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "FoodInFridge"), 5f);
			}
		}
		else if (currentItemType == CurrentItemType.FridgeFood)
		{
			currentItem.transform.parent = null;
			if (currentItem.GetComponent<Rigidbody>() == null)
			{
				currentItem.AddComponent<Rigidbody>();
			}
			else
			{
				currentItem.GetComponent<Rigidbody>().isKinematic = false;
			}
			GameManager.instance.uIManager.controlsText.text = "";
			currentItem.GetComponent<Rigidbody>().AddForce(playerCam.forward * 200f);
			if ((bool)currentItem.GetComponent<AudioSource>())
			{
				StartCoroutine(PlayAudioOnThrow(currentItem.GetComponent<AudioSource>()));
			}
			inHand = false;
			inHandFridgeFood = false;
			inHandSauce = false;
			inHandCheese = false;
			inHandPepperoni = false;
			inHandPasta = false;
			inHandTomato = false;
			inHandPea = false;
			inHandCount--;
			GameManager.instance.uIManager.controlsText.text = "";
		}
	}
}
