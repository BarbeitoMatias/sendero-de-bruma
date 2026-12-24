using System;
using System.Linq;
using UnityEngine;
using HorrorGame.Vehicles;
namespace HorrorGame.Online
{
    public enum OnlineVehicleAction:byte { DoorToggle=1,HoodToggle=2,TrunkToggle=3,Headlights=4,Ignition=5,Handbrake=6,WindowWind=7,VisorToggle=8,StereoPower=9,StereoNext=10,StereoPrevious=11,StereoPlayPause=12,StereoMute=13,StereoVolume=14,Horn=15,CargoStore=16,CargoRetrieve=17,StereoVolumeDown=18,StereoVolumeUp=19 }
    [Serializable] public sealed class OnlineVehicleSnapshot
    {
        public bool blowoutArmed,blowoutSlowing;public float blowoutElapsed,blowoutInitial;public uint blowoutSequence;
        public string id;public string[] cargo;public int[] occupants;public int gear;public float rpm,steer,throttle,brake,clutch,speedKph;public bool engine,handbrake,headlights,starting;public float ignition,rightLight;
        public float[] doors,windows,visors;public bool[] doorOpen,visorDown;public float hood,trunk;public bool hoodOpen,trunkOpen;
        public bool stereoOn,stereoPaused,stereoMuted;public int station;public float volume;public uint horn;
    }
    [DisallowMultipleComponent]
    public sealed class OnlineVehicleState:MonoBehaviour
    {
        public Peugeot504OccupantSystem occupants;public Peugeot504VehicleController vehicle;uint seenHorn;bool first=true;
        public void Bind(){if(!occupants)occupants=GetComponent<Peugeot504OccupantSystem>();if(!vehicle)vehicle=GetComponent<Peugeot504VehicleController>();}
        public OnlineVehicleSnapshot Capture(Func<UnityEngine.Object,string> encode=null,Func<Transform,int> peerOf=null)
        {
            Bind();var s=new OnlineVehicleSnapshot{gear=vehicle.currentGear,rpm=vehicle.engineRPM,engine=vehicle.engineRunning,handbrake=vehicle.handbrakeEngaged,steer=vehicle.CurrentSteerInput,throttle=vehicle.CurrentThrottleInput,brake=vehicle.CurrentBrakeInput,clutch=vehicle.CurrentClutchInput,speedKph=vehicle.SpeedKph,doors=new float[4],doorOpen=new bool[4],windows=new float[4]};
            for(int n=0;n<4;n++){var door=occupants.DoorForQA(n);s.doors[n]=door?door.OpenAmount:0;s.doorOpen[n]=door&&door.WantsOpen;s.windows[n]=occupants.manualWindows?occupants.manualWindows.OpeningForSeat(n):0;}
            if(peerOf!=null)s.occupants=Enumerable.Range(0,4).Select(n=>peerOf(occupants.GetOccupant(n))).ToArray();
            var hood=occupants.hood;if(hood){s.hood=hood.OpenAmount;s.hoodOpen=hood.WantsOpen;}var trunk=occupants.trunk;if(trunk){s.trunk=trunk.OpenAmount;s.trunkOpen=trunk.WantsOpen;if(encode!=null)s.cargo=Enumerable.Range(0,trunk.StoredCount).Select(i=>encode(trunk.StoredItem(i))).ToArray();}
            var d=occupants.dashboardControls;if(d){s.headlights=d.HeadlightsOn;s.starting=d.IsEngineStarting;s.ignition=d.EngineHoldProgress;s.rightLight=d.OnlineRightHeadlightBrightness;}
            var r=occupants.stereo;if(r){s.stereoOn=r.IsPowered;s.stereoPaused=r.IsPaused;s.stereoMuted=r.IsMuted;s.station=r.StationIndex;s.volume=r.Volume;}
            var vis=occupants.sunVisors;if(vis){s.visors=new float[vis.panels.Length];s.visorDown=new bool[vis.panels.Length];for(int n=0;n<vis.panels.Length;n++){s.visors[n]=vis.OnlineProgress(n);s.visorDown[n]=vis.panels[n].lowered;}}
            var burst=vehicle.GetComponent<VehicleBlowoutSequence>();if(burst){s.blowoutArmed=burst.Armed;s.blowoutSlowing=burst.Decelerating;s.blowoutElapsed=burst.Elapsed;s.blowoutInitial=burst.InitialSpeed;s.blowoutSequence=burst.EventSequence;}
            s.horn=occupants.horn?occupants.horn.OnlineSequence:0;return s;
        }
        public void Apply(OnlineVehicleSnapshot s,Func<string,UnityEngine.Object> resolve=null,Func<int,Transform> playerOf=null,int localPeer=-1)
        {
            if(s==null)return;Bind();if(resolve!=null&&s.cargo!=null&&occupants.trunk)occupants.trunk.ApplyOnlineCargo(s.cargo.Select(id=>(resolve(id) as GameObject)?.GetComponent<HorrorGrabbable>()).ToArray());vehicle.currentGear=Mathf.Clamp(s.gear,-1,5);vehicle.engineRPM=Mathf.Clamp(s.rpm,0,10000);vehicle.engineRunning=s.engine;vehicle.handbrakeEngaged=s.handbrake;vehicle.ApplyOnlineControls(s.steer,s.throttle,s.brake,s.clutch);vehicle.ApplyOnlineSpeedKph(s.speedKph);
            vehicle.GetComponent<VehicleBlowoutSequence>()?.ApplyReplica(s.blowoutArmed,s.blowoutSlowing,s.blowoutElapsed,s.blowoutInitial,s.blowoutSequence);
            if(playerOf!=null&&s.occupants!=null)occupants.ApplyOnlineOccupants(s.occupants,playerOf,localPeer);
            for(int n=0;n<4;n++){if(s.doors!=null&&s.doors.Length==4&&s.doorOpen!=null&&s.doorOpen.Length==4)occupants.DoorForQA(n)?.ApplyOnlineState(s.doors[n],s.doorOpen[n]);if(s.windows!=null&&s.windows.Length==4)occupants.manualWindows?.ApplyOnlineOpening(n,s.windows[n]);}
            occupants.hood?.ApplyOnlineState(s.hood,s.hoodOpen);occupants.trunk?.ApplyOnlineState(s.trunk,s.trunkOpen);occupants.dashboardControls?.ApplyOnlineState(s.headlights,s.starting,s.ignition,s.rightLight);occupants.stereo?.ApplyOnlineState(s.stereoOn,s.stereoPaused,s.stereoMuted,s.station,s.volume);
            if(s.visors!=null&&s.visorDown!=null&&s.visors.Length==s.visorDown.Length)for(int n=0;n<s.visors.Length;n++)occupants.sunVisors?.ApplyOnlinePanel(n,s.visorDown[n],s.visors[n]);
            if(!first&&s.horn!=seenHorn)occupants.horn?.PlayOnlineHorn(false);seenHorn=s.horn;first=false;
        }
        public bool ServerExecute(OnlineVehicleAction action,int index,float value,PlayerObjectInteraction actor,Camera view,int seat)
        {
            Bind();if(OnlineAuthority.IsClientReplica||!actor||!view)return false;
            if(action==OnlineVehicleAction.Headlights&&seat==0){occupants.dashboardControls.SetHeadlights(!occupants.dashboardControls.HeadlightsOn);return true;}
            if(action==OnlineVehicleAction.Ignition&&seat==0){occupants.dashboardControls.RequestOnlineIgnition();return true;}
            if(action==OnlineVehicleAction.Handbrake&&seat==0){vehicle.ToggleHandbrake();return true;}
            if(action==OnlineVehicleAction.WindowWind&&seat>=0&&occupants.manualWindows)return occupants.manualWindows.TryOnlineWind(view,actor.transform,seat,true,Time.deltaTime);
            if(action==OnlineVehicleAction.Horn&&seat==0){occupants.horn?.PlayOnlineHorn();return true;}
            if(action==OnlineVehicleAction.CargoStore||action==OnlineVehicleAction.CargoRetrieve)return seat<0&&occupants.trunk&&occupants.trunk.ExecuteOnlineCargo(actor,action==OnlineVehicleAction.CargoStore);
            if (TryGetStereoControl(action, value, out var stereoKind))
            {
                if (index != 0 || float.IsNaN(value) || float.IsInfinity(value)
                    || !occupants.stereo || !occupants.stereo.IsAimedOnline(view, actor.transform, seat))
                    return false;
                occupants.stereo.ActivateOnline(stereoKind);
                occupants.stereo.AnimateOnlineControl(stereoKind);
                return true;
            }
            return false;
        }

        static bool TryGetStereoControl(OnlineVehicleAction action, float value, out Peugeot504StereoControlKind kind)
        {
            kind = Peugeot504StereoControlKind.Power;
            switch (action)
            {
                case OnlineVehicleAction.StereoPower: return true;
                case OnlineVehicleAction.StereoNext: kind = Peugeot504StereoControlKind.Next; return true;
                case OnlineVehicleAction.StereoPrevious: kind = Peugeot504StereoControlKind.Previous; return true;
                case OnlineVehicleAction.StereoPlayPause: kind = Peugeot504StereoControlKind.PlayPause; return true;
                case OnlineVehicleAction.StereoMute: kind = Peugeot504StereoControlKind.Volume; return true;
                case OnlineVehicleAction.StereoVolumeDown: kind = Peugeot504StereoControlKind.VolumeDown; return true;
                case OnlineVehicleAction.StereoVolumeUp: kind = Peugeot504StereoControlKind.VolumeUp; return true;
                case OnlineVehicleAction.StereoVolume:
                    if (value != -1f && value != 1f) return false;
                    kind = value > 0f ? Peugeot504StereoControlKind.VolumeUp : Peugeot504StereoControlKind.VolumeDown;
                    return true;
                default: return false;
            }
        }
    }
}


