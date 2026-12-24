using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanJoinDelay")]
	[AddComponentMenu("Lean/Transition/Methods/JoinDelay Transition (LeanJoinDelay)")]
	public class LeanJoinDelay : LeanMethod
	{
		public float Duration;

		public override void Register()
		{
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
			LeanDelay.Register(Duration);
			LeanTransition.CurrentQueue = LeanTransition.CurrentHead;
		}
	}
}
