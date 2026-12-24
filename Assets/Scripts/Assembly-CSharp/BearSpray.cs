using DG.Tweening;
using UnityEngine;

public class BearSpray : MonoBehaviour
{
	public AudioSource sprayAS;

	public ParticleSystem sprayPS;

	private float yAtStart;

	public bool spraying;

	public bool canThrow = true;

	public Sequence mySequence;

	public GameObject safteyClip;

	private void Start()
	{
		mySequence = DOTween.Sequence();
	}

	private void Update()
	{
		if (GameManager.instance.itemPickUp.inHandSpray && !GameManager.instance.isConversing && !GameManager.instance.isPaused && !GameManager.instance.uIManager.interactableObjectUI.dot.enabled && !spraying && Input.GetMouseButtonDown(0))
		{
			yAtStart = base.transform.localPosition.y;
			StartSpray();
		}
		if (sprayPS.isPlaying && !Input.GetMouseButton(0))
		{
			StopSpray();
		}
		if (!GameManager.instance.itemPickUp.inHandSpray && spraying)
		{
			StopSpray();
			if (safteyClip != null)
			{
				safteyClip.SetActive(value: true);
			}
		}
	}

	private void StartSpray()
	{
		spraying = true;
		if (safteyClip != null)
		{
			safteyClip.SetActive(value: false);
		}
		sprayPS.Play();
		sprayAS.Play();
	}

	private void StopSpray()
	{
		sprayPS.Stop();
		sprayAS.Stop();
		canThrow = true;
		spraying = false;
		if (safteyClip != null)
		{
			safteyClip.SetActive(value: true);
		}
	}
}
