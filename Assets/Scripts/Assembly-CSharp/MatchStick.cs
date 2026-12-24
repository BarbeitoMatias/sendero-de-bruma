using System.Collections;
using UnityEngine;

public class MatchStick : MonoBehaviour
{
	public GameObject flameFx;

	public ParticleSystem[] flamePS;

	public AudioSource flameAS;

	public Vector3 startPosition;

	public Vector3 endPosition;

	public GameObject smokeParent;

	public ParticleSystem[] smokePS;

	public IEnumerator FlameEnd()
	{
		float timer = 6f;
		while (timer > 0f)
		{
			timer -= Time.deltaTime;
			flameFx.transform.localPosition = Vector3.Lerp(startPosition, endPosition, 1f - timer / 6f);
			yield return null;
		}
		StopFlamesPS();
		smokeParent.SetActive(value: true);
		yield return new WaitForSeconds(5f);
		StopSmokePS();
		while (smokePS[0].IsAlive())
		{
			yield return null;
		}
		base.gameObject.SetActive(value: false);
	}

	public void StopFlamesPS()
	{
		ParticleSystem[] array = flamePS;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].Stop();
		}
	}

	public void StopSmokePS()
	{
		ParticleSystem[] array = smokePS;
		for (int i = 0; i < array.Length; i++)
		{
			array[i].Stop();
		}
	}

	private void OnCollisionEnter(Collision collision)
	{
		if (collision.gameObject == GameManager.instance.watchTowerManager.wood && GameManager.instance.watchTowerManager.gasOnWood && !GameManager.instance.watchTowerManager.fireLit)
		{
			GameManager.instance.watchTowerManager.LightFireInStove();
		}
		else if (collision.gameObject == GameManager.instance.watchTowerManager.wood && !GameManager.instance.watchTowerManager.gasOnWood && !GameManager.instance.watchTowerManager.fireLit)
		{
			GameManager.instance.subtitle.ShowSubAndClose(F2FLocalizedText.GetLocalizedText("ep4_subs", "NeedGas"));
		}
	}
}
