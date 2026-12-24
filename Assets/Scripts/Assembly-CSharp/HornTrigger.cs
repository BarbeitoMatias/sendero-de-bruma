using UnityEngine;

public class HornTrigger : MonoBehaviour
{
	public AudioSource AS;

	private GameObject rv;

	private void Start()
	{
		rv = GameManager.instance.rVController.gameObject;
	}

	private void OnTriggerEnter(Collider other)
	{
		if (other.tag == "Player" || other.gameObject == rv)
		{
			AS.Play();
			MonoBehaviour.print("entered");
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.tag == "Player" || other.gameObject == rv)
		{
			AS.Stop();
			MonoBehaviour.print("left");
		}
	}
}
