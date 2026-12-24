using UnityEngine;

public class fellOffTheMap : MonoBehaviour
{
	public void OnTriggerEnter(Collider col)
	{
		if (col.transform.tag == "Player")
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "FellOffMap"));
		}
	}
}
