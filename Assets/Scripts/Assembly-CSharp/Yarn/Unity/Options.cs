using System;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace Yarn.Unity
{
	public class Options : Selectable, ISubmitHandler, IEventSystemHandler, IPointerClickHandler, IPointerEnterHandler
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
				text = text.Replace("*", "]");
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
