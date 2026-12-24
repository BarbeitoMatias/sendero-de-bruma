using UnityEngine;

public class ParticleCollisionChecker : MonoBehaviour
{
	private void OnParticleCollision(GameObject other)
	{
		Collider component = other.GetComponent<Collider>();
		if (component != null && !component.isTrigger)
		{
			Debug.Log(other.gameObject.name);
			if (other == GameManager.instance.watchTowerManager.wood)
			{
				GameManager.instance.watchTowerManager.gasOnWood = true;
			}
		}
	}
}
