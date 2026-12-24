using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformLocalScale")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.localScale Transition (LeanTransformLocalScale)")]
	public class LeanTransformLocalScale : LeanMethodWithStateAndTarget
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
			public Vector3 Scale = Vector3.one;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[Tooltip("Replace = The localScale value will transition to the Scale value.\n\nMultiply = The localScale value will transition to the localScale*Scale value.\n\nIncrement = The localScale value will transition to the localScale+Scale value.")]
			public StyleType Style;

			[NonSerialized]
			private Vector3 oldScale;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.localScale != Scale))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Scale = Target.localScale;
			}

			public override void BeginWithTarget()
			{
				oldScale = Target.localScale;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 scale = Scale;
				switch (Style)
				{
				case StyleType.Multiply:
					scale.x *= oldScale.x;
					scale.y *= oldScale.y;
					scale.z *= oldScale.z;
					break;
				case StyleType.Increment:
					scale.x += oldScale.x;
					scale.y += oldScale.y;
					scale.z += oldScale.z;
					break;
				}
				Target.localScale = Vector3.LerpUnclamped(oldScale, scale, LeanMethod.Smooth(Ease, progress));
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

		public static LeanState Register(Transform target, Vector3 scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Scale = scale;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
