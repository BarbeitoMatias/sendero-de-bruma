using UnityEngine;

public class HealthPickup : MonoBehaviour
{
	public GameObject model;

	public AudioSource pickupAS;

	public bool isActive = true;

	private void Start()
	{
	}

	private void Update()
	{
	}

	private void OnTriggerEnter(Collider other)
	{
		if (other.tag == "Player" && isActive)
		{
			isActive = false;
			model.SetActive(value: false);
			pickupAS.Play();
			MinigameManager.instance.HealthPickup();
		}
	}
}
