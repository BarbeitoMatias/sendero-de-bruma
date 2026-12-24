using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanInsert")]
	[AddComponentMenu("Lean/Transition/Methods/Insert Transition (LeanInsert)")]
	public class LeanInsert : LeanMethod
	{
		public Transform Target;

		public override void Register()
		{
			LeanTransition.InsertTransitions(Target);
		}
	}
}
