using UnityEngine;

public class SpawnPoint : MonoBehaviour
{
	public bool inCooldown;

	public float timer;

	private void Start()
	{
	}

	private void Update()
	{
		if (inCooldown)
		{
			timer -= Time.deltaTime;
			if (timer <= 0f)
			{
				inCooldown = false;
			}
		}
	}

	public void InCoolDown()
	{
		inCooldown = true;
		timer = 10f;
	}
}
