using UnityEngine;

public class openBlinds : MonoBehaviour
{
	public SkinnedMeshRenderer blind;

	public AudioSource blindSound;

	public AudioClip upSound;

	public AudioClip downSound;

	[Range(0f, 1f)]
	public float blindVolume = 0.5f;

	private float mSize;

	public string windowCode;

	private bool aroundWindow;

	private float db;

	public bool dontAffectControlText;

	private void Start()
	{
	}

	private void Update()
	{
	}

	private void OnTriggerEnter(Collider other)
	{
		if (other.gameObject.tag == "Player")
		{
			CancelInvoke("ScaleDown");
			InvokeRepeating("ScaleUp", 0f, 0.005f);
			blindSound.Stop();
			blindSound.PlayOneShot(upSound, blindVolume);
			if (!dontAffectControlText)
			{
				GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Crouch");
			}
			aroundWindow = true;
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.gameObject.tag == "Player")
		{
			CancelInvoke("ScaleUp");
			InvokeRepeating("ScaleDown", 0f, 0.005f);
			blindSound.PlayOneShot(downSound, blindVolume);
			if (!dontAffectControlText)
			{
				GameManager.instance.uIManager.controlsText.text = "";
			}
			aroundWindow = false;
		}
	}

	private void ScaleUp()
	{
		if (mSize >= 100f)
		{
			CancelInvoke("ScaleUp");
		}
		else
		{
			blind.GetComponent<SkinnedMeshRenderer>().SetBlendShapeWeight(0, mSize++);
		}
	}

	private void ScaleDown()
	{
		if (mSize <= 0f)
		{
			CancelInvoke("ScaleDown");
		}
		else
		{
			blind.GetComponent<SkinnedMeshRenderer>().SetBlendShapeWeight(0, mSize--);
		}
	}
}
