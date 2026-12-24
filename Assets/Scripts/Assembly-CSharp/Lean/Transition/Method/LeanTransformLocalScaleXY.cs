using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformLocalScaleXY")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.localScale.xy Transition (LeanTransformLocalScaleXY)")]
	public class LeanTransformLocalScaleXY : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The scale we will transition to.")]
			public Vector2 Scale = Vector2.one;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			public Vector2 OldScale;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || (Target.localScale.x == Scale.x && Target.localScale.y == Scale.y))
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
				OldScale = Target.localScale;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 localScale = Target.localScale;
				float t = LeanMethod.Smooth(Ease, progress);
				localScale.x = Mathf.LerpUnclamped(OldScale.x, Scale.x, t);
				localScale.y = Mathf.LerpUnclamped(OldScale.y, Scale.y, t);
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

		public static LeanState Register(Transform target, Vector2 scale, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Scale = scale;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
