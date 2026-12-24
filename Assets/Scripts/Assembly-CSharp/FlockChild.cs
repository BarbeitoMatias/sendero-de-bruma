using UnityEngine;

public class FlockChild : MonoBehaviour
{
	[HideInInspector]
	public FlockController _spawner;

	[HideInInspector]
	public Vector3 _wayPoint;

	[HideInInspector]
	public float _speed;

	[HideInInspector]
	public bool _dived = true;

	[HideInInspector]
	public float _damping;

	[HideInInspector]
	public bool _soar = true;

	[HideInInspector]
	public bool _landing;

	[HideInInspector]
	public bool _landed;

	[HideInInspector]
	public LandingSpot _landingSpot;

	[HideInInspector]
	public float _targetSpeed;

	[HideInInspector]
	public bool _move = true;

	public GameObject _model;

	public Transform _modelT;

	[HideInInspector]
	public float _avoidValue;

	[HideInInspector]
	public float _avoidDistance;

	private float _soarTimer;

	private bool _instantiated;

	private static int _updateNextSeed;

	private int _updateSeed = -1;

	[HideInInspector]
	public bool _avoid = true;

	public Transform _thisT;

	public Vector3 _landingPosOffset;

	[HideInInspector]
	public bool _animationIsBaked;

	public BakedMeshAnimator _bakedAnimator;

	public Animation _modelAnimation;

	public Animator _animator;

	private float _acceleration = 20f;

	[HideInInspector]
	public string currentAnim;

	[HideInInspector]
	public bool _closeToSpot;

	private float distance;

	private bool _avoiding;

	private AnimationState flapState;

	private AnimationState soarState;

	private AnimationState idleState;

	public Vector3 _landingOffsetFix = new Vector3(0f, 0.1f, 0f);

	public void Start()
	{
		FindRequiredComponents();
		if (_spawner == null)
		{
			base.enabled = false;
			return;
		}
		Wander();
		InvokeRepeating("FindWaypoint", 0f, 20f);
		SetRandomScale();
		FindWaypoint();
		_thisT.position = _wayPoint;
		RandomizeStartAnimationFrame();
		InitAvoidanceValues();
		_speed = _spawner._minSpeed;
		_spawner._activeChildren += 1f;
		_instantiated = true;
		if (_spawner._skipFrame)
		{
			_updateNextSeed++;
			_updateSeed = _updateNextSeed;
			_updateNextSeed %= 1;
		}
	}

	public void BirdUpdate()
	{
		if (this == null || !_instantiated)
		{
			return;
		}
		if (!_spawner._skipFrame || _spawner._updateCounter == _updateSeed)
		{
			if (_spawner.LimitPitchRotation || _landing)
			{
				LimitRotationOfModel();
			}
			if (!_landing)
			{
				SoarTimeLimit();
				CheckForDistanceToWaypoint();
				RotationBasedOnWaypointOrAvoidance();
				Move();
			}
			else
			{
				if (!_move)
				{
					RotateBird();
					if ((bool)_bakedAnimator && _bakedAnimator.isActiveAndEnabled)
					{
						_bakedAnimator.AnimateUpdate();
					}
					return;
				}
				if (distance > 5f)
				{
					_wayPoint = GetLandingSpotPosition() + _landingSpot._preLandWaypoint;
					if (_landingSpot._preLandWaypoint.sqrMagnitude > 0f && Vector3.Distance(_wayPoint, _thisT.position) < 1f)
					{
						_wayPoint = GetLandingSpotPosition();
						_landingSpot._preLandWaypoint = Vector3.zero;
					}
				}
				else
				{
					_wayPoint = _landingSpot._transformCache.position + _landingPosOffset + _landingOffsetFix * _thisT.localScale.y;
				}
				_damping = _landingSpot._controller._landingTurnSpeedModifier;
				RotationBasedOnWaypointOrAvoidance();
				Move();
				Landing();
			}
		}
		if ((bool)_bakedAnimator && _bakedAnimator.isActiveAndEnabled)
		{
			_bakedAnimator.AnimateUpdate();
		}
	}

