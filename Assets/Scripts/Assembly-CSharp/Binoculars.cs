using System.Collections;
using DG.Tweening;
using UnityEngine;

[RequireComponent(typeof(AudioSource))]
public class Binoculars : MonoBehaviour
{
	public bool binocularsActive;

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

	private CameraFilterPack_Blur_Movie movieFilter;

	private float previousScrollValue;

	private float currentScrollValue;

	private int scrolleven;

	public AudioClip[] binoZoomClicks;

	private AudioSource AS;

	private void Start()
	{
		movieFilter = GetComponent<CameraFilterPack_Blur_Movie>();
		AS = GetComponent<AudioSource>();
		if (movieFilter != null)
		{
			movieFilter.enabled = false;
		}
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
			GameManager.instance.firstPersonController.canZoomIn = false;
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
			GameManager.instance.fpCamera.fieldOfView = 60f;
			StartCoroutine(BinoUp());
		}
		if ((Input.GetMouseButtonUp(1) && !inCoroutine) || (!inCoroutine && !Input.GetMouseButton(1) && binocularsActive))
		{
			binocularsActive = false;
			inCoroutine = true;
			inTransition = true;
			GameManager.instance.itemPickUp.binocularsModel.transform.DOLocalMoveY(yAtStart, 0.2f);
			GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
			GameManager.instance.uIManager.silhouette.gameObject.SetActive(value: false);
			GameManager.instance.uIManager.arrow.gameObject.SetActive(value: false);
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
		}
		if (binocularsActive && !inTransition)
		{
			if (GameManager.instance.fpCamera.fieldOfView < 40f && Input.mouseScrollDelta.y < 0f)
			{
				GameManager.instance.fpCamera.fieldOfView = GameManager.instance.fpCamera.fieldOfView + Time.deltaTime * zoomSpeed;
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
				if (GameManager.instance.fpCamera.fieldOfView > 40f)
				{
					GameManager.instance.fpCamera.fieldOfView = 40f;
				}
			}
			else if (GameManager.instance.fpCamera.fieldOfView > 4f && Input.mouseScrollDelta.y > 0f)
			{
				GameManager.instance.fpCamera.fieldOfView = GameManager.instance.fpCamera.fieldOfView - Time.deltaTime * zoomSpeed;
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
				if (GameManager.instance.fpCamera.fieldOfView < 5f)
				{
					GameManager.instance.fpCamera.fieldOfView = 5f;
				}
			}
			float num = Input.GetAxis("Mouse X") * 300f * Time.deltaTime;
			float num2 = Input.GetAxis("Mouse Y") * 300f * Time.deltaTime;
			xPosition += num;
			xPosition = Mathf.Clamp(xPosition, -20f, 20f);
			yPosition += num2;
			yPosition = Mathf.Clamp(yPosition, -20f, 20f);
			GameManager.instance.uIManager.silhouette.localPosition = new Vector3(0f - xPosition, 0f - yPosition, 0f);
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
			if (movieFilter != null)
			{
				if (Input.mouseScrollDelta.y != 0f)
				{
					movieFilter.enabled = true;
					movieFilter.FastFilter = 5;
					movieFilter.Radius = Mathf.Lerp(movieFilter.Radius, 1500f, Time.deltaTime * 10f);
				}
				else if (movieFilter.isActiveAndEnabled)
				{
					movieFilter.Radius = Mathf.Lerp(movieFilter.Radius, 0f, Time.deltaTime * 4f);
					if (movieFilter.Radius <= 10f)
					{
						movieFilter.enabled = false;
					}
					else if (movieFilter.Radius < 100f)
					{
						movieFilter.FastFilter = (int)Mathf.Lerp(movieFilter.FastFilter, 1f, Time.deltaTime * 4f);
					}
				}
			}
		}
		if (GameManager.instance.watchTowerManager != null && binocularsActive && GameManager.instance.fpCamera.fieldOfView < 15f && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq2 && GameManager.instance.watchTowerManager.badGuy.movedToPee && !GameManager.instance.watchTowerManager.badGuy.movedToAway && GameManager.instance.watchTowerManager.state == WatchTowerManager.State.OutsideUpstairs && GameManager.instance.watchTowerManager.badGuy.gameObject.activeSelf)
		{
			Vector3 vector = GameManager.instance.fpCamera.WorldToViewportPoint(GameManager.instance.watchTowerManager.badGuy.transform.position);
			if (vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f && vector.z > 0f)
			{
				GameManager.instance.watchTowerManager.badGuy.StartWalking2();
				GameManager.instance.watchTowerManager.EerieStringsAudioSource.Play();
			}
		}
	}

	public IEnumerator BinoUp()
	{
		float timer = 0f;
		while (timer < 0.1f)
		{
			GameManager.instance.fpCamera.fieldOfView = 60f;
			timer += Time.deltaTime;
			yield return null;
		}
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: true);
		GameManager.instance.uIManager.silhouette.gameObject.SetActive(value: true);
		GameManager.instance.uIManager.arrow.gameObject.SetActive(value: true);
		if (GameManager.instance.watchTowerManager.seq != WatchTowerManager.Seq.Seq8 || !GameManager.instance.watchTowerManager.seq8CultSeen)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Zoom");
		}
		GameManager.instance.itemPickUp.binocularsModel.SetActive(value: false);
		GameManager.instance.fpCamera.fieldOfView = 40f;
		GameManager.instance.uIManager.crosshairParent.SetActive(value: false);
		blur.enabled = true;
		fisheye.enabled = true;
		inTransition = false;
		yield return new WaitForSeconds(0.5f);
		inCoroutine = false;
		if (movieFilter != null)
		{
			movieFilter.enabled = true;
		}
		previousScrollValue = Input.GetAxis("Mouse ScrollWheel");
	}

	public IEnumerator BinoDown()
	{
		float fovAtStart = GameManager.instance.fpCamera.fieldOfView;
		float timer = 0f;
		while (timer <= 0.1f)
		{
			GameManager.instance.fpCamera.fieldOfView = Mathf.Lerp(fovAtStart, 60f, timer / 0.1f);
			timer += Time.deltaTime;
			yield return null;
		}
		GameManager.instance.uIManager.crosshairParent.SetActive(value: true);
		GameManager.instance.fpCamera.fieldOfView = 60f;
		GameManager.instance.firstPersonController.canZoomIn = false;
		blur.enabled = false;
		fisheye.enabled = false;
		inCoroutine = false;
		inTransition = false;
		if (GameManager.instance.watchTowerManager.seq != WatchTowerManager.Seq.Seq8 || !GameManager.instance.watchTowerManager.seq8CultSeen)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "BinocularsUse");
		}
		GameManager.instance.uIManager.silhouette.localPosition = new Vector3(0f, 0f, 0f);
		xPosition = 0f;
		yPosition = 0f;
		if (movieFilter != null)
		{
			movieFilter.enabled = false;
		}
	}

	public void BinoDownForce()
	{
		binocularsActive = false;
		inCoroutine = true;
		inTransition = true;
		GameManager.instance.itemPickUp.binocularsModel.transform.DOLocalMoveY(yAtStart, 0.2f);
		GameManager.instance.uIManager.screenSpaceUI.SetActive(value: false);
		GameManager.instance.uIManager.silhouette.gameObject.SetActive(value: false);
		GameManager.instance.uIManager.arrow.gameObject.SetActive(value: false);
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
	}
}
