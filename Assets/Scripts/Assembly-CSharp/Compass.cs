using DG.Tweening;
using UnityEngine;

public class Compass : MonoBehaviour
{
	public Transform compassLid;

	public bool lidOpen;

	public Transform compassNeedle;

	private Vector3 rotationAtStart;

	public float speed;

	public void Start()
	{
		rotationAtStart = compassNeedle.localEulerAngles;
	}

	public void Update()
	{
		if (!GameManager.instance.itemPickUp.inHandCompass)
		{
			return;
		}
		if (Input.GetMouseButtonDown(1))
		{
			if (lidOpen)
			{
				CloseLid();
			}
			else
			{
				OpenLid();
			}
			lidOpen = !lidOpen;
		}
		compassNeedle.localEulerAngles = new Vector3(compassNeedle.localEulerAngles.x, 0f - GameManager.instance.firstPersonController.transform.eulerAngles.y + 240f - 20f, compassNeedle.localEulerAngles.z);
	}

	public void OpenLid()
	{
		compassLid.DOLocalRotate(new Vector3(0f, 0f, 0f), 0.25f);
	}

	public void CloseLid()
	{
		compassLid.DOLocalRotate(new Vector3(-90f, 0f, 0f), 0.25f);
	}
}
