using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanQueue")]
	[AddComponentMenu("Lean/Transition/Methods/Queue Transition (LeanQueue)")]
	public class LeanQueue : LeanMethod
	{
		[Tooltip("The next transition will only begin after this transition has finished.")]
		public LeanMethodWithState Target;

		public override void Register()
		{
			LeanTransition.CurrentQueue = ((Target != null) ? Target.PreviousState : null);
		}
	}
}
