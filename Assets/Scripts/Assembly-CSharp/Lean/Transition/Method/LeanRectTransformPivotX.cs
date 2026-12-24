using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformPivotX")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.pivot.x Transition (LeanRectTransformPivotX)")]
	public class LeanRectTransformPivotX : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The pivot we will transition to.")]
			public float Pivot;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private float oldPivot;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.pivot.x == Pivot)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Pivot = Target.pivot.x;
			}

			public override void BeginWithTarget()
			{
				oldPivot = Target.pivot.x;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector2 pivot = Target.pivot;
				pivot.x = Mathf.LerpUnclamped(oldPivot, Pivot, LeanMethod.Smooth(Ease, progress));
				Target.pivot = pivot;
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Pivot, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, float pivot, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Pivot = pivot;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
