using System.Collections;
using UnityEngine;

public class LandingSpot : MonoBehaviour
{
	[HideInInspector]
	public FlockChild _landingChild;

	[HideInInspector]
	public bool _landing;

	public LandingSpotController _controller;

	public Transform _transformCache;

	public Vector3 _preLandWaypoint;

	private Vector3 _cachePreLandingWaypoint;

	private float _distance;

	public void Start()
	{
		if (_transformCache == null)
		{
			_transformCache = base.transform;
		}
		_cachePreLandingWaypoint = _preLandWaypoint;
		if (_controller == null)
		{
			_controller = _transformCache.parent.GetComponent<LandingSpotController>();
		}
		if (_controller._autoCatchDelay.x > 0f)
		{
			StartCoroutine(GetFlockChild(_controller._autoCatchDelay.x, _controller._autoCatchDelay.y));
		}
		if (_controller._randomRotate && _controller._parentBirdToSpot)
		{
			Debug.LogWarning(_controller?.ToString() + "\nEnabling random rotate and parent bird to spot is not yet available, disabling random rotate");
			_controller._randomRotate = false;
		}
	}

	public IEnumerator GetFlockChild(float minDelay, float maxDelay)
	{
		yield return new WaitForSeconds(Random.Range(minDelay, maxDelay));
		if (!_controller._flock.gameObject.activeInHierarchy || !(_landingChild == null))
		{
			yield break;
		}
		FlockChild flockChild = null;
		for (int i = 0; i < _controller._flock._roamers.Count; i++)
		{
			FlockChild flockChild2 = _controller._flock._roamers[i];
			if (!(flockChild2 != null) || flockChild2._landing || !flockChild2.gameObject.activeInHierarchy)
			{
				continue;
			}
			flockChild2._landingSpot = this;
			_distance = Vector3.Distance(flockChild2._thisT.position, _transformCache.position);
			if (!_controller._onlyBirdsAbove)
			{
				if (flockChild == null && _controller._maxBirdDistance > _distance && _controller._minBirdDistance < _distance)
				{
					flockChild = flockChild2;
					if (!_controller._takeClosest)
					{
						break;
					}
				}
				else if (flockChild != null && Vector3.Distance(flockChild._thisT.position, _transformCache.position) > _distance)
				{
					flockChild = flockChild2;
				}
			}
			else if (flockChild == null && flockChild2._thisT.position.y > _transformCache.position.y && _controller._maxBirdDistance > _distance && _controller._minBirdDistance < _distance)
			{
				flockChild = flockChild2;
				if (!_controller._takeClosest)
				{
					break;
				}
			}
			else if (flockChild != null && flockChild2._thisT.position.y > _transformCache.position.y && Vector3.Distance(flockChild._thisT.position, _transformCache.position) > _distance)
			{
				flockChild = flockChild2;
			}
		}
		if (flockChild != null)
		{
			if (_controller._abortLanding)
			{
				Invoke("ReleaseFlockChild", _controller._abortLandingTimer);
			}
			_landingChild = flockChild;
			if (_controller._parentBirdToSpot)
			{
				_landingChild.transform.SetParent(base.transform);
			}
			_landing = true;
			_landingChild._landing = true;
			if (_controller._autoDismountDelay.x > 0f)
			{
				Invoke("ReleaseFlockChild", Random.Range(_controller._autoDismountDelay.x, _controller._autoDismountDelay.y));
			}
			_controller._activeLandingSpots++;
			RandomRotate();
		}
		else if (_controller._autoCatchDelay.x > 0f)
		{
			StartCoroutine(GetFlockChild(_controller._autoCatchDelay.x, _controller._autoCatchDelay.y));
		}
	}

