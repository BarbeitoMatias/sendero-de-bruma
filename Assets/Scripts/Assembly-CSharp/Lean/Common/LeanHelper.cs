using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace Lean.Common
{
	public static class LeanHelper
	{
		public const string HelpUrlPrefix = "https://carloswilkes.github.io/Documentation/LeanCommon#";

		public const string PlusHelpUrlPrefix = "https://carloswilkes.github.io/Documentation/LeanCommonPlus#";

		public const string ComponentPathPrefix = "Lean/";

		public static T CreateElement<T>(Transform parent) where T : Component
		{
			GameObject gameObject = new GameObject(typeof(T).Name);
			T val = gameObject.AddComponent<T>();
			if (parent == null || parent.GetComponentInParent<Canvas>() == null)
			{
				Canvas canvas = Object.FindObjectOfType<Canvas>();
				if (canvas == null)
				{
					canvas = new GameObject("Canvas", typeof(RectTransform), typeof(Canvas), typeof(CanvasScaler), typeof(GraphicRaycaster)).GetComponent<Canvas>();
					canvas.gameObject.layer = LayerMask.NameToLayer("UI");
					canvas.renderMode = RenderMode.ScreenSpaceOverlay;
					if (EventSystem.current == null)
					{
						new GameObject("EventSystem", typeof(EventSystem), typeof(StandaloneInputModule));
					}
				}
				parent = canvas.transform;
			}
			gameObject.layer = parent.gameObject.layer;
			val.transform.SetParent(parent, worldPositionStays: false);
			return val;
		}

		public static float GetDampenFactor(float damping, float elapsed)
		{
			if (damping < 0f)
			{
				return 1f;
			}
			return 1f - Mathf.Exp((0f - damping) * elapsed);
		}

		public static T Destroy<T>(T o) where T : Object
		{
			if (o != null)
			{
				Object.Destroy(o);
			}
			return null;
		}

		public static Camera GetCamera(Camera currentCamera, GameObject gameObject = null)
		{
			if (currentCamera == null)
			{
				if (gameObject != null)
				{
					currentCamera = gameObject.GetComponent<Camera>();
				}
				if (currentCamera == null)
				{
					currentCamera = Camera.main;
				}
			}
			return currentCamera;
		}

		public static Vector2 Hermite(Vector2 a, Vector2 b, Vector2 c, Vector2 d, float t)
		{
			float num = t * t;
			float mu = num * t;
			float x = HermiteInterpolate(a.x, b.x, c.x, d.x, t, num, mu);
			float y = HermiteInterpolate(a.y, b.y, c.y, d.y, t, num, mu);
			return new Vector2(x, y);
		}

		private static float HermiteInterpolate(float y0, float y1, float y2, float y3, float mu, float mu2, float mu3)
		{
			float num = (y1 - y0) * 0.5f + (y2 - y1) * 0.5f;
			float num2 = (y2 - y1) * 0.5f + (y3 - y2) * 0.5f;
			float num3 = 2f * mu3 - 3f * mu2 + 1f;
			float num4 = mu3 - 2f * mu2 + mu;
			float num5 = mu3 - mu2;
			float num6 = -2f * mu3 + 3f * mu2;
			return num3 * y1 + num4 * num + num5 * num2 + num6 * y2;
		}
	}
}
