using System.Collections;
using DG.Tweening;
using TMPro;
using UnityEngine;
using UnityEngine.UI;
using Yarn.Unity;

public class UIManager : MonoBehaviour
{
	public Image transitionImage;

	public TMP_Text controlsText;

	public TMP_Text escText;

	public NotifSystem notifSystem;

	public RectTransform notifParent;

	public bool inTransition;

	public DialogueRunner dialogueRunner;

	public GameObject dialogueCanvas;

	public ConsumeSlider consumeSlider;

	public GameObject screenSpaceUI;

	public GameObject objectsParent;

	public RectTransform keys;

	public ComputerManager computerManager;

	public GameObject computerUI;

	public RectTransform silhouette;

	public RectTransform arrow;

	public GameObject crosshairParent;

	public GameObject radioNameParent;

	public TMP_Text radioName;

	public InteractableObjectUI interactableObjectUI;

	public SceneIntroText trailIntroText;

	public SceneIntroText introText;

	public SceneIntroText introText2;

	public SceneIntroText introText3;

	public SceneIntroText introText5;

	public SceneIntroText introText6;

	public SceneIntroText introText7_1;

	public SceneIntroText introText7_2;

	public SceneIntroText introText8_1;

	public SceneIntroText introText8_2;

	public IntroManagerWatchtower seq6IntroManager;

	public IntroManagerWatchtower seq7IntroManager;

	public IntroManagerWatchtower seq8IntroManager;

	public IntroManagerWatchtower seq8OutroManager;

	public SceneIntroText campIntroText;

	public GameObject viewFinderParent;

	public GameObject viewFinder;

	public Image flashImage;

	public GameObject npcRadioName;

	public GameObject microphoneUI;

	public void Start()
	{
		GameManager.instance.audioMixer.SetFloat("Interior", -18f);
	}

