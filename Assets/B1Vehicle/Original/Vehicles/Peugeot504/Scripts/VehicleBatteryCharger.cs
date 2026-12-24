using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;

namespace HorrorGame.Vehicles
{
    [DisallowMultipleComponent]
    public sealed class VehicleBatteryCharger : MonoBehaviour
    {
        public Transform placement;
        public BoxCollider stationTarget;
        public bool Powered = true;
        public VehicleBatteryChargerPower powerControl;
        public VehicleBatteryWorkbench workbench;
        public VehicleBatterySimpleCharger simple;
        [Min(1f)] public float chargeSeconds = 25f;
        public float reach = 2.25f, hudDistance = 4.5f;
        public LineRenderer positiveCable, negativeCable;
        public Transform positiveCableStart, negativeCableStart, positiveClamp, negativeClamp;
        public Transform positiveClampCableEnd, negativeClampCableEnd;
        public BatteryChargerClamp positiveClip, negativeClip;
        public BatteryChargerCablePhysics positivePhysics, negativePhysics;
        [Range(13,97)] public int leadPathPoints = 49;
        public Renderer statusLamp, placementGuide;
        public Collider placementSurface;
        public BatteryTerminalSpark terminalSpark;
        public VehicleBatteryItem DockedBattery { get; private set; }
        public float Progress => DockedBattery ? DockedBattery.ChargeNormalized : 0f;
        public bool IsReady => DockedBattery && Progress >= .99999f;
        public bool ClampsConnected => simple && simple.isActiveAndEnabled ? simple.LeadsConnected
            : positiveClip && positiveClip.Connected && negativeClip && negativeClip.Connected;
        public bool IsCharging => DockedBattery && !IsReady && Powered && ClampsConnected && powerControl && powerControl.IsOn;
        public bool IsBusy => (simple && simple.isActiveAndEnabled && simple.IsBusy) || pending != Action.None || transferOwner || (powerControl && powerControl.IsBusy);
        Camera focusCamera;
        PlayerObjectInteraction focusOwner;
        float focusUntil;
        Vector3 transferHandTarget;
        public static Camera ActiveFocusCamera
        {
            get
            {
                foreach(var c in Stations)
                {
                    if(!c || !c.isActiveAndEnabled || !c.focusCamera || !c.focusOwner || c.focusOwner.VehiclePocketed)continue;
                    if(Vector3.Distance(c.focusOwner.transform.position,c.transform.position)>c.reach+.3f)continue;
                    if(c.IsBusy || Time.unscaledTime<c.focusUntil)return c.focusCamera;
                }
                return null;
            }
        }
        internal void RequestFocus(Camera camera,PlayerObjectInteraction owner)
        {focusCamera=camera;focusOwner=owner;focusUntil=Time.unscaledTime+.4f;}
        Vector3 WorkHandTarget(Action action,VehicleBatteryItem battery,BatteryChargerClamp clip)
        {
            var item=action==Action.Attach?clip.Grab:battery.GetComponent<HorrorGrabbable>();
            if(action==Action.Retrieve)return item.HandIKTransform?item.HandIKTransform.position:item.GripTransform.position;
            var root=action==Action.Attach?clip.TerminalRootPosition:placement.position;
            var rotation=action==Action.Attach?clip.TerminalRotation:placement.rotation;
            var wrist=item.HandIKTransform?item.HandIKTransform:item.GripTransform;
            return root+rotation*(Quaternion.Inverse(item.transform.rotation)*(wrist.position-item.transform.position));
        }
        public float ActionProgress { get; private set; }
        public string LastActionFailure { get; private set; }
        public string PreparationPrompt => !DockedBattery ? "Apoyá la batería en la mesa"
            : !ClampsConnected ? "Acoplá las dos pinzas a la batería"
            : !powerControl || !powerControl.Plugged ? "Enchufá el cargador al tomacorriente"
            : !Powered || !powerControl.SupplyAvailable ? "Sin corriente — carga en pausa"
            : !powerControl.SwitchOn ? "Encendé el cargador"
            : IsReady ? "Listo, la batería ya está cargada" : $"Cargando batería… {Mathf.FloorToInt(Progress*100)}%";
        enum Action { None, Place, Attach, Retrieve }
        Action pending;
        Camera actionCamera;
        PlayerObjectInteraction actionOwner, transferOwner;
        VehicleBatteryItem actionBattery;
        BatteryChargerClamp actionClip;
        float actionStarted;
        static readonly HashSet<VehicleBatteryCharger> Stations = new HashSet<VehicleBatteryCharger>();
        readonly RaycastHit[] hits = new RaycastHit[96];
        Vector3 positiveRest, negativeRest;
        Quaternion positiveRotation, negativeRotation;
        bool cachedClamps;
        readonly List<BatteryChargerClamp> dockClearanceClamps=new List<BatteryChargerClamp>();
        int lastInteractionFrame = -1;
        LakeFirstPerson player;
        MaterialPropertyBlock lampBlock;
        GUIStyle hudStyle;