	public void InstantLand()
	{
		if (!_controller._flock.gameObject.activeInHierarchy || !(_landingChild == null))
		{
			return;
		}
		FlockChild flockChild = null;
		for (int i = 0; i < _controller._flock._roamers.Count; i++)
		{
			FlockChild flockChild2 = _controller._flock._roamers[i];
			if (!flockChild2._landing)
			{
				flockChild = flockChild2;
			}
		}
		if (flockChild != null)
		{
			_landingChild = flockChild;
			if (_controller._parentBirdToSpot)
			{
				_landingChild.transform.SetParent(base.transform);
			}
			_landingChild._move = false;
			flockChild._speed = 0f;
			flockChild._targetSpeed = 0f;
			flockChild._landingSpot = this;
			_landing = true;
			_controller._activeLandingSpots++;
			_landingChild._landing = true;
			_landingChild._thisT.position = _landingChild.GetLandingSpotPosition();
			if (_controller._randomRotate)
			{
				_landingChild._thisT.Rotate(Vector3.up, Random.Range(0f, 360f));
			}
			else
			{
				_landingChild._thisT.rotation = _transformCache.rotation;
			}
			if (!_landingChild._animationIsBaked)
			{
				if (!_landingChild._animator)
				{
					_landingChild._modelAnimation.Play(_landingChild._spawner._idleAnimation);
				}
				else
				{
					_landingChild._animator.Play(_landingChild._spawner._idleAnimation);
				}
			}
			else
			{
				_landingChild._bakedAnimator.SetAnimation(2, -1);
			}
			if (_controller._autoDismountDelay.x > 0f)
			{
				Invoke("ReleaseFlockChild", Random.Range(_controller._autoDismountDelay.x, _controller._autoDismountDelay.y));
			}
		}
		else if (_controller._autoCatchDelay.x > 0f)
		{
			StartCoroutine(GetFlockChild(_controller._autoCatchDelay.x, _controller._autoCatchDelay.y));
		}
	}

	public void ReleaseFlockChild()
	{
		if (!_controller._flock.gameObject.activeInHierarchy || !(_landingChild != null))
		{
			return;
		}
		_preLandWaypoint = _cachePreLandingWaypoint;
		EmitFeathers();
		_landingChild._modelT.localEulerAngles = new Vector3(0f, 0f, 0f);
		_landing = false;
		_landingChild._avoid = true;
		_landingChild._closeToSpot = false;
		_landingChild._damping = _landingChild._spawner._maxDamping;
		_landingChild._targetSpeed = Random.Range(_landingChild._spawner._minSpeed, _landingChild._spawner._maxSpeed);
		_landingChild._move = true;
		_landingChild._landing = false;
		_landingChild.currentAnim = "";
		_landingChild.Flap(0.1f);
		if (_controller._parentBirdToSpot)
		{
			_landingChild._spawner.AddChildToParent(_landingChild._thisT);
		}
		_landingChild._wayPoint = new Vector3(_landingChild._wayPoint.x + 5f, _transformCache.position.y + 5f, _landingChild._wayPoint.z + 5f);
		_landingChild._damping = 0.1f;
		if (_controller._autoCatchDelay.x > 0f)
		{
			StartCoroutine(GetFlockChild(_controller._autoCatchDelay.x + 0.1f, _controller._autoCatchDelay.y + 0.1f));
		}
		_controller._activeLandingSpots--;
		if (_controller._abortLanding)
		{
			CancelInvoke("ReleaseFlockChild");
			if (_landingChild.currentAnim != "Idle")
			{
				_landingChild.FindWaypoint();
			}
		}
		_landingChild = null;
	}

	public void RandomRotate()
	{
		if (_controller._randomRotate)
		{
			Quaternion rotation = _transformCache.rotation;
			Vector3 eulerAngles = rotation.eulerAngles;
			eulerAngles.y = Random.Range(-180, 180);
			rotation.eulerAngles = eulerAngles;
			_transformCache.rotation = rotation;
		}
	}

	public void EmitFeathers()
	{
		if (!(_controller._featherPS == null))
		{
			_controller._featherPS.position = _landingChild._thisT.position;
			_controller._featherParticles.Emit(Random.Range(0, 3));
		}
	}
}
