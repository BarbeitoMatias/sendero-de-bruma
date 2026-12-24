using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformAnchoredPositionY")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.anchoredPosition.y Transition (LeanRectTransformAnchoredPositionY)")]
	public class LeanRectTransformAnchoredPositionY : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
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
					if (!(Target != null) || Target.anchoredPosition.y == Position)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Position = Target.anchoredPosition.y;
			}

			public override void BeginWithTarget()
			{
				oldPosition = Target.anchoredPosition.y;
			}

			public override void UpdateWithTarget(float progress)
			{
				Vector2 anchoredPosition = Target.anchoredPosition;
				anchoredPosition.y = Mathf.LerpUnclamped(oldPosition, Position, LeanMethod.Smooth(Ease, progress));
				Target.anchoredPosition = anchoredPosition;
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

		public static LeanState Register(RectTransform target, float position, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Position = position;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
