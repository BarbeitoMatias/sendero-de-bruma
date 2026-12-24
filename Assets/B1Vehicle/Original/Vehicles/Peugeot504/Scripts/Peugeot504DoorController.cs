using UnityEngine;

namespace HorrorGame.Vehicles
{
    [DefaultExecutionOrder(-150)]
    [DisallowMultipleComponent]
    public sealed class Peugeot504DoorController : MonoBehaviour
    {
        [Tooltip("Signed local Z rotation used for the fully open pose. Positive/negative controls left/right opening direction.")]
        public float openAngleDeg = 60f;

        [Min(1f)]
        public float angularSpeedDegPerSec = 150f;

        [Tooltip("Solid collider that follows the physical door panel.")]
        public BoxCollider panelCollider;

        [Header("Character safety")]
        [Tooltip("Stops the moving door before it sweeps through the player or another CharacterController.")]
        public bool blockOnCharacter = true;

        [Range(0f, 0.08f)]
        public float characterSafetyMargin = 0.06f;

        [Tooltip("Outer character skin ignored by the door sweep. The remaining capsule core still blocks, so a light edge graze does not stop the door but an occupied swing path does.")]
        [Range(0f, 0.12f)]
        public float characterCoreInset = 0.055f;

        Quaternion closedLocalRotation;
        float targetOpen;
        float currentOpen;
        bool initialized;
        bool entryPassageReserved;
        BoxCollider penetrationProbe;
        CapsuleCollider characterPenetrationProbe;

        public bool IsOpen => currentOpen > 0.85f;
        public bool IsClosed => currentOpen < 0.05f;
        public float OpenAmount => currentOpen;
        public bool WantsOpen => targetOpen > .5f;
        public bool IsBlocked { get; private set; }
        public Collider BlockingCollider { get; private set; }
        public bool IsClosing => targetOpen < .5f && !IsClosed;
        public bool CanEnter => CanPassNow();

        // Re-evaluate the actual parent pose: a fully open door can become
        // obstructed after the parked car moves, without another swing update.
        public bool CanPassNow() => WantsOpen && currentOpen >= .98f && !IsPassageBlocked;

        public bool IsPassageBlocked
        {
            get
            {
                Initialize();
                if (!panelCollider || !panelCollider.enabled) return false;
                PredictPanel(currentOpen, out Vector3 center, out Vector3 half, out Quaternion rotation);
                foreach (Collider hit in Physics.OverlapBox(center, half, rotation, ~0, QueryTriggerInteraction.Ignore))
                {
                    if (!hit || hit == panelCollider || hit.transform.IsChildOf(transform.root)) continue;
                    if (hit.GetComponentInParent<DroppedFlashlightPickup>()) continue;
                    if (IsCharacterCollider(hit)) continue;
                    if (Physics.GetIgnoreLayerCollision(panelCollider.gameObject.layer, hit.gameObject.layer)
                        || Physics.GetIgnoreCollision(panelCollider, hit)) continue;
                    float depth = PenetrationDepth(hit, center, half, rotation, out Vector3 direction);
                    if (depth <= 0f) continue;
                    // Ground contact under the safety skin is support, rather
                    // than a wall across the passage. Horizontal faces still block.
                    if (depth > 0f && Vector3.Dot(direction, Vector3.up) > .7f
                        && depth <= characterSafetyMargin + .025f) continue;
                    return true;
                }
                return false;
            }
        }

        public bool ReserveEntryPassage()
        {
            if (!CanEnter) return false;
            entryPassageReserved = true;
            return true;
        }

        public void ReleaseEntryPassage() => entryPassageReserved = false;

        void Awake() => Initialize();
        void OnEnable() => Initialize();

        public void Initialize()
        {
            if (initialized) return;

            closedLocalRotation = transform.localRotation;
            if (!panelCollider)
                panelCollider = GetComponent<BoxCollider>();

            initialized = true;
            ApplyPose();
        }

        void Update()
        {
            Initialize();
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) { ApplyPose(); return; }
            var cabin = GetComponentInParent<Peugeot504OccupantSystem>();
            if (cabin && !cabin.CanMoveCabinDoor(this, targetOpen > currentOpen))
            {
                // Freeze the panel at its accepted pose while the body is lifted.
                targetOpen = currentOpen;
                ApplyPose();
                return;
            }

