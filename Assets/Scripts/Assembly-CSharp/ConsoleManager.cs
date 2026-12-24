using System.Collections;
using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class ConsoleManager : MonoBehaviour
{
	public GameObject contentParent;

	public TMP_InputField currentCursor;

	public TMP_InputField originalCursor;

	public GameObject currentCursorPrefab;

	public GameObject availablePrefab;

	public GameObject commandNotRecognisedPrefab;

	public GameObject noUpdatePrefab;

	public GameObject updates3Prefab;

	public GameObject updates123Prefab;

	public GameObject packageVersionPrefab;

	public GameObject packageBeforeupdatePrefab;

	public GameObject packageAfterupdatePrefab;

	public GameObject enterCodePrefab;

	public GameObject invalidCodePrefab;

	public GameObject packageFoundPrefab;

	public GameObject serviceablePrefab;

	public GameObject busyPrefab;

	public GameObject enterActiveLinePrefab;

	public GameObject lineNotAvailablePrefab;

	public GameObject updated10Prefab;

	public GameObject updated30Prefab;

	public GameObject updated50Prefab;

	public GameObject updated100Prefab;

	public GameObject updateDonePrefab;

	public bool hasUpdated;

	public bool lookingForPackageCode;

	public bool lookingForFreeLines;

	private List<GameObject> addedGameObjects = new List<GameObject>();

	public AudioSource consoleError;

	public AudioSource consoleSuccess;

	public Scrollbar scrollB;

	private void Start()
	{
		originalCursor = currentCursor;
	}

	public void OpenConsole()
	{
		currentCursor = originalCursor;
		currentCursor.ActivateInputField();
		currentCursor.readOnly = false;
		currentCursor.text = "";
	}

	public void Update()
	{
		if (Input.GetKeyDown(KeyCode.Return) && currentCursor.isActiveAndEnabled && currentCursor.text != "")
		{
			CommandEntered();
		}
	}

	public void ResetConsole()
	{
		currentCursor.readOnly = true;
		foreach (GameObject addedGameObject in addedGameObjects)
		{
			addedGameObject.SetActive(value: false);
		}
		addedGameObjects = new List<GameObject>();
	}

	public void CommandEntered()
	{
		if (currentCursor.text.ToUpper() == "HELP")
		{
			lookingForPackageCode = false;
			currentCursor.readOnly = true;
			GameObject gameObject = Object.Instantiate(availablePrefab);
			gameObject.transform.parent = contentParent.transform;
			gameObject.transform.localScale = Vector3.one;
			gameObject.transform.localPosition = new Vector3(gameObject.transform.localPosition.x, gameObject.transform.localPosition.y, 0f);
			addedGameObjects.Add(gameObject);
			gameObject.SetActive(value: true);
			GameObject gameObject2 = Object.Instantiate(currentCursorPrefab);
			gameObject2.transform.parent = contentParent.transform;
			gameObject2.transform.localScale = Vector3.one;
			gameObject2.transform.localPosition = new Vector3(gameObject2.transform.localPosition.x, gameObject2.transform.localPosition.y, 0f);
			addedGameObjects.Add(gameObject2);
			gameObject2.SetActive(value: true);
			currentCursor = gameObject2.GetComponentInChildren<TMP_InputField>();
			currentCursor.ActivateInputField();
		}
		else if (currentCursor.text.ToUpper() == "CHKUPD")
		{
			lookingForPackageCode = false;
			if (GameManager.instance.watchTowerManager.seq != WatchTowerManager.Seq.Seq7)
			{
				currentCursor.readOnly = true;
				GameObject gameObject3 = Object.Instantiate(noUpdatePrefab);
				gameObject3.transform.parent = contentParent.transform;
				gameObject3.transform.localScale = Vector3.one;
				gameObject3.transform.localPosition = new Vector3(gameObject3.transform.localPosition.x, gameObject3.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject3);
				gameObject3.SetActive(value: true);
				GameObject gameObject4 = Object.Instantiate(currentCursorPrefab);
				gameObject4.transform.parent = contentParent.transform;
				gameObject4.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject4);
				gameObject4.SetActive(value: true);
				gameObject4.transform.localPosition = new Vector3(gameObject4.transform.localPosition.x, gameObject4.transform.localPosition.y, 0f);
				currentCursor = gameObject4.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
				consoleError.Play();
			}
			else
			{
				StartCoroutine(CheckingUpdates());
			}
		}
		else if (currentCursor.text.ToUpper() == "CHKVER")
		{
			lookingForPackageCode = false;
			if (hasUpdated)
			{
				currentCursor.readOnly = true;
				GameObject gameObject5 = Object.Instantiate(packageAfterupdatePrefab);
				gameObject5.transform.parent = contentParent.transform;
				gameObject5.transform.localScale = Vector3.one;
				gameObject5.transform.localPosition = new Vector3(gameObject5.transform.localPosition.x, gameObject5.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject5);
				gameObject5.SetActive(value: true);
				GameObject gameObject6 = Object.Instantiate(currentCursorPrefab);
				gameObject6.transform.parent = contentParent.transform;
				gameObject6.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject6);
				gameObject6.SetActive(value: true);
				gameObject6.transform.localPosition = new Vector3(gameObject6.transform.localPosition.x, gameObject6.transform.localPosition.y, 0f);
				currentCursor = gameObject6.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
			}
			else
			{
				currentCursor.readOnly = true;
				GameObject gameObject7 = Object.Instantiate(packageBeforeupdatePrefab);
				gameObject7.transform.parent = contentParent.transform;
				gameObject7.transform.localScale = Vector3.one;
				gameObject7.transform.localPosition = new Vector3(gameObject7.transform.localPosition.x, gameObject7.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject7);
				gameObject7.SetActive(value: true);
				GameObject gameObject8 = Object.Instantiate(currentCursorPrefab);
				gameObject8.transform.parent = contentParent.transform;
				gameObject8.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject8);
				gameObject8.SetActive(value: true);
				gameObject8.transform.localPosition = new Vector3(gameObject8.transform.localPosition.x, gameObject8.transform.localPosition.y, 0f);
				currentCursor = gameObject8.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
			}
			consoleSuccess.Play();
		}
		else if (currentCursor.text.ToUpper() == "UPDATE")
		{
			if (GameManager.instance.watchTowerManager.seq != WatchTowerManager.Seq.Seq7)
			{
				currentCursor.readOnly = true;
				GameObject gameObject9 = Object.Instantiate(noUpdatePrefab);
				gameObject9.transform.parent = contentParent.transform;
				gameObject9.transform.localScale = Vector3.one;
				gameObject9.transform.localPosition = new Vector3(gameObject9.transform.localPosition.x, gameObject9.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject9);
				gameObject9.SetActive(value: true);
				GameObject gameObject10 = Object.Instantiate(currentCursorPrefab);
				gameObject10.transform.parent = contentParent.transform;
				gameObject10.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject10);
				gameObject10.SetActive(value: true);
				gameObject10.transform.localPosition = new Vector3(gameObject10.transform.localPosition.x, gameObject10.transform.localPosition.y, 0f);
				currentCursor = gameObject10.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
				lookingForPackageCode = false;
				consoleError.Play();
			}
			else
			{
				currentCursor.readOnly = true;
				GameObject gameObject11 = Object.Instantiate(enterCodePrefab);
				gameObject11.transform.parent = contentParent.transform;
				gameObject11.transform.localScale = Vector3.one;
				gameObject11.transform.localPosition = new Vector3(gameObject11.transform.localPosition.x, gameObject11.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject11);
				gameObject11.SetActive(value: true);
				GameObject gameObject12 = Object.Instantiate(currentCursorPrefab);
				gameObject12.transform.parent = contentParent.transform;
				gameObject12.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject12);
				gameObject12.SetActive(value: true);
				gameObject12.transform.localPosition = new Vector3(gameObject12.transform.localPosition.x, gameObject12.transform.localPosition.y, 0f);
				currentCursor = gameObject12.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
				lookingForPackageCode = true;
			}
		}
		else if (currentCursor.text.ToUpper() == "EXIT")
		{
			lookingForPackageCode = false;
			GameManager.instance.uIManager.computerManager.CloseTerminalWindow();
		}
		else if (lookingForPackageCode)
		{
			if (currentCursor.text.ToUpper() == "4346084")
			{
				lookingForPackageCode = false;
				StartCoroutine(PackageFound());
			}
			else
			{
				currentCursor.readOnly = true;
				GameObject gameObject13 = Object.Instantiate(invalidCodePrefab);
				gameObject13.transform.parent = contentParent.transform;
				gameObject13.transform.localScale = Vector3.one;
				gameObject13.transform.localPosition = new Vector3(gameObject13.transform.localPosition.x, gameObject13.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject13);
				gameObject13.SetActive(value: true);
				GameObject gameObject14 = Object.Instantiate(currentCursorPrefab);
				gameObject14.transform.parent = contentParent.transform;
				gameObject14.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject14);
				gameObject14.SetActive(value: true);
				gameObject14.transform.localPosition = new Vector3(gameObject14.transform.localPosition.x, gameObject14.transform.localPosition.y, 0f);
				currentCursor = gameObject14.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
				consoleError.Play();
			}
		}
		else if (lookingForFreeLines)
		{
			if (currentCursor.text == "5487")
			{
				StartCoroutine(Updating());
			}
			else
			{
				currentCursor.readOnly = true;
				GameObject gameObject15 = Object.Instantiate(lineNotAvailablePrefab);
				gameObject15.transform.parent = contentParent.transform;
				gameObject15.transform.localScale = Vector3.one;
				gameObject15.transform.localPosition = new Vector3(gameObject15.transform.localPosition.x, gameObject15.transform.localPosition.y, 0f);
				addedGameObjects.Add(gameObject15);
				gameObject15.SetActive(value: true);
				GameObject gameObject16 = Object.Instantiate(currentCursorPrefab);
				gameObject16.transform.parent = contentParent.transform;
				gameObject16.transform.localScale = Vector3.one;
				addedGameObjects.Add(gameObject16);
				gameObject16.SetActive(value: true);
				gameObject16.transform.localPosition = new Vector3(gameObject16.transform.localPosition.x, gameObject16.transform.localPosition.y, 0f);
				currentCursor = gameObject16.GetComponentInChildren<TMP_InputField>();
				currentCursor.ActivateInputField();
				consoleError.Play();
			}
		}
		else
		{
			currentCursor.readOnly = true;
			GameObject gameObject17 = Object.Instantiate(commandNotRecognisedPrefab);
			gameObject17.transform.parent = contentParent.transform;
			gameObject17.transform.localScale = Vector3.one;
			gameObject17.transform.localPosition = new Vector3(gameObject17.transform.localPosition.x, gameObject17.transform.localPosition.y, 0f);
			addedGameObjects.Add(gameObject17);
			gameObject17.SetActive(value: true);
			gameObject17.SetActive(value: true);
			GameObject gameObject18 = Object.Instantiate(currentCursorPrefab);
			gameObject18.transform.parent = contentParent.transform;
			gameObject18.transform.localScale = Vector3.one;
			addedGameObjects.Add(gameObject18);
			gameObject18.SetActive(value: true);
			gameObject18.transform.localPosition = new Vector3(gameObject18.transform.localPosition.x, gameObject18.transform.localPosition.y, 0f);
			currentCursor = gameObject18.GetComponentInChildren<TMP_InputField>();
			currentCursor.ActivateInputField();
			consoleError.Play();
		}
		currentCursor.transform.parent.gameObject.SetActive(value: true);
		ResetScrollbar();
	}

	private IEnumerator CheckingUpdates()
	{
		currentCursor.readOnly = true;
		GameObject gameObject = Object.Instantiate(updates3Prefab);
		gameObject.transform.parent = contentParent.transform;
		gameObject.transform.localScale = Vector3.one;
		gameObject.transform.localPosition = new Vector3(gameObject.transform.localPosition.x, gameObject.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject);
		gameObject.SetActive(value: true);
		TMP_Text packageFoundText = gameObject.GetComponent<TMP_Text>();
		yield return new WaitForSeconds(0.5f);
		packageFoundText.text = "3 Updates found in total, filtering .";
		yield return new WaitForSeconds(0.5f);
		packageFoundText.text = "3 Updates found in total, filtering . .";
		yield return new WaitForSeconds(0.5f);
		packageFoundText.text = "3 Updates found in total, filtering . . .";
		GameObject gameObject2 = Object.Instantiate(updates123Prefab);
		gameObject2.transform.parent = contentParent.transform;
		gameObject2.transform.localScale = Vector3.one;
		gameObject2.transform.localPosition = new Vector3(gameObject2.transform.localPosition.x, gameObject2.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject2);
		gameObject2.SetActive(value: true);
		ResetScrollbar();
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject3 = Object.Instantiate(packageVersionPrefab);
		gameObject3.transform.parent = contentParent.transform;
		gameObject3.transform.localScale = Vector3.one;
		gameObject3.transform.localPosition = new Vector3(gameObject3.transform.localPosition.x, gameObject3.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject3);
		gameObject3.SetActive(value: true);
		ResetScrollbar();
		GameObject gameObject4 = Object.Instantiate(currentCursorPrefab);
		gameObject4.transform.parent = contentParent.transform;
		gameObject4.transform.localScale = Vector3.one;
		addedGameObjects.Add(gameObject4);
		gameObject4.transform.localPosition = new Vector3(gameObject4.transform.localPosition.x, gameObject4.transform.localPosition.y, 0f);
		gameObject4.SetActive(value: true);
		ResetScrollbar();
		currentCursor = gameObject4.GetComponentInChildren<TMP_InputField>();
		currentCursor.ActivateInputField();
	}

	private IEnumerator PackageFound()
	{
		currentCursor.readOnly = true;
		GameObject gameObject = Object.Instantiate(packageFoundPrefab);
		gameObject.transform.parent = contentParent.transform;
		gameObject.transform.localScale = Vector3.one;
		gameObject.transform.localPosition = new Vector3(gameObject.transform.localPosition.x, gameObject.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject);
		gameObject.SetActive(value: true);
		TMP_Text packageFoundText = gameObject.GetComponent<TMP_Text>();
		yield return new WaitForSeconds(0.5f);
		packageFoundText.text = "Package found, Looking for serviceable lines .";
		yield return new WaitForSeconds(0.5f);
		packageFoundText.text = "Package found, Looking for serviceable lines ..";
		yield return new WaitForSeconds(0.5f);
		packageFoundText.text = "Package found, Looking for serviceable lines ...";
		GameObject gameObject2 = Object.Instantiate(serviceablePrefab);
		gameObject2.transform.parent = contentParent.transform;
		gameObject2.transform.localScale = Vector3.one;
		gameObject2.transform.localPosition = new Vector3(gameObject2.transform.localPosition.x, gameObject2.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject2);
		gameObject2.SetActive(value: true);
		ResetScrollbar();
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject3 = Object.Instantiate(busyPrefab);
		gameObject3.transform.parent = contentParent.transform;
		gameObject3.transform.localScale = Vector3.one;
		gameObject3.transform.localPosition = new Vector3(gameObject3.transform.localPosition.x, gameObject3.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject3);
		gameObject3.SetActive(value: true);
		ResetScrollbar();
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject4 = Object.Instantiate(enterActiveLinePrefab);
		gameObject4.transform.parent = contentParent.transform;
		gameObject4.transform.localScale = Vector3.one;
		gameObject4.transform.localPosition = new Vector3(gameObject4.transform.localPosition.x, gameObject4.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject4);
		gameObject4.SetActive(value: true);
		ResetScrollbar();
		GameObject gameObject5 = Object.Instantiate(currentCursorPrefab);
		gameObject5.transform.parent = contentParent.transform;
		gameObject5.transform.localScale = Vector3.one;
		addedGameObjects.Add(gameObject5);
		gameObject5.transform.localPosition = new Vector3(gameObject5.transform.localPosition.x, gameObject5.transform.localPosition.y, 0f);
		gameObject5.SetActive(value: true);
		ResetScrollbar();
		currentCursor = gameObject5.GetComponentInChildren<TMP_InputField>();
		currentCursor.ActivateInputField();
		lookingForFreeLines = true;
	}

	private IEnumerator Updating()
	{
		currentCursor.readOnly = true;
		GameObject gameObject = Object.Instantiate(updated10Prefab);
		gameObject.transform.parent = contentParent.transform;
		gameObject.transform.localScale = Vector3.one;
		gameObject.transform.localPosition = new Vector3(gameObject.transform.localPosition.x, gameObject.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject);
		gameObject.SetActive(value: true);
		ResetScrollbar();
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject2 = Object.Instantiate(updated30Prefab);
		gameObject2.transform.parent = contentParent.transform;
		gameObject2.transform.localScale = Vector3.one;
		gameObject2.transform.localPosition = new Vector3(gameObject2.transform.localPosition.x, gameObject2.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject2);
		gameObject2.SetActive(value: true);
		ResetScrollbar();
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject3 = Object.Instantiate(updated50Prefab);
		gameObject3.transform.parent = contentParent.transform;
		gameObject3.transform.localScale = Vector3.one;
		gameObject3.transform.localPosition = new Vector3(gameObject3.transform.localPosition.x, gameObject3.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject3);
		gameObject3.SetActive(value: true);
		ResetScrollbar();
		StartCoroutine(GameManager.instance.uIManager.computerManager.UpdateSystem());
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject4 = Object.Instantiate(updated100Prefab);
		gameObject4.transform.parent = contentParent.transform;
		gameObject4.transform.localScale = Vector3.one;
		gameObject4.transform.localPosition = new Vector3(gameObject4.transform.localPosition.x, gameObject4.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject4);
		gameObject4.SetActive(value: true);
		ResetScrollbar();
		yield return new WaitForSeconds(0.5f);
		GameObject gameObject5 = Object.Instantiate(updateDonePrefab);
		gameObject5.transform.parent = contentParent.transform;
		gameObject5.transform.localScale = Vector3.one;
		gameObject5.transform.localPosition = new Vector3(gameObject5.transform.localPosition.x, gameObject5.transform.localPosition.y, 0f);
		addedGameObjects.Add(gameObject5);
		gameObject5.SetActive(value: true);
		GameObject gameObject6 = Object.Instantiate(currentCursorPrefab);
		gameObject6.transform.parent = contentParent.transform;
		gameObject6.transform.localScale = Vector3.one;
		addedGameObjects.Add(gameObject6);
		gameObject6.SetActive(value: true);
		gameObject6.transform.localPosition = new Vector3(gameObject6.transform.localPosition.x, gameObject6.transform.localPosition.y, 0f);
		currentCursor = gameObject6.GetComponentInChildren<TMP_InputField>();
		currentCursor.ActivateInputField();
		consoleSuccess.Play();
		ResetScrollbar();
		lookingForFreeLines = false;
		lookingForPackageCode = false;
		if (!hasUpdated)
		{
			hasUpdated = true;
			GameManager.instance.watchTowerManager.PowerOut();
		}
	}

	public void ResetScrollbar()
	{
		StartCoroutine(_ResetScrollbar());
		IEnumerator _ResetScrollbar()
		{
			yield return new WaitForSeconds(0.1f);
			scrollB.value = 0f;
		}
	}
}
