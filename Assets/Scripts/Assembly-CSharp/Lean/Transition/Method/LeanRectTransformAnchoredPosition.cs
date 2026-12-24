using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformAnchoredPosition")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.anchoredPosition Transition (LeanRectTransformAnchoredPosition)")]
	public class LeanRectTransformAnchoredPosition : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The position we will transition to.")]
			public Vector2 Position;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldPosition;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.anchoredPosition != Position))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Position = Target.anchoredPosition;
			}

			public override void BeginWithTarget()
			{
				oldPosition = Target.anchoredPosition;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.anchoredPosition = Vector2.LerpUnclamped(oldPosition, Position, LeanMethod.Smooth(Ease, progress));
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(RectTransform);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Position, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, Vector2 position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Position = position;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
