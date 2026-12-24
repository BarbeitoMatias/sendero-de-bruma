using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition.Method
{
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanPlaySound")]
	[AddComponentMenu("Lean/Transition/Methods/Play Sound Transition (LeanPlaySound)")]
	public class LeanPlaySound : LeanMethodWithStateAndTarget
	{
		[Serializable]
		public class State : LeanStateWithTarget<AudioClip>
		{
			[Range(0f, 1f)]
			public float Volume = 1f;

			public static Stack<State> Pool = new Stack<State>();

			public override int CanFill => 0;

			public override void UpdateWithTarget(float progress)
			{
				if (progress == 1f)
				{
					GameObject gameObject = new GameObject(Target.name);
					AudioSource audioSource = gameObject.AddComponent<AudioSource>();
					audioSource.clip = Target;
					audioSource.volume = Volume;
					audioSource.Play();
					UnityEngine.Object.Destroy(gameObject, Target.length);
				}
			}

			public override void Despawn()
			{
				Pool.Push(this);
			}
		}

		public State Data;

		public override Type GetTargetType()
		{
			return typeof(AudioClip);
		}

		public override void Register()
		{
			PreviousState = Register(GetAliasedTarget(Data.Target), Data.Duration, Data.Volume);
		}

		public static LeanState Register(AudioClip target, float duration, float volume = 1f)
		{
			State state = LeanTransition.SpawnWithTarget(State.Pool, target);
			state.Volume = volume;
			return LeanTransition.Register(state, duration);
		}
	}
}
