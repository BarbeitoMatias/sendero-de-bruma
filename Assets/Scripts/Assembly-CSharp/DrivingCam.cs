using UnityEngine;

public class DrivingCam : MonoBehaviour
{
	public float mouseSensitivity = 100f;

	public Transform playerBody;

	public float xRotation = 15f;

	public float yRotation;

	public float yMin = -55f;

	public float yMax = 55f;

	[HideInInspector]
	public float rotationX;

	public float xMin = -30f;

	public float xMax = 30f;

	private void Update()
	{
		if (!GameManager.instance.isPaused)
		{
			PerformMouseMove();
		}
	}

	private void PerformMouseMove()
	{
		float num = GameManager.instance.inputHandler.mouseX * mouseSensitivity * Time.deltaTime;
		float num2 = GameManager.instance.inputHandler.mouseY * mouseSensitivity * Time.deltaTime;
		xRotation -= num2;
		xRotation = Mathf.Clamp(xRotation, xMin, xMax);
		yRotation += num;
		yRotation = Mathf.Clamp(yRotation, yMin, yMax);
		base.transform.localRotation = Quaternion.Euler(xRotation, 0f, 0f);
		playerBody.localRotation = Quaternion.Euler(0f, yRotation, 0f);
	}
}
