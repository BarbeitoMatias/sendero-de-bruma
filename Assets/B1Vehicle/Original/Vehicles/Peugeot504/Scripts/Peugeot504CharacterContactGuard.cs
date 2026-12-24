using System.Collections.Generic;
using System.Threading;
using Unity.Collections;
using UnityEngine;

namespace HorrorGame.Vehicles
{
    /// <summary>
    /// The character capsule blocks the vehicle. Animated skin bounds are visual
    /// selection shapes, not additional static obstacles for the vehicle solver.
    /// </summary>
    [DisallowMultipleComponent]
    [RequireComponent(typeof(Rigidbody))]
    [DefaultExecutionOrder(-300)]
    public sealed class Peugeot504CharacterContactGuard : MonoBehaviour
    {
        public Rigidbody body;
        const float DiscoveryInterval = .5f;
        float nextDiscovery;
        readonly List<ContactPair> pairs = new List<ContactPair>();
        readonly HashSet<Collider> vehicleShapes = new HashSet<Collider>();
        readonly HashSet<Collider> visualShapes = new HashSet<Collider>();
        readonly Dictionary<Collider, bool> originalContactFlags = new Dictionary<Collider, bool>();
        ContactSnapshot contactSnapshot;
        int suppressedContacts;

        // Immutable snapshots are published by the main thread. Contact callbacks
        // may run on physics workers: never access Unity objects from that path.
        sealed class ContactSnapshot
        {
            public readonly HashSet<int> vehicle = new HashSet<int>();
            public readonly HashSet<int> characters = new HashSet<int>();
        }

        sealed class ContactPair
        {
            public Collider vehicle;
            public Collider visual;
            public bool ownsIgnore;
        }

        public int TrackedPairCount => pairs.Count;
        public int SuppressedCharacterContactCount => Volatile.Read(ref suppressedContacts);

        void Awake() => RefreshContacts();
        void OnEnable()
        {
            if (!Application.isPlaying) return;
            RefreshContacts();
            Physics.ContactModifyEvent += FilterCharacterImpulses;
            Physics.ContactModifyEventCCD += FilterCharacterImpulses;
        }

        void FixedUpdate()
        {
            if (Time.unscaledTime >= nextDiscovery) RefreshContacts();
            else EnsureIgnored();
        }

        // CharacterController.Move runs in Update. Also restore the ignore after
        // entering/exiting a seat re-enables the character's visual colliders.
        void Update() => EnsureIgnored();

