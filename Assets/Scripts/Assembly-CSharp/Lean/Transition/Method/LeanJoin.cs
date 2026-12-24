using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanJoin")]
	[AddComponentMenu("Lean/Transition/Methods/Join Transition (LeanJoin)")]
	public class LeanJoin : LeanMethod
	{
		public float Delay;

		public override void Register()
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
		}
	}
}
