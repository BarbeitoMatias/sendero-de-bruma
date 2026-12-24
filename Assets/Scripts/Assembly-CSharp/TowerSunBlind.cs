using DG.Tweening;
using UnityEngine;

public class TowerSunBlind : MonoBehaviour
{
	public float xValue;

	public float yValue;

	public bool isOpen;

	public AudioSource raisedAS;

	public AudioSource loweredAS;

	public void Open()
	{
		base.transform.DOLocalRotate(new Vector3(xValue, yValue, 0f), 0.8f);
		isOpen = true;
		raisedAS.Play();
	}

	public void Close()
	{
		base.transform.DOLocalRotate(new Vector3(xValue, yValue, -90f), 0.8f);
		isOpen = false;
		loweredAS.Play();
	}

	public void OpenAtStart()
	{
		base.transform.localRotation = Quaternion.Euler(xValue, yValue, 0f);
		isOpen = true;
	}

	public void CloseAtStart()
	{
		base.transform.localRotation = Quaternion.Euler(xValue, yValue, -90f);
		isOpen = false;
	}
}
