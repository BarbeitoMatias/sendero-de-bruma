using System;
using UnityEngine;
using UnityEngine.Serialization;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanConstrainAnchoredPosition")]
	[AddComponentMenu("Lean/GUI/Lean Constrain AnchoredPosition")]
	public class LeanConstrainAnchoredPosition : MonoBehaviour
	{
		[SerializeField]
		private bool horizontal;

		[FormerlySerializedAs("horizontalMin")]
		[SerializeField]
		private float horizontalPixelMin = -100f;

		[FormerlySerializedAs("horizontalMax")]
		[SerializeField]
		private float horizontalPixelMax = 100f;

		[SerializeField]
		private float horizontalRectMin;

		[SerializeField]
		private float horizontalRectMax;

		[SerializeField]
		private float horizontalParentMin;

		[SerializeField]
		private float horizontalParentMax;

		[SerializeField]
		private bool vertical;

		[FormerlySerializedAs("verticalMin")]
		[SerializeField]
		private float verticalPixelMin = -100f;

		[FormerlySerializedAs("verticalMax")]
		[SerializeField]
		private float verticalPixelMax = 100f;

		[SerializeField]
		private float verticalRectMin;

		[SerializeField]
		private float verticalRectMax;

		[SerializeField]
		private float verticalParentMin;

		[SerializeField]
		private float verticalParentMax;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		[NonSerialized]
		private bool cachedRectTransformSet;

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

		public float HorizontalPixelMin
		{
			get
			{
				return horizontalPixelMin;
			}
			set
			{
				horizontalPixelMin = value;
			}
		}

		public float HorizontalPixelMax
		{
			get
			{
				return horizontalPixelMax;
			}
			set
			{
				horizontalPixelMax = value;
			}
		}

		public float HorizontalRectMin
		{
			get
			{
				return horizontalRectMin;
			}
			set
			{
				horizontalRectMin = value;
			}
		}

		public float HorizontalRectMax
		{
			get
			{
				return horizontalRectMax;
			}
			set
			{
				horizontalRectMax = value;
			}
		}

		public float HorizontalParentMin
		{
			get
			{
				return horizontalParentMin;
			}
			set
			{
				horizontalParentMin = value;
			}
		}

		public float HorizontalParentMax
		{
			get
			{
				return horizontalParentMax;
			}
			set
			{
				horizontalParentMax = value;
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

		public float VerticalPixelMin
		{
			get
			{
				return verticalPixelMin;
			}
			set
			{
				verticalPixelMin = value;
			}
		}

		public float VerticalPixelMax
		{
			get
			{
				return verticalPixelMax;
			}
			set
			{
				verticalPixelMax = value;
			}
		}

		public float VerticalRectMin
		{
			get
			{
				return verticalRectMin;
			}
			set
			{
				verticalRectMin = value;
			}
		}

		public float VerticalRectMax
		{
			get
			{
				return verticalRectMax;
			}
			set
			{
				verticalRectMax = value;
			}
		}

		public float VerticalParentMin
		{
			get
			{
				return verticalParentMin;
			}
			set
			{
				verticalParentMin = value;
			}
		}

		public float VerticalParentMax
		{
			get
			{
				return verticalParentMax;
			}
			set
			{
				verticalParentMax = value;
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

		public Vector2 HorizontalRange
		{
			get
			{
				Vector4 sizes = Sizes;
				float x = horizontalPixelMin + horizontalRectMin * sizes.x + horizontalParentMin * sizes.z;
				float y = horizontalPixelMax + horizontalRectMax * sizes.x + horizontalParentMax * sizes.z;
				return new Vector2(x, y);
			}
		}

		public Vector2 VerticalRange
		{
			get
			{
				Vector4 sizes = Sizes;
				float x = verticalPixelMin + verticalRectMin * sizes.y + verticalParentMin * sizes.w;
				float y = verticalPixelMax + verticalRectMax * sizes.y + verticalParentMax * sizes.w;
				return new Vector2(x, y);
			}
		}

		private Vector4 Sizes
		{
			get
			{
				Rect rect = CachedRectTransform.rect;
				RectTransform rectTransform = cachedRectTransform.parent as RectTransform;
				Rect rect2 = ((rectTransform != null) ? rectTransform.rect : Rect.zero);
				return new Vector4(rect.width, rect.height, rect2.width, rect2.height);
			}
		}

		protected virtual void LateUpdate()
		{
			Vector2 anchoredPosition = CachedRectTransform.anchoredPosition;
			if (horizontal)
			{
				Vector2 horizontalRange = HorizontalRange;
				anchoredPosition.x = Mathf.Clamp(anchoredPosition.x, horizontalRange.x, horizontalRange.y);
			}
			if (vertical)
			{
				Vector2 verticalRange = VerticalRange;
				anchoredPosition.y = Mathf.Clamp(anchoredPosition.y, verticalRange.x, verticalRange.y);
			}
			cachedRectTransform.anchoredPosition = anchoredPosition;
		}
	}
}
