using System.Collections;
using UnityEngine;
using UnityEngine.UI;
using Yarn.Unity;

public class CampfireManager : MonoBehaviour
{
	public LayerMask layerMask;

	public GameObject campfire;

	public bool campfireOn = true;

	public float ambienceLevelOutside;

	public AudioSource shoutAs;

	public AudioSource violinAs;

	public AudioSource heartbeatAS;

	public BearSpray bearSpray;

	public GameObject waterColliderParent;

	public GameObject waterCollider1;

	public GameObject waterCollider2;

	public GameObject waterCollider3;

	public GameObject waterCollider;

	public WaterPot waterPot;

	public ParticleSystem fire;

	public ParticleSystem smoke;

	public ParticleSystem smokeFireOut;

	public GameObject fireLight;

	public AudioSource fireSizzleAS;

	public AudioSource WaterSplashAS;

	public Image towerImage1;

	public Image towerImage2;

	public string screenshotDirectory = "Screenshots";

	public bool fixBucket;

	public float bucketX;

	public CultistCamp cultist;

	public bool inConversation;

	public Transform lookHere;

	public GameObject cultistMoveTrigger;

	public GameObject barrier;

	public GameObject triggerExit;

	public GameObject nextSceneTrigger;

	public GameObject nearEarlyExit;

	public bool campfireSeen;

	private bool convoDone;

	private void Start()
	{
		if (PlayerPrefs.GetInt("InHandFlashlight", 0) == 1)
		{
			GameManager.instance.itemPickUp.flashLight.gameObject.SetActive(value: true);
			GameManager.instance.itemPickUp.TakeFlashLight2();
		}
		StartCoroutine(GameManager.instance.uIManager.FadeInWithCampIntro());
		GameManager.instance.audioMixer.SetFloat("Ambience", ambienceLevelOutside);
		GameManager.instance.itemPickUp.SprayInHand();
		if (ScreenshotManager.instance.LoadSprite(ScreenshotManager.instance.filename1) != null)
		{
			towerImage1.sprite = ScreenshotManager.instance.LoadSprite(ScreenshotManager.instance.filename1);
		}
		if (ScreenshotManager.instance.LoadSprite(ScreenshotManager.instance.filename2) != null)
		{
			towerImage2.sprite = ScreenshotManager.instance.LoadSprite(ScreenshotManager.instance.filename2);
		}
		nextSceneTrigger.SetActive(value: false);
		nearEarlyExit.SetActive(value: false);
	}

