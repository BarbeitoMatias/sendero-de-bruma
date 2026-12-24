using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanRectTransformSetAsLastSibling")]
	[AddComponentMenu("Lean/Transition/Methods/RectTransform/RectTransform.SetAsLastSibling Transition (LeanRectTransformSetAsLastSibling)")]
	public class LeanRectTransformSetAsLastSibling : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<RectTransform>
		{
			public static Stack<State> Pool = new Stack<State>();

			public override void UpdateWithTarget(float progress)
			{
				if (progress == 1f)
				{
					Target.SetAsLastSibling();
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
			return typeof(RectTransform);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Duration);
		}

		public static LeanState Register(RectTransform target, float duration)
		{
			return LeanTransition.Register(LeanTransition.SpawnWithTarget(State.Pool, target), duration);
		}
	}
}
