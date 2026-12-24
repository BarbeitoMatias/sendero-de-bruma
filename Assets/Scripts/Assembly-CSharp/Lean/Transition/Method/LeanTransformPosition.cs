using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformPosition")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.position Transition (LeanTransformPosition)")]
	public class LeanTransformPosition : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The position we will transition to.")]
			public Vector3 Position;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector3 oldPosition;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.position != Position))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Position = Target.position;
			}

			public override void BeginWithTarget()
			{
				oldPosition = Target.position;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.position = Vector3.LerpUnclamped(oldPosition, Position, LeanMethod.Smooth(Ease, progress));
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

		public static LeanState Register(Transform target, Vector3 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Position = position;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
