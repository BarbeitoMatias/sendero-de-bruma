using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSwipe")]
	[AddComponentMenu("Lean/GUI/Lean Swipe")]
	public class LeanSwipe : MonoBehaviour, IBeginDragHandler, IEventSystemHandler, IDragHandler, IEndDragHandler
	{
		[SerializeField]
		private float minimumDistance = 100f;

		[SerializeField]
		private float maximumTime = 0.125f;

		[SerializeField]
		private bool checkAngle;

		[SerializeField]
		private float desiredAngle;

		[Range(0f, 360f)]
		[SerializeField]
		private float maximumRange = 90f;

		[SerializeField]
		private LeanPlayer swipeTransitions;

		[SerializeField]
		private UnityEvent onSwipe;

		[NonSerialized]
		protected bool dragging;

		[NonSerialized]
		protected float dragTime;

		[NonSerialized]
		protected Vector2 dragDelta;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		[NonSerialized]
		private bool cachedRectTransformSet;

		public float MinimumDistance
		{
			get
			{
				return minimumDistance;
			}
			set
			{
				minimumDistance = value;
			}
		}

		public float MaximumTime
		{
			get
			{
				return maximumTime;
			}
			set
			{
				maximumTime = value;
			}
		}

		public bool CheckAngle
		{
			get
			{
				return checkAngle;
			}
			set
			{
				checkAngle = value;
			}
		}

		public float DesiredAngle
		{
			get
			{
				return desiredAngle;
			}
			set
			{
				desiredAngle = value;
			}
		}

		public float MaximumRange
		{
			get
			{
				return maximumRange;
			}
			set
			{
				maximumRange = value;
			}
		}

		public LeanPlayer SwipeTransitions
		{
			get
			{
				if (swipeTransitions == null)
				{
					swipeTransitions = new LeanPlayer();
				}
				return swipeTransitions;
			}
		}

		public UnityEvent OnSwipe
		{
			get
			{
				if (onSwipe == null)
				{
					onSwipe = new UnityEvent();
				}
				return onSwipe;
			}
		}

		public RectTransform CachedRectTransform
		{
			get
			{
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
			Vector2 localPoint = default(Vector2);
			if (RectTransformUtility.ScreenPointToLocalPointInRectangle(CachedRectTransform, eventData.position, eventData.pressEventCamera, out localPoint))
			{
				dragging = true;
				dragTime = 0f;
				dragDelta = Vector2.zero;
			}
		}

		public virtual void OnDrag(PointerEventData eventData)
		{
			if (dragging)
			{
				dragDelta += eventData.delta;
			}
		}

		public void OnEndDrag(PointerEventData eventData)
		{
			dragging = false;
		}

		protected virtual void Update()
		{
			if (!dragging)
			{
				return;
			}
			dragTime += Time.deltaTime;
			if (!(dragTime <= maximumTime) || !(dragDelta.magnitude >= minimumDistance))
			{
				return;
			}
			if (checkAngle)
			{
				float num = Mathf.DeltaAngle(Mathf.Atan2(dragDelta.x, dragDelta.y) * 57.29578f, desiredAngle) * 2f;
				if (num <= 0f - maximumRange || num > maximumRange)
				{
					return;
				}
			}
			dragging = false;
			if (swipeTransitions != null)
			{
				swipeTransitions.Begin();
			}
			if (onSwipe != null)
			{
				onSwipe.Invoke();
			}
		}
	}
}
