using UnityEngine;
using UnityEngine.Audio;
using UnityEngine.SceneManagement;

public class TestingFirstScene : MonoBehaviour
{
	public enum TestingState
	{
		StartAtStart = 0,
		StartInRVOutsideDiner = 1,
		StartInFPOutsideDiner = 2
	}

	public bool inTestMode = true;

	public TestingState testingState;

	public Transform rvDinerPos;

	public Transform rvParkedPos;

	public Transform playerDinerPos;

	private bool oneFrameLater;

	public AudioMixer mixer;

	private void Start()
	{
		if (inTestMode)
		{
			oneFrameLater = false;
			switch (testingState)
			{
			case TestingState.StartInRVOutsideDiner:
				GameManager.instance.rVController.transform.position = rvDinerPos.position;
				GameManager.instance.rVController.transform.rotation = rvDinerPos.rotation;
				break;
			case TestingState.StartInFPOutsideDiner:
				GameManager.instance.rVController.transform.position = rvParkedPos.position;
				GameManager.instance.rVController.transform.rotation = rvParkedPos.rotation;
				GameManager.instance.rVController.rvState = RVController.RVState.GotUp;
				GameManager.instance.rVController.TurnOffLights();
				GameManager.instance.playerDrive.SetActive(value: false);
				GameManager.instance.playerFP.transform.parent = GameManager.instance.rVController.transform.parent;
				GameManager.instance.playerFP.SetActive(value: true);
				GameManager.instance.playerFP.transform.position = playerDinerPos.position;
				GameManager.instance.playerFP.transform.rotation = playerDinerPos.rotation;
				break;
			case TestingState.StartAtStart:
				break;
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
			switch (testingState)
			{
			case TestingState.StartInFPOutsideDiner:
				GameManager.instance.uIManager.controlsText.text = "";
				GameManager.instance.dinerManager.dinerState = DinerManager.DinerState.PlayerOutside;
				GameManager.instance.audioMixer.SetFloat("Ambience", 0f);
				GameManager.instance.rVController.isCloseToDestination = true;
				break;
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
		if (Input.GetKeyDown(KeyCode.B) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)))
		{
			GameManager.instance.dinerManager.BadGuyHides();
		}
	}
}
