using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;

public class ButtonDesktop : MonoBehaviour, IPointerClickHandler, IEventSystemHandler
{
	private int click;

	public UnityEvent onDoubleClick;

	public void OnPointerClick(PointerEventData eventData)
	{
		click = eventData.clickCount;
		if (click == 2)
		{
			onDoubleClick.Invoke();
		}
	}
}
