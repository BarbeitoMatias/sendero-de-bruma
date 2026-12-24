using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanJoinInsert")]
	[AddComponentMenu("Lean/Transition/Methods/JoinInsert Transition (LeanJoinInsert)")]
	public class LeanJoinInsert : LeanMethod
	{
		public Transform Target;

		public float Speed = 1f;

		public override void Register()
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanTransition.InsertTransitions(Target);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
		}
	}
}
