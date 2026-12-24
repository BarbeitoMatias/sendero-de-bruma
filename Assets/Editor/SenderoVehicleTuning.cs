using System;using System.IO;using UnityEditor;using UnityEngine;using HorrorGame.Vehicles;
namespace Sendero {public static partial class Tools {
 public static string VehicleTuning25(){if(EditorApplication.isPlaying)throw new Exception("Edit required");var v=CurrentVehicle();var flat=v.GetComponent<Peugeot504FlatTire>();var lights=v.GetComponent<Peugeot504DashboardControls>();flat.flatMaxSpeedKph=25;lights.beamIntensity=5.51f;lights.fillIntensity=3.335f;EditorUtility.SetDirty(flat);EditorUtility.SetDirty(lights);return "Flat limit25km/h. Headlights3.8/2.3 x1.45 =5.51/3.335. Ranges and all other tuning retained.";}
 public static string VehicleTuningDrive(){if(!EditorApplication.isPlaying||!CurrentVehicle().GetComponent<Peugeot504OccupantSystem>().LocalPlayerSeated)throw new Exception("Seated Play required");var p=new GameObject("Temporary polish v3 driving verification").AddComponent<SenderoVehiclePolishDriveProbe>();p.expectedFlatLimit=25;p.driveSeconds=20;p.evidenceName="vehicle-v3-drive.json";return "Original physical25km/h puncture test started.";}
 public static string VehicleTuningCheck(){return VehicleFitFinal("vehicle-v3-saved-check.json");}
}}
