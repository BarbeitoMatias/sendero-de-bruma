using System.Collections;
using UnityEngine;

public class LandingSpotController : MonoBehaviour
{
	public bool _rotateAfterLanding = true;

	public bool _randomRotate = true;

	public Vector2 _autoCatchDelay = new Vector2(10f, 20f);

	public Vector2 _autoDismountDelay = new Vector2(10f, 20f);

	public float _maxBirdDistance = 20f;

	public float _minBirdDistance = 5f;

	public bool _takeClosest;

	public FlockController _flock;

	public bool _landOnStart;

	public bool _soarLand = true;

	public bool _onlyBirdsAbove;

	public float _landingSpeedModifier = 0.5f;

	public float _closeToSpotSpeedModifier = 1f;

	public float _releaseSpeedModifier = 3f;

	public float _landingTurnSpeedModifier = 5f;

	public Transform _featherPS;

	[HideInInspector]
	public ParticleSystem _featherParticles;

	[HideInInspector]
	public Transform _transformCache;

	[HideInInspector]
	public int _activeLandingSpots;

	[Range(0.01f, 1f)]
	public float _snapLandDistance = 0.05f;

	public float _landedRotateSpeed = 2f;

	public bool _drawGizmos = true;

	public float _gizmoSize = 0.2f;

	public bool _parentBirdToSpot;

	public bool _abortLanding;

	[Range(1f, 20f)]
	public float _abortLandingTimer = 10f;

	public float idleAnimationDelayMin = 0.1f;

	public float idleAnimationDelayMax = 0.75f;

	public void Start()
	{
		if (_transformCache == null)
		{
			_transformCache = base.transform;
		}
		if (_flock == null)
		{
			_flock = (FlockController)Object.FindObjectOfType(typeof(FlockController));
			Debug.Log(this?.ToString() + " has no assigned FlockController, a random FlockController has been assigned");
		}
		if ((bool)_featherPS)
		{
			_featherParticles = _featherPS.GetComponent<ParticleSystem>();
		}
		if (_landOnStart)
		{
			StartCoroutine(InstantLandOnStart(0.1f));
		}
	}

	public void ScareAll()
	{
		ScareAll(0f, 1f);
	}

	public void ScareAll(float minDelay, float maxDelay)
	{
		for (int i = 0; i < _transformCache.childCount; i++)
		{
			if (_transformCache.GetChild(i).GetComponent<LandingSpot>() != null)
			{
				_transformCache.GetChild(i).GetComponent<LandingSpot>().ReleaseFlockChild();
			}
		}
	}

	public void LandAll()
	{
		for (int i = 0; i < _transformCache.childCount; i++)
		{
			if (_transformCache.GetChild(i).GetComponent<LandingSpot>() != null)
			{
				LandingSpot component = _transformCache.GetChild(i).GetComponent<LandingSpot>();
				StartCoroutine(component.GetFlockChild(0f, 2f));
			}
		}
	}

	public IEnumerator InstantLandOnStart(float delay)
	{
		yield return new WaitForSeconds(delay);
		for (int i = 0; i < _transformCache.childCount; i++)
		{
			if (_transformCache.GetChild(i).GetComponent<LandingSpot>() != null)
			{
				_transformCache.GetChild(i).GetComponent<LandingSpot>().InstantLand();
			}
		}
	}

	public IEnumerator InstantLand(float delay)
	{
		yield return new WaitForSeconds(delay);
		for (int i = 0; i < _transformCache.childCount; i++)
		{
			if (_transformCache.GetChild(i).GetComponent<LandingSpot>() != null)
			{
				_transformCache.GetChild(i).GetComponent<LandingSpot>().InstantLand();
			}
		}
	}
}
