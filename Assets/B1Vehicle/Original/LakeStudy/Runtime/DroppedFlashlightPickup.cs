using System.Collections.Generic;
using HorrorGame.Vehicles;
using UnityEngine;

/// <summary>A dropped flashlight that can be recovered with the normal E interaction ray.</summary>
[DisallowMultipleComponent]
public sealed class DroppedFlashlightPickup : MonoBehaviour
{
    sealed class DoorCollisionPair
    {
        public Collider flashlight;
        public Collider panel;
        public bool previousIgnore;
        public bool changed;
        public bool seen;
    }

    FlashlightAnimatorParameter owner;
    readonly List<DoorCollisionPair> doorCollisionPairs = new List<DoorCollisionPair>();
    float nextDoorRefresh;

    public void Initialize(FlashlightAnimatorParameter source)
    {
        owner = source;
        if (isActiveAndEnabled) RefreshDoorCollisions();
    }

    void OnEnable() => RefreshDoorCollisions();

    void Update()
    {
        if (Time.unscaledTime >= nextDoorRefresh) RefreshDoorCollisions();
    }

    void RefreshDoorCollisions()
    {
        nextDoorRefresh = Time.unscaledTime + .5f;
        foreach (DoorCollisionPair pair in doorCollisionPairs) pair.seen = false;

        // This component exists only while dropped. Ignore moving door panels,
        // preserving contact with the chassis, floor, walls and the rest of the world.
        Collider[] flashlightColliders = GetComponentsInChildren<Collider>(true);
        Peugeot504DoorController[] doors = Object.FindObjectsOfType<Peugeot504DoorController>(true);
        foreach (Peugeot504DoorController door in doors)
        {
            Collider panel = door.panelCollider;
            if (!panel) continue;
            foreach (Collider flashlightCollider in flashlightColliders)
            {
                if (!flashlightCollider || flashlightCollider == panel || flashlightCollider.isTrigger) continue;
                DoorCollisionPair pair = doorCollisionPairs.Find(
                    entry => entry.flashlight == flashlightCollider && entry.panel == panel);
                if (pair == null)
                {
                    pair = new DoorCollisionPair
                    {
                        flashlight = flashlightCollider,
                        panel = panel,
                        previousIgnore = Physics.GetIgnoreCollision(flashlightCollider, panel)
                    };
                    doorCollisionPairs.Add(pair);
                }
                pair.seen = true;
                // IgnoreCollision can be lost when either collider is disabled.
                if (flashlightCollider.enabled && flashlightCollider.gameObject.activeInHierarchy
                    && panel.enabled && panel.gameObject.activeInHierarchy
                    && !Physics.GetIgnoreCollision(flashlightCollider, panel))
                {
                    Physics.IgnoreCollision(flashlightCollider, panel, true);
                    pair.changed = true;
                }
            }
        }

        for (int i = doorCollisionPairs.Count - 1; i >= 0; --i)
        {
            DoorCollisionPair pair = doorCollisionPairs[i];
            if (pair.seen && pair.flashlight && pair.panel) continue;
            RestorePair(pair);
            doorCollisionPairs.RemoveAt(i);
        }
    }

    static void RestorePair(DoorCollisionPair pair)
    {
        if (pair.changed && pair.flashlight && pair.panel)
            Physics.IgnoreCollision(pair.flashlight, pair.panel, pair.previousIgnore);
    }

    void OnDisable()
    {
        foreach (DoorCollisionPair pair in doorCollisionPairs) RestorePair(pair);
        doorCollisionPairs.Clear();
    }

    public bool TryCollect(PlayerObjectInteraction collector)
    {
        if (!owner || !collector) return false;
        owner.CollectDroppedFlashlight(this);
        return true;
    }
}

