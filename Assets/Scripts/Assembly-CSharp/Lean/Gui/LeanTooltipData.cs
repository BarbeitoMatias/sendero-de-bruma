using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanTooltipData")]
	[AddComponentMenu("Lean/GUI/Lean Tooltip Data")]
	public class LeanTooltipData : MonoBehaviour, IPointerEnterHandler, IEventSystemHandler, IPointerExitHandler, IPointerDownHandler, IPointerUpHandler
	{
		[SerializeField]
		private Selectable selectable;

		[Multiline]
		[SerializeField]
		private string text;

		public Selectable Selectable
		{
			get
			{
				return selectable;
			}
			set
			{
				selectable = value;
			}
		}

		public string Text
		{
			get
			{
				return text;
			}
			set
			{
				text = value;
			}
		}

		protected virtual void Update()
		{
			if (LeanTooltip.HoverData == this && selectable != null)
			{
				LeanTooltip.HoverShow = selectable.enabled && selectable.interactable;
			}
		}

		public void OnPointerEnter(PointerEventData eventData)
		{
			LeanTooltip.HoverPointer = eventData;
			LeanTooltip.HoverData = this;
			LeanTooltip.HoverShow = true;
		}

		public void OnPointerExit(PointerEventData eventData)
		{
			if (LeanTooltip.HoverData == this)
			{
				LeanTooltip.HoverPointer = null;
				LeanTooltip.HoverData = null;
				LeanTooltip.HoverShow = false;
			}
		}

		public void OnPointerDown(PointerEventData eventData)
		{
			LeanTooltip.PressPointer = eventData;
			LeanTooltip.PressData = this;
			LeanTooltip.PressShow = true;
		}

		public void OnPointerUp(PointerEventData eventData)
		{
			if (LeanTooltip.PressData == this)
			{
				LeanTooltip.PressPointer = null;
				LeanTooltip.PressData = null;
				LeanTooltip.PressShow = false;
			}
		}
	}
}
