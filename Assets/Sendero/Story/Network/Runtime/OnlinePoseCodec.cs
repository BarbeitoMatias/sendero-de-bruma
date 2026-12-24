using System;
using UnityEngine;
namespace HorrorGame.Online
{
    public static class OnlinePoseCodec
    {
        public const int BytesPerBone=14;
        public static byte[] Pack(Quaternion[] rotations,Vector3[] positions)
        {
            int count=OnlineAvatarView.BoneCount;var data=new byte[count*BytesPerBone];
            for(int i=0;i<count;i++){var q=rotations[i].normalized;var p=positions[i];int n=i*BytesPerBone;Write(data,n,q.x,32767);Write(data,n+2,q.y,32767);Write(data,n+4,q.z,32767);Write(data,n+6,q.w,32767);Write(data,n+8,p.x,1000);Write(data,n+10,p.y,1000);Write(data,n+12,p.z,1000);}return data;
        }
        public static bool Unpack(byte[] data,Quaternion[] rotations,Vector3[] positions)
        {
            if(data==null||data.Length!=OnlineAvatarView.BoneCount*BytesPerBone)return false;
            for(int i=0;i<OnlineAvatarView.BoneCount;i++){int n=i*BytesPerBone;var q=new Quaternion(Read(data,n,32767),Read(data,n+2,32767),Read(data,n+4,32767),Read(data,n+6,32767));var p=new Vector3(Read(data,n+8,1000),Read(data,n+10,1000),Read(data,n+12,1000));float length=q.x*q.x+q.y*q.y+q.z*q.z+q.w*q.w;if(length<.5f||length>1.5f||p.sqrMagnitude>9)return false;rotations[i]=q.normalized;positions[i]=p;}return true;
        }
        static void Write(byte[] data,int n,float value,float scale){short v=(short)Mathf.Clamp(Mathf.RoundToInt(value*scale),short.MinValue,short.MaxValue);data[n]=(byte)v;data[n+1]=(byte)(v>>8);}
        static float Read(byte[] data,int n,float scale)=>(short)(data[n]|data[n+1]<<8)/scale;
        public static bool Finite(Vector3 v)=>Finite(v.x)&&Finite(v.y)&&Finite(v.z);
        public static bool Finite(Quaternion q)=>Finite(q.x)&&Finite(q.y)&&Finite(q.z)&&Finite(q.w)&&q.x*q.x+q.y*q.y+q.z*q.z+q.w*q.w>.5f&&q.x*q.x+q.y*q.y+q.z*q.z+q.w*q.w<1.5f;
        public static bool Finite(float f)=>!float.IsNaN(f)&&!float.IsInfinity(f);
    }
}
