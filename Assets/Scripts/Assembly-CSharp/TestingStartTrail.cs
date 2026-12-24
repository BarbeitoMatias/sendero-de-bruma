using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.SceneManagement;

public class TestingStartTrail : MonoBehaviour
{
	public enum TestingState
	{
		StartAtStart = 0,
		StartInFP = 1
	}

	public static TestingStartTrail instance;

	public bool inTestMode = true;

	public bool skipStartText;

	public TestingState testingState;

	public Transform rvParkedPos;

	public Transform playerTrailPos;

	private bool oneFrameLater;

	public AudioMixer mixer;

	private void Start()
	{
		instance = this;
		if (inTestMode)
		{
			oneFrameLater = false;
			TestingState testingState = this.testingState;
			if (testingState != TestingState.StartAtStart && testingState == TestingState.StartInFP)
			{
				GameManager.instance.rVController.transform.position = rvParkedPos.position;
				GameManager.instance.rVController.transform.rotation = rvParkedPos.rotation;
				GameManager.instance.rVController.rvState = RVController.RVState.GotUp;
				GameManager.instance.rVController.TurnOffLights();
				GameManager.instance.playerDrive.SetActive(value: false);
				GameManager.instance.playerFP.transform.parent = GameManager.instance.rVController.transform.parent;
				GameManager.instance.playerFP.SetActive(value: true);
				GameManager.instance.playerFP.transform.position = playerTrailPos.position;
				GameManager.instance.playerFP.transform.rotation = playerTrailPos.rotation;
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
			TestingState testingState = this.testingState;
			if (testingState != TestingState.StartAtStart && testingState == TestingState.StartInFP)
			{
				GameManager.instance.uIManager.StopAllCoroutines();
				GameManager.instance.uIManager.trailIntroText.StopAllCoroutines();
				GameManager.instance.uIManager.trailIntroText.gameObject.SetActive(value: false);
				StartCoroutine(GameManager.instance.uIManager.FadeIn());
				GameManager.instance.uIManager.controlsText.text = "";
				GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
				GameManager.instance.rVController.isCloseToDestination = true;
			}
		}
		if (Input.GetKeyDown(KeyCode.R) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			SceneManager.LoadScene(SceneManager.GetActiveScene().name);
		}
		if (Input.GetKeyDown(KeyCode.Q) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			StartCoroutine(GameManager.instance.rVController.OpenDoor());
		}
		if (Input.GetKeyDown(KeyCode.H) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			mixer.SetFloat("Ambience", 0f);
			MonoBehaviour.print("amb set high");
		}
		else if (Input.GetKeyDown(KeyCode.L) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			mixer.SetFloat("Ambience", -40f);
			MonoBehaviour.print("amb set low");
		}
		if (Input.GetKeyDown(KeyCode.Z) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.uIManager.StartDialogue("DinerStart");
			GameManager.instance.ShowCursor();
		}
		if (Input.GetKeyDown(KeyCode.H) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.itemPickUp.TakeFlashLight();
		}
	}
}
