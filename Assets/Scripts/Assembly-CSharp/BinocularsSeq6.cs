using System.Collections;
using DG.Tweening;
using ScratchCardAsset;
using UnityEngine;

public class BinocularsSeq6 : MonoBehaviour
{
	public bool binocularsActive;

	public bool cleaningActive;

	private float minZoom = 40f;

	private float maxZoom = 10f;

	private float zoomSpeed = 200f;

	public bool inTransition;

	public bool inCoroutine;

	private float yAtStart;

	private float xAtStart;

	private Vector3 rotationAtStart = Vector3.zero;

	public float xPosition;

	public float yPosition;

	private float seq1Fog = 0.0075f;

	private float fogSpeed = 1f;

	public CameraFilterPack_Blur_BlurHole blur;

	public CameraFilterPack_Distortion_FishEye fisheye;

	public GameObject binoUIParent;

	public GameObject silhoutte;

	public GameObject arrow;

	public RectTransform cleaningCircle;

	public GameObject dirt;

	public ScratchCardManager scratchCardManager;

	public RectTransform circleRight;

	public RectTransform circleRightTop;

	public RectTransform circleLeft;

	public AudioSource binoCleaningAS;

	private bool seq6BinoSubsDone;

	private Vector3 positionPreviousFrame;

	public float soundDelay;

	private float previousScrollValue;

	private float currentScrollValue;

	private int scrolleven;

	public AudioClip[] binoZoomClicks;

	private AudioSource AS;

	private void Start()
	{
		AS = GetComponent<AudioSource>();
	}

	private void Update()
	{
		if (!GameManager.instance.itemPickUp.inHandBinoculars)
		{
			return;
		}
		if (Input.GetMouseButtonDown(1) && !inCoroutine)
		{
			binocularsActive = true;
			inCoroutine = true;
			inTransition = true;
			if (yAtStart == 0f)
			{
				yAtStart = GameManager.instance.itemPickUp.binocularsModel.transform.localPosition.y;
			}
			if (xAtStart == 0f)
			{
				xAtStart = GameManager.instance.itemPickUp.binocularsModel.transform.localPosition.x;
			}
			if (rotationAtStart == Vector3.zero)
			{
				rotationAtStart = GameManager.instance.itemPickUp.binocularsModel.transform.localEulerAngles;
			}
			GameManager.instance.itemPickUp.binocularsModel.transform.DOLocalMoveY(yAtStart + 0.05f, 0.2f);
			GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = 60f;
			StartCoroutine(BinoUp());
			if (!seq6BinoSubsDone)
			{
				seq6BinoSubsDone = true;
				StartCoroutine(BinoSubs());
			}
		}
		if ((Input.GetMouseButtonUp(1) && !inCoroutine) || (!inCoroutine && !Input.GetMouseButton(1) && binocularsActive))
		{
			binocularsActive = false;
			inCoroutine = true;
			inTransition = true;
			GameManager.instance.itemPickUp.binocularsModel.transform.DOLocalMoveY(yAtStart, 0.2f);
			binoUIParent.SetActive(value: false);
			cleaningCircle.gameObject.SetActive(value: false);
			GameManager.instance.itemPickUp.binocularsModel.SetActive(value: true);
			if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
			{
				RenderSettings.fogDensity = 0.0075f;
			}
			else
			{
				RenderSettings.fogDensity = GameManager.instance.watchTowerManager.fogDensitySeq2;
			}
			StartCoroutine(BinoDown());
			scratchCardManager.gameObject.SetActive(value: false);
			GameManager.instance.HideCursor();
			cleaningActive = false;
		}
		if (binocularsActive && !inTransition)
		{
			if (GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView < 40f && Input.mouseScrollDelta.y < 0f)
			{
				GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView + Time.deltaTime * zoomSpeed;
				if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
				{
					RenderSettings.fogDensity += 0.00015f;
					if (RenderSettings.fogDensity > 0.0075f)
					{
						RenderSettings.fogDensity = 0.0075f;
					}
				}
				else
				{
					RenderSettings.fogDensity += 0.001f;
					if (RenderSettings.fogDensity > GameManager.instance.watchTowerManager.fogDensitySeq2)
					{
						RenderSettings.fogDensity = GameManager.instance.watchTowerManager.fogDensitySeq2;
					}
				}
				if (GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView > 40f)
				{
					GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = 40f;
				}
			}
			else if (GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView > 10f && Input.mouseScrollDelta.y > 0f)
			{
				GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView - Time.deltaTime * zoomSpeed;
				if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
				{
					RenderSettings.fogDensity -= 0.00015f;
					if (RenderSettings.fogDensity < 0.003f)
					{
						RenderSettings.fogDensity = 0.003f;
					}
				}
				else
				{
					RenderSettings.fogDensity -= 0.001f;
					if (RenderSettings.fogDensity < 0.0075f)
					{
						RenderSettings.fogDensity = 0.0075f;
					}
				}
				if (GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView < 10f)
				{
					GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = 10f;
				}
			}
			float num = Input.GetAxis("Mouse X") * 300f * Time.deltaTime;
			float num2 = Input.GetAxis("Mouse Y") * 300f * Time.deltaTime;
			xPosition += num;
			xPosition = Mathf.Clamp(xPosition, -20f, 20f);
			yPosition += num2;
			yPosition = Mathf.Clamp(yPosition, -20f, 20f);
			GameManager.instance.uIManager.silhouette.localPosition = new Vector3(0f - xPosition, 0f - yPosition, 0f);
			if (Input.GetMouseButtonDown(0))
			{
				scratchCardManager.gameObject.SetActive(value: true);
				cleaningCircle.gameObject.SetActive(value: true);
				GameManager.instance.UnBindCursor();
				GameManager.instance.watchTowerManager.playerBinoMovingCam.enabled = false;
				cleaningActive = true;
				GameManager.instance.uIManager.controlsText.text = "";
				binoCleaningAS.Play();
			}
			if (Input.GetMouseButtonUp(0))
			{
				scratchCardManager.gameObject.SetActive(value: false);
				cleaningCircle.gameObject.SetActive(value: false);
				GameManager.instance.HideCursor();
				GameManager.instance.watchTowerManager.playerBinoMovingCam.enabled = true;
				cleaningActive = false;
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ZoomClean");
				binoCleaningAS.Pause();
			}
			if (cleaningActive)
			{
				Vector2 a = new Vector3(Input.mousePosition.x, Input.mousePosition.y, 10f);
				float num3 = circleRightTop.position.y - circleRight.position.y;
				float num4 = Vector2.Distance(a, circleRight.position);
				float num5 = Vector2.Distance(a, circleLeft.position);
				if (num4 < num3 || num5 < num3)
				{
					cleaningCircle.position = new Vector3(Input.mousePosition.x, Input.mousePosition.y, 10f);
				}
				else if (num4 > num5)
				{
					float num6 = num3 * (Input.mousePosition.x - circleLeft.position.x) / Vector2.Distance(Input.mousePosition, circleLeft.position);
					float num7 = num3 * (Input.mousePosition.y - circleLeft.position.y) / Vector2.Distance(Input.mousePosition, circleLeft.position);
					cleaningCircle.position = new Vector3(num6 + circleLeft.position.x, num7 + circleLeft.position.y, 10f);
				}
				else
				{
					float num8 = num3 * (Input.mousePosition.x - circleRight.position.x) / Vector2.Distance(Input.mousePosition, circleRight.position);
					float num9 = num3 * (Input.mousePosition.y - circleRight.position.y) / Vector2.Distance(Input.mousePosition, circleRight.position);
					cleaningCircle.position = new Vector3(num8 + circleRight.position.x, num9 + circleRight.position.y, 10f);
				}
				if ((double)Vector2.Distance(positionPreviousFrame, cleaningCircle.position) < 0.1 && binoCleaningAS.isPlaying && soundDelay > 0.5f)
				{
					binoCleaningAS.Pause();
					soundDelay = 0f;
				}
				if ((double)Vector2.Distance(positionPreviousFrame, cleaningCircle.position) > 0.1 && !binoCleaningAS.isPlaying && soundDelay > 0.5f)
				{
					binoCleaningAS.Play();
					soundDelay = 0f;
				}
				soundDelay += Time.deltaTime;
				positionPreviousFrame = cleaningCircle.position;
			}
			float axis = Input.GetAxis("Mouse ScrollWheel");
			if (axis != previousScrollValue)
			{
				if (Mathf.Approximately(axis, 0f) || Mathf.Approximately(previousScrollValue, 0f))
				{
					scrolleven++;
					if (scrolleven % 2 == 0)
					{
						AS.PlayOneShot(binoZoomClicks[Random.Range(0, binoZoomClicks.Length)]);
					}
				}
				previousScrollValue = axis;
			}
		}
		if (GameManager.instance.watchTowerManager != null && binocularsActive && GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView < 15f)
		{
			_ = GameManager.instance.watchTowerManager.seq;
			_ = 5;
		}
		if (scratchCardManager.Progress.GetProgress() > 0.5f && !GameManager.instance.watchTowerManager.seq6BinoCleaned)
		{
			GameManager.instance.watchTowerManager.seq6BinoCleaned = true;
			StartCoroutine(GameManager.instance.watchTowerManager.ShootFlareGun());
		}
	}