            float normalizedSpeed = angularSpeedDegPerSec / Mathf.Max(1f, Mathf.Abs(openAngleDeg));
            float nextOpen = Mathf.MoveTowards(currentOpen, targetOpen, normalizedSpeed * Time.deltaTime);
            IsBlocked = false;
            BlockingCollider = null;
            // Check the entire angular movement, including a slow frame. Never
            // move the compound collider to an untested pose against the world.
            float start = currentOpen;
            int steps = Mathf.Max(1, Mathf.CeilToInt(Mathf.Abs(nextOpen - start) * Mathf.Abs(openAngleDeg)));
            for (int i = 1; i <= steps && !Mathf.Approximately(nextOpen, currentOpen); i++)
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
            transform.localRotation = RotationFor(currentOpen);
        }

        Quaternion RotationFor(float openAmount)
        {
            return closedLocalRotation
                * Quaternion.AngleAxis(openAngleDeg * Mathf.Clamp01(openAmount), Vector3.forward);
        }

        public bool Toggle()
        {
            var cabin = GetComponentInParent<Peugeot504OccupantSystem>();
            if (cabin && !cabin.LocalPlayerSeated
                && !string.IsNullOrEmpty(cabin.GetLocalCabinDoorBlockReason(this))) return false;
            return SetOpen(targetOpen < 0.5f);
        }

