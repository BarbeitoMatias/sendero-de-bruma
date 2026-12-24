using System;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>Owns one mounted battery and its connected/disconnected cable assemblies. Input stays with the vehicle.</summary>
    [DisallowMultipleComponent]
    public sealed class VehicleBatterySocket : MonoBehaviour
    {
        public Peugeot504HoodController hood;
        public Peugeot504VehicleController vehicle;
        public Transform mountPoint;
        public BoxCollider socketTarget;
        public VehicleBatteryItem initialBattery;
        public GameObject connectedCables;
        public GameObject parkedCables;
        public float reach = 2.25f;
        public VehicleBatteryItem InstalledBattery { get; private set; }
        readonly RaycastHit[] hits = new RaycastHit[96];

        void Awake()
        {
            if (initialBattery) Mount(initialBattery);
            else RefreshCables();
        }

        public bool TryGetContext(Camera camera, PlayerObjectInteraction player, out string prompt)
        {
            prompt = string.Empty;
            if (!camera || !player || player.VehiclePocketed || !mountPoint || !socketTarget
                || !hood || !hood.IsOpen) return false;
            Collider target = InstalledBattery ? InstalledBattery.GetComponent<BoxCollider>() : socketTarget;
            Ray ray = new Ray(camera.transform.position, camera.transform.forward);
            if (!target.Raycast(ray, out RaycastHit targetHit, Mathf.Min(reach, player.pickupReach))) return false;
            int count = Physics.RaycastNonAlloc(ray, hits, targetHit.distance + .002f, player.interactionMask, QueryTriggerInteraction.Collide);
            Array.Sort(hits, 0, count, HitComparer.Instance);
            for (int i = 0; i < count; i++)
            {
                Collider c = hits[i].collider;
                if (!c || c == socketTarget || c == target || c.isTrigger) continue;
                // This broad driving hull fills the engine bay. The moving hood has its own real collider.
                if (vehicle && c.gameObject == vehicle.gameObject && c is BoxCollider) continue;
                if (c.transform.IsChildOf(player.transform.root)) continue;
                if (player.HeldObject && c.transform.IsChildOf(player.HeldObject.transform)) continue;
                if (InstalledBattery && c.transform.IsChildOf(InstalledBattery.transform)) continue;
                if (hits[i].distance < targetHit.distance - .004f) return false;
            }
            if (vehicle && vehicle.SpeedKph > .35f) prompt = "Detené el auto para tocar la batería";
            else if (InstalledBattery) prompt = player.HeldObject ? "Dejá lo que llevás para sacar la batería" : "E  -  Sacar batería";
            else if (player.HeldObject && player.HeldObject.GetComponent<VehicleBatteryItem>()) prompt = "E  -  Colocar batería";
            else prompt = "Falta la batería";
            return true;
        }

        public bool TryInteract(Camera camera, PlayerObjectInteraction player)
        {
            if (!TryGetContext(camera, player, out _)) return false;
            if (vehicle && vehicle.SpeedKph > .35f) return true;
            if (InstalledBattery)
            {
                if (player.HeldObject) return true;
                VehicleBatteryItem item = InstalledBattery;
                item.transform.SetParent(null, true);
                item.SetMounted(null);
                Physics.SyncTransforms();
                // Use the normal pickup path, including reach and first-hit line of sight.
                if (!player.TryPickupFromSocket(item.GetComponent<HorrorGrabbable>(), vehicle ? vehicle.GetComponent<BoxCollider>() : null))
                { Mount(item); return true; }
                InstalledBattery = null;
                if (vehicle) vehicle.StopEngine();
                RefreshCables();
                return true;
            }
            if (!player.HeldObject) return true;
            var carried = player.HeldObject.GetComponent<VehicleBatteryItem>();
            if (!carried || carried.IsMounted || carried.Charger) return true;
            if (player.DetachHeldObject() != carried.GetComponent<HorrorGrabbable>()) return true;
            Mount(carried);
            return true;
        }

        public void ApplyOnlineReplica(VehicleBatteryItem battery)
        {
            InstalledBattery = battery;
            RefreshCables();
        }

        void Mount(VehicleBatteryItem item)
        {
            InstalledBattery = item;
            item.SetMounted(this);
            item.transform.SetParent(mountPoint, false);
            item.transform.localPosition = Vector3.zero;
            item.transform.localRotation = Quaternion.identity;
            item.transform.localScale = Vector3.one;
            Physics.SyncTransforms();
            RefreshCables();
        }

        void RefreshCables()
        {
            if (connectedCables) connectedCables.SetActive(InstalledBattery);
            if (parkedCables) parkedCables.SetActive(!InstalledBattery);
        }

        sealed class HitComparer : System.Collections.Generic.IComparer<RaycastHit>
        {
            public static readonly HitComparer Instance = new HitComparer();
            public int Compare(RaycastHit a, RaycastHit b) => a.distance.CompareTo(b.distance);
        }
    }
}
