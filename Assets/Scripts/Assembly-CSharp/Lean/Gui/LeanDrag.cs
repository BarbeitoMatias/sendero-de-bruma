using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;
using UnityEngine.UI;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanDrag")]
	[AddComponentMenu("Lean/GUI/Lean Drag")]
	public class LeanDrag : LeanSelectable, IBeginDragHandler, IEventSystemHandler, IDragHandler, IEndDragHandler
	{
		[SerializeField]
		private RectTransform target;

		[SerializeField]
		private bool horizontal = true;

		[SerializeField]
		private bool vertical = true;

		[SerializeField]
		private LeanPlayer beginTransitions;

		[SerializeField]
		private LeanPlayer endTransitions;

		[SerializeField]
		private UnityEvent onBegin;

		[SerializeField]
		private UnityEvent onEnd;

		[NonSerialized]
		protected bool dragging;

		[NonSerialized]
		private Vector2 startOffset;

		[NonSerialized]
		private Vector2 currentPosition;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		[NonSerialized]
		private bool cachedRectTransformSet;

		public RectTransform Target
		{
			get
			{
				return target;
			}
			set
			{
				target = value;
			}
		}

		public bool Horizontal
		{
			get
			{
				return horizontal;
			}
			set
			{
				horizontal = value;
			}
		}

		public bool Vertical
		{
			get
			{
				return vertical;
			}
			set
			{
				vertical = value;
			}
		}

		public LeanPlayer BeginTransitions
		{
			get
			{
				if (beginTransitions == null)
				{
					beginTransitions = new LeanPlayer();
				}
				return beginTransitions;
			}
		}

		public LeanPlayer EndTransitions
		{
			get
			{
				if (endTransitions == null)
				{
					endTransitions = new LeanPlayer();
				}
				return endTransitions;
			}
		}

		public UnityEvent OnBegin
		{
			get
			{
				if (onBegin == null)
				{
					onBegin = new UnityEvent();
				}
				return onBegin;
			}
		}

		public UnityEvent OnEnd
		{
			get
			{
				if (onEnd == null)
				{
					onEnd = new UnityEvent();
				}
				return onEnd;
			}
		}

		public bool Dragging => dragging;

		public RectTransform TargetTransform
		{
			get
			{
				if (target != null)
				{
					return target;
				}
				if (!cachedRectTransformSet)
				{
					cachedRectTransform = GetComponent<RectTransform>();
					cachedRectTransformSet = true;
				}
				return cachedRectTransform;
			}
		}

		public void OnBeginDrag(PointerEventData eventData)
		{
			if (!MayDrag(eventData))
			{
				return;
			}
			Vector2 localPoint = default(Vector2);
			RectTransform targetTransform = TargetTransform;
			if (RectTransformUtility.ScreenPointToLocalPointInRectangle(targetTransform, eventData.position, eventData.pressEventCamera, out localPoint))
			{
				dragging = true;
				currentPosition = targetTransform.anchoredPosition;
				if (beginTransitions != null)
				{
					beginTransitions.Begin();
				}
				if (onBegin != null)
				{
					onBegin.Invoke();
				}
			}
		}

		public virtual void OnDrag(PointerEventData eventData)
		{
			if (!dragging || !MayDrag(eventData))
			{
				return;
			}
			Vector2 localPoint = default(Vector2);
			RectTransform targetTransform = TargetTransform;
			if (!RectTransformUtility.ScreenPointToLocalPointInRectangle(targetTransform, eventData.position - eventData.delta, eventData.pressEventCamera, out localPoint))
			{
				return;
			}
			Vector2 localPoint2 = default(Vector2);
			if (RectTransformUtility.ScreenPointToLocalPointInRectangle(targetTransform, eventData.position, eventData.pressEventCamera, out localPoint2))
			{
				Vector2 anchoredPosition = targetTransform.anchoredPosition;
				currentPosition += (Vector2)(targetTransform.localRotation * (localPoint2 - localPoint));
				if (horizontal)
				{
					anchoredPosition.x = currentPosition.x;
				}
				if (vertical)
				{
					anchoredPosition.y = currentPosition.y;
				}
				targetTransform.anchoredPosition = anchoredPosition;
			}
		}

		public void OnEndDrag(PointerEventData eventData)
		{
			dragging = false;
			if (endTransitions != null)
			{
				endTransitions.Begin();
			}
			if (onEnd != null)
			{
				onEnd.Invoke();
			}
		}

		protected override void Start()
		{
			base.Start();
			base.transition = Transition.None;
			base.interactable = true;
		}

		protected override void OnEnable()
		{
			base.OnEnable();
			LeanGui.OnDraggingCheck = (LeanGui.DraggingDelegate)Delegate.Combine(LeanGui.OnDraggingCheck, new LeanGui.DraggingDelegate(DraggingCheck));
		}

		protected override void OnDisable()
		{
			base.OnDisable();
			LeanGui.OnDraggingCheck = (LeanGui.DraggingDelegate)Delegate.Remove(LeanGui.OnDraggingCheck, new LeanGui.DraggingDelegate(DraggingCheck));
		}

		private void DraggingCheck(ref bool check)
		{
			if (dragging)
			{
				check = true;
			}
		}

		private bool MayDrag(PointerEventData eventData)
		{
			if (IsActive())
			{
				return IsInteractable();
			}
			return false;
		}
	}
}
