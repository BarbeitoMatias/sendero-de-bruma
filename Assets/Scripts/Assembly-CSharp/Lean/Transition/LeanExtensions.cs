using System;
using Lean.Transition.Method;
using UnityEngine;
using UnityEngine.UI;

namespace Lean.Transition
{
	public static class LeanExtensions
	{
		public static T DelayTransition<T>(this T target, float duration) where T : Component
		{
			LeanDelay.Register(duration);
			return target;
		}

		public static GameObject DelayTransition(this GameObject target, float duration)
		{
			LeanDelay.Register(duration);
			return target;
		}

		public static T EventTransition<T>(this T target, Action action, float duration = 0f) where T : Component
		{
			LeanEvent.Register(action, duration);
			return target;
		}

		public static GameObject EventTransition(this GameObject target, Action action, float duration = 0f)
		{
			LeanEvent.Register(action, duration);
			return target;
		}

		public static LeanState GetTransition<T>(this T target) where T : Component
		{
			return LeanTransition.CurrentHead;
		}

		public static LeanState GetTransition(this GameObject target)
		{
			return LeanTransition.CurrentHead;
		}

		public static T InsertTransition<T>(this T target, GameObject root) where T : Component
		{
			LeanTransition.InsertTransitions(root);
			return target;
		}

		public static T InsertTransition<T>(this T target, Transform root) where T : Component
		{
			LeanTransition.InsertTransitions(root);
			return target;
		}

		public static GameObject InsertTransition(this GameObject target, GameObject root)
		{
			LeanTransition.InsertTransitions(root);
			return target;
		}

		public static GameObject InsertTransition(this GameObject target, Transform root)
		{
			LeanTransition.InsertTransitions(root);
			return target;
		}

		public static T JoinTransition<T>(this T target) where T : Component
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static GameObject JoinTransition(this GameObject target)
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static T JoinDelayTransition<T>(this T target, float delay) where T : Component
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanDelay.Register(delay);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static GameObject JoinDelayTransition(this GameObject target, float delay)
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanDelay.Register(delay);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static T JoinInsertTransition<T>(this T target, GameObject root, float speed = 1f) where T : Component
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanTransition.InsertTransitions(root, speed);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static T JoinInsertTransition<T>(this T target, Transform root, float speed = 1f) where T : Component
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanTransition.InsertTransitions(root, speed);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static GameObject JoinInsertTransition(this GameObject target, GameObject root, float speed = 1f)
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanTransition.InsertTransitions(root, speed);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static GameObject JoinInsertTransition(this GameObject target, Transform root, float speed = 1f)
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanTransition.InsertTransitions(root, speed);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			return target;
		}

		public static T PlaySoundTransition<T>(this T target, AudioClip clip, float duration = 0f, float volume = 1f) where T : Component
		{
			LeanPlaySound.Register(clip, duration, volume);
			return target;
		}

		public static GameObject PlaySoundTransition(this GameObject target, AudioClip clip, float duration = 0f, float volume = 1f)
		{
			LeanPlaySound.Register(clip, duration, volume);
			return target;
		}

		public static T QueueTransition<T>(this T target, LeanState beginAfter) where T : Component
		{
			LeanTransition.CurrentQueue = beginAfter;
			return target;
		}

		public static GameObject QueueTransition(this GameObject target, LeanState beginAfter)
		{
			LeanTransition.CurrentQueue = beginAfter;
			return target;
		}

		public static T TimeTransition<T>(this T target, LeanTiming update) where T : Component
		{
			LeanTransition.CurrentTiming = update;
			return target;
		}

		public static GameObject TimeTransition(this GameObject target, LeanTiming update)
		{
			LeanTransition.CurrentTiming = update;
			return target;
		}

		public static T timeScaleTransition<T>(this T target, float timeScale, float duration, LeanEase ease = LeanEase.Smooth) where T : Component
		{
			LeanTimeScale.Register(timeScale, duration, ease);
			return target;
		}

		public static GameObject timeScaleTransition(this GameObject target, float timeScale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTimeScale.Register(timeScale, duration, ease);
			return target;
		}

		public static Transform eulerAnglesTransform(this Transform target, Vector3 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformEulerAngles.Register(target, position, duration, ease);
			return target;
		}

		public static Transform localEulerAnglesTransform(this Transform target, Vector3 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalEulerAngles.Register(target, position, duration, ease);
			return target;
		}

		public static Transform localPositionTransition(this Transform target, Vector3 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalPosition.Register(target, position, duration, ease);
			return target;
		}

		public static Transform localPositionTransition_X(this Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalPositionX.Register(target, position, duration, ease);
			return target;
		}

		public static Transform localPositionTransition_Y(this Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalPositionY.Register(target, position, duration, ease);
			return target;
		}

		public static Transform localPositionTransition_Z(this Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalPositionZ.Register(target, position, duration, ease);
			return target;
		}

		public static Transform localRotationTransition(this Transform target, Quaternion rotation, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalRotation.Register(target, rotation, duration, ease);
			return target;
		}

		public static Transform localScaleTransition(this Transform target, Vector3 scale, float duration, LeanEase ease = LeanEase.Smooth, LeanTransformLocalScale.StyleType style = LeanTransformLocalScale.StyleType.Replace)
		{
			LeanTransformLocalScale.Register(target, scale, duration, ease);
			return target;
		}

		public static Transform localScaleTransition_X(this Transform target, float scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalScaleX.Register(target, scale, duration, ease);
			return target;
		}

		public static Transform localScaleTransition_Y(this Transform target, float scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalScaleY.Register(target, scale, duration, ease);
			return target;
		}

