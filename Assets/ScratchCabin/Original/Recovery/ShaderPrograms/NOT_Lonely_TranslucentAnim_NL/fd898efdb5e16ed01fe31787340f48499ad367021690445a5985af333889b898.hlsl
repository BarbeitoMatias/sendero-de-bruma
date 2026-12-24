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
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightShadowBias
#define RECOVERED_UNIFORM_unity_LightShadowBias
float4 unity_LightShadowBias;
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_DECL__Noise
#define RECOVERED_DECL__Noise
Texture2D<float4> _Noise;
#endif
#ifndef RECOVERED_DECL_sampler_Noise
#define RECOVERED_DECL_sampler_Noise
SamplerState sampler_Noise;
#endif
float4 RecoveredVSCB6(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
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
  out float4 o1 : TEXCOORD1,
  out float3 o2 : TEXCOORD2,
  out uint o3 : SV_InstanceID0)
{
// Needs manual fix for instruction:
// unknown dcl_: dcl_input_sgv v8.x, instance_id
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.x = (int)r0.x * 9;
  r0.yz = RecoveredVSCB6(r0.x+1).xz * v0.yy;
  r0.yz = RecoveredVSCB6(r0.x+0).xz * v0.xx + r0.yz;
  r0.yz = RecoveredVSCB6(r0.x+2).xz * v0.zz + r0.yz;
  r1.xz = RecoveredVSCB6(r0.x+3).xz * v0.ww + r0.yz;
  r0.y = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).w;
  r0.z = 0.00999999978 * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).z;
  r0.zw = r1.xz * r0.zz;
  r0.yz = v3.xy * r0.zw + r0.yy;
  r2.xz = sin(r1.xz);
  r2.y = 0;
  r1.y = 0;
  r1.xyz = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yyy * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).yyy + r1.xyz;
  r1.xyz = cos(r1.xyz);
  r1.xyz = (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).xxx * r1.xyz;
  r1.xyz = r2.xyz * r1.xyz;
  r2.xyzw = _Noise.SampleLevel(sampler_Noise, r0.yz, 0).xyzw;
  r0.y = (float4(_TurbulenceAmplitude,0.0,0.0,0.0)).x * r2.x;
  r0.yzw = r1.xyz * r0.yyy;
  r0.yzw = v7.yyy * r0.yzw + v0.xyz;
  o1.xy = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  r1.xyz = RecoveredVSCB6(r0.x+1).xyz * r0.zzz;
  r1.xyz = RecoveredVSCB6(r0.x+0).xyz * r0.yyy + r1.xyz;
  r1.xyz = RecoveredVSCB6(r0.x+2).xyz * r0.www + r1.xyz;
  o2.xyz = RecoveredVSCB6(r0.x+3).xyz * v0.www + r1.xyz;
  r1.xyzw = RecoveredVSCB6(r0.x+1).xyzw * r0.zzzz;
  r1.xyzw = RecoveredVSCB6(r0.x+0).xyzw * r0.yyyy + r1.xyzw;
  r1.xyzw = RecoveredVSCB6(r0.x+2).xyzw * r0.wwww + r1.xyzw;
  r1.xyzw = RecoveredVSCB6(r0.x+3).xyzw * v0.wwww + r1.xyzw;
  r0.y = cmp((float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z != 0.000000);
  if (r0.y != 0) {
    r2.x = dot(v2.xyz, RecoveredVSCB6(r0.x+4).xyz);
    r2.y = dot(v2.xyz, RecoveredVSCB6(r0.x+5).xyz);
    r2.z = dot(v2.xyz, RecoveredVSCB6(r0.x+6).xyz);
    r0.x = dot(r2.xyz, r2.xyz);
    r0.x = rsqrt(r0.x);
    r0.xyz = r2.xyz * r0.xxx;
    r2.xyz = -r1.xyz * (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
    r0.w = dot(r2.xyz, r2.xyz);
    r0.w = rsqrt(r0.w);
    r2.xyz = r2.xyz * r0.www;
    r0.w = dot(r0.xyz, r2.xyz);
    r0.w = -r0.w * r0.w + 1;
    r0.w = sqrt(r0.w);
    r0.w = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z * r0.w;
    r1.xyz = -r0.xyz * r0.www + r1.xyz;
  }
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r1.x = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).x / r0.w;
  r1.x = min(0, r1.x);
  r1.x = max(-1, r1.x);
  r0.z = r1.x + r0.z;
  r1.x = min(r0.z, r0.w);
  r1.x = r1.x + -r0.z;
  o0.z = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).y * r1.x + r0.z;
  o0.xyw = r0.xyw;
  o3.x = v8.x;
  return;
}