using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanMoveToTop")]
	[AddComponentMenu("Lean/GUI/Lean Move To Top")]
	public class LeanMoveToTop : MonoBehaviour, IPointerDownHandler, IEventSystemHandler
	{
		public enum MoveType
		{
			ThisTransform = 0,
			TargetTransform = 1,
			ParentComponents = 2
		}

		[SerializeField]
		private MoveType move;

		[SerializeField]
		private Transform target;

		private static List<LeanMoveToTop> tempOthers = new List<LeanMoveToTop>();

		public MoveType Move
		{
			get
			{
				return move;
			}
			set
			{
				move = value;
			}
		}

		public Transform Target
		{
			get
			{
				return target;
			}
			set
			{
				target = value;
			}
		}

		public void OnPointerDown(PointerEventData eventData)
		{
			switch (move)
			{
			case MoveType.ThisTransform:
				base.transform.SetAsLastSibling();
				break;
			case MoveType.TargetTransform:
				if (target != null)
				{
					target.SetAsLastSibling();
				}
				break;
			case MoveType.ParentComponents:
				GetComponentsInParent(includeInactive: false, tempOthers);
				{
					foreach (LeanMoveToTop tempOther in tempOthers)
					{
						if (tempOther.move != MoveType.ParentComponents)
						{
							tempOther.OnPointerDown(eventData);
						}
					}
					break;
				}
			}
		}
	}
}
