using System;
using UnityEngine;
using UnityEngine.UI;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(Image))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanHitbox")]
	[AddComponentMenu("Lean/GUI/Lean Hitbox")]
	public class LeanHitbox : MonoBehaviour
	{
		[SerializeField]
		private float threshold = 0.5f;

		[NonSerialized]
		private Image cachedImage;

		[NonSerialized]
		private bool cachedImageSet;

		public float Threshold
		{
			get
			{
				return threshold;
			}
			set
			{
				threshold = value;
				UpdateThreshold();
			}
		}

		public Image CachedImage
		{
			get
			{
				if (!cachedImageSet)
				{
					cachedImage = GetComponent<Image>();
					cachedImageSet = true;
				}
				return cachedImage;
			}
		}

		public void UpdateThreshold()
		{
			CachedImage.alphaHitTestMinimumThreshold = threshold;
		}

		protected virtual void Start()
		{
			UpdateThreshold();
		}
	}
}
