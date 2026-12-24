using UnityEngine;

public class TestingMainMenu : MonoBehaviour
{
	public static TestingMainMenu instance;

	public bool inTestMode = true;

	private void Awake()
	{
		instance = this;
	}
}
