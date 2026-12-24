using PathCreation.Examples;
using UnityEngine;

public class TruckController : MonoBehaviour
{
	public PathFollower follower;

	private bool checkTimer;

	private float timer;

	public GameObject parentGameObject;

	private void Update()
	{
		if (checkTimer)
		{
			timer += Time.deltaTime;
			if (timer > 2f)
			{
				checkTimer = false;
				follower.enabled = true;
			}
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if (other.gameObject == GameManager.instance.rVController.gameObject)
		{
			follower.enabled = false;
			checkTimer = false;
			timer = 0f;
		}
		else if (other.gameObject == GameManager.instance.playerFP)
		{
			follower.enabled = false;
			checkTimer = false;
			timer = 0f;
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.gameObject == GameManager.instance.rVController.gameObject)
		{
			checkTimer = true;
		}
		else if (other.gameObject == GameManager.instance.playerFP)
		{
			checkTimer = true;
		}
	}

	public void Spawn()
	{
		parentGameObject.SetActive(value: true);
	}

	public void Disable()
	{
		parentGameObject.SetActive(value: false);
	}
}
