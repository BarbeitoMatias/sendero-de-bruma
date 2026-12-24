using System;
using System.Collections.Generic;
using Lean.Transition;
using UnityEngine;
using UnityEngine.Events;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanToggle")]
	[AddComponentMenu("Lean/GUI/Lean Toggle")]
	public class LeanToggle : MonoBehaviour
	{
		public static LinkedList<LeanToggle> Instances = new LinkedList<LeanToggle>();

		[SerializeField]
		private bool on;

		[SerializeField]
		private bool turnOffSiblings;

		[SerializeField]
		private LeanPlayer onTransitions;

		[SerializeField]
		private LeanPlayer offTransitions;

		[SerializeField]
		private UnityEvent onOn;

		[SerializeField]
		private UnityEvent onOff;

		[NonSerialized]
		private LinkedListNode<LeanToggle> link;

		public bool On
		{
			get
			{
				return on;
			}
			set
			{
				Set(value);
			}
		}

		public bool TurnOffSiblings
		{
			get
			{
				return turnOffSiblings;
			}
			set
			{
				if (turnOffSiblings = value)
				{
					TurnOffSiblingsNow();
				}
			}
		}

		public LeanPlayer OnTransitions
		{
			get
			{
				if (onTransitions == null)
				{
					onTransitions = new LeanPlayer();
				}
				return onTransitions;
			}
		}

		public LeanPlayer OffTransitions
		{
			get
			{
				if (offTransitions == null)
				{
					offTransitions = new LeanPlayer();
				}
				return offTransitions;
			}
		}

		public UnityEvent OnOn
		{
			get
			{
				if (onOn == null)
				{
					onOn = new UnityEvent();
				}
				return onOn;
			}
		}

		public UnityEvent OnOff
		{
			get
			{
				if (onOff == null)
				{
					onOff = new UnityEvent();
				}
				return onOff;
			}
		}

		public void Set(bool value)
		{
			if (value)
			{
				TurnOn();
			}
			else
			{
				TurnOff();
			}
		}

		[ContextMenu("Toggle")]
		public void Toggle()
		{
			On = !On;
		}

		[ContextMenu("Turn On")]
		public void TurnOn()
		{
			if (!on)
			{
				on = true;
				TurnOnNow();
			}
		}

		[ContextMenu("Turn Off")]
		public void TurnOff()
		{
			if (on)
			{
				on = false;
				TurnOffNow();
			}
		}

		[ContextMenu("Turn Off Siblings Now")]
		public void TurnOffSiblingsNow()
		{
			Transform parent = base.transform.parent;
			if (!(parent != null))
			{
				return;
			}
			int siblingIndex = base.transform.GetSiblingIndex();
			for (int num = parent.childCount - 1; num >= 0; num--)
			{
				if (num != siblingIndex)
				{
					LeanToggle component = parent.GetChild(num).GetComponent<LeanToggle>();
					if (component != null)
					{
						component.TurnOff();
					}
				}
			}
		}

		public static bool AllOn(string name)
		{
			LinkedListNode<LeanToggle> linkedListNode = Instances.First;
			bool result = false;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanToggle value = linkedListNode.Value;
				if (value.name == name)
				{
					if (!value.on)
					{
						return false;
					}
					result = true;
				}
				linkedListNode = linkedListNode.Next;
			}
			return result;
		}

		public static bool AllOff(string name)
		{
			LinkedListNode<LeanToggle> linkedListNode = Instances.First;
			bool result = false;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanToggle value = linkedListNode.Value;
				if (value.name == name)
				{
					if (value.on)
					{
						return false;
					}
					result = true;
				}
				linkedListNode = linkedListNode.Next;
			}
			return result;
		}

		public static void SetAll(string name, bool on)
		{
			LinkedListNode<LeanToggle> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanToggle value = linkedListNode.Value;
				if (value.name == name)
				{
					value.On = on;
				}
				linkedListNode = linkedListNode.Next;
			}
		}

		public static void ToggleAll(string name)
		{
			LinkedListNode<LeanToggle> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanToggle value = linkedListNode.Value;
				if (value.name == name)
				{
					value.Toggle();
				}
				linkedListNode = linkedListNode.Next;
			}
		}

		public static void TurnOnAll(string name)
		{
			LinkedListNode<LeanToggle> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanToggle value = linkedListNode.Value;
				if (value.name == name)
				{
					value.TurnOn();
				}
				linkedListNode = linkedListNode.Next;
			}
		}

		public static void TurnOffAll(string name)
		{
			LinkedListNode<LeanToggle> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanToggle value = linkedListNode.Value;
				if (value.name == name)
				{
					value.TurnOff();
				}
				linkedListNode = linkedListNode.Next;
			}
		}

		protected virtual void TurnOnNow()
		{
			if (turnOffSiblings)
			{
				TurnOffSiblingsNow();
			}
			if (onTransitions != null)
			{
				onTransitions.Begin();
			}
			if (onOn != null)
			{
				onOn.Invoke();
			}
		}

		protected virtual void TurnOffNow()
		{
			if (offTransitions != null)
			{
				offTransitions.Begin();
			}
			if (onOff != null)
			{
				onOff.Invoke();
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
