using System.Collections;
using UnityEngine;

public class FovFood : MonoBehaviour
{
	public FovZoom fovZoom;

	public IEnumerator ZoomIn(float duration)
	{
		fovZoom.foodZoom = true;
		fovZoom.disableFov = true;
		yield return new WaitForSeconds(duration);
		fovZoom.foodZoom = false;
		fovZoom.disableFov = false;
	}
}
