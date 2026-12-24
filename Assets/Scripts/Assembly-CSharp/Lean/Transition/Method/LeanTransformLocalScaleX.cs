using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformLocalScaleX")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.localScale.x Transition (LeanTransformLocalScaleX)")]
	public class LeanTransformLocalScaleX : LeanMethodWithStateAndTarget
	{
		public enum StyleType
		{
			Replace = 0,
			Multiply = 1,
			Increment = 2
		}

		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The scale we will transition to.")]
			public float Scale;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[Tooltip("Replace = The localScale value will transition to the Scale value.\n\nMultiply = The localScale value will transition to the localScale*Scale value.\n\nIncrement = The localScale value will transition to the localScale+Scale value.")]
			public StyleType Style;

			[NonSerialized]
			private float oldScale;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.localScale.x == Scale)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Scale = Target.localScale.x;
			}

			public override void BeginWithTarget()
			{
				oldScale = Target.localScale.x;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 localScale = Target.localScale;
				float num = Scale;
				switch (Style)
				{
				case StyleType.Multiply:
					num *= oldScale;
					break;
				case StyleType.Increment:
					num += oldScale;
					break;
				}
				localScale.x = Mathf.LerpUnclamped(oldScale, num, LeanMethod.Smooth(Ease, progress));
				Target.localScale = localScale;
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(Transform);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Scale, Data.Duration, Data.Ease);
		}

		public static LeanState Register(Transform target, float scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Scale = scale;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
