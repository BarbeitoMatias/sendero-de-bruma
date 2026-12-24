using System.Collections;
using UnityEngine;
using UnityEngine.SceneManagement;

public class IntroManager : MonoBehaviour
{
	public static IntroManager instance;

	public GameObject anyKeyText;

	public AudioSource ambAS;

	public IntroSubChain firstSubText;

	public TypewriterEffect titleText;

	public string nextScene;

	private void Start()
	{
		instance = this;
		anyKeyText.SetActive(value: false);
		Cursor.lockState = CursorLockMode.Locked;
		Cursor.visible = false;
		titleText.StartTyping();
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

	public void LoadGame()
	{
		if (nextScene == null)
		{
			SceneManager.LoadScene("First Scene");
		}
		else
		{
			SceneManager.LoadScene(nextScene);
		}
	}
}
