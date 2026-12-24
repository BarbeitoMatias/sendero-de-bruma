using UnityEngine;

public class setAsLastSibling : MonoBehaviour
{
	public bool lastSublingOnEnabled;

	private void OnEnable()
	{
		if (lastSublingOnEnabled)
		{
			LastSibling();
		}
	}

	public void LastSibling()
	{
		base.transform.SetAsLastSibling();
	}
}
