using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Serialization;

namespace Lean.Transition
{
	[ExecuteInEditMode]
	[HelpURL("https://carloswilkes.com/Documentation/LeanTransition#LeanTransition")]
	[AddComponentMenu("Lean/Transition/Lean Transition")]
	public class LeanTransition : MonoBehaviour
	{
		public const string ComponentMenuPrefix = "Lean/Transition/";

		public const string MethodsMenuPrefix = "Lean/Transition/Methods/";

		public const string MethodsMenuSuffix = " Transition ";

		public const string HelpUrlPrefix = "https://carloswilkes.com/Documentation/LeanTransition#";

		[SerializeField]
		[FormerlySerializedAs("Timing")]
		private LeanTiming defaultTiming = LeanTiming.UnscaledUpdate;

		public static List<LeanTransition> Instances = new List<LeanTransition>();

		private static List<LeanState> unscaledUpdateStates = new List<LeanState>();

		private static List<LeanState> unscaledLateUpdateStates = new List<LeanState>();

		private static List<LeanState> unscaledFixedUpdateStates = new List<LeanState>();

		private static List<LeanState> updateStates = new List<LeanState>();

		private static List<LeanState> lateUpdateStates = new List<LeanState>();

		private static List<LeanState> fixedUpdateStates = new List<LeanState>();

		private static List<LeanMethod> tempBaseMethods = new List<LeanMethod>();

		private static List<LeanMethod> baseMethodStack = new List<LeanMethod>();

		private static Dictionary<string, Type> aliasTypePairs = new Dictionary<string, Type>();

		private static LeanState currentHead;

		private static LeanState currentQueue;

		private static LeanState defaultQueue;

		private static LeanTiming currentTiming;

		private static float currentSpeed = 1f;

		private static bool started;

		private static Dictionary<string, UnityEngine.Object> currentAliases = new Dictionary<string, UnityEngine.Object>();

		public LeanTiming DefaultTiming
		{
			get
			{
				return defaultTiming;
			}
			set
			{
				defaultTiming = value;
			}
		}

		public static LeanTiming CurrentDefaultTiming
		{
			get
			{
				if (Instances.Count > 0)
				{
					return Instances[0].defaultTiming;
				}
				return LeanTiming.Default;
			}
		}

		public static int Count => unscaledUpdateStates.Count + unscaledLateUpdateStates.Count + unscaledFixedUpdateStates.Count + updateStates.Count + lateUpdateStates.Count + fixedUpdateStates.Count;

		public static LeanState CurrentHead => currentHead;

		public static LeanState CurrentQueue
		{
			set
			{
				currentQueue = value;
			}
		}

		public static LeanTiming CurrentTiming
		{
			set
			{
				currentTiming = value;
			}
		}

		public static float CurrentSpeed
		{
			get
			{
				return currentSpeed;
			}
			set
			{
				currentSpeed = value;
			}
		}

		public static Dictionary<string, UnityEngine.Object> CurrentAliases => currentAliases;

		public static void AddAlias(string key, UnityEngine.Object obj)
		{
			currentAliases.Remove(key);
			currentAliases.Add(key, obj);
		}

		public static LeanTiming GetTiming(LeanTiming current = LeanTiming.Default)
		{
			if (current == LeanTiming.Default)
			{
				current = LeanTiming.UnscaledUpdate;
			}
			return current;
		}

		public static LeanTiming GetTimingAbs(LeanTiming current)
		{
			return (LeanTiming)Math.Abs((int)current);
		}

		public static void RequireSubmitted()
		{
			if (currentQueue != null)
			{
				Debug.LogError("You forgot to submit the last transition! " + currentQueue.GetType()?.ToString() + " - " + currentQueue.GetTarget());
				Submit();
			}
			if (baseMethodStack.Count > 0)
			{
				Debug.LogError("Failed to submit all methods.");
				Submit();
			}
		}

		public static void ResetTiming()
		{
			currentTiming = CurrentDefaultTiming;
		}

		public static void ResetQueue()
		{
			currentQueue = null;
		}

		public static void ResetSpeed()
		{
			currentSpeed = 1f;
		}

		public static void ResetState()
		{
			defaultQueue = null;
			ResetTiming();
			ResetQueue();
			ResetSpeed();
		}

