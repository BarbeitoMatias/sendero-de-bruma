using UnityEngine;

public class TrailStartConvoTrigger : MonoBehaviour
{
	public bool isPlayerIn;

	private void OnTriggerEnter(Collider other)
	{
		if (other.gameObject == GameManager.instance.playerFP)
		{
			isPlayerIn = true;
		}
	}

	private void OnTriggerStay(Collider other)
	{
		if (other.gameObject == GameManager.instance.playerFP)
		{
			isPlayerIn = true;
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.gameObject == GameManager.instance.playerFP)
		{
			isPlayerIn = false;
		}
	}
}
