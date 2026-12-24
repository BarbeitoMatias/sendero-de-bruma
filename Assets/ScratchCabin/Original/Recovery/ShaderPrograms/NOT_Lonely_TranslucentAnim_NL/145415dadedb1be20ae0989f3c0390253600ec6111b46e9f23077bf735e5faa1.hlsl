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
struct unity_Builtins2Array_RecoveredType { float4 unity_LightmapSTArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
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
#ifndef RECOVERED_DECL__Noise
#define RECOVERED_DECL__Noise
Texture2D<float4> _Noise;
#endif
#ifndef RECOVERED_DECL_sampler_Noise
#define RECOVERED_DECL_sampler_Noise
SamplerState sampler_Noise;
#endif
float4 RecoveredVSCB6(uint index) { uint instanceIndex=index/1; uint fieldIndex=index%1; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_LightmapSTArray.x,unity_Builtins2Array[instanceIndex].unity_LightmapSTArray.y,unity_Builtins2Array[instanceIndex].unity_LightmapSTArray.z,unity_Builtins2Array[instanceIndex].unity_LightmapSTArray.w);
default: return 0; } }

float4 RecoveredVSCB5(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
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
  out uint o8 : SV_InstanceID0)
{
// Needs manual fix for instruction:
// unknown dcl_: dcl_input_sgv v8.x, instance_id
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.y = 0;
  r1.y = 0;
  r0.w = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r1.w = (int)r0.w * 9;
  o6.xy = v4.xy * RecoveredVSCB6(r0.w+0).xy + RecoveredVSCB6(r0.w+0).zw;
  r2.xy = RecoveredVSCB5(r1.w+1).xz * v0.yy;
  r2.xy = RecoveredVSCB5(r1.w+0).xz * v0.xx + r2.xy;
  r2.xy = RecoveredVSCB5(r1.w+2).xz * v0.zz + r2.xy;
  r1.xz = RecoveredVSCB5(r1.w+3).xz * v0.ww + r2.xy;
  r2.xyz = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yyy * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).yyy + r1.xyz;
  r2.xyz = cos(r2.xyz);
  r2.xyz = (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).xxx * r2.xyz;
  r0.xz = sin(r1.xz);
  r0.xyz = r2.xyz * r0.xyz;
  r0.w = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).w;
  r1.y = 0.00999999978 * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).z;
  r1.xy = r1.xz * r1.yy;
  r1.xy = v3.xy * r1.xy + r0.ww;
  r2.xyzw = _Noise.SampleLevel(sampler_Noise, r1.xy, 0).xyzw;
  r0.w = (float4(_TurbulenceAmplitude,0.0,0.0,0.0)).x * r2.x;
  r0.xyz = r0.xyz * r0.www;
  r0.xyz = v7.yyy * r0.xyz + v0.xyz;
  r2.xyzw = RecoveredVSCB5(r1.w+1).xyzw * r0.yyyy;
  r2.xyzw = RecoveredVSCB5(r1.w+0).xyzw * r0.xxxx + r2.xyzw;
  r0.xyzw = RecoveredVSCB5(r1.w+2).xyzw * r0.zzzz + r2.xyzw;
  r2.xyzw = RecoveredVSCB5(r1.w+3).xyzw + r0.xyzw;
  r0.xyz = RecoveredVSCB5(r1.w+3).xyz * v0.www + r0.xyz;
  r3.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r2.yyyy;
  r3.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r2.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r2.zzzz + r3.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r2.wwww + r3.xyzw;
  o0.xyzw = r2.xyzw;
  p1.x = r2.z;
  o7.zw = r2.zw;
  o1.xy = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  r1.y = dot(v2.xyz, RecoveredVSCB5(r1.w+4).xyz);
  r1.z = dot(v2.xyz, RecoveredVSCB5(r1.w+5).xyz);
  r1.x = dot(v2.xyz, RecoveredVSCB5(r1.w+6).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r3.xyz = RecoveredVSCB5(r1.w+1).yzx * v1.yyy;
  r3.xyz = RecoveredVSCB5(r1.w+0).yzx * v1.xxx + r3.xyz;
  r3.xyz = RecoveredVSCB5(r1.w+2).yzx * v1.zzz + r3.xyz;
  r0.w = dot(r3.xyz, r3.xyz);
  r0.w = rsqrt(r0.w);
  r3.xyz = r3.xyz * r0.www;
  r4.xyz = r3.xyz * r1.xyz;
  r4.xyz = r1.zxy * r3.yzx + -r4.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r4.xyz = r4.xyz * r0.www;
  o2.y = r4.x;
  o2.w = r0.x;
  o2.x = r3.z;
  o2.z = r1.y;
  o3.w = r0.y;
  o4.w = r0.z;
  o3.x = r3.x;
  o4.x = r3.y;
  o3.z = r1.z;
  o4.z = r1.x;
  o3.y = r4.y;
  o4.y = r4.z;
  o5.xyzw = v7.xyzw;
  o6.zw = float2(0,0);
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r2.y;
  r1.xz = float2(0.5,0.5) * r2.xw;
  r1.w = 0.5 * r0.x;
  o7.xy = r1.xw + r1.zz;
  o8.x = v8.x;
  return;
}