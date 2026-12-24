using UnityEngine;
using UnityEngine.UI;

public class InteractableObjectUI : MonoBehaviour
{
	private Ray ray;

	public Image dot;

	[Header("INTERACTABLE TAGS")]
	public string[] interactableTags;

	public LayerMask mask;

	private void Start()
	{
		dot = GetComponent<Image>();
		dot.enabled = false;
	}

	private void Update()
	{
		ray = Camera.main.ScreenPointToRay(GameManager.instance.inputHandler.mousePosition);
		dot.enabled = false;
		if (!Physics.Raycast(ray, out var hitInfo, 20f, mask) || interactableTags.Length == 0)
		{
			return;
		}
		string[] array = interactableTags;
		foreach (string text in array)
		{
			if (hitInfo.collider.tag == text && hitInfo.distance < 1.8f)
			{
				dot.enabled = true;
				break;
			}
			dot.enabled = false;
		}
	}
}
