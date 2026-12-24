using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanDelay")]
	[AddComponentMenu("Lean/Transition/Methods/Delay Transition (LeanDelay)")]
	public class LeanDelay : LeanMethodWithState
	{
		[Serializable]
		public class State : LeanState
		{
			public static Stack<State> Pool = new Stack<State>();

			public override void Begin()
			{
			}

			public override void Update(float progress)
			{
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override void Register()
		{
			PreviousState = Register(Data.Duration);
		}

		public static LeanState Register(float duration)
		{
			return LeanTransition.Register(LeanTransition.Spawn(State.Pool), duration);
		}
	}
}
