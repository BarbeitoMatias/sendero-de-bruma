using System.Collections;
using TMPro;
using UnityEngine;

public class SceneIntroText : MonoBehaviour
{
	private TMP_Text m_TextComponent;

	private bool hasTextChanged;

	private bool textDispBool;

	public float typingSpeed = 0.2f;

	public float textTime = 2f;

	public bool isTyping;

	private void Awake()
	{
		m_TextComponent = base.gameObject.GetComponent<TMP_Text>();
		m_TextComponent.enabled = false;
	}

	public void StartTyping(string text)
	{
		m_TextComponent.text = text;
		if (m_TextComponent != null)
		{
			m_TextComponent.enabled = true;
		}
		StartCoroutine(RevealCharacters(m_TextComponent));
		isTyping = true;
	}

	public void StartTyping(string text, float time)
	{
		m_TextComponent.text = text;
		if (m_TextComponent != null)
		{
			m_TextComponent.enabled = true;
		}
		StartCoroutine(RevealCharacters(m_TextComponent, time));
		isTyping = true;
	}

	public void StartTyping()
	{
		if (m_TextComponent != null)
		{
			m_TextComponent.enabled = true;
		}
		if (m_TextComponent != null)
		{
			StartCoroutine(RevealCharacters(m_TextComponent));
		}
		isTyping = true;
	}

	private void OnEnable()
	{
		TMPro_EventManager.TEXT_CHANGED_EVENT.Add(ON_TEXT_CHANGED);
	}

	private void OnDisable()
	{
		TMPro_EventManager.TEXT_CHANGED_EVENT.Remove(ON_TEXT_CHANGED);
	}

	private void ON_TEXT_CHANGED(Object obj)
	{
		hasTextChanged = true;
	}

	private IEnumerator RevealCharacters(TMP_Text textComponent)
	{
		textComponent.ForceMeshUpdate();
		TMP_TextInfo textInfo = textComponent.textInfo;
		int totalVisibleCharacters = textInfo.characterCount;
		int visibleCount = 0;
		while (true)
		{
			if (hasTextChanged)
			{
				totalVisibleCharacters = textInfo.characterCount;
				hasTextChanged = false;
			}
			if (visibleCount > totalVisibleCharacters)
			{
				yield return new WaitForSeconds(textTime);
				if (!textDispBool)
				{
					break;
				}
				textDispBool = true;
			}
			textComponent.maxVisibleCharacters = visibleCount;
			yield return new WaitForSeconds(typingSpeed);
			visibleCount++;
			yield return null;
		}
		m_TextComponent.enabled = false;
		isTyping = false;
	}

	private IEnumerator RevealCharacters(TMP_Text textComponent, float timer)
	{
		textComponent.ForceMeshUpdate();
		TMP_TextInfo textInfo = textComponent.textInfo;
		int totalVisibleCharacters = textInfo.characterCount;
		int visibleCount = 0;
		while (true)
		{
			if (hasTextChanged)
			{
				totalVisibleCharacters = textInfo.characterCount;
				hasTextChanged = false;
			}
			if (visibleCount > totalVisibleCharacters)
			{
				break;
			}
			textComponent.maxVisibleCharacters = visibleCount;
			yield return new WaitForSeconds(typingSpeed);
			visibleCount++;
			yield return null;
		}
		yield return new WaitForSeconds(textTime);
		if (!textDispBool)
		{
			m_TextComponent.enabled = false;
			isTyping = false;
		}
		textDispBool = true;
	}

	private IEnumerator RevealWords(TMP_Text textComponent)
	{
		textComponent.ForceMeshUpdate();
		int totalWordCount = textComponent.textInfo.wordCount;
		int totalVisibleCharacters = textComponent.textInfo.characterCount;
		int counter = 0;
		int visibleCount = 0;
		while (true)
		{
			int num = counter % (totalWordCount + 1);
			if (num == 0)
			{
				visibleCount = 0;
			}
			else if (num < totalWordCount)
			{
				visibleCount = textComponent.textInfo.wordInfo[num - 1].lastCharacterIndex + 1;
			}
			else if (num == totalWordCount)
			{
				visibleCount = totalVisibleCharacters;
			}
			textComponent.maxVisibleCharacters = visibleCount;
			if (visibleCount >= totalVisibleCharacters)
			{
				break;
			}
			counter++;
			yield return new WaitForSeconds(typingSpeed);
		}
		yield return new WaitForSeconds(1f);
	}
}