        void CacheRest()
        {
            if(cachedClamps || !positiveClamp || !negativeClamp) return;
            positiveRest=positiveClamp.localPosition; negativeRest=negativeClamp.localPosition;
            positiveRotation=positiveClamp.localRotation; negativeRotation=negativeClamp.localRotation;
            cachedClamps=true;
        }
        void OnEnable(){ Stations.Add(this); CacheRest(); }
        void OnDisable()
        {
            Stations.Remove(this); ClearAction(); ReleaseDockClearance(); focusCamera=null; focusOwner=null;
            var carrying=transferOwner; transferOwner=null; if(carrying)carrying.GetComponent<LakeFirstPerson>()?.CancelServiceReach();
            if(carrying && carrying.HeldObject) carrying.TryDrop();
            if(placementGuide) placementGuide.enabled=false;
            if(powerControl){ if(powerControl.PlugGrab && powerControl.PlugGrab.IsHeld) powerControl.PlugGrab.Owner.DetachHeldObject(); powerControl.Unplug(); }
            if(positiveClip) positiveClip.ReleaseFromStation(); if(negativeClip) negativeClip.ReleaseFromStation();
            if(!DockedBattery)return; var item=DockedBattery; DockedBattery=null; item.transform.SetParent(null,true); item.SetCharger(null);
        }
        public static bool TryGetAimedContext(Camera camera,PlayerObjectInteraction interaction,out VehicleBatteryCharger station,out string prompt)
        {
            station=null; prompt=string.Empty; float best=float.PositiveInfinity;
            foreach(var c in Stations){if(!c || !c.TryGetContext(camera,interaction,out var text))continue;float d=(c.stationTarget.bounds.center-camera.transform.position).sqrMagnitude;if(d>=best)continue;best=d;station=c;prompt=text;}return station;
        }
        public bool TryGetContext(Camera camera,PlayerObjectInteraction interaction,out string prompt)
        {
            prompt=string.Empty;
            if(!isActiveAndEnabled || !camera || !interaction || interaction.VehiclePocketed || !placement || !stationTarget)return false;
            if (simple && simple.isActiveAndEnabled) return simple.TryGetContext(camera, interaction, out prompt);
            if (workbench && workbench.isActiveAndEnabled) return workbench.TryGetContext(camera, interaction, out prompt);
            if(transferOwner==interaction){prompt="Acomodando…";return true;}
            if(actionOwner==interaction && pending!=Action.None){prompt=pending==Action.Attach?"Mantener E  Acoplar pinza":pending==Action.Place?"Mantener E  Apoyar batería":"Mantener E  Retirar batería";return true;}
            if(powerControl && powerControl.TryGetContext(camera,interaction,out prompt))return true;
            if(TryClampContext(camera,interaction,out _,out _,out prompt))return true;
            if(interaction.HeldObject && interaction.HeldObject.TryGetComponent<BatteryChargerClamp>(out var clip))
            {if(clip.station!=this)return false;prompt="E  Soltar pinza";return true;}
            if(!AimStation(camera,interaction))return false;
            if(DockedBattery && !interaction.HeldObject && AimBattery(camera,interaction) && !WithinArm(interaction,WorkHandTarget(Action.Retrieve,DockedBattery,null)))return false;
            if(DockedBattery)prompt=interaction.HeldObject?"Dejá lo que llevás para retirar la batería":AimBattery(camera,interaction)?"Mantener E  Retirar batería":PreparationPrompt;
            else if(interaction.HeldObject && interaction.HeldObject.TryGetComponent<VehicleBatteryItem>(out var heldBattery)){if(!WithinArm(interaction,WorkHandTarget(Action.Place,heldBattery,null)))return false;prompt="Mantener E  Apoyar batería";}
            else prompt="Cargador de batería";
            return true;
        }
        static bool WithinArm(PlayerObjectInteraction owner,Vector3 hand)
        {var motor=owner.GetComponent<LakeFirstPerson>();return motor && motor.CanServiceReach(hand);}
        bool AimStation(Camera camera,PlayerObjectInteraction interaction)
        {
            var ray=new Ray(camera.transform.position,camera.transform.forward);
            if(!stationTarget.Raycast(ray,out var h,Mathf.Min(reach,interaction.pickupReach)))return false;
            int count=Physics.RaycastNonAlloc(ray,hits,h.distance+.002f,interaction.interactionMask,QueryTriggerInteraction.Ignore);
            for(int i=0;i<count;i++){var c=hits[i].collider;if(!c || BatteryChargerCablePhysics.IsCableCollider(c) || c.transform.IsChildOf(transform) || c.transform.IsChildOf(interaction.transform.root) || (interaction.HeldObject && c.transform.IsChildOf(interaction.HeldObject.transform)))continue;if(hits[i].distance<h.distance-.004f)return false;}return true;
        }
        bool AimBattery(Camera camera,PlayerObjectInteraction interaction)
        {
            if(!DockedBattery)return false;var shape=DockedBattery.GetComponent<BoxCollider>();
            return shape && shape.Raycast(new Ray(camera.transform.position,camera.transform.forward),out _,Mathf.Min(reach,interaction.pickupReach));
        }
        public bool TryInteract(Camera camera,PlayerObjectInteraction interaction)
        {
            if (simple && simple.isActiveAndEnabled) return simple.TryInteract(camera, interaction);
            if (workbench && workbench.isActiveAndEnabled) return workbench.TryEnter(camera, interaction);
            if(lastInteractionFrame==Time.frameCount)return true;
            if(!TryGetContext(camera,interaction,out _))return false;
            lastInteractionFrame=Time.frameCount;
            if(IsBusy)return true;
            if(powerControl && powerControl.TryInteract(camera,interaction))return true;
            if(TryClampContext(camera,interaction,out var clip,out bool attach,out _))
            {
                if(attach){if(AimTerminal(camera,interaction,clip) && CanConnectClip(clip,out _))BeginAction(Action.Attach,camera,interaction,clip, DockedBattery);}
                else {bool connected=clip.Connected;if(connected && powerControl)powerControl.SetSwitch(false);clip.Connect(false);if(!interaction.TryPickup(clip.Grab) && connected)clip.Connect(true);}
                return true;
            }
            if(interaction.HeldObject && interaction.HeldObject.TryGetComponent<BatteryChargerClamp>(out var heldClip) && heldClip.station==this)return interaction.TryDrop();
            if(DockedBattery){if(!interaction.HeldObject && AimBattery(camera,interaction))BeginAction(Action.Retrieve,camera,interaction,null,DockedBattery);return true;}
            var held=interaction.HeldObject;var battery=held?held.GetComponent<VehicleBatteryItem>():null;
            if(battery && !battery.IsMounted && !battery.Charger)BeginAction(Action.Place,camera,interaction,null,battery);
            return true;
        }
        void BeginAction(Action action,Camera camera,PlayerObjectInteraction owner,BatteryChargerClamp clip,VehicleBatteryItem battery)
        {var motor=owner.GetComponent<LakeFirstPerson>();if(!motor || !motor.CanServiceReach(WorkHandTarget(action,battery,clip)))return;motor.BeginServiceView(action==Action.Attach?clip.TerminalPoint:action==Action.Place?placement.position:battery.transform.position);RequestFocus(camera,owner);pending=action;actionCamera=camera;actionOwner=owner;actionClip=clip;actionBattery=battery;actionStarted=Time.unscaledTime;ActionProgress=0;LastActionFailure=string.Empty;}
        void ClearAction(bool keepReach=false){if(!keepReach && actionOwner)actionOwner.GetComponent<LakeFirstPerson>()?.CancelServiceReach();pending=Action.None;actionCamera=null;actionOwner=null;actionClip=null;actionBattery=null;ActionProgress=0;}
        void Update()
        {
            if (HorrorGame.Online.OnlineAuthority.IsClientReplica) return;
            if (simple && simple.isActiveAndEnabled)
            { if (IsCharging) DockedBattery.AddCharge(Time.deltaTime / Mathf.Max(1, chargeSeconds)); return; }
            if(placementGuide){if(!player)player=FindAnyObjectByType<LakeFirstPerson>();var pi=player?player.GetComponent<PlayerObjectInteraction>():null;placementGuide.enabled=!DockedBattery && pi && pi.HeldObject && pi.HeldObject.GetComponent<VehicleBatteryItem>() && Vector3.Distance(player.transform.position,transform.position)<reach;}
            if(transferOwner)
            {
                var movement=transferOwner.GetComponent<LakeFirstPerson>();
                if(!movement || !movement.RequestServiceReach(transferHandTarget,placementSurface,true))transferOwner.TryDrop();
            }
            if(pending!=Action.None)
            {
                bool valid=actionOwner && actionCamera && !actionOwner.VehiclePocketed
                    && HorrorGame.Online.OnlineAuthority.ReadActionHeld(actionOwner, actionOwner.interactionKey);
                if(valid)valid=pending==Action.Attach? actionClip && actionBattery==DockedBattery && actionOwner.HeldObject==actionClip.Grab
                    : pending==Action.Place? actionOwner.HeldObject && actionOwner.HeldObject.GetComponent<VehicleBatteryItem>()==actionBattery && !DockedBattery
                    : actionBattery==DockedBattery && !actionOwner.HeldObject;
                LakeFirstPerson movement=valid?actionOwner.GetComponent<LakeFirstPerson>():null;
                if(valid)
                {
                    var point=pending==Action.Attach?actionClip.TerminalPoint:pending==Action.Place?placement.position:actionBattery.transform.position;
                    var direction=point-actionCamera.transform.position;
                    valid=direction.magnitude<=reach && Vector3.Dot(actionCamera.transform.forward,direction.normalized)>.68f;
                    if(valid)valid=movement && movement.RequestServiceReach(WorkHandTarget(pending,actionBattery,actionClip),placementSurface);
                }
                if(!valid)ClearAction();
                else
                {
                    ActionProgress=Mathf.Clamp01((Time.unscaledTime-actionStarted)/(pending==Action.Retrieve?.5f:.28f));
                    if(ActionProgress>=1 && movement.ServiceReachReady)CommitAction();
                }
            }
            if(IsCharging)DockedBattery.AddCharge(Time.deltaTime/Mathf.Max(1,chargeSeconds));
        }
        void CommitAction()
        {
            var action=pending;var owner=actionOwner;var item=actionBattery;var clip=actionClip;ClearAction(true);
            if(action==Action.Retrieve)
            {
                if(!item || item!=DockedBattery)return;if(powerControl)powerControl.SetSwitch(false);
                ParkConnectedClamps();DockedBattery=null;item.transform.SetParent(null,true);item.SetCharger(null);Physics.SyncTransforms();
                if(!owner.TryPickupFromSocket(item.GetComponent<HorrorGrabbable>(),null))Dock(item);owner.GetComponent<LakeFirstPerson>()?.CancelServiceReach();return;
            }
            if(action==Action.Attach && (!clip || !CanConnectClip(clip,out _)))return;
            if(action==Action.Place)ReserveDockClearance(item);
            Vector3 at=action==Action.Attach?clip.TerminalRootPosition:placement.position;
            Quaternion rotation=action==Action.Attach?clip.TerminalRotation:placement.rotation;
            var grab=action==Action.Attach?clip.Grab:item.GetComponent<HorrorGrabbable>();
            Collider contact=action==Action.Attach?item.GetComponent<BoxCollider>():placementSurface;
            bool staged=action==Action.Place || !owner.CanBeginSocketPlacement(grab,at,rotation,contact,.03f);
            transferHandTarget=WorkHandTarget(action,item,clip);
            transferOwner=owner;
            bool begun=owner.TryBeginSocketPlacement(grab,at,rotation,action==Action.Place?.65f:.32f,completed=>
            {
                transferOwner=null;owner.GetComponent<LakeFirstPerson>()?.CancelServiceReach();
                if(!completed || !isActiveAndEnabled){ReleaseDockClearance();LastActionFailure="No hay espacio libre para acomodarlo";return;}
                if(action==Action.Place){if(!DockedBattery && item)Dock(item);ReleaseDockClearance();return;}
                if(!item || DockedBattery!=item || !clip)return;
                bool wasBoth=ClampsConnected;clip.Connect(true);
                if(!wasBoth && ClampsConnected && terminalSpark && powerControl && powerControl.HasLiveSupply)terminalSpark.Emit(clip.TerminalPoint);
            },contact,action==Action.Place?.06f:.03f,staged);
            if(!begun){ReleaseDockClearance();transferOwner=null;owner.GetComponent<LakeFirstPerson>()?.CancelServiceReach();LastActionFailure="No hay espacio libre para acomodarlo";}
        }
        public bool CanConnectClip(BatteryChargerClamp clip,out string reason)
        {reason=string.Empty;if(!clip || clip.station!=this || !DockedBattery)reason="Primero apoyá la batería";else if(powerControl && powerControl.SwitchOn)reason="Apagá el cargador para acoplar la pinza";return string.IsNullOrEmpty(reason);}

