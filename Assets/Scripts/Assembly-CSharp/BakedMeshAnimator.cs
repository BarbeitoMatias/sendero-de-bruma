using System.Collections.Generic;
using UnityEngine;

public class BakedMeshAnimator : MonoBehaviour
{
	public MeshRenderer animationMeshRenderer;

	public BakedMeshAnimation[] animations;

	public int startAnimation;

	private int currentAnimation;

	private MeshFilter meshFilter;

	public float currentFrame;

	private int currentFrameInt;

	private float currentSpeed;

	private bool pingPongToggle;

	public float playSpeedMultiplier = 1f;

	private int meshCacheCount;

	public float transitionFailsafe = 0.4f;

	private float failsafe;

	private int transitionFrame;

	private int anim;

	private bool transitioning = true;

	public bool crossfade;

	public bool crossfadeNormalFix;

	public float crossfadeFrequency = 0.05f;

	public float crossfadeWeightAdd = 0.221f;

	private bool doCrossfade;

	private float crossfadeWeight = 1f;

	private Mesh crossfadeMestTo;

	private Mesh crossfadeMeshStart;

	private Mesh crossfadeMeshEnd;

	private List<Vector3> vertsStart = new List<Vector3>();

	private List<Vector3> norms = new List<Vector3>();

	private Vector3[] vertsCurrent;

	private Vector3[] vertsDiff;

	private List<Vector3> meshVerts = new List<Vector3>();

	private float nextUpdate;

	private void Awake()
	{
		if (animationMeshRenderer == null)
		{
			animationMeshRenderer = GetComponent<MeshRenderer>();
		}
		if (animationMeshRenderer == null)
		{
			Debug.LogError("BakedMeshAnimator: " + this?.ToString() + " has no assigned MeshRenderer!");
		}
		meshFilter = animationMeshRenderer.GetComponent<MeshFilter>();
		meshCacheCount = animations[currentAnimation].meshes.Length;
		currentSpeed = animations[currentAnimation].playSpeed;
		CreateCrossFadeMesh();
		StartCrossfade();
		if (meshFilter.sharedMesh == null)
		{
			meshFilter.sharedMesh = animations[0].meshes[0];
		}
		SetAnimation(startAnimation);
	}

	public void AnimateUpdate()
	{
		if (animations.Length != 0)
		{
			Animate();
		}
	}

	public void SetAnimation(int _animation, int _transitionFrame)
	{
		if (currentAnimation != _animation)
		{
			transitionFrame = _transitionFrame;
			anim = _animation;
			SetAnimCommon();
		}
	}

	public void SetAnimation(int _animation)
	{
		if (currentAnimation != _animation)
		{
			transitionFrame = animations[currentAnimation].transitionFrame;
			anim = _animation;
			SetAnimCommon();
		}
	}

	private void SetAnimCommon()
	{
		base.enabled = true;
		transitioning = true;
		StartCrossfade();
	}

	public void Animate()
	{
		if (!animationMeshRenderer.isVisible)
		{
			return;
		}
		if (transitioning)
		{
			if (crossfade || (int)currentFrame == transitionFrame || failsafe > transitionFailsafe)
			{
				failsafe = 0f;
				transitioning = false;
				currentAnimation = anim;
				meshCacheCount = animations[currentAnimation].meshes.Length;
				currentSpeed = animations[currentAnimation].playSpeed;
				if (Time.time < 1f && animations[currentAnimation].randomStartFrame)
				{
					currentFrame = Random.Range(meshCacheCount, 0);
				}
				else if (crossfade)
				{
					currentFrame = animations[currentAnimation].crossfadeFrame;
				}
				else
				{
					currentFrame = animations[currentAnimation].transitionFrame;
				}
			}
			else
			{
				failsafe += Time.deltaTime;
			}
		}
		if (!doCrossfade)
		{
			if (animations[currentAnimation].pingPong)
			{
				PingPongFrame();
			}
			else
			{
				NextFrame();
			}
			if (currentFrameInt != (int)currentFrame)
			{
				currentFrameInt = (int)currentFrame;
				if (crossfade && crossfadeNormalFix)
				{
					animations[currentAnimation].meshes[(int)currentFrame].GetVertices(norms);
					crossfadeMeshEnd.SetVertices(norms);
				}
				else
				{
					meshFilter.sharedMesh = animations[currentAnimation].meshes[(int)currentFrame];
				}
			}
		}
		UpdateCrossfade();
	}

