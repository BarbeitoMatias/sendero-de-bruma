using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformSizeDelta")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.sizeDelta Transition (LeanRectTransformSizeDelta)")]
	public class LeanRectTransformSizeDelta : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The sizeDelta we will transition to.")]
			public Vector2 SizeDelta;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldSizeDelta;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.sizeDelta != SizeDelta))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				SizeDelta = Target.sizeDelta;
			}

			public override void BeginWithTarget()
			{
				oldSizeDelta = Target.sizeDelta;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.sizeDelta = Vector2.LerpUnclamped(oldSizeDelta, SizeDelta, LeanMethod.Smooth(Ease, progress));
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(RectTransform);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.SizeDelta, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, Vector2 sizeDelta, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.SizeDelta = sizeDelta;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
