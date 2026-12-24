using System.Collections;
using DG.Tweening;
using PathCreation;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class EndCreditsManager : MonoBehaviour
{
	public PathCreator pathCreator;

	public EndOfPathInstruction end;

	public GameObject RV;

	public float speed;

	private float dstTravelled;

	private bool triggered;

	public Image transitionImage;

	public GameObject[] creditPanels;

	public float holdTime;

	private bool first;

	private float iHoldTime;

	private int count;

	private void Start()
	{
		triggered = true;
		transitionImage.gameObject.SetActive(value: true);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f), 5f);
		count = 0;
		first = true;
		StartCoroutine(Roll());
		GameObject[] array = creditPanels;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SetActive(value: false);
		}
		iHoldTime = holdTime;
		Cursor.visible = false;
		Cursor.lockState = CursorLockMode.Locked;
		StartCoroutine(AchWait());
	}

	private IEnumerator AchWait()
	{
		yield return new WaitForSeconds(3f);
		GameObject gameObject = GameObject.FindGameObjectWithTag("SteamManager");
		if ((bool)gameObject)
		{
			gameObject.GetComponent<steamAch>().UnlockAchievement("SURVIVOR");
		}
	}

	private void Update()
	{
		if (triggered && RV.activeInHierarchy && pathCreator.isActiveAndEnabled)
		{
			dstTravelled += speed * Time.deltaTime;
			RV.transform.position = pathCreator.path.GetPointAtDistance(dstTravelled, end);
			RV.transform.rotation = pathCreator.path.GetRotationAtDistance(dstTravelled, end);
			if (dstTravelled >= pathCreator.path.length)
			{
				Object.Destroy(RV);
				triggered = false;
			}
		}
	}

	private IEnumerator Roll()
	{
		if (first)
		{
			yield return new WaitForSeconds(7.8f);
			first = false;
		}
		else
		{
			yield return new WaitForSeconds(holdTime);
		}
		holdTime = iHoldTime;
		GameObject[] array;
		if (count < creditPanels.Length)
		{
			array = creditPanels;
			for (int i = 0; i < array.Length; i++)
			{
				array[i].SetActive(value: false);
			}
			creditPanels[count++].SetActive(value: true);
			MonoBehaviour.print("rolling");
			StartCoroutine(Roll());
			yield break;
		}
		array = creditPanels;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SetActive(value: false);
		}
		yield return new WaitForSeconds(2f);
		transitionImage.color = new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 0f);
		transitionImage.DOColor(new Color(transitionImage.color.r, transitionImage.color.g, transitionImage.color.b, 1f), 1f);
		yield return new WaitForSeconds(2f);
		SceneManager.LoadScene("Main Menu");
	}
}
