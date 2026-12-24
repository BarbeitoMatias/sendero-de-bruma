using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanCanvasGroupBlocksRaycasts")]
	[AddComponentMenu("Lean/Transition/Methods/CanvasGroup/CanvasGroup.blocksRaycasts Transition (LeanCanvasGroupBlocksRaycasts)")]
	public class LeanCanvasGroupBlocksRaycasts : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<CanvasGroup>
		{
			[Tooltip("The blocksRaycasts we will transition to.")]
			public bool BlocksRaycasts = true;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || Target.blocksRaycasts == BlocksRaycasts)
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				BlocksRaycasts = Target.blocksRaycasts;
			}

			public override void BeginWithTarget()
			{
			}

			public override void UpdateWithTarget(float progress)
			{
				if (progress == 1f)
				{
					Target.blocksRaycasts = BlocksRaycasts;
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
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.BlocksRaycasts, Data.Duration);
		}

		public static LeanState Register(CanvasGroup target, bool blocksRaycasts, float duration)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.BlocksRaycasts = blocksRaycasts;
			return LeanTransition.Register(state, duration);
		}
	}
}
