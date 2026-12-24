using System.Collections;
using UnityEngine;
using UnityEngine.Audio;

public class FadeMixerGroup : MonoBehaviour
{
	public static IEnumerator StartFade(AudioMixer audioMixer, string exposedParam, float duration, float targetVolume)
	{
		float currentTime = 0f;
		audioMixer.GetFloat(exposedParam, out var currentVol);
		while (currentTime < duration)
		{
			currentTime += Time.deltaTime;
			float value = Mathf.Lerp(currentVol, targetVolume, currentTime / duration);
			audioMixer.SetFloat(exposedParam, value);
			yield return null;
		}
	}
}
