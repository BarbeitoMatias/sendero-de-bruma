using UnityEngine;

namespace Lean.Transition
{
	public abstract class LeanStateWithTarget<T> : LeanState where T : Object
	{
		public T Target;

		public override int CanFill
		{
			get
			{
				if (!(Target != null))
				{
					return 0;
				}
				return 1;
			}
		}

		public override Object GetTarget()
		{
			return Target;
		}

		public override void Fill()
		{
			if (Target != null)
			{
				FillWithTarget();
			}
		}

		public virtual void FillWithTarget()
		{
		}

		public override void Begin()
		{
			if (Target != null)
			{
				BeginWithTarget();
			}
		}

		public virtual void BeginWithTarget()
		{
		}

		public override void Update(float progress)
		{
			if (Target != null)
			{
				UpdateWithTarget(progress);
			}
		}

		public virtual void UpdateWithTarget(float progress)
		{
		}
	}
}
