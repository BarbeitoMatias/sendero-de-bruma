using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanEvent")]
	[AddComponentMenu("Lean/Transition/Methods/Event Transition (LeanEvent)")]
	public class LeanEvent : LeanMethodWithState
	{
		[Serializable]
		public class State : LeanState
		{
			[Tooltip("The event that will be invoked.")]
			public UnityEvent Event;

			[NonSerialized]
			public Action Action;

			public static Stack<State> Pool = new Stack<State>();

			public override ConflictType Conflict => ConflictType.None;

			public override void Begin()
			{
			}

			public override void Update(float progress)
			{
				if (progress == 1f)
				{
					if (Event != null)
					{
						Event.Invoke();
					}
					if (Action != null)
					{
						Action();
					}
				}
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override void Register()
		{
			PreviousState = Register(Data.Event, Data.Duration);
		}

		public static LeanState Register(Action action, float duration)
		{
			State state = LeanTransition.Spawn(State.Pool);
			state.Action = action;
			state.Event = null;
			return LeanTransition.Register(state, duration);
		}

		public static LeanState Register(UnityEvent action, float duration)
		{
			State state = LeanTransition.Spawn(State.Pool);
			state.Action = null;
			state.Event = action;
			return LeanTransition.Register(state, duration);
		}
	}
}