	private void Landing()
	{
		if (currentAnim == "Idle")
		{
			return;
		}
		distance = Vector3.Distance(GetLandingSpotPosition(), _thisT.position);
		if (distance < 8f && distance >= 1f)
		{
			if (distance < 4f)
			{
				if (currentAnim != "Flap")
				{
					if (!_animationIsBaked)
					{
						if (!_animator)
						{
							_modelAnimation.CrossFade(_spawner._flapAnimation, 0.5f);
						}
						else
						{
							_animator.CrossFade(_spawner._flapAnimation, 0.5f);
						}
					}
					else
					{
						_bakedAnimator.SetAnimation(0, -1);
						_bakedAnimator.SetSpeedMultiplier(_spawner._maxAnimationSpeed);
					}
					currentAnim = "Flap";
				}
			}
			else if (_landingSpot._controller._soarLand)
			{
				if (currentAnim != "Soar")
				{
					if (!_animationIsBaked)
					{
						if (!_animator)
						{
							_modelAnimation.CrossFade(_spawner._soarAnimation, 0.5f);
						}
						else
						{
							_animator.CrossFade(_spawner._soarAnimation, 0.5f);
						}
					}
					else
					{
						_bakedAnimator.SetAnimation(1);
						_bakedAnimator.SetSpeedMultiplier(_spawner._minAnimationSpeed);
					}
					currentAnim = "Soar";
				}
			}
			else if (currentAnim != "Flap")
			{
				if (!_animationIsBaked)
				{
					if (!_animator)
					{
						_modelAnimation.CrossFade(_spawner._flapAnimation, 0.5f);
					}
					else
					{
						_animator.CrossFade(_spawner._flapAnimation, 0.5f);
					}
				}
				else
				{
					_bakedAnimator.SetAnimation(0, -1);
					_bakedAnimator.SetSpeedMultiplier(_spawner._maxAnimationSpeed);
				}
				currentAnim = "Flap";
			}
			_targetSpeed = _spawner._maxSpeed * _landingSpot._controller._landingSpeedModifier;
		}
		else
		{
			if (!(distance < 1f))
			{
				return;
			}
			_thisT.position += (GetLandingSpotPosition() - base.transform.position).normalized * _spawner._newDelta * _landingSpot._controller._closeToSpotSpeedModifier * _targetSpeed;
			_closeToSpot = true;
			if (distance < _landingSpot._controller._snapLandDistance)
			{
				if (currentAnim != "Idle")
				{
					Invoke("Idle", Random.Range(_landingSpot._controller.idleAnimationDelayMin, _landingSpot._controller.idleAnimationDelayMax));
					currentAnim = "Idle";
				}
				_move = false;
				_thisT.position = GetLandingSpotPosition();
				_modelT.localRotation = Quaternion.identity;
				_thisT.eulerAngles = new Vector3(0f, _thisT.rotation.eulerAngles.y, 0f);
				_damping = 0.75f;
			}
			else
			{
				_speed = _spawner._minSpeed * 0.2f;
			}
		}
	}

	private void Idle()
	{
		if (!_animationIsBaked)
		{
			if (!_animator)
			{
				_modelAnimation.CrossFade(_spawner._idleAnimation, 0.5f);
			}
			else
			{
				_animator.CrossFade(_spawner._idleAnimation, 0.5f);
			}
		}
		else
		{
			_bakedAnimator.SetAnimation(2, -1);
		}
	}

	public Vector3 GetLandingSpotPosition()
	{
		return _landingSpot._transformCache.position + _landingPosOffset + _landingOffsetFix * _thisT.localScale.y;
	}

	public void RotateBird()
	{
		if (_landingSpot._controller._rotateAfterLanding && !(_thisT.rotation.eulerAngles == _landingSpot._transformCache.rotation.eulerAngles))
		{
			Quaternion rotation = _landingSpot._landingChild._thisT.rotation;
			Vector3 eulerAngles = rotation.eulerAngles;
			eulerAngles.x = Mathf.LerpAngle(_thisT.rotation.eulerAngles.x, _landingSpot._transformCache.rotation.eulerAngles.x, _landingSpot._controller._landedRotateSpeed * _spawner._newDelta);
			eulerAngles.z = Mathf.LerpAngle(_thisT.rotation.eulerAngles.z, _landingSpot._transformCache.rotation.eulerAngles.z, _landingSpot._controller._landedRotateSpeed * _spawner._newDelta);
			eulerAngles.y = Mathf.LerpAngle(_thisT.rotation.eulerAngles.y, _landingSpot._transformCache.rotation.eulerAngles.y, _landingSpot._controller._landedRotateSpeed * _spawner._newDelta);
			rotation.eulerAngles = eulerAngles;
			_thisT.rotation = rotation;
		}
	}

