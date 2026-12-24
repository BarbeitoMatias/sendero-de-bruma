namespace Lean.Transition
{
	public enum LeanTiming
	{
		UnscaledFixedUpdate = -3,
		UnscaledLateUpdate = -2,
		UnscaledUpdate = -1,
		Default = 0,
		Update = 1,
		LateUpdate = 2,
		FixedUpdate = 3
	}
}
