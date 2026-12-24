using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformRotation")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.rotation Transition (LeanTransformRotation)")]
	public class LeanTransformRotation : LeanMethodWithStateAndTarget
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

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.rotation != Rotation))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Rotation = Target.rotation;
			}

			public override void BeginWithTarget()
			{
				oldRotation = Target.rotation;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.rotation = Quaternion.SlerpUnclamped(oldRotation, Rotation, LeanMethod.Smooth(Ease, progress));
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
