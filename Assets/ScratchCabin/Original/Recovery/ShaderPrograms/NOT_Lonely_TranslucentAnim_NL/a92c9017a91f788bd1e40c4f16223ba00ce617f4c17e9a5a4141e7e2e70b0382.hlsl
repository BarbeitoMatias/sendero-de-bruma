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
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD6,
  out float4 o8 : TEXCOORD7)
{
  float4 r0,r1,r2,r3,r4,r5;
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
  r0.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  p1.x = r1.z;
  o1.xy = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  o2.w = r0.x;
  r2.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r2.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r2.xyz;
  r2.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r2.xyz;
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o2.x = r2.z;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r3.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r3.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r3.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.z = dot(r3.xyz, r3.xyz);
  r1.z = rsqrt(r1.z);
  r3.xyzw = r3.xyzz * r1.zzzz;
  r4.xyz = r3.wxy * r2.xyz;
  r4.xyz = r3.ywx * r2.yzx + -r4.xyz;
  r4.xyz = r4.xyz * r0.www;
  o2.y = r4.x;
  o2.z = r3.x;
  o3.x = r2.x;
  o4.x = r2.y;
  o3.w = r0.y;
  o3.y = r4.y;
  o4.y = r4.z;
  o3.z = r3.y;
  o4.w = r0.z;
  o4.z = r3.w;
  o5.xyzw = v7.xyzw;
  r2.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r4.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r5.xyzw = r4.xyzw * r3.yyyy;
  r4.xyzw = r4.xyzw * r4.xyzw;
  r4.xyzw = r2.xyzw * r2.xyzw + r4.xyzw;
  r2.xyzw = r2.xyzw * r3.xxxx + r5.xyzw;
  r2.xyzw = r0.xyzw * r3.wwzw + r2.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r4.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r4.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r2.xyzw = r4.xyzw * r2.xyzw;
  r2.xyzw = max(float4(0,0,0,0), r2.xyzw);
  r0.xyzw = r2.xyzw * r0.xyzw;
  r2.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r2.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r2.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r2.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  r2.xyz = r0.xyz * float3(0.305306017,0.305306017,0.305306017) + float3(0.682171106,0.682171106,0.682171106);
  r2.xyz = r0.xyz * r2.xyz + float3(0.0125228781,0.0125228781,0.0125228781);
  r0.w = r3.y * r3.y;
  r0.w = r3.x * r3.x + -r0.w;
  r3.xyzw = r3.xyzw * r3.ywzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r3.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r3.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r3.xyzw);
  r3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r4.xyz;
  o6.xyz = r0.xyz * r2.xyz + r3.xyz;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r1.xz = float2(0.5,0.5) * r1.xw;
  r1.w = 0.5 * r0.x;
  o7.zw = r1.xw + r1.zz;
  o7.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o8.xyzw = float4(0,0,0,0);
  return;
}