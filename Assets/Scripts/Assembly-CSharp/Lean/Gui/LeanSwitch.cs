using System;
using System.Collections.Generic;
using Lean.Transition;
using UnityEngine;
using UnityEngine.Events;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanSwitch")]
	[AddComponentMenu("Lean/GUI/Lean Switch")]
	public class LeanSwitch : MonoBehaviour
	{
		[Serializable]
		public class IntUnityEvent : UnityEvent<int>
		{
		}

		public static LinkedList<LeanSwitch> Instances = new LinkedList<LeanSwitch>();

		[SerializeField]
		private int state;

		[SerializeField]
		private List<LeanPlayer> states;

		[SerializeField]
		private LeanPlayer changedStateTransitions;

		[SerializeField]
		private IntUnityEvent onChangedState;

		[NonSerialized]
		private LinkedListNode<LeanSwitch> link;

		public int State
		{
			get
			{
				return state;
			}
			set
			{
				Switch(value);
			}
		}

		public List<LeanPlayer> States
		{
			get
			{
				if (states == null)
				{
					states = new List<LeanPlayer>();
				}
				return states;
			}
		}

		public LeanPlayer ChangedStateTransitions
		{
			get
			{
				if (changedStateTransitions == null)
				{
					changedStateTransitions = new LeanPlayer();
				}
				return changedStateTransitions;
			}
		}

		public IntUnityEvent OnChangedState
		{
			get
			{
				if (onChangedState == null)
				{
					onChangedState = new IntUnityEvent();
				}
				return onChangedState;
			}
		}

		public void Switch(int newState)
		{
			if (states != null && newState >= 0 && newState < states.Count && state != newState)
			{
				state = newState;
				states[state]?.Begin();
				if (changedStateTransitions != null)
				{
					changedStateTransitions.Begin();
				}
				if (onChangedState != null)
				{
					onChangedState.Invoke(state);
				}
			}
		}

		public static void SwitchAll(string name, int state)
		{
			LinkedListNode<LeanSwitch> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanSwitch value = linkedListNode.Value;
				if (value.name == name)
				{
					value.Switch(state);
				}
				linkedListNode = linkedListNode.Next;
			}
		}

		protected virtual void OnEnable()
		{
			link = Instances.AddLast(this);
		}

		protected virtual void OnDisable()
		{
			Instances.Remove(link);
			link = null;
		}
	}
}
