using System.Collections;
using UnityEngine;
using UnityEngine.UI;

public class ConsumeSlider : MonoBehaviour
{
	public GameObject sliderParent;

	public Slider slider;

	public bool opened;

	public void Slider(float duration)
	{
		StartCoroutine(_SetValue(duration));
	}

	public IEnumerator _SetValue(float duration)
	{
		opened = true;
		sliderParent.gameObject.SetActive(value: true);
		slider.value = 0f;
		float timer = 0f;
		while (timer < duration)
		{
			timer += Time.deltaTime;
			slider.value = timer / duration;
			yield return null;
		}
		slider.value = 1f;
		opened = false;
		if (!opened)
		{
			sliderParent.gameObject.SetActive(value: false);
		}
	}
}
