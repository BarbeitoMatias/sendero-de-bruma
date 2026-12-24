using UnityEngine;
namespace HorrorGame.Vehicles
{
    [ExecuteAlways, DisallowMultipleComponent]
    public sealed class Peugeot504TrunkFinish : MonoBehaviour
    {
        public Renderer[] interiorSurfaces;
        MaterialPropertyBlock properties;
        void OnEnable() => UpdateSurfaces();
        void LateUpdate() => UpdateSurfaces();
        void UpdateSurfaces()
        {
            if (interiorSurfaces == null) return;
            if (properties == null) properties = new MaterialPropertyBlock();
            foreach (var surface in interiorSurfaces)
            {
                if (!surface) continue;
                surface.GetPropertyBlock(properties);
                properties.SetMatrix("_VehicleWorldToLocal", transform.worldToLocalMatrix);
                surface.SetPropertyBlock(properties);
            }
        }
    }
}