	public void OnDisable()
	{
		CancelInvoke();
		if ((bool)_spawner)
		{
			_spawner._activeChildren -= 1f;
		}
	}

	public void OnEnable()
	{
		if (!_instantiated)
		{
			return;
		}
		_spawner._activeChildren += 1f;
		if (_animationIsBaked)
		{
			if (_landing)
			{
				_bakedAnimator.SetAnimation(2);
			}
			else
			{
				_bakedAnimator.SetAnimation(0);
			}
		}
		else if (_landing)
		{
			_modelAnimation.Play(_spawner._idleAnimation);
		}
		else
		{
			_modelAnimation.Play(_spawner._flapAnimation);
		}
	}

	public void FindRequiredComponents()
	{
		if (_thisT == null)
		{
			_thisT = base.transform;
		}
		if (_model == null)
		{
			_model = _thisT.Find("Model").gameObject;
		}
		if (_modelT == null)
		{
			_modelT = _model.transform;
		}
		if (_bakedAnimator != null)
		{
			_animationIsBaked = true;
		}
		else if (!(_modelAnimation != null) && !(_animator != null))
		{
			_modelAnimation = _model.GetComponent<Animation>();
			if (!_modelAnimation)
			{
				_animator = _model.GetComponent<Animator>();
			}
			if (!_modelAnimation && !_animator)
			{
				_animationIsBaked = true;
			}
			else
			{
				_animationIsBaked = false;
			}
			if (_bakedAnimator == null)
			{
				_bakedAnimator = GetComponent<BakedMeshAnimator>();
			}
			if (_bakedAnimator == null)
			{
				_bakedAnimator = _model.GetComponent<BakedMeshAnimator>();
			}
		}
	}

	public void RandomizeStartAnimationFrame()
	{
		if (_animationIsBaked || (bool)_animator)
		{
			return;
		}
		foreach (AnimationState item in _modelAnimation)
		{
			item.time = Random.value * item.length;
		}
	}

	public void InitAvoidanceValues()
	{
		_avoidValue = Random.Range(0.3f, 0.1f);
		if (_spawner._birdAvoidDistanceMax != _spawner._birdAvoidDistanceMin)
		{
			_avoidDistance = Random.Range(_spawner._birdAvoidDistanceMax, _spawner._birdAvoidDistanceMin);
		}
		else
		{
			_avoidDistance = _spawner._birdAvoidDistanceMin;
		}
	}

	public void SetRandomScale()
	{
		float num = Random.Range(_spawner._minScale, _spawner._maxScale);
		_thisT.localScale = new Vector3(num, num, num);
	}

	public void SoarTimeLimit()
	{
		if (_soar && _spawner._soarMaxTime > 0f)
		{
			if (_soarTimer > _spawner._soarMaxTime)
			{
				Flap();
				_soarTimer = 0f;
			}
			else
			{
				_soarTimer += _spawner._newDelta;
			}
		}
	}

	public void CheckForDistanceToWaypoint()
	{
		if (!_landing && (_thisT.position - _wayPoint).magnitude < _spawner._waypointDistance)
		{
			Wander();
		}
	}

	public void RotationBasedOnWaypointOrAvoidance()
	{
		if (!_avoiding)
		{
			Vector3 vector = _wayPoint - _thisT.position;
			if (_targetSpeed > -1f && vector != Vector3.zero)
			{
				Quaternion b = Quaternion.LookRotation(vector);
				_thisT.rotation = Quaternion.Slerp(_thisT.rotation, b, _spawner._newDelta * _damping);
			}
			if (_spawner._childTriggerPos && (_thisT.position - _spawner._posBuffer).magnitude < 1f)
			{
				_spawner.SetFlockRandomPosition();
			}
		}
	}

	private void Move()
	{
		if (_move)
		{
			ChangeSpeed();
			if (!_closeToSpot)
			{
				_thisT.position += _thisT.forward * _speed * _spawner._newDelta;
			}
			if (Avoidance() && !_avoiding)
			{
				_avoiding = true;
				Invoke("AvoidNoLonger", Random.Range(0.25f, 0.5f));
			}
		}
	}

	private void AvoidNoLonger()
	{
		_avoiding = false;
	}

