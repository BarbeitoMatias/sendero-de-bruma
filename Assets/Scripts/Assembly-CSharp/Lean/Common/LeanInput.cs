using UnityEngine;

namespace Lean.Common
{
	public static class LeanInput
	{
		public static int GetTouchCount()
		{
			return Input.touchCount;
		}

		public static void GetTouch(int index, out int id, out Vector2 position, out float pressure, out bool set)
		{
			Touch touch = Input.GetTouch(index);
			id = touch.fingerId;
			position = touch.position;
			pressure = touch.pressure;
			set = touch.phase == TouchPhase.Began || touch.phase == TouchPhase.Stationary || touch.phase == TouchPhase.Moved;
		}

		public static Vector2 GetMousePosition()
		{
			return Input.mousePosition;
		}

		public static bool GetDown(KeyCode oldKey)
		{
			return Input.GetKeyDown(oldKey);
		}

		public static bool GetPressed(KeyCode oldKey)
		{
			return Input.GetKey(oldKey);
		}

		public static bool GetUp(KeyCode oldKey)
		{
			return Input.GetKeyUp(oldKey);
		}

		public static bool GetMouseDown(int index)
		{
			return Input.GetMouseButtonDown(index);
		}

		public static bool GetMousePressed(int index)
		{
			return Input.GetMouseButton(index);
		}

		public static bool GetMouseUp(int index)
		{
			return Input.GetMouseButtonUp(index);
		}

		public static float GetMouseWheelDelta()
		{
			return Input.mouseScrollDelta.y;
		}

		public static bool GetMouseExists()
		{
			return Input.mousePresent;
		}

		public static bool GetKeyboardExists()
		{
			return true;
		}
	}
}
