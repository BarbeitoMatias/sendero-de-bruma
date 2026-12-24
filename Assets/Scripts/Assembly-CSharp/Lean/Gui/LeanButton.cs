using System;
using System.Collections.Generic;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;
using UnityEngine.UI;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanButton")]
	[AddComponentMenu("Lean/GUI/Lean Button")]
	public class LeanButton : LeanSelectable, IPointerDownHandler, IEventSystemHandler, IBeginDragHandler, IDragHandler, IEndDragHandler, ISubmitHandler
	{
		[SerializeField]
		private bool multiDown;

		[SerializeField]
		private float dragThreshold = 10f;

		[SerializeField]
		private LeanPlayer normalTransitions;

		[SerializeField]
		private LeanPlayer downTransitions;

		[SerializeField]
		private LeanPlayer clickTransitions;

		[SerializeField]
		private UnityEvent onDown;

		[SerializeField]
		private UnityEvent onClick;

		[NonSerialized]
		private Vector2 totalDelta;

		private List<int> downPointers = new List<int>();

		[NonSerialized]
		private ScrollRect parentScrollRect;

		public bool MultiDown
		{
			get
			{
				return multiDown;
			}
			set
			{
				multiDown = value;
			}
		}

		public float DragThreshold
		{
			get
			{
				return dragThreshold;
			}
			set
			{
				dragThreshold = value;
			}
		}

		public LeanPlayer NormalTransitions
		{
			get
			{
				if (normalTransitions == null)
				{
					normalTransitions = new LeanPlayer();
				}
				return normalTransitions;
			}
		}

		public LeanPlayer DownTransitions
		{
			get
			{
				if (downTransitions == null)
				{
					downTransitions = new LeanPlayer();
				}
				return downTransitions;
			}
		}

		public LeanPlayer ClickTransitions
		{
			get
			{
				if (clickTransitions == null)
				{
					clickTransitions = new LeanPlayer();
				}
				return clickTransitions;
			}
		}

		public UnityEvent OnDown
		{
			get
			{
				if (onDown == null)
				{
					onDown = new UnityEvent();
				}
				return onDown;
			}
		}

		public UnityEvent OnClick
		{
			get
			{
				if (onClick == null)
				{
					onClick = new UnityEvent();
				}
				return onClick;
			}
		}

		public override void OnPointerDown(PointerEventData eventData)
		{
			base.OnPointerDown(eventData);
			if (!IsInteractable() || eventData.button != PointerEventData.InputButton.Left)
			{
				return;
			}
			totalDelta = Vector2.zero;
			downPointers.Add(eventData.pointerId);
			if (multiDown || downPointers.Count == 1)
			{
				if (downTransitions != null)
				{
					downTransitions.Begin();
				}
				if (onDown != null)
				{
					onDown.Invoke();
				}
			}
		}

		public override void OnPointerUp(PointerEventData eventData)
		{
			base.OnPointerUp(eventData);
			if (downPointers.Remove(eventData.pointerId))
			{
				TryNormal();
				DoClick();
			}
		}

		public void OnBeginDrag(PointerEventData eventData)
		{
			parentScrollRect = GetComponentInParent<ScrollRect>();
			if (parentScrollRect != null)
			{
				parentScrollRect.OnBeginDrag(eventData);
			}
		}

		public void OnDrag(PointerEventData eventData)
		{
			if (downPointers.Contains(eventData.pointerId))
			{
				totalDelta += eventData.delta;
				if (dragThreshold > 0f && totalDelta.magnitude > dragThreshold)
				{
					downPointers.Remove(eventData.pointerId);
					TryNormal();
				}
			}
			if (parentScrollRect != null)
			{
				parentScrollRect.OnDrag(eventData);
			}
		}

		public void OnEndDrag(PointerEventData eventData)
		{
			if (parentScrollRect != null)
			{
				parentScrollRect.OnEndDrag(eventData);
			}
		}

		public void OnSubmit(BaseEventData eventData)
		{
			if (base.enabled)
			{
				DoClick();
			}
		}

		public override void OnPointerExit(PointerEventData eventData)
		{
			base.OnPointerExit(eventData);
			if (dragThreshold == 0f)
			{
				downPointers.Remove(eventData.pointerId);
				TryNormal();
			}
		}

		private void TryNormal()
		{
			if (downPointers.Count == 0 && normalTransitions != null)
			{
				normalTransitions.Begin();
			}
		}

		private void DoClick()
		{
			if (clickTransitions != null)
			{
				clickTransitions.Begin();
			}
			if (onClick != null)
			{
				onClick.Invoke();
			}
		}
	}
}
