using System.Collections;
using DG.Tweening;
using UnityEngine;

public class Matchbox : MonoBehaviour
{
	public bool isClosed = true;

	public Transform innerBox;

	public AudioSource matchBoxAS;

	public GameObject matchStickPrefab;

	public Transform spawnPosition;

	public bool inWait;

	private void Update()
	{
		if (GameManager.instance.itemPickUp.inHandMatchbox && !GameManager.instance.isConversing)
		{
			if (Input.GetMouseButtonDown(1) && isClosed)
			{
				innerBox.DOLocalMoveZ(-0.67f, 0.3f);
				isClosed = false;
				matchBoxAS.Play();
			}
			else if (Input.GetMouseButtonDown(1) && !isClosed)
			{
				innerBox.DOLocalMoveZ(0f, 0.3f);
				isClosed = true;
				matchBoxAS.Play();
			}
			if (Input.GetMouseButtonDown(0) && !isClosed && !inWait && !GameManager.instance.uIManager.interactableObjectUI.dot.enabled)
			{
				GameObject gameObject = Object.Instantiate(matchStickPrefab);
				gameObject.transform.position = spawnPosition.position;
				gameObject.transform.rotation = spawnPosition.rotation;
				gameObject.GetComponent<MatchStick>().flameAS.Play();
				gameObject.GetComponent<MatchStick>().flameFx.SetActive(value: true);
				gameObject.transform.parent = null;
				gameObject.AddComponent<Rigidbody>();
				gameObject.GetComponent<Rigidbody>().AddForce(GameManager.instance.fpCamera.transform.forward * 150f + GameManager.instance.fpCamera.transform.right * -50f + GameManager.instance.fpCamera.transform.up * 50f);
				StartCoroutine(LightWait());
				StartCoroutine(gameObject.GetComponent<MatchStick>().FlameEnd());
			}
		}
	}

	public IEnumerator LightWait()
	{
		inWait = true;
		yield return new WaitForSeconds(1f);
		inWait = false;
	}
}
