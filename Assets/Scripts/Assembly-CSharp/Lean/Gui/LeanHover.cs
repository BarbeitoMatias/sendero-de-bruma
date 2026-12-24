using System;
using System.Collections.Generic;
using Lean.Transition;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanHover")]
	[AddComponentMenu("Lean/GUI/Lean Hover")]
	public class LeanHover : MonoBehaviour, IPointerEnterHandler, IEventSystemHandler, IPointerExitHandler
	{
		[SerializeField]
		private bool multiEnter;

		[SerializeField]
		private bool multiExit;

		[SerializeField]
		private LeanPlayer enterTransitions;

		[SerializeField]
		private LeanPlayer exitTransitions;

		[SerializeField]
		private UnityEvent onEnter;

		[SerializeField]
		private UnityEvent onExit;

		[NonSerialized]
		private List<int> enteredPointers = new List<int>();

		public bool MultiEnter
		{
			get
			{
				return multiEnter;
			}
			set
			{
				multiEnter = value;
			}
		}

		public bool MultiExit
		{
			get
			{
				return multiExit;
			}
			set
			{
				multiExit = value;
			}
		}

		public LeanPlayer EnterTransitions
		{
			get
			{
				if (enterTransitions == null)
				{
					enterTransitions = new LeanPlayer();
				}
				return enterTransitions;
			}
		}

		public LeanPlayer ExitTransitions
		{
			get
			{
				if (exitTransitions == null)
				{
					exitTransitions = new LeanPlayer();
				}
				return exitTransitions;
			}
		}

		public UnityEvent OnEnter
		{
			get
			{
				if (onEnter == null)
				{
					onEnter = new UnityEvent();
				}
				return onEnter;
			}
		}

		public UnityEvent OnExit
		{
			get
			{
				if (onExit == null)
				{
					onExit = new UnityEvent();
				}
				return onExit;
			}
		}

		public void OnPointerEnter(PointerEventData eventData)
		{
			if (eventData.button != PointerEventData.InputButton.Left)
			{
				return;
			}
			enteredPointers.Add(eventData.pointerId);
			if (MultiEnter || enteredPointers.Count <= 1)
			{
				if (enterTransitions != null)
				{
					enterTransitions.Begin();
				}
				if (onEnter != null)
				{
					onEnter.Invoke();
				}
			}
		}

		public void OnPointerExit(PointerEventData eventData)
		{
			if (enteredPointers.Remove(eventData.pointerId) && (MultiExit || enteredPointers.Count <= 0))
			{
				if (exitTransitions != null)
				{
					exitTransitions.Begin();
				}
				if (onExit != null)
				{
					onExit.Invoke();
				}
			}
		}
	}
}
