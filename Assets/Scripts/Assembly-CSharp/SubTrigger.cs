using System.Collections;
using UnityEngine;

public class SubTrigger : MonoBehaviour
{
	private GameObject enterGameObject;

	private GameObject enterGameObject2;

	private bool entered;

	public string code;

	public void Start()
	{
		enterGameObject = GameManager.instance.firstPersonController.gameObject;
		if (GameManager.instance.rVController != null)
		{
			enterGameObject2 = GameManager.instance.rVController.gameObject;
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if ((other.gameObject == enterGameObject || other.gameObject == enterGameObject2) && !entered)
		{
			entered = true;
			if (code == "DRIVING FIRST SUB")
			{
				StartCoroutine(_DrivingSubs());
			}
			else if (code == "LOVE JOB")
			{
				StartCoroutine(_LoveJob());
			}
			else if (code == "TOP OF THE TOWER")
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "OnceYoureOnTop"), 5f);
			}
			else if (code == "ConnorOnRadio")
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ConnorOnRadio"));
			}
			else if (code == "AboutFireTower")
			{
				StartCoroutine(AboutFireTower());
			}
			else if (code == "IncludeLocation")
			{
				StartCoroutine(IncludeLocation());
			}
			else if (code == "Seq1Stairs")
			{
				GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "Seq1Stairs"));
			}
		}
	}

	public IEnumerator IncludeLocation()
	{
		GameManager.instance.subtitle.ShowSub(F2FLocalizedText.GetLocalizedText("ep4_subs", "WantToIncludeRealLocation"));
		yield return new WaitForSeconds(6f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ButDontWantPeople"), 6f);
	}

	public IEnumerator AboutFireTower()
	{
		GameManager.instance.subtitle.ShowSub(F2FLocalizedText.GetLocalizedText("ep4_subs", "IfYouveEverThoughtAbout"));
		yield return new WaitForSeconds(6f);
		GameManager.instance.subtitle.ShowSub(F2FLocalizedText.GetLocalizedText("ep4_subs", "ImagineBeingAlone"));
		yield return new WaitForSeconds(6f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "ButFondnessForOutdoors"), 6f);
	}

	public IEnumerator _DrivingSubs()
	{
		GameManager.instance.subtitle.ShowSub(F2FLocalizedText.GetLocalizedText("ep4_subs", "SolitaryLife"));
		yield return new WaitForSeconds(7f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "MemoriesAtBay"));
	}

	public IEnumerator _LoveJob()
	{
		GameManager.instance.subtitle.ShowSub(F2FLocalizedText.GetLocalizedText("ep4_subs", "LovedOutdoors"));
		yield return new WaitForSeconds(5f);
		GameManager.instance.subtitle.ShowSub(F2FLocalizedText.GetLocalizedText("ep4_subs", "NatureGaveHappiness"));
		yield return new WaitForSeconds(6f);
		GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "WoodsIsHome"));
	}
}
