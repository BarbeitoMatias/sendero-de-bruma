using UnityEngine;
using UnityEngine.SceneManagement;

public class TestingUniversal : MonoBehaviour
{
	private void Update()
	{
		if (Input.GetKeyDown(KeyCode.Alpha1) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("EP4 Intro");
		}
		else if (Input.GetKeyDown(KeyCode.Alpha2) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("First Scene");
		}
		else if (Input.GetKeyDown(KeyCode.Alpha3) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("Trail Start");
		}
		else if (Input.GetKeyDown(KeyCode.Alpha4) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("Watchtower");
		}
		else if (Input.GetKeyDown(KeyCode.Alpha5) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("Camping");
		}
		else if (Input.GetKeyDown(KeyCode.Alpha9) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("Trail End");
		}
		else if (Input.GetKeyDown(KeyCode.Alpha0) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene("Credits Scene");
		}
	}
}
