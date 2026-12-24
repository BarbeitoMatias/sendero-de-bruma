using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformRotate")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.Rotate Transition (LeanTransformRotate)")]
	public class LeanTransformRotate : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The amount we will rotate.")]
			public Vector3 EulerAngles;

			[Tooltip("The space we will transition in.")]
			public Space Space = Space.Self;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector3 previousEulerAngles;

			public static Stack<State> Pool = new Stack<State>();

			public override ConflictType Conflict => ConflictType.None;

			public override void BeginWithTarget()
			{
				previousEulerAngles = Vector3.zero;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 vector = EulerAngles * LeanMethod.Smooth(Ease, progress);
				Target.Rotate(vector - previousEulerAngles, Space);
				previousEulerAngles = vector;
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.EulerAngles, Data.Space, Data.Duration, Data.Ease);
		}

		public static LeanState Register(Transform target, Vector3 eulerAngles, Space space, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.EulerAngles = eulerAngles;
			state.Space = space;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