		public static Transform localScaleTransition_Z(this Transform target, float scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalScaleZ.Register(target, scale, duration, ease);
			return target;
		}

		public static Transform positionTransition(this Transform target, Vector3 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformPosition.Register(target, position, duration, ease);
			return target;
		}

		public static Transform positionTransition_X(this Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformPositionX.Register(target, position, duration, ease);
			return target;
		}

		public static Transform positionTransition_Y(this Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformPositionY.Register(target, position, duration, ease);
			return target;
		}

		public static Transform positionTransition_Z(this Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformPositionZ.Register(target, position, duration, ease);
			return target;
		}

		public static Transform RotateTransition(this Transform target, float x, float y, float z, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformRotate.Register(target, new Vector3(x, y, z), Space.Self, duration, ease);
			return target;
		}

		public static Transform RotateTransition(this Transform target, Vector3 eulerAngles, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformRotate.Register(target, eulerAngles, Space.Self, duration, ease);
			return target;
		}

		public static Transform RotateTransition(this Transform target, float x, float y, float z, Space space, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformRotate.Register(target, new Vector3(x, y, z), space, duration, ease);
			return target;
		}

		public static Transform RotateTransition(this Transform target, Vector3 eulerAngles, Space space, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformRotate.Register(target, eulerAngles, space, duration, ease);
			return target;
		}

		public static Transform rotationTransition(this Transform target, Quaternion rotation, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformRotation.Register(target, rotation, duration, ease);
			return target;
		}

		public static Transform TranslateTransition(this Transform target, float x, float y, float z, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformTranslate.Register(target, new Vector3(x, y, z), Space.Self, duration, ease);
			return target;
		}

		public static Transform TranslateTransition(this Transform target, Vector3 translation, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformTranslate.Register(target, translation, Space.Self, duration, ease);
			return target;
		}

		public static Transform TranslateTransition(this Transform target, float x, float y, float z, Space space, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformTranslate.Register(target, new Vector3(x, y, z), space, duration, ease);
			return target;
		}

		public static Transform TranslateTransition(this Transform target, Vector3 translation, Space space, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformTranslate.Register(target, translation, space, duration, ease);
			return target;
		}

		public static Transform TranslateTransition(this Transform target, float x, float y, float z, Transform relativeTo, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformTranslate.Register(target, new Vector3(x, y, z), relativeTo, duration, ease);
			return target;
		}

		public static Transform TranslateTransition(this Transform target, Vector3 translation, Transform relativeTo, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformTranslate.Register(target, translation, relativeTo, duration, ease);
			return target;
		}

		public static CanvasGroup alphaTransition(this CanvasGroup target, float alpha, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanCanvasGroupAlpha.Register(target, alpha, duration, ease);
			return target;
		}

		public static CanvasGroup blocksRaycastsTransition(this CanvasGroup target, bool blocksRaycasts, float duration)
		{
			LeanCanvasGroupBlocksRaycasts.Register(target, blocksRaycasts, duration);
			return target;
		}

		public static CanvasGroup interactableTransition(this CanvasGroup target, bool interactable, float duration)
		{
			LeanCanvasGroupInteractable.Register(target, interactable, duration);
			return target;
		}

		public static Graphic colorTransition(this Graphic target, Color color, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanGraphicColor.Register(target, color, duration, ease);
			return target;
		}

		public static Image fillAmountTransition(this Image target, float fillAmount, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanImageFillAmount.Register(target, fillAmount, duration, ease);
			return target;
		}

		public static RectTransform anchoredPositionTransition(this RectTransform target, Vector2 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformAnchoredPosition.Register(target, position, duration, ease);
			return target;
		}

		public static RectTransform anchoredPositionTransition_X(this RectTransform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformAnchoredPositionX.Register(target, position, duration, ease);
			return target;
		}

		public static RectTransform anchoredPositionTransition_Y(this RectTransform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformAnchoredPositionY.Register(target, position, duration, ease);
			return target;
		}

		public static RectTransform anchorMaxTransition(this RectTransform target, Vector2 anchorMax, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformAnchorMax.Register(target, anchorMax, duration, ease);
			return target;
		}

		public static RectTransform anchorMinTransition(this RectTransform target, Vector2 anchorMin, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformAnchorMin.Register(target, anchorMin, duration, ease);
			return target;
		}

		public static RectTransform offsetMaxTransition(this RectTransform target, Vector2 offsetMax, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformOffsetMax.Register(target, offsetMax, duration, ease);
			return target;
		}

		public static RectTransform offsetMinTransition(this RectTransform target, Vector2 offsetMin, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformOffsetMin.Register(target, offsetMin, duration, ease);
			return target;
		}

		public static RectTransform pivotTransition(this RectTransform target, Vector2 pivot, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformPivot.Register(target, pivot, duration, ease);
			return target;
		}

		public static RectTransform pivotTransition_X(this RectTransform target, float pivot, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformPivotX.Register(target, pivot, duration, ease);
			return target;
		}

		public static RectTransform pivotTransition_Y(this RectTransform target, float pivot, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformPivotY.Register(target, pivot, duration, ease);
			return target;
		}

		public static RectTransform sizeDeltaTransition(this RectTransform target, Vector2 sizeDelta, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanRectTransformSizeDelta.Register(target, sizeDelta, duration, ease);
			return target;
		}

		public static Transform localScaleTransition_XY(this Transform target, Vector2 scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			LeanTransformLocalScale.Register(target, scale, duration, ease);
			return target;
		}
	}
}
