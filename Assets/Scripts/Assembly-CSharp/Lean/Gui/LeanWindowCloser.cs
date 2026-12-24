using System.Collections.Generic;
using Lean.Common;
using UnityEngine;

namespace Lean.Gui
{
	[ExecuteInEditMode]
	[HelpURL("http://carloswilkes.github.io/Documentation/LeanGUI#LeanWindowCloser")]
	[AddComponentMenu("Lean/GUI/Lean Window Closer")]
	public class LeanWindowCloser : MonoBehaviour
	{
		public static List<LeanWindowCloser> Instances = new List<LeanWindowCloser>();

		[SerializeField]
		private KeyCode closeKey = KeyCode.Escape;

		[SerializeField]
		private LeanWindow emptyWindow;

		[SerializeField]
		private List<LeanWindow> windowOrder;

		public KeyCode CloseKey
		{
			get
			{
				return closeKey;
			}
			set
			{
				closeKey = value;
			}
		}

		public LeanWindow EmptyWindow
		{
			get
			{
				return emptyWindow;
			}
			set
			{
				emptyWindow = value;
			}
		}

		public List<LeanWindow> WindowOrder
		{
			get
			{
				if (windowOrder == null)
				{
					windowOrder = new List<LeanWindow>();
				}
				return windowOrder;
			}
		}

		public static void Register(LeanWindow window)
		{
			if (Instances.Count > 0 && window != null)
			{
				Instances[0].RegisterNow(window);
			}
		}

		[ContextMenu("Close All")]
		public void CloseAll()
		{
			for (int num = WindowOrder.Count - 1; num >= 0; num--)
			{
				LeanWindow leanWindow = windowOrder[num];
				if (leanWindow != null && leanWindow.On)
				{
					leanWindow.TurnOff();
				}
			}
			windowOrder.Clear();
		}

		[ContextMenu("Close Top Most")]
		public void CloseTopMost()
		{
			for (int num = WindowOrder.Count - 1; num >= 0; num--)
			{
				LeanWindow leanWindow = windowOrder[num];
				windowOrder.RemoveAt(num);
				if (leanWindow != null && leanWindow.On)
				{
					leanWindow.TurnOff();
					return;
				}
			}
			if (emptyWindow != null)
			{
				emptyWindow.TurnOn();
			}
		}

		protected virtual void OnEnable()
		{
			Instances.Add(this);
		}

		protected virtual void OnDisable()
		{
			Instances.Remove(this);
		}

		protected virtual void Update()
		{
			if (this == Instances[0] && LeanInput.GetDown(CloseKey))
			{
				CloseTopMost();
			}
		}

		private void RegisterNow(LeanWindow window)
		{
			WindowOrder.Remove(window);
			windowOrder.Add(window);
		}
	}
}
