#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightShadowBias
#define RECOVERED_UNIFORM_unity_LightShadowBias
float4 unity_LightShadowBias;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TANGENT0,
  float3 v2 : NORMAL0,
  float4 v3 : TEXCOORD0,
  float4 v4 : TEXCOORD1,
  float4 v5 : TEXCOORD2,
  float4 v6 : TEXCOORD3,
  float4 v7 : COLOR0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : TEXCOORD2,
  out float4 o3 : TEXCOORD3,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : COLOR0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = -r0.xyz * (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r1.x = dot(r2.xyz, r1.xyz);
  r1.x = -r1.x * r1.x + 1;
  r1.x = sqrt(r1.x);
  r1.x = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z * r1.x;
  r1.xyz = -r2.xyz * r1.xxx + r0.xyz;
  r1.w = cmp((float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z != 0.000000);
  r0.xyz = r1.www ? r1.xyz : r0.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  r1.x = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).x / r0.w;
  r1.x = min(0, r1.x);
  r1.x = max(-1, r1.x);
  r0.z = r1.x + r0.z;
  r1.x = min(r0.z, r0.w);
  o0.xyw = r0.xyw;
  r0.x = r1.x + -r0.z;
  o0.z = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).y * r0.x + r0.z;
  o1.xy = v3.xy;
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = r2.zxy * r0.xyz;
  r1.xyz = r2.yzx * r0.yzx + -r1.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r1.xyz = r1.xyz * r0.www;
  o2.y = r1.x;
  o2.z = r2.x;
  r3.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyz * v0.yyy;
  r3.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyz * v0.xxx + r3.xyz;
  r3.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyz * v0.zzz + r3.xyz;
  r3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r3.xyz;
  o2.w = r3.x;
  o2.x = r0.z;
  o3.x = r0.x;
  o4.x = r0.y;
  o3.z = r2.y;
  o4.z = r2.z;
  o3.w = r3.y;
  o4.w = r3.z;
  o3.y = r1.y;
  o4.y = r1.z;
  o5.xyzw = v7.xyzw;
  return;
}