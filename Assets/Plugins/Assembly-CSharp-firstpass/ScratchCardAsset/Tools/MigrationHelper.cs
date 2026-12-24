using System.Reflection;
using UnityEngine;
using UnityEngine.UI;

namespace ScratchCardAsset.Tools
{
	public class MigrationHelper
	{
		private Object migratedObject;

		public void StartMigrate(ScratchCardManager scratchCardManager)
		{
			if (scratchCardManager == null)
			{
				return;
			}
			bool flag = false;
			if (scratchCardManager.MeshRendererCard == null)
			{
				FieldInfo field = scratchCardManager.GetType().GetField("MeshCard");
				object value = field.GetValue(scratchCardManager);
				if (value != null)
				{
					GameObject gameObject = (GameObject)value;
					if (gameObject != null && gameObject.TryGetComponent<MeshRenderer>(out var component))
					{
						scratchCardManager.MeshRendererCard = component;
						field.SetValue(scratchCardManager, null);
						flag = true;
					}
				}
			}
			if (scratchCardManager.SpriteRendererCard == null)
			{
				FieldInfo field2 = scratchCardManager.GetType().GetField("SpriteCard");
				object value2 = field2.GetValue(scratchCardManager);
				if (value2 != null)
				{
					GameObject gameObject2 = (GameObject)value2;
					if (gameObject2 != null && gameObject2.TryGetComponent<SpriteRenderer>(out var component2))
					{
						scratchCardManager.SpriteRendererCard = component2;
						field2.SetValue(scratchCardManager, null);
						flag = true;
					}
				}
			}
			if (scratchCardManager.CanvasRendererCard == null)
			{
				FieldInfo field3 = scratchCardManager.GetType().GetField("ImageCard");
				object value3 = field3.GetValue(scratchCardManager);
				if (value3 != null)
				{
					GameObject gameObject3 = (GameObject)value3;
					if (gameObject3 != null && gameObject3.TryGetComponent<Image>(out var component3))
					{
						scratchCardManager.CanvasRendererCard = component3;
						field3.SetValue(scratchCardManager, null);
						flag = true;
					}
				}
			}
			if (flag)
			{
				migratedObject = scratchCardManager;
				Debug.Log($"The migration for {scratchCardManager} was successful!", scratchCardManager);
			}
		}

		public void FinishMigrate()
		{
			if (migratedObject != null)
			{
				MarkAsDirty(migratedObject);
				migratedObject = null;
			}
		}

		private void MarkAsDirty(Object unityObject)
		{
		}
	}
}
