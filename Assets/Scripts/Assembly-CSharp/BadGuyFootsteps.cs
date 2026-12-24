using System.Collections;
using UnityEngine;

public class BadGuyFootsteps : MonoBehaviour
{
	private AudioSource audioSource;

	public AudioClip[] grassFootsteps;

	public bool playingFootsteps;

	private void Start()
	{
		audioSource = GetComponent<AudioSource>();
	}

	public void StartFootsteps()
	{
		if (!playingFootsteps)
		{
			StartCoroutine(_Footsteps());
			playingFootsteps = true;
		}
	}

	public IEnumerator _Footsteps()
	{
		float seconds = Random.Range(0.5f, 1.5f);
		yield return new WaitForSeconds(seconds);
		int num = Random.Range(0, grassFootsteps.Length - 1);
		audioSource.clip = grassFootsteps[num];
		audioSource.Play();
		StartCoroutine(_Footsteps());
	}

	public void StopFootsteps()
	{
		StopAllCoroutines();
		playingFootsteps = false;
	}
}
