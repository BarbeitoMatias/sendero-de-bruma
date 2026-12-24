using System.Collections;
using DG.Tweening;
using UnityEngine;

public class Mug : MonoBehaviour
{
	public bool inCoroutine;

	public AudioSource sipAS;

	public AudioClip[] sipClips;

	public Transform coffeeLayer;

	private float minZ = -0.212f;

	private float mugInitialZ;

	private float yAtStart;

	public GameObject pointLight;

	public GameObject steamPS;

	public GameObject steamPS2;

	private void Start()
	{
	}

	private void Update()
	{
		if (Input.GetMouseButtonDown(1) && !inCoroutine && GameManager.instance.watchTowerManager.seq3NextSip && GameManager.instance.watchTowerManager.seq == WatchTowerManager.Seq.Seq3)
		{
			StartCoroutine(Sip());
		}
	}

	public IEnumerator Sip()
	{
		yAtStart = base.transform.localPosition.y;
		StartCoroutine(Hover(base.transform));
		GameManager.instance.uIManager.controlsText.text = "";
		inCoroutine = true;
		sipAS.clip = sipClips[Random.Range(0, sipClips.Length)];
		sipAS.Play();
		float timer = 0f;
		float initalZ = coffeeLayer.localPosition.z;
		while (timer < 1f)
		{
			timer += Time.deltaTime;
			float z = Mathf.Lerp(initalZ, initalZ - 0.03533333f, timer);
			coffeeLayer.localPosition = new Vector3(coffeeLayer.localPosition.x, coffeeLayer.localPosition.y, z);
			yield return null;
		}
		while (sipAS.isPlaying)
		{
			yield return null;
		}
		inCoroutine = false;
		GameManager.instance.watchTowerManager.sips++;
		if (GameManager.instance.watchTowerManager.sips == 2 || GameManager.instance.watchTowerManager.sips == 4)
		{
			GameManager.instance.watchTowerManager.seq3NextSip = false;
			GameManager.instance.watchTowerManager.seq3NextClick = true;
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "ClickPicture");
		}
		else if (GameManager.instance.watchTowerManager.sips == 5)
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "GetOff");
			GameManager.instance.watchTowerManager.seq3CanGetOff = true;
			GameManager.instance.watchTowerManager.seq3NextSip = false;
			steamPS.SetActive(value: false);
			steamPS2.SetActive(value: false);
		}
		else
		{
			GameManager.instance.uIManager.controlsText.text = F2FLocalizedText.GetLocalizedText("ep4_controls", "Sip");
		}
	}

	public IEnumerator Hover(Transform transform)
	{
		transform.DOLocalMoveY(yAtStart - 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart + 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart - 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart + 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart - 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart + 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart - 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
		transform.DOLocalMoveY(yAtStart + 0.007f, 0.5f).SetEase(Ease.InOutQuad);
		yield return new WaitForSeconds(0.5f);
	}
}