        public bool WorkbenchPlaceBattery(PlayerObjectInteraction owner, System.Action<bool> done)
        {
            var battery = owner && owner.HeldObject ? owner.HeldObject.GetComponent<VehicleBatteryItem>() : null;
            if (!battery || DockedBattery || battery.IsMounted || battery.Charger) return false;
            ReserveDockClearance(battery);
            bool begun = owner.TryBeginSocketPlacement(owner.HeldObject, placement.position, placement.rotation, .65f,
                completed => { if (completed && isActiveAndEnabled) Dock(battery); ReleaseDockClearance(); done?.Invoke(completed); },
                placementSurface, .045f, true);
            if (!begun) ReleaseDockClearance();
            return begun;
        }

        public bool WorkbenchAttachClamp(PlayerObjectInteraction owner, BatteryChargerClamp clip, System.Action<bool> done)
        {
            if (!owner || !clip || owner.HeldObject != clip.Grab || !CanConnectClip(clip, out _)) return false;
            var battery = DockedBattery;
            bool staged = !owner.CanBeginSocketPlacement(clip.Grab, clip.TerminalRootPosition, clip.TerminalRotation,
                battery.GetComponent<BoxCollider>(), .025f);
            return owner.TryBeginSocketPlacement(clip.Grab, clip.TerminalRootPosition, clip.TerminalRotation, .42f, completed =>
            {
                bool valid = completed && isActiveAndEnabled && DockedBattery == battery;
                if (valid)
                {
                    bool wasBoth = ClampsConnected; clip.Connect(true);
                    if (!wasBoth && ClampsConnected && terminalSpark && powerControl && powerControl.HasLiveSupply)
                        terminalSpark.Emit(clip.TerminalPoint);
                }
                done?.Invoke(valid);
            }, battery.GetComponent<BoxCollider>(), .025f, staged);
        }

