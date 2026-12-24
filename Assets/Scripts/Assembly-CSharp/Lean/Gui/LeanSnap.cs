using System;
using Lean.Common;
using UnityEngine;
using UnityEngine.Events;
using UnityEngine.Serialization;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSnap")]
	[AddComponentMenu("Lean/GUI/Lean Snap")]
	public class LeanSnap : MonoBehaviour
	{
		[Serializable]
		public class Vector2IntEvent : UnityEvent<Vector2Int>
		{
		}

		[SerializeField]
		private bool horizontal;

		[SerializeField]
		private float horizontalOffset;

		[FormerlySerializedAs("horizontalInterval")]
		[SerializeField]
		private float horizontalIntervalPixel = 10f;

		[SerializeField]
		private float horizontalIntervalRect;

		[SerializeField]
		private float horizontalIntervalParent;

		[SerializeField]
		private float horizontalSpeed = -1f;

		[SerializeField]
		private bool vertical;

		[SerializeField]
		private float verticalOffset;

		[FormerlySerializedAs("verticalInterval")]
		[SerializeField]
		private float verticalIntervalPixel = 10f;

		[SerializeField]
		private float verticalIntervalRect;

		[SerializeField]
		private float verticalIntervalParent;

		[SerializeField]
		private float verticalSpeed = -1f;

		[SerializeField]
		private LeanDrag disableWith;

		[SerializeField]
		private Vector2Int position;

		[SerializeField]
		private Vector2IntEvent onPositionChanged;

		[NonSerialized]
		private RectTransform cachedRectTransform;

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

		public float HorizontalOffset
		{
			get
			{
				return horizontalOffset;
			}
			set
			{
				horizontalOffset = value;
			}
		}

		public float HorizontalIntervalPixel
		{
			get
			{
				return horizontalIntervalPixel;
			}
			set
			{
				horizontalIntervalPixel = value;
			}
		}

		public float HorizontalIntervalRect
		{
			get
			{
				return horizontalIntervalRect;
			}
			set
			{
				horizontalIntervalRect = value;
			}
		}

		public float HorizontalIntervalParent
		{
			get
			{
				return horizontalIntervalParent;
			}
			set
			{
				horizontalIntervalParent = value;
			}
		}

		public float HorizontalSpeed
		{
			get
			{
				return horizontalSpeed;
			}
			set
			{
				horizontalSpeed = value;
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

		public float VerticalOffset
		{
			get
			{
				return verticalOffset;
			}
			set
			{
				verticalOffset = value;
			}
		}

		public float VerticalIntervalPixel
		{
			get
			{
				return verticalIntervalPixel;
			}
			set
			{
				verticalIntervalPixel = value;
			}
		}

		public float VerticalIntervalRect
		{
			get
			{
				return verticalIntervalRect;
			}
			set
			{
				verticalIntervalRect = value;
			}
		}

		public float VerticalIntervalParent
		{
			get
			{
				return verticalIntervalParent;
			}
			set
			{
				verticalIntervalParent = value;
			}
		}

		public float VerticalSpeed
		{
			get
			{
				return verticalSpeed;
			}
			set
			{
				verticalSpeed = value;
			}
		}

		public LeanDrag DisableWith
		{
			get
			{
				return disableWith;
			}
			set
			{
				disableWith = value;
			}
		}

		public Vector2Int Position => position;

		public Vector2IntEvent OnPositionChanged
		{
			get
			{
				if (onPositionChanged == null)
				{
					onPositionChanged = new Vector2IntEvent();
				}
				return onPositionChanged;
			}
		}

		private Vector2 ParentSize
		{
			get
			{
				RectTransform rectTransform = cachedRectTransform.parent as RectTransform;
				if (!(rectTransform != null))
				{
					return Vector2.zero;
				}
				return rectTransform.rect.size;
			}
		}

		protected virtual void OnEnable()
		{
			cachedRectTransform = GetComponent<RectTransform>();
		}

		protected virtual void LateUpdate()
		{
			if (!(disableWith != null) || !disableWith.Dragging)
			{
				Vector2 anchoredPosition = cachedRectTransform.anchoredPosition;
				Rect rect = cachedRectTransform.rect;
				Vector2 parentSize = ParentSize;
				float num = horizontalIntervalPixel + horizontalIntervalRect * rect.width + horizontalIntervalParent * parentSize.x;
				float num2 = verticalIntervalPixel + verticalIntervalRect * rect.width + verticalIntervalParent * parentSize.y;
				Vector2Int vector2Int = position;
				if (num != 0f)
				{
					position.x = Mathf.RoundToInt((anchoredPosition.x - horizontalOffset) / num);
				}
				if (num2 != 0f)
				{
					position.y = Mathf.RoundToInt((anchoredPosition.y - verticalOffset) / num2);
				}
				if (horizontal)
				{
					float b = (float)position.x * num + horizontalOffset;
					float dampenFactor = LeanHelper.GetDampenFactor(horizontalSpeed, Time.deltaTime);
					anchoredPosition.x = Mathf.Lerp(anchoredPosition.x, b, dampenFactor);
				}
				if (vertical)
				{
					float b2 = (float)position.y * num2 + verticalOffset;
					float dampenFactor2 = LeanHelper.GetDampenFactor(verticalSpeed, Time.deltaTime);
					anchoredPosition.y = Mathf.Lerp(anchoredPosition.y, b2, dampenFactor2);
				}
				cachedRectTransform.anchoredPosition = anchoredPosition;
				if (position != vector2Int && onPositionChanged != null)
				{
					onPositionChanged.Invoke(position);
				}
			}
		}
	}
}
