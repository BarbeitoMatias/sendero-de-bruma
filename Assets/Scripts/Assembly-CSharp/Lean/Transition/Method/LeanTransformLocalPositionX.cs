using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformLocalPositionX")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.localPosition.x Transition (LeanTransformLocalPositionX)")]
	public class LeanTransformLocalPositionX : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The position we will transition to.")]
			public float Position;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private float oldPosition;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.localPosition.x == Position)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Position = Target.localPosition.x;
			}

			public override void BeginWithTarget()
			{
				oldPosition = Target.localPosition.x;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 localPosition = Target.localPosition;
				localPosition.x = Mathf.LerpUnclamped(oldPosition, Position, LeanMethod.Smooth(Ease, progress));
				Target.localPosition = localPosition;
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Position, Data.Duration, Data.Ease);
		}

		public static LeanState Register(Transform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Position = position;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
