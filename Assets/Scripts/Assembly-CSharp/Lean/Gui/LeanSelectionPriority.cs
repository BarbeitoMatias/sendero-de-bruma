using UnityEngine;
using UnityEngine.UI;

namespace Lean.Gui
{
	[RequireComponent(typeof(Selectable))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSelectionPriority")]
	[AddComponentMenu("Lean/GUI/Lean Selection Priority")]
	public class LeanSelectionPriority : MonoBehaviour
	{
		[SerializeField]
		private float priority = 100f;

		public float Priority
		{
			get
			{
				return priority;
			}
			set
			{
				priority = value;
			}
		}
	}
}
