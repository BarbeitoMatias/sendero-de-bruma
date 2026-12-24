using System;
using Lean.Common;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;
using UnityEngine.Serialization;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanJoystick")]
	[AddComponentMenu("Lean/GUI/Lean Joystick")]
	public class LeanJoystick : LeanSelectable, IPointerDownHandler, IEventSystemHandler, IPointerUpHandler
	{
		[Serializable]
		public class Vector2Event : UnityEvent<Vector2>
		{
		}

		public enum ShapeType
		{
			Box = 0,
			Circle = 1,
			CircleEdge = 2
		}

		[SerializeField]
		private ShapeType shape;

		[SerializeField]
		private Vector2 size = new Vector2(25f, 25f);

		[SerializeField]
		private float radius = 25f;

		[SerializeField]
		private RectTransform handle;

		[FormerlySerializedAs("Dampening")]
		[SerializeField]
		private float damping = 5f;

		[SerializeField]
		private bool snapWhileHeld = true;

		[SerializeField]
		private bool relativeToOrigin;

		[SerializeField]
		private RectTransform relativeRect;

		[SerializeField]
		private Vector2 scaledValue;

		[SerializeField]
		private LeanPlayer downTransitions;

		[SerializeField]
		private LeanPlayer upTransitions;

		[SerializeField]
		private UnityEvent onDown;

		[SerializeField]
		private Vector2Event onSet;

		[SerializeField]
		private UnityEvent onUp;

		[NonSerialized]
		private PointerEventData pointer;

		[NonSerialized]
		private Vector2 offset;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		[NonSerialized]
		private bool cachedRectTransformSet;

		public ShapeType Shape
		{
			get
			{
				return shape;
			}
			set
			{
				shape = value;
			}
		}

		public Vector2 Size
		{
			get
			{
				return size;
			}
			set
			{
				size = value;
			}
		}

		public float Radius
		{
			get
			{
				return radius;
			}
			set
			{
				radius = value;
			}
		}

		public RectTransform Handle
		{
			get
			{
				return handle;
			}
			set
			{
				handle = value;
			}
		}

		public float Damping
		{
			get
			{
				return damping;
			}
			set
			{
				damping = value;
			}
		}

		public bool SnapWhileHeld
		{
			get
			{
				return snapWhileHeld;
			}
			set
			{
				snapWhileHeld = value;
			}
		}

		public bool RelativeToOrigin
		{
			get
			{
				return relativeToOrigin;
			}
			set
			{
				relativeToOrigin = value;
			}
		}

		public RectTransform RelativeRect
		{
			get
			{
				return relativeRect;
			}
			set
			{
				relativeRect = value;
			}
		}

		public Vector2 ScaledValue => scaledValue;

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

		public LeanPlayer UpTransitions
		{
			get
			{
				if (upTransitions == null)
				{
					upTransitions = new LeanPlayer();
				}
				return upTransitions;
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

		public Vector2Event OnSet
		{
			get
			{
				if (onSet == null)
				{
					onSet = new Vector2Event();
				}
				return onSet;
			}
		}

		public UnityEvent OnUp
		{
			get
			{
				if (onUp == null)
				{
					onUp = new UnityEvent();
				}
				return onUp;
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

		protected virtual void Update()
		{
			Vector2 localPoint = Vector2.zero;
			if (pointer != null)
			{
				if (IsInteractable())
				{
					if (RectTransformUtility.ScreenPointToLocalPointInRectangle(CachedRectTransform, pointer.position, pointer.pressEventCamera, out localPoint))
					{
						localPoint -= offset;
						if (shape == ShapeType.Box)
						{
							localPoint.x = Mathf.Clamp(localPoint.x, 0f - size.x, size.x);
							localPoint.y = Mathf.Clamp(localPoint.y, 0f - size.y, size.y);
						}
						else if (shape == ShapeType.Circle)
						{
							if (localPoint.sqrMagnitude > radius * radius)
							{
								localPoint = localPoint.normalized * radius;
							}
						}
						else if (shape == ShapeType.CircleEdge)
						{
							localPoint = localPoint.normalized * radius;
						}
					}
				}
				else
				{
					NullPointerNow();
				}
			}
			if (shape == ShapeType.Box)
			{
				scaledValue.x = ((size.x > 0f) ? (localPoint.x / size.x) : 0f);
				scaledValue.y = ((size.y > 0f) ? (localPoint.y / size.y) : 0f);
			}
			else if (shape == ShapeType.Circle)
			{
				scaledValue = ((radius > 0f) ? (localPoint / radius) : Vector2.zero);
			}
			else if (shape == ShapeType.CircleEdge)
			{
				scaledValue = localPoint.normalized;
			}
			if (handle != null)
			{
				Vector2 anchoredPosition = handle.anchoredPosition;
				float t = LeanHelper.GetDampenFactor(damping, Time.deltaTime);
				if (snapWhileHeld && pointer != null)
				{
					t = 1f;
				}
				anchoredPosition = Vector2.Lerp(anchoredPosition, localPoint + offset, t);
				handle.anchoredPosition = anchoredPosition;
			}
			if (relativeToOrigin && relativeRect != null)
			{
				relativeRect.anchoredPosition = offset;
			}
			if (onSet != null)
			{
				onSet.Invoke(ScaledValue);
			}
		}

		public override void OnPointerDown(PointerEventData eventData)
		{
			if (pointer == null && IsInteractable())
			{
				pointer = eventData;
				Vector2 screenPoint = pointer.position;
				if (!relativeToOrigin)
				{
					Vector3 worldPoint = base.transform.TransformPoint(CachedRectTransform.rect.center);
					screenPoint = RectTransformUtility.WorldToScreenPoint(pointer.pressEventCamera, worldPoint);
				}
				RectTransformUtility.ScreenPointToLocalPointInRectangle(CachedRectTransform, screenPoint, pointer.pressEventCamera, out offset);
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
			if (pointer == eventData)
			{
				NullPointerNow();
			}
		}

		private void NullPointerNow()
		{
			pointer = null;
			if (upTransitions != null)
			{
				upTransitions.Begin();
			}
			if (onUp != null)
			{
				onUp.Invoke();
			}
		}
	}
}
