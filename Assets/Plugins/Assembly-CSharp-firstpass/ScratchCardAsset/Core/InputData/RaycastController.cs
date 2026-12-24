using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace ScratchCardAsset.Core.InputData
{
	public class RaycastController
	{
		private GameObject scratchSurface;

		private List<CanvasGraphicRaycaster> raycasters;

		public RaycastController(GameObject surfaceObject, Canvas[] canvasesForRaycastsBlocking)
		{
			scratchSurface = surfaceObject;
			raycasters = new List<CanvasGraphicRaycaster>();
			if (surfaceObject.TryGetComponent<Image>(out var component) && component.canvas != null)
			{
				if (!component.canvas.TryGetComponent<CanvasGraphicRaycaster>(out var component2))
				{
					component2 = component.canvas.gameObject.AddComponent<CanvasGraphicRaycaster>();
				}
				if (component2 != null)
				{
					raycasters.Add(component2);
				}
			}
			if (canvasesForRaycastsBlocking == null)
			{
				return;
			}
			foreach (Canvas canvas in canvasesForRaycastsBlocking)
			{
				if (canvas != null)
				{
					if (!canvas.TryGetComponent<CanvasGraphicRaycaster>(out var component3))
					{
						component3 = canvas.gameObject.AddComponent<CanvasGraphicRaycaster>();
					}
					if (component3 != null)
					{
						raycasters.Add(component3);
					}
				}
			}
		}

		public bool IsBlock(Vector3 position)
		{
			bool result = false;
			foreach (CanvasGraphicRaycaster raycaster in raycasters)
			{
				if (!(raycaster == null))
				{
					List<RaycastResult> raycasts = raycaster.GetRaycasts(position);
					if (raycasts.Count != 0 && (raycasts.Count <= 0 || !(raycasts[0].gameObject == scratchSurface)))
					{
						result = true;
						break;
					}
				}
			}
			return result;
		}
	}
}