        public bool WorkbenchRetrieveBattery(PlayerObjectInteraction owner)
        {
            if (!owner || owner.HeldObject || !DockedBattery) return false;
            var item = DockedBattery;
            if (powerControl) powerControl.SetSwitch(false);
            ParkConnectedClamps(); DockedBattery = null; item.transform.SetParent(null, true); item.SetCharger(null);
            if (owner.TryPickupFromSocket(item.GetComponent<HorrorGrabbable>(), null)) return true;
            Dock(item); return false;
        }

        public bool SimplePlaceBattery(PlayerObjectInteraction owner)
        {
            var item = owner && owner.HeldObject ? owner.HeldObject.GetComponent<VehicleBatteryItem>() : null;
            if (!item || item.IsMounted || item.Charger || DockedBattery) return false;
            if (owner.DetachHeldObject() != item.GetComponent<HorrorGrabbable>()) return false;
            Dock(item); return true;
        }

        public void PrepareWorkbench() { CacheRest(); foreach (var clip in new[] {positiveClip, negativeClip}) if (clip && !clip.Connected && !clip.Grab.IsHeld) Park(clip); }
        bool AimTerminal(Camera camera,PlayerObjectInteraction owner,BatteryChargerClamp clip)
        {var ray=new Ray(camera.transform.position,camera.transform.forward);float d=Vector3.Dot(clip.TerminalPoint-ray.origin,ray.direction);return d>=0 && d<=Mathf.Min(reach,owner.pickupReach) && Vector3.Distance(ray.GetPoint(d),clip.TerminalPoint)<=.06f && !ClampObstructed(ray,d,owner,clip,true);}
        bool TryClampContext(Camera camera,PlayerObjectInteraction interaction,out BatteryChargerClamp clip,out bool attach,out string prompt)
        {
            clip=null;attach=false;prompt=string.Empty;var held=interaction.HeldObject?interaction.HeldObject.GetComponent<BatteryChargerClamp>():null;
            if(held){if(held.station!=this || !DockedBattery)return false;if(AimTerminal(camera,interaction,held)){if(!WithinArm(interaction,WorkHandTarget(Action.Attach,DockedBattery,held)))return false;clip=held;attach=true;prompt=CanConnectClip(held,out var reason)?"Mantener E  Acoplar pinza":reason;return true;}var other=held.positive?negativeClip:positiveClip;if(other && AimTerminal(camera,interaction,other)){clip=held;attach=true;prompt="No encaja en este borne";return true;}return false;}
            if(interaction.HeldObject)return false;var ray=new Ray(camera.transform.position,camera.transform.forward);float best=Mathf.Min(reach,interaction.pickupReach);
            for(int i=0;i<2;i++){var c=i==0?positiveClip:negativeClip;if(!c || !c.isActiveAndEnabled)continue;var shape=c.interactionTarget;if(!shape || !shape.Raycast(ray,out var hit,best) || ClampObstructed(ray,hit.distance,interaction,c,false))continue;best=hit.distance;clip=c;}
            if(!clip)return false;prompt=clip.Connected?"E  Desenganchar pinza":"E  Agarrar pinza";return true;
        }
        bool ClampObstructed(Ray ray,float distance,PlayerObjectInteraction interaction,BatteryChargerClamp clip,bool terminal)
        {
            int count=Physics.RaycastNonAlloc(ray,hits,distance+.002f,interaction.interactionMask,QueryTriggerInteraction.Ignore);
            for(int i=0;i<count;i++){var c=hits[i].collider;if(!c || BatteryChargerCablePhysics.IsCableCollider(c) || c.transform.IsChildOf(clip.transform) || c.transform.IsChildOf(interaction.transform.root) || (terminal && DockedBattery && c.transform.IsChildOf(DockedBattery.transform)))continue;if(hits[i].distance<distance-.004f)return true;}return false;
        }
        void ParkConnectedClamps(){CacheRest();foreach(var clip in new[]{positiveClip,negativeClip})if(clip && clip.Connected){clip.Connect(false);Park(clip);}}
        void ReserveDockClearance(VehicleBatteryItem item)
        {
            ReleaseDockClearance();EnsureDockClear(item);
            foreach(var clip in new[]{positiveClip,negativeClip}){
                if(!clip||clip.Connected||clip.Grab.IsHeld)continue;
                Park(clip);var body=clip.GetComponent<Rigidbody>();
                body.collisionDetectionMode=CollisionDetectionMode.Discrete;body.isKinematic=true;body.useGravity=false;
                clip.Grab.canGrab=false;dockClearanceClamps.Add(clip);
            }
        }
        void ReleaseDockClearance()
        {
            foreach(var clip in dockClearanceClamps)if(clip){
                clip.Grab.canGrab=true;if(clip.Connected||clip.Grab.IsHeld)continue;
                var body=clip.GetComponent<Rigidbody>();body.isKinematic=false;body.useGravity=true;body.interpolation=RigidbodyInterpolation.Interpolate;body.collisionDetectionMode=CollisionDetectionMode.ContinuousDynamic;
            }
            dockClearanceClamps.Clear();
        }
        void EnsureDockClear(VehicleBatteryItem item)
        {
            CacheRest();var shape=item.GetComponent<BoxCollider>();var bounds=new Bounds(shape.center,shape.size+new Vector3(.08f,.08f,.08f));
            foreach(var clip in new[]{positiveClip,negativeClip})
            {
                if(!clip || (clip.Grab && clip.Grab.IsHeld))continue;var local=placement.InverseTransformPoint(clip.transform.position);
                if(bounds.Contains(local))Park(clip);
                var rope=clip.cable;bool crossing=false;
                if(rope && rope.path)for(int i=0;i<rope.path.positionCount;i++){var point=rope.path.GetPosition(i);if(!rope.path.useWorldSpace)point=rope.path.transform.TransformPoint(point);if(bounds.Contains(placement.InverseTransformPoint(point))){crossing=true;break;}}
                if(crossing)SeedParkedCable(clip);
            }
        }
        void Park(BatteryChargerClamp clip)
        {
            if(clip.Grab && clip.Grab.IsHeld)return;clip.Connect(false);clip.transform.SetParent(transform,true);
            clip.transform.localPosition=clip.positive?positiveRest:negativeRest;clip.transform.localRotation=clip.positive?positiveRotation:negativeRotation;
            var body=clip.GetComponent<Rigidbody>();body.position=clip.transform.position;body.rotation=clip.transform.rotation;body.velocity=Vector3.zero;body.angularVelocity=Vector3.zero;Physics.SyncTransforms();SeedParkedCable(clip);
        }
        void SeedParkedCable(BatteryChargerClamp clip)
        {
            var rope=clip.cable;if(!rope || !rope.path || !rope.start || !rope.end)return;
            rope.path.useWorldSpace=true;rope.path.positionCount=rope.particleCount;for(int i=0;i<rope.particleCount;i++){float t=i/(float)(rope.particleCount-1);rope.path.SetPosition(i,Vector3.Lerp(rope.start.position,rope.end.position,t)+transform.up*(Mathf.Sin(t*Mathf.PI)*.025f));}rope.ResetSimulation();
        }
        public void ApplyOnlineReplica(VehicleBatteryItem battery, bool powered)
        {
            DockedBattery = battery; Powered = powered;
            if (simple && simple.isActiveAndEnabled) simple.Refresh();
        }

