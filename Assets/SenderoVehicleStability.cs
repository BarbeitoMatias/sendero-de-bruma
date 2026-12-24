// Local driving assistance. Does not freeze pitch/roll or take ownership of jack/park locks.
using UnityEngine;
using HorrorGame.Vehicles;
[DefaultExecutionOrder(300)]
public sealed class SenderoVehicleStability : MonoBehaviour {
 public Peugeot504VehicleController vehicle;
 public Vector3 configuredCenterOfMass=new Vector3(0,.45f,0);
 public float antiRollForce=5500, uprightAcceleration=14, rollDamping=4;
 WheelCollider[] wheels;
 void Awake(){if(!vehicle)vehicle=GetComponent<Peugeot504VehicleController>();wheels=new[]{vehicle.frontLeftCollider,vehicle.frontRightCollider,vehicle.rearLeftCollider,vehicle.rearRightCollider};vehicle.body.centerOfMass=configuredCenterOfMass;}
 void FixedUpdate(){var body=vehicle.body;if(!body||body.isKinematic)return;var service=vehicle.GetComponent<VehicleJackLift>();var parked=vehicle.GetComponent<Peugeot504ParkedStability>();if((service&&service.Active)||(parked&&parked.ShouldParkLock))return;
  int grounded=0;Vector3 normal=Vector3.zero;foreach(var wheel in wheels)if(wheel&&wheel.GetGroundHit(out var hit)){grounded++;normal+=hit.normal;}if(grounded<2)return;normal.Normalize();
  AntiRoll(wheels[0],wheels[1]);AntiRoll(wheels[2],wheels[3]);
  Vector3 sidewaysSpin=body.angularVelocity-normal*Vector3.Dot(body.angularVelocity,normal);
  body.AddTorque(Vector3.Cross(transform.up,normal)*uprightAcceleration-sidewaysSpin*rollDamping,ForceMode.Acceleration);
  float speed=body.velocity.magnitude;body.AddForce(-normal*Mathf.Min(4f,speed*speed*.018f),ForceMode.Acceleration);
 }
 void AntiRoll(WheelCollider left,WheelCollider right){if(!left||!right||!left.enabled||!right.enabled)return;bool l=left.GetGroundHit(out var lh),r=right.GetGroundHit(out var rh);float lt=l?(-left.transform.InverseTransformPoint(lh.point).y-left.radius)/Mathf.Max(.01f,left.suspensionDistance):1;float rt=r?(-right.transform.InverseTransformPoint(rh.point).y-right.radius)/Mathf.Max(.01f,right.suspensionDistance):1;float force=Mathf.Clamp((lt-rt)*antiRollForce,-6500,6500);if(l)vehicle.body.AddForceAtPosition(-left.transform.up*force,left.transform.position);if(r)vehicle.body.AddForceAtPosition(right.transform.up*force,right.transform.position);}
}
