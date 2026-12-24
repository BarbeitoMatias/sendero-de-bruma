using System;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSelection")]
	[AddComponentMenu("Lean/GUI/Lean Selection")]
	public class LeanSelection : MonoBehaviour
	{
		[SerializeField]
		private LeanPlayer selectTransitions;

		[SerializeField]
		private LeanPlayer deselectTransitions;

		[NonSerialized]
		private bool lastSelected;

		public LeanPlayer SelectTransitions
		{
			get
			{
				if (selectTransitions == null)
				{
					selectTransitions = new LeanPlayer();
				}
				return selectTransitions;
			}
		}

		public LeanPlayer DeselectTransitions
		{
			get
			{
				if (deselectTransitions == null)
				{
					deselectTransitions = new LeanPlayer();
				}
				return deselectTransitions;
			}
		}

		protected virtual void Update()
		{
			bool flag = false;
			EventSystem current = EventSystem.current;
			if (current != null && current.currentSelectedGameObject == base.gameObject)
			{
				flag = true;
			}
			if (lastSelected == flag)
			{
				return;
			}
			if (flag)
			{
				if (selectTransitions != null)
				{
					selectTransitions.Begin();
				}
			}
			else if (deselectTransitions != null)
			{
				deselectTransitions.Begin();
			}
			lastSelected = flag;
		}
	}
}
