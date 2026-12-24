using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformOffsetMax")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.offsetMax Transition (LeanRectTransformOffsetMax)")]
	public class LeanRectTransformOffsetMax : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The offsetMax we will transition to.")]
			public Vector2 OffsetMax;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldOffsetMax;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.offsetMax != OffsetMax))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				OffsetMax = Target.offsetMax;
			}

			public override void BeginWithTarget()
			{
				oldOffsetMax = Target.offsetMax;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.offsetMax = Vector2.LerpUnclamped(oldOffsetMax, OffsetMax, LeanMethod.Smooth(Ease, progress));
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.OffsetMax, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, Vector2 offsetMax, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.OffsetMax = offsetMax;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
