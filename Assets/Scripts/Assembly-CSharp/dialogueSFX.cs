using System.Collections;
using UnityEngine;
using Yarn.Unity;

public class dialogueSFX : MonoBehaviour
{
	public AudioSource radioOutOfServiceAS;

	public AudioSource whatWereYouDoingAS;

	public AudioSource subtleTensionAS;

	public AudioSource scaryViolin;

	public AudioSource eerieStrings;

	public AudioSource lowAndDeep;

	private void Start()
	{
	}

	private void Update()
	{
	}

	[YarnCommand("RadioOutOfService")]
	public void RadioOutOfService()
	{
		StartCoroutine(_RadioOutOfService());
	}

	private IEnumerator _RadioOutOfService()
	{
		yield return new WaitForSeconds(0.75f);
		radioOutOfServiceAS.Play();
	}

	[YarnCommand("WhatWereYouDoing")]
	public void WhatWereYouDoing()
	{
		StartCoroutine(_WhatWereYouDoing());
	}

	private IEnumerator _WhatWereYouDoing()
	{
		yield return new WaitForSeconds(0.2f);
		whatWereYouDoingAS.Play();
	}

	[YarnCommand("SubtleTension")]
	public void SubtleTension()
	{
		StartCoroutine(_SubtleTension());
	}

	private IEnumerator _SubtleTension()
	{
		yield return new WaitForSeconds(0.05f);
		subtleTensionAS.Play();
	}

	[YarnCommand("ScaryViolin")]
	public void ScaryViolin()
	{
		StartCoroutine(_ScaryViolin());
	}

	private IEnumerator _ScaryViolin()
	{
		yield return new WaitForSeconds(0.5f);
		scaryViolin.Play();
	}

	[YarnCommand("EerieStrings")]
	public void EerieStrings()
	{
		StartCoroutine(_EerieStrings());
	}

	private IEnumerator _EerieStrings()
	{
		yield return new WaitForSeconds(1.5f);
		eerieStrings.Play();
	}

	[YarnCommand("LowAndDeep")]
	public void LowAndDeep()
	{
		StartCoroutine(_LowAndDeep());
	}

	private IEnumerator _LowAndDeep()
	{
		yield return new WaitForSeconds(0.1f);
		lowAndDeep.Play();
	}
}
