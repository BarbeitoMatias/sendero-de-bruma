using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class Subtitle : MonoBehaviour
{
	private TextMeshProUGUI tmpText;

	private IEnumerator inst;

	public float defaultSubTime = 5f;

	[Header("OPTIONAL")]
	public Image shadow;

	private void Start()
	{
		tmpText = base.gameObject.GetComponent<TextMeshProUGUI>();
		tmpText.enabled = false;
		shadow.enabled = false;
	}

	public void ShowSub(string content)
	{
		if (inst != null)
		{
			StopCoroutine(inst);
		}
		tmpText.text = content;
		tmpText.enabled = true;
		shadow.enabled = true;
	}

	public void ShowSubAndClose(string content, float showTime)
	{
		if (inst != null)
		{
			StopCoroutine(inst);
		}
		tmpText.text = content;
		tmpText.enabled = true;
		inst = closeSub(showTime);
		StartCoroutine(inst);
		shadow.enabled = true;
	}

	public void ShowSubAndClose(string content)
	{
		if (inst != null)
		{
			StopCoroutine(inst);
		}
		tmpText.text = content;
		tmpText.enabled = true;
		inst = closeSub();
		StartCoroutine(inst);
		shadow.enabled = true;
	}

	public void CloseSub()
	{
		shadow.enabled = false;
		tmpText.enabled = false;
	}

	private IEnumerator closeSub()
	{
		yield return new WaitForSeconds(defaultSubTime);
		shadow.enabled = false;
		tmpText.enabled = false;
	}

	private IEnumerator closeSub(float time)
	{
		yield return new WaitForSeconds(time);
		shadow.enabled = false;
		tmpText.enabled = false;
	}

	private IEnumerator closeSub(float time, float delay)
	{
		yield return new WaitForSeconds(delay);
		tmpText.enabled = true;
		shadow.enabled = true;
		yield return new WaitForSeconds(time);
		shadow.enabled = false;
		tmpText.enabled = false;
	}

	public void ShowSubAndClose(string content, float showTime, float delay)
	{
		if (inst != null)
		{
			StopCoroutine(inst);
		}
		tmpText.text = content;
		inst = closeSub(showTime, delay);
		StartCoroutine(inst);
	}
}
