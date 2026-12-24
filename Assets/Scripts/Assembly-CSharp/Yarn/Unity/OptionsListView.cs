using System;
using System.Collections;
using System.Collections.Generic;
using TMPro;
using UnityEngine;

namespace Yarn.Unity
{
	public class OptionsListView : DialogueViewBase
	{
		[SerializeField]
		private CanvasGroup canvasGroup;

		[SerializeField]
		private OptionView optionViewPrefab;

		[SerializeField]
		private TextMeshProUGUI lastLineText;

		[SerializeField]
		private float fadeTime = 0.1f;

		[SerializeField]
		private bool showUnavailableOptions;

		private List<OptionView> optionViews = new List<OptionView>();

		private Action<int> OnOptionSelected;

		private LocalizedLine lastSeenLine;

		public void Start()
		{
			canvasGroup.alpha = 0f;
			canvasGroup.interactable = false;
			canvasGroup.blocksRaycasts = false;
		}

		public void Reset()
		{
			canvasGroup = GetComponentInParent<CanvasGroup>();
		}

		public override void RunLine(LocalizedLine dialogueLine, Action onDialogueLineFinished)
		{
			lastSeenLine = dialogueLine;
			onDialogueLineFinished();
		}

		public override void RunOptions(DialogueOption[] dialogueOptions, Action<int> onOptionSelected)
		{
			foreach (OptionView optionView3 in optionViews)
			{
				optionView3.gameObject.SetActive(value: false);
			}
			while (dialogueOptions.Length > optionViews.Count)
			{
				CreateNewOptionView().gameObject.SetActive(value: false);
			}
			int num = 0;
			for (int i = 0; i < dialogueOptions.Length; i++)
			{
				OptionView optionView = optionViews[i];
				DialogueOption dialogueOption = dialogueOptions[i];
				if (dialogueOption.IsAvailable || showUnavailableOptions)
				{
					optionView.gameObject.SetActive(value: true);
					optionView.Option = dialogueOption;
					if (num == 0)
					{
						optionView.Select();
					}
					num++;
				}
			}
			if (lastLineText != null)
			{
				if (lastSeenLine != null)
				{
					lastLineText.gameObject.SetActive(value: true);
					lastLineText.text = lastSeenLine.Text.Text;
				}
				else
				{
					lastLineText.gameObject.SetActive(value: false);
				}
			}
			OnOptionSelected = onOptionSelected;
			StartCoroutine(Effects.FadeAlpha(canvasGroup, 0f, 1f, fadeTime));
			OptionView CreateNewOptionView()
			{
				OptionView optionView2 = UnityEngine.Object.Instantiate(optionViewPrefab);
				optionView2.transform.SetParent(base.transform, worldPositionStays: false);
				optionView2.transform.SetAsLastSibling();
				optionView2.OnOptionSelected = OptionViewWasSelected;
				optionViews.Add(optionView2);
				return optionView2;
			}
			void OptionViewWasSelected(DialogueOption option)
			{
				StartCoroutine(OptionViewWasSelectedInternal(option));
			}
			IEnumerator OptionViewWasSelectedInternal(DialogueOption selectedOption)
			{
				yield return StartCoroutine(Effects.FadeAlpha(canvasGroup, 1f, 0f, fadeTime));
				OnOptionSelected(selectedOption.DialogueOptionID);
			}
		}
	}
}
