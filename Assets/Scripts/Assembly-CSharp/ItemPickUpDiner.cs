using System.Collections;
using UnityEngine;

public class ItemPickUpDiner : MonoBehaviour
{
	public enum CurrentItemType
	{
		Bag = 0,
		Napkin = 1,
		Salt = 2,
		Pepper = 3,
		Ketchup = 4
	}

	private Ray ray;

	public bool inHand;

	public Transform itemHere;

	public Transform playerCam;

	public Camera cam;

	public GameObject currentItem;

	public GameObject flashLightItem;

	public int itemsPickCount;

	public int inHandCount;

	public CurrentItemType currentItemType;

	public AudioSource pickUpAS;

	public AudioClip pickupClip;

	public bool inHandBag;

	public GameObject bag;

	private void Update()
	{
		ray = cam.ScreenPointToRay(Input.mousePosition);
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
			if (currentItemType == CurrentItemType.Napkin)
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
				inHandCount--;
				return;
			}
			if (currentItemType == CurrentItemType.Salt)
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
				inHandCount--;
				return;
			}
			if (currentItemType == CurrentItemType.Pepper)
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
				inHandCount--;
				return;
			}
			if (currentItemType == CurrentItemType.Ketchup)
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
				inHandCount--;
				return;
			}
		}
		if (inHand || GameManager.instance.isPaused || !GameManager.instance.inputHandler.mouseLeftClickDown || !Physics.Raycast(ray, out var hitInfo) || !(Vector3.Distance(hitInfo.collider.gameObject.transform.position, base.transform.position) < 1.8f))
		{
			return;
		}
		if (hitInfo.collider.gameObject.tag == "Bag")
		{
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
			currentItem.transform.localPosition = new Vector3(0.15f, 0f, 0.15f);
			currentItem.transform.localRotation = Quaternion.Euler(new Vector3(-90f, 25.3f, 0f));
			currentItemType = CurrentItemType.Bag;
			inHand = true;
			inHandBag = true;
			pickUpAS.PlayOneShot(pickupClip, 0.1f);
			inHandCount = 1;
			bag = currentItem;
		}
		else if (hitInfo.collider.gameObject.tag == "Napkin")
		{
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
			currentItem.transform.localPosition = new Vector3(0.09f, -0.06f, 0.06f);
			currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -513.4f, 0f));
			currentItemType = CurrentItemType.Napkin;
			inHand = true;
			pickUpAS.PlayOneShot(pickupClip, 0.1f);
			inHandCount = 1;
			bag = currentItem;
		}
		else if (hitInfo.collider.gameObject.tag == "Ketchup")
		{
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
			currentItem.transform.localPosition = new Vector3(0.09f, -0.06f, 0.06f);
			currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -513.4f, 0f));
			currentItemType = CurrentItemType.Ketchup;
			inHand = true;
			pickUpAS.PlayOneShot(pickupClip, 0.1f);
			inHandCount = 1;
			bag = currentItem;
		}
		else if (hitInfo.collider.gameObject.tag == "Salt")
		{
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
			currentItem.transform.localPosition = new Vector3(0.09f, -0.06f, 0.06f);
			currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -513.4f, 0f));
			currentItemType = CurrentItemType.Salt;
			inHand = true;
			pickUpAS.PlayOneShot(pickupClip, 0.1f);
			inHandCount = 1;
			bag = currentItem;
		}
		else if (hitInfo.collider.gameObject.tag == "Pepper")
		{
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
			currentItem.transform.localPosition = new Vector3(0.09f, -0.06f, 0.06f);
			currentItem.transform.localRotation = Quaternion.Euler(new Vector3(0f, -513.4f, 0f));
			currentItemType = CurrentItemType.Pepper;
			inHand = true;
			pickUpAS.PlayOneShot(pickupClip, 0.1f);
			inHandCount = 1;
			bag = currentItem;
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
}
