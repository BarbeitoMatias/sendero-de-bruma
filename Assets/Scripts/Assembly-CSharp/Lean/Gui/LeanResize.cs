using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;
using UnityEngine.UI;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanResize")]
	[AddComponentMenu("Lean/GUI/Lean Resize")]
	public class LeanResize : LeanSelectable, IBeginDragHandler, IEventSystemHandler, IDragHandler, IEndDragHandler
	{
		[SerializeField]
		private RectTransform target;

		[SerializeField]
		private bool horizontal = true;

		[SerializeField]
		private float horizontalScale = 1f;

		[SerializeField]
		private bool horizontalClamp;

		[SerializeField]
		private float horizontalMin = 50f;

		[SerializeField]
		private float horizontalMax = 500f;

		[SerializeField]
		private bool vertical = true;

		[SerializeField]
		private float verticalScale = 1f;

		[SerializeField]
		private bool verticalClamp;

		[SerializeField]
		private float verticalMin = 50f;

		[SerializeField]
		private float verticalMax = 500f;

		[SerializeField]
		private LeanPlayer beginTransitions;

		[SerializeField]
		private LeanPlayer endTransitions;

		[SerializeField]
		private UnityEvent onBegin;

		[SerializeField]
		private UnityEvent onEnd;

		[NonSerialized]
		private bool dragging;

		[NonSerialized]
		private Vector2 startSize;

		[NonSerialized]
		private Vector2 startOffset;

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

		public float HorizontalScale
		{
			get
			{
				return horizontalScale;
			}
			set
			{
				horizontalScale = value;
			}
		}

		public bool HorizontalClamp
		{
			get
			{
				return horizontalClamp;
			}
			set
			{
				horizontalClamp = value;
			}
		}

		public float HorizontalMin
		{
			get
			{
				return horizontalMin;
			}
			set
			{
				horizontalMin = value;
			}
		}

		public float HorizontalMax
		{
			get
			{
				return horizontalMax;
			}
			set
			{
				horizontalMax = value;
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

		public float VerticalScale
		{
			get
			{
				return verticalScale;
			}
			set
			{
				verticalScale = value;
			}
		}

		public bool VerticalClamp
		{
			get
			{
				return verticalClamp;
			}
			set
			{
				verticalClamp = value;
			}
		}

		public float VerticalMin
		{
			get
			{
				return verticalMin;
			}
			set
			{
				verticalMin = value;
			}
		}

		public float VerticalMax
		{
			get
			{
				return verticalMax;
			}
			set
			{
				verticalMax = value;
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
			RectTransform targetTransform = TargetTransform;
			Vector2 localPoint = default(Vector2);
			if (RectTransformUtility.ScreenPointToLocalPointInRectangle(targetTransform, eventData.position, eventData.pressEventCamera, out localPoint))
			{
				dragging = true;
				startSize = targetTransform.sizeDelta;
				startOffset = localPoint - targetTransform.anchoredPosition;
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

		public void OnDrag(PointerEventData eventData)
		{
			if (!dragging || !MayDrag(eventData))
			{
				return;
			}
			Vector2 localPoint = default(Vector2);
			RectTransform targetTransform = TargetTransform;
			if (!RectTransformUtility.ScreenPointToLocalPointInRectangle(targetTransform, eventData.position, eventData.pressEventCamera, out localPoint))
			{
				return;
			}
			Vector2 vector = localPoint - targetTransform.anchoredPosition - startOffset;
			Vector2 sizeDelta = targetTransform.sizeDelta;
			if (horizontal)
			{
				sizeDelta.x = startSize.x + vector.x * horizontalScale;
				if (horizontalClamp)
				{
					sizeDelta.x = Mathf.Clamp(sizeDelta.x, horizontalMin, horizontalMax);
				}
			}
			if (vertical)
			{
				sizeDelta.y = startSize.y + vector.y * verticalScale;
				if (verticalClamp)
				{
					sizeDelta.y = Mathf.Clamp(sizeDelta.y, verticalMin, verticalMax);
				}
			}
			targetTransform.sizeDelta = sizeDelta;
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
