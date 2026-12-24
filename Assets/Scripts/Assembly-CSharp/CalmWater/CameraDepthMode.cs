using UnityEngine;

namespace CalmWater
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(Camera))]
	public class CameraDepthMode : MonoBehaviour
	{
		private void Start()
		{
			GetComponent<Camera>().depthTextureMode = DepthTextureMode.Depth;
		}

		private void OnEnable()
		{
			GetComponent<Camera>().depthTextureMode = DepthTextureMode.Depth;
		}

		private void OnDisable()
		{
			GetComponent<Camera>().depthTextureMode = DepthTextureMode.None;
		}
	}
}
