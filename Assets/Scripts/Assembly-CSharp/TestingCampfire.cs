using UnityEngine;
using UnityEngine.SceneManagement;

public class TestingCampfire : MonoBehaviour
{
	public enum TestingState
	{
		StartAtStart = 0,
		StartAtCamp = 1
	}

	public static TestingCampfire instance;

	public bool inTestMode = true;

	public bool skipStartText;

	public TestingState testingState;

	private bool oneFrameLater;

	public GameObject playerAtCamp;

	private void Awake()
	{
		instance = this;
	}

	private void Start()
	{
		if (inTestMode)
		{
			oneFrameLater = false;
			TestingState testingState = this.testingState;
			if (testingState != TestingState.StartAtStart && testingState == TestingState.StartAtCamp)
			{
				GameManager.instance.playerFP.transform.position = playerAtCamp.transform.position;
			}
		}
	}

	private void Update()
	{
		if (!inTestMode)
		{
			return;
		}
		if (!oneFrameLater)
		{
			oneFrameLater = true;
			if (testingState != TestingState.StartAtStart)
			{
				_ = 1;
			}
		}
		if (Input.GetKeyDown(KeyCode.R) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene(SceneManager.GetActiveScene().name);
		}
	}
}
