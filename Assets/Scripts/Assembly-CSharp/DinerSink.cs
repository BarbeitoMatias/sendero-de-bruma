using System.Collections;
using UnityEngine;

public class DinerSink : MonoBehaviour
{
	private float distance;

	private Ray ray;

	private AudioSource AS;

	public bool thisIsBlower;

	private void Start()
	{
		AS = GetComponent<AudioSource>();
	}

	private void Update()
	{
		ray = Camera.main.ScreenPointToRay(Input.mousePosition);
		if (Physics.Raycast(ray, out var hitInfo) && hitInfo.collider.gameObject == base.gameObject && Input.GetButtonDown("Fire1") && !GameManager.instance.uIManager.inTransition)
		{
			if (!thisIsBlower)
			{
				float t = 6f;
				StartCoroutine(GameManager.instance.uIManager.FadeForTime(t));
				StartCoroutine(WaitForWash());
				StartCoroutine(EnablePlayerAfterTime(t));
			}
			else
			{
				float t2 = 5f;
				StartCoroutine(GameManager.instance.uIManager.FadeForTime(t2));
				StartCoroutine(EnablePlayerAfterTime(t2));
				AS.Play();
			}
		}
	}

	private IEnumerator EnablePlayerAfterTime(float t)
	{
		GameManager.instance.playerFP.GetComponent<FirstPersonController>().enabled = false;
		yield return new WaitForSeconds(t);
		GameManager.instance.playerFP.GetComponent<FirstPersonController>().enabled = true;
	}

	private IEnumerator WaitForWash()
	{
		yield return new WaitForSeconds(1f);
		AS.Play();
	}
}
