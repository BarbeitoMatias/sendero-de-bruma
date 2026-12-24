using UnityEngine;
namespace HorrorGame.Online {public static class SenderoNetCompat {public static void SetLocalPose(Transform t,Vector3 p,Quaternion q){t.localPosition=p;t.localRotation=q;}}}
