using UnityEngine;

public class TriggerDisableTraffic : MonoBehaviour
{
	private void OnTriggerEnter(Collider other)
	{
		if (other.gameObject.name == "Traffic")
		{
			other.gameObject.SetActive(value: false);
		}
	}
}
