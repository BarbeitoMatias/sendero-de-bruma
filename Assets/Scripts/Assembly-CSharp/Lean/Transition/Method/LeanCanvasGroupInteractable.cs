using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanCanvasGroupInteractable")]
	[AddComponentMenu("Lean/Transition/Methods/CanvasGroup/CanvasGroup.interactable Transition (LeanCanvasGroupInteractable)")]
	public class LeanCanvasGroupInteractable : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<CanvasGroup>
		{
			[Tooltip("The interactable we will transition to.")]
			public bool Interactable = true;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.interactable == Interactable)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Interactable = Target.interactable;
			}

			public override void UpdateWithTarget(float progress)
			{
				if (progress == 1f)
				{
					Target.interactable = Interactable;
				}
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(CanvasGroup);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Interactable, Data.Duration);
		}

		public static LeanState Register(CanvasGroup target, bool interactable, float duration)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Interactable = interactable;
			return LeanTransition.Register(state, duration);
		}
	}
}
