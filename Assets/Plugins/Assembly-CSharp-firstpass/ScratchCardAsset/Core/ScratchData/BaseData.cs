using UnityEngine;

namespace ScratchCardAsset.Core.ScratchData
{
	public abstract class BaseData
	{
		private Triangle triangle;

		public Camera Camera { protected get; set; }

		public abstract Vector2 TextureSize { get; }

		protected abstract Rect? SpriteRect { get; }

		protected abstract Vector2 Bounds { get; }

		protected virtual bool IsOrthographic => Camera.orthographic;

		private Transform Surface { get; set; }

		protected BaseData(Transform surface, Camera camera)
		{
			Surface = surface;
			Camera = camera;
		}

		protected void InitTriangle()
		{
			Vector2 bounds = Bounds;
			Vector3 vertex = new Vector3((0f - bounds.x) / 2f, (0f - bounds.y) / 2f, 0f);
			Vector2 zero = Vector2.zero;
			Vector3 vertex2 = new Vector3((0f - bounds.x) / 2f, bounds.y / 2f, 0f);
			Vector2 up = Vector2.up;
			Vector3 vertex3 = new Vector3(bounds.x / 2f, bounds.y / 2f, 0f);
			Vector2 one = Vector2.one;
			triangle = new Triangle(vertex, vertex2, vertex3, zero, up, one);
		}

		protected virtual Vector3 GetClickPosition(Vector2 position)
		{
			return Camera.ScreenToWorldPoint(position);
		}

		public Vector2 GetScratchPosition(Vector2 position)
		{
			Vector2 result = Vector2.zero;
			if (IsOrthographic)
			{
				Vector2 bounds = Bounds;
				Vector3 clickPosition = GetClickPosition(position);
				Vector3 lossyScale = Surface.lossyScale;
				Vector2 vector = Vector2.Scale(Surface.InverseTransformPoint(clickPosition), lossyScale) + bounds / 2f;
				if (SpriteRect.HasValue)
				{
					Vector2 vector2 = vector / bounds;
					result = new Vector2(SpriteRect.Value.width * vector2.x, SpriteRect.Value.height * vector2.y);
				}
				else
				{
					Vector2 textureSize = TextureSize;
					result = Vector2.Scale(b: new Vector2(textureSize.x / bounds.x / lossyScale.x, textureSize.y / bounds.y / lossyScale.y), a: Vector2.Scale(vector, lossyScale));
				}
			}
			else
			{
				Plane plane = new Plane(Surface.forward, Surface.position);
				Ray ray = Camera.ScreenPointToRay(position);
				if (plane.Raycast(ray, out var enter))
				{
					Vector3 point = ray.GetPoint(enter);
					Vector3 point2 = Surface.InverseTransformPoint(point);
					Vector2 uV = triangle.GetUV(point2);
					result = Vector2.Scale(TextureSize, uV);
				}
			}
			return result;
		}

		public Vector2 GetLocalPosition(Vector2 texturePosition)
		{
			Vector2 textureSize = TextureSize;
			Vector2 bounds = Bounds;
			if (IsOrthographic)
			{
				return (texturePosition - textureSize / 2f) / textureSize * bounds / Surface.lossyScale;
			}
			return (texturePosition - textureSize / 2f) / textureSize * bounds;
		}
	}
}
