using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.Events;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(RectTransform))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanOrientation")]
	[AddComponentMenu("Lean/GUI/Lean Orientation")]
	public class LeanOrientation : MonoBehaviour
	{
		[SerializeField]
		private bool anchoredPosition;

		[SerializeField]
		private Vector2 anchoredPositionL;

		[SerializeField]
		private Vector2 anchoredPositionP;

		[SerializeField]
		private bool sizeDelta;

		[SerializeField]
		private Vector2 sizeDeltaL;

		[SerializeField]
		private Vector2 sizeDeltaP;

		[SerializeField]
		private bool anchorMin;

		[SerializeField]
		private Vector2 anchorMinL;

		[SerializeField]
		private Vector2 anchorMinP;

		[SerializeField]
		private bool anchorMax;

		[SerializeField]
		private Vector2 anchorMaxL;

		[SerializeField]
		private Vector2 anchorMaxP;

		[SerializeField]
		private bool offsetMin;

		[SerializeField]
		private Vector2 offsetMinL;

		[SerializeField]
		private Vector2 offsetMinP;

		[SerializeField]
		private bool offsetMax;

		[SerializeField]
		private Vector2 offsetMaxL;

		[SerializeField]
		private Vector2 offsetMaxP;

		[SerializeField]
		private bool pivot;

		[SerializeField]
		private Vector2 pivotL;

		[SerializeField]
		private Vector2 pivotP;

		[SerializeField]
		private bool localRotation;

		[SerializeField]
		private Quaternion localRotationL = Quaternion.identity;

		[SerializeField]
		private Quaternion localRotationP = Quaternion.identity;

		[SerializeField]
		private bool localScale;

		[SerializeField]
		private Vector3 localScaleL;

		[SerializeField]
		private Vector3 localScaleP;

		[SerializeField]
		private LeanPlayer landscapeTransitions;

		[SerializeField]
		private LeanPlayer portraitTransitions;

		[SerializeField]
		private UnityEvent onLandscape;

		[SerializeField]
		private UnityEvent onPortrait;

		[SerializeField]
		private bool landscape;

		[NonSerialized]
		private bool dirty;

		[NonSerialized]
		private RectTransform cachedRectTransform;

		[NonSerialized]
		private bool cachedRectTransformSet;

		public bool AnchoredPosition
		{
			get
			{
				return anchoredPosition;
			}
			set
			{
				anchoredPosition = value;
				dirty = true;
			}
		}

		public Vector2 AnchoredPositionL
		{
			get
			{
				return anchoredPositionL;
			}
			set
			{
				anchoredPositionL = value;
				dirty = true;
			}
		}

		public Vector2 AnchoredPositionP
		{
			get
			{
				return anchoredPositionP;
			}
			set
			{
				anchoredPositionP = value;
				dirty = true;
			}
		}

		public bool SizeDelta
		{
			get
			{
				return sizeDelta;
			}
			set
			{
				sizeDelta = value;
				dirty = true;
			}
		}

		public Vector2 SizeDeltaL
		{
			get
			{
				return sizeDeltaL;
			}
			set
			{
				sizeDeltaL = value;
				dirty = true;
			}
		}

		public Vector2 SizeDeltaP
		{
			get
			{
				return sizeDeltaP;
			}
			set
			{
				sizeDeltaP = value;
				dirty = true;
			}
		}

		public bool AnchorMin
		{
			get
			{
				return anchorMin;
			}
			set
			{
				anchorMin = value;
				dirty = true;
			}
		}

		public Vector2 AnchorMinL
		{
			get
			{
				return anchorMinL;
			}
			set
			{
				anchorMinL = value;
				dirty = true;
			}
		}

		public Vector2 AnchorMinP
		{
			get
			{
				return anchorMinP;
			}
			set
			{
				anchorMinP = value;
				dirty = true;
			}
		}

		public bool AnchorMax
		{
			get
			{
				return anchorMax;
			}
			set
			{
				anchorMax = value;
				dirty = true;
			}
		}

		public Vector2 AnchorMaxL
		{
			get
			{
				return anchorMaxL;
			}
			set
			{
				anchorMaxL = value;
				dirty = true;
			}
		}

		public Vector2 AnchorMaxP
		{
			get
			{
				return anchorMaxP;
			}
			set
			{
				anchorMaxP = value;
				dirty = true;
			}
		}

		public bool OffsetMin
		{
			get
			{
				return offsetMin;
			}
			set
			{
				offsetMin = value;
				dirty = true;
			}
		}

		public Vector2 OffsetMinL
		{
			get
			{
				return offsetMinL;
			}
			set
			{
				offsetMinL = value;
				dirty = true;
			}
		}

		public Vector2 OffsetMinP
		{
			get
			{
				return offsetMinP;
			}
			set
			{
				offsetMinP = value;
				dirty = true;
			}
		}

		public bool OffsetMax
		{
			get
			{
				return offsetMax;
			}
			set
			{
				offsetMax = value;
				dirty = true;
			}
		}

		public Vector2 OffsetMaxL
		{
			get
			{
				return offsetMaxL;
			}
			set
			{
				offsetMaxL = value;
				dirty = true;
			}
		}

		public Vector2 OffsetMaxP
		{
			get
			{
				return offsetMaxP;
			}
			set
			{
				offsetMaxP = value;
				dirty = true;
			}
		}

		public bool Pivot
		{
			get
			{
				return pivot;
			}
			set
			{
				pivot = value;
				dirty = true;
			}
		}

		public Vector2 PivotL
		{
			get
			{
				return pivotL;
			}
			set
			{
				pivotL = value;
				dirty = true;
			}
		}

		public Vector2 PivotP
		{
			get
			{
				return pivotP;
			}
			set
			{
				pivotP = value;
				dirty = true;
			}
		}

		public bool LocalRotation
		{
			get
			{
				return localRotation;
			}
			set
			{
				localRotation = value;
				dirty = true;
			}
		}

		public Quaternion LocalRotationL
		{
			get
			{
				return localRotationL;
			}
			set
			{
				localRotationL = value;
				dirty = true;
			}
		}

		public Quaternion LocalRotationP
		{
			get
			{
				return localRotationP;
			}
			set
			{
				localRotationP = value;
				dirty = true;
			}
		}

		public bool LocalScale
		{
			get
			{
				return localScale;
			}
			set
			{
				localScale = value;
				dirty = true;
			}
		}

		public Vector3 LocalScaleL
		{
			get
			{
				return localScaleL;
			}
			set
			{
				localScaleL = value;
				dirty = true;
			}
		}

		public Vector3 LocalScaleP
		{
			get
			{
				return localScaleP;
			}
			set
			{
				localScaleP = value;
				dirty = true;
			}
		}

		public LeanPlayer LandscapeTransitions
		{
			get
			{
				if (landscapeTransitions == null)
				{
					landscapeTransitions = new LeanPlayer();
				}
				return landscapeTransitions;
			}
		}

		public LeanPlayer PortraitTransitions
		{
			get
			{
				if (portraitTransitions == null)
				{
					portraitTransitions = new LeanPlayer();
				}
				return portraitTransitions;
			}
		}

		public UnityEvent OnLandscape
		{
			get
			{
				if (onLandscape == null)
				{
					onLandscape = new UnityEvent();
				}
				return onLandscape;
			}
		}

		public UnityEvent OnPortrait
		{
			get
			{
				if (onPortrait == null)
				{
					onPortrait = new UnityEvent();
				}
				return onPortrait;
			}
		}

		[ContextMenu("Copy To Landscape")]
		public void CopyToLandscape()
		{
			UpdateCachedRectTransform();
			anchoredPositionL = cachedRectTransform.anchoredPosition;
			sizeDeltaL = cachedRectTransform.sizeDelta;
			anchorMinL = cachedRectTransform.anchorMin;
			anchorMaxL = cachedRectTransform.anchorMax;
			offsetMinL = cachedRectTransform.offsetMin;
			offsetMaxL = cachedRectTransform.offsetMax;
			pivotL = cachedRectTransform.pivot;
			localRotationL = cachedRectTransform.localRotation;
			localScaleL = cachedRectTransform.localScale;
		}

		[ContextMenu("Copy To Portrait")]
		public void CopyToPortrait()
		{
			UpdateCachedRectTransform();
			anchoredPositionP = cachedRectTransform.anchoredPosition;
			sizeDeltaP = cachedRectTransform.sizeDelta;
			anchorMinP = cachedRectTransform.anchorMin;
			anchorMaxP = cachedRectTransform.anchorMax;
			offsetMinP = cachedRectTransform.offsetMin;
			offsetMaxP = cachedRectTransform.offsetMax;
			pivotP = cachedRectTransform.pivot;
			localRotationP = cachedRectTransform.localRotation;
			localScaleP = cachedRectTransform.localScale;
		}

		[ContextMenu("Update Orientation")]
		public void UpdateOrientation()
		{
			dirty = false;
			landscape = Screen.width > Screen.height;
			UpdateCachedRectTransform();
			if (anchoredPosition)
			{
				cachedRectTransform.anchoredPosition = (landscape ? anchoredPositionL : anchoredPositionP);
			}
			if (sizeDelta)
			{
				cachedRectTransform.sizeDelta = (landscape ? sizeDeltaL : sizeDeltaP);
			}
			if (anchorMin)
			{
				cachedRectTransform.anchorMin = (landscape ? anchorMinL : anchorMinP);
			}
			if (anchorMax)
			{
				cachedRectTransform.anchorMax = (landscape ? anchorMaxL : anchorMaxP);
			}
			if (offsetMin)
			{
				cachedRectTransform.offsetMin = (landscape ? offsetMinL : offsetMinP);
			}
			if (offsetMax)
			{
				cachedRectTransform.offsetMax = (landscape ? offsetMaxL : offsetMaxP);
			}
			if (pivot)
			{
				cachedRectTransform.pivot = (landscape ? pivotL : pivotP);
			}
			if (localRotation)
			{
				cachedRectTransform.localRotation = (landscape ? localRotationL : localRotationP);
			}
			if (localScale)
			{
				cachedRectTransform.localScale = (landscape ? localScaleL : localScaleP);
			}
			if (landscape)
			{
				if (landscapeTransitions != null)
				{
					landscapeTransitions.Begin();
				}
				if (onLandscape != null)
				{
					onLandscape.Invoke();
				}
			}
			else
			{
				if (portraitTransitions != null)
				{
					portraitTransitions.Begin();
				}
				if (onPortrait != null)
				{
					onPortrait.Invoke();
				}
			}
		}

		protected virtual void Update()
		{
			if (dirty || landscape != Screen.width > Screen.height)
			{
				UpdateOrientation();
			}
		}

		private void UpdateCachedRectTransform()
		{
			if (!cachedRectTransformSet)
			{
				cachedRectTransform = GetComponent<RectTransform>();
				cachedRectTransformSet = true;
			}
		}
	}
}
