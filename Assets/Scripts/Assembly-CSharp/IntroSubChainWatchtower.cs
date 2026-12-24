using System.Collections;
using TMPro;
using UnityEngine;

public class IntroSubChainWatchtower : MonoBehaviour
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

	public IntroManagerWatchtower introParent;

	private void Start()
	{
		textComp = base.gameObject.GetComponent<TextMeshProUGUI>();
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
			nextText.GetComponent<IntroSubChainWatchtower>().ShowText();
		}
		else
		{
			GameObject[] array = storySubTexts;
			for (int i = 0; i < array.Length; i++)
			{
				array[i].GetComponent<TextMeshProUGUI>().enabled = false;
			}
			introParent.isDone = true;
		}
		base.gameObject.GetComponent<IntroSubChainWatchtower>().enabled = false;
		nexted = true;
	}
}
