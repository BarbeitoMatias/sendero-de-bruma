using UnityEngine;
using UnityEngine.UI;

public class UpdatePhoneImage : MonoBehaviour
{
	public Image image;

	public void UpdateImage(Image changeTo)
	{
		image.sprite = changeTo.sprite;
	}
}
