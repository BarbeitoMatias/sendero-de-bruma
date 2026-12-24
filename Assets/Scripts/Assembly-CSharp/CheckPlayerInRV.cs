using UnityEngine;

public class CheckPlayerInRV : MonoBehaviour
{
	public bool inside;

	private void OnTriggerEnter(Collider other)
	{
		if (other.tag == "Player")
		{
			if (inside)
			{
				GameManager.instance.rVController.playerInsideRV = true;
			}
			else
			{
				GameManager.instance.rVController.playerInsideRV = false;
			}
		}
	}
}
