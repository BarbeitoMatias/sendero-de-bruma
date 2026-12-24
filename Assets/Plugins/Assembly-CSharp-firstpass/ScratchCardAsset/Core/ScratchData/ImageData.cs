using UnityEngine;
using UnityEngine.UI;

namespace ScratchCardAsset.Core.ScratchData
{
	public class ImageData : BaseData
	{
		private readonly Image image;

		private readonly bool isCanvasOverlay;

		public override Vector2 TextureSize => image.sprite.rect.size;

		protected override Rect? SpriteRect => image.sprite.rect;

		protected override Vector2 Bounds
		{
			get
			{
				if (!base.Camera.orthographic && !isCanvasOverlay)
				{
					return image.rectTransform.rect.size;
				}
				return Vector2.Scale(image.rectTransform.rect.size, image.rectTransform.lossyScale);
			}
		}

		protected override bool IsOrthographic
		{
			get
			{
				if (!base.Camera.orthographic)
				{
					return isCanvasOverlay;
				}
				return true;
			}
		}

		public ImageData(Transform surface, Camera camera)
			: base(surface, camera)
		{
			if (surface.TryGetComponent<Image>(out image))
			{
				isCanvasOverlay = image.canvas.renderMode == RenderMode.ScreenSpaceOverlay;
				InitTriangle();
			}
		}

		protected override Vector3 GetClickPosition(Vector2 position)
		{
			if (!isCanvasOverlay)
			{
				return base.Camera.ScreenToWorldPoint(position);
			}
			return position;
		}
	}
}