        void Dock(VehicleBatteryItem item)
        {EnsureDockClear(item);DockedBattery=item;item.transform.SetParent(placement,false);item.transform.localPosition=Vector3.zero;item.transform.localRotation=Quaternion.identity;item.SetCharger(this);if(powerControl)powerControl.SetSwitch(false);Physics.SyncTransforms();}

        void LateUpdate()
        {
            if (simple && simple.isActiveAndEnabled) return;
            if (!cachedClamps && positiveClamp && negativeClamp)
            {
                positiveRest = positiveClamp.localPosition;
                negativeRest = negativeClamp.localPosition;
                positiveRotation = positiveClamp.localRotation;
                negativeRotation = negativeClamp.localRotation;
                cachedClamps = true;
            }
            SetLead(positiveCable, positiveCableStart, positiveClamp, true);
            SetLead(negativeCable, negativeCableStart, negativeClamp, false);
            if (statusLamp && !powerControl)
            {
                if (lampBlock == null) lampBlock = new MaterialPropertyBlock();
                Color c = !Powered ? new Color(.12f,.12f,.12f) : IsReady ? Color.green
                    : DockedBattery ? new Color(1f,.48f,.02f) : new Color(.1f,.45f,.15f);
                statusLamp.GetPropertyBlock(lampBlock);
                lampBlock.SetColor("_BaseColor", c);
                lampBlock.SetColor("_EmissionColor", c * (Powered ? .7f : 0f));
                statusLamp.SetPropertyBlock(lampBlock);
            }
        }

