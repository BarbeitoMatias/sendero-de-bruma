using System;
using System.Collections;
using System.IO;
using Lean.Gui;
using UnityEngine;
using UnityEngine.Animations.Rigging;

public class PictureMode : MonoBehaviour
{
	public bool inPictureMode;

	public GameObject cameraParent;

	public Camera cameraPicture;

	public DrivingCam movingCam;

	public bool clickingPicture;

	public AudioSource cameraShutterAS;

	private float zoomSpeed = 200f;

	private bool firstTimeZoom = true;

	public string screenshotDirectory = "Screenshots";

	public int ssNumber = 1;

	public GameObject pointLight;

	public Transform cultViewpoint;

	public Transform cultFirewood;

	public bool lookAtCult;

	public CameraFilterPack_Color_BrightContrastSaturation brightness;

	private bool cultIsInFrame;

	private LeanShake shake;

	private CameraFilterPack_Blur_Movie movieFilter;

	private bool seq8ClickedOnce;

	public Transform cultToPosAcrossLake;

	public Transform cultLeaderToPosAcrossLake;

	private float t;

	private void Start()
	{
		shake = cameraPicture.gameObject.GetComponent<LeanShake>();
		movieFilter = cameraPicture.gameObject.GetComponent<CameraFilterPack_Blur_Movie>();
		if (movieFilter != null)
		{
			movieFilter.enabled = false;
		}
	}

