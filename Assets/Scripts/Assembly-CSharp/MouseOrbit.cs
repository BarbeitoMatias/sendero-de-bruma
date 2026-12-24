using UnityEngine;

public class MouseOrbit : MonoBehaviour
{
	public Transform target;

	public float distance = 5f;

	public float xSpeed = 120f;

	public float ySpeed = 120f;

	public float scrollSpeed = 1f;

	public float yMinLimit = -20f;

	public float yMaxLimit = 80f;

	public float distanceMin = 0.5f;

	public float distanceMax = 15f;

	public float smoothTime = 2f;

	private float rotationYAxis;

	private float rotationXAxis;

	private float velocityX;

	private float velocityY;

	private bool start = true;

	private void Start()
	{
		Vector3 eulerAngles = base.transform.eulerAngles;
		rotationYAxis = eulerAngles.y;
		rotationXAxis = eulerAngles.x;
	}

	private void LateUpdate()
	{
		if (!target)
		{
			return;
		}
		if (Input.GetMouseButton(1))
		{
			start = false;
			velocityX += xSpeed * Input.GetAxis("Mouse X") * 0.02f;
			velocityY += ySpeed * Input.GetAxis("Mouse Y") * 0.02f;
		}
		if (!start)
		{
			rotationYAxis += velocityX;
			rotationXAxis -= velocityY;
			rotationXAxis = ClampAngle(rotationXAxis, yMinLimit, yMaxLimit);
			Quaternion quaternion = Quaternion.Euler(rotationXAxis, rotationYAxis, 0f);
			Vector3 vector = new Vector3(0f, 0f, 0f - distance);
			Vector3 position = quaternion * vector + target.position;
			base.transform.rotation = quaternion;
			base.transform.position = position;
			velocityX = Mathf.Lerp(velocityX, 0f, Time.deltaTime * smoothTime);
			velocityY = Mathf.Lerp(velocityY, 0f, Time.deltaTime * smoothTime);
			float axis = Input.GetAxis("Mouse ScrollWheel");
			if (axis < 0f && distance < distanceMax)
			{
				distance += scrollSpeed;
			}
			else if (axis > 0f && distance > distanceMin)
			{
				distance -= scrollSpeed;
			}
		}
	}

	public static float ClampAngle(float angle, float min, float max)
	{
		if (angle < -360f)
		{
			angle += 360f;
		}
		if (angle > 360f)
		{
			angle -= 360f;
		}
		return Mathf.Clamp(angle, min, max);
	}
}
