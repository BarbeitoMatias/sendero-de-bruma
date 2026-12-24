using System.Collections.Generic;
using ScratchCardAsset.Tools;
using UnityEngine;
using UnityEngine.Rendering;

namespace ScratchCardAsset.Core
{
	public class ScratchCardRenderer
	{
		public bool IsScratched;

		private readonly ScratchCard scratchCard;

		private Mesh meshHole;

		private Mesh meshLine;

		private CommandBuffer commandBuffer;

		private Bounds localBounds;

		private List<Vector3> positions = new List<Vector3>();

		private List<Color> colors = new List<Color>();

		private List<int> indices = new List<int>();

		private List<Vector2> uv = new List<Vector2>();

		public ScratchCardRenderer(ScratchCard card)
		{
			scratchCard = card;
			localBounds = new Bounds(Vector2.one / 2f, Vector2.one);
			commandBuffer = new CommandBuffer
			{
				name = "ScratchCardRenderer"
			};
			meshHole = MeshGenerator.GenerateQuad(Vector3.zero, Vector2.zero);
		}

		public void Release()
		{
			if (commandBuffer != null)
			{
				commandBuffer.Release();
				commandBuffer = null;
			}
			if (meshHole != null)
			{
				Object.Destroy(meshHole);
				meshHole = null;
			}
			if (meshLine != null)
			{
				Object.Destroy(meshLine);
				meshLine = null;
			}
		}

		private bool IsInBounds(Rect rect)
		{
			return localBounds.Intersects(new Bounds(rect.center, rect.size));
		}

		public void ScratchHole(Vector2 position, float pressure = 1f)
		{
			Rect rect = new Rect((position.x - 0.5f * (float)scratchCard.BrushMaterial.mainTexture.width * scratchCard.BrushSize * pressure) / scratchCard.ScratchData.TextureSize.x, (position.y - 0.5f * (float)scratchCard.BrushMaterial.mainTexture.height * scratchCard.BrushSize * pressure) / scratchCard.ScratchData.TextureSize.y, (float)scratchCard.BrushMaterial.mainTexture.width * scratchCard.BrushSize * pressure / scratchCard.ScratchData.TextureSize.x, (float)scratchCard.BrushMaterial.mainTexture.height * scratchCard.BrushSize * pressure / scratchCard.ScratchData.TextureSize.y);
			if (IsInBounds(rect))
			{
				meshHole.vertices = new Vector3[4]
				{
					new Vector3(rect.xMin, rect.yMax, 0f),
					new Vector3(rect.xMax, rect.yMax, 0f),
					new Vector3(rect.xMax, rect.yMin, 0f),
					new Vector3(rect.xMin, rect.yMin, 0f)
				};
				GL.LoadOrtho();
				commandBuffer.Clear();
				commandBuffer.SetRenderTarget(scratchCard.RenderTarget);
				commandBuffer.DrawMesh(meshHole, Matrix4x4.identity, scratchCard.BrushMaterial);
				Graphics.ExecuteCommandBuffer(commandBuffer);
				IsScratched = true;
			}
		}

		public void ScratchLine(Vector2 startPosition, Vector2 endPosition, float startPressure = 1f, float endPressure = 1f)
		{
			positions.Clear();
			colors.Clear();
			indices.Clear();
			uv.Clear();
			int b = (int)Vector2.Distance(startPosition, endPosition) / (int)scratchCard.RenderTextureQuality;
			b = Mathf.Max(1, b);
			int num = 0;
			for (int i = 0; i < b; i++)
			{
				float t = (float)i / (float)Mathf.Clamp(b - 1, 1, b - 1);
				float num2 = Mathf.Lerp(startPressure, endPressure, t);
				Vector2 vector = startPosition + (endPosition - startPosition) / b * i;
				Rect rect = new Rect((vector.x - 0.5f * (float)scratchCard.BrushMaterial.mainTexture.width * scratchCard.BrushSize * num2) / scratchCard.ScratchData.TextureSize.x, (vector.y - 0.5f * (float)scratchCard.BrushMaterial.mainTexture.height * scratchCard.BrushSize * num2) / scratchCard.ScratchData.TextureSize.y, (float)scratchCard.BrushMaterial.mainTexture.width * scratchCard.BrushSize * num2 / scratchCard.ScratchData.TextureSize.x, (float)scratchCard.BrushMaterial.mainTexture.height * scratchCard.BrushSize * num2 / scratchCard.ScratchData.TextureSize.y);
				if (IsInBounds(rect))
				{
					positions.Add(new Vector3(rect.xMin, rect.yMax, 0f));
					positions.Add(new Vector3(rect.xMax, rect.yMax, 0f));
					positions.Add(new Vector3(rect.xMax, rect.yMin, 0f));
					positions.Add(new Vector3(rect.xMin, rect.yMin, 0f));
					colors.Add(Color.white);
					colors.Add(Color.white);
					colors.Add(Color.white);
					colors.Add(Color.white);
					uv.Add(Vector2.up);
					uv.Add(Vector2.one);
					uv.Add(Vector2.right);
					uv.Add(Vector2.zero);
					indices.Add(num * 4);
					indices.Add(1 + num * 4);
					indices.Add(2 + num * 4);
					indices.Add(2 + num * 4);
					indices.Add(3 + num * 4);
					indices.Add(num * 4);
					num++;
				}
			}
			if (positions.Count > 0)
			{
				if (meshLine != null)
				{
					meshLine.Clear(keepVertexLayout: false);
				}
				else
				{
					meshLine = new Mesh();
				}
				meshLine.vertices = positions.ToArray();
				meshLine.uv = uv.ToArray();
				meshLine.triangles = indices.ToArray();
				meshLine.colors = colors.ToArray();
				GL.LoadOrtho();
				commandBuffer.Clear();
				commandBuffer.SetRenderTarget(scratchCard.RenderTarget);
				commandBuffer.DrawMesh(meshLine, Matrix4x4.identity, scratchCard.BrushMaterial);
				Graphics.ExecuteCommandBuffer(commandBuffer);
				IsScratched = true;
			}
		}

		public void FillRenderTextureWithColor(Color color)
		{
			commandBuffer.SetRenderTarget(scratchCard.RenderTarget);
			commandBuffer.ClearRenderTarget(clearDepth: false, clearColor: true, color);
			Graphics.ExecuteCommandBuffer(commandBuffer);
		}
	}
}
