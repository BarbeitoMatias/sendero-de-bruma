using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTime")]
	[AddComponentMenu("Lean/Transition/Methods/Time Transition (LeanTime)")]
	public class LeanTime : LeanMethod
	{
		public LeanTiming Update;

		public override void Register()
		{
			LeanTransition.CurrentTiming = Update;
		}
	}
}
