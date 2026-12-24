using System.IO;
using UnityEngine;

public class ScreenshotManager : MonoBehaviour
{
	[HideInInspector]
	public string filename1;

	[HideInInspector]
	public string filename2;

	public static ScreenshotManager instance { get; private set; }

	private void Awake()
	{
		filename1 = Application.persistentDataPath + "/screenshot1.png";
		filename2 = Application.persistentDataPath + "/screenshot2.png";
		if (instance == null)
		{
			instance = this;
			Object.DontDestroyOnLoad(base.gameObject);
		}
		else
		{
			Object.Destroy(base.gameObject);
		}
	}

	public Sprite LoadSprite(string path)
	{
		if (string.IsNullOrEmpty(path))
		{
			return null;
		}
		if (File.Exists(path))
		{
			byte[] data = File.ReadAllBytes(path);
			Texture2D obj = new Texture2D(1920, 1080, TextureFormat.RGB24, mipChain: false)
			{
				filterMode = FilterMode.Bilinear
			};
			obj.LoadImage(data);
			return Sprite.Create(obj, new Rect(0f, 0f, 1920f, 1080f), new Vector2(0.5f, 0.5f), 100f);
		}
		return null;
	}
}
