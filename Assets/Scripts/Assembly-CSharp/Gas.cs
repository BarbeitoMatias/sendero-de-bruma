using System.Collections;
using DG.Tweening;
using UnityEngine;

public class Gas : MonoBehaviour
{
	public bool isdown;

	public ParticleSystem gasPs;

	public ParticleSystem gasPsWet;

	public AudioSource pourAS;

	private void Start()
	{
		StopPS();
	}

	private void Update()
	{
		if (GameManager.instance.itemPickUp.inHandGas && !GameManager.instance.isConversing && !GameManager.instance.isPaused && GameManager.instance.itemPickUp.currentItem == base.gameObject)
		{
			if (Input.GetMouseButtonDown(0) && !isdown && !GameManager.instance.uIManager.interactableObjectUI.dot.enabled)
			{
				isdown = true;
				TurnDown();
			}
			else if (Input.GetMouseButtonUp(0) && isdown)
			{
				isdown = false;
				TurnUp();
			}
		}
	}

	public void TurnDown()
	{
		base.transform.DOLocalRotate(new Vector3(0f, -79.63f, -45.08f), 0.25f).onComplete = PlayPS;
	}

	public void TurnUp()
	{
		StopPS();
		base.transform.DOLocalRotate(new Vector3(0f, -79.63f, 0f), 0.25f);
	}

	public void PlayPS()
	{
		if (Input.GetMouseButton(0))
		{
			gasPs.Play();
			pourAS.Play();
		}
	}

	public void StopPS()
	{
		gasPs.Stop();
		pourAS.Stop();
	}

	private IEnumerator PlayAS()
	{
		yield return new WaitForSeconds(0.5f);
		pourAS.Play();
	}

	private IEnumerator StopAS()
	{
		yield return new WaitForSeconds(0.5f);
		pourAS.Stop();
	}

	public void ClearPS()
	{
		gasPs.Clear();
	}
}
