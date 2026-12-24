using UnityEngine;

public class BirdMaterialChanger : MonoBehaviour
{
	public Material[] materials;

	private static int counter;

	private void Start()
	{
		ChangeMaterial();
	}

	private void ChangeMaterial()
	{
		GetComponentInChildren<SkinnedMeshRenderer>().sharedMaterial = materials[counter];
		counter++;
	}
}
