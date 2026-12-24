using System.Collections;
using TMPro;
using UnityEngine;

public class IntroSubChain : MonoBehaviour
{
	private TextMeshProUGUI textComp;

	private bool textOpened;

	private bool holdingDown;

	public bool startSceneAfterThis;

	public bool clearTextsBefore;

	public GameObject[] storySubTexts;

	[SerializeField]
	private GameObject nextText;

	private bool nexted;

	public float autoNextTime = 60f;

	public bool canSkip = true;

	private void Start()
	{
		textComp = base.gameObject.GetComponent<TextMeshProUGUI>();
		storySubTexts = GameObject.FindGameObjectsWithTag("IntroSubTexts");
		textComp.enabled = false;
	}

	private void Update()
	{
		if (textOpened)
		{
			if (Input.anyKey)
			{
				holdingDown = true;
			}
			if (canSkip && !Input.anyKey && holdingDown)
			{
				NextText();
				holdingDown = false;
			}
		}
	}

	public void ShowText()
	{
		if (clearTextsBefore)
		{
			GameObject[] array = storySubTexts;
			for (int i = 0; i < array.Length; i++)
			{
				array[i].GetComponent<TextMeshProUGUI>().enabled = false;
			}
		}
		textComp.enabled = true;
		textOpened = true;
		StartCoroutine(autoNext());
	}

	private IEnumerator autoNext()
	{
		yield return new WaitForSeconds(autoNextTime);
		if (!nexted)
		{
			NextText();
		}
	}

	private void NextText()
	{
		if ((bool)nextText)
		{
			nextText.GetComponent<IntroSubChain>().ShowText();
		}
		else
		{
			GameObject[] array = storySubTexts;
			for (int i = 0; i < array.Length; i++)
			{
				array[i].GetComponent<TextMeshProUGUI>().enabled = false;
			}
			IntroManager.instance.LoadGame();
		}
		base.gameObject.GetComponent<IntroSubChain>().enabled = false;
		nexted = true;
	}
}
