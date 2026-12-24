using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;

namespace Lean.Gui
{
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSelectionHighlight")]
	[AddComponentMenu("Lean/GUI/Lean Selection Highlight")]
	public class LeanSelectionHighlight : MonoBehaviour
	{
		[SerializeField]
		private Camera worldCamera;

		[SerializeField]
		private LeanPlayer showTransitions;

		[SerializeField]
		private LeanPlayer hideTransitions;

		[SerializeField]
		private UnityEvent onShow;

		[SerializeField]
		private UnityEvent onHide;

		[SerializeField]
		private bool showing;

		[NonSerialized]
		protected RectTransform rectTransform;

		[NonSerialized]
		protected RectTransform canvasRectTransform;

		public Camera WorldCamera
		{
			get
			{
				return worldCamera;
			}
			set
			{
				worldCamera = value;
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

		public UnityEvent OnShow
		{
			get
			{
				if (onShow == null)
				{
					onShow = new UnityEvent();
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

		protected virtual void LateUpdate()
		{
			EventSystem current = EventSystem.current;
			bool flag = false;
			if (current != null)
			{
				GameObject currentSelectedGameObject = current.currentSelectedGameObject;
				if (currentSelectedGameObject != null)
				{
					RectTransform component = currentSelectedGameObject.GetComponent<RectTransform>();
					if (component != null)
					{
						flag = UpdateRect(component);
					}
				}
			}
			if (showing == flag)
			{
				return;
			}
			showing = flag;
			if (showing)
			{
				if (showTransitions != null)
				{
					showTransitions.Begin();
				}
			}
			else if (hideTransitions != null)
			{
				hideTransitions.Begin();
			}
		}

		private bool UpdateRect(RectTransform target)
		{
			Camera main = worldCamera;
			if (main == null)
			{
				main = Camera.main;
			}
			if (main != null)
			{
				if (rectTransform == null)
				{
					rectTransform = GetComponent<RectTransform>();
				}
				if (canvasRectTransform == null)
				{
					Canvas componentInParent = GetComponentInParent<Canvas>();
					if (componentInParent == null)
					{
						throw new Exception("Couldn't find attached canvas??");
					}
					canvasRectTransform = componentInParent.GetComponent<RectTransform>();
				}
				Vector2 min = target.rect.min;
				Vector2 max = target.rect.max;
				Vector3 point = target.TransformPoint(min.x, min.y, 0f);
				Vector3 point2 = target.TransformPoint(max.x, min.y, 0f);
				Vector3 point3 = target.TransformPoint(min.x, max.y, 0f);
				Vector3 point4 = target.TransformPoint(max.x, max.y, 0f);
				bool worldSpace = target.GetComponentInParent<Canvas>().renderMode == RenderMode.WorldSpace;
				Vector3 point5 = WorldToViewportPoint(main, point, worldSpace);
				Vector3 point6 = WorldToViewportPoint(main, point2, worldSpace);
				Vector3 point7 = WorldToViewportPoint(main, point3, worldSpace);
				Vector3 vector = WorldToViewportPoint(main, point4, worldSpace);
				if (LeanGui.InvaidViewportPoint(main, point5) || LeanGui.InvaidViewportPoint(main, point6) || LeanGui.InvaidViewportPoint(main, point7) || LeanGui.InvaidViewportPoint(main, vector))
				{
					vector = new Vector3(10f, 10f);
					point5 = (point6 = (point7 = vector));
				}
				float num = Mathf.Min(Mathf.Min(point5.x, point6.x), Mathf.Min(point7.x, vector.x));
				float num2 = Mathf.Min(Mathf.Min(point5.y, point6.y), Mathf.Min(point7.y, vector.y));
				float num3 = Mathf.Max(Mathf.Max(point5.x, point6.x), Mathf.Max(point7.x, vector.x));
				float num4 = Mathf.Max(Mathf.Max(point5.y, point6.y), Mathf.Max(point7.y, vector.y));
				Rect rect = canvasRectTransform.rect;
				float num5 = rect.xMin + rect.width * num;
				float num6 = rect.yMin + rect.height * num2;
				float num7 = rect.xMin + rect.width * num3;
				float num8 = rect.yMin + rect.height * num4;
				float x = (num5 + num7) * 0.5f;
				float y = (num6 + num8) * 0.5f;
				RectTransform obj = rectTransform;
				Vector2 anchorMin = (rectTransform.anchorMax = Vector2.zero);
				obj.anchorMin = anchorMin;
				rectTransform.sizeDelta = new Vector2(num7 - num5, num8 - num6);
				rectTransform.position = canvasRectTransform.TransformPoint(x, y, 0f);
				return true;
			}
			return false;
		}

		private static Vector3 WorldToViewportPoint(Camera camera, Vector3 point, bool worldSpace)
		{
			if (!worldSpace)
			{
				point = RectTransformUtility.WorldToScreenPoint(null, point);
				point.z = 0.5f;
				return camera.ScreenToViewportPoint(point);
			}
			return camera.WorldToViewportPoint(point);
		}
	}
}