	private void Update()
	{
		if (Physics.Raycast(Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition), out var hitInfo, 20f, layerMask) && GameManager.instance.inputHandler.mouseLeftClickDown && !GameManager.instance.uIManager.inTransition)
		{
			if (hitInfo.collider.gameObject == campfire && hitInfo.distance < 1.8f && campfireOn)
			{
				if (waterPot.isfilled)
				{
					campfireOn = false;
					campfire.SetActive(value: false);
					StartCoroutine(GameManager.instance.uIManager.FadePutoutFire());
					nextSceneTrigger.SetActive(value: true);
				}
				else if (GameManager.instance.itemPickUp.inHandBucket)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "GetWater"));
				}
				else
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "PutOutFire"));
				}
			}
			else if ((hitInfo.collider.gameObject == waterCollider || hitInfo.collider.gameObject == waterCollider1 || hitInfo.collider.gameObject == waterCollider2 || hitInfo.collider.gameObject == waterCollider3) && hitInfo.distance < 1.8f && GameManager.instance.itemPickUp.inHandBucket)
			{
				StartCoroutine(GameManager.instance.uIManager.FadeGetWater());
			}
			if (hitInfo.collider.gameObject == barrier && hitInfo.distance < 1.8f)
			{
				if (!convoDone)
				{
					StartConversation();
					convoDone = true;
				}
				else if (convoDone && !GameManager.instance.isConversing)
				{
					GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "AreaClosed"));
				}
			}
		}
		if (fixBucket)
		{
			BucketRotation();
		}
		if (inConversation)
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(GameManager.instance.fpCamera.fieldOfView, 40f, Time.deltaTime * 3f);
			Vector3 forward = lookHere.position - GameManager.instance.fpCamera.transform.position;
			GameManager.instance.fpCamera.transform.rotation = Quaternion.Lerp(GameManager.instance.fpCamera.transform.rotation, Quaternion.LookRotation(forward), Time.deltaTime * 3f);
		}
	}

	public void BurstTexts()
	{
		campfireSeen = true;
		StartCoroutine(_BurstTexts());
		nearEarlyExit.SetActive(value: true);
	}

	private IEnumerator _BurstTexts()
	{
		GameManager.instance.uIManager.notifSystem.CreateNotif(0, F2FLocalizedText.GetLocalizedText("ep4_chats", "SorryGotHome"));
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.uIManager.notifSystem.FakeNotif(F2FLocalizedText.GetLocalizedText("ep4_chats", "Attachment"));
		yield return new WaitForSeconds(0.4f);
		GameManager.instance.uIManager.notifSystem.FakeNotif(F2FLocalizedText.GetLocalizedText("ep4_chats", "ReachYet"));
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.uIManager.notifSystem.CreateNotif(1, F2FLocalizedText.GetLocalizedText("ep4_chats", "YouOkay"));
		yield return new WaitForSeconds(0.4f);
		GameManager.instance.uIManager.notifSystem.CreateNotif(2, F2FLocalizedText.GetLocalizedText("ep4_chats", "ReplyBack"));
	}

	public void PlayShout()
	{
		StartCoroutine(_PlayShout());
		IEnumerator _PlayShout()
		{
			shoutAs.Play();
			yield return new WaitForSeconds(2f);
			violinAs.Play();
			yield return new WaitForSeconds(1.5f);
			heartbeatAS.Play();
			StartCoroutine(FadeAudioSource.StartFade(heartbeatAS, 2f, 0.11f));
			yield return new WaitForSeconds(10f);
			StartCoroutine(FadeAudioSource.StartFade(heartbeatAS, 4f, 0f));
		}
	}

	public void FadeToNextScene()
	{
		if (GameManager.instance.itemPickUp.inHandFlashlight)
		{
			PlayerPrefs.SetInt("InHandFlashlight", 1);
		}
		else
		{
			PlayerPrefs.SetInt("InHandFlashlight", 0);
		}
		if (GameManager.instance.itemPickUp.inHandSpray)
		{
			PlayerPrefs.SetInt("InHandSpray", 1);
		}
		else
		{
			PlayerPrefs.SetInt("InHandSpray", 0);
		}
		PlayerPrefs.SetInt("StartSeq", 4);
		GameManager.instance.uIManager.FadeOut("Seq 4 Intro");
	}

	public void BucketRotation()
	{
		waterPot.transform.eulerAngles = new Vector3(bucketX - 30f, waterPot.transform.eulerAngles.y, waterPot.transform.eulerAngles.z);
	}

	public void SmellWoodSub()
	{
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ScentWoodFire"), 5f);
	}

	public void StartConversation()
	{
		inConversation = true;
		GameManager.instance.firstPersonController.enabled = false;
		GameManager.instance.isConversing = true;
		GameManager.instance.uIManager.StartDialogue("Campfire");
		GameManager.instance.phone.ClosePhone();
		GameManager.instance.ShowCursor();
	}

	[YarnCommand("ExitConversationCamp")]
	public void ExitConversation()
	{
		inConversation = false;
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.HideCursor();
		GameManager.instance.isConversing = false;
		GameManager.instance.uIManager.EndDialogue();
	}

	public void ExitSub()
	{
		if (!campfireSeen || campfireOn)
		{
			if (!campfireSeen)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "CheckSource"), 5f);
			}
			else if (campfireSeen && campfireOn)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "PutOutCampfire"), 5f);
			}
		}
	}
}
