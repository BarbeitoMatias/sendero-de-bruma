using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    [DefaultExecutionOrder(-150)]
    [DisallowMultipleComponent]
    public sealed class Peugeot504TrunkController : MonoBehaviour
    {
        [Header("References")]
        public Transform trunkLid;
        public BoxCollider panelCollider;
        public Transform interactionPoint;
        public Transform cargoVolume;
        public Transform cargoAnchor;
        public BoxCollider cargoRuntimeVolume;
        public PlayerObjectInteraction playerInteraction;

        [Header("Trunk lid")]
        public Vector3 localOpenAxis = Vector3.right;
        public float openAngleDeg = 63f;
        public float angularSpeedDegPerSec = 120f;
        public float interactionDistance = 2.4f;
        [Range(0f, 0.08f)] public float safetyMargin = 0.035f;

        [Header("Cargo")]
        public Vector3 cargoSizeMeters = new Vector3(0.82f, 0.24f, 0.48f);
        public int maxItems = 6;
        public float slotPadding = 0.05f;

        [Header("Input")]
        public Key toggleTrunkKey = Key.None;
        public Key cargoActionKey = Key.G;

        Quaternion closedLocalRotation;
        float targetOpen;
        float currentOpen;
        bool initialized;
        BoxCollider penetrationProbe;

        readonly List<StoredCargo> stored = new List<StoredCargo>();

        sealed class StoredCargo
        {
            public HorrorGrabbable item;
            public Transform originalParent;
            public bool originalCanGrab;
            public bool hadBody;
            public bool isKinematic;
            public bool useGravity;
            public bool detectCollisions;
            public RigidbodyInterpolation interpolation;
            public CollisionDetectionMode collisionMode;
            public RigidbodyConstraints constraints;
        }

        public bool IsOpen => currentOpen > 0.85f;
        public bool IsClosed => currentOpen < 0.05f;
        public float OpenAmount => currentOpen;
        public bool WantsOpen => targetOpen > 0.5f;
        public bool IsBlocked { get; private set; }
        public int StoredCount => stored.Count;

        void Awake() => Initialize();

        void OnEnable() => Initialize();

        public void Initialize()
        {
            if (initialized) return;
            if (!trunkLid) trunkLid = FindDeep(transform, "TrunkLid");
            if (!interactionPoint) interactionPoint = FindDeep(transform, "TrunkInteractionPoint");
            if (!cargoVolume) cargoVolume = FindDeep(transform, "TrunkCargoVolume");
            if (!cargoAnchor) cargoAnchor = FindDeep(transform, "TrunkCargoAnchor");
            if (!playerInteraction) playerInteraction = Object.FindObjectOfType<PlayerObjectInteraction>();
            if (!trunkLid) return;
            if (!panelCollider) panelCollider = trunkLid.GetComponentInChildren<BoxCollider>();

            closedLocalRotation = trunkLid.localRotation;
            initialized = true;
        }

        void Update()
        {
            Initialize();
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
            {
                if (!HorrorGame.Online.OnlineAuthority.InputBlocked && Keyboard.current != null && cargoActionKey != Key.None
                    && Keyboard.current[cargoActionKey].wasPressedThisFrame && CanLocalPlayerInteract())
                    HorrorGame.Online.OnlineAuthority.TrySendVehicleAction((int)(playerInteraction && playerInteraction.HeldObject
                        ? HorrorGame.Online.OnlineVehicleAction.CargoStore : HorrorGame.Online.OnlineVehicleAction.CargoRetrieve));
                return;
            }
            AnimateLid();
            if(HorrorGame.Online.OnlineAuthority.InputBlocked)return;

            var kb = Keyboard.current;
            if (kb == null || !CanLocalPlayerInteract()) return;

            // Opening/closing is handled by the same aimed E interaction as doors.
            if (cargoActionKey != Key.None && kb[cargoActionKey].wasPressedThisFrame && IsOpen)
            {
                if (playerInteraction && playerInteraction.HeldObject) TryStoreHeldObject();
                else TryRetrieveLastObject();
            }
        }

        void AnimateLid()
        {
            if (!initialized || !trunkLid) return;
            float normalizedSpeed = angularSpeedDegPerSec / Mathf.Max(1f, Mathf.Abs(openAngleDeg));
            float nextOpen = Mathf.MoveTowards(currentOpen, targetOpen, normalizedSpeed * Time.deltaTime);
            IsBlocked = false;

            // Sweep the full angular movement in steps of at most one degree. The
            // live compound collider is only moved after a candidate pose is safe.
            float start = currentOpen;
            int steps = Mathf.Max(1, Mathf.CeilToInt(Mathf.Abs(nextOpen - start) * Mathf.Abs(openAngleDeg)));
            for (int i = 1; i <= steps && !Mathf.Approximately(currentOpen, nextOpen); i++)
            {
                float candidate = Mathf.Lerp(start, nextOpen, (float)i / steps);
                if (WouldHitObstacle(candidate))
                {
                    IsBlocked = true;
                    break;
                }
                currentOpen = candidate;
            }

            ApplyPose();
        }

        void ApplyPose()
        {
            if (!trunkLid) return;
            trunkLid.localRotation = RotationFor(currentOpen);
        }

        public void ApplyOnlineState(float amount, bool wantsOpen)
        {
            Initialize();
            currentOpen = Mathf.Clamp01(amount);
            targetOpen = wantsOpen ? 1f : 0f;
            ApplyPose();
        }

        public void ApplyOnlineCargo(HorrorGrabbable[] items)
        {
            if (!HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            stored.Clear();
            if (items == null) return;
            foreach (var item in items) if (item) stored.Add(new StoredCargo { item = item, originalCanGrab = true });
        }
        public HorrorGrabbable StoredItem(int index) => index >= 0 && index < stored.Count ? stored[index].item : null;

        public bool ExecuteOnlineCargo(PlayerObjectInteraction actor, bool store)
        {
            if (!actor) return false;
            var previous = playerInteraction;
            playerInteraction = actor;
            try { return CanLocalPlayerInteract() && (store ? TryStoreHeldObject() : TryRetrieveLastObject()); }
            finally { playerInteraction = previous; }
        }

        Quaternion RotationFor(float amount)
        {
            Vector3 axis = localOpenAxis.sqrMagnitude > 0.0001f ? localOpenAxis.normalized : Vector3.right;
            return closedLocalRotation * Quaternion.AngleAxis(openAngleDeg * Mathf.Clamp01(amount), axis);
        }

        void PredictPanel(float amount, out Vector3 center, out Vector3 half, out Quaternion rotation)
        {
            Matrix4x4 parent = trunkLid.parent ? trunkLid.parent.localToWorldMatrix : Matrix4x4.identity;
            Matrix4x4 panelFromLid = trunkLid.worldToLocalMatrix * panelCollider.transform.localToWorldMatrix;
            Matrix4x4 proposed = parent * Matrix4x4.TRS(trunkLid.localPosition,
                RotationFor(amount), trunkLid.localScale) * panelFromLid;
            center = proposed.MultiplyPoint3x4(panelCollider.center);
            rotation = proposed.rotation;

            // Project each scaled basis vector into the proposed OBB frame. This
            // remains conservative under the vehicle's nonuniform scale and shear.
            Quaternion inverse = Quaternion.Inverse(rotation);
            Vector3 size = panelCollider.size * 0.5f;
            Vector3 x = inverse * proposed.MultiplyVector(Vector3.right * size.x);
            Vector3 y = inverse * proposed.MultiplyVector(Vector3.up * size.y);
            Vector3 z = inverse * proposed.MultiplyVector(Vector3.forward * size.z);
            half = new Vector3(
                Mathf.Abs(x.x) + Mathf.Abs(y.x) + Mathf.Abs(z.x),
                Mathf.Abs(x.y) + Mathf.Abs(y.y) + Mathf.Abs(z.y),
                Mathf.Abs(x.z) + Mathf.Abs(y.z) + Mathf.Abs(z.z)) + Vector3.one * safetyMargin;
        }

        bool WouldHitObstacle(float proposedOpenAmount)
        {
            if (!panelCollider || !panelCollider.enabled) return false;

            PredictPanel(proposedOpenAmount, out Vector3 center, out Vector3 half, out Quaternion rotation);
            PredictPanel(currentOpen, out Vector3 previousCenter, out Vector3 previousHalf,
                out Quaternion previousRotation);
            Collider[] hits = Physics.OverlapBox(center, half, rotation, ~0, QueryTriggerInteraction.Ignore);
            Transform vehicleRoot = transform.root;

            foreach (Collider hit in hits)
            {
                if (!hit || hit == panelCollider) continue;

                // Character contact is always authoritative, including the local
                // CharacterController whose skin collisions V12 deliberately ignores.
                bool isCharacter = hit.GetComponentInParent<CharacterController>()
                    || hit.GetComponentInParent<LakeFirstPerson>();
                if (!isCharacter)
                {
                    if (hit.transform.IsChildOf(vehicleRoot)) continue;
                    if (Physics.GetIgnoreLayerCollision(panelCollider.gameObject.layer, hit.gameObject.layer)
                        || Physics.GetIgnoreCollision(panelCollider, hit)) continue;
                }

                // If a scene starts with the safety envelope already overlapping,
                // permit only motion that does not deepen that penetration. The
                // query trigger stays away from gameplay and cannot push a body.
                float previousDepth = PenetrationDepth(hit, previousCenter, previousHalf, previousRotation);
                float candidateDepth = PenetrationDepth(hit, center, half, rotation);
                if (previousDepth > 0f && candidateDepth <= previousDepth + 0.0001f) continue;
                return true;
            }

            return false;
        }

        float PenetrationDepth(Collider obstacle, Vector3 center, Vector3 half, Quaternion rotation)
        {
            if (!penetrationProbe)
            {
                var probe = new GameObject("__Peugeot504TrunkCollisionProbe")
                {
                    hideFlags = HideFlags.HideAndDontSave
                };
                // ComputePenetration needs an enabled shape in this Editor. Keep
                // this trigger outside the world; use explicit poses for queries.
                probe.transform.position = Vector3.down * 10000f;
                penetrationProbe = probe.AddComponent<BoxCollider>();
                penetrationProbe.isTrigger = true;
            }

            penetrationProbe.size = half * 2f;
            return Physics.ComputePenetration(penetrationProbe, center, rotation,
                obstacle, obstacle.transform.position, obstacle.transform.rotation,
                out _, out float distance) ? distance : 0f;
        }

        bool CanLocalPlayerInteract()
        {
            if (!interactionPoint || !playerInteraction) return false;
            var movement = playerInteraction.GetComponentInParent<LakeFirstPerson>();
            if (!movement || !movement.enabled) return false;
            return Vector3.Distance(movement.transform.position, interactionPoint.position) <= interactionDistance;
        }

        public bool Toggle() => SetOpen(targetOpen < 0.5f);

        public bool SetOpen(bool open)
        {
            Initialize();
            targetOpen = open ? 1f : 0f;
            return true;
        }

        public void SetOpenImmediate(bool open)
        {
            Initialize();
            targetOpen = currentOpen = open ? 1f : 0f;
            IsBlocked = false;
            ApplyPose();
            Physics.SyncTransforms();
        }

        public bool TryStoreHeldObject()
        {
            Initialize();
            if (!IsOpen || !playerInteraction || !playerInteraction.HeldObject) return false;
            if (stored.Count >= maxItems) return false;

            HorrorGrabbable held = playerInteraction.HeldObject;
            if (!FitsCargo(held)) return false;

            HorrorGrabbable item = playerInteraction.DetachHeldObjectForStorage();
            if (!item) return false;

            var rec = new StoredCargo
            {
                item = item,
                originalParent = item.transform.parent,
                originalCanGrab = item.canGrab
            };

            Rigidbody body = item.Body ? item.Body : item.GetComponent<Rigidbody>();
            if (body)
            {
                rec.hadBody = true;
                rec.isKinematic = body.isKinematic;
                rec.useGravity = body.useGravity;
                rec.detectCollisions = body.detectCollisions;
                rec.interpolation = body.interpolation;
                rec.collisionMode = body.collisionDetectionMode;
                rec.constraints = body.constraints;

                if (!body.isKinematic)
                {
                    body.velocity = Vector3.zero;
                    body.angularVelocity = Vector3.zero;
                }
                body.collisionDetectionMode = CollisionDetectionMode.Discrete;
                body.isKinematic = true;
                body.useGravity = false;
                body.detectCollisions = false;
            }

            item.canGrab = false;
            item.transform.SetParent(transform, true);
            item.transform.SetPositionAndRotation(GetSlotWorldPosition(stored.Count), transform.rotation);
            stored.Add(rec);
            return true;
        }

        public bool TryRetrieveLastObject()
        {
            Initialize();
            if (!IsOpen || !playerInteraction || playerInteraction.HeldObject || stored.Count == 0) return false;

            int index = stored.Count - 1;
            StoredCargo rec = stored[index];
            stored.RemoveAt(index);
            if (rec == null || !rec.item) return false;

            HorrorGrabbable item = rec.item;
            item.transform.SetParent(rec.originalParent, true);

            Rigidbody body = item.Body ? item.Body : item.GetComponent<Rigidbody>();
            if (body && rec.hadBody)
            {
                body.collisionDetectionMode = CollisionDetectionMode.Discrete;
                body.isKinematic = rec.isKinematic;
                body.useGravity = rec.useGravity;
                body.detectCollisions = rec.detectCollisions;
                body.interpolation = rec.interpolation;
                body.constraints = rec.constraints;
                body.collisionDetectionMode = rec.collisionMode;
                if (!body.isKinematic)
                {
                    body.velocity = Vector3.zero;
                    body.angularVelocity = Vector3.zero;
                }
            }

            item.canGrab = rec.originalCanGrab;
            Vector3 outward = interactionPoint ? interactionPoint.position - transform.position : -transform.forward;
            outward.y = 0f;
            if (outward.sqrMagnitude < 0.001f) outward = -transform.forward;
            outward.Normalize();
            Vector3 staging = (interactionPoint ? interactionPoint.position : cargoAnchor.position)
                + outward * 0.35f + Vector3.up * 0.12f;
            item.transform.SetPositionAndRotation(staging, transform.rotation);

            if (playerInteraction.TryPickupFromStorage(item))
                return true;

            return false;
        }

        bool FitsCargo(HorrorGrabbable item)
        {
            Bounds b;
            if (!TryWorldBounds(item.gameObject, out b)) return true;

            Vector3 size = b.size;
            Vector3 capacity = cargoRuntimeVolume ? cargoRuntimeVolume.size : cargoSizeMeters;
            // Allow the object to be rotated into the cargo volume. Check the two useful
            // horizontal orientations, while keeping vertical height constrained.
            bool direct = size.x <= capacity.x - slotPadding
                       && size.y <= capacity.y - slotPadding
                       && size.z <= capacity.z - slotPadding;
            bool rotated = size.z <= capacity.x - slotPadding
                        && size.y <= capacity.y - slotPadding
                        && size.x <= capacity.z - slotPadding;
            return direct || rotated;
        }

        Vector3 GetSlotWorldPosition(int index)
        {
            Transform anchor = cargoAnchor ? cargoAnchor : transform;
            int columns = 3;
            int row = index / columns;
            int col = index % columns;

            float xStep = cargoSizeMeters.x / columns;
            float zStep = cargoSizeMeters.z / 2f;
            float x = (col - 1) * xStep;
            float z = (row - 0.5f) * zStep;
            float y = 0f;
            return anchor.position + transform.right * x + transform.forward * z + transform.up * y;
        }

        static bool TryWorldBounds(GameObject go, out Bounds bounds)
        {
            var renderers = go.GetComponentsInChildren<Renderer>(true);
            var colliders = go.GetComponentsInChildren<Collider>(true);
            bool has = false;
            bounds = default;

            foreach (var r in renderers)
            {
                if (!r) continue;
                if (!has) { bounds = r.bounds; has = true; }
                else bounds.Encapsulate(r.bounds);
            }

            if (!has)
            {
                foreach (var c in colliders)
                {
                    if (!c || !c.enabled) continue;
                    if (!has) { bounds = c.bounds; has = true; }
                    else bounds.Encapsulate(c.bounds);
                }
            }
            return has;
        }

        static Transform FindDeep(Transform root, string name)
        {
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
                if (t.name == name) return t;
            return null;
        }

        public bool IsWorldPointInsideCargo(Vector3 worldPoint)
        {
            if (!cargoRuntimeVolume) return false;
            Vector3 local = cargoRuntimeVolume.transform.InverseTransformPoint(worldPoint) - cargoRuntimeVolume.center;
            Vector3 half = cargoRuntimeVolume.size * 0.5f;
            const float epsilon = 0.015f;
            return Mathf.Abs(local.x) <= half.x + epsilon
                && Mathf.Abs(local.y) <= half.y + epsilon
                && Mathf.Abs(local.z) <= half.z + epsilon;
        }

        void OnDestroy()
        {
            if (!penetrationProbe) return;
            if (Application.isPlaying) Destroy(penetrationProbe.gameObject);
            else DestroyImmediate(penetrationProbe.gameObject);
        }

        public bool StoreHeldForQA() => TryStoreHeldObject();
        public bool RetrieveLastForQA() => TryRetrieveLastObject();
    }
}

