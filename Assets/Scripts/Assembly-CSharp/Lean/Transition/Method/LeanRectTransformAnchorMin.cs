using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformAnchorMin")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.anchorMin Transition (LeanRectTransformAnchorMin)")]
	public class LeanRectTransformAnchorMin : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The anchorMin we will transition to.")]
			public Vector2 AnchorMin;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldAnchorMin;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.anchorMin != AnchorMin))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				AnchorMin = Target.anchorMin;
			}

			public override void BeginWithTarget()
			{
				oldAnchorMin = Target.anchorMin;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.anchorMin = Vector2.LerpUnclamped(oldAnchorMin, AnchorMin, LeanMethod.Smooth(Ease, progress));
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.AnchorMin, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, Vector2 anchorMin, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.AnchorMin = anchorMin;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
