using System.Collections.Generic;
using UnityEngine;

public class Gun : MonoBehaviour
{
	public enum State
	{
		Idle = 0,
		Shoot = 1,
		Reload = 2
	}

	public float damage = 10f;

	public float range = 10f;

	public Camera fpsCam;

	public AudioSource GunShotAS;

	public AudioSource GunReloadAS;

	public Animator animator;

	private int bullets = 2;

	private float waitTime = 0.5f;

	private bool waiting;

	public ParticleSystem shellPrefab;

	public ParticleSystem shellPS;

	public ParticleSystem muzzleShotPS;

	public GameObject fleshEffectPrefab;

	public GameObject dustEffectPrefab;

	public GameObject woodEffectPrefab;

	public GameObject sparkEffectPrefab;

	public GameObject headshotPrefab;

	public GameObject[] bloodSplatterPrefabs;

	public List<GameObject> bloodSplatterGameobject = new List<GameObject>();

	public State state;

	private void Start()
	{
		state = State.Idle;
	}

	private void Update()
	{
		if (waiting)
		{
			waitTime -= Time.deltaTime;
			if (waitTime <= 0f)
			{
				waiting = false;
				waitTime = 0.5f;
			}
		}
		if (Input.GetMouseButtonDown(0) && state == State.Idle)
		{
			Shoot();
		}
		else if (Input.GetMouseButtonDown(1) && state == State.Idle)
		{
			animator.SetTrigger("Reload");
			GunReloadAS.Play();
			bullets = 2;
		}
	}

	public void Shoot()
	{
		waiting = true;
		if (bullets <= 0)
		{
			return;
		}
		animator.SetTrigger("Shoot");
		GunShotAS.Play();
		muzzleShotPS.Play();
		if (Physics.Raycast(fpsCam.transform.position, fpsCam.transform.forward, out var hitInfo, range))
		{
			Debug.Log(hitInfo.transform.name);
			if (hitInfo.transform.gameObject != null)
			{
				if (hitInfo.transform.gameObject.tag == "Zombie")
				{
					Object.Instantiate(fleshEffectPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal)).transform.parent = hitInfo.transform;
					GameObject item = Object.Instantiate(bloodSplatterPrefabs[Random.Range(0, bloodSplatterPrefabs.Length)], hitInfo.point, Quaternion.LookRotation(hitInfo.normal));
					bloodSplatterGameobject.Add(item);
				}
				else if (hitInfo.transform.gameObject.tag == "Dust")
				{
					Object.Instantiate(dustEffectPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal)).transform.parent = hitInfo.transform;
					Object.Instantiate(sparkEffectPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal)).transform.parent = hitInfo.transform;
				}
				else if (hitInfo.transform.gameObject.tag == "Spark")
				{
					Object.Instantiate(sparkEffectPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal)).transform.parent = hitInfo.transform;
				}
				else if (hitInfo.transform.gameObject.tag == "Wood")
				{
					Object.Instantiate(woodEffectPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal)).transform.parent = hitInfo.transform;
					Object.Instantiate(sparkEffectPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal)).transform.parent = hitInfo.transform;
				}
				Zombie componentInParent = hitInfo.transform.GetComponentInParent<Zombie>();
				if (componentInParent != null)
				{
					if (hitInfo.transform.gameObject.name.Contains("Head"))
					{
						componentInParent.Die();
						componentInParent.headshotAS.Play();
						GameObject obj = Object.Instantiate(headshotPrefab, hitInfo.point, Quaternion.LookRotation(hitInfo.normal));
						obj.transform.parent = hitInfo.transform;
						obj.transform.position += new Vector3(0f, 0.5f, 0f);
						MinigameManager.instance.IncreaseScore(15);
					}
					else if (componentInParent.shotsHit == 1)
					{
						componentInParent.Die();
						MinigameManager.instance.IncreaseScore(10);
					}
					else if (componentInParent.shotsHit < 1)
					{
						componentInParent.Hit();
						componentInParent.shotsHit++;
					}
				}
			}
		}
		bullets--;
		if (bullets == 0)
		{
			animator.SetTrigger("Reload");
			GunReloadAS.Play();
			bullets = 2;
		}
	}

	public void CreateParticles()
	{
		ParticleSystem component = Object.Instantiate(shellPrefab).GetComponent<ParticleSystem>();
		component.transform.parent = shellPS.transform;
		component.transform.localPosition = Vector3.zero;
		component.transform.localEulerAngles = Vector3.zero;
		component.Play();
	}
}