        public void RefreshContacts()
        {
            if (!Application.isPlaying || !isActiveAndEnabled) return;
            if (!body) body = GetComponent<Rigidbody>();
            nextDiscovery = Time.unscaledTime + DiscoveryInterval;
            vehicleShapes.Clear();
            visualShapes.Clear();
            var snapshot = new ContactSnapshot();

            if (body)
            {
                foreach (Collider shape in body.GetComponentsInChildren<Collider>(true))
                    if (shape && !(shape is WheelCollider) && !shape.isTrigger
                        && shape.attachedRigidbody == body
                        && !shape.GetComponentInParent<CharacterController>()
                        && !shape.GetComponentInParent<VehicleWheelItem>()
                        && !shape.GetComponentInParent<VehicleWheelTool>())
                    {
                        vehicleShapes.Add(shape);
                        snapshot.vehicle.Add(shape.GetInstanceID());
                        if (!originalContactFlags.ContainsKey(shape))
                            originalContactFlags.Add(shape, shape.hasModifiableContacts);
                        shape.hasModifiableContacts = true;
                    }
            }

            foreach (CharacterController character in Object.FindObjectsOfType<CharacterController>(true))
            {
                // Seated characters are temporarily parented to the car. Keep
                // discovering them so their first on-foot physics step is covered.
                if (!character || character.transform == transform) continue;
                snapshot.characters.Add(character.GetInstanceID());
                foreach (SkinnedMeshRenderer skin in character.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                foreach (Collider visual in skin.GetComponents<Collider>())
                    if (visual && !(visual is CharacterController) && !visual.isTrigger
                        // Occupants are parented under the car while seated. Their
                        // disabled skin boxes temporarily inherit this Rigidbody;
                        // retain the pairs through that handoff for immediate exit.
                        && (!visual.attachedRigidbody || (visual.attachedRigidbody == body
                            && character.transform.IsChildOf(transform)))
                        && visual.GetComponentInParent<CharacterController>() == character
                        && !visual.GetComponentInParent<VehicleWheelItem>()
                        && !visual.GetComponentInParent<VehicleWheelTool>())
                        visualShapes.Add(visual);
            }

            Volatile.Write(ref contactSnapshot, snapshot);

            for (int i = pairs.Count - 1; i >= 0; i--)
            {
                ContactPair pair = pairs[i];
                if (pair.vehicle && pair.visual && vehicleShapes.Contains(pair.vehicle)
                    && visualShapes.Contains(pair.visual)) continue;
                Restore(pair);
                pairs.RemoveAt(i);
            }

            foreach (Collider vehicle in vehicleShapes)
            foreach (Collider visual in visualShapes)
            {
                bool known = false;
                foreach (ContactPair pair in pairs)
                    if (pair.vehicle == vehicle && pair.visual == visual) { known = true; break; }
                if (!known) pairs.Add(new ContactPair { vehicle = vehicle, visual = visual });
            }
            EnsureIgnored();
        }

        void FilterCharacterImpulses(PhysicsScene scene, NativeArray<ModifiableContactPair> contacts)
        {
            var snapshot = Volatile.Read(ref contactSnapshot);
            if (snapshot == null) return;
            for (int i = 0; i < contacts.Length; i++)
            {
                var pair = contacts[i];
                if (!((snapshot.vehicle.Contains(pair.colliderInstanceID)
                        && snapshot.characters.Contains(pair.otherColliderInstanceID))
                    || (snapshot.vehicle.Contains(pair.otherColliderInstanceID)
                        && snapshot.characters.Contains(pair.colliderInstanceID)))) continue;
                // Keep the capsule's native sweeps/ground support. Only suppress
                // the solver impulse that would move a dynamic car away from an
                // infinitely heavy character (landings or moving panel overlap).
                for (int contact = 0; contact < pair.contactCount; contact++)
                    pair.IgnoreContact(contact);
                Interlocked.Add(ref suppressedContacts, pair.contactCount);
            }
        }

        void EnsureIgnored()
        {
            if (!Application.isPlaying) return;
            foreach (ContactPair pair in pairs)
            {
                if (!pair.vehicle || !pair.visual || !pair.vehicle.enabled || !pair.visual.enabled
                    || !pair.vehicle.gameObject.activeInHierarchy || !pair.visual.gameObject.activeInHierarchy)
                    continue;
                // A pre-existing ignored pair belongs to its original system. If
                // that system later restores it, take ownership only at that point.
                if (Physics.GetIgnoreCollision(pair.vehicle, pair.visual)) continue;
                Physics.IgnoreCollision(pair.vehicle, pair.visual, true);
                pair.ownsIgnore = true;
            }
        }

        static void Restore(ContactPair pair)
        {
            if (pair.ownsIgnore && pair.vehicle && pair.visual)
                Physics.IgnoreCollision(pair.vehicle, pair.visual, false);
        }

        void OnDisable()
        {
            Physics.ContactModifyEvent -= FilterCharacterImpulses;
            Physics.ContactModifyEventCCD -= FilterCharacterImpulses;
            Volatile.Write(ref contactSnapshot, null);
            foreach (var flag in originalContactFlags)
                if (flag.Key) flag.Key.hasModifiableContacts = flag.Value;
            originalContactFlags.Clear();
            foreach (ContactPair pair in pairs) Restore(pair);
            pairs.Clear();
            vehicleShapes.Clear();
            visualShapes.Clear();
        }
    }
}
