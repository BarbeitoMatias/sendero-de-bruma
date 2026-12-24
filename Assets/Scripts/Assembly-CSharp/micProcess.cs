using UnityEngine;
using UnityEngine.UI;

public class micProcess : MonoBehaviour
{
	public float db;

	public Slider soundSlider;

	private float silderValueFinal;

	private float silderValueRaw;

	public Image fill;

	public float rr;

	public bool shouted;

	private void Start()
	{
	}

	private void Update()
	{
		db = 20f * Mathf.Log10(Mathf.Abs(micInput.MicLoudness));
		if ((bool)fill && fill.gameObject.activeInHierarchy)
		{
			if (db < 1f && db > -20f)
			{
				fill.color = Color.red;
				shouted = true;
			}
			else if (db < -20f && db > -65f)
			{
				fill.color = Color.yellow;
				shouted = false;
			}
			else
			{
				fill.color = Color.white;
				shouted = false;
			}
		}
		silderValueRaw = db.Remap(-150f, -5f, 0f, 1f);
		silderValueFinal = Mathf.MoveTowards(silderValueFinal, silderValueRaw, rr * Time.deltaTime);
		soundSlider.value = silderValueFinal;
	}
}
