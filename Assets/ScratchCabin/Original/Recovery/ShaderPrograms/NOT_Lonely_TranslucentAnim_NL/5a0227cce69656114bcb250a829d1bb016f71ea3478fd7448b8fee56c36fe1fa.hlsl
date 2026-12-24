#ifndef RECOVERED_UNIFORM__Amplitude
#define RECOVERED_UNIFORM__Amplitude
float _Amplitude;
#endif
#ifndef RECOVERED_UNIFORM__Speed
#define RECOVERED_UNIFORM__Speed
float _Speed;
#endif
#ifndef RECOVERED_UNIFORM__NoiseTiling
#define RECOVERED_UNIFORM__NoiseTiling
float _NoiseTiling;
#endif
#ifndef RECOVERED_UNIFORM__NoiseSpeed
#define RECOVERED_UNIFORM__NoiseSpeed
float _NoiseSpeed;
#endif
#ifndef RECOVERED_UNIFORM__TurbulenceAmplitude
#define RECOVERED_UNIFORM__TurbulenceAmplitude
float _TurbulenceAmplitude;
#endif
#ifndef RECOVERED_UNIFORM__texcoord_ST
#define RECOVERED_UNIFORM__texcoord_ST
float4 _texcoord_ST;
#endif
#ifndef RECOVERED_UNIFORM__Time
#define RECOVERED_UNIFORM__Time
float4 _Time;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw2
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw2
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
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
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
#endif
#ifndef RECOVERED_DECL__Noise
#define RECOVERED_DECL__Noise
Texture2D<float4> _Noise;
#endif
#ifndef RECOVERED_DECL_sampler_Noise
#define RECOVERED_DECL_sampler_Noise
SamplerState sampler_Noise;
#endif
float4 RecoveredVSCB8(uint index) { uint instanceIndex=index/7; uint fieldIndex=index%7; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
default: return 0; } }