        public bool SetOpen(bool open)
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica)
                return HorrorGame.Online.OnlineSession.Current
                    && HorrorGame.Online.OnlineSession.Current.RequestDoor(this, open);
            Initialize();
            var cabin = GetComponentInParent<Peugeot504OccupantSystem>();
            if (cabin && !cabin.CanMoveCabinDoor(this, open)) return false;
            if (!open && entryPassageReserved) return false;
            targetOpen = open ? 1f : 0f;
            return true;
        }

        public void ApplyOnlineState(float amount, bool wantsOpen)
        {
            Initialize();
            currentOpen = Mathf.Clamp01(amount);
            targetOpen = wantsOpen ? 1f : 0f;
            IsBlocked = false;
            ApplyPose();
        }

        public void SetOpenImmediate(bool open)
        {
            Initialize();
            var cabin = GetComponentInParent<Peugeot504OccupantSystem>();
            if (Application.isPlaying && cabin && !cabin.CanMoveCabinDoor(this, open)) return;
            targetOpen = currentOpen = open ? 1f : 0f;
            IsBlocked = false;
            BlockingCollider = null;
            ApplyPose();
            Physics.SyncTransforms();
        }

        void PredictPanel(float amount, out Vector3 center, out Vector3 half, out Quaternion rotation)
            => PredictPanel(amount, characterSafetyMargin, out center, out half, out rotation);

        void PredictPanel(float amount, float padding, out Vector3 center, out Vector3 half,
            out Quaternion rotation)
        {
            // Predict without moving the live collider into the character even
            // briefly. Physics must only see an accepted door pose.
            Matrix4x4 parent = transform.parent ? transform.parent.localToWorldMatrix : Matrix4x4.identity;
            Matrix4x4 panelFromDoor = transform.worldToLocalMatrix * panelCollider.transform.localToWorldMatrix;
            Matrix4x4 proposed = parent * Matrix4x4.TRS(transform.localPosition,
                RotationFor(amount), transform.localScale) * panelFromDoor;
            center = proposed.MultiplyPoint3x4(panelCollider.center);
            rotation = proposed.rotation;
            Quaternion inverse = Quaternion.Inverse(rotation);
            Vector3 size = panelCollider.size * .5f;
            Vector3 x = inverse * proposed.MultiplyVector(Vector3.right * size.x);
            Vector3 y = inverse * proposed.MultiplyVector(Vector3.up * size.y);
            Vector3 z = inverse * proposed.MultiplyVector(Vector3.forward * size.z);
            // Projection encloses a door under the car's nonuniform scale;
            // lossyScale alone discards the shear while the panel rotates.
            half = new Vector3(
                Mathf.Abs(x.x) + Mathf.Abs(y.x) + Mathf.Abs(z.x),
                Mathf.Abs(x.y) + Mathf.Abs(y.y) + Mathf.Abs(z.y),
                Mathf.Abs(x.z) + Mathf.Abs(y.z) + Mathf.Abs(z.z)) + Vector3.one * padding;
        }

        bool WouldHitObstacle(float proposedOpenAmount)
        {
            if (!panelCollider || !panelCollider.enabled) return false;

            PredictPanel(proposedOpenAmount, out Vector3 center, out Vector3 half, out Quaternion rotation);

            Collider[] hits = Physics.OverlapBox(
                center,
                half,
                rotation,
                ~0,
                QueryTriggerInteraction.Ignore);

            Transform vehicleRoot = transform.root;

            foreach (Collider hit in hits)
            {
                if (!hit || hit == panelCollider)
                    continue;
                if (hit.GetComponentInParent<DroppedFlashlightPickup>()) continue;

                bool isCharacter = IsCharacterCollider(hit);
                if (isCharacter)
                {
                    if (blockOnCharacter && CharacterCoreBlocks(hit, proposedOpenAmount))
                    {
                        BlockingCollider = hit;
                        return true;
                    }
                    continue;
                }

                if (hit.transform.IsChildOf(vehicleRoot)) continue;
                if (Physics.GetIgnoreLayerCollision(panelCollider.gameObject.layer, hit.gameObject.layer)
                    || Physics.GetIgnoreCollision(panelCollider, hit)) continue;

                // A parked door's safety envelope may already touch the ground
                // or an adjacent surface. Permit movement out of that overlap,
                // but never create or deepen it. The remote trigger is query-only
                // and cannot push another Rigidbody.
                PredictPanel(currentOpen, out Vector3 oldCenter, out Vector3 oldHalf, out Quaternion oldRotation);
                float previousDepth = PenetrationDepth(hit, oldCenter, oldHalf, oldRotation);
                float candidateDepth = PenetrationDepth(hit, center, half, rotation);
                if (previousDepth > 0f && candidateDepth <= previousDepth + .0001f) continue;
                BlockingCollider = hit;
                return true;
            }

            return false;
        }

        static bool IsCharacterCollider(Collider hit)
        {
            return hit && (hit.GetComponentInParent<CharacterController>()
                || hit.GetComponentInParent<LakeFirstPerson>()
                || hit.GetComponentInParent<HorrorGame.Online.OnlineAvatarView>());
        }

        bool CharacterCoreBlocks(Collider hit, float proposedOpenAmount)
        {
            if (!TryGetCharacterCapsule(hit, out Vector3 actorCenter, out float actorRadius,
                out float actorHeight, out Quaternion actorRotation))
                return true;

            float coreRadius = Mathf.Max(.01f, actorRadius - characterCoreInset);
            PredictPanel(proposedOpenAmount, 0f, out Vector3 center, out Vector3 half,
                out Quaternion rotation);
            float candidateDepth = CharacterCorePenetrationDepth(center, half, rotation,
                actorCenter, coreRadius, actorHeight, actorRotation);
            if (candidateDepth <= 0f) return false;

            // If an actor was already intersecting the accepted pose, allow the
            // panel to move out of that overlap. It may never create or deepen a
            // core overlap, so the door cannot push the actor out of its path.
            PredictPanel(currentOpen, 0f, out Vector3 oldCenter, out Vector3 oldHalf,
                out Quaternion oldRotation);
            float previousDepth = CharacterCorePenetrationDepth(oldCenter, oldHalf, oldRotation,
                actorCenter, coreRadius, actorHeight, actorRotation);
            return previousDepth <= 0f || candidateDepth > previousDepth + .0001f;
        }

        static bool TryGetCharacterCapsule(Collider hit, out Vector3 center, out float radius,
            out float height, out Quaternion rotation)
        {
            var remote = hit.GetComponentInParent<HorrorGame.Online.OnlineAvatarView>();
            if (remote && remote.CollisionCapsule && remote.CollisionCapsule.enabled)
            {
                CapsuleWorld(remote.CollisionCapsule.transform, remote.CollisionCapsule.center,
                    remote.CollisionCapsule.radius, remote.CollisionCapsule.height,
                    remote.CollisionCapsule.direction, out center, out radius, out height,
                    out rotation);
                return true;
            }

            CharacterController character = hit as CharacterController
                ?? hit.GetComponentInParent<CharacterController>();
            if (character && character.enabled)
            {
                CapsuleWorld(character.transform, character.center, character.radius,
                    character.height, 1, out center, out radius, out height, out rotation);
                return true;
            }

            if (hit is CapsuleCollider capsule && capsule.enabled)
            {
                CapsuleWorld(capsule.transform, capsule.center, capsule.radius, capsule.height,
                    capsule.direction, out center, out radius, out height, out rotation);
                return true;
            }

            center = default;
            radius = height = 0f;
            rotation = Quaternion.identity;
            return false;
        }

        static void CapsuleWorld(Transform source, Vector3 localCenter, float localRadius,
            float localHeight, int direction, out Vector3 center, out float radius,
            out float height, out Quaternion rotation)
        {
            Vector3 scale = source.lossyScale;
            scale = new Vector3(Mathf.Abs(scale.x), Mathf.Abs(scale.y), Mathf.Abs(scale.z));
            Vector3 localAxis = direction == 0 ? Vector3.right
                : direction == 2 ? Vector3.forward : Vector3.up;
            float axisScale = direction == 0 ? scale.x : direction == 2 ? scale.z : scale.y;
            float radialScale = direction == 0 ? Mathf.Max(scale.y, scale.z)
                : direction == 2 ? Mathf.Max(scale.x, scale.y) : Mathf.Max(scale.x, scale.z);
            radius = localRadius * radialScale;
            height = Mathf.Max(localHeight * axisScale, radius * 2f);
            center = source.TransformPoint(localCenter);
            Vector3 axis = source.TransformDirection(localAxis).normalized;
            rotation = Quaternion.FromToRotation(Vector3.up, axis);
        }

        float CharacterCorePenetrationDepth(Vector3 boxCenter, Vector3 boxHalf,
            Quaternion boxRotation, Vector3 capsuleCenter, float capsuleRadius,
            float capsuleHeight, Quaternion capsuleRotation)
        {
            EnsurePenetrationProbes();
            penetrationProbe.size = boxHalf * 2f;
            characterPenetrationProbe.radius = capsuleRadius;
            characterPenetrationProbe.height = capsuleHeight;
            return Physics.ComputePenetration(penetrationProbe, boxCenter, boxRotation,
                characterPenetrationProbe, capsuleCenter, capsuleRotation,
                out _, out float distance) ? distance : 0f;
        }

        float PenetrationDepth(Collider obstacle, Vector3 center, Vector3 half, Quaternion rotation)
            => PenetrationDepth(obstacle, center, half, rotation, out _);

        float PenetrationDepth(Collider obstacle, Vector3 center, Vector3 half, Quaternion rotation, out Vector3 direction)
        {
            EnsurePenetrationProbes();
            penetrationProbe.size = half * 2f;
            return Physics.ComputePenetration(penetrationProbe, center, rotation,
                obstacle, obstacle.transform.position, obstacle.transform.rotation,
                out direction, out float distance) ? distance : 0f;
        }

        void EnsurePenetrationProbes()
        {
            if (penetrationProbe && characterPenetrationProbe) return;
            var probe = penetrationProbe ? penetrationProbe.gameObject
                : new GameObject("__Peugeot504DoorCollisionProbe") { hideFlags = HideFlags.HideAndDontSave };
            // Enabled shapes are required by ComputePenetration. Keep both
            // query-only triggers far from gameplay and pass queried poses explicitly.
            probe.transform.position = Vector3.down * 10000f;
            if (!penetrationProbe) penetrationProbe = probe.AddComponent<BoxCollider>();
            penetrationProbe.isTrigger = true;
            if (!characterPenetrationProbe)
                characterPenetrationProbe = probe.AddComponent<CapsuleCollider>();
            characterPenetrationProbe.isTrigger = true;
            characterPenetrationProbe.direction = 1;
            characterPenetrationProbe.center = Vector3.zero;
        }

        void OnDestroy()
        {
            if (!penetrationProbe) return;
            if (Application.isPlaying) Destroy(penetrationProbe.gameObject);
            else DestroyImmediate(penetrationProbe.gameObject);
        }
    }
}

