using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition
{
	[Serializable]
	public class LeanPlayer
	{
		[Serializable]
		public class Alias
		{
			public string Key;

			public UnityEngine.Object Obj;

			[NonSerialized]
			public Type Type;
		}

		[Serializable]
		public class Entry
		{
			[SerializeField]
			private Transform root;

			[SerializeField]
			private float speed = -1f;

			[SerializeField]
			private List<Alias> aliases;

			public Transform Root
			{
				get
				{
					return root;
				}
				set
				{
					root = value;
				}
			}

			public float Speed
			{
				get
				{
					return speed;
				}
				set
				{
					speed = value;
				}
			}

			public List<Alias> Aliases
			{
				get
				{
					if (aliases == null)
					{
						aliases = new List<Alias>();
					}
					return aliases;
				}
			}

			public void AddAlias(string key, UnityEngine.Object obj)
			{
				foreach (Alias alias in Aliases)
				{
					if (alias.Key == key)
					{
						alias.Key = key;
						return;
					}
				}
				aliases.Add(new Alias
				{
					Key = key,
					Obj = obj
				});
			}
		}

		[SerializeField]
		private float speed = -1f;

		[SerializeField]
		private List<Transform> roots;

		[SerializeField]
		private List<string> aliases;

		[SerializeField]
		private List<UnityEngine.Object> targets;

		[SerializeField]
		private List<Entry> entries;

		private static Dictionary<string, Alias> tempAliases = new Dictionary<string, Alias>();

		public float Speed
		{
			get
			{
				return speed;
			}
			set
			{
				speed = value;
			}
		}

		public List<Entry> Entries
		{
			get
			{
				if (entries == null)
				{
					entries = new List<Entry>();
				}
				return entries;
			}
		}

		public void Validate(bool validateEntries)
		{
			if (roots != null && roots.Count > 0)
			{
				Entries.Clear();
				foreach (Transform root in roots)
				{
					if (root != null)
					{
						entries.Add(new Entry
						{
							Root = root,
							Speed = ((speed > 0f) ? speed : (-1f))
						});
					}
				}
				roots.Clear();
			}
			if (Entries.Count == 0)
			{
				entries.Add(new Entry());
			}
			if (aliases != null && aliases.Count > 0 && targets != null && targets.Count > 0)
			{
				int num = Math.Min(aliases.Count, targets.Count);
				for (int i = 0; i < num; i++)
				{
					foreach (Entry entry in Entries)
					{
						entry.AddAlias(aliases[i], targets[i]);
					}
				}
				aliases.Clear();
				targets.Clear();
			}
			if (!validateEntries)
			{
				return;
			}
			foreach (Entry entry2 in Entries)
			{
				if (entry2 == null)
				{
					continue;
				}
				Dictionary<string, Type> dictionary = LeanTransition.FindAllAliasTypePairs(entry2.Root);
				foreach (Alias alias in entry2.Aliases)
				{
					tempAliases.Add(alias.Key, alias);
				}
				entry2.Aliases.Clear();
				foreach (KeyValuePair<string, Type> item in dictionary)
				{
					if (tempAliases.TryGetValue(item.Key, out var value))
					{
						value.Type = item.Value;
						entry2.Aliases.Add(value);
					}
					else
					{
						entry2.Aliases.Add(new Alias
						{
							Key = item.Key,
							Type = item.Value
						});
					}
				}
				tempAliases.Clear();
			}
		}

		public void Begin()
		{
			Validate(validateEntries: false);
			if (entries == null)
			{
				return;
			}
			LeanTransition.CurrentAliases.Clear();
			foreach (Entry entry in entries)
			{
				foreach (Alias alias in entry.Aliases)
				{
					LeanTransition.AddAlias(alias.Key, alias.Obj);
				}
				LeanTransition.BeginAllTransitions(entry.Root, entry.Speed);
			}
		}
	}
}
