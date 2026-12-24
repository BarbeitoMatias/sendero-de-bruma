using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.Localization.Settings;

public class LocalizationManager : MonoBehaviour
{
	public TMP_Dropdown langDropdown;

	public GameObject creditsTxt;

	public TMP_Text creditsText;

	[Header("CREDITS")]
	[TextArea(3, 10)]
	public string german;

	[TextArea(3, 10)]
	public string portuguese;

	[TextArea(3, 10)]
	public string spanish;

	[TextArea(3, 10)]
	public string french;

	[TextArea(3, 10)]
	public string portugueseBR;

	[TextArea(3, 10)]
	public string chinese;

	[TextArea(3, 10)]
	public string japanese;

	[TextArea(3, 10)]
	public string russian;

	private void Start()
	{
		creditsTxt.SetActive(value: false);
	}

	private void Update()
	{
	}

	public void OnLanguageValueChange()
	{
		StartCoroutine(setLanguage(langDropdown.value));
	}

	private IEnumerator setLanguage(int i)
	{
		yield return LocalizationSettings.InitializationOperation;
		switch (i)
		{
		case 0:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[0];
			creditsTxt.SetActive(value: false);
			break;
		case 1:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[1];
			creditsTxt.SetActive(value: true);
			creditsText.text = french;
			break;
		case 2:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[2];
			creditsTxt.SetActive(value: true);
			creditsText.text = german;
			break;
		case 3:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[3];
			creditsTxt.SetActive(value: true);
			creditsText.text = portugueseBR;
			break;
		case 4:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[4];
			creditsTxt.SetActive(value: true);
			creditsText.text = portuguese;
			break;
		case 5:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[5];
			creditsTxt.SetActive(value: true);
			creditsText.text = spanish;
			break;
		case 6:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[6];
			creditsTxt.SetActive(value: false);
			break;
		case 7:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[7];
			creditsTxt.SetActive(value: false);
			break;
		case 8:
			LocalizationSettings.SelectedLocale = LocalizationSettings.AvailableLocales.Locales[8];
			creditsTxt.SetActive(value: true);
			creditsText.text = russian;
			break;
		}
	}
}
