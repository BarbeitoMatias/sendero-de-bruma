using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Shared temporary lens focus for vehicle service; never moves the player or camera.</summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(950)]
    public sealed class VehicleWheelServiceFocus : MonoBehaviour
    {
        public VehicleWheelService service;

        public Camera ZoomCamera => zoomCamera;
        public bool IsZooming => zoomCamera;
        public float OriginalFov => originalFov;

        Camera zoomCamera;
        float originalFov;

        void LateUpdate()
        {
            if (!Application.isPlaying
                || (service && service.vehicle && service.vehicle.occupantSystem
                    && service.vehicle.occupantSystem.LocalPlayerSeated))
            {
                Restore();
                return;
            }

            Camera requested = service && service.isActiveAndEnabled && service.FastenerBusy
                ? service.FastenerViewCamera : VehicleBatteryCharger.ActiveFocusCamera;
            if (requested && requested != zoomCamera)
            {
                Restore();
                zoomCamera = requested;
                originalFov = requested.fieldOfView;
            }
            if (!zoomCamera) return;

            float target = requested ? Mathf.Max(35f, originalFov * .59f) : originalFov;
            zoomCamera.fieldOfView = Mathf.Lerp(zoomCamera.fieldOfView, target,
                1f - Mathf.Exp(-Time.unscaledDeltaTime * 8f));
            if (!requested && Mathf.Abs(zoomCamera.fieldOfView - originalFov) < .01f) Restore();
        }

        void OnDisable() { Restore(); }
        void OnDestroy() { Restore(); }

        void Restore()
        {
            if (zoomCamera) zoomCamera.fieldOfView = originalFov;
            zoomCamera = null;
        }
    }
}
