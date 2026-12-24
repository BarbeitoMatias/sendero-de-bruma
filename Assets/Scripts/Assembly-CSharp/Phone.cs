using System.Collections;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class Phone : MonoBehaviour
{
	public enum NetworkStatus
	{
		Bar1 = 0,
		Bar2 = 1,
		Bar3 = 2,
		Bar4 = 3,
		NoService = 4
	}

	public GameObject phoneCanvas;

	public Scrollbar[] scrollB;

	[Header("Network Bars")]
	public Image bar1;

	public Image bar2;

	public Image bar3;

	public Image bar4;

	public NetworkStatus networkStatus;

	public GameObject networkBarsObj;

	public GameObject noServiceObj;

	private Color lowAlpha;

	private Color highAlpha;

	private void Start()
	{
		phoneCanvas.SetActive(value: false);
		lowAlpha = Color.white;
		lowAlpha.a = 0.1f;
		highAlpha = Color.white;
	}

	private void Update()
	{
		if (GameManager.instance.isConversing || GameManager.instance.onComputer || GameManager.instance.uIManager.inTransition || !Input.GetKeyDown(KeyCode.Escape))
		{
			return;
		}
		if (!GameManager.instance.isPaused)
		{
			OpenPhone();
		}
		else
		{
			if (!GameManager.instance.isPaused)
			{
				return;
			}
			ClosePhone();
			if (SceneManager.GetActiveScene().name == "EP4 Watchtower First")
			{
				if (GameManager.instance.watchTowerManager != null)
				{
					GameManager.instance.watchTowerManager.PhoneClosedSub();
				}
			}
			else if (SceneManager.GetActiveScene().name == "EP4 First Scene")
			{
				GameManager.instance.rVController.getUpTextOn = true;
			}
		}
	}

	public void OpenPhone()
	{
		Cursor.lockState = CursorLockMode.Confined;
		Cursor.visible = true;
		phoneCanvas.SetActive(value: true);
		StartCoroutine(ResetScrollbars());
		SetNetworkStatus();
		GameManager.instance.isPaused = true;
		GameManager.instance.uIManager.escText.gameObject.SetActive(value: false);
		GameManager.instance.notifSystem.OpenPhone();
		if (GameManager.instance.uIManager.controlsText.text == F2FLocalizedText.GetLocalizedText("ep4_controls", "EscToRead"))
		{
			GameManager.instance.uIManager.controlsText.text = "";
		}
	}

	public void ClosePhone()
	{
		Cursor.lockState = CursorLockMode.Locked;
		Cursor.visible = false;
		phoneCanvas.SetActive(value: false);
		GameManager.instance.isPaused = false;
	}

	public void SetNetworkStatus()
	{
		if ((bool)noServiceObj && (bool)networkBarsObj)
		{
			if (networkStatus == NetworkStatus.Bar1)
			{
				noServiceObj.SetActive(value: false);
				networkBarsObj.SetActive(value: true);
				bar1.color = highAlpha;
				bar2.color = lowAlpha;
				bar3.color = lowAlpha;
				bar4.color = lowAlpha;
			}
			else if (networkStatus == NetworkStatus.Bar2)
			{
				noServiceObj.SetActive(value: false);
				networkBarsObj.SetActive(value: true);
				bar1.color = highAlpha;
				bar2.color = highAlpha;
				bar3.color = lowAlpha;
				bar4.color = lowAlpha;
			}
			else if (networkStatus == NetworkStatus.Bar3)
			{
				noServiceObj.SetActive(value: false);
				networkBarsObj.SetActive(value: true);
				bar1.color = highAlpha;
				bar2.color = highAlpha;
				bar3.color = highAlpha;
				bar4.color = lowAlpha;
			}
			else if (networkStatus == NetworkStatus.Bar4)
			{
				noServiceObj.SetActive(value: false);
				networkBarsObj.SetActive(value: true);
				bar1.color = highAlpha;
				bar2.color = highAlpha;
				bar3.color = highAlpha;
				bar4.color = highAlpha;
			}
			else if (networkStatus == NetworkStatus.NoService)
			{
				noServiceObj.SetActive(value: true);
				networkBarsObj.SetActive(value: false);
			}
		}
	}

	public void ResetScroll()
	{
		StartCoroutine(ResetScrollbars());
	}

	private IEnumerator ResetScrollbars()
	{
		yield return new WaitForSeconds(0.1f);
		Scrollbar[] array = scrollB;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].value = 0f;
		}
	}

	public void PhoneSignal(int signal)
	{
		switch (signal)
		{
		case 0:
			networkStatus = NetworkStatus.NoService;
			break;
		case 1:
			networkStatus = NetworkStatus.Bar1;
			break;
		case 2:
			networkStatus = NetworkStatus.Bar2;
			break;
		case 3:
			networkStatus = NetworkStatus.Bar3;
			break;
		case 4:
			networkStatus = NetworkStatus.Bar4;
			break;
		}
		SetNetworkStatus();
	}
}
