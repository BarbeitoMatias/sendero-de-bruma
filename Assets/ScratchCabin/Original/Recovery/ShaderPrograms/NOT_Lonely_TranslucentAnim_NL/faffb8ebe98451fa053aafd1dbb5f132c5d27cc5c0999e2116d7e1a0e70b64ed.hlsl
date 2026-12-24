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
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__Time
#define RECOVERED_UNIFORM__Time
float4 _Time;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_DECL__Noise
#define RECOVERED_DECL__Noise
Texture2D<float4> _Noise;
#endif
#ifndef RECOVERED_DECL_sampler_Noise
#define RECOVERED_DECL_sampler_Noise
SamplerState sampler_Noise;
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
  out float2 o1 : TEXCOORD0,
  out float2 p1 : TEXCOORD5,
  out float3 o2 : TEXCOORD1,
  out float p2 : TEXCOORD7,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float3 o5 : TEXCOORD4,
  out float4 o6 : COLOR0,
  out float4 o7 : TEXCOORD6)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.y = 0;
  r1.xy = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xz * v0.yy;
  r1.xy = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xz * v0.xx + r1.xy;
  r1.xy = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xz * v0.zz + r1.xy;
  r0.xz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xz * v0.ww + r1.xy;
  r1.xyz = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yyy * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).yyy + r0.xyz;
  r1.xyz = cos(r1.xyz);
  r1.xyz = (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).xxx * r1.xyz;
  r2.xz = sin(r0.xz);
  r2.y = 0;
  r1.xyz = r2.xyz * r1.xyz;
  r0.y = 0.00999999978 * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).z;
  r0.xy = r0.xz * r0.yy;
  r0.z = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * (float4(_Amplitude,_Speed,_NoiseTiling,_NoiseSpeed)).w;
  r0.xy = v3.xy * r0.xy + r0.zz;
  r0.xyzw = _Noise.SampleLevel(sampler_Noise, r0.xy, 0).xyzw;
  r0.x = (float4(_TurbulenceAmplitude,0.0,0.0,0.0)).x * r0.x;
  r0.xyz = r1.xyz * r0.xxx;
  r0.xyz = v7.yyy * r0.xyz + v0.xyz;
  r1.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  r2.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  o5.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r2.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r2.xx + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r2.zz + r0.xy;
  p1.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r2.ww + r0.xy;
  o1.xy = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  p2.x = r1.z;
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r2.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r2.xyz;
  r2.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r2.xyz;
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  r3.xyz = r2.xyz * r0.xyz;
  r3.xyz = r0.zxy * r2.yzx + -r3.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r3.xyz = r3.xyz * r0.www;
  o2.y = r3.x;
  o2.x = r2.z;
  o2.z = r0.y;
  o3.x = r2.x;
  o4.x = r2.y;
  o3.z = r0.z;
  o4.z = r0.x;
  o3.y = r3.y;
  o4.y = r3.z;
  o6.xyzw = v7.xyzw;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r1.xz = float2(0.5,0.5) * r1.xw;
  r1.w = 0.5 * r0.x;
  o7.zw = r1.xw + r1.zz;
  o7.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  return;
}