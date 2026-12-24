#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__DetailAlbedoMap_ST
#define RECOVERED_UNIFORM__DetailAlbedoMap_ST
float4 _DetailAlbedoMap_ST;
#endif
#ifndef RECOVERED_UNIFORM__UVSec
#define RECOVERED_UNIFORM__UVSec
float _UVSec;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightPosX0
#define RECOVERED_UNIFORM_unity_4LightPosX0
float4 unity_4LightPosX0;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightPosY0
#define RECOVERED_UNIFORM_unity_4LightPosY0
float4 unity_4LightPosY0;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightPosZ0
#define RECOVERED_UNIFORM_unity_4LightPosZ0
float4 unity_4LightPosZ0;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightAtten0
#define RECOVERED_UNIFORM_unity_4LightAtten0
float4 unity_4LightAtten0;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightColor
#define RECOVERED_UNIFORM_unity_LightColor
float4 unity_LightColor[8];
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBr
#define RECOVERED_UNIFORM_unity_SHBr
float4 unity_SHBr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBg
#define RECOVERED_UNIFORM_unity_SHBg
float4 unity_SHBg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBb
#define RECOVERED_UNIFORM_unity_SHBb
float4 unity_SHBb;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
#endif
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float3 v1 : NORMAL0,
  float4 v2 : TEXCOORD0,
  float2 v3 : TEXCOORD1,
  float4 v4 : TANGENT0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4,
  out float4 o6 : TEXCOORD5,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  o2.w = r0.z;
  r0.x = cmp((float4(0.0,0.0,0.0,_UVSec)).w == 0.000000);
  r0.xy = r0.xx ? v2.xy : v3.xy;
  o1.zw = r0.xy * (float4(_DetailAlbedoMap_ST.x,_DetailAlbedoMap_ST.y,_DetailAlbedoMap_ST.z,_DetailAlbedoMap_ST.w)).xy + (float4(_DetailAlbedoMap_ST.x,_DetailAlbedoMap_ST.y,_DetailAlbedoMap_ST.z,_DetailAlbedoMap_ST.w)).zw;
  o1.xy = v2.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyz * v0.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyz * v0.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyz * v0.zzz + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  o2.xyz = -(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + r0.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyz * v4.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyz * v4.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyz * v4.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  o3.xyz = r1.xyz;
  o3.w = r0.x;
  r2.x = dot(v1.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v1.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v1.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  r3.xyz = r2.zxy * r1.yzx;
  r1.xyz = r2.yzx * r1.zxy + -r3.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v4.w;
  o4.xyz = r1.xyz * r0.www;
  o4.w = r0.y;
  o5.w = r0.z;
  o5.xyz = r2.xyz;
  r1.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r3.xyzw * r2.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r3.xyzw = r1.xyzw * r1.xyzw + r3.xyzw;
  r1.xyzw = r1.xyzw * r2.xxxx + r4.xyzw;
  r1.xyzw = r0.xyzw * r2.zzzz + r1.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r3.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r1.xyzw = r3.xyzw * r1.xyzw;
  r1.xyzw = max(float4(0,0,0,0), r1.xyzw);
  r0.xyzw = r1.xyzw * r0.xyzw;
  r1.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r1.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r1.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  r1.xyz = r0.xyz * float3(0.305306017,0.305306017,0.305306017) + float3(0.682171106,0.682171106,0.682171106);
  r1.xyz = r0.xyz * r1.xyz + float3(0.0125228781,0.0125228781,0.0125228781);
  r0.w = r2.y * r2.y;
  r0.w = r2.x * r2.x + -r0.w;
  r2.xyzw = r2.xyzz * r2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  o6.xyz = r0.xyz * r1.xyz + r2.xyz;
  o6.w = 0;
  o7.xyzw = float4(0,0,0,0);
  return;
}