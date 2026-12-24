using System;
using System.Collections.Generic;
using UnityEngine;

namespace Lean.Transition
{
	public abstract class LeanState
	{
		public enum ConflictType
		{
			None = 0,
			Ignore = 1,
			Complete = 2
		}

		public float Duration = 1f;

		[NonSerialized]
		public float Age;

		[NonSerialized]
		public List<LeanState> Prev = new List<LeanState>();

		[NonSerialized]
		public List<LeanState> Next = new List<LeanState>();

		[NonSerialized]
		public bool Skip;

		public float Remaining
		{
			get
			{
				if (Age < 0f)
				{
					return float.PositiveInfinity;
				}
				return Duration - Age;
			}
		}

		public virtual ConflictType Conflict => ConflictType.Ignore;

		public virtual int CanFill => -1;

		public void BeginAfter(LeanState previousState)
		{
			Prev.Add(previousState);
			previousState.Next.Add(this);
		}

		public virtual UnityEngine.Object GetTarget()
		{
			return null;
		}

		public virtual void Fill()
		{
		}

		public abstract void Begin();

		public abstract void Update(float progress);

		public virtual void Despawn()
		{
		}
	}
}
