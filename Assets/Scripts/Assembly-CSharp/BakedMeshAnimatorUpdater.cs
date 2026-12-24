using UnityEngine;

public class BakedMeshAnimatorUpdater : MonoBehaviour
{
	private BakedMeshAnimator animatedMesh;

	private BakedMeshAnimator[] children;

	public bool updateChildren;

	public bool randomizeSpeed;

	public float minSpeedMultiplier = 1f;

	public float maxSpeedMultiplier = 1f;

	private void Start()
	{
		if (updateChildren)
		{
			children = base.transform.GetComponentsInChildren<BakedMeshAnimator>();
			for (int i = 0; i < children.Length; i++)
			{
				if (randomizeSpeed)
				{
					children[i].SetSpeedMultiplier(Random.Range(minSpeedMultiplier, maxSpeedMultiplier));
				}
			}
		}
		else
		{
			animatedMesh = GetComponent<BakedMeshAnimator>();
			if (randomizeSpeed)
			{
				animatedMesh.SetSpeedMultiplier(Random.Range(minSpeedMultiplier, maxSpeedMultiplier));
			}
		}
	}

	private void Update()
	{
		if (updateChildren)
		{
			for (int i = 0; i < children.Length; i++)
			{
				children[i].AnimateUpdate();
			}
		}
		else
		{
			animatedMesh.AnimateUpdate();
		}
	}
}