        public void RefreshVisuals() => LateUpdate();

        void SetLead(LineRenderer cable, Transform start, Transform clamp, bool positive)
        {
            if (!cable || !start || !clamp || !cachedClamps) return;
            var clip = positive ? positiveClip : negativeClip;
            if (clip) { if (clip.Connected) clip.FollowTerminal(); }
            else if (DockedBattery)
            {
                // Original battery terminal centers; mounting/car and carry poses share this same root.
                clamp.position = DockedBattery.transform.TransformPoint(new Vector3(positive ? -.105743f : .105743f, .077f, -.05957f));
                clamp.rotation = DockedBattery.transform.rotation * Quaternion.Euler(0, positive ? -90 : 90, 0);
            }
            else
            {
                clamp.localPosition = positive ? positiveRest : negativeRest;
                clamp.localRotation = positive ? positiveRotation : negativeRotation;
            }
            var physics = positive ? positivePhysics : negativePhysics;
            if (Application.isPlaying && physics && physics.isActiveAndEnabled) return;
            Transform port = positive ? positiveClampCableEnd : negativeClampCableEnd;
            Vector3 a = start.position, b = port ? port.position : clamp.position - clamp.forward * .065f + clamp.up * .008f;
            Vector3 mid = (a + b) * .5f - Vector3.up * .07f;
            mid.y = Mathf.Max(mid.y, transform.position.y + (positive ? .745f : .753f));
            if (DockedBattery) mid.y = Mathf.Max(mid.y, DockedBattery.transform.TransformPoint(Vector3.up * .12f).y);
            mid += transform.forward * (positive ? -.14f : -.24f);
            Vector3 along = Vector3.ProjectOnPlane(b - a, transform.up).normalized * .07f;
            Vector3 endForward = port ? port.forward : clamp.forward;
            // Independent socket and grip tangents avoid an abrupt bend at either strain relief.
            Vector3 firstControl = a - transform.forward * .065f;
            Vector3 lastControl = b - endForward * .035f;
            cable.useWorldSpace = true;
            int count = Mathf.Clamp(leadPathPoints, 13, 97);
            cable.positionCount = count;
            for (int i = 0; i < count; i++)
            {
                float t = i / (float)(count - 1);
                cable.SetPosition(i, t <= .5f
                    ? CableBezier(a, firstControl, mid - along, mid, t * 2f)
                    : CableBezier(mid, mid + along, lastControl, b, (t - .5f) * 2f));
            }
        }

