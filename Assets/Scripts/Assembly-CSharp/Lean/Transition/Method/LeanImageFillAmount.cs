using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanImageFillAmount")]
	[AddComponentMenu("Lean/Transition/Methods/Image/Image.fillAmount Transition (LeanImageFillAmount)")]
	public class LeanImageFillAmount : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Image>
		{
			[Tooltip("The fillAmount we will transition to.")]
			public float FillAmount;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private float oldFillAmount;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.fillAmount == FillAmount)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				FillAmount = Target.fillAmount;
			}

			public override void BeginWithTarget()
			{
				oldFillAmount = Target.fillAmount;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.fillAmount = Mathf.LerpUnclamped(oldFillAmount, FillAmount, LeanMethod.Smooth(Ease, progress));
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(Image);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.FillAmount, Data.Duration, Data.Ease);
		}

		public static LeanState Register(Image target, float fillAmount, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.FillAmount = fillAmount;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
