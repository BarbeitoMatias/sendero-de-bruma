using UnityEngine;

public class FlashLight : MonoBehaviour
{
	public GameObject lightComp;

	public bool isOn;

	public AudioClip onClip;

	public AudioClip offClip;

	public AudioSource AS;

	public bool inHand;

	public float xRotation;

	public float yRotation;

	private float iPlayerYRot;

	private void Start()
	{
		AS = GetComponent<AudioSource>();
	}

	private void Update()
	{
		if (inHand && !GameManager.instance.isPaused && !GameManager.instance.isConversing)
		{
			float num = Input.GetAxis("Mouse X") * 100f * Time.deltaTime;
			float num2 = Input.GetAxis("Mouse Y") * 100f * Time.deltaTime;
			xRotation += num2;
			xRotation = Mathf.Clamp(xRotation, -10f, 10f);
			yRotation += num;
			yRotation = Mathf.Clamp(yRotation, -20f, 20f);
			base.transform.localEulerAngles = new Vector3(285f + xRotation, -80f + yRotation, -81.25f);
		}
	}

	public void TurnFlashlightOn()
	{
		if (!GameManager.instance.isConversing && !isOn)
		{
			isOn = true;
			lightComp.SetActive(value: true);
			AS.PlayOneShot(onClip);
		}
	}

	public void TurnFlashlightOff()
	{
		if (!GameManager.instance.isConversing && isOn)
		{
			isOn = false;
			lightComp.SetActive(value: false);
			AS.PlayOneShot(offClip);
		}
	}

	public void ForceTurnOff()
	{
		isOn = false;
		lightComp.SetActive(value: false);
	}

	public void AtStart()
	{
		float num = Input.GetAxis("Mouse X") * 100f * Time.deltaTime;
		float num2 = Input.GetAxis("Mouse Y") * 100f * Time.deltaTime;
		xRotation += num2;
		xRotation = Mathf.Clamp(xRotation, -10f, 10f);
		yRotation += num;
		yRotation = Mathf.Clamp(yRotation, -20f, 20f);
		base.transform.localEulerAngles = new Vector3(285f + xRotation, -80f + yRotation, -81.25f);
	}
}
