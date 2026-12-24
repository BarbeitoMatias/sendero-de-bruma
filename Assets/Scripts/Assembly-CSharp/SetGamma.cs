using UnityEngine;
using UnityEngine.Rendering.PostProcessing;
using UnityEngine.UI;

public class SetGamma : MonoBehaviour
{
	public PostProcessVolume volume;

	private ColorGrading colorGrading;

	public Slider slider;

	public Text gammaValueText;

	public void Start()
	{
		volume.profile.TryGetSettings<ColorGrading>(out colorGrading);
		colorGrading.gamma.value = new Vector4(colorGrading.gamma.value.x, colorGrading.gamma.value.y, colorGrading.gamma.value.x, PlayerPrefs.GetFloat("GammaCorrection", 0f));
		slider.value = PlayerPrefs.GetFloat("slider", 1f);
		float value = slider.value;
		value *= 10f;
		value = (int)value;
		value /= 10f;
		gammaValueText.text = value.ToString();
	}

	public void SetValue()
	{
		float num;
		if (slider.value > 1f)
		{
			num = (slider.value - 1f) / 2f;
			colorGrading.gamma.value = new Vector4(colorGrading.gamma.value.x, colorGrading.gamma.value.y, colorGrading.gamma.value.x, num);
		}
		else if (slider.value < 1f)
		{
			num = (slider.value - 1f) / 2f;
			colorGrading.gamma.value = new Vector4(colorGrading.gamma.value.x, colorGrading.gamma.value.y, colorGrading.gamma.value.x, num);
		}
		else
		{
			num = 0f;
			colorGrading.gamma.value = new Vector4(colorGrading.gamma.value.x, colorGrading.gamma.value.y, colorGrading.gamma.value.x, num);
		}
		PlayerPrefs.SetFloat("GammaCorrection", num);
		PlayerPrefs.SetFloat("slider", slider.value);
		float value = slider.value;
		value *= 10f;
		value = (int)value;
		value /= 10f;
		gammaValueText.text = value.ToString();
	}
}
