using System;
using UnityEngine;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanConstrainToParent")]
	[AddComponentMenu("Lean/GUI/Lean Constrain To Parent")]
	public class LeanConstrainToParent : MonoBehaviour
	{
		[SerializeField]
		private bool horizontal = true;

		[SerializeField]
		private bool vertical = true;

		[NonSerialized]
		private RectTransform cachedParentRectTransform;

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

		protected virtual void OnEnable()
		{
			cachedRectTransform = GetComponent<RectTransform>();
		}

		protected virtual void LateUpdate()
		{
			if (cachedParentRectTransform != cachedRectTransform.parent)
			{
				cachedParentRectTransform = cachedRectTransform.parent as RectTransform;
			}
			if (cachedParentRectTransform != null)
			{
				Vector2 anchoredPosition = cachedRectTransform.anchoredPosition;
				Rect rect = cachedRectTransform.rect;
				Rect rect2 = cachedParentRectTransform.rect;
				if (horizontal)
				{
					rect2.xMin -= rect.xMin;
					rect2.xMax -= rect.xMax;
					anchoredPosition.x = Mathf.Clamp(anchoredPosition.x, rect2.xMin, rect2.xMax);
				}
				if (vertical)
				{
					rect2.yMin -= rect.yMin;
					rect2.yMax -= rect.yMax;
					anchoredPosition.y = Mathf.Clamp(anchoredPosition.y, rect2.yMin, rect2.yMax);
				}
				cachedRectTransform.anchoredPosition = anchoredPosition;
			}
		}
	}
}
