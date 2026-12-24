using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    /// <summary>Manual mains connection and power switch. The station remains the only E dispatcher.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(180)]
    public sealed class VehicleBatteryChargerPower : MonoBehaviour
    {
        public VehicleBatteryCharger station;
        public GameObject plugRoot;
        public Transform plugSocket, plugCableEnd;
        public BatteryChargerCablePhysics mainsRope;
        public BoxCollider plugTarget, socketTarget, powerButtonTarget;
        public Transform switchRocker;
        public Renderer redLamp, greenLamp;
        public bool SupplyAvailable = true;
        public bool keepPluggedIn = true;
        public bool fixedInstallation;
        [SerializeField] bool plugged;
        [SerializeField] bool switchOn;
        [Tooltip("Local axis and angle of the existing rocker; zero leaves its authored off pose unchanged.")]
        public Vector3 rockerAxis = Vector3.right;
        public float rockerOnAngle = -12f;
        public bool Plugged => plugged;
        public bool HasLiveSupply => isActiveAndEnabled && station && station.isActiveAndEnabled
            && station.Powered && SupplyAvailable && plugged;
        public bool SwitchOn => switchOn;
        public bool IsOn => isActiveAndEnabled && station && station.isActiveAndEnabled && station.Powered && SupplyAvailable && plugged && switchOn;
        public HorrorGrabbable PlugGrab { get; private set; }
        public Rigidbody PlugBody { get; private set; }
        public bool IsBusy => insertionOwner || transferOwner;
        public float ActionProgress { get; private set; }
        public string LastActionFailure { get; private set; }
        public bool CanPowerOn => isActiveAndEnabled && station && station.isActiveAndEnabled && plugged
            && station.DockedBattery && station.ClampsConnected;

        enum Action { None, Insert, Drop, Pickup, Socket, Switch }
        readonly RaycastHit[] hits = new RaycastHit[96];
        MaterialPropertyBlock redBlock, greenBlock;
        Quaternion rockerOff;
        bool cachedRocker;
        BatteryChargerMainsPlug tether;
        PlayerObjectInteraction insertionOwner, transferOwner;
        Camera insertionCamera;
        VehicleBatteryItem insertionBattery;
        float insertionStarted;
        int insertionVersion;

        void Awake() => Bind();
        void OnEnable()
        {
            InitializeRuntime();
            RefreshVisuals();
        }

        public void InitializeRuntime()
        {
            Bind();
            if (Application.isPlaying && plugRoot && !fixedInstallation)
            {
                tether = plugRoot.GetComponent<BatteryChargerMainsPlug>();
                if (!tether) tether = plugRoot.AddComponent<BatteryChargerMainsPlug>();
                tether.power = this;
                tether.enabled = true;
            }
            if (Application.isPlaying && keepPluggedIn && PlugBody && plugSocket)
            {
                if (PlugGrab && PlugGrab.IsHeld) PlugGrab.Owner.DetachHeldObject();
                SetPlugged(true);
            }
            if (PlugGrab) PlugGrab.canGrab = !keepPluggedIn;
        }

        void Bind()
        {
            if (!station) station = GetComponent<VehicleBatteryCharger>();
            if (plugRoot)
            {
                PlugGrab = plugRoot.GetComponent<HorrorGrabbable>();
                PlugBody = plugRoot.GetComponent<Rigidbody>();
            }
            if (switchRocker && !cachedRocker) { rockerOff = switchRocker.localRotation; cachedRocker = true; }
        }

        public bool TryGetContext(Camera camera, PlayerObjectInteraction interaction, out string prompt)
            => Resolve(camera, interaction, out prompt) != Action.None;

        Action Resolve(Camera camera, PlayerObjectInteraction interaction, out string prompt)
        {
            prompt = string.Empty;
            if (!isActiveAndEnabled || !station || !station.isActiveAndEnabled || !camera || !interaction
                || interaction.VehiclePocketed || !plugRoot || !PlugGrab) return Action.None;
            if (transferOwner == interaction)
            {
                prompt = "Enchufando…";
                return Action.Insert;
            }
            if (insertionOwner == interaction)
            {
                prompt = "Mantener E  Enchufar cargador";
                return Action.Insert;
            }
            var held = interaction.HeldObject;
            if (held == PlugGrab)
            {
                if (Aim(socketTarget, camera, interaction) && interaction.GetComponent<LakeFirstPerson>()?.CanServiceReach(SocketHandTarget()) == true)
                {
                    prompt = !station.DockedBattery ? "Primero apoyá la batería en la mesa"
                        : !station.ClampsConnected ? "Primero conectá ambas pinzas"
                        : "Mantener E  Enchufar cargador al tomacorriente";
                    return Action.Insert;
                }
                prompt = "E  Soltar enchufe — apuntá al tomacorriente para conectarlo";
                return Action.Drop;
            }
            if (held) return Action.None;
            if (Aim(powerButtonTarget, camera, interaction))
            {
                prompt = switchOn ? "E  Apagar cargador"
                    : !station.DockedBattery ? "Primero apoyá la batería en la mesa"
                    : !station.ClampsConnected ? "Primero conectá ambas pinzas"
                    : !plugged ? "Enchufá el cargador antes de encenderlo"
                    : !SupplyAvailable ? "Sin suministro eléctrico — E  Encender interruptor"
                    : "E  Encender cargador";
                return Action.Switch;
            }
            if (!keepPluggedIn && Aim(plugTarget, camera, interaction))
            {
                prompt = plugged ? "E  Desenchufar y agarrar enchufe" : "E  Agarrar enchufe del cargador";
                return Action.Pickup;
            }
            if (Aim(socketTarget, camera, interaction))
            {
                prompt = plugged ? "Cargador enchufado — agarrá el enchufe para desconectarlo"
                    : "Traé el enchufe del cargador al tomacorriente";
                return Action.Socket;
            }
            return Action.None;
        }

        bool Aim(BoxCollider target, Camera camera, PlayerObjectInteraction interaction)
        {
            if (!target || !target.enabled || !target.gameObject.activeInHierarchy) return false;
            var ray = new Ray(camera.transform.position, camera.transform.forward);
            if (!target.Raycast(ray, out var hit, Mathf.Min(station.reach, interaction.pickupReach))) return false;
            int count = Physics.RaycastNonAlloc(ray, hits, hit.distance + .002f,
                interaction.interactionMask, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < count; i++)
            {
                var c = hits[i].collider;
                if (!c || BatteryChargerCablePhysics.IsCableCollider(c) || c == target || c.transform.IsChildOf(interaction.transform.root)
                    || c.transform.IsChildOf(plugRoot.transform)
                    || (interaction.HeldObject && c.transform.IsChildOf(interaction.HeldObject.transform))) continue;
                if (hits[i].distance < hit.distance - .004f) return false;
            }
            return true;
        }

        public bool TryInteract(Camera camera, PlayerObjectInteraction interaction)
        {
            var action = Resolve(camera, interaction, out _);
            if (action == Action.None) return false;
            if (IsBusy) return true;
            if (action == Action.Insert) BeginInsert(camera, interaction);
            else if (action == Action.Drop) interaction.TryDrop();
            else if (action == Action.Switch) SetSwitch(!switchOn);
            else if (action == Action.Pickup)
            {
                bool wasPlugged = plugged;
                bool wasOn = switchOn;
                Unplug();
                if (!interaction.TryPickup(PlugGrab) && wasPlugged)
                {
                    // A failed existing-contract claim must not move or disconnect the plug.
                    SetPlugged(true);
                    switchOn = wasOn;
                    RefreshVisuals();
                }
            }
            return true;
        }

        public bool TryInsert(PlayerObjectInteraction interaction)
        {
            return interaction && BeginInsert(interaction.view, interaction);
        }

        bool CanInsert(PlayerObjectInteraction owner)
            => isActiveAndEnabled && station && station.isActiveAndEnabled && station.DockedBattery
                && station.ClampsConnected && !plugged && plugSocket && socketTarget && PlugGrab
                && plugRoot.activeInHierarchy && owner && owner.isActiveAndEnabled
                && !owner.VehiclePocketed && owner.HeldObject == PlugGrab;

        bool BeginInsert(Camera camera, PlayerObjectInteraction owner)
        {
            if (IsBusy || !camera || !CanInsert(owner) || !Aim(socketTarget, camera, owner)) return false;
            var motor = owner.GetComponent<LakeFirstPerson>();
            if (!motor || !motor.CanServiceReach(SocketHandTarget())) return false;
            motor.BeginServiceView(socketTarget.bounds.center);
            insertionOwner = owner;
            insertionCamera = camera;
            insertionBattery = station.DockedBattery;
            insertionStarted = Time.unscaledTime;
            insertionVersion++;
            ActionProgress = 0f;
            LastActionFailure = string.Empty;
            switchOn = false;
            station.RequestFocus(camera, owner);
            return true;
        }

        Vector3 SocketHandTarget()
        {
            var wrist = PlugGrab.HandIKTransform ? PlugGrab.HandIKTransform : PlugGrab.GripTransform;
            return plugSocket.position + plugSocket.rotation
                * (Quaternion.Inverse(plugRoot.transform.rotation) * (wrist.position - plugRoot.transform.position));
        }

        bool ClearSocketLine(Camera camera, PlayerObjectInteraction owner)
        {
            var direction = socketTarget.bounds.center - camera.transform.position;
            if (direction.magnitude > Mathf.Min(station.reach, owner.pickupReach)
                || Vector3.Dot(camera.transform.forward, direction.normalized) < .68f) return false;
            int count = Physics.RaycastNonAlloc(new Ray(camera.transform.position, direction.normalized), hits,
                direction.magnitude, owner.interactionMask, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < count; i++)
            {
                var hit = hits[i].collider;
                if (!hit || BatteryChargerCablePhysics.IsCableCollider(hit) || hit == socketTarget || hit.transform.IsChildOf(owner.transform.root)
                    || hit.transform.IsChildOf(plugRoot.transform)) continue;
                // The center can sit a few millimetres behind its own contact face.
                if (hits[i].distance < direction.magnitude - .015f) return false;
            }
            return true;
        }

        void Update()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            if (transferOwner)
            {
                var owner = transferOwner;
                var movement = owner.GetComponent<LakeFirstPerson>();
                if (!CanInsert(owner) || station.DockedBattery != insertionBattery || !movement
                    || !movement.RequestServiceReach(SocketHandTarget(), socketTarget, true))
                    CancelInsert(true);
                return;
            }
            if (!insertionOwner) return;
            var actor = insertionOwner;
            var controller = actor.GetComponent<LakeFirstPerson>();
            bool valid = CanInsert(actor) && station.DockedBattery == insertionBattery && insertionCamera
                && HorrorGame.Online.OnlineAuthority.ReadActionHeld(actor, actor.interactionKey)
                && ClearSocketLine(insertionCamera, actor) && controller
                && controller.RequestServiceReach(SocketHandTarget(), socketTarget);
            if (!valid) { CancelInsert(false); return; }
            ActionProgress = Mathf.Clamp01((Time.unscaledTime - insertionStarted) / .4f);
            if (ActionProgress >= 1f && controller.ServiceReachReady) CommitInsert();
        }

        void CommitInsert()
        {
            var owner = insertionOwner;
            var controller = owner.GetComponent<LakeFirstPerson>();
            int version = insertionVersion;
            insertionOwner = null;
            insertionCamera = null;
            transferOwner = owner;
            bool staged = !owner.CanBeginSocketPlacement(PlugGrab, plugSocket.position, plugSocket.rotation,
                socketTarget, .015f);
            bool begun = owner.TryBeginSocketPlacement(PlugGrab, plugSocket.position, plugSocket.rotation,
                .45f, completed =>
                {
                    if (version != insertionVersion) return;
                    transferOwner = null;
                    controller?.CancelServiceReach();
                    ActionProgress = 0f;
                    if (!completed || !isActiveAndEnabled || !station || !station.isActiveAndEnabled
                        || !station.DockedBattery || station.DockedBattery != insertionBattery || !station.ClampsConnected)
                    {
                        LastActionFailure = "No hay espacio libre para enchufarlo";
                        insertionBattery = null;
                        return;
                    }
                    insertionBattery = null;
                    switchOn = false;
                    SetPlugged(true);
                    RefreshVisuals();
                }, socketTarget, .015f, staged);
            if (!begun)
            {
                transferOwner = null;
                insertionBattery = null;
                controller?.CancelServiceReach();
                ActionProgress = 0f;
                LastActionFailure = "No hay espacio libre para enchufarlo";
            }
        }

        void CancelInsert(bool releaseTransfer)
        {
            var pending = insertionOwner;
            var transfer = transferOwner;
            insertionVersion++;
            insertionOwner = transferOwner = null;
            insertionCamera = null;
            insertionBattery = null;
            ActionProgress = 0f;
            if (pending) pending.GetComponent<LakeFirstPerson>()?.CancelServiceReach();
            if (transfer)
            {
                transfer.GetComponent<LakeFirstPerson>()?.CancelServiceReach();
                if (releaseTransfer && transfer.HeldObject == PlugGrab) transfer.TryDrop();
            }
        }

        public void ApplyOnlineReplica(bool supply, bool isPlugged, bool isSwitchedOn)
        {
            Bind(); SupplyAvailable = supply; plugged = isPlugged; switchOn = isSwitchedOn;
            if (PlugBody)
            {
                PlugBody.collisionDetectionMode = CollisionDetectionMode.Discrete;
                PlugBody.isKinematic = true; PlugBody.useGravity = false;
                PlugBody.interpolation = RigidbodyInterpolation.None;
            }
            if (PlugGrab) PlugGrab.canGrab = false;
            FollowSocket(); RefreshVisuals();
        }

        public bool SetSwitch(bool value)
        {
            if (value && !CanPowerOn) return false;
            switchOn = value;
            RefreshVisuals();
            return true;
        }

        public void Unplug()
        {
            CancelInsert(true);
            switchOn = false;
            SetPlugged(false);
            RefreshVisuals();
        }

        void SetPlugged(bool value)
        {
            Bind();
            plugged = value && plugSocket && PlugBody;
            if (!PlugBody) return;
            PlugBody.collisionDetectionMode = CollisionDetectionMode.Discrete;
            PlugBody.isKinematic = plugged;
            PlugBody.useGravity = !plugged;
            PlugBody.interpolation = plugged ? RigidbodyInterpolation.None : RigidbodyInterpolation.Interpolate;
            if (plugged) FollowSocket();
            else PlugBody.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
        }

        void FollowSocket()
        {
            if (plugged && plugRoot && plugSocket)
                plugRoot.transform.SetPositionAndRotation(plugSocket.position, plugSocket.rotation);
        }

        void LateUpdate()
        {
            if (plugRoot && !tether && Application.isPlaying && !fixedInstallation) InitializeRuntime();
            if (!HorrorGame.Online.OnlineAuthority.IsClientReplica && Application.isPlaying && keepPluggedIn && !plugged && isActiveAndEnabled
                && station && station.isActiveAndEnabled) SetPlugged(true);
            if (plugRoot && plugRoot.activeInHierarchy && PlugGrab && !PlugGrab.IsHeld
                && plugRoot.transform.parent != transform) plugRoot.transform.SetParent(transform, true);
            FollowSocket();
            RefreshVisuals();
        }

        public void RefreshVisuals()
        {
            Bind();
            if (switchRocker && cachedRocker)
                switchRocker.localRotation = rockerOff * Quaternion.AngleAxis(switchOn ? rockerOnAngle : 0f, rockerAxis);
            ApplyLamp(redLamp, !IsOn, new Color(1f, .015f, .008f), ref redBlock);
            ApplyLamp(greenLamp, IsOn, new Color(.025f, 1f, .065f), ref greenBlock);
        }

        static void ApplyLamp(Renderer lamp, bool lit, Color color, ref MaterialPropertyBlock block)
        {
            if (!lamp) return;
            if (block == null) block = new MaterialPropertyBlock();
            lamp.GetPropertyBlock(block);
            block.SetColor("_BaseColor", lit ? color : color * .10f);
            block.SetColor("_EmissionColor", lit ? color * 2.5f : Color.black);
            lamp.SetPropertyBlock(block);
        }

        void OnDisable()
        {
            Bind();
            CancelInsert(true);
            if (PlugGrab && PlugGrab.IsHeld) PlugGrab.Owner.DetachHeldObject();
            Unplug();
            if (PlugGrab) PlugGrab.canGrab = false;
        }
    }

    /// <summary>Runtime-only plug tether; hold pose stays owned by PlayerObjectInteraction.</summary>
    [DisallowMultipleComponent, DefaultExecutionOrder(180)]
    public sealed class BatteryChargerMainsPlug : MonoBehaviour, IHeldObjectPoseConstraint, IHeldObjectReleaseConstraint
    {
        public VehicleBatteryChargerPower power;
        HorrorGrabbable grab;
        Rigidbody body;
        public bool ReleaseRequested { get; private set; }
        BatteryChargerCablePhysics Cable => power ? power.mainsRope : null;
        void Awake() { grab = GetComponent<HorrorGrabbable>(); body = GetComponent<Rigidbody>(); }
        void OnEnable()
        {
            if (!grab || !body) Awake();
            if (grab && power && power.isActiveAndEnabled) grab.canGrab = true;
        }

        public void ConstrainHeldPose(ref Vector3 position, ref Quaternion rotation)
        {
            var cable = Cable;
            if (!cable || !cable.start || !cable.end || cable.RestLength < .01f) return;
            Vector3 localEnd = Quaternion.Inverse(transform.rotation) * (cable.end.position - transform.position);
            Vector3 attachment = position + rotation * localEnd;
            Vector3 d = attachment - cable.start.position;
            float maximum = cable.RestLength * .97f;
            if (d.magnitude > maximum) position += cable.start.position + d.normalized * maximum - attachment;
        }

        public void EvaluateRequestedHeldPose(Vector3 position, Quaternion rotation, Vector3 ownerDisplacement)
        {
            ReleaseRequested = false;
            var cable = Cable;
            if (!grab || !grab.IsHeld || !power || power.Plugged || !cable || !cable.start || !cable.end || cable.RestLength < .01f) return;
            Vector3 offset = Quaternion.Inverse(transform.rotation) * (cable.end.position - transform.position);
            Vector3 delta = position + rotation * offset - cable.start.position;
            ReleaseRequested = delta.magnitude > cable.RestLength * .97f + .03f
                && Vector3.Dot(ownerDisplacement, delta.normalized) > .00015f;
        }

        void FixedUpdate()
        {
            if (!power || !power.isActiveAndEnabled || power.Plugged || !grab || grab.IsHeld || !body || body.isKinematic) return;
            var cable = Cable;
            if (cable) cable.ApplyEndLoad(body);
        }

        void OnDisable()
        {
            if (grab && grab.IsHeld) grab.Owner.DetachHeldObject();
            if (power) power.Unplug();
            if (grab) grab.canGrab = false;
        }
    }
}
