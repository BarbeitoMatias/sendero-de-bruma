using UnityEngine;

namespace ScratchCardAsset.Core.ScratchData
{
	public class MeshRendererData : BaseData
	{
		private readonly MeshRenderer renderer;

		private readonly MeshFilter filter;

		public override Vector2 TextureSize { get; }

		protected override Rect? SpriteRect => null;

		protected override Vector2 Bounds => (filter != null && !base.Camera.orthographic) ? filter.sharedMesh.bounds.size : renderer.bounds.size;

		public MeshRendererData(Transform surface, Camera camera)
			: base(surface, camera)
		{
			if (surface.TryGetComponent<MeshRenderer>(out renderer) && surface.TryGetComponent<MeshFilter>(out filter))
			{
				InitTriangle();
				Material sharedMaterial = renderer.sharedMaterial;
				Vector4 vector = sharedMaterial.GetVector(Constants.MaskShader.Offset);
				TextureSize = new Vector2((float)sharedMaterial.mainTexture.width * vector.z, (float)sharedMaterial.mainTexture.height * vector.w);
			}
		}
	}
}
