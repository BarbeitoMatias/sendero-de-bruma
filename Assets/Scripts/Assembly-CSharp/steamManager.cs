using System;
using Steamworks;
using UnityEngine;

public class steamManager : MonoBehaviour
{
	private static steamManager instance;

	private void Awake()
	{
		if (instance == null)
		{
			instance = this;
		}
		else
		{
			UnityEngine.Object.Destroy(base.gameObject);
		}
		try
		{
			SteamClient.Init(2506160u);
		}
		catch (Exception)
		{
			Debug.Log("Couldn't initialize Steam Client");
		}
		UnityEngine.Object.DontDestroyOnLoad(base.gameObject);
	}

	private void OnApplicationQuit()
	{
		SteamClient.Shutdown();
	}

	private void Update()
	{
		SteamClient.RunCallbacks();
	}
}
