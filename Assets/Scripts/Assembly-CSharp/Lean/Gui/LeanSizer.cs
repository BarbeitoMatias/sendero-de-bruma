using System;
using UnityEngine;
using UnityEngine.EventSystems;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSizer")]
	[AddComponentMenu("Lean/GUI/Lean Sizer")]
	public class LeanSizer : UIBehaviour
	{
		[SerializeField]
		private RectTransform target;

		[SerializeField]
		private bool scale;

		[SerializeField]
		private bool horizontal;

		[SerializeField]
		private float horizontalPadding;

		[SerializeField]
		private bool vertical;

		[SerializeField]
		private float verticalPadding;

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
				if (target != value)
				{
					target = value;
					UpdateSize();
				}
			}
		}

		public bool Scale
		{
			get
			{
				return scale;
			}
			set
			{
				if (scale != value)
				{
					scale = value;
					UpdateSize();
				}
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
				if (horizontal != value)
				{
					horizontal = value;
					UpdateSize();
				}
			}
		}

		public float HorizontalPadding
		{
			get
			{
				return horizontalPadding;
			}
			set
			{
				if (horizontalPadding != value)
				{
					horizontalPadding = value;
					UpdateSize();
				}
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
				if (vertical != value)
				{
					vertical = value;
					UpdateSize();
				}
			}
		}

		public float VerticalPadding
		{
			get
			{
				return verticalPadding;
			}
			set
			{
				if (verticalPadding != value)
				{
					verticalPadding = value;
					UpdateSize();
				}
			}
		}

		[ContextMenu("Update Size")]
		public void UpdateSize()
		{
			if (!(Target != null))
			{
				return;
			}
			if (!cachedRectTransformSet)
			{
				cachedRectTransform = GetComponent<RectTransform>();
				cachedRectTransformSet = true;
			}
			Vector2 sizeDelta = Target.sizeDelta;
			Vector3 localScale = cachedRectTransform.localScale;
			Vector2 sizeDelta2 = cachedRectTransform.sizeDelta;
			if (Horizontal)
			{
				sizeDelta.x = sizeDelta2.x + HorizontalPadding;
				if (Scale)
				{
					sizeDelta.x *= localScale.x;
				}
			}
			if (Vertical)
			{
				sizeDelta.y = sizeDelta2.y + VerticalPadding;
				if (Scale)
				{
					sizeDelta.y *= localScale.y;
				}
			}
			Target.sizeDelta = sizeDelta;
		}

		protected override void OnRectTransformDimensionsChange()
		{
			UpdateSize();
		}
	}
}
