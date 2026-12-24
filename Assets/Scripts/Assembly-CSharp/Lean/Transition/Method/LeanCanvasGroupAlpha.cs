using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanCanvasGroupAlpha")]
	[AddComponentMenu("Lean/Transition/Methods/CanvasGroup/CanvasGroup.alpha Transition (LeanCanvasGroupAlpha)")]
	public class LeanCanvasGroupAlpha : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<CanvasGroup>
		{
			[Tooltip("The alpha we will transition to.")]
			[Range(0f, 1f)]
			public float Alpha = 1f;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private float oldAlpha;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.alpha == Alpha)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Alpha = Target.alpha;
			}

			public override void BeginWithTarget()
			{
				oldAlpha = Target.alpha;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.alpha = Mathf.LerpUnclamped(oldAlpha, Alpha, LeanMethod.Smooth(Ease, progress));
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(CanvasGroup);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Alpha, Data.Duration, Data.Ease);
		}

		public static LeanState Register(CanvasGroup target, float alpha, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Alpha = alpha;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
