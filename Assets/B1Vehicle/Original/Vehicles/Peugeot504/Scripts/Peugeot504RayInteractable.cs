using UnityEngine;

namespace HorrorGame.Vehicles
{
    public enum Peugeot504RayInteractableKind
    {
        Door,
        Seat,
        Trunk,
        Hood
    }

    [DisallowMultipleComponent]
    public sealed class Peugeot504RayInteractable : MonoBehaviour
    {
        public Peugeot504OccupantSystem owner;
        public Peugeot504RayInteractableKind kind;
        [Range(0, 3)] public int seatIndex;

        public bool IsValidFor(Peugeot504OccupantSystem system)
        {
            if (!system || owner != system) return false;
            if (kind == Peugeot504RayInteractableKind.Trunk || kind == Peugeot504RayInteractableKind.Hood) return true;
            return seatIndex >= 0 && seatIndex <= 3;
        }
    }
}
