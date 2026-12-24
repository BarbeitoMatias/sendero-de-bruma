using UnityEngine;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanWindow")]
	[AddComponentMenu("Lean/GUI/Lean Window")]
	public class LeanWindow : LeanToggle
	{
		protected override void TurnOnNow()
		{
			base.TurnOnNow();
			LeanWindowCloser.Register(this);
		}
	}
}
