using UnityEngine;

public class FovZoom : MonoBehaviour
{
	private bool dontZoom;

	public float initialFOV;

	public float zoomSpeed = 5f;

	public float zoomFOV = 40f;

	private float fov;

	public Camera childCam;

	public Camera thisCam;

	public bool carCam;

	public bool disableFov;

	public bool foodZoom;

	public bool foodZoomIn;

	private void Start()
	{
		initialFOV = base.gameObject.transform.GetChild(0).GetComponent<Camera>().fieldOfView;
		if (carCam)
		{
			initialFOV = 60f;
		}
	}

	private void Update()
	{
		if (foodZoom)
		{
			FoodFov();
		}
		if (disableFov)
		{
			return;
		}
		if (GameManager.instance.inputHandler.mouseRightClickDown)
		{
			dontZoom = true;
		}
		if (GameManager.instance.inputHandler.mouseRightClick)
		{
			fov = Mathf.Lerp(base.gameObject.transform.GetChild(0).GetComponent<Camera>().fieldOfView, zoomFOV, zoomSpeed * Time.deltaTime);
			thisCam.fieldOfView = fov;
			if ((bool)childCam)
			{
				childCam.fieldOfView = fov;
			}
		}
		if (GameManager.instance.inputHandler.mouseRightClickUp)
		{
			dontZoom = false;
		}
		if (!dontZoom)
		{
			fov = Mathf.Lerp(base.gameObject.transform.GetChild(0).GetComponent<Camera>().fieldOfView, initialFOV, zoomSpeed * Time.deltaTime);
			thisCam.fieldOfView = fov;
			if ((bool)childCam)
			{
				childCam.fieldOfView = fov;
			}
		}
	}

	public void FoodFov()
	{
		fov = Mathf.Lerp(base.gameObject.transform.GetChild(0).GetComponent<Camera>().fieldOfView, zoomFOV, zoomSpeed * Time.deltaTime);
		thisCam.fieldOfView = fov;
		if ((bool)childCam)
		{
			childCam.fieldOfView = fov;
		}
	}
}
