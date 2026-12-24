using System.Collections;
using UnityEngine;

public static class FadeAudioSource
{
	public static IEnumerator StartFade(AudioSource audioSource, float duration, float targetVolume, float delay = 0f)
	{
		yield return new WaitForSeconds(delay);
		float currentTime = 0f;
		float start = audioSource.volume;
		while (currentTime < duration)
		{
			currentTime += Time.deltaTime;
			audioSource.volume = Mathf.Lerp(start, targetVolume, currentTime / duration);
			yield return null;
		}
	}

	public static IEnumerator FadeToZeroAndReset(AudioSource audioSource, float duration, float delay = 0f)
	{
		yield return new WaitForSeconds(delay);
		float currentTime = 0f;
		float start = audioSource.volume;
		float volumeAtStart = audioSource.volume;
		while (currentTime < duration)
		{
			currentTime += Time.deltaTime;
			audioSource.volume = Mathf.Lerp(start, 0f, currentTime / duration);
			yield return null;
		}
		audioSource.Stop();
		audioSource.volume = volumeAtStart;
	}
}
