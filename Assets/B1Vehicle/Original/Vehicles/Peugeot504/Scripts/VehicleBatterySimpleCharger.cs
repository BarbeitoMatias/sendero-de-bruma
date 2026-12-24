using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    /// <summary>One held-E placement and one switch. Cable poses are baked meshes.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(190)]
    public sealed class VehicleBatterySimpleCharger : MonoBehaviour
    {
        public VehicleBatteryCharger station;
        public GameObject batteryGhost, parkedLeads, connectedLeads;
        public BoxCollider placementTarget;
        public float holdSeconds = .85f, retrieveSeconds = .45f;
        public Vector3 positivePark, negativePark;
        public Quaternion positiveParkRotation, negativeParkRotation;
        public Vector3 jawCenter = new Vector3(0, .0166f, 0);
        public bool LeadsConnected => station && station.DockedBattery;
        public bool IsBusy => owner;
        public float HoldProgress { get; private set; }
        enum Action { None, Place, Retrieve, Switch, Status }
        Action pending;
        PlayerObjectInteraction owner;
        Camera actionCamera;
        VehicleBatteryItem actionBattery, shownBattery;
        float started;
        int consumedFrame = -1;
        bool initialized;
        LakeFirstPerson player;
        readonly RaycastHit[] hits = new RaycastHit[64];

        void Awake() { if (!station) station = GetComponent<VehicleBatteryCharger>(); }
        bool Aim(Collider target, Camera camera, PlayerObjectInteraction interaction)
        {
            if (!target) return false;
            var ray = new Ray(camera.transform.position, camera.transform.forward);
            float reach = Mathf.Min(station.reach, interaction.pickupReach), distance;
            if (HorrorGame.Online.OnlineAuthority.IsRemoteActor(interaction) && target == placementTarget)
            {
                // The gray visual belongs to the local viewer. Its hidden collider
                // cannot determine whether a different actor can use the host dock.
                var box = placementTarget;
                var localRay = new Ray(box.transform.InverseTransformPoint(ray.origin), box.transform.InverseTransformVector(ray.direction));
                if (!new Bounds(box.center, box.size).IntersectRay(localRay, out float along)) return false;
                distance = Vector3.Distance(ray.origin, box.transform.TransformPoint(localRay.GetPoint(along)));
                if (distance > reach) return false;
            }
            else
            {
                if (!target.enabled || !target.gameObject.activeInHierarchy || !target.Raycast(ray, out var hit, reach)) return false;
                distance = hit.distance;
            }
            int count = Physics.RaycastNonAlloc(ray, hits, distance + .003f, interaction.interactionMask, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < count; i++)
            {
                var shape = hits[i].collider;
                if (!shape || shape == target || shape.transform.IsChildOf(interaction.transform)
                    || shape.transform.IsChildOf(transform)
                    || interaction.HeldObject && shape.transform.IsChildOf(interaction.HeldObject.transform)) continue;
                if (hits[i].distance < distance - .01f) return false;
            }
            return true;
        }

        Action Resolve(Camera camera, PlayerObjectInteraction interaction, out string prompt)
        {
            prompt = string.Empty;
            if (!station || !station.isActiveAndEnabled || !camera || !interaction || interaction.VehiclePocketed) return Action.None;
            if (owner == interaction) { prompt = pending == Action.Place ? "Mantener E  Colocar batería" : "Mantener E  Retirar batería"; return pending; }
            if (station.DockedBattery)
            {
                if (!interaction.HeldObject && Aim(station.DockedBattery.GetComponent<BoxCollider>(), camera, interaction))
                { prompt = station.IsReady ? "Mantener E  Recoger batería cargada" : "Mantener E  Retirar batería"; return Action.Retrieve; }
                if (!interaction.HeldObject && Aim(station.powerControl.powerButtonTarget, camera, interaction)
                    && Vector3.Dot(camera.transform.position - station.powerControl.powerButtonTarget.transform.position, transform.forward) < 0)
                { prompt = station.powerControl.SwitchOn ? "E  Apagar cargador" : "E  Encender cargador"; return Action.Switch; }
            }
            else if (interaction.HeldObject && interaction.HeldObject.GetComponent<VehicleBatteryItem>() && Aim(placementTarget, camera, interaction))
            { prompt = "Mantener E  Colocar batería"; return Action.Place; }
            if (!Aim(station.stationTarget, camera, interaction)) return Action.None;
            prompt = !station.DockedBattery ? "Traé la batería al lugar marcado" : station.IsReady ? "Batería cargada" : station.PreparationPrompt;
            return Action.Status;
        }

        public bool TryGetContext(Camera camera, PlayerObjectInteraction interaction, out string prompt)
        { prompt = string.Empty; return isActiveAndEnabled && Resolve(camera, interaction, out prompt) != Action.None; }

        public bool TryInteract(Camera camera, PlayerObjectInteraction interaction)
        {
            if (!isActiveAndEnabled) return false;
            var action = Resolve(camera, interaction, out _);
            if (action == Action.None) return false;
            if (consumedFrame == Time.frameCount || IsBusy) return true;
            consumedFrame = Time.frameCount;
            if (action == Action.Switch) { station.powerControl.SetSwitch(!station.powerControl.SwitchOn); return true; }
            if (action == Action.Status) return true;
            pending = action; owner = interaction; actionCamera = camera; started = Time.unscaledTime;
            actionBattery = action == Action.Place ? interaction.HeldObject.GetComponent<VehicleBatteryItem>() : station.DockedBattery;
            HoldProgress = 0;
            return true;
        }

        void Update()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            if (!owner) return;
            var target = pending == Action.Place ? (Collider)placementTarget : actionBattery ? actionBattery.GetComponent<BoxCollider>() : null;
            bool valid = station && station.isActiveAndEnabled && owner.isActiveAndEnabled
                && HorrorGame.Online.OnlineAuthority.ReadActionHeld(owner, owner.interactionKey)
                && !HorrorGame.Online.OnlineAuthority.ReadActionHeld(owner, Key.Escape)
                && !owner.VehiclePocketed && actionBattery && Aim(target, actionCamera, owner)
                && (pending == Action.Place ? owner.HeldObject && owner.HeldObject.GetComponent<VehicleBatteryItem>() == actionBattery && !station.DockedBattery
                    : !owner.HeldObject && station.DockedBattery == actionBattery);
            if (!valid) { Cancel(); return; }
            HoldProgress = Mathf.Clamp01((Time.unscaledTime - started) / (pending == Action.Place ? holdSeconds : retrieveSeconds));
            if (HoldProgress < 1) return;
            var interaction = owner; var action = pending; Cancel();
            if (action == Action.Place) station.SimplePlaceBattery(interaction);
            else station.WorkbenchRetrieveBattery(interaction);
            Refresh();
        }

        void LateUpdate() => Refresh();
        public void Refresh()
        {
            if (!station) return;
            bool docked = station.DockedBattery;
            if (!initialized || shownBattery != station.DockedBattery)
            {
                initialized = true; shownBattery = station.DockedBattery;
                if (parkedLeads) parkedLeads.SetActive(!docked);
                if (connectedLeads) connectedLeads.SetActive(docked);
                for (int i = 0; i < 2; i++)
                {
                    var clip = i == 0 ? station.positiveClamp : station.negativeClamp;
                    if (!clip) continue;
                    if (docked)
                    {
                        Quaternion turn = station.DockedBattery.transform.rotation * Quaternion.Euler(0, i == 0 ? 90 : -90, 90);
                        Vector3 terminal = station.DockedBattery.transform.TransformPoint(new Vector3(i == 0 ? -.105743f : .105743f, .085f, -.05957f));
                        clip.SetPositionAndRotation(terminal - turn * jawCenter, turn);
                    }
                    else clip.SetLocalPositionAndRotation(i == 0 ? positivePark : negativePark, i == 0 ? positiveParkRotation : negativeParkRotation);
                }
            }
            if (HorrorGame.Online.OnlineAuthority.LocalPlayer) player = HorrorGame.Online.OnlineAuthority.LocalPlayer;
            if (!player) player = FindAnyObjectByType<LakeFirstPerson>();
            var interaction = player ? player.GetComponent<PlayerObjectInteraction>() : null;
            bool preview = !docked && interaction && interaction.HeldObject && interaction.HeldObject.GetComponent<VehicleBatteryItem>()
                && Vector3.Distance(player.transform.position, station.placement.position) < 4f;
            if (batteryGhost && batteryGhost.activeSelf != preview) batteryGhost.SetActive(preview);
        }

        void Cancel() { owner = null; actionCamera = null; actionBattery = null; pending = Action.None; HoldProgress = 0; }
        void OnDisable() { Cancel(); if (batteryGhost) batteryGhost.SetActive(false); }
        void OnGUI()
        {
            if (!Application.isPlaying || !station) return;
            if (IsBusy && !HorrorGame.Online.OnlineAuthority.IsRemoteActor(owner))
            {
                var matrix = GUI.matrix; var color = GUI.color; var center = new Vector2(Screen.width * .5f, Screen.height * .5f);
                int lit = Mathf.CeilToInt(HoldProgress * 32);
                for (int i = 0; i < 32; i++)
                { GUI.color = i < lit ? new Color(.96f, .80f, .35f, .95f) : new Color(.8f, .8f, .8f, .25f); GUI.matrix = matrix; GUIUtility.RotateAroundPivot(i * 360 / 32f, center); GUI.DrawTexture(new Rect(center.x - 1, center.y - 19, 2, 4), Texture2D.whiteTexture); }
                GUI.matrix = matrix; GUI.color = color;
            }
            if (!player || !station.DockedBattery || Vector3.Distance(player.transform.position, transform.position) > station.hudDistance) return;
            string status = station.IsReady ? "Listo, la batería ya está cargada" : station.IsCharging ? "Cargando batería… " + Mathf.FloorToInt(station.Progress * 100) + "%"
                : station.powerControl.SupplyAvailable && station.Powered ? "Encendé el cargador" : "Sin corriente — carga en pausa";
            var rect = new Rect(Screen.width * .5f - 230, 45, 460, 54); GUI.Box(rect, status);
            var old = GUI.color; GUI.color = station.IsReady ? new Color(.25f, .8f, .3f) : new Color(.95f, .65f, .15f);
            GUI.DrawTexture(new Rect(rect.x + 15, rect.y + 36, (rect.width - 30) * station.Progress, 7), Texture2D.whiteTexture); GUI.color = old;
        }
    }
}