        static Vector3 CableBezier(Vector3 a, Vector3 b, Vector3 c, Vector3 d, float t)
        {
            float u = 1f - t;
            return u*u*u*a + 3f*u*u*t*b + 3f*u*t*t*c + t*t*t*d;
        }



        void OnGUI()
        {
            if(!Application.isPlaying)return;
            if (simple && simple.isActiveAndEnabled) return;
            if (workbench && workbench.IsActive) return;
            if(IsBusy)
            {
                var oldMatrix=GUI.matrix;var oldColor=GUI.color;Vector2 center=new Vector2(Screen.width*.5f,Screen.height*.5f);
                float progress=powerControl && powerControl.IsBusy?powerControl.ActionProgress:ActionProgress;
                int lit=Mathf.CeilToInt(progress*32);for(int i=0;i<32;i++){GUI.color=i<lit?new Color(.96f,.80f,.35f,.95f):new Color(.8f,.8f,.8f,.25f);GUI.matrix=oldMatrix;GUIUtility.RotateAroundPivot(i*360/32f,center);GUI.DrawTexture(new Rect(center.x-1,center.y-19,2,4),Texture2D.whiteTexture);}GUI.matrix=oldMatrix;GUI.color=oldColor;
            }
            if(HorrorGame.Online.OnlineAuthority.LocalPlayer)player=HorrorGame.Online.OnlineAuthority.LocalPlayer;
            if(!player)player=FindAnyObjectByType<LakeFirstPerson>();
            if(!player || Vector3.Distance(player.transform.position,transform.position)>hudDistance)return;
            if(hudStyle==null)hudStyle=new GUIStyle(GUI.skin.label){alignment=TextAnchor.MiddleCenter,fontSize=17,fontStyle=FontStyle.Bold};hudStyle.normal.textColor=Color.white;
            float width=Mathf.Min(530,Screen.width-32);var rect=new Rect((Screen.width-width)*.5f,55,width,66);
            if(!string.IsNullOrEmpty(LastActionFailure)){GUI.Box(new Rect(rect.x,rect.y,width,34),GUIContent.none);GUI.Label(new Rect(rect.x+8,rect.y+2,width-16,30),LastActionFailure,hudStyle);}
            else if(DockedBattery){GUI.Box(rect,GUIContent.none);GUI.Label(new Rect(rect.x+8,rect.y+5,width-16,30),IsReady?"Listo, la batería ya está cargada":PreparationPrompt,hudStyle);var old=GUI.color;GUI.color=IsReady?new Color(.25f,.8f,.3f):new Color(.95f,.65f,.15f);GUI.DrawTexture(new Rect(rect.x+15,rect.y+43,(width-30)*Progress,9),Texture2D.whiteTexture);GUI.color=old;}
        }
    }
}