	public IEnumerator BinoUp()
	{
		float timer = 0f;
		while (timer < 0.1f)
		{
			GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = 60f;
			timer += Time.deltaTime;
			yield return null;
		}
		binoUIParent.SetActive(value: true);
		cleaningCircle.gameObject.SetActive(value: false);
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ZoomClean");
		GameManager.instance.itemPickUp.binocularsModel.SetActive(value: false);
		GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = 40f;
		GameManager.instance.uIManager.crosshairParent.SetActive(value: false);
		blur.enabled = true;
		fisheye.enabled = true;
		inTransition = false;
		yield return new WaitForSeconds(0.5f);
		inCoroutine = false;
		binoCleaningAS.Pause();
	}

	public IEnumerator BinoDown()
	{
		GameManager.instance.watchTowerManager.playerBinoMovingCam.enabled = true;
		float fovAtStart = GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView;
		float timer = 0f;
		while (timer <= 0.1f)
		{
			GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = Mathf.Lerp(fovAtStart, 60f, timer / 0.1f);
			timer += Time.deltaTime;
			yield return null;
		}
		GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
		GameManager.instance.watchTowerManager.playerBinoCam.fieldOfView = 60f;
		GameManager.instance.firstPersonController.canZoomIn = false;
		blur.enabled = false;
		fisheye.enabled = false;
		inCoroutine = false;
		inTransition = false;
		if (GameManager.instance.watchTowerManager.seq6BinoCleaned)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Seq6BinoUse2");
		}
		else
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Seq6BinoUse");
		}
		GameManager.instance.uIManager.silhouette.localPosition = new Vector3(0f, 0f, 0f);
		xPosition = 0f;
		yPosition = 0f;
		binoCleaningAS.Pause();
	}

	public IEnumerator BinoSubs()
	{
		yield return new WaitForSeconds(1f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "SimpleMaintenance"), 6f);
		yield return new WaitForSeconds(6f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "TreeDensity"), 7f);
		yield return new WaitForSeconds(7f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ParanoiaWoods"), 9f);
	}
}
