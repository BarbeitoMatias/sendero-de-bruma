using System;
using ScratchCardAsset.Core;
using UnityEngine;

namespace ScratchCardAsset.Animation
{
	public class ScratchAnimator : MonoBehaviour
	{
		public ScratchCard ScratchCard;

		public ScratchAnimation ScratchAnimation;

		public bool PlayOnStart = true;

		private int currentScratchIndex;

		private float progress;

		private float totalTime;

		private Vector2? previousPosition;

		private Vector2 scale = Vector2.one;

		private bool isPlaying;

		public bool IsPlaying => isPlaying;

		public event Action OnPlay;

		public event Action OnPause;

		public event Action OnStop;

		public event Action OnCompleted;

		private void Start()
		{
			if (ScratchAnimation != null && ScratchAnimation.ScratchSpace == ScratchAnimationSpace.UV)
			{
				scale = ScratchCard.ScratchData.TextureSize;
			}
			if (PlayOnStart)
			{
				Play();
			}
		}

		private void Update()
		{
			if (isPlaying)
			{
				UpdateScratches();
				totalTime += Time.deltaTime;
			}
		}

		private void OnValidate()
		{
			if (ScratchCard == null && !TryGetComponent<ScratchCard>(out ScratchCard) && TryGetComponent<ScratchCardManager>(out var component) && component.Card != null)
			{
				ScratchCard = component.Card;
			}
		}

		private void UpdateScratches()
		{
			if (ScratchAnimation == null || ScratchAnimation.Scratches.Count == 0)
			{
				return;
			}
			BaseScratch baseScratch = ScratchAnimation.Scratches[currentScratchIndex];
			if (totalTime < baseScratch.Time)
			{
				return;
			}
			if (baseScratch is LineScratch lineScratch)
			{
				float num = lineScratch.TimeEnd - lineScratch.Time;
				if (num == 0f)
				{
					progress = 1f;
				}
				else
				{
					progress = totalTime / num;
				}
				Vector2 vector = Vector3.Lerp(lineScratch.Position, lineScratch.PositionEnd, progress) * scale;
				float num2 = Mathf.Lerp(lineScratch.BrushScale, lineScratch.BrushScaleEnd, progress);
				if (!previousPosition.HasValue)
				{
					previousPosition = lineScratch.Position * scale;
				}
				ScratchCard.ScratchLine(previousPosition.Value, vector, num2, num2);
				previousPosition = vector;
			}
			else
			{
				if (baseScratch.Time == 0f)
				{
					progress = 1f;
				}
				else
				{
					progress = totalTime / baseScratch.Time;
				}
				if (progress >= 1f)
				{
					Vector2 position = baseScratch.Position * scale;
					float brushScale = baseScratch.BrushScale;
					ScratchCard.ScratchHole(position, brushScale);
					previousPosition = null;
				}
			}
			if (progress >= 1f)
			{
				currentScratchIndex++;
				progress = 0f;
				previousPosition = null;
				if (currentScratchIndex == ScratchAnimation.Scratches.Count)
				{
					Stop();
					this.OnCompleted?.Invoke();
				}
				else
				{
					UpdateScratches();
				}
			}
		}

		[ContextMenu("Play")]
		public void Play()
		{
			isPlaying = true;
			this.OnPlay?.Invoke();
		}

		[ContextMenu("Pause")]
		public void Pause()
		{
			isPlaying = false;
			this.OnPause?.Invoke();
		}

		[ContextMenu("Stop")]
		public void Stop()
		{
			isPlaying = false;
			totalTime = 0f;
			currentScratchIndex = 0;
			progress = 0f;
			previousPosition = null;
			this.OnStop?.Invoke();
		}
	}
}