	public bool NextFrame()
	{
		currentFrame += currentSpeed * Time.deltaTime * playSpeedMultiplier;
		if (currentFrame > (float)(meshCacheCount + 1))
		{
			currentFrame = 0f;
			if (!animations[currentAnimation].loop)
			{
				base.enabled = false;
			}
			return true;
		}
		if (currentFrame >= (float)meshCacheCount)
		{
			currentFrame = (float)meshCacheCount - currentFrame;
			if (!animations[currentAnimation].loop)
			{
				base.enabled = false;
			}
			return true;
		}
		return false;
	}

	public bool PingPongFrame()
	{
		if (pingPongToggle)
		{
			currentFrame += currentSpeed * Time.deltaTime * playSpeedMultiplier;
		}
		else
		{
			currentFrame -= currentSpeed * Time.deltaTime * playSpeedMultiplier;
		}
		if (currentFrame <= 0f)
		{
			currentFrame = 0f;
			pingPongToggle = true;
			return true;
		}
		if (currentFrame >= (float)meshCacheCount)
		{
			pingPongToggle = false;
			currentFrame = meshCacheCount - 1;
			return true;
		}
		return false;
	}

	public void SetSpeedMultiplier(float speed)
	{
		playSpeedMultiplier = speed;
	}

	private void CrossfadeInit()
	{
		if (vertsDiff == null)
		{
			vertsDiff = new Vector3[vertsStart.Count];
		}
		crossfadeMestTo.GetVertices(meshVerts);
		for (int i = 0; i < vertsStart.Count; i++)
		{
			vertsDiff[i] = meshVerts[i] - vertsStart[i];
		}
	}

	private void CreateCrossFadeMesh()
	{
		if (crossfade)
		{
			crossfadeMeshStart = meshFilter.sharedMesh;
			crossfadeMeshStart.GetVertices(vertsStart);
			if (crossfadeMeshEnd == null)
			{
				crossfadeMeshEnd = new Mesh();
				crossfadeMeshEnd.MarkDynamic();
				crossfadeMeshEnd.SetVertices(vertsStart);
				crossfadeMeshEnd.triangles = crossfadeMeshStart.triangles;
				crossfadeMeshEnd.uv = crossfadeMeshStart.uv;
				crossfadeMeshStart.GetNormals(norms);
				crossfadeMeshEnd.SetNormals(norms);
			}
		}
	}

	private void StartCrossfade()
	{
		if (crossfade)
		{
			crossfadeMeshStart = meshFilter.sharedMesh;
			crossfadeMeshStart.GetVertices(vertsStart);
			doCrossfade = true;
			crossfadeWeight = 0f;
			crossfadeMeshEnd.SetVertices(vertsStart);
			meshFilter.mesh = crossfadeMeshEnd;
			crossfadeMeshStart.GetVertices(vertsStart);
			crossfadeMeshEnd.colors = crossfadeMeshStart.colors;
			if (vertsCurrent == null)
			{
				vertsCurrent = new Vector3[vertsStart.Count];
			}
		}
	}

	private void UpdateCrossfade()
	{
		if (!crossfade)
		{
			return;
		}
		nextUpdate += Time.deltaTime;
		if (nextUpdate < crossfadeFrequency)
		{
			return;
		}
		nextUpdate = 0f;
		if (crossfadeWeight >= 1f)
		{
			doCrossfade = false;
			return;
		}
		crossfadeMestTo = animations[currentAnimation].meshes[animations[currentAnimation].crossfadeFrame];
		if (crossfadeWeight == 0f)
		{
			CrossfadeInit();
		}
		for (int i = 0; i < vertsCurrent.Length; i++)
		{
			vertsCurrent[i] = vertsStart[i];
		}
		if (vertsDiff.Length == vertsStart.Count)
		{
			for (int j = 0; j < vertsCurrent.Length; j++)
			{
				vertsCurrent[j] += vertsDiff[j] * crossfadeWeight;
			}
			crossfadeMeshEnd.SetVertices(vertsCurrent);
			crossfadeWeight += crossfadeWeightAdd;
		}
	}
}
