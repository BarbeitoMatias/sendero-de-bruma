using System.Collections;
using UnityEngine;

public class DinerTrafficManager : MonoBehaviour
{
	public GameObject[] cars;

	public void StartTraffic()
	{
		StartCoroutine(_StartTraffic());
	}

	public IEnumerator _StartTraffic()
	{
		GameObject obj = Object.Instantiate(cars[Random.Range(0, cars.Length)]);
		obj.SetActive(value: true);
		obj.name = "Traffic";
		yield return new WaitForSeconds(Random.Range(10, 40));
		StartCoroutine(_StartTraffic());
	}
}