float4 RecoveredVSCB7(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
case 0: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][0]);
case 1: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][1]);
case 2: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][2]);
case 3: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][3]);
case 4: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][0]);
case 5: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][1]);
case 6: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][2]);
case 7: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][3]);
case 8: return float4(unity_Builtins0Array[instanceIndex].unity_LODFadeArray.x,unity_Builtins0Array[instanceIndex].unity_LODFadeArray.y,0.0,0.0);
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
  out float2 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD6,
  out float4 o8 : TEXCOORD7,
  out uint o9 : SV_InstanceID0)
{
// Needs manual fix for instruction:
// unknown dcl_: dcl_input_sgv v8.x, instance_id
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.y = 0;
  r1.y = 0;
  r0.w = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r2.xy = (int2)r0.ww * int2(9,7);
  r2.zw = RecoveredVSCB7(r2.x+1).xz * v0.yy;
  r2.zw = RecoveredVSCB7(r2.x+0).xz * v0.xx + r2.zw;
  r2.zw = RecoveredVSCB7(r2.x+2).xz * v0.zz + r2.zw;
  r1.xz = RecoveredVSCB7(r2.x+3).xz * v0.ww + r2.zw;
  r3.xyz = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yyy * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).yyy + r1.xyz;
  r3.xyz = cos(r3.xyz);
  r3.xyz = (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).xxx * r3.xyz;
  r0.xz = sin(r1.xz);
  r0.xyz = r3.xyz * r0.xyz;
  r0.w = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).w;
  r1.y = 0.00999999978 * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).z;
  r1.xy = r1.xz * r1.yy;
  r1.xy = v3.xy * r1.xy + r0.ww;
  r1.xyzw = _Noise.SampleLevel(sampler_Noise, r1.xy, 0).xyzw;
  r0.w = (float4(_TurbulenceAmplitude,0.0,0.0,0.0)).x * r1.x;
  r0.xyz = r0.xyz * r0.www;
  r0.xyz = v7.yyy * r0.xyz + v0.xyz;
  r1.xyzw = RecoveredVSCB7(r2.x+1).xyzw * r0.yyyy;
  r1.xyzw = RecoveredVSCB7(r2.x+0).xyzw * r0.xxxx + r1.xyzw;
  r0.xyzw = RecoveredVSCB7(r2.x+2).xyzw * r0.zzzz + r1.xyzw;
  r1.xyzw = RecoveredVSCB7(r2.x+3).xyzw + r0.xyzw;
  r0.xyz = RecoveredVSCB7(r2.x+3).xyz * v0.www + r0.xyz;
  r3.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r3.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r3.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r3.xyzw;
  o0.xyzw = r1.xyzw;
  p1.x = r1.z;
  o1.xy = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  o2.w = r0.x;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r3.xyz = RecoveredVSCB7(r2.x+1).yzx * v1.yyy;
  r3.xyz = RecoveredVSCB7(r2.x+0).yzx * v1.xxx + r3.xyz;
  r3.xyz = RecoveredVSCB7(r2.x+2).yzx * v1.zzz + r3.xyz;
  r1.z = dot(r3.xyz, r3.xyz);
  r1.z = rsqrt(r1.z);
  r3.xyz = r3.xyz * r1.zzz;
  r4.x = dot(v2.xyz, RecoveredVSCB7(r2.x+4).xyz);
  r4.y = dot(v2.xyz, RecoveredVSCB7(r2.x+5).xyz);
  r4.z = dot(v2.xyz, RecoveredVSCB7(r2.x+6).xyz);
  r1.z = dot(r4.xyz, r4.xyz);
  r1.z = rsqrt(r1.z);
  r4.xyzw = r4.xyzz * r1.zzzz;
  r2.xzw = r4.wxy * r3.xyz;
  r2.xzw = r4.ywx * r3.yzx + -r2.xzw;
  r2.xzw = r2.xzw * r0.www;
  o2.y = r2.x;
  o2.x = r3.z;
  o2.z = r4.x;
  o3.w = r0.y;
  o3.x = r3.x;
  o4.x = r3.y;
  o3.y = r2.z;
  o4.y = r2.w;
  o3.z = r4.y;
  o4.w = r0.z;
  o4.z = r4.w;
  o5.xyzw = v7.xyzw;
  r0.w = r4.y * r4.y;
  r0.w = r4.x * r4.x + -r0.w;
  r3.xyzw = r4.xyzw * r4.ywzx;
  r5.x = dot(RecoveredVSCB8(r2.y+3).xyzw, r3.xyzw);
  r5.y = dot(RecoveredVSCB8(r2.y+4).xyzw, r3.xyzw);
  r5.z = dot(RecoveredVSCB8(r2.y+5).xyzw, r3.xyzw);
  r2.xyz = RecoveredVSCB8(r2.y+6).xyz * r0.www + r5.xyz;
  r3.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r5.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r6.xyzw = r5.xyzw * r4.yyyy;
  r5.xyzw = r5.xyzw * r5.xyzw;
  r5.xyzw = r3.xyzw * r3.xyzw + r5.xyzw;
  r3.xyzw = r3.xyzw * r4.xxxx + r6.xyzw;
  r3.xyzw = r0.xyzw * r4.wwzw + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r5.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r4.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r3.xyzw = r4.xyzw * r3.xyzw;
  r3.xyzw = max(float4(0,0,0,0), r3.xyzw);
  r0.xyzw = r3.xyzw * r0.xyzw;
  r3.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r3.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r3.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r3.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  r3.xyz = r0.xyz * float3(0.305306017,0.305306017,0.305306017) + float3(0.682171106,0.682171106,0.682171106);
  r3.xyz = r0.xyz * r3.xyz + float3(0.0125228781,0.0125228781,0.0125228781);
  o6.xyz = r0.xyz * r3.xyz + r2.xyz;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r1.xz = float2(0.5,0.5) * r1.xw;
  r1.w = 0.5 * r0.x;
  o7.zw = r1.xw + r1.zz;
  o7.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o8.xyzw = float4(0,0,0,0);
  o9.x = v8.x;
  return;
}