using System.Collections;
using UnityEngine;

public class JukeBox : MonoBehaviour
{
	public AudioClip[] songs;

	private AudioSource AS;

	private int songIndex;

	private float distance;

	private Ray ray;

	public AudioClip dinerSongChange;

	public AudioSource jukeboxClick;

	private void Start()
	{
		AS = GetComponent<AudioSource>();
		AS.clip = songs[0];
		AS.Play();
		StartCoroutine(NextSong());
	}

	private IEnumerator NextSong()
	{
		yield return new WaitForSeconds(AS.clip.length);
		StartCoroutine(NextSongWithWait());
	}

	private void Update()
	{
		ray = Camera.main.ScreenPointToRay(Input.mousePosition);
		if (Physics.Raycast(ray, out var hitInfo) && hitInfo.collider.gameObject == base.gameObject && Input.GetButtonDown("Fire1"))
		{
			StopAllCoroutines();
			AS.Stop();
			StartCoroutine(NextSongWithWait());
		}
	}

	private IEnumerator NextSongWithWait()
	{
		jukeboxClick.PlayOneShot(dinerSongChange);
		yield return new WaitForSeconds(2f);
		OnNextSong();
	}

	private void OnNextSong()
	{
		if (songIndex == songs.Length - 1)
		{
			MonoBehaviour.print("playing first song");
			songIndex = 0;
			AS.clip = songs[0];
			AS.Play();
			StartCoroutine(NextSong());
		}
		else
		{
			MonoBehaviour.print("playing next song");
			songIndex++;
			AS.clip = songs[songIndex];
			AS.Play();
			StartCoroutine(NextSong());
		}
	}
}
