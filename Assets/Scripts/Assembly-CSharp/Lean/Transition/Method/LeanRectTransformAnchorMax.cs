using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformAnchorMax")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.anchorMax Transition (LeanRectTransformAnchorMax)")]
	public class LeanRectTransformAnchorMax : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			[Tooltip("The anchorMax we will transition to.")]
			public Vector2 AnchorMax;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Vector2 oldAnchorMax;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.anchorMax != AnchorMax))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				AnchorMax = Target.anchorMax;
			}

			public override void BeginWithTarget()
			{
				oldAnchorMax = Target.anchorMax;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.anchorMax = Vector2.LerpUnclamped(oldAnchorMax, AnchorMax, LeanMethod.Smooth(Ease, progress));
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.AnchorMax, Data.Duration, Data.Ease);
		}

		public static LeanState Register(RectTransform target, Vector2 anchorMax, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.AnchorMax = anchorMax;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