	public IEnumerator FadeIn()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		yield return new WaitForSeconds(0.5f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeInWithTrailIntro()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		trailIntroText.StartTyping();
		bool whileTyping = true;
		GameManager.instance.rVController.ignoreControls = true;
		if (!TestingStartTrail.instance.inTestMode || !TestingStartTrail.instance.skipStartText)
		{
			while (whileTyping)
			{
				if (!trailIntroText.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.rVController.ignoreControls = false;
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeInWithIntro()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		GameManager.instance.isConversing = true;
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeInWithIntro2()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		GameManager.instance.isConversing = true;
		yield return new WaitForSeconds(2f);
		GameManager.instance.watchTowerManager.Seq2Start();
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText2.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText2.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 0.5f, 0f));
		StartCoroutine(GameManager.instance.watchTowerManager.StartBedConvo());
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
		if (TestingWatchTower.instance.inTestMode && TestingWatchTower.instance.skipStartText)
		{
			GameManager.instance.watchTowerManager.state = WatchTowerManager.State.OnRadioBed;
		}
	}

	public IEnumerator FadeInWithIntro3()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		GameManager.instance.isConversing = true;
		yield return new WaitForSeconds(2f);
		GameManager.instance.watchTowerManager.Seq3Start();
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText3.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText3.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 0.5f, 0f));
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeInWithIntro5()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		GameManager.instance.isConversing = true;
		yield return new WaitForSeconds(2f);
		GameManager.instance.watchTowerManager.Seq5Start();
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText5.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText5.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 0.5f, 0f));
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq5)
		{
			GameManager.instance.watchTowerManager.bedMovingCamSeq5.enabled = true;
		}
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "EyesOpen"), 5f);
	}

	public IEnumerator FadeInWithIntro6()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		GameManager.instance.isConversing = true;
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			yield return new WaitForSeconds(2f);
			GameManager.instance.watchTowerManager.Seq6Start();
			seq6IntroManager.gameObject.SetActive(value: true);
			seq6IntroManager.StartTyping();
			while (!seq6IntroManager.isDone)
			{
				yield return null;
			}
			seq6IntroManager.gameObject.SetActive(value: false);
		}
		GameManager.instance.HideCursor();
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText6.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText6.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 0.5f, 0f));
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeInWithIntro7()
	{
		GameManager.instance.isConversing = true;
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			yield return new WaitForSeconds(2f);
			GameManager.instance.watchTowerManager.Seq7Start();
			seq7IntroManager.gameObject.SetActive(value: true);
			seq7IntroManager.StartTyping();
			while (!seq7IntroManager.isDone)
			{
				yield return null;
			}
			seq7IntroManager.gameObject.SetActive(value: false);
		}
		GameManager.instance.HideCursor();
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText7_1.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText7_1.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText7_2.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText7_2.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 0.5f, 0f));
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
		StartCoroutine(GameManager.instance.watchTowerManager.Seq7ConvoAtStart());
	}

	public IEnumerator FadeInWithIntro8()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		GameManager.instance.isConversing = true;
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			yield return new WaitForSeconds(2f);
			GameManager.instance.watchTowerManager.Seq8Start();
			seq8IntroManager.gameObject.SetActive(value: true);
			seq8IntroManager.StartTyping();
			while (!seq8IntroManager.isDone)
			{
				yield return null;
			}
			seq8IntroManager.gameObject.SetActive(value: false);
		}
		GameManager.instance.HideCursor();
		if (!TestingWatchTower.instance.inTestMode || !TestingWatchTower.instance.skipStartText)
		{
			introText8_2.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!introText8_2.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		StartCoroutine(FadeMixerGroup.StartFade(GameManager.instance.audioMixer, "Game", 0.5f, 0f));
		StartCoroutine(GameManager.instance.watchTowerManager.StartBedConvoSeq8());
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
		if (TestingWatchTower.instance.inTestMode && TestingWatchTower.instance.skipStartText)
		{
			GameManager.instance.watchTowerManager.state = WatchTowerManager.State.OnRadioBed;
		}
	}

	public IEnumerator FadeOutSeq8()
	{
		inTransition = true;
		GameManager.instance.isConversing = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.5f);
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.LoadScene("Trail End");
	}

	public IEnumerator FadeOutWithOutro()
	{
		inTransition = true;
		GameManager.instance.isConversing = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.firstPersonController.enabled = false;
		GameManager.instance.ShowCursor();
		seq8OutroManager.gameObject.SetActive(value: true);
		seq8OutroManager.StartTyping();
		while (!seq8OutroManager.isDone)
		{
			yield return null;
		}
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.LoadScene("Credits Scene");
	}

	public IEnumerator FadeInWithCampIntro()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		if (!TestingCampfire.instance.inTestMode || !TestingCampfire.instance.skipStartText)
		{
			campIntroText.StartTyping();
			bool whileTyping = true;
			while (whileTyping)
			{
				if (!campIntroText.isTyping)
				{
					whileTyping = false;
				}
				yield return null;
			}
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1.5f);
		transitionImage.gameObject.SetActive(value: false);
		escText.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "LeadToSmoke"), 5f);
	}

	public void FadeOut(string sceneName)
	{
		StartCoroutine(_FadeOut(sceneName));
	}

	public IEnumerator _FadeOut(string sceneName)
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1f);
		GameManager.instance.LoadScene(sceneName);
	}

	public IEnumerator FadeToFPS()
	{
		GameManager.instance.rVController.hornCollider.SetActive(value: false);
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.rVController.rvEndAudioSource.Play();
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerDrive.gameObject.SetActive(value: false);
		GameManager.instance.playerFP.transform.position = GameManager.instance.rVController.fPTransform.position;
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.rVController.rigidbody.isKinematic = true;
		if (GameManager.instance.rVController.isCloseToDestination)
		{
			GameManager.instance.rVController.TurnOffLights();
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(0.5f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeToDrive()
	{
		GameManager.instance.rVController.justSatDown = true;
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		GameManager.instance.rVController.hornCollider.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		StartCoroutine(FadeAudioSource.StartFade(GameManager.instance.rVController.rvIdleAudioSource, 0.5f, 0.2f));
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.rVController.rvEndAudioSource.Play();
		if (GameManager.instance.rVController.isCloseToDestination)
		{
			GameManager.instance.rVController.TurnOnLights();
		}
		yield return new WaitForSeconds(1f);
		GameManager.instance.playerDrive.gameObject.SetActive(value: true);
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.rVController.rigidbody.isKinematic = false;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		GameManager.instance.rVController.rvState = RVController.RVState.StoppedRV;
		inTransition = false;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
	}

	public IEnumerator FadeToInsideDiner()
	{
		StopAllCoroutines();
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		StartCoroutine(FadeAudioSource.StartFade(GameManager.instance.rVController.rvIdleAudioSource, 0.5f, 0.2f));
		GameManager.instance.dinerManager.dinerState = DinerManager.DinerState.PlayerInside;
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.SetActive(value: false);
		GameManager.instance.playerFP.transform.position = GameManager.instance.dinerManager.playerInside.transform.position;
		GameManager.instance.playerFP.transform.rotation = GameManager.instance.dinerManager.playerInside.transform.rotation;
		GameManager.instance.playerFP.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", -6f);
		GameManager.instance.audioMixer.SetFloat("Radio", -15f);
		GameManager.instance.audioMixer.SetFloat("Interior", 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		if (!GameManager.instance.dinerManager.waitressIntroDone)
		{
			StartCoroutine(GameManager.instance.dinerManager.waitress.PlayerEntered());
		}
	}

	public IEnumerator FadeForTime(float t)
	{
		StopAllCoroutines();
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(t);
		inTransition = false;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
	}

	public IEnumerator FadeToOutsideDiner()
	{
		StopAllCoroutines();
		if (GameManager.instance.dinerManager.waitress.state == Waitress.State.ApproachPlayer && !GameManager.instance.dinerManager.waitressIntroDone)
		{
			GameManager.instance.dinerManager.waitress.StartRandomWalk();
		}
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		StartCoroutine(FadeAudioSource.StartFade(GameManager.instance.rVController.rvIdleAudioSource, 0.5f, 0.2f));
		GameManager.instance.dinerManager.dinerState = DinerManager.DinerState.PlayerOutside;
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.SetActive(value: false);
		GameManager.instance.playerFP.transform.position = GameManager.instance.dinerManager.playerOutside.transform.position;
		GameManager.instance.playerFP.transform.rotation = GameManager.instance.dinerManager.playerOutside.transform.rotation;
		GameManager.instance.playerFP.SetActive(value: true);
		GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
		GameManager.instance.audioMixer.SetFloat("Radio", 0f);
		GameManager.instance.audioMixer.SetFloat("Interior", -18f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeToDinerSeat()
	{
		StopAllCoroutines();
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		StartCoroutine(FadeAudioSource.StartFade(GameManager.instance.rVController.rvIdleAudioSource, 0.5f, 0.2f));
		GameManager.instance.dinerManager.TurnOffSeats();
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.dinerManager.dinerState = DinerManager.DinerState.PlayerSeated;
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.dinerManager.activeBooth.playerInSeat.SetActive(value: true);
		if (GameManager.instance.dinerManager.playerPeed && GameManager.instance.dinerManager.waitressOrderTaken && GameManager.instance.dinerManager.activeBooth == GameManager.instance.dinerManager.originalBooth && !GameManager.instance.dinerManager.dinerDone)
		{
			GameManager.instance.dinerManager.playerLockedToSeat = true;
		}
		else if (GameManager.instance.dinerManager.playerPeed && GameManager.instance.dinerManager.waitressOrderTaken && !GameManager.instance.dinerManager.dinerDone && GameManager.instance.dinerManager.activeBooth != GameManager.instance.dinerManager.originalBooth)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WrongBooth"), 5f, 1f);
		}
		if (GameManager.instance.dinerManager.playerSittingFirstTime && GameManager.instance.dinerManager.originalBooth != null)
		{
			GameManager.instance.dinerManager.playerSittingFirstTime = false;
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		if (!GameManager.instance.dinerManager.waitressOrderTaken)
		{
			StartCoroutine(GameManager.instance.dinerManager.waitress.PlayerSat());
		}
		if (!GameManager.instance.dinerManager.playerLockedToSeat)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
			StartCoroutine(HideControlsIn(5f, F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp")));
		}
		else
		{
			GameManager.instance.dinerManager.waitress.state = Waitress.State.ComeFromKitchen;
		}
		if (!GameManager.instance.dinerManager.playerPeed && GameManager.instance.dinerManager.waitressOrderTaken)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "StillPee"), 5f, 1f);
		}
		GameManager.instance.dinerManager.waitress.gameObject.tag = "Untagged";
	}

	public IEnumerator FadeToFPSDiner()
	{
		GameManager.instance.rVController.hornCollider.SetActive(value: false);
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.dinerManager.activeBooth.playerInSeat.SetActive(value: false);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.dinerManager.dinerState = DinerManager.DinerState.PlayerInside;
		GameManager.instance.dinerManager.TurnOnSeats();
		if (!GameManager.instance.dinerManager.waitressOrderTaken && GameManager.instance.dinerManager.waitress.state == Waitress.State.ApproachPlayer)
		{
			GameManager.instance.dinerManager.waitress.StartRandomWalk();
		}
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.dinerManager.waitress.gameObject.tag = "Clickable";
	}

	public IEnumerator FadePayCheck()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.75f);
		GameManager.instance.dinerManager.BadGuyHides();
		yield return new WaitForSeconds(0.75f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		StartDialogue("AfterCheck");
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeTakeKeys()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.75f);
		objectsParent.SetActive(value: true);
		keys.gameObject.SetActive(value: true);
		GameManager.instance.trailStartManager.parkRanger.keysAS.Play();
		yield return new WaitForSeconds(0.75f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		StartDialogue("RangerAfterKeys");
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeTakeFlashLight()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.75f);
		GameManager.instance.itemPickUp.TakeFlashLight();
		yield return new WaitForSeconds(0.75f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		StartDialogue("RangerAfterFlashLight");
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeTakeSupplies()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.75f);
		GameManager.instance.itemPickUp.DropAllItems();
		GameManager.instance.uIManager.EndDialogue();
		GameManager.instance.watchTowerManager.parkRanger.takeSuppliesAS.Play();
		GameManager.instance.watchTowerManager.parkRanger.suppliesBox.SetActive(value: false);
		GameManager.instance.watchTowerManager.parkRanger.animator.SetInteger("State", 1);
		GameManager.instance.itemPickUp.BoxHand();
		yield return new WaitForSeconds(0.75f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		StartDialogue("Seq6Billy2");
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeToComputer()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.5f);
		if (GameManager.instance.onComputer)
		{
			GameManager.instance.uIManager.computerManager.ExitComputer();
		}
		yield return new WaitForSeconds(0.5f);
		computerManager.computerBackgroundAS.Stop();
		if (GameManager.instance.onComputer)
		{
			GameManager.instance.onComputer = false;
			computerUI.gameObject.SetActive(value: false);
			crosshairParent.SetActive(value: true);
			GameManager.instance.HideCursor();
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
		}
		else
		{
			GameManager.instance.watchTowerManager.movingCam.enabled = true;
			GameManager.instance.watchTowerManager.fovZoom.enabled = true;
			GameManager.instance.playerFP.gameObject.SetActive(value: false);
			GameManager.instance.watchTowerManager.playerOnComputer.SetActive(value: true);
		}
		if (GameManager.instance.watchTowerManager.isDoorOpen)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", GameManager.instance.watchTowerManager.ambienceLevelOutside);
		}
		else
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", GameManager.instance.watchTowerManager.ambienceLevelInside);
		}
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 0.5f);
		GameManager.instance.HideCursor();
		yield return new WaitForSeconds(0.5f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		yield return new WaitForSeconds(1f);
		if (GameManager.instance.watchTowerManager.computerFirstTime && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			GameManager.instance.watchTowerManager.computerFirstTime = false;
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq1Radio"), 7f);
		}
	}

	public IEnumerator FadeToComputerUI()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.5f);
		yield return new WaitForSeconds(0.5f);
		computerUI.gameObject.SetActive(value: true);
		if (!computerManager.computerBackgroundAS.isPlaying)
		{
			computerManager.computerBackgroundAS.Play();
		}
		GameManager.instance.onComputer = true;
		crosshairParent.SetActive(value: false);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.CursorSet();
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		computerManager.canGetup = true;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 0.5f);
		yield return new WaitForSeconds(0.5f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		if (!GameManager.instance.uIManager.computerManager.bootUpDone)
		{
			StartCoroutine(GameManager.instance.uIManager.computerManager.BootUp());
		}
		GameManager.instance.watchTowerManager.movingCam.enabled = false;
	}

	public IEnumerator FadeDirectlyToComputerUI()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.5f);
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.watchTowerManager.playerOnComputer.SetActive(value: true);
		computerUI.gameObject.SetActive(value: true);
		if (!computerManager.computerBackgroundAS.isPlaying)
		{
			computerManager.computerBackgroundAS.Play();
		}
		GameManager.instance.onComputer = true;
		crosshairParent.SetActive(value: false);
		GameManager.instance.uIManager.computerManager.screen.SetActive(value: true);
		GameManager.instance.uIManager.computerManager.CursorSet();
		GameManager.instance.audioMixer.SetFloat("Ambience", -80f);
		GameManager.instance.uIManager.controlsText.text = "";
		computerManager.canGetup = true;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 0.5f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		if (!GameManager.instance.uIManager.computerManager.bootUpDone)
		{
			StartCoroutine(GameManager.instance.uIManager.computerManager.BootUp());
		}
		GameManager.instance.watchTowerManager.movingCam.enabled = false;
	}

	public IEnumerator FadeToFPSTower()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.5f);
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.watchTowerManager.playerOnComputer.SetActive(value: false);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 0.5f);
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.watchTowerManager.state = WatchTowerManager.State.Inside;
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeFromComputerForJumpscare()
	{
		if (GameManager.instance.watchTowerManager.state == WatchTowerManager.State.OnChair)
		{
			inTransition = true;
			transitionImage.gameObject.SetActive(value: true);
			transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
			transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
			transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.2f);
			yield return new WaitForSeconds(0.5f);
			GameManager.instance.playerFP.gameObject.SetActive(value: true);
			GameManager.instance.watchTowerManager.playerOnComputer.SetActive(value: false);
			transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
			transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 0.2f);
			yield return new WaitForSeconds(0.2f);
			GameManager.instance.watchTowerManager.Seq8JumpscareInitialize();
			yield return new WaitForSeconds(0.2f);
			transitionImage.gameObject.SetActive(value: false);
			inTransition = false;
		}
		else if (GameManager.instance.watchTowerManager.state == WatchTowerManager.State.InComputer)
		{
			inTransition = true;
			transitionImage.gameObject.SetActive(value: true);
			transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
			transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
			transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.2f);
			if (GameManager.instance.onComputer)
			{
				GameManager.instance.uIManager.computerManager.ExitComputer();
			}
			yield return new WaitForSeconds(0.5f);
			GameManager.instance.onComputer = false;
			computerUI.gameObject.SetActive(value: false);
			crosshairParent.SetActive(value: true);
			GameManager.instance.HideCursor();
			GameManager.instance.playerFP.gameObject.SetActive(value: true);
			GameManager.instance.watchTowerManager.playerOnComputer.SetActive(value: false);
			transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
			transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 0.2f);
			yield return new WaitForSeconds(0.2f);
			GameManager.instance.watchTowerManager.Seq8JumpscareInitialize();
			yield return new WaitForSeconds(0.2f);
			transitionImage.gameObject.SetActive(value: false);
			inTransition = false;
		}
	}

	public IEnumerator FadeStartGenerator()
	{
		inTransition = true;
		GameManager.instance.firstPersonController.enabled = false;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.725f);
		StartCoroutine(GameManager.instance.watchTowerManager.StartGenerator());
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq7)
		{
			GameManager.instance.watchTowerManager.PowerBack();
		}
		GameManager.instance.watchTowerManager.FloodLightsBackOn();
		yield return new WaitForSeconds(0.725f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		GameManager.instance.firstPersonController.enabled = true;
		yield return new WaitForSeconds(1.1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		yield return new WaitForSeconds(2f);
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq7)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "PeeCold"), 5f);
		}
	}

	public IEnumerator FadeToSleep(int nextSeq)
	{
		inTransition = true;
		GameManager.instance.firstPersonController.enabled = false;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		switch (nextSeq)
		{
		case 2:
			GameManager.instance.watchTowerManager.StopAllSeq2AudioSources();
			break;
		case 3:
			GameManager.instance.watchTowerManager.StopAllSeq3AudioSources();
			break;
		case 5:
			GameManager.instance.watchTowerManager.StopAllSeq5AudioSources();
			break;
		case 6:
			GameManager.instance.watchTowerManager.StopAllSeq6AudioSources();
			break;
		case 7:
			GameManager.instance.watchTowerManager.StopAllSeq7AudioSources();
			break;
		}
		yield return new WaitForSeconds(1.5f);
		yield return new WaitForSeconds(2f);
		switch (nextSeq)
		{
		case 2:
			GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq2;
			StartCoroutine(FadeInWithIntro2());
			break;
		case 3:
			GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq3;
			StartCoroutine(FadeInWithIntro3());
			break;
		case 5:
			GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq5;
			StartCoroutine(FadeInWithIntro5());
			break;
		case 6:
			GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq6;
			StartCoroutine(FadeInWithIntro6());
			break;
		case 7:
			GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq7;
			StartCoroutine(FadeInWithIntro7());
			break;
		}
	}

	public IEnumerator FadeOutSeq7()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 2.5f);
		GameManager.instance.watchTowerManager.StopAllSeq7AudioSources();
		yield return new WaitForSeconds(2.5f);
		GameManager.instance.watchTowerManager.seq = WatchTowerManager.Seq.Seq8;
		StartCoroutine(FadeInWithIntro8());
	}

	public IEnumerator FadeToFPSFromBed()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1f);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.firstPersonController.enabled = true;
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq2 || GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq8)
		{
			GameManager.instance.watchTowerManager.playerInBed.SetActive(value: false);
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq5)
		{
			GameManager.instance.watchTowerManager.playerInBedSeq5.SetActive(value: false);
			GameManager.instance.watchTowerManager.cultist.StandUp();
		}
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.watchTowerManager.state = WatchTowerManager.State.Inside;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		yield return new WaitForSeconds(1f);
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq2)
		{
			StartCoroutine(GameManager.instance.watchTowerManager.ShowPeeSub());
		}
		yield return new WaitForSeconds(1f);
		_ = GameManager.instance.watchTowerManager.seq;
	}

	public IEnumerator FadeFromFpsToEatingInBed()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.firstPersonController.enabled = false;
		GameManager.instance.watchTowerManager.playerInBedEating.SetActive(value: true);
		GameManager.instance.watchTowerManager.state = WatchTowerManager.State.InBed;
		GameManager.instance.watchTowerManager.casserole.isEating = false;
		GameManager.instance.watchTowerManager.casserole.transform.parent = GameManager.instance.watchTowerManager.casseroleParent;
		GameManager.instance.watchTowerManager.casserole.transform.localPosition = Vector3.zero;
		GameManager.instance.watchTowerManager.casserole.transform.localEulerAngles = Vector3.zero;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
	}

	public IEnumerator FadeToFPSFromBedEating()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.watchTowerManager.playerInBedEating.SetActive(value: false);
		GameManager.instance.watchTowerManager.state = WatchTowerManager.State.Inside;
		GameManager.instance.itemPickUp.CasseroleBackInHand();
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadeFromFpsToUnderBed()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1.5f);
		microphoneUI.SetActive(value: true);
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.firstPersonController.enabled = false;
		GameManager.instance.watchTowerManager.playerUnderBed.SetActive(value: true);
		GameManager.instance.watchTowerManager.state = WatchTowerManager.State.UnderBed;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetUp");
	}

	public IEnumerator FadeToFPSFromUnderBed()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(1.5f);
		microphoneUI.SetActive(value: false);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.watchTowerManager.playerUnderBed.SetActive(value: false);
		GameManager.instance.watchTowerManager.state = WatchTowerManager.State.Inside;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq8 && GameManager.instance.watchTowerManager.cultistSeq8.isAtX)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq8MakeARun"));
		}
	}

	public IEnumerator FadeToPee()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: false);
		GameManager.instance.watchTowerManager.playerPee.SetActive(value: true);
		GameManager.instance.watchTowerManager.peeTri.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.badGuy.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.inPeeMode = true;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ClickToPee");
	}

	public IEnumerator FadeToFPSFromPee()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.playerPee.SetActive(value: false);
		GameManager.instance.watchTowerManager.peeTri.gameObject.SetActive(value: false);
		GameManager.instance.watchTowerManager.inPeeMode = false;
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		if (!GameManager.instance.watchTowerManager.peed)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "SpacePee");
		}
	}

	public IEnumerator FadeToViewFinder()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.watchTowerManager.pictureMode.cameraParent.SetActive(value: true);
		GameManager.instance.watchTowerManager.playerCoffee.SetActive(value: false);
		viewFinderParent.SetActive(value: true);
		viewFinder.SetActive(value: true);
		crosshairParent.SetActive(value: false);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Zoom");
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = true;
	}

	public IEnumerator FadeFromViewFinder()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.watchTowerManager.pictureMode.cameraParent.SetActive(value: false);
		GameManager.instance.watchTowerManager.playerCoffee.SetActive(value: true);
		viewFinderParent.SetActive(value: false);
		crosshairParent.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Sip");
	}

	public IEnumerator FadeToFPSCoffee()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.playerCoffee.SetActive(value: false);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeToMount()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.firstPersonController.enabled = false;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: false);
		GameManager.instance.watchTowerManager.seq8PictureMode.cameraParent.SetActive(value: true);
		GameManager.instance.watchTowerManager.seq8PictureMode.inPictureMode = true;
		viewFinderParent.SetActive(value: true);
		viewFinder.SetActive(value: true);
		crosshairParent.SetActive(value: false);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeBackFromMount()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 0.7f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1f);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: true);
		GameManager.instance.watchTowerManager.seq8PictureMode.cameraParent.SetActive(value: false);
		GameManager.instance.watchTowerManager.seq8PictureMode.inPictureMode = false;
		viewFinderParent.SetActive(value: false);
		viewFinder.SetActive(value: false);
		crosshairParent.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		if (GameManager.instance.watchTowerManager.deadGuy != null)
		{
			GameManager.instance.watchTowerManager.deadGuy.SetActive(value: false);
		}
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
	}

	public IEnumerator FadeFromViewFinderSeq8()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.watchTowerManager.seq8PictureMode.cameraParent.SetActive(value: false);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.firstPersonController.gameObject.SetActive(value: true);
		viewFinderParent.SetActive(value: false);
		crosshairParent.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		GameManager.instance.isConversing = false;
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Sip");
	}

	public IEnumerator FadeGetWater()
	{
		inTransition = true;
		GameManager.instance.firstPersonController.enabled = false;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.725f);
		GameManager.instance.campfireManager.waterPot.water.SetActive(value: true);
		GameManager.instance.campfireManager.waterPot.isfilled = true;
		GameManager.instance.campfireManager.waterPot.bucketFillAS.Play();
		GameManager.instance.campfireManager.waterColliderParent.SetActive(value: false);
		GameManager.instance.campfireManager.fixBucket = true;
		GameManager.instance.campfireManager.bucketX = GameManager.instance.campfireManager.waterPot.transform.eulerAngles.x;
		yield return new WaitForSeconds(0.725f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		GameManager.instance.firstPersonController.enabled = true;
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator FadePutoutFire()
	{
		inTransition = true;
		GameManager.instance.firstPersonController.enabled = false;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(0.725f);
		GameManager.instance.campfireManager.WaterSplashAS.Play();
		GameManager.instance.campfireManager.waterPot.isfilled = false;
		GameManager.instance.campfireManager.waterPot.water.SetActive(value: false);
		GameManager.instance.campfireManager.fireLight.SetActive(value: false);
		yield return new WaitForSeconds(1f);
		GameManager.instance.campfireManager.fireSizzleAS.Play();
		GameManager.instance.campfireManager.fire.Stop();
		GameManager.instance.campfireManager.smoke.Stop();
		GameManager.instance.campfireManager.smokeFireOut.gameObject.SetActive(value: true);
		GameManager.instance.campfireManager.smokeFireOut.Play();
		yield return new WaitForSeconds(1f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		GameManager.instance.firstPersonController.enabled = true;
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
		yield return new WaitForSeconds(1f);
	}

	public IEnumerator FadeToFPSFromBino()
	{
		inTransition = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.playerFP.gameObject.SetActive(value: true);
		GameManager.instance.firstPersonController.enabled = true;
		GameManager.instance.watchTowerManager.playerBino.SetActive(value: false);
		GameManager.instance.itemPickUp.BinoInHandFps();
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 1f);
		yield return new WaitForSeconds(1f);
		transitionImage.gameObject.SetActive(value: false);
		inTransition = false;
	}

	public IEnumerator WentBackFade()
	{
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		GameManager.instance.audioMixer.SetFloat("Game", -80f);
		yield return new WaitForSeconds(1.5f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WentBack"), 5f);
		yield return new WaitForSeconds(6f);
		GameManager.instance.LoadScene("Main Menu");
	}

	public void ShowEscText()
	{
		StartCoroutine(_ShowEscText());
	}

	private IEnumerator _ShowEscText()
	{
		yield return new WaitForSeconds(1f);
		escText.gameObject.SetActive(value: true);
		yield return new WaitForSeconds(2f);
		escText.gameObject.SetActive(value: false);
	}

	public void StartDialogue(string node)
	{
		StartCoroutine(Dialogue(node));
	}

	private IEnumerator Dialogue(string node)
	{
		dialogueCanvas.gameObject.SetActive(value: true);
		yield return new WaitForFixedUpdate();
		controlsText.text = "";
		GameManager.instance.uIManager.dialogueRunner.Stop();
		GameManager.instance.uIManager.dialogueRunner.StartDialogue(node);
	}

	public void EndDialogue()
	{
		dialogueCanvas.gameObject.SetActive(value: false);
	}

	public IEnumerator HideControlsIn(float duration, string check)
	{
		yield return new WaitForSeconds(duration);
		if (GameManager.instance.uIManager.controlsText.text == check)
		{
			GameManager.instance.uIManager.controlsText.text = "";
		}
	}

	[YarnCommand("SetupName")]
	public void SetupName(string name)
	{
		radioNameParent.SetActive(value: true);
		radioName.text = name.ToUpper();
	}

	[YarnCommand("HideName")]
	public void HideName()
	{
		radioNameParent.SetActive(value: false);
	}

	[YarnCommand("HideTitle")]
	public void HideTitle()
	{
		npcRadioName.SetActive(value: false);
	}

	public void ShowControl(string key)
	{
		controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", key);
	}
}
