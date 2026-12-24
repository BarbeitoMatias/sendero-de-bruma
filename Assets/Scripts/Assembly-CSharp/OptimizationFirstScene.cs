using System.Collections;
using UnityEngine;

public class OptimizationFirstScene : MonoBehaviour
{
	public GameObject roseburg;

	private TestingFirstScene testingFirstScene;

	public GameObject truckPassbyBirdFlock;

	public GameObject batch1;

	public GameObject batch2;

	public GameObject batch3;

	public GameObject batch4;

	private void Awake()
	{
		roseburg.SetActive(value: false);
		batch1.SetActive(value: false);
		batch2.SetActive(value: false);
		batch3.SetActive(value: false);
		batch4.SetActive(value: false);
		testingFirstScene = base.gameObject.GetComponent<TestingFirstScene>();
	}

	private void Start()
	{
		if (testingFirstScene.inTestMode && testingFirstScene.testingState == TestingFirstScene.TestingState.StartInFPOutsideDiner)
		{
			roseburg.SetActive(value: true);
			batch1.SetActive(value: true);
			batch2.SetActive(value: true);
			batch3.SetActive(value: true);
			batch4.SetActive(value: true);
		}
	}

	public void DestroyTruckPassbyBirdFlock()
	{
		Object.Destroy(truckPassbyBirdFlock);
	}

	private void Update()
	{
	}

	public void LoadRoseburg()
	{
		roseburg.SetActive(value: true);
		StartCoroutine(LoadBatches());
	}

	private IEnumerator LoadBatches()
	{
		batch1.SetActive(value: true);
		yield return new WaitForSeconds(3f);
		batch2.SetActive(value: true);
		yield return new WaitForSeconds(3f);
		batch3.SetActive(value: true);
		yield return new WaitForSeconds(3f);
		batch4.SetActive(value: true);
	}
}
