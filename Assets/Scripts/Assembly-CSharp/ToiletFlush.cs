using System.Collections;
using UnityEngine;

public class ToiletFlush : MonoBehaviour
{
	public GameObject player;

	private float distance;

	private Ray ray;

	private bool wait;

	private AudioSource AS;

	private void Start()
	{
		AS = GetComponent<AudioSource>();
	}

	private void Update()
	{
		if (player != null)
		{
			distance = Vector3.Distance(base.transform.position, player.transform.position);
		}
		ray = Camera.main.ScreenPointToRay(Input.mousePosition);
		if (Input.GetButtonDown("Fire1") && distance < 2.5f && Physics.Raycast(ray, out var hitInfo) && hitInfo.collider.gameObject == base.gameObject && !wait)
		{
			AS.Play();
			StartCoroutine(WaitRelease());
			wait = true;
		}
	}

	private IEnumerator WaitRelease()
	{
		yield return new WaitForSeconds(5f);
		wait = false;
	}
}
