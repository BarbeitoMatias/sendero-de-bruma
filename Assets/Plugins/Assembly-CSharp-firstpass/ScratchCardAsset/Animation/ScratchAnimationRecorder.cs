using System.Collections.Generic;
using ScratchCardAsset.Core;
using ScratchCardAsset.Core.InputData;
using UnityEngine;

namespace ScratchCardAsset.Animation
{
	public class ScratchAnimationRecorder : MonoBehaviour
	{
		public ScratchCard ScratchCard;

		public ScratchAnimation ScratchAnimation;

		public ScratchAnimationSpace AnimationSpace;

		public bool FlushOnDestroy = true;

		[SerializeReference]
		private List<BaseScratch> scratches = new List<BaseScratch>();

		private void Start()
		{
			ScratchCard.Input.OnScratchHoleExtended += OnScratchHole;
			ScratchCard.Input.OnScratchLineExtended += OnScratchLine;
		}

		private void OnDestroy()
		{
			ScratchCard.Input.OnScratchHoleExtended -= OnScratchHole;
			ScratchCard.Input.OnScratchLineExtended -= OnScratchLine;
			if (FlushOnDestroy)
			{
				Flush();
			}
		}

		private void OnValidate()
		{
			if (ScratchCard == null && !TryGetComponent<ScratchCard>(out ScratchCard) && TryGetComponent<ScratchCardManager>(out var component) && component.Card != null)
			{
				ScratchCard = component.Card;
			}
		}

		[ContextMenu("Flush")]
		public void Flush()
		{
			if (scratches.Count <= 0)
			{
				return;
			}
			float time = scratches[0].Time;
			for (int i = 1; i < scratches.Count; i++)
			{
				scratches[i].Time -= time;
				if (scratches[i] is LineScratch lineScratch)
				{
					lineScratch.TimeEnd -= time;
				}
			}
			scratches[0].Time = 0f;
			if (scratches[0] is LineScratch lineScratch2)
			{
				lineScratch2.TimeEnd -= time;
			}
			ScratchAnimation.ScratchSpace = AnimationSpace;
			ScratchAnimation.Scratches.Clear();
			ScratchAnimation.Scratches.AddRange(scratches);
			Debug.Log(JsonUtility.ToJson(ScratchAnimation));
			scratches.Clear();
		}

		private void OnScratchHole(ScratchCardInputData hole)
		{
			if (base.enabled)
			{
				Vector2 vector = Vector2.one;
				if (AnimationSpace == ScratchAnimationSpace.UV)
				{
					vector = ScratchCard.ScratchData.TextureSize;
				}
				BaseScratch item = new BaseScratch
				{
					Position = hole.Position / vector,
					BrushScale = hole.Pressure * ScratchCard.BrushSize,
					Time = hole.Time
				};
				scratches.Add(item);
			}
		}

		private void OnScratchLine(ScratchCardInputData lineStart, ScratchCardInputData lineEnd)
		{
			if (base.enabled)
			{
				Vector2 vector = Vector2.one;
				if (AnimationSpace == ScratchAnimationSpace.UV)
				{
					vector = ScratchCard.ScratchData.TextureSize;
				}
				LineScratch item = new LineScratch
				{
					Position = lineStart.Position / vector,
					BrushScale = lineStart.Pressure * ScratchCard.BrushSize,
					Time = lineStart.Time,
					PositionEnd = lineEnd.Position / vector,
					BrushScaleEnd = lineEnd.Pressure * ScratchCard.BrushSize,
					TimeEnd = lineEnd.Time
				};
				scratches.Add(item);
			}
		}
	}
}
