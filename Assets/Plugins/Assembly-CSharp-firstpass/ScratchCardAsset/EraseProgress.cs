using System;
using System.Collections;
using ScratchCardAsset.Core;
using ScratchCardAsset.Tools;
using Unity.Collections;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Serialization;

namespace ScratchCardAsset
{
	public class EraseProgress : MonoBehaviour
	{
		[SerializeField]
		[FormerlySerializedAs("Card")]
		private ScratchCard card;

		[SerializeField]
		[FormerlySerializedAs("ProgressMaterial")]
		private Material progressMaterial;

		[SerializeField]
		[FormerlySerializedAs("SampleSourceTexture")]
		private bool sampleSourceTexture;

		[SerializeField]
		private ProgressAccuracy progressAccuracy;

		private ScratchMode scratchMode;

		private NativeArray<byte> pixelsBuffer;

		private int asyncGPUReadbackFrame;

		private int updateProgressFrame;

		private Color[] sourceSpritePixels;

		private CommandBuffer commandBuffer;

		private Mesh mesh;

		private RenderTexture percentRenderTexture;

		private RenderTargetIdentifier percentTargetIdentifier;

		private Rect percentTextureRect;

		private Texture2D progressTexture;

		private float progress;

		private int bitsPerPixel = 1;

		private bool updateProgress;

		private bool isCalculating;

		private bool isCompleted;

		public ScratchCard Card
		{
			get
			{
				return card;
			}
			set
			{
				card = value;
			}
		}

		public Material ProgressMaterial
		{
			get
			{
				return progressMaterial;
			}
			set
			{
				progressMaterial = value;
			}
		}

		public bool SampleSourceTexture
		{
			get
			{
				return sampleSourceTexture;
			}
			set
			{
				sampleSourceTexture = value;
			}
		}

		public ProgressAccuracy ProgressAccuracy
		{
			get
			{
				return progressAccuracy;
			}
			set
			{
				progressAccuracy = value;
				UpdateAccuracy();
				if (progressAccuracy != ProgressAccuracy.Default)
				{
					return;
				}
				updateProgress = false;
				if (pixelsBuffer.IsCreated)
				{
					if (isCalculating)
					{
						AsyncGPUReadback.WaitAllRequests();
					}
					pixelsBuffer.Dispose();
				}
			}
		}

		public event Action<float> OnProgress;

		public event Action<float> OnCompleted;

		private void Start()
		{
			Init();
		}

		private void OnDestroy()
		{
			if (progressAccuracy == ProgressAccuracy.High && isCalculating)
			{
				AsyncGPUReadback.WaitAllRequests();
			}
			if (pixelsBuffer.IsCreated)
			{
				pixelsBuffer.Dispose();
			}
			if (percentRenderTexture != null && percentRenderTexture.IsCreated())
			{
				percentRenderTexture.Release();
				UnityEngine.Object.Destroy(percentRenderTexture);
				percentRenderTexture = null;
			}
			if (progressTexture != null)
			{
				UnityEngine.Object.Destroy(progressTexture);
				progressTexture = null;
			}
			if (mesh != null)
			{
				UnityEngine.Object.Destroy(mesh);
				mesh = null;
			}
			if (commandBuffer != null)
			{
				commandBuffer.Release();
				commandBuffer = null;
			}
			if (card != null)
			{
				card.OnRenderTextureInitialized -= OnCardRenderTextureInitialized;
			}
		}

		private void LateUpdate()
		{
			if (card.Mode != scratchMode)
			{
				scratchMode = card.Mode;
				ResetProgress();
			}
			if ((card.IsScratched || updateProgress) && !isCompleted)
			{
				UpdateProgress();
			}
		}

		private void Init()
		{
			if (card == null)
			{
				Debug.LogError("Card field is not assigned!");
				base.enabled = false;
				return;
			}
			if (card.Initialized)
			{
				OnCardRenderTextureInitialized(card.RenderTexture);
			}
			card.OnRenderTextureInitialized += OnCardRenderTextureInitialized;
			UpdateAccuracy();
			scratchMode = card.Mode;
			commandBuffer = new CommandBuffer
			{
				name = "EraseProgress"
			};
			mesh = MeshGenerator.GenerateQuad(Vector3.one, Vector3.zero);
			RenderTextureFormat format = (SystemInfo.SupportsRenderTextureFormat(RenderTextureFormat.R8) ? RenderTextureFormat.R8 : RenderTextureFormat.ARGB32);
			percentRenderTexture = new RenderTexture(1, 1, 0, format);
			percentTargetIdentifier = new RenderTargetIdentifier(percentRenderTexture);
			percentTextureRect = new Rect(0f, 0f, percentRenderTexture.width, percentRenderTexture.height);
			TextureFormat textureFormat = (SystemInfo.SupportsTextureFormat(TextureFormat.R8) ? TextureFormat.R8 : TextureFormat.ARGB32);
			progressTexture = new Texture2D(percentRenderTexture.width, percentRenderTexture.height, textureFormat, mipChain: false, linear: true);
		}