		public static void Submit()
		{
			ResetState();
			baseMethodStack.Clear();
		}

		public static void BeginAllTransitions(Transform root, float speed = 1f)
		{
			ResetState();
			if (root != null)
			{
				RequireSubmitted();
				InsertTransitions(root, speed);
				Submit();
			}
		}

		public static void InsertTransitions(GameObject root, float speed = 1f, LeanState parentHead = null)
		{
			if (root != null)
			{
				InsertTransitions(root.transform, speed);
			}
		}

		public static void InsertTransitions(Transform root, float speed = 1f, LeanState parentHead = null)
		{
			if (root != null)
			{
				float num = currentSpeed;
				int count = baseMethodStack.Count;
				root.GetComponents(tempBaseMethods);
				baseMethodStack.AddRange(tempBaseMethods);
				tempBaseMethods.Clear();
				int count2 = baseMethodStack.Count;
				currentSpeed *= speed;
				if (parentHead != null)
				{
					currentHead = parentHead;
					currentQueue = parentHead;
				}
				defaultQueue = parentHead;
				for (int i = count; i < count2; i++)
				{
					baseMethodStack[i].Register();
				}
				baseMethodStack.RemoveRange(count, count2 - count);
				LeanState parentHead2 = currentHead;
				for (int j = 0; j < root.childCount; j++)
				{
					InsertTransitions(root.GetChild(j), 1f, parentHead2);
				}
				currentSpeed = num;
			}
		}

		public static Dictionary<string, Type> FindAllAliasTypePairs(Transform root)
		{
			aliasTypePairs.Clear();
			AddAliasTypePairs(root);
			return aliasTypePairs;
		}

		private static void AddAliasTypePairs(Transform root)
		{
			if (!(root != null))
			{
				return;
			}
			root.GetComponents(tempBaseMethods);
			for (int i = 0; i < tempBaseMethods.Count; i++)
			{
				LeanMethodWithStateAndTarget leanMethodWithStateAndTarget = tempBaseMethods[i] as LeanMethodWithStateAndTarget;
				if (!(leanMethodWithStateAndTarget != null))
				{
					continue;
				}
				Type targetType = leanMethodWithStateAndTarget.GetTargetType();
				string alias = leanMethodWithStateAndTarget.Alias;
				if (string.IsNullOrEmpty(alias))
				{
					continue;
				}
				Type value = null;
				if (aliasTypePairs.TryGetValue(alias, out value))
				{
					if (!(value != targetType))
					{
						continue;
					}
					if (targetType.IsSubclassOf(typeof(Component)))
					{
						if (value == typeof(GameObject))
						{
							continue;
						}
						if (value.IsSubclassOf(typeof(Component)))
						{
							aliasTypePairs[alias] = typeof(GameObject);
							continue;
						}
					}
					Debug.LogError("The (" + root.name + ") GameObject contains multiple transitions that define a target alias of (" + alias + "), but these transitions use different types (" + value?.ToString() + ") + (" + targetType?.ToString() + "). You must give them different aliases.", root);
				}
				else
				{
					aliasTypePairs.Add(alias, targetType);
				}
			}
		}

		public static T SpawnWithTarget<T, U>(Stack<T> pool, U target) where T : LeanStateWithTarget<U>, new() where U : UnityEngine.Object
		{
			T val = Spawn(pool);
			val.Target = target;
			return val;
		}

		public static T Spawn<T>(Stack<T> pool) where T : LeanState, new()
		{
			if (Instances.Count == 0)
			{
				new GameObject("LeanTransition").AddComponent<LeanTransition>();
			}
			T val = ((pool.Count > 0) ? pool.Pop() : new T());
			val.Age = -1f;
			val.Skip = false;
			val.Prev.Clear();
			val.Next.Clear();
			if (currentQueue != null)
			{
				val.BeginAfter(currentQueue);
				currentQueue = defaultQueue;
			}
			currentHead = val;
			return val;
		}

