using System;
using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.Events;
using UnityEngine.Serialization;

namespace Yarn.Unity
{
	public class View : DialogueViewBase
	{
		[SerializeField]
		internal CanvasGroup canvasGroup;

		[SerializeField]
		internal bool useFadeEffect = true;

		[SerializeField]
		[Min(0f)]
		internal float fadeInTime = 0.25f;

		[SerializeField]
		[Min(0f)]
		internal float fadeOutTime = 0.05f;

		[SerializeField]
		internal TextMeshProUGUI lineText;

		public TextMeshProUGUI dummyText;

		private string currentText;

		[SerializeField]
		[FormerlySerializedAs("showCharacterName")]
		internal bool showCharacterNameInLineView = true;

		[SerializeField]
		internal TextMeshProUGUI characterNameText;

		[SerializeField]
		internal bool useTypewriterEffect;

		[SerializeField]
		internal UnityEvent onCharacterTyped;

		[SerializeField]
		[Min(0f)]
		internal float typewriterEffectSpeed;

		[SerializeField]
		[Min(0f)]
		internal float holdTime = 1f;

		[SerializeField]
		internal bool autoAdvance;

		private LocalizedLine currentLine;

		private Effects.CoroutineInterruptToken currentStopToken = new Effects.CoroutineInterruptToken();

		public AudioSource dialogueSFX;

		private void Awake()
		{
			canvasGroup.alpha = 0f;
			canvasGroup.blocksRaycasts = false;
		}

		private void Reset()
		{
			canvasGroup = GetComponentInParent<CanvasGroup>();
		}

		public override void DismissLine(Action onDismissalComplete)
		{
			currentLine = null;
			StartCoroutine(DismissLineInternal(onDismissalComplete));
		}

		private IEnumerator DismissLineInternal(Action onDismissalComplete)
		{
			bool interactable = canvasGroup.interactable;
			canvasGroup.interactable = false;
			if (useFadeEffect)
			{
				yield return StartCoroutine(Effects.FadeAlpha(canvasGroup, 1f, 0f, fadeOutTime, currentStopToken));
				currentStopToken.Complete();
			}
			canvasGroup.alpha = 0f;
			canvasGroup.blocksRaycasts = false;
			canvasGroup.interactable = interactable;
			onDismissalComplete();
		}

		public override void InterruptLine(LocalizedLine dialogueLine, Action onInterruptLineFinished)
		{
			currentLine = dialogueLine;
			StopAllCoroutines();
			lineText.gameObject.SetActive(value: true);
			canvasGroup.gameObject.SetActive(value: true);
			int length;
			if (characterNameText == null)
			{
				if (showCharacterNameInLineView)
				{
					lineText.text = "<font=dogicapixelbold SDF><mark=#00000090>" + dialogueLine.TextWithoutCharacterName.Text + "</mark>";
					length = dialogueLine.Text.Text.Length;
				}
				else
				{
					lineText.text = "<font=dogicapixelbold SDF><mark=#00000090>" + dialogueLine.TextWithoutCharacterName.Text + "</mark>";
					length = dialogueLine.TextWithoutCharacterName.Text.Length;
				}
			}
			else
			{
				characterNameText.text = dialogueLine.CharacterName;
				lineText.text = "<font=dogicapixelbold SDF><mark=#00000090>" + dialogueLine.TextWithoutCharacterName.Text + "</mark>";
				length = dialogueLine.TextWithoutCharacterName.Text.Length;
			}
			lineText.text = "<font=dogicapixelbold SDF><mark=#00000090>" + dialogueLine.TextWithoutCharacterName.Text + "</mark>";
			lineText.maxVisibleCharacters = length;
			canvasGroup.alpha = 1f;
			canvasGroup.interactable = true;
			canvasGroup.blocksRaycasts = true;
			onInterruptLineFinished();
		}

		public override void RunLine(LocalizedLine dialogueLine, Action onDialogueLineFinished)
		{
			StopAllCoroutines();
			StartCoroutine(RunLineInternal(dialogueLine, onDialogueLineFinished));
		}

		private IEnumerator RunLineInternal(LocalizedLine dialogueLine, Action onDialogueLineFinished)
		{
			currentLine = dialogueLine;
			yield return StartCoroutine(PresentLine());
			currentStopToken.Complete();
			lineText.maxVisibleCharacters = int.MaxValue;
			canvasGroup.alpha = 1f;
			canvasGroup.blocksRaycasts = true;
			if (holdTime > 0f)
			{
				yield return new WaitForSeconds(holdTime);
			}
			_ = autoAdvance;
			IEnumerator PresentLine()
			{
				onDialogueLineFinished();
				lineText.gameObject.SetActive(value: true);
				canvasGroup.gameObject.SetActive(value: true);
				lineText.text = "<font=dogicapixelbold SDF><mark=#00000090>" + dialogueLine.TextWithoutCharacterName.Text + "</mark>";
				currentText = dialogueLine.TextWithoutCharacterName.Text;
				if (useTypewriterEffect)
				{
					lineText.maxVisibleCharacters = 0;
				}
				else
				{
					lineText.maxVisibleCharacters = int.MaxValue;
				}
				if (useFadeEffect)
				{
					yield return StartCoroutine(Effects.FadeAlpha(canvasGroup, 0f, 1f, fadeInTime, currentStopToken));
					if (currentStopToken.WasInterrupted)
					{
						yield break;
					}
				}
				if (useTypewriterEffect)
				{
					canvasGroup.alpha = 1f;
					canvasGroup.interactable = true;
					canvasGroup.blocksRaycasts = true;
					yield return StartCoroutine(Effects.Typewriter(lineText, typewriterEffectSpeed, delegate
					{
						onCharacterTyped.Invoke();
					}, dialogueSFX, currentStopToken, dummyText, currentText));
					_ = currentStopToken.WasInterrupted;
				}
			}
		}

		public override void UserRequestedViewAdvancement()
		{
			if (currentLine != null)
			{
				if (currentStopToken.CanInterrupt)
				{
					currentStopToken.Interrupt();
				}
				requestInterrupt?.Invoke();
			}
		}

		public void OnContinueClicked()
		{
			UserRequestedViewAdvancement();
		}
	}
}
