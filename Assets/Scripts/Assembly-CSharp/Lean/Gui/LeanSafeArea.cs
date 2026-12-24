using System;
using UnityEngine;
using UnityEngine.EventSystems;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSafeArea")]
	[AddComponentMenu("Lean/GUI/Lean Safe Area")]
	public class LeanSafeArea : UIBehaviour
	{
		[SerializeField]
		private bool horizontal = true;

		[Range(0f, 1f)]
		[SerializeField]
		private Vector2 horizontalRange = new Vector2(0f, 1f);

		[SerializeField]
		private bool vertical = true;

		[Range(0f, 1f)]
		[SerializeField]
		private Vector2 verticalRange = new Vector2(0f, 1f);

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

		public Vector2 HorizontalRange
		{
			get
			{
				return horizontalRange;
			}
			set
			{
				horizontalRange = value;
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

		public Vector2 VerticalRange
		{
			get
			{
				return verticalRange;
			}
			set
			{
				verticalRange = value;
			}
		}

		[ContextMenu("Update Safe Area")]
		public void UpdateSafeArea()
		{
			if (!cachedRectTransformSet)
			{
				cachedRectTransform = GetComponent<RectTransform>();
				cachedRectTransformSet = true;
			}
			Rect safeArea = Screen.safeArea;
			int width = Screen.width;
			int height = Screen.height;
			Vector2 min = safeArea.min;
			Vector2 max = safeArea.max;
			if (!horizontal)
			{
				min.x = 0f;
				max.x = width;
			}
			else
			{
				min.x = Mathf.Max(min.x, horizontalRange.x * (float)width);
				max.x = Mathf.Min(max.x, horizontalRange.y * (float)width);
			}
			if (!vertical)
			{
				min.y = 0f;
				max.y = height;
			}
			else
			{
				min.y = Mathf.Max(min.y, verticalRange.x * (float)height);
				max.y = Mathf.Min(max.y, verticalRange.y * (float)height);
			}
			cachedRectTransform.anchorMin = new Vector2(min.x / (float)width, min.y / (float)height);
			cachedRectTransform.anchorMax = new Vector2(max.x / (float)width, max.y / (float)height);
		}

		protected virtual void Update()
		{
			UpdateSafeArea();
		}
	}
}