		private void OnCardRenderTextureInitialized(RenderTexture renderTexture)
		{
			bitsPerPixel = ((renderTexture.format == RenderTextureFormat.R8) ? 1 : 4);
		}

		private void UpdateAccuracy()
		{
			if (progressAccuracy == ProgressAccuracy.High && !SystemInfo.supportsAsyncGPUReadback)
			{
				Debug.LogWarning("AsyncGPUReadback is not supported! Switching to ProgressAccuracy.Default.");
				progressAccuracy = ProgressAccuracy.Default;
			}
		}

		private IEnumerator CalcProgress()
		{
			if (!isCompleted && !isCalculating)
			{
				isCalculating = true;
				if (progressAccuracy == ProgressAccuracy.High)
				{
					if (!pixelsBuffer.IsCreated)
					{
						int length = card.RenderTexture.width * card.RenderTexture.height * bitsPerPixel;
						pixelsBuffer = new NativeArray<byte>(length, Allocator.Persistent, NativeArrayOptions.UninitializedMemory);
					}
					asyncGPUReadbackFrame = Time.frameCount;
					AsyncGPUReadbackRequest request = AsyncGPUReadback.RequestIntoNativeArray(ref pixelsBuffer, card.RenderTexture);
					yield return new WaitUntil(() => request.done);
					if (request.hasError)
					{
						isCalculating = false;
						updateProgress = false;
						Debug.LogError("GPU readback error detected.");
						yield break;
					}
					progress = 0f;
					if (sampleSourceTexture)
					{
						float num = 0f;
						for (int num2 = 0; num2 < pixelsBuffer.Length; num2 += bitsPerPixel)
						{
							float a = sourceSpritePixels[num2 / bitsPerPixel].a;
							num += a;
							progress += (float)(int)pixelsBuffer[num2] / 255f * a;
						}
						float num3 = (float)pixelsBuffer.Length / (float)bitsPerPixel;
						num /= num3;
						progress /= num3;
						progress /= num;
					}
					else
					{
						for (int num4 = 0; num4 < pixelsBuffer.Length; num4 += bitsPerPixel)
						{
							progress += (float)(int)pixelsBuffer[num4] / 255f;
						}
						progress /= (float)pixelsBuffer.Length / (float)bitsPerPixel;
					}
					if (asyncGPUReadbackFrame > updateProgressFrame)
					{
						updateProgress = false;
					}
				}
				else if (progressAccuracy == ProgressAccuracy.Default)
				{
					RenderTexture active = RenderTexture.active;
					RenderTexture.active = percentRenderTexture;
					progressTexture.ReadPixels(percentTextureRect, 0, 0);
					progressTexture.Apply();
					RenderTexture.active = active;
					progress = progressTexture.GetPixel(0, 0).r;
				}
				this.OnProgress?.Invoke(progress);
				if (this.OnCompleted != null)
				{
					float num5 = ((card.Mode == ScratchMode.Erase) ? 1f : 0f);
					if (Mathf.Abs(progress - num5) < float.Epsilon)
					{
						this.OnCompleted?.Invoke(progress);
						isCompleted = true;
					}
				}
				isCalculating = false;
			}
			else if (progressAccuracy == ProgressAccuracy.High && isCalculating && card.IsScratched)
			{
				updateProgress = true;
				updateProgressFrame = Time.frameCount;
			}
		}

		public float GetProgress()
		{
			return progress;
		}

		public void UpdateProgress()
		{
			if (commandBuffer == null)
			{
				Debug.LogError("Can't update progress cause commandBuffer is null!");
				return;
			}
			GL.LoadOrtho();
			commandBuffer.Clear();
			commandBuffer.SetRenderTarget(percentTargetIdentifier);
			commandBuffer.ClearRenderTarget(clearDepth: false, clearColor: true, Color.clear);
			int shaderPass = (sampleSourceTexture ? 1 : 0);
			commandBuffer.DrawMesh(mesh, Matrix4x4.identity, progressMaterial, 0, shaderPass);
			Graphics.ExecuteCommandBuffer(commandBuffer);
			if (base.gameObject.activeInHierarchy)
			{
				StartCoroutine(CalcProgress());
			}
		}

		public void ResetProgress()
		{
			isCompleted = false;
		}

		public void SetSpritePixels(Color[] pixels)
		{
			sourceSpritePixels = pixels;
		}
	}
}
