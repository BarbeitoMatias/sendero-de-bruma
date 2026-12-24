using System.Collections;
using DG.Tweening;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class GammaScreenUI : MonoBehaviour
{
	public RectTransform backButton;

	public RectTransform doneButton;

	public Image blackPanel;

	private void Start()
	{
		if (PlayerPrefs.GetInt("FromMainMenu", 0) == 0)
		{
			backButton.gameObject.SetActive(value: false);
			doneButton.gameObject.SetActive(value: true);
		}
		else
		{
			backButton.gameObject.SetActive(value: true);
			doneButton.gameObject.SetActive(value: false);
		}
		PlayerPrefs.SetInt("FromMainMenu", 0);
		StartCoroutine(FadeIn());
	}

	public IEnumerator FadeIn()
	{
		blackPanel.gameObject.SetActive(value: true);
		blackPanel.color = new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 1f);
		blackPanel.DOColor(new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 0f), 1.5f);
		yield return new WaitForSeconds(1.5f);
		blackPanel.gameObject.SetActive(value: false);
	}

	public void Back()
	{
		StartCoroutine(_Back());
	}

	public IEnumerator _Back()
	{
		blackPanel.gameObject.SetActive(value: true);
		blackPanel.color = new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 0f);
		blackPanel.DOColor(new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 1f), 1.5f);
		yield return new WaitForSeconds(1.5f);
		PlayerPrefs.SetInt("OpenOptions", 1);
		SceneManager.LoadScene("Main Menu");
	}

	public void Done()
	{
		StartCoroutine(_Done());
	}

	public IEnumerator _Done()
	{
		blackPanel.gameObject.SetActive(value: true);
		blackPanel.color = new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 0f);
		blackPanel.DOColor(new Color(blackPanel.color.r, blackPanel.color.g, blackPanel.color.b, 1f), 1.5f);
		yield return new WaitForSeconds(1.5f);
		SceneManager.LoadScene("Main Menu");
	}
}
