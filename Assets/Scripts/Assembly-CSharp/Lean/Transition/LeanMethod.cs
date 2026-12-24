using System;
using UnityEngine;

namespace Lean.Transition
{
	public abstract class LeanMethod : MonoBehaviour
	{
		public abstract void Register();

		[ContextMenu("Begin This Transition")]
		public void BeginThisTransition()
		{
			LeanTransition.RequireSubmitted();
			LeanTransition.CurrentAliases.Clear();
			Register();
			LeanTransition.Submit();
		}

		[ContextMenu("Begin All Transitions")]
		public void BeginAllTransitions()
		{
			LeanTransition.CurrentAliases.Clear();
			LeanTransition.BeginAllTransitions(base.transform);
		}

		public static float Smooth(LeanEase ease, float x)
		{
			switch (ease)
			{
			case LeanEase.Smooth:
				x = x * x * (3f - 2f * x);
				break;
			case LeanEase.Accelerate:
				x *= x;
				break;
			case LeanEase.Decelerate:
				x = 1f - x;
				x *= x;
				x = 1f - x;
				break;
			case LeanEase.Elastic:
			{
				float f = x * MathF.PI * 4f;
				float num = 1f - Mathf.Pow(x, 0.125f);
				float t = 1f - Mathf.Pow(1f - x, 8f);
				x = Mathf.LerpUnclamped(0f, 1f - Mathf.Cos(f) * num, t);
				break;
			}
			case LeanEase.Back:
				x = 1f - x;
				x = x * x * x - x * Mathf.Sin(x * MathF.PI);
				x = 1f - x;
				break;
			case LeanEase.Bounce:
				x = ((!(x < 0.36363637f)) ? ((!(x < 0.72727275f)) ? ((!(x < 0.90909094f)) ? (7.5625f * (x - 21f / 22f) * (x - 21f / 22f) + 63f / 64f) : (7.5625f * (x - 0.8181818f) * (x - 0.8181818f) + 0.9375f)) : (7.5625f * (x - 0.54545456f) * (x - 0.54545456f) + 0.75f)) : (7.5625f * x * x));
				break;
			case LeanEase.SineIn:
				return 1f - Mathf.Cos(x * MathF.PI / 2f);
			case LeanEase.SineOut:
				return Mathf.Sin(x * MathF.PI / 2f);
			case LeanEase.SineInOut:
				return (0f - (Mathf.Cos(MathF.PI * x) - 1f)) / 2f;
			case LeanEase.QuadIn:
				return SmoothQuad(x);
			case LeanEase.QuadOut:
				return 1f - SmoothQuad(1f - x);
			case LeanEase.QuadInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothQuad(2f - x * 2f) / 2f;
				}
				return SmoothQuad(x * 2f) / 2f;
			case LeanEase.CubicIn:
				return SmoothCubic(x);
			case LeanEase.CubicOut:
				return 1f - SmoothCubic(1f - x);
			case LeanEase.CubicInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothCubic(2f - x * 2f) / 2f;
				}
				return SmoothCubic(x * 2f) / 2f;
			case LeanEase.QuartIn:
				return SmoothQuart(x);
			case LeanEase.QuartOut:
				return 1f - SmoothQuart(1f - x);
			case LeanEase.QuartInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothQuart(2f - x * 2f) / 2f;
				}
				return SmoothQuart(x * 2f) / 2f;
			case LeanEase.QuintIn:
				return SmoothQuint(x);
			case LeanEase.QuintOut:
				return 1f - SmoothQuint(1f - x);
			case LeanEase.QuintInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothQuint(2f - x * 2f) / 2f;
				}
				return SmoothQuint(x * 2f) / 2f;
			case LeanEase.ExpoIn:
				return SmoothExpo(x);
			case LeanEase.ExpoOut:
				return 1f - SmoothExpo(1f - x);
			case LeanEase.ExpoInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothExpo(2f - x * 2f) / 2f;
				}
				return SmoothExpo(x * 2f) / 2f;
			case LeanEase.CircIn:
				return SmoothCirc(x);
			case LeanEase.CircOut:
				return 1f - SmoothCirc(1f - x);
			case LeanEase.CircInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothCirc(2f - x * 2f) / 2f;
				}
				return SmoothCirc(x * 2f) / 2f;
			case LeanEase.BackIn:
				return SmoothBack(x);
			case LeanEase.BackOut:
				return 1f - SmoothBack(1f - x);
			case LeanEase.BackInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothBack(2f - x * 2f) / 2f;
				}
				return SmoothBack(x * 2f) / 2f;
			case LeanEase.ElasticIn:
				return SmoothElastic(x);
			case LeanEase.ElasticOut:
				return 1f - SmoothElastic(1f - x);
			case LeanEase.ElasticInOut:
				if (!(x < 0.5f))
				{
					return 1f - SmoothElastic(2f - x * 2f) / 2f;
				}
				return SmoothElastic(x * 2f) / 2f;
			case LeanEase.BounceIn:
				return 1f - SmoothBounce(1f - x);
			case LeanEase.BounceOut:
				return SmoothBounce(x);
			case LeanEase.BounceInOut:
				if (!(x < 0.5f))
				{
					return 0.5f + SmoothBounce(x * 2f - 1f) / 2f;
				}
				return 0.5f - SmoothBounce(1f - x * 2f) / 2f;
			}
			return x;
		}

		private static float SmoothQuad(float x)
		{
			return x * x;
		}

		private static float SmoothCubic(float x)
		{
			return x * x * x;
		}

		private static float SmoothQuart(float x)
		{
			return x * x * x * x;
		}

		private static float SmoothQuint(float x)
		{
			return x * x * x * x * x;
		}

		private static float SmoothExpo(float x)
		{
			if (x != 0f)
			{
				return Mathf.Pow(2f, 10f * x - 10f);
			}
			return 0f;
		}

		private static float SmoothCirc(float x)
		{
			return 1f - Mathf.Sqrt(1f - Mathf.Pow(x, 2f));
		}

		private static float SmoothBack(float x)
		{
			return 2.70158f * x * x * x - 1.70158f * x * x;
		}

		private static float SmoothElastic(float x)
		{
			if (x != 0f)
			{
				if (x != 1f)
				{
					return (0f - Mathf.Pow(2f, 10f * x - 10f)) * Mathf.Sin((x * 10f - 10.75f) * (MathF.PI * 2f / 3f));
				}
				return 1f;
			}
			return 0f;
		}

		private static float SmoothBounce(float x)
		{
			if (x < 0.36363637f)
			{
				return 7.5625f * x * x;
			}
			if (x < 0.72727275f)
			{
				return 7.5625f * (x - 0.54545456f) * (x - 0.54545456f) + 0.75f;
			}
			if (x < 0.90909094f)
			{
				return 7.5625f * (x - 0.8181818f) * (x - 0.8181818f) + 0.9375f;
			}
			return 7.5625f * (x - 21f / 22f) * (x - 21f / 22f) + 63f / 64f;
		}
	}
}
