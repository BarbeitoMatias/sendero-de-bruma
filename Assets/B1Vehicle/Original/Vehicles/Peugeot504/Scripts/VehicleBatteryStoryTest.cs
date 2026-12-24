using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    /// <summary>Replaceable story trigger plus development-only button. Does not own player input or animation.</summary>
    [DisallowMultipleComponent]
    [DefaultExecutionOrder(-200)]
    public sealed class VehicleBatteryStoryTest : MonoBehaviour
    {
        public VehicleBatteryItem battery;
        public Peugeot504VehicleController vehicle;
        public bool showTestControls = true;
        public bool enableHotkey = true;
        public AudioSource starterSource;
        public AudioClip weakStarterClip;
        string status;
        float statusUntil;
        bool wasCranking;
        Rect TestButtonRect => new Rect(Screen.width - Mathf.Min(305f, Screen.width - 24f) - 12f,
            12f, Mathf.Min(305f, Screen.width - 24f), 32f);

        public void DischargeBattery()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica || !battery) return;
            battery.Discharge();
            if (vehicle) vehicle.StopEngine();
            ShowStatus("Batería descargada. Sacala y conectala al cargador junto al poste.");
        }

        public void ShowStatus(string text)
        {
            status = text;
            statusUntil = Time.unscaledTime + 5f;
        }

        void Update()
        {
#if UNITY_EDITOR || DEVELOPMENT_BUILD
            if (enableHotkey && !HorrorGame.Online.OnlineAuthority.InputBlocked && Keyboard.current != null && Keyboard.current.f7Key.wasPressedThisFrame)
                DischargeBattery();
            // Capture a released-cursor click before walking input locks it back to the game view.
            else if (showTestControls && !HorrorGame.Online.OnlineAuthority.InputBlocked && Cursor.lockState != CursorLockMode.Locked && Mouse.current != null
                && Mouse.current.leftButton.wasPressedThisFrame)
            {
                Vector2 point = Mouse.current.position.ReadValue();
                point.y = Screen.height - point.y;
                if (TestButtonRect.Contains(point)) DischargeBattery();
            }
#endif
            if (!vehicle) return;
            var dash = vehicle.GetComponent<Peugeot504DashboardControls>();
            bool cranking = dash && dash.isActiveAndEnabled && dash.IsEngineStarting && dash.CanMoveIgnitionVisual();
            if (cranking && !wasCranking && !string.IsNullOrEmpty(vehicle.BatteryStartBlockReason)
                && battery && battery.IsMounted && starterSource && weakStarterClip)
                starterSource.PlayOneShot(weakStarterClip);
            if (!cranking && wasCranking && starterSource) starterSource.Stop();
            wasCranking = cranking;
        }

        void OnDisable()
        {
            if (starterSource) starterSource.Stop();
            wasCranking = false;
        }

        void OnGUI()
        {
            if (!Application.isPlaying) return;
#if UNITY_EDITOR || DEVELOPMENT_BUILD
            if (showTestControls)
            {
                if (GUI.Button(TestButtonRect, "Descargar batería (prueba) · F7")) DischargeBattery();
            }
#endif
            if (Time.unscaledTime >= statusUntil || string.IsNullOrEmpty(status)) return;
            float width = Mathf.Min(630f, Screen.width - 32f);
            var style = new GUIStyle(GUI.skin.box) { fontSize=16, alignment=TextAnchor.MiddleCenter, wordWrap=true };
            GUI.Box(new Rect((Screen.width-width)*.5f, Screen.height-185f, width, 58),status,style);
        }
    }
}


