using System.Collections;
using UnityEngine;

public class PortaPotty : MonoBehaviour
{
	private float distance;

	private GameObject player;

	private Ray ray;

	private bool opened;

	public GameObject pottyDoorCol;

	public bool openable;

	public bool wait;

	public AudioSource doorAS;

	private AudioSource lidAS;

	public AudioClip openClip;

	public AudioClip closeClip;

	public AudioClip lidOpen;

	public AudioClip lidClose;

	public bool isPlayerInside;

	public WatchTowerManager watchtowerManager;

	public Renderer doorRend;

	public Material opaqueInMat;

	public Material opaqueOutMat;

	public Material fadeInMat;

	public Material fadeOutMat;

	public GameObject pottyLight;

	public GameObject micUI;

	public micProcess micProcess;

	public bool playerHiddenInside;

	public GameObject lid;

	private bool lidOpened;

	private Animator lidAnimator;

	private void Start()
	{
		player = GameManager.instance.playerFP;
		openable = true;
		pottyLight.SetActive(value: false);
		lidAS = lid.GetComponent<AudioSource>();
		lidAnimator = lid.GetComponent<Animator>();
	}

	private void Update()
	{
		if (!GameManager.instance.isPaused)
		{
			DoorLogic();
		}
		if (isPlayerInside && micProcess.shouted)
		{
			PlayerShoutedWhileHiding();
		}
	}

	private void DoorLogic()
	{
		if (player != null)
		{
			distance = Vector3.Distance(base.transform.position, player.transform.position);
		}
		ray = Camera.main.ScreenPointToRay(Input.mousePosition);
		if (Input.GetButtonDown("Fire1") && distance < 2.5f && Physics.Raycast(ray, out var hitInfo) && hitInfo.collider.gameObject == pottyDoorCol && !wait)
		{
			if (!opened)
			{
				StartCoroutine(waitRelease(closing: false));
				Open();
			}
			else
			{
				Close();
				StartCoroutine(waitRelease(closing: true));
			}
			wait = true;
		}
		else if (Input.GetButtonDown("Fire1") && distance < 2.5f && Physics.Raycast(ray, out hitInfo) && hitInfo.collider.gameObject == lid)
		{
			if (!lidOpened)
			{
				OpenLid();
			}
			else
			{
				CloseLid();
			}
		}
	}

	public void OpenLid()
	{
		lidAnimator.Play("LitOpenPortaPotty");
		lidAS.PlayOneShot(lidOpen);
		lidOpened = true;
	}

	public void CloseLid()
	{
		lidAnimator.Play("LitClosePortaPotty");
		lidAS.PlayOneShot(lidClose);
		lidOpened = false;
	}

	public void Open()
	{
		if (openable)
		{
			GetComponent<Animator>().Play("DoorOpenPortapotty");
			opened = true;
			doorAS.PlayOneShot(openClip);
			GameManager.instance.audioMixer.SetFloat("Ambience", watchtowerManager.ambienceLevelOutside);
			lidOpened = false;
			pottyLight.SetActive(value: true);
		}
	}

	public void Close()
	{
		if (openable && !GameManager.instance.watchTowerManager.seq8JumpscareHaunting)
		{
			GetComponent<Animator>().Play("DoorClosePortapotty");
			opened = false;
			doorAS.PlayOneShot(closeClip);
			if (GameManager.instance.watchTowerManager.seq8JumpscareChasing)
			{
				GameManager.instance.watchTowerManager.seq8JumpscareChasing = false;
				GameManager.instance.watchTowerManager.StopChase();
				GameObject[] runningSoundTriggers = GameManager.instance.watchTowerManager.runningSoundTriggers;
				for (int i = 0; i < runningSoundTriggers.Length; i++)
				{
					runningSoundTriggers[i].SetActive(value: true);
				}
			}
			lidOpened = false;
		}
		if (!isPlayerInside)
		{
			pottyLight.SetActive(value: false);
		}
	}

	public void CultistForceOpen()
	{
		if (GameManager.instance.watchTowerManager.seq8JumpscareHaunting)
		{
			StartCoroutine(waitRelease(closing: false));
			Open();
		}
	}

	public void PlayerInsideEntered()
	{
		isPlayerInside = true;
	}

	public void PlayerInsideExited()
	{
		isPlayerInside = false;
	}

	public IEnumerator waitRelease(bool closing)
	{
		if (!closing)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", watchtowerManager.ambienceLevelOutside);
			Material[] materials = doorRend.materials;
			materials[0] = opaqueOutMat;
			materials[1] = opaqueInMat;
			doorRend.materials = materials;
			pottyLight.SetActive(value: false);
			micUI.SetActive(value: false);
			playerHiddenInside = false;
		}
		yield return new WaitForSeconds(0.2f);
		if (closing && isPlayerInside)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", watchtowerManager.ambienceLevelInside);
		}
		yield return new WaitForSeconds(0.2f);
		wait = false;
		if (closing && isPlayerInside)
		{
			FadeMats();
		}
		yield return new WaitForSeconds(0.2f);
		if (closing && isPlayerInside)
		{
			GameManager.instance.audioMixer.SetFloat("Ambience", watchtowerManager.ambienceLevelInside);
			FadeMats();
		}
	}

	private void FadeMats()
	{
		Material[] materials = doorRend.materials;
		materials[0] = fadeOutMat;
		materials[1] = fadeInMat;
		doorRend.materials = materials;
		pottyLight.SetActive(value: true);
		micUI.SetActive(value: true);
		playerHiddenInside = true;
	}

	public bool PlayerShoutedWhileHiding()
	{
		return true;
	}
}
