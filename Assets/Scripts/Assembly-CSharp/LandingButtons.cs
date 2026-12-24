using UnityEngine;

public class LandingButtons : MonoBehaviour
{
	public LandingSpotController _landingSpotController;

	public FlockController _flockController;

	public float hSliderValue = 100f;

	private string label = "";

	private float count;

	public int FPScount;

	public int samples = 100;

	public float totalTime;

	private GUIStyle style;

	private void Start()
	{
		style = new GUIStyle();
		style.fontSize = 20;
		style.normal.textColor = Color.black;
	}

	public void Update()
	{
		FPScount--;
		totalTime += Time.deltaTime;
		if (FPScount <= 0)
		{
			float num = (float)samples / totalTime;
			label = ((int)num).ToString() ?? "";
			totalTime = 0f;
			FPScount = samples;
		}
	}

	public void OnGUI()
	{
		if (!(_flockController == null))
		{
			GUI.Label(new Rect(5f, 0f, 100f, 25f), label, style);
			GUI.Label(new Rect(20f, 20f, 125f, 18f), "Landing Spots: " + _landingSpotController.transform.childCount);
			if (GUI.Button(new Rect(20f, 40f, 125f, 18f), "Scare All"))
			{
				_landingSpotController.ScareAll();
			}
			if (GUI.Button(new Rect(20f, 60f, 125f, 18f), "Land In Reach"))
			{
				_landingSpotController.LandAll();
			}
			if (GUI.Button(new Rect(20f, 80f, 125f, 18f), "Land Instant"))
			{
				StartCoroutine(_landingSpotController.InstantLand(0.01f));
			}
			if (GUI.Button(new Rect(20f, 100f, 125f, 18f), "Destroy"))
			{
				_flockController.destroyBirds();
			}
			GUI.Label(new Rect(20f, 120f, 125f, 18f), "Bird Amount: " + _flockController._childAmount);
			_flockController._childAmount = (int)GUI.HorizontalSlider(new Rect(20f, 140f, 125f, 18f), _flockController._childAmount, 0f, 2000f);
		}
	}
}
