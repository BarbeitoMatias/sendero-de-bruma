using UnityEngine;

public class SoundsDontDestroy : MonoBehaviour
{
	public static SoundsDontDestroy instance;

	public AudioSource[] sounds;

	private void Start()
	{
		instance = this;
	}
}
