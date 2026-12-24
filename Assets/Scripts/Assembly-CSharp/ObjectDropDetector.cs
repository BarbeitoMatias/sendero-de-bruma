using UnityEngine;

public class ObjectDropDetector : MonoBehaviour
{
	public void OnTriggerEnter(Collider col)
	{
		if (col.transform.tag != "Untagged")
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ThrewOut"));
		}
	}
}
