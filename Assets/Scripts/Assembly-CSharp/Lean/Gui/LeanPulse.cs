using System;
using System.Collections.Generic;
using Lean.Transition;
using UnityEngine;
using UnityEngine.Events;

namespace Lean.Gui
{
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanPulse")]
	[AddComponentMenu("Lean/GUI/Lean Pulse")]
	public class LeanPulse : MonoBehaviour
	{
		public static LinkedList<LeanPulse> Instances = new LinkedList<LeanPulse>();

		[SerializeField]
		private int remainingPulses = -1;

		[SerializeField]
		private float remainingTime;

		[SerializeField]
		private float timeInterval = 1f;

		[SerializeField]
		private LeanTiming timing;

		[SerializeField]
		private LeanPlayer pulseTransitions;

		[SerializeField]
		private UnityEvent onPulse;

		[NonSerialized]
		private LinkedListNode<LeanPulse> link;

		public int RemainingPulses
		{
			get
			{
				return remainingPulses;
			}
			set
			{
				remainingPulses = value;
			}
		}

		public float RemainingTime
		{
			get
			{
				return remainingTime;
			}
			set
			{
				remainingTime = value;
			}
		}

		public float TimeInterval
		{
			get
			{
				return timeInterval;
			}
			set
			{
				timeInterval = value;
			}
		}

		public LeanTiming Timing
		{
			get
			{
				return timing;
			}
			set
			{
				timing = value;
			}
		}

		public LeanPlayer PulseTransitions
		{
			get
			{
				if (pulseTransitions == null)
				{
					pulseTransitions = new LeanPlayer();
				}
				return pulseTransitions;
			}
		}

		public UnityEvent OnPulse
		{
			get
			{
				if (onPulse == null)
				{
					onPulse = new UnityEvent();
				}
				return onPulse;
			}
		}

		[ContextMenu("Try Pulse")]
		public void TryPulse()
		{
			if (remainingPulses >= 0)
			{
				if (remainingPulses <= 0)
				{
					return;
				}
				remainingPulses--;
			}
			Pulse();
		}

		[ContextMenu("Pulse")]
		public void Pulse()
		{
			if (pulseTransitions != null)
			{
				pulseTransitions.Begin();
			}
			if (onPulse != null)
			{
				onPulse.Invoke();
			}
		}

		public static void TryPulseAll(string name)
		{
			LinkedListNode<LeanPulse> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanPulse value = linkedListNode.Value;
				if (value.name == name)
				{
					value.TryPulse();
				}
				linkedListNode = linkedListNode.Next;
			}
		}

		public static void PulseAll(string name)
		{
			LinkedListNode<LeanPulse> linkedListNode = Instances.First;
			for (int num = Instances.Count - 1; num >= 0; num--)
			{
				LeanPulse value = linkedListNode.Value;
				if (value.name == name)
				{
					value.Pulse();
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

		protected virtual void Update()
		{
			LeanTiming leanTiming = LeanTransition.GetTiming(timing);
			if (LeanTransition.GetTimingAbs(leanTiming) == LeanTiming.Update)
			{
				UpdatePulse((leanTiming > LeanTiming.Default) ? Time.deltaTime : Time.unscaledDeltaTime);
			}
		}

		protected virtual void LateUpdate()
		{
			LeanTiming leanTiming = LeanTransition.GetTiming(timing);
			if (LeanTransition.GetTimingAbs(leanTiming) == LeanTiming.LateUpdate)
			{
				UpdatePulse((leanTiming > LeanTiming.Default) ? Time.deltaTime : Time.unscaledDeltaTime);
			}
		}

		protected virtual void FixedUpdate()
		{
			LeanTiming leanTiming = LeanTransition.GetTiming(timing);
			if (LeanTransition.GetTimingAbs(leanTiming) == LeanTiming.FixedUpdate)
			{
				UpdatePulse((leanTiming > LeanTiming.Default) ? Time.fixedDeltaTime : Time.fixedUnscaledDeltaTime);
			}
		}

		private void UpdatePulse(float delta)
		{
			remainingTime -= delta;
			if (remainingTime <= 0f)
			{
				remainingTime = timeInterval;
				TryPulse();
			}
		}
	}
}
