using System.Collections;
using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class MinigameManager : MonoBehaviour
{
	public static MinigameManager instance;

	public FirstPersonController firstPersonController;

	public GameObject fpc;

	public GameObject rtCamera;

	public GameObject workingCamera;

	public CameraFilterPack_AAA_BloodOnScreen bloodOnScreen;

	public CameraFilterPack_AAA_BloodOnScreen bloodOnScreen2;

	public Canvas canvas;

	public TMP_Text healthText;

	public int health = 100;

	public GameObject healthPrefab;

	public int healthInGame;

	public bool dead;

	public GameObject deathUI;

	public GameObject mainMenuUI;

	public Image playGameIcon;

	public Image exitIcon;

	public Image playAgainIcon;

	public GunParent gunParent;

	public GunParent gunParent2;

	public Gun gun;

	public Gun gun2;

	public List<SpawnPoint> spawnPoints = new List<SpawnPoint>();

	public int minimumZombiesAlive = 30;

	public int zombiesAlive;

	public float zombieIncreaseTimer = 60f;

	public GameObject zombiePrefab;

	public GameObject zombiePrefab2;

	public GameObject zombiePrefab3;

	public TMP_Text scoreText;

	public TMP_Text finalScoreText;

	public int score;

	public RenderTexture rt;

	public List<GameObject> zombies = new List<GameObject>();

	public List<GameObject> healthPlus = new List<GameObject>();

	public Vector3 startPos;

	public Vector3 startRot;

	public bool inMenu;

	public bool gamePlaying;

	public AudioSource gameoverAS;

	public AudioSource musicAS;

	public AudioClip menuMusic;

	public AudioClip gameMusic;

	private bool achDone;

	private void Awake()
	{
		instance = this;
	}

	private void Start()
	{
		inMenu = true;
		gunParent.gameObject.SetActive(value: false);
		gunParent2.gameObject.SetActive(value: false);
		startPos = firstPersonController.transform.position;
		startRot = firstPersonController.transform.eulerAngles;
		musicAS.clip = menuMusic;
		musicAS.Play();
	}

	private void Update()
	{
		zombieIncreaseTimer -= Time.deltaTime;
		if (zombieIncreaseTimer < 0f && minimumZombiesAlive < 60)
		{
			minimumZombiesAlive += 5;
			zombieIncreaseTimer = 30f;
		}
		if (zombiesAlive < minimumZombiesAlive && gamePlaying)
		{
			bool flag = false;
			int num = 10;
			while (!flag)
			{
				num--;
				int index = Random.Range(0, spawnPoints.Count);
				if (Vector3.Distance(instance.fpc.transform.position, spawnPoints[index].transform.position) > 20f && !spawnPoints[index].inCooldown)
				{
					Object.Instantiate(zombiePrefab, spawnPoints[index].transform.parent).transform.position = spawnPoints[index].transform.position;
					zombiesAlive++;
					flag = true;
					spawnPoints[index].InCoolDown();
				}
				else if (num == 0)
				{
					flag = true;
				}
			}
		}
		if (health < 70 && healthInGame < 3)
		{
			healthInGame++;
			int index2 = Random.Range(0, spawnPoints.Count);
			GameObject gameObject = Object.Instantiate(healthPrefab, spawnPoints[index2].transform.parent);
			gameObject.transform.position = spawnPoints[index2].transform.position + new Vector3(0f, 0.5f, 0f);
			healthPlus.Add(gameObject);
		}
		if (GameManager.instance != null)
		{
			if (Input.GetKeyDown(KeyCode.Escape) && !GameManager.instance.uIManager.inTransition && GameManager.instance.uIManager.computerManager.zombieFocused && !GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				Debug.Log("Exit focus");
				GameManager.instance.uIManager.computerManager.ShowCursor();
				GameManager.instance.uIManager.computerManager.zombieFocused = false;
				Cursor.visible = false;
				Cursor.lockState = CursorLockMode.Confined;
			}
			else if (Input.GetKeyDown(KeyCode.Escape) && !GameManager.instance.uIManager.inTransition && GameManager.instance.uIManager.computerManager.zombieFullScreen)
			{
				Debug.Log("Exit fullscreen");
				instance.ExitFullScreen();
				GameManager.instance.uIManager.computerManager.zombieFullScreen = false;
				GameManager.instance.uIManager.computerManager.parentCanvas.gameObject.SetActive(value: true);
			}
		}
	}

	public void StartGame()
	{
		StartCoroutine(_StartGame());
	}

	public IEnumerator _StartGame()
	{
		yield return new WaitForEndOfFrame();
		mainMenuUI.SetActive(value: false);
		HideCursor();
		SpawnPoint[] array = Object.FindObjectsOfType<SpawnPoint>();
		foreach (SpawnPoint item in array)
		{
			spawnPoints.Add(item);
		}
		for (int j = 0; j <= 30; j++)
		{
			Transform transform = spawnPoints[Random.Range(0, spawnPoints.Count)].transform;
			float value = Random.value;
			GameObject gameObject = ((!(value < 0.33f)) ? ((!(value > 0.33f) || !(value < 0.66f)) ? Object.Instantiate(zombiePrefab3) : Object.Instantiate(zombiePrefab2)) : Object.Instantiate(zombiePrefab));
			gameObject.transform.position = transform.position;
			zombiesAlive++;
			zombies.Add(gameObject);
		}
		gunParent.gameObject.SetActive(value: true);
		gunParent2.gameObject.SetActive(value: true);
		inMenu = false;
		gamePlaying = true;
		musicAS.clip = gameMusic;
		musicAS.Play();
		scoreText.text = "0000";
		score = 0;
	}

	public void RestartGame()
	{
		foreach (GameObject item in gun.bloodSplatterGameobject)
		{
			item.SetActive(value: false);
		}
		foreach (GameObject item2 in gun2.bloodSplatterGameobject)
		{
			item2.SetActive(value: false);
		}
		foreach (GameObject healthPlu in healthPlus)
		{
			healthPlu.SetActive(value: false);
		}
		gun.bloodSplatterGameobject = new List<GameObject>();
		gun2.bloodSplatterGameobject = new List<GameObject>();
		healthPlus = new List<GameObject>();
		zombies = new List<GameObject>();
		zombiesAlive = 0;
		for (int i = 0; i <= 30; i++)
		{
			Transform transform = spawnPoints[Random.Range(0, spawnPoints.Count)].transform;
			float value = Random.value;
			GameObject gameObject = ((!(value < 0.33f)) ? ((!(value > 0.33f) || !(value < 0.66f)) ? Object.Instantiate(zombiePrefab3) : Object.Instantiate(zombiePrefab2)) : Object.Instantiate(zombiePrefab));
			gameObject.transform.position = transform.position;
			zombiesAlive++;
			zombies.Add(gameObject);
		}
		HideCursor();
		deathUI.SetActive(value: false);
		firstPersonController.transform.position = startPos;
		firstPersonController.transform.eulerAngles = startRot;
		gunParent.gameObject.SetActive(value: true);
		gunParent2.gameObject.SetActive(value: true);
		health = 100;
		healthText.text = health.ToString();
		firstPersonController.enabled = true;
		dead = false;
		inMenu = true;
		musicAS.clip = gameMusic;
		musicAS.Play();
		scoreText.text = "0000";
		score = 0;
	}

	public void IncreaseScore(int value)
	{
		score += value;
		if (score < 10)
		{
			scoreText.text = "000" + score;
		}
		else if (score < 100)
		{
			scoreText.text = "00" + score;
		}
		else if (score < 1000)
		{
			scoreText.text = "0" + score;
		}
		else
		{
			scoreText.text = score.ToString();
		}
		if (score > 500 && !achDone)
		{
			GameObject gameObject = GameObject.FindGameObjectWithTag("SteamManager");
			if ((bool)gameObject)
			{
				gameObject.GetComponent<steamAch>().UnlockAchievement("SHOOTER");
			}
			achDone = true;
		}
	}

	public void HideCursor()
	{
		Cursor.visible = false;
		Cursor.lockState = CursorLockMode.Locked;
	}

	public void ShowCursor()
	{
		Cursor.visible = true;
		Cursor.lockState = CursorLockMode.Confined;
	}

	public void FullScreen()
	{
		rtCamera.SetActive(value: false);
		workingCamera.SetActive(value: true);
		workingCamera.tag = "MainCamera";
		rtCamera.tag = "Untagged";
		canvas.worldCamera = workingCamera.GetComponent<Camera>();
		firstPersonController.playerCamera = workingCamera.GetComponent<Camera>();
	}

	public void ExitFullScreen()
	{
		rtCamera.SetActive(value: true);
		workingCamera.SetActive(value: false);
		canvas.worldCamera = rtCamera.GetComponent<Camera>();
		rtCamera.tag = "MainCamera";
		workingCamera.tag = "Untagged";
		firstPersonController.playerCamera = rtCamera.GetComponent<Camera>();
		GameManager.instance.uIManager.computerManager.zombieFullScreen = false;
		GameManager.instance.uIManager.computerManager.parentCanvas.gameObject.SetActive(value: true);
	}

	public void PlayerHit()
	{
		health -= Random.Range(5, 12);
		healthText.text = health.ToString();
		if (health <= 0)
		{
			health = 0;
			healthText.text = health.ToString();
			if (!dead)
			{
				StartCoroutine(Death());
			}
		}
	}

	public void HealthPickup()
	{
		health += Random.Range(5, 12);
		healthInGame--;
		healthText.text = health.ToString();
		if (health >= 100)
		{
			health = 100;
			healthText.text = health.ToString();
		}
	}

	public IEnumerator Death()
	{
		dead = true;
		gamePlaying = false;
		yield return new WaitForEndOfFrame();
		firstPersonController.enabled = false;
		bloodOnScreen.enabled = true;
		bloodOnScreen2.enabled = true;
		bool done = false;
		float timer = 0.02f;
		while (!done)
		{
			bloodOnScreen.Blood_On_Screen = timer;
			bloodOnScreen2.Blood_On_Screen = timer;
			timer += Time.deltaTime;
			if (timer >= 1.6f)
			{
				done = true;
			}
			else if (timer >= 1.1f)
			{
				bloodOnScreen.Blood_Darkness = 0.5f + (timer - 1.1f);
				bloodOnScreen2.Blood_Darkness = 0.5f + (timer - 1.1f);
			}
			yield return null;
		}
		done = false;
		timer = 1f;
		deathUI.SetActive(value: true);
		if (score < 10)
		{
			finalScoreText.text = "000" + score;
		}
		else if (score < 100)
		{
			finalScoreText.text = "00" + score;
		}
		else if (score < 1000)
		{
			finalScoreText.text = "0" + score;
		}
		else
		{
			finalScoreText.text = score.ToString();
		}
		gameoverAS.Play();
		gunParent.gameObject.SetActive(value: false);
		gunParent2.gameObject.SetActive(value: false);
		while (!done)
		{
			timer += Time.deltaTime;
			bloodOnScreen.Blood_Darkness = timer;
			bloodOnScreen2.Blood_Darkness = timer;
			if (timer >= 1f)
			{
				done = true;
			}
			yield return null;
		}
		bloodOnScreen.enabled = false;
		bloodOnScreen2.enabled = false;
		Zombie[] array = Object.FindObjectsOfType<Zombie>();
		for (int i = 0; i < array.Length; i++)
		{
			array[i].enabled = false;
		}
		ShowCursor();
		foreach (GameObject zombie in zombies)
		{
			zombie.SetActive(value: false);
		}
		inMenu = false;
		if (GameManager.instance != null)
		{
			GameManager.instance.uIManager.computerManager.ShowCursor();
			GameManager.instance.uIManager.computerManager.playAgain.SetActive(value: true);
		}
		musicAS.Stop();
	}

	public void ReloadScene()
	{
		SceneManager.LoadScene("Zombie Game");
	}
}