	private void ChangeSpeed()
	{
		if (_speed < _targetSpeed)
		{
			_speed += _acceleration * _spawner._newDelta;
		}
		else if (_speed > _targetSpeed)
		{
			_speed -= _acceleration * _spawner._newDelta;
		}
	}

	public bool Avoidance()
	{
		if (!_avoid || !_spawner._birdAvoid)
		{
			return false;
		}
		Vector3 forward = _modelT.forward;
		bool result = false;
		Vector3 position = _thisT.position;
		Quaternion rotation = _thisT.rotation;
		Vector3 eulerAngles = _thisT.rotation.eulerAngles;
		if (Physics.Raycast(_thisT.position, forward + _modelT.right * _avoidValue, out var hitInfo, _avoidDistance, _spawner._avoidanceMask))
		{
			if (_landing)
			{
				_damping = _spawner._minDamping;
			}
			eulerAngles.y -= (float)_spawner._birdAvoidHorizontalForce * _spawner._newDelta * _damping;
			rotation.eulerAngles = eulerAngles;
			_thisT.rotation = rotation;
			result = true;
		}
		else if (Physics.Raycast(_thisT.position, forward + _modelT.right * (0f - _avoidValue), out hitInfo, _avoidDistance, _spawner._avoidanceMask))
		{
			if (_landing)
			{
				_damping = _spawner._minDamping;
			}
			eulerAngles.y += (float)_spawner._birdAvoidHorizontalForce * _spawner._newDelta * _damping;
			rotation.eulerAngles = eulerAngles;
			_thisT.rotation = rotation;
			result = true;
		}
		if (_spawner._birdAvoidDown && !_landing && Physics.Raycast(_thisT.position, -Vector3.up, out hitInfo, _avoidDistance, _spawner._avoidanceMask))
		{
			eulerAngles.x -= (float)_spawner._birdAvoidVerticalForce * _spawner._newDelta * _damping;
			rotation.eulerAngles = eulerAngles;
			_thisT.rotation = rotation;
			position.y += (float)_spawner._birdAvoidVerticalForce * _spawner._newDelta * 0.01f;
			_thisT.position = position;
			result = true;
		}
		if (_spawner._birdAvoidUp && !_landing && Physics.Raycast(_thisT.position, Vector3.up, out hitInfo, _avoidDistance, _spawner._avoidanceMask))
		{
			eulerAngles.x += (float)_spawner._birdAvoidVerticalForce * _spawner._newDelta * _damping;
			rotation.eulerAngles = eulerAngles;
			_thisT.rotation = rotation;
			position.y -= (float)_spawner._birdAvoidVerticalForce * _spawner._newDelta * 0.01f;
			_thisT.position = position;
			result = true;
		}
		return result;
	}

	public void LimitRotationOfModel()
	{
		Quaternion localRotation = _modelT.localRotation;
		Vector3 eulerAngles = localRotation.eulerAngles;
		if ((((_soar && _spawner._flatSoar) || (_spawner._flatFly && !_soar)) && _wayPoint.y > _thisT.position.y) || _landing)
		{
			eulerAngles.x = Mathf.LerpAngle(_modelT.localEulerAngles.x, 0f - _thisT.localEulerAngles.x, _spawner._newDelta * 1.75f);
			localRotation.eulerAngles = eulerAngles;
			_modelT.localRotation = localRotation;
		}
		else
		{
			eulerAngles.x = Mathf.LerpAngle(_modelT.localEulerAngles.x, 0f, _spawner._newDelta * 1.75f);
			localRotation.eulerAngles = eulerAngles;
			_modelT.localRotation = localRotation;
		}
	}

	public void Wander()
	{
		if (!_landing)
		{
			_damping = Random.Range(_spawner._minDamping, _spawner._maxDamping);
			_targetSpeed = Random.Range(_spawner._minSpeed, _spawner._maxSpeed);
			if (this != null)
			{
				SetRandomMode();
			}
		}
	}

	public void Wander(float delay)
	{
		if (!_landing)
		{
			_damping = Random.Range(_spawner._minDamping, _spawner._maxDamping);
			_targetSpeed = Random.Range(_spawner._minSpeed, _spawner._maxSpeed);
			if (this != null)
			{
				Invoke("SetRandomMode", delay);
			}
		}
	}

