using System.Collections;
using UnityEngine;

public class PeeControl : MonoBehaviour
{
	private bool inControl;

	public GameObject peeingTrigger;

	public GameObject toilet;

	private ParticleSystem PS;

	public bool atAim;

	private bool aimOutside;

	public float xRotation = 15f;

	public float yRotation = 370f;

	private float iPlayerYRot;

	private bool once;

	private void Start()
	{
		PS = GetComponent<ParticleSystem>();
	}

	private void Update()
	{
		if (!inControl)
		{
			return;
		}
		float num = Input.GetAxis("Mouse X") * 50f * Time.deltaTime;
		float num2 = Input.GetAxis("Mouse Y") * 50f * Time.deltaTime;
		if (GameManager.instance.watchTowerManager == null)
		{
			xRotation -= num2;
			xRotation = Mathf.Clamp(xRotation, -30f, 30f);
			yRotation += num;
			yRotation = Mathf.Clamp(yRotation, iPlayerYRot - 40f, iPlayerYRot + 40f);
		}
		else
		{
			xRotation -= num2;
			xRotation = Mathf.Clamp(xRotation, -10f, 10f);
			yRotation += num;
			yRotation = Mathf.Clamp(yRotation, iPlayerYRot - 20f, iPlayerYRot + 20f);
		}
		base.transform.eulerAngles = new Vector3(xRotation, yRotation, 0f);
		if (!aimOutside)
		{
			if (!atAim)
			{
				aimOutside = true;
				peeingTrigger.GetComponent<PeeTrigger>().GetPeeAimInfo(atAim);
				if (!once)
				{
					StartCoroutine(PeeOutsideWait());
				}
			}
		}
		else if (atAim)
		{
			aimOutside = false;
			peeingTrigger.GetComponent<PeeTrigger>().GetPeeAimInfo(atAim);
		}
	}

	private IEnumerator PeeOutsideWait()
	{
		yield return new WaitForSeconds(3f);
		if (!atAim && !once && GameManager.instance.watchTowerManager == null)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ISpilled"));
			once = true;
		}
	}

	public void StartPee()
	{
		if (GameManager.instance.firstPersonController.gameObject.activeSelf)
		{
			base.transform.eulerAngles = GameManager.instance.firstPersonController.transform.eulerAngles;
			base.transform.position = GameManager.instance.firstPersonController.transform.position;
			iPlayerYRot = GameManager.instance.firstPersonController.transform.eulerAngles.y;
		}
		else
		{
			iPlayerYRot = -55f;
		}
		inControl = true;
		once = false;
		yRotation = iPlayerYRot;
		if (GameManager.instance.dinerManager != null && GameManager.instance.dinerManager.washroomDoorOpen)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "TooMuchDetail"));
		}
	}

	public void StopPee()
	{
		inControl = false;
	}

	private void OnParticleCollision(GameObject other)
	{
		if (other == peeingTrigger || other == toilet)
		{
			atAim = true;
		}
		else
		{
			atAim = false;
		}
	}
}
