using System;
using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

namespace Yarn.Unity
{
	public static class Effects
	{
		public class CoroutineInterruptToken
		{
			private enum State
			{
				NotRunning = 0,
				Running = 1,
				Interrupted = 2
			}

			private State state;

			public bool CanInterrupt => state == State.Running;

			public bool WasInterrupted => state == State.Interrupted;

			public void Start()
			{
				state = State.Running;
			}

			public void Interrupt()
			{
				if (!CanInterrupt)
				{
					throw new InvalidOperationException(string.Format("Cannot stop {0}; state is {1} (and not {2}", "CoroutineInterruptToken", state, "Running"));
				}
				state = State.Interrupted;
			}

			public void Complete()
			{
				state = State.NotRunning;
			}
		}

		public static IEnumerator FadeAlpha(CanvasGroup canvasGroup, float from, float to, float fadeTime, CoroutineInterruptToken stopToken = null)
		{
			stopToken?.Start();
			canvasGroup.alpha = from;
			float timeElapsed = 0f;
			while (timeElapsed < fadeTime)
			{
				if (stopToken?.WasInterrupted ?? false)
				{
					yield break;
				}
				float t = timeElapsed / fadeTime;
				timeElapsed += Time.deltaTime;
				float alpha = Mathf.Lerp(from, to, t);
				canvasGroup.alpha = alpha;
				yield return null;
			}
			canvasGroup.alpha = to;
			if (to == 0f)
			{
				canvasGroup.interactable = false;
				canvasGroup.blocksRaycasts = false;
			}
			else
			{
				canvasGroup.interactable = true;
				canvasGroup.blocksRaycasts = true;
			}
			stopToken?.Complete();
		}

		public static IEnumerator Typewriter(TextMeshProUGUI text, float lettersPerSecond, Action onCharacterTyped, AudioSource dialogueSFX, CoroutineInterruptToken stopToken = null, TextMeshProUGUI dummyText = null, string currentText = null)
		{
			stopToken?.Start();
			text.maxVisibleCharacters = 0;
			yield return null;
			int characterCount = text.textInfo.characterCount;
			if (lettersPerSecond <= 0f || characterCount == 0)
			{
				text.maxVisibleCharacters = characterCount;
				stopToken?.Complete();
				yield break;
			}
			float secondsPerLetter = 1f / lettersPerSecond;
			float accumulator = Time.deltaTime;
			while (text.maxVisibleCharacters < characterCount)
			{
				if (stopToken?.WasInterrupted ?? false)
				{
					yield break;
				}
				while (accumulator >= secondsPerLetter)
				{
					text.maxVisibleCharacters++;
					onCharacterTyped?.Invoke();
					accumulator -= secondsPerLetter;
					dialogueSFX.pitch = UnityEngine.Random.Range(0.5f, 1f);
					dialogueSFX.Play();
					if (dummyText != null && text.maxVisibleCharacters < currentText.Length && currentText.Substring(text.maxVisibleCharacters) != "")
					{
						string text2 = currentText.Replace(currentText.Substring(text.maxVisibleCharacters), "");
						dummyText.text = "<font=dogicapixelbold SDF><mark=#00000090>" + text2 + "Z</mark>";
						float preferredHeight = dummyText.preferredHeight;
						text.GetComponent<LayoutElement>().preferredHeight = preferredHeight;
					}
				}
				accumulator += Time.deltaTime;
				yield return null;
			}
			text.maxVisibleCharacters = characterCount;
			stopToken?.Complete();
		}
	}
}
