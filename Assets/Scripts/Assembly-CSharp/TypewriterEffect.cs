using System.Collections;
using TMPro;
using UnityEngine;

public class TypewriterEffect : MonoBehaviour
{
	private TMP_Text m_TextComponent;

	private bool hasTextChanged;

	public bool finalText;

	private bool textDispBool;

	public float typingSpeed = 0.2f;

	public float textTime = 2f;

	public TypewriterEffect nextText;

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
	}

	public void StartTyping(string text, float time)
	{
		m_TextComponent.text = text;
		if (m_TextComponent != null)
		{
			m_TextComponent.enabled = true;
		}
		StartCoroutine(RevealCharacters(m_TextComponent, time));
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
		if ((bool)nextText)
		{
			yield return new WaitForSeconds(1f);
			m_TextComponent.enabled = false;
			nextText.StartTyping();
			yield break;
		}
		yield return new WaitForSeconds(textTime);
		if (finalText)
		{
			IntroManager.instance.IntroTextEnded();
		}
		m_TextComponent.enabled = false;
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
		if (!textDispBool)
		{
			if ((bool)nextText)
			{
				yield return new WaitForSeconds(1f);
				m_TextComponent.enabled = false;
				nextText.StartTyping();
			}
			else
			{
				yield return new WaitForSeconds(timer);
				if (finalText)
				{
					GameObject.FindGameObjectWithTag("GM").GetComponent<IntroManager>().IntroTextEnded();
				}
				m_TextComponent.enabled = false;
			}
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
