using System;
using UnityEngine;
using UnityEngine.Serialization;

namespace Lean.Transition
{
	public abstract class LeanMethodWithStateAndTarget : LeanMethodWithState
	{
		[FormerlySerializedAs("Data.TargetAlias")]
		public string Alias;

		public abstract Type GetTargetType();

		public T GetAliasedTarget<T>(T current) where T : UnityEngine.Object
		{
			if (!string.IsNullOrEmpty(Alias))
			{
				UnityEngine.Object value = null;
				if (LeanTransition.CurrentAliases.TryGetValue(Alias, out value))
				{
					if (value is T)
					{
						return (T)value;
					}
					if (value is GameObject)
					{
						return ((GameObject)value).GetComponent(typeof(T)) as T;
					}
				}
			}
			return current;
		}
	}
}