	public void SetRandomMode()
	{
		CancelInvoke("SetRandomMode");
		if (!_dived && Random.value < _spawner._soarFrequency)
		{
			Soar();
		}
		else if (!_dived && Random.value < _spawner._diveFrequency)
		{
			Dive();
		}
		else
		{
			Flap();
		}
	}

	public void Flap(float crossfadeSeconds = 0.5f)
	{
		FindWaypoint();
		if (currentAnim == "Flap" || !_move)
		{
			return;
		}
		if (!_animationIsBaked)
		{
			if (!_animator)
			{
				_modelAnimation.CrossFade(_spawner._flapAnimation, crossfadeSeconds);
			}
			else
			{
				_animator.CrossFade(_spawner._flapAnimation, crossfadeSeconds);
			}
		}
		else
		{
			CachedAnimationHandler("flap");
		}
		_soar = false;
		_dived = false;
		currentAnim = "Flap";
		AnimationSpeed();
	}

	public void FindWaypoint()
	{
		Vector3 zero = Vector3.zero;
		zero.x = Random.Range(0f - _spawner._spawnSphere, _spawner._spawnSphere) + _spawner._posBuffer.x;
		zero.z = Random.Range(0f - _spawner._spawnSphereDepth, _spawner._spawnSphereDepth) + _spawner._posBuffer.z;
		zero.y = Random.Range(0f - _spawner._spawnSphereHeight, _spawner._spawnSphereHeight) + _spawner._posBuffer.y;
		_wayPoint = zero;
	}

	public void Soar(float crossfadeSeconds = 0.75f)
	{
		FindWaypoint();
		if (currentAnim == "Soar" || !_move)
		{
			return;
		}
		if (!_animationIsBaked)
		{
			if (!_animator)
			{
				_modelAnimation.CrossFade(_spawner._soarAnimation, crossfadeSeconds);
			}
			else
			{
				_animator.CrossFade(_spawner._soarAnimation, crossfadeSeconds);
			}
		}
		else
		{
			CachedAnimationHandler("soar");
		}
		_soar = true;
		currentAnim = "Soar";
	}

	public void CachedAnimationHandler(string type)
	{
		if ((bool)_bakedAnimator)
		{
			switch (type)
			{
			case "flap":
				_bakedAnimator.SetAnimation(0);
				break;
			case "soar":
				_bakedAnimator.SetAnimation(1);
				break;
			case "idle":
				_bakedAnimator.SetAnimation(2);
				break;
			}
		}
	}

	public void Dive()
	{
		if (!_animationIsBaked)
		{
			if (!_animator)
			{
				_modelAnimation.CrossFade(_spawner._soarAnimation, 0.2f);
			}
			else
			{
				_animator.CrossFade(_spawner._soarAnimation, 0.2f);
			}
		}
		else
		{
			CachedAnimationHandler("soar");
		}
		currentAnim = "Soar";
		_wayPoint = _thisT.position;
		_wayPoint.y -= _spawner._diveValue;
		_dived = true;
	}

	public void AnimationSpeed()
	{
		if (_animationIsBaked)
		{
			if (!_dived && !_landing)
			{
				_bakedAnimator.SetSpeedMultiplier(Random.Range(_spawner._minAnimationSpeed, _spawner._maxAnimationSpeed));
			}
			else
			{
				_bakedAnimator.SetSpeedMultiplier(_spawner._maxAnimationSpeed);
			}
		}
		else if (!_animator)
		{
			if (flapState == null)
			{
				flapState = _modelAnimation[_spawner._flapAnimation];
				idleState = _modelAnimation[_spawner._idleAnimation];
				soarState = _modelAnimation[_spawner._soarAnimation];
			}
			float speed = ((_dived || _landing) ? _spawner._maxAnimationSpeed : Random.Range(_spawner._minAnimationSpeed, _spawner._maxAnimationSpeed));
			if (currentAnim == "Flap")
			{
				flapState.speed = speed;
			}
			else if (currentAnim == "Soar")
			{
				soarState.speed = speed;
			}
			else if (currentAnim == "Soar")
			{
				idleState.speed = speed;
			}
		}
		else if (!_dived && !_landing)
		{
			_animator.speed = Random.Range(_spawner._minAnimationSpeed, _spawner._maxAnimationSpeed);
		}
		else
		{
			_animator.speed = _spawner._maxAnimationSpeed;
		}
	}
}
