using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSelectionManager")]
	[AddComponentMenu("Lean/GUI/Lean Selection Manager")]
	public class LeanSelectionManager : MonoBehaviour
	{
		[SerializeField]
		private bool forceSelection;

		[SerializeField]
		private List<Selectable> selectionHistory;

		private static List<Selectable> tempSelectables = new List<Selectable>();

		private static Selectable[] tempSelectablesArray = new Selectable[1024];

		public bool ForceSelection
		{
			get
			{
				return forceSelection;
			}
			set
			{
				forceSelection = value;
			}
		}

		public List<Selectable> SelectionHistory
		{
			get
			{
				if (selectionHistory == null)
				{
					selectionHistory = new List<Selectable>();
				}
				return selectionHistory;
			}
		}

		private bool CanSelect(Selectable selectable)
		{
			if (selectable != null && selectable.IsInteractable() && selectable.isActiveAndEnabled)
			{
				return selectable.navigation.mode != Navigation.Mode.None;
			}
			return false;
		}

		[ContextMenu("Select First Selectable")]
		public void SelectFirstSelectable()
		{
			tempSelectables.Clear();
			int num = Selectable.AllSelectablesNoAlloc(tempSelectablesArray);
			for (int i = 0; i < num; i++)
			{
				tempSelectables.Add(tempSelectablesArray[i]);
			}
			for (int num2 = SelectionHistory.Count - 1; num2 >= 0; num2--)
			{
				Selectable selectable = selectionHistory[num2];
				if (selectable != null)
				{
					if (CanSelect(selectable) && tempSelectables.Contains(selectable))
					{
						selectionHistory.RemoveRange(num2, selectionHistory.Count - num2);
						selectable.Select();
						return;
					}
				}
				else
				{
					selectionHistory.RemoveAt(num2);
				}
			}
			Selectable selectable2 = null;
			float num3 = -1f;
			for (int j = 0; j < tempSelectables.Count; j++)
			{
				Selectable selectable3 = tempSelectables[j];
				if (CanSelect(selectable3))
				{
					LeanSelectionPriority component = selectable3.GetComponent<LeanSelectionPriority>();
					float num4 = 0f;
					if (component != null)
					{
						num4 = component.Priority;
					}
					if (num4 > num3)
					{
						selectable2 = selectable3;
						num3 = num4;
					}
				}
			}
			if (selectable2 != null)
			{
				selectable2.Select();
			}
		}

		protected virtual void LateUpdate()
		{
			EventSystem current = EventSystem.current;
			if (!(current != null))
			{
				return;
			}
			GameObject gameObject = current.currentSelectedGameObject;
			if (gameObject != null)
			{
				Selectable component = gameObject.GetComponent<Selectable>();
				if (component != null)
				{
					for (int num = SelectionHistory.Count - 1; num >= 0; num--)
					{
						Selectable selectable = selectionHistory[num];
						if (selectable == null || selectable == component)
						{
							selectionHistory.RemoveAt(num);
						}
					}
					selectionHistory.Add(component);
				}
				if (!CanSelect(component))
				{
					gameObject = null;
					current.SetSelectedGameObject(null);
				}
			}
			if (LeanGui.IsDragging)
			{
				gameObject = null;
				current.SetSelectedGameObject(null);
			}
			else if (gameObject == null && ForceSelection)
			{
				SelectFirstSelectable();
				gameObject = current.currentSelectedGameObject;
			}
		}
	}
}
