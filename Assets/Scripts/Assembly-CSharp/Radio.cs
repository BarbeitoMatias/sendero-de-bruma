using System.Collections;
using UnityEngine;
using UnityEngine.SceneManagement;

public class Radio : MonoBehaviour
{
	public AudioClip[] radioClips;

	public AudioSource audioSource;

	public AudioSource audioSourceRadioMute;

	public int currentClip;

	private int maxClips;

	[HideInInspector]
	public bool isStopped = true;

	private float volumeAtStart;

	public Renderer renderer;

	public Material radioMaterialOn;

	public Material radioMaterialOff;

	public bool affectRadioRend;

	public bool turnOnTheButtonSoundLater;

	public AudioSource buttonSoundAS;

	private void Start()
	{
		if (turnOnTheButtonSoundLater)
		{
			buttonSoundAS.enabled = false;
			StartCoroutine(TurnOnTheButtonSoundWait());
		}
		maxClips = radioClips.Length - 1;
		currentClip = 0;
		audioSource.clip = radioClips[currentClip];
		volumeAtStart = audioSource.volume;
		isStopped = true;
		if (SceneManager.GetActiveScene().name != "Watchtower" || SceneManager.GetActiveScene().name != "Trail End")
		{
			Play();
			return;
		}
		audioSource.volume = 0f;
		StopAtStart();
	}

	private IEnumerator TurnOnTheButtonSoundWait()
	{
		yield return new WaitForSeconds(1f);
		buttonSoundAS.enabled = true;
	}

	private void Update()
	{
		if (!audioSource.isPlaying && !isStopped)
		{
			if (currentClip == maxClips)
			{
				currentClip = 0;
			}
			else
			{
				currentClip++;
			}
			audioSource.clip = radioClips[currentClip];
			audioSource.Play();
		}
	}

	public void Stop()
	{
		Debug.Log("Stop");
		audioSource.volume = 0f;
		isStopped = true;
		audioSourceRadioMute.Play();
		if (affectRadioRend)
		{
			renderer.material = radioMaterialOn;
		}
	}

	public void StopAtStart()
	{
		Debug.Log("StopAtStart");
		audioSource.volume = 0f;
		isStopped = true;
		if (affectRadioRend)
		{
			renderer.material = radioMaterialOn;
		}
	}

	public void Play()
	{
		Debug.Log("Play");
		audioSource.volume = volumeAtStart;
		isStopped = false;
		audioSourceRadioMute.Play();
		if (affectRadioRend)
		{
			renderer.material = radioMaterialOff;
		}
	}

	public void PlaySeq3()
	{
		Debug.Log("PlaySeq3");
		currentClip = 2;
		audioSource.clip = radioClips[currentClip];
		audioSource.volume = volumeAtStart;
		audioSource.Play();
		isStopped = false;
		audioSourceRadioMute.Play();
		if (affectRadioRend)
		{
			renderer.material = radioMaterialOff;
		}
	}
}
