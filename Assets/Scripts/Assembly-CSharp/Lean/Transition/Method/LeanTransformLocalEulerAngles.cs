using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformLocalEulerAngles")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.localEulerAngles Transition (LeanTransformLocalEulerAngles)")]
	public class LeanTransformLocalEulerAngles : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The rotation we will transition to.")]
			public Vector3 Rotation;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector3 oldRotation;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.localEulerAngles != Rotation))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Rotation = Target.localEulerAngles;
			}

			public override void BeginWithTarget()
			{
				oldRotation = Target.localEulerAngles;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 euler = Vector3.LerpUnclamped(oldRotation, Rotation, LeanMethod.Smooth(Ease, progress));
				Target.localRotation = Quaternion.Euler(euler);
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

		public static LeanState Register(Transform target, Vector3 rotation, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Rotation = rotation;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
