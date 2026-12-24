using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransformTranslate")]
	[AddComponentMenu("Lean/Transition/Methods/Transform/Transform.Translate Transition (LeanTransformTranslate)")]
	public class LeanTransformTranslate : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Transform>
		{
			[Tooltip("The amount we will translate.")]
			public Vector3 Translation;

			[Tooltip("The space we will transition in.")]
			public Space Space = Space.Self;

			[Tooltip("The space we will transition in.")]
			public Transform RelativeTo;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector3 oldTranslation;

			public static Stack<State> Pool = new Stack<State>();

			public override ConflictType Conflict => ConflictType.None;

			public override void BeginWithTarget()
			{
				oldTranslation = Vector3.zero;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector3 vector = Translation * LeanMethod.Smooth(Ease, progress);
				if (RelativeTo != null)
				{
					Target.Translate(vector - oldTranslation, RelativeTo);
				}
				else
				{
					Target.Translate(vector - oldTranslation, Space);
				}
				oldTranslation = vector;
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
			if (Data.RelativeTo != null)
			{
				PreviousState = Register(GetAliasedTarget(Data.Target), Data.Translation, Data.RelativeTo, Data.Duration, Data.Ease);
			}
			else
			{
				PreviousState = Register(GetAliasedTarget(Data.Target), Data.Translation, Data.Space, Data.Duration, Data.Ease);
			}
		}

		public static LeanState Register(Transform target, Vector3 translation, Transform relativeTo, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Translation = translation;
			state.Space = Space.Self;
			state.RelativeTo = relativeTo;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}

		public static LeanState Register(Transform target, Vector3 translation, Space space, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Translation = translation;
			state.Space = space;
			state.RelativeTo = null;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
