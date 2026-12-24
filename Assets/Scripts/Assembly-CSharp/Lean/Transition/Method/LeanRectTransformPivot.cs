using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformPivot")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.pivot Transition (LeanRectTransformPivot)")]
	public class LeanRectTransformPivot : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The pivot we will transition to.")]
			public Vector2 Pivot;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldPivot;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.pivot != Pivot))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Pivot = Target.pivot;
			}

			public override void BeginWithTarget()
			{
				oldPivot = Target.pivot;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.pivot = Vector2.LerpUnclamped(oldPivot, Pivot, LeanMethod.Smooth(Ease, progress));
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

		public static LeanState Register(RectTransform target, Vector2 pivot, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Pivot = pivot;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
