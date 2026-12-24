using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformLocalRotation")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.localRotation Transition (LeanTransformLocalRotation)")]
	public class LeanTransformLocalRotation : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The rotation we will transition to.")]
			public Quaternion Rotation = Quaternion.identity;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Quaternion oldRotation;

			public static Stack<State> Pool = new Stack<State>();

			public override void FillWithTarget()
			{
				Rotation = Target.localRotation;
			}

			public override void BeginWithTarget()
			{
				oldRotation = Target.localRotation;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.localRotation = Quaternion.SlerpUnclamped(oldRotation, Rotation, LeanMethod.Smooth(Ease, progress));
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Rotation, Data.Duration, Data.Ease);
		}

		public static LeanState Register(Transform target, Quaternion rotation, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Rotation = rotation;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
