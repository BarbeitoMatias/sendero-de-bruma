using UnityEngine;
using UnityEngine.EventSystems;

namespace ScratchCardAsset.Tools
{
	public class EventSystemHelper : MonoBehaviour
	{
		[SerializeField]
		private EventSystem eventSystem;

		private void Awake()
		{
			Component component = eventSystem.GetComponent("InputSystemUIInputModule");
			if (component != null)
			{
				Object.Destroy(component);
			}
			if (!eventSystem.TryGetComponent<StandaloneInputModule>(out var _))
			{
				eventSystem.gameObject.AddComponent<StandaloneInputModule>();
			}
		}

		private void OnValidate()
		{
			if (eventSystem == null)
			{
				TryGetComponent<EventSystem>(out eventSystem);
			}
		}
	}
}
