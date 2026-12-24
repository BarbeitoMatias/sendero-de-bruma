using UnityEngine;

public class GammaCorrection : MonoBehaviour
{
	public float gammaValue = 1f;

	public Material gammaCorrectionMaterial;

	private void OnRenderImage(RenderTexture src, RenderTexture dest)
	{
		gammaCorrectionMaterial.SetFloat("_Gamma", gammaValue);
		Graphics.Blit(src, dest, gammaCorrectionMaterial);
	}
}
