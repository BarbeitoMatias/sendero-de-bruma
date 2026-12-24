using System.Collections;
using UnityEngine;

public class PeeTrigger : MonoBehaviour
{
	private float distance;

	private Ray ray;

	public AudioSource peeAS;

	public bool isPeeing;

	public ParticleSystem peePS;

	public PeeControl peeControlScript;

	public bool SendFirstPeeMsgToGM;

	public bool isPeeDone;

	private void Start()
	{
		isPeeDone = false;
		peePS.Stop();
	}

	public void StartPee()
	{
		isPeeing = true;
		peePS.Play();
		peeAS.Play();
		GameManager.instance.firstPersonController.enabled = false;
		StartCoroutine(PeeingWait());
		peeControlScript.StartPee();
	}

	private IEnumerator PeeingWait()
	{
		if (GameManager.instance.dinerManager != null)
		{
			GameManager.instance.dinerManager.canPlayerPee = false;
			GameManager.instance.dinerManager.playerPeed = true;
		}
		else if (GameManager.instance.watchTowerManager != null)
		{
			GameManager.instance.watchTowerManager.peed = true;
		}
		yield return new WaitForSeconds(13f);
		peePS.Stop();
		peeControlScript.StopPee();
		peeAS.Stop();
		GameManager.instance.firstPersonController.enabled = true;
		isPeeing = false;
	}

	public void StartPeeTower()
	{
		isPeeing = true;
		peePS.Play();
		peeAS.Play();
		GameManager.instance.firstPersonController.enabled = false;
		StartCoroutine(PeeingWaitTower());
		peeControlScript.StartPee();
	}

	private IEnumerator PeeingWaitTower()
	{
		GameManager.instance.uIManager.controlsText.text = "";
		GameManager.instance.watchTowerManager.peed = true;
		GameManager.instance.watchTowerManager.badGuy.StartWalking();
		yield return new WaitForSeconds(13f);
		peePS.Stop();
		peeControlScript.StopPee();
		GameManager.instance.watchTowerManager.peeTrigger.SetActive(value: false);
		GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "SpaceGetBack");
		peeAS.Stop();
		GameManager.instance.firstPersonController.enabled = true;
		isPeeing = false;
		isPeeDone = true;
		if (GameManager.instance.watchTowerManager != null)
		{
			GameManager.instance.watchTowerManager.WolfAndLightTrigger.SetActive(value: true);
		}
	}

	public void GetPeeAimInfo(bool atAim)
	{
		if (atAim)
		{
			peeAS.pitch = 1f;
		}
		else
		{
			peeAS.pitch = 3f;
		}
	}
}
