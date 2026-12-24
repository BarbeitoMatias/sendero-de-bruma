using System;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace Yarn.Unity
{
	public class OptionView : Selectable, ISubmitHandler, IEventSystemHandler, IPointerClickHandler, IPointerEnterHandler
	{
		[SerializeField]
		private TextMeshProUGUI text;

		[SerializeField]
		private bool showCharacterName;

		public Action<DialogueOption> OnOptionSelected;

		private DialogueOption _option;

		private bool hasSubmittedOptionSelection;

		public DialogueOption Option
		{
			get
			{
				return _option;
			}
			set
			{
				_option = value;
				hasSubmittedOptionSelection = false;
				string text = value.Line.Text.Text.Replace("^", "[");
				text = text.Replace("+", "]");
				if (text.Contains("Green"))
				{
					text = text.Replace("Green", "");
					this.text.color = new Color(0.2423f, 0.8962f, 0.3053f, 1f);
				}
				else if (text.Contains("Yellow"))
				{
					text = text.Replace("Yellow", "");
					this.text.color = new Color(0.9254902f, 0.8901961f, 0.3960784f, 1f);
				}
				this.text.text = text;
				base.interactable = value.IsAvailable;
			}
		}

		public void OnSubmit(BaseEventData eventData)
		{
			InvokeOptionSelected();
		}

		public void InvokeOptionSelected()
		{
			if (!hasSubmittedOptionSelection)
			{
				OnOptionSelected(Option);
				hasSubmittedOptionSelection = true;
			}
		}

		public void OnPointerClick(PointerEventData eventData)
		{
			InvokeOptionSelected();
		}

		public override void OnPointerEnter(PointerEventData eventData)
		{
			base.Select();
		}
	}
}
