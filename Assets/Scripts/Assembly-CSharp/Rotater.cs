using UnityEngine;

public class Rotater : MonoBehaviour
{
	public float Speed;

	private void Update()
	{
		base.transform.Rotate(0f, 1f * Speed, 0f, Space.Self);
	}
}
