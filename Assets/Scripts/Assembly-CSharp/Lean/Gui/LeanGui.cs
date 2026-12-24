using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;

namespace Lean.Gui
{
	public static class LeanGui
	{
		public delegate void DraggingDelegate(ref bool dragging);

		public const string ComponentMenuPrefix = "Lean/GUI/Lean ";

		public const string HelpUrlPrefix = "http://carloswilkes.github.io/Documentation/LeanGUI#";

		public static DraggingDelegate OnDraggingCheck;

		private static List<RaycastResult> tempRaycastResults = new List<RaycastResult>(10);

		private static PointerEventData tempPointerEventData;

		private static EventSystem tempEventSystem;

		public static bool IsDragging
		{
			get
			{
				bool dragging = false;
				if (OnDraggingCheck != null)
				{
					OnDraggingCheck(ref dragging);
				}
				return dragging;
			}
		}

		public static List<RaycastResult> RaycastGui(Vector2 screenPosition, LayerMask layerMask)
		{
			tempRaycastResults.Clear();
			EventSystem current = EventSystem.current;
			if (current != null)
			{
				if (current != tempEventSystem)
				{
					tempEventSystem = current;
					if (tempPointerEventData == null)
					{
						tempPointerEventData = new PointerEventData(tempEventSystem);
					}
					else
					{
						tempPointerEventData.Reset();
					}
				}
				tempPointerEventData.position = screenPosition;
				current.RaycastAll(tempPointerEventData, tempRaycastResults);
				if (tempRaycastResults.Count > 0)
				{
					for (int num = tempRaycastResults.Count - 1; num >= 0; num--)
					{
						if (((1 << tempRaycastResults[num].gameObject.layer) & (int)layerMask) == 0)
						{
							tempRaycastResults.RemoveAt(num);
						}
					}
				}
			}
			else
			{
				Debug.LogError("Failed to RaycastGui because your scene doesn't have an event system! To add one, go to: GameObject/UI/EventSystem");
			}
			return tempRaycastResults;
		}

		public static bool InvaidViewportPoint(Camera camera, Vector3 point)
		{
			if (point.x < -10f)
			{
				return true;
			}
			if (point.x > 10f)
			{
				return true;
			}
			if (point.y < -10f)
			{
				return true;
			}
			if (point.y > 10f)
			{
				return true;
			}
			if (point.z < camera.nearClipPlane)
			{
				return true;
			}
			return false;
		}
	}
}
