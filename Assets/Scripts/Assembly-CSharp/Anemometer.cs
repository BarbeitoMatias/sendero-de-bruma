using System.Collections;
using DG.Tweening;
using TMPro;
using UnityEngine;

public class Anemometer : MonoBehaviour
{
	public float knotValue = 23f;

	public TMP_Text knotText;

	public Transform spinner;

	public bool isRotating;

	public float speed = 5f;

	public float speedController;

	public bool isStopped = true;

	public bool glowOn;

	public Material glowMaterial;

	public Transform button;

	private float yOff = -0.634f;

	private float yOn = -0.48f;

	public bool inTransition;

	public AudioSource buttonAS;

	private bool timerRunning;

	private float timer;

	private int windvalue;

	private int knotFromValue;

	private int knotToValue;

	private int speedControllerFromValue;

	private int speedControllerToValue;

	public void Start()
	{
		knotText.text = 0.ToString();
	}

	public void Update()
	{
		if (isRotating)
		{
			spinner.localEulerAngles = new Vector3(spinner.localEulerAngles.x, spinner.localEulerAngles.y - Time.deltaTime * speed * speedController, spinner.localEulerAngles.z);
		}
		if (GameManager.instance.itemPickUp.inHandAnemometer && Input.GetMouseButtonDown(1) && !inTransition)
		{
			inTransition = true;
			buttonAS.Play();
			if (glowOn)
			{
				button.DOLocalMoveY(yOff, 0.1f).onComplete = GlowOff;
			}
			else
			{
				button.DOLocalMoveY(yOn, 0.1f).onComplete = GlowOn;
			}
			glowOn = !glowOn;
		}
		if (timerRunning)
		{
			if (timer < 2f)
			{
				timer += Time.deltaTime;
				speedController = Mathf.Lerp(speedControllerFromValue, speedControllerToValue, timer / 2f);
				knotText.text = Mathf.RoundToInt(Mathf.Lerp(knotFromValue, knotToValue, timer / 2f)).ToString();
			}
			else
			{
				timerRunning = false;
			}
		}
	}

	public IEnumerator StartMoving()
	{
		isRotating = true;
		windvalue = GameManager.instance.watchTowerManager.seq1Wind;
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			windvalue = GameManager.instance.watchTowerManager.seq1Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq2)
		{
			windvalue = GameManager.instance.watchTowerManager.seq2Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq3)
		{
			windvalue = GameManager.instance.watchTowerManager.seq3Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
		{
			windvalue = GameManager.instance.watchTowerManager.seq4Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq5)
		{
			windvalue = GameManager.instance.watchTowerManager.seq5Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
		{
			windvalue = GameManager.instance.watchTowerManager.seq6Wind;
		}
		timer = 0f;
		knotFromValue = 0;
		knotToValue = windvalue;
		speedControllerFromValue = 0;
		speedControllerToValue = 1;
		timerRunning = true;
		MonoBehaviour.print("stopped");
		isStopped = false;
		yield return null;
	}

	public IEnumerator StopMoving()
	{
		windvalue = GameManager.instance.watchTowerManager.seq1Wind;
		if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq1)
		{
			windvalue = GameManager.instance.watchTowerManager.seq1Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq2)
		{
			windvalue = GameManager.instance.watchTowerManager.seq2Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq3)
		{
			windvalue = GameManager.instance.watchTowerManager.seq3Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq4)
		{
			windvalue = GameManager.instance.watchTowerManager.seq4Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq5)
		{
			windvalue = GameManager.instance.watchTowerManager.seq5Wind;
		}
		else if (GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq6)
		{
			windvalue = GameManager.instance.watchTowerManager.seq6Wind;
		}
		knotFromValue = windvalue;
		knotToValue = 0;
		speedControllerFromValue = 1;
		speedControllerToValue = 0;
		timer = 0f;
		timerRunning = true;
		isStopped = true;
		yield return new WaitForSeconds(2f);
		if (GameManager.instance.watchTowerManager.state == WatchTowerManager.State.Inside)
		{
			isRotating = false;
		}
	}

	public void StopCoroutines()
	{
		StopAllCoroutines();
	}

	public void GlowOff()
	{
		glowMaterial.DisableKeyword("_EMISSION");
		inTransition = false;
	}

	public void GlowOffInstant()
	{
		glowMaterial.DisableKeyword("_EMISSION");
		inTransition = false;
		button.DOLocalMoveY(yOff, 0.1f);
		glowOn = false;
	}

	public void GlowOn()
	{
		glowMaterial.EnableKeyword("_EMISSION");
		inTransition = false;
	}
}
