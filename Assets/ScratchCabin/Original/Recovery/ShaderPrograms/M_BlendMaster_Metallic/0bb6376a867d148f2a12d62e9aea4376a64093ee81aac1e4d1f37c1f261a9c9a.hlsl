#ifndef RECOVERED_UNIFORM__texcoord_ST
#define RECOVERED_UNIFORM__texcoord_ST
float4 _texcoord_ST;
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw2
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw2
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; float4 unity_ProbesOcclusionArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
#endif
float4 RecoveredVSCB5(uint index) { uint instanceIndex=index/8; uint fieldIndex=index%8; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
case 7: return float4(unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.x,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.y,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.z,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.w);
default: return 0; } }

float4 RecoveredVSCB4(uint index) { uint instanceIndex=index/8; uint fieldIndex=index%8; switch(fieldIndex) {
case 0: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][0]);
case 1: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][1]);
case 2: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][2]);
case 3: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][3]);
case 4: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][0]);
case 5: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][1]);
case 6: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][2]);
case 7: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][3]);
default: return 0; } }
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
  uint v8 : SV_InstanceID0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD5,
  out float3 o7 : TEXCOORD6,
  out uint o8 : SV_InstanceID0)
{
// Needs manual fix for instruction:
// unknown dcl_: dcl_input_sgv v8.x, instance_id
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.x = (uint)r0.x << 3;
  r1.xyzw = RecoveredVSCB4(r0.x+1).xyzw * v0.yyyy;
  r1.xyzw = RecoveredVSCB4(r0.x+0).xyzw * v0.xxxx + r1.xyzw;
  r1.xyzw = RecoveredVSCB4(r0.x+2).xyzw * v0.zzzz + r1.xyzw;
  r2.xyzw = RecoveredVSCB4(r0.x+3).xyzw + r1.xyzw;
  r0.yzw = RecoveredVSCB4(r0.x+3).xyz * v0.www + r1.xyz;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r2.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r2.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r2.zzzz + r1.xyzw;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r2.wwww + r1.xyzw;
  o1.xy = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  r1.xyz = RecoveredVSCB4(r0.x+1).yzx * v1.yyy;
  r1.xyz = RecoveredVSCB4(r0.x+0).yzx * v1.xxx + r1.xyz;
  r1.xyz = RecoveredVSCB4(r0.x+2).yzx * v1.zzz + r1.xyz;
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.x = dot(v2.xyz, RecoveredVSCB4(r0.x+4).xyz);
  r2.y = dot(v2.xyz, RecoveredVSCB4(r0.x+5).xyz);
  r2.z = dot(v2.xyz, RecoveredVSCB4(r0.x+6).xyz);
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyzw = r2.xyzz * r1.wwww;
  r3.xyz = r2.wxy * r1.xyz;
  r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
  r1.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r3.xyz = r3.xyz * r1.www;
  o2.y = r3.x;
  o2.x = r1.z;
  o2.z = r2.x;
  o2.w = r0.y;
  o3.x = r1.x;
  o4.x = r1.y;
  o3.y = r3.y;
  o4.y = r3.z;
  o3.w = r0.z;
  o4.w = r0.w;
  o3.z = r2.y;
  o4.z = r2.w;
  o5.xyzw = v7.xyzw;
  o6.xyzw = float4(0,0,0,0);
  r0.y = r2.y * r2.y;
  r0.y = r2.x * r2.x + -r0.y;
  r1.xyzw = r2.xyzw * r2.ywzx;
  r2.x = dot(RecoveredVSCB5(r0.x+3).xyzw, r1.xyzw);
  r2.y = dot(RecoveredVSCB5(r0.x+4).xyzw, r1.xyzw);
  r2.z = dot(RecoveredVSCB5(r0.x+5).xyzw, r1.xyzw);
  o7.xyz = RecoveredVSCB5(r0.x+6).xyz * r0.yyy + r2.xyz;
  o8.x = v8.x;
  return;
}