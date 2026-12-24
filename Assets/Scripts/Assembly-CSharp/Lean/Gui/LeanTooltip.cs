using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanTooltip")]
	[AddComponentMenu("Lean/GUI/Lean Tooltip")]
	public class LeanTooltip : MonoBehaviour
	{
		[Serializable]
		public class UnityEventString : UnityEvent<string>
		{
		}

		public enum BoundaryType
		{
			None = 0,
			Pivot = 1,
			Position = 2
		}

		public enum ActivationType
		{
			HoverOrPress = 0,
			Hover = 1,
			Press = 2
		}

		public static PointerEventData HoverPointer;

		public static LeanTooltipData HoverData;

		public static bool HoverShow;

		public static PointerEventData PressPointer;

		public static LeanTooltipData PressData;

		public static bool PressShow;

		[SerializeField]
		private ActivationType activation;

		[SerializeField]
		private float showDelay;

		[SerializeField]
		private bool move = true;

		[SerializeField]
		private BoundaryType boundary;

		[SerializeField]
		private LeanPlayer showTransitions;

		[SerializeField]
		private LeanPlayer hideTransitions;

		[SerializeField]
		private UnityEventString onShow;

		[SerializeField]
		private UnityEvent onHide;

		[NonSerialized]
		private LeanTooltipData tooltip;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		[NonSerialized]
		private bool cachedRectTransformSet;

		[NonSerialized]
		private float currentDelay;

		[NonSerialized]
		private bool shown;

		private static Vector3[] corners = new Vector3[4];

		public ActivationType Activation
		{
			get
			{
				return activation;
			}
			set
			{
				activation = value;
			}
		}

		public float ShowDelay
		{
			get
			{
				return showDelay;
			}
			set
			{
				showDelay = value;
			}
		}

		public bool Move
		{
			get
			{
				return move;
			}
			set
			{
				move = value;
			}
		}

		public BoundaryType Boundary
		{
			get
			{
				return boundary;
			}
			set
			{
				boundary = value;
			}
		}

		public LeanPlayer ShowTransitions
		{
			get
			{
				if (showTransitions == null)
				{
					showTransitions = new LeanPlayer();
				}
				return showTransitions;
			}
		}

		public LeanPlayer HideTransitions
		{
			get
			{
				if (hideTransitions == null)
				{
					hideTransitions = new LeanPlayer();
				}
				return hideTransitions;
			}
		}

		public UnityEventString OnShow
		{
			get
			{
				if (onShow == null)
				{
					onShow = new UnityEventString();
				}
				return onShow;
			}
		}

		public UnityEvent OnHide
		{
			get
			{
				if (onHide == null)
				{
					onHide = new UnityEvent();
				}
				return onHide;
			}
		}

		protected virtual void Update()
		{
			if (!cachedRectTransformSet)
			{
				cachedRectTransform = GetComponent<RectTransform>();
				cachedRectTransformSet = true;
			}
			LeanTooltipData leanTooltipData = null;
			Vector2 vector = default(Vector2);
			switch (activation)
			{
			case ActivationType.HoverOrPress:
				if (HoverShow)
				{
					leanTooltipData = HoverData;
					vector = HoverPointer.position;
				}
				break;
			case ActivationType.Hover:
				if (HoverShow && !PressShow)
				{
					leanTooltipData = HoverData;
					vector = HoverPointer.position;
				}
				break;
			case ActivationType.Press:
				if (PressShow && HoverShow && HoverData == PressData)
				{
					leanTooltipData = PressData;
					vector = PressPointer.position;
				}
				break;
			}
			if (tooltip != leanTooltipData)
			{
				currentDelay = 0f;
				tooltip = leanTooltipData;
				shown = false;
				Hide();
			}
			if (tooltip != null)
			{
				currentDelay += Time.unscaledDeltaTime;
				if (currentDelay >= showDelay)
				{
					if (!shown)
					{
						Show();
					}
					if (move)
					{
						cachedRectTransform.position = vector;
					}
				}
			}
			if (!move || boundary == BoundaryType.None)
			{
				return;
			}
			cachedRectTransform.GetWorldCorners(corners);
			Vector2 vector2 = Vector2.Min(corners[0], Vector2.Min(corners[1], Vector2.Min(corners[2], corners[3])));
			Vector2 vector3 = Vector2.Max(corners[0], Vector2.Max(corners[1], Vector2.Max(corners[2], corners[3])));
			if (boundary == BoundaryType.Pivot)
			{
				Vector2 pivot = cachedRectTransform.pivot;
				if (vector2.x < 0f)
				{
					pivot.x = 0f;
				}
				else if (vector3.x > (float)Screen.width)
				{
					pivot.x = 1f;
				}
				if (vector2.y < 0f)
				{
					pivot.y = 0f;
				}
				else if (vector3.y > (float)Screen.height)
				{
					pivot.y = 1f;
				}
				cachedRectTransform.pivot = pivot;
			}
			if (boundary == BoundaryType.Position)
			{
				Vector3 position = cachedRectTransform.position;
				if (vector2.x < 0f)
				{
					position.x -= vector2.x;
				}
				else if (vector3.x > (float)Screen.width)
				{
					position.x -= vector3.x - (float)Screen.width;
				}
				if (vector2.y < 0f)
				{
					position.y -= vector2.y;
				}
				else if (vector3.y > (float)Screen.height)
				{
					position.y -= vector3.y - (float)Screen.height;
				}
				cachedRectTransform.position = position;
			}
		}

		private void Show()
		{
			shown = true;
			if (showTransitions != null)
			{
				showTransitions.Begin();
			}
			if (onShow != null)
			{
				onShow.Invoke(tooltip.Text);
			}
		}

		private void Hide()
		{
			if (hideTransitions != null)
			{
				hideTransitions.Begin();
			}
			if (onHide != null)
			{
				onHide.Invoke();
			}
		}
	}
}
