using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTimeScale")]
	[AddComponentMenu("Lean/Transition/Methods/Time.timeScale Transition (LeanTimeScale)")]
	public class LeanTimeScale : LeanMethodWithState
	{
		[Serializable]
		public class State : LeanState
		{
			[Tooltip("The timeScale we will transition to.")]
			public float TimeScale = 1f;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private float oldTimeScale;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (Time.timeScale == TimeScale)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void Fill()
			{
				TimeScale = Time.timeScale;
			}

			public override void Begin()
			{
				oldTimeScale = Time.timeScale;
			}

			public override void Update(float progress)
			{
				Time.timeScale = Mathf.LerpUnclamped(oldTimeScale, TimeScale, LeanMethod.Smooth(Ease, progress));
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override void Register()
		{
			PreviousState = Register(Data.TimeScale, Data.Duration, Data.Ease);
		}

		public static LeanState Register(float fillAmount, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.Spawn(State.Pool);
			state.TimeScale = fillAmount;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
