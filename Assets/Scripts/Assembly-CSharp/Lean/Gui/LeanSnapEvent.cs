using UnityEngine;
using UnityEngine.Events;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(LeanSnap))]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSnapEvent")]
	[AddComponentMenu("Lean/GUI/Lean Snap Event")]
	public class LeanSnapEvent : MonoBehaviour
	{
		[SerializeField]
		private Vector2Int position;

		[SerializeField]
		private UnityEvent onAction;

		public Vector2Int Position
		{
			get
			{
				return position;
			}
			set
			{
				position = value;
			}
		}

		public UnityEvent OnAction
		{
			get
			{
				if (onAction == null)
				{
					onAction = new UnityEvent();
				}
				return onAction;
			}
		}
	}
}
