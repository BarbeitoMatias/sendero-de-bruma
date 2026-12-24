using System.Collections;
using UnityEngine;

public class IntroManagerWatchtower : MonoBehaviour
{
	public GameObject anyKeyText;

	public IntroSubChainWatchtower firstSubText;

	public TypewriterEffectWatchtower titleText;

	public bool isDone;

	private void Start()
	{
		anyKeyText.SetActive(value: false);
	}

	public void StartTyping()
	{
		if (titleText != null)
		{
			titleText.StartTyping();
		}
		else
		{
			IntroTextEnded();
		}
	}

	public void IntroTextEnded()
	{
		StartCoroutine(subWait(1f));
		Cursor.lockState = CursorLockMode.Confined;
		Cursor.visible = true;
	}

	private IEnumerator subWait(float waitTime)
	{
		yield return new WaitForSeconds(waitTime);
		firstSubText.ShowText();
		if ((bool)anyKeyText)
		{
			anyKeyText.SetActive(value: true);
		}
	}
}
