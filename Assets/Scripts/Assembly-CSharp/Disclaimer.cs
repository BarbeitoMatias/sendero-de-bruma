using System.Collections;
using UnityEngine;
using UnityEngine.SceneManagement;

public class Disclaimer : MonoBehaviour
{
	private void Start()
	{
		StartCoroutine(LoadMM());
	}

	private void Update()
	{
	}

	private IEnumerator LoadMM()
	{
		yield return new WaitForSeconds(3f);
		SceneManager.LoadScene("Gamma Correction");
	}
}