	private void Update()
	{
		if (Input.GetKeyDown(KeyCode.L) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			TakeScreenshot();
		}
		if (Input.GetMouseButtonDown(0) && GameManager.instance.watchTowerManager.seq3NextClick && !inPictureMode)
		{
			inPictureMode = true;
			StartCoroutine(GameManager.instance.uIManager.FadeToViewFinder());
		}
		else if (Input.GetMouseButtonDown(0) && GameManager.instance.watchTowerManager.seq3NextClick && inPictureMode && !clickingPicture && !GameManager.instance.uIManager.inTransition)
		{
			TakeScreenshot();
		}
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq8 && GameManager.instance.watchTowerManager.mounted && Input.GetMouseButtonDown(0) && inPictureMode && !clickingPicture && !GameManager.instance.uIManager.inTransition)
		{
			StartCoroutine(TakePictureSeq8());
		}
		if (inPictureMode && GameManager.instance.watchTowerManager.seq != WatchTowerManager.Seq.Seq8)
		{
			if (cameraPicture.fieldOfView < 50f && Input.mouseScrollDelta.y < 0f)
			{
				cameraPicture.fieldOfView += Time.deltaTime * zoomSpeed;
				if (cameraPicture.fieldOfView > 50f)
				{
					cameraPicture.fieldOfView = 50f;
				}
			}
			else if (cameraPicture.fieldOfView > 10f && Input.mouseScrollDelta.y > 0f)
			{
				cameraPicture.fieldOfView -= Time.deltaTime * zoomSpeed;
				if (cameraPicture.fieldOfView < 20f)
				{
					cameraPicture.fieldOfView = 20f;
				}
				if (firstTimeZoom)
				{
					firstTimeZoom = false;
					GameManager.instance.uIManager.controlsText.text = "";
				}
			}
		}
		else if (inPictureMode && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq8)
		{
			if (cameraPicture.fieldOfView < 50f && Input.mouseScrollDelta.y < 0f)
			{
				cameraPicture.fieldOfView += Time.deltaTime * zoomSpeed;
				if (cameraPicture.fieldOfView > 50f)
				{
					cameraPicture.fieldOfView = 50f;
				}
				RenderSettings.fogDensity += 0.001f;
				if (RenderSettings.fogDensity > GameManager.instance.watchTowerManager.fogDensitySeq2)
				{
					RenderSettings.fogDensity = GameManager.instance.watchTowerManager.fogDensitySeq2;
				}
			}
			else if (cameraPicture.fieldOfView > 4f && Input.mouseScrollDelta.y > 0f)
			{
				cameraPicture.fieldOfView -= Time.deltaTime * zoomSpeed;
				if (cameraPicture.fieldOfView < 5f)
				{
					cameraPicture.fieldOfView = 5f;
				}
				if (firstTimeZoom)
				{
					firstTimeZoom = false;
					GameManager.instance.uIManager.controlsText.text = "";
				}
				RenderSettings.fogDensity -= 0.001f;
				if (RenderSettings.fogDensity < 0.0075f)
				{
					RenderSettings.fogDensity = 0.0075f;
				}
			}
			Vector3 vector = cameraPicture.WorldToViewportPoint(cultFirewood.position);
			bool flag = vector.z > 0f && vector.x > 0f && vector.x < 1f && vector.y > 0f && vector.y < 1f;
			if (cameraPicture.fieldOfView < 10f && flag)
			{
				MonoBehaviour.print("cult inframe");
				cultIsInFrame = true;
			}
			else
			{
				cultIsInFrame = false;
			}
		}
		if (inPictureMode && movieFilter != null)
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
				if (movieFilter.Radius <= 10f && !lookAtCult)
				{
					movieFilter.enabled = false;
				}
				else if (movieFilter.Radius < 100f && !lookAtCult)
				{
					movieFilter.FastFilter = (int)Mathf.Lerp(movieFilter.FastFilter, 1f, Time.deltaTime * 4f);
				}
			}
		}
		if (GameManager.instance.watchTowerManager.seq != WatchTowerManager.Seq.Seq8 || !lookAtCult)
		{
			return;
		}
		cameraPicture.fieldOfView = Mathf.Lerp(cameraPicture.fieldOfView, 5f, Time.deltaTime * 10f);
		Vector3 forward = cultViewpoint.transform.position - cameraPicture.transform.parent.position;
		cameraPicture.transform.parent.rotation = Quaternion.Lerp(cameraPicture.transform.parent.rotation, Quaternion.LookRotation(forward), Time.deltaTime * 10f);
		RenderSettings.fogDensity = Mathf.Lerp(RenderSettings.fogDensity, 0.0075f, Time.deltaTime * 10f);
		if (movieFilter.Radius >= 0f)
		{
			if (t <= MathF.PI)
			{
				t += Time.deltaTime * 7f;
			}
			float num = Mathf.Sin(t);
			movieFilter.Radius = Mathf.Lerp(movieFilter.Radius, 1000f * num, Time.deltaTime * 4f);
			if (t >= 3.0415928f && movieFilter.Radius <= 10f)
			{
				movieFilter.enabled = false;
			}
		}
		else
		{
			movieFilter.enabled = false;
		}
	}

	public IEnumerator ClickingPicture()
	{
		GameManager.instance.uIManager.controlsText.text = "";
		clickingPicture = true;
		movingCam.enabled = false;
		GameManager.instance.uIManager.flashImage.gameObject.SetActive(value: true);
		cameraShutterAS.Play();
		yield return new WaitForSeconds(0.2f);
		GameManager.instance.uIManager.flashImage.gameObject.SetActive(value: false);
		ScreenCapture.CaptureScreenshot("Picture.png");
		GameManager.instance.watchTowerManager.clicks++;
		GameManager.instance.watchTowerManager.seq3NextSip = true;
		GameManager.instance.watchTowerManager.seq3NextClick = false;
		yield return new WaitForSeconds(1f);
		clickingPicture = false;
		inPictureMode = false;
		movingCam.enabled = true;
		StartCoroutine(GameManager.instance.uIManager.FadeFromViewFinder());
	}

	private void TakeScreenshot()
	{
		if (!Directory.Exists(screenshotDirectory))
		{
			Directory.CreateDirectory(screenshotDirectory);
		}
		string filename = Application.persistentDataPath + "/screenshot" + ssNumber + ".png";
		ssNumber++;
		StartCoroutine(CaptureScreenAndSave(filename));
	}

	private IEnumerator CaptureScreenAndSave(string filename)
	{
		clickingPicture = true;
		movingCam.enabled = false;
		GameManager.instance.uIManager.viewFinderParent.SetActive(value: false);
		GameManager.instance.uIManager.controlsText.text = "";
		yield return new WaitForEndOfFrame();
		int width = Screen.width;
		int height = Screen.height;
		Texture2D texture2D = new Texture2D(width, height, TextureFormat.RGB24, mipChain: false);
		texture2D.ReadPixels(new Rect(0f, 0f, width, height), 0, 0);
		texture2D.Apply();
		byte[] bytes = texture2D.EncodeToPNG();
		File.WriteAllBytes(filename, bytes);
		UnityEngine.Object.Destroy(texture2D);
		Debug.Log("Screenshot saved to: " + filename);
		GameManager.instance.uIManager.viewFinderParent.SetActive(value: true);
		GameManager.instance.uIManager.flashImage.gameObject.SetActive(value: true);
		cameraShutterAS.Play();
		yield return new WaitForSeconds(0.2f);
		GameManager.instance.uIManager.flashImage.gameObject.SetActive(value: false);
		ScreenCapture.CaptureScreenshot("Picture.png");
		GameManager.instance.watchTowerManager.clicks++;
		GameManager.instance.watchTowerManager.seq3NextSip = true;
		GameManager.instance.watchTowerManager.seq3NextClick = false;
		clickingPicture = false;
		inPictureMode = false;
		movingCam.enabled = true;
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq3)
		{
			StartCoroutine(GameManager.instance.uIManager.FadeFromViewFinder());
		}
		else
		{
			StartCoroutine(GameManager.instance.uIManager.FadeFromViewFinderSeq8());
		}
	}

	public IEnumerator TakePictureSeq8()
	{
		if (!cultIsInFrame)
		{
			lookAtCult = true;
			movingCam.enabled = false;
			movieFilter.enabled = true;
			movieFilter.FastFilter = 5;
			yield return new WaitForSeconds(0.5f);
		}
		clickingPicture = true;
		GameManager.instance.uIManager.viewFinderParent.SetActive(value: false);
		GameManager.instance.uIManager.controlsText.text = "";
		CameraFilterPack_Color_BrightContrastSaturation[] t = cameraPicture.GetComponents<CameraFilterPack_Color_BrightContrastSaturation>();
		t[1].enabled = true;
		yield return new WaitForEndOfFrame();
		GameManager.instance.uIManager.viewFinderParent.SetActive(value: true);
		cameraShutterAS.Play();
		GameManager.instance.watchTowerManager.seq8WhistleAS.Stop();
		GameManager.instance.watchTowerManager.cultNoticed.Stop();
		yield return new WaitForSeconds(0.1f);
		t[1].enabled = false;
		yield return new WaitForSeconds(0.1f);
		if (seq8ClickedOnce)
		{
			yield break;
		}
		GameManager.instance.watchTowerManager.seq8TriggerLookAtCultist.SetActive(value: true);
		seq8ClickedOnce = true;
		Rig[] cultistHeads = GameManager.instance.watchTowerManager.cultistHeads;
		for (int i = 0; i < cultistHeads.Length; i++)
		{
			cultistHeads[i].weight = 1f;
		}
		CultistCampSeq8[] cultistsInCamp = GameManager.instance.watchTowerManager.cultistsInCamp;
		foreach (CultistCampSeq8 cultistCampSeq in cultistsInCamp)
		{
			if (cultistCampSeq.isLeader)
			{
				cultistCampSeq.animator.SetInteger("State", 1);
				cultistCampSeq.facePlayer = true;
			}
		}
		yield return new WaitForSeconds(0.5f);
		cultistsInCamp = GameManager.instance.watchTowerManager.cultistsInCamp;
		for (int i = 0; i < cultistsInCamp.Length; i++)
		{
			cultistsInCamp[i].facePlayer = true;
		}
		Animator[] cultistAnimators = GameManager.instance.watchTowerManager.cultistAnimators;
		for (int i = 0; i < cultistAnimators.Length; i++)
		{
			cultistAnimators[i].SetInteger("State", 1);
		}
		yield return new WaitForSeconds(0.5f);
		GameManager.instance.watchTowerManager.gasp.Play();
		shake.enabled = true;
		StartCoroutine(GameManager.instance.uIManager.FadeBackFromMount());
		yield return new WaitForSeconds(1f);
		GameManager.instance.watchTowerManager.scaryViolinAS.volume = 0.7f;
		GameManager.instance.watchTowerManager.scaryViolinAS.Play();
		GameManager.instance.uIManager.flashImage.gameObject.SetActive(value: false);
		clickingPicture = false;
		inPictureMode = false;
		yield return new WaitForSeconds(1f);
		GameManager.instance.watchTowerManager.seq8FlashWentOff = true;
		cultistsInCamp = GameManager.instance.watchTowerManager.cultistsInCamp;
		foreach (CultistCampSeq8 cultistCampSeq2 in cultistsInCamp)
		{
			if (!cultistCampSeq2.isLeader)
			{
				cultistCampSeq2.navMesh.speed = UnityEngine.Random.Range(3f, 5f);
				cultistCampSeq2.navMesh.SetDestination(cultToPosAcrossLake.position);
			}
			else
			{
				cultistCampSeq2.navMesh.speed = UnityEngine.Random.Range(3f, 5f);
				cultistCampSeq2.navMesh.SetDestination(cultLeaderToPosAcrossLake.position);
			}
			cultistCampSeq2.animator.SetInteger("State", 3);
			cultistCampSeq2.facePlayer = false;
		}
		cultistHeads = GameManager.instance.watchTowerManager.cultistHeads;
		for (int i = 0; i < cultistHeads.Length; i++)
		{
			cultistHeads[i].weight = 1f;
		}
		GameManager.instance.watchTowerManager.seq8TriggerMount.SetActive(value: false);
		GameManager.instance.watchTowerManager.inMountArea = false;
		GameManager.instance.watchTowerManager.canMount = false;
		GameManager.instance.watchTowerManager.mounted = false;
	}
}
