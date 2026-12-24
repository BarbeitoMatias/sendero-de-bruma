using UnityEngine;
using UnityEngine.Events;

public class OnTrigger : MonoBehaviour
{
	public GameObject enterGameObject;

	public UnityEvent triggerEvent;

	public UnityEvent triggerEventExit;

	public UnityEvent triggerEventStay;

	public bool onlyOnce;

	private bool entered;

	private void OnTriggerEnter(Collider other)
	{
		if (other.gameObject == enterGameObject && !entered)
		{
			entered = true;
			triggerEvent.Invoke();
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.gameObject == enterGameObject && entered)
		{
			if (!onlyOnce)
			{
				entered = false;
			}
			triggerEventExit.Invoke();
		}
	}

	private void OnTriggerStay(Collider other)
	{
		if (other.gameObject == enterGameObject)
		{
			triggerEventStay.Invoke();
		}
	}
}
