using UnityEngine;

public class RVCollisionCheck : MonoBehaviour
{
	public AudioSource frontCollision;

	public AudioSource backCollision;

	private float collisionSubTimer = -1f;

	private void Update()
	{
		if (collisionSubTimer >= -1f)
		{
			collisionSubTimer -= Time.deltaTime;
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if (!other.gameObject.name.Contains("Trigger"))
		{
			if (GameManager.instance.rVController.avgRPM > 100f)
			{
				frontCollision.Play();
				CollisionSub();
			}
			else if (GameManager.instance.rVController.avgRPM < -100f)
			{
				backCollision.Play();
				CollisionSub();
			}
		}
	}

	public void CollisionSub()
	{
		if (collisionSubTimer < 0f)
		{
			if (Random.Range(0, 2) == 0)
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Collision1"));
			}
			else
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Collision2"));
			}
			collisionSubTimer = 20f;
		}
	}
}
