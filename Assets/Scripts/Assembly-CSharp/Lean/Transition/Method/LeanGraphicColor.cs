using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanGraphicColor")]
	[AddComponentMenu("Lean/Transition/Methods/Graphic/Graphic.color Transition (LeanGraphicColor)")]
	public class LeanGraphicColor : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<Graphic>
		{
			[Tooltip("The color we will transition to.")]
			public Color Color = Color.white;

			[Tooltip("The ease method that will be used for the transition.")]
			public LeanEase Ease = LeanEase.Smooth;

			[NonSerialized]
			private Color oldColor;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill
			{
				get
				{
					if (!(Target != null) || !(Target.color != Color))
					{
						return 0;
					}
					return 1;
				}
			}

			public override void FillWithTarget()
			{
				Color = Target.color;
			}

			public override void BeginWithTarget()
			{
				oldColor = Target.color;
			}

			public override void UpdateWithTarget(float progress)
			{
				Target.color = Color.LerpUnclamped(oldColor, Color, LeanMethod.Smooth(Ease, progress));
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(Graphic);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Color, Data.Duration, Data.Ease);
		}

		public static LeanState Register(Graphic target, Color color, float duration, LeanEase ease = LeanEase.Smooth)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Color = color;
			state.Ease = ease;
			return LeanTransition.Register(state, duration);
		}
	}
}