		public static LeanState Register(LeanState state, float duration)
		{
			state.Duration = duration;
			if (duration == 0f && state.Prev.Count == 0)
			{
				FinishState(state);
				if (currentHead == state)
				{
					currentHead = null;
				}
				return null;
			}
			if (currentSpeed > 0f)
			{
				state.Duration /= currentSpeed;
			}
			switch (GetTiming(currentTiming))
			{
			case LeanTiming.UnscaledFixedUpdate:
				unscaledFixedUpdateStates.Add(state);
				break;
			case LeanTiming.UnscaledLateUpdate:
				unscaledLateUpdateStates.Add(state);
				break;
			case LeanTiming.UnscaledUpdate:
				unscaledUpdateStates.Add(state);
				break;
			case LeanTiming.Update:
				updateStates.Add(state);
				break;
			case LeanTiming.LateUpdate:
				lateUpdateStates.Add(state);
				break;
			case LeanTiming.FixedUpdate:
				fixedUpdateStates.Add(state);
				break;
			}
			return state;
		}

		protected virtual void OnEnable()
		{
			Instances.Add(this);
			ResetState();
		}

		protected virtual void OnDisable()
		{
			Instances.Remove(this);
			if (Instances.Count == 0)
			{
				unscaledFixedUpdateStates.Clear();
				unscaledLateUpdateStates.Clear();
				unscaledUpdateStates.Clear();
				updateStates.Clear();
				lateUpdateStates.Clear();
				fixedUpdateStates.Clear();
			}
		}

		protected virtual void Update()
		{
			if (this == Instances[0] && Application.isPlaying && started)
			{
				UpdateAll(unscaledUpdateStates, Time.unscaledDeltaTime);
				UpdateAll(updateStates, Time.deltaTime);
			}
		}

		protected virtual void LateUpdate()
		{
			if (this == Instances[0] && Application.isPlaying)
			{
				if (started)
				{
					UpdateAll(unscaledLateUpdateStates, Time.unscaledDeltaTime);
					UpdateAll(lateUpdateStates, Time.deltaTime);
				}
				else
				{
					started = true;
				}
			}
		}

		protected virtual void FixedUpdate()
		{
			if (this == Instances[0] && Application.isPlaying && started)
			{
				UpdateAll(unscaledFixedUpdateStates, Time.fixedUnscaledDeltaTime);
				UpdateAll(fixedUpdateStates, Time.fixedDeltaTime);
			}
		}

		private void RemoveConflictsBefore(List<LeanState> states, LeanState currentState, int currentIndex)
		{
			LeanState.ConflictType conflict = currentState.Conflict;
			if (conflict == LeanState.ConflictType.None)
			{
				return;
			}
			Type type = currentState.GetType();
			UnityEngine.Object target = currentState.GetTarget();
			for (int i = 0; i < currentIndex; i++)
			{
				LeanState leanState = states[i];
				if (!leanState.Skip && leanState.GetType() == type && leanState.GetTarget() == target)
				{
					leanState.Skip = true;
					if (conflict == LeanState.ConflictType.Complete)
					{
						leanState.Update(1f);
					}
				}
			}
		}

		private void UpdateAll(List<LeanState> states, float delta)
		{
			ResetState();
			for (int num = states.Count - 1; num >= 0; num--)
			{
				LeanState leanState = states[num];
				if (leanState.Prev.Count > 0 && leanState.Duration < 0f)
				{
					float num2 = 0f - leanState.Duration;
					for (int num3 = leanState.Prev.Count - 1; num3 >= 0; num3--)
					{
						LeanState leanState2 = leanState.Prev[num3];
						if (leanState2.Remaining <= num2)
						{
							leanState2.Next.Remove(leanState);
							leanState.Prev.RemoveAt(num3);
						}
					}
				}
				if (leanState.Prev.Count == 0)
				{
					if (leanState.Age < 0f)
					{
						leanState.Age = 0f;
						RemoveConflictsBefore(states, leanState, num);
						leanState.Begin();
					}
					leanState.Age += delta;
					if (leanState.Age >= leanState.Duration)
					{
						FinishState(leanState);
						states.RemoveAt(num);
					}
					else if (!leanState.Skip)
					{
						leanState.Update(leanState.Age / leanState.Duration);
					}
				}
			}
		}

		private static void FinishState(LeanState state)
		{
			for (int num = state.Next.Count - 1; num >= 0; num--)
			{
				state.Next[num].Prev.Remove(state);
			}
			state.Next.Clear();
			if (!state.Skip)
			{
				state.Update(1f);
			}
			state.Despawn();
		}
	}
}
