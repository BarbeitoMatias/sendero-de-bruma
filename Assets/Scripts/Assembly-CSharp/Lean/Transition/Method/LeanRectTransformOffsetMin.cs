using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformOffsetMin")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.offsetMin Transition (LeanRectTransformOffsetMin)")]
	public class LeanRectTransformOffsetMin : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The offsetMin we will transition to.")]
			public Vector2 OffsetMin;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldOffsetMin;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.offsetMin != OffsetMin))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				OffsetMin = Target.offsetMin;
			}

			public override void BeginWithTarget()
			{
				oldOffsetMin = Target.offsetMin;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.offsetMin = Vector2.LerpUnclamped(oldOffsetMin, OffsetMin, LeanMethod.Smooth(Ease, progress));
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.OffsetMin, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, Vector2 offsetMin, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.OffsetMin = offsetMin;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
