Shader "Hidden/postVHSPro_Tape" {
	Properties {
		_MainTex ("Render Input", 2D) = "white" {}
	}
// RECOVERED FROM ORIGINAL LOCAL DXBC; decompiled instructions and original bindings.
// New ShaderLab glue. Only variants present in the player are recoverable.
SubShader { LOD 200
 Tags { "RenderType"="Opaque" } Pass { Cull Off ZWrite Off ZTest Always
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredVS
#pragma fragment RecoveredPS
#pragma shader_feature_local __ VHS_FILMGRAIN_ON
#pragma shader_feature_local __ VHS_LINENOISE_ON
#pragma shader_feature_local __ VHS_TAPENOISE_ON
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float filmGrainAmount;
float time_;
float4 _ScreenParams;
float lineNoiseAmount;
float lineNoiseSpeed;
float tapeNoiseTH;
float tapeNoiseSpeed;

#if defined(VHS_FILMGRAIN_ON) && defined(VHS_LINENOISE_ON) && defined(VHS_TAPENOISE_ON)
// Original program 5, SHA256 23c72096041cee219d6f055de518e3c8110734a0d0f72ec68ead86c3184177ee
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : TEXCOORD1,
  out float2 o1 : TEXCOORD2,
  out float4 o2 : SV_POSITION0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v1.xy;
  o0.zw = float2(0,0);
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  return;
}
#elif defined(VHS_FILMGRAIN_ON) && defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 4, SHA256 23c72096041cee219d6f055de518e3c8110734a0d0f72ec68ead86c3184177ee
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : TEXCOORD1,
  out float2 o1 : TEXCOORD2,
  out float4 o2 : SV_POSITION0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v1.xy;
  o0.zw = float2(0,0);
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  return;
}
#elif defined(VHS_FILMGRAIN_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 2, SHA256 23c72096041cee219d6f055de518e3c8110734a0d0f72ec68ead86c3184177ee
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : TEXCOORD1,
  out float2 o1 : TEXCOORD2,
  out float4 o2 : SV_POSITION0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v1.xy;
  o0.zw = float2(0,0);
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 3, SHA256 23c72096041cee219d6f055de518e3c8110734a0d0f72ec68ead86c3184177ee
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : TEXCOORD1,
  out float2 o1 : TEXCOORD2,
  out float4 o2 : SV_POSITION0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v1.xy;
  o0.zw = float2(0,0);
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 1, SHA256 23c72096041cee219d6f055de518e3c8110734a0d0f72ec68ead86c3184177ee
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : TEXCOORD1,
  out float2 o1 : TEXCOORD2,
  out float4 o2 : SV_POSITION0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v1.xy;
  o0.zw = float2(0,0);
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  return;
}
#else
// Unsupported stripped keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : TEXCOORD1,
  out float2 o1 : TEXCOORD2,
  out float4 o2 : SV_POSITION0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v1.xy;
  o0.zw = float2(0,0);
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  return;
}
#endif
#if defined(VHS_FILMGRAIN_ON) && defined(VHS_LINENOISE_ON) && defined(VHS_TAPENOISE_ON)
// Original program 15, SHA256 6aed6f67754a3d4e37a5e2958c3a0575a32c7931fee7d5d7c476d8d3c9e2e747
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).z;
  r0.zw = float2(0.5,0.629999995) * r0.xx;
  r0.w = sin(r0.w);
  r0.w = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).z + r0.w;
  r0.w = sin(r0.w);
  r1.xyz = v0.xyx * float3(1,-1,1) + float3(0,1,0);
  r2.xyz = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx * r1.xyz;
  r0.z = r2.y * 4 + r0.z;
  r0.z = r0.z + r0.w;
  sincos(r0.x, r3.x, r4.x);
  r0.z = r0.z / abs(r3.x);
  r0.w = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r0.w ? r0.z : -r0.z;
  r0.w = r0.z * abs(r3.x);
  r0.z = -r0.z * abs(r3.x) + 0.949999988;
  r0.y = r4.x * r0.x;
  r0.w = 1 / -r0.w;
  r0.z = saturate(r0.z * r0.w);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r3.xy = r2.zy * float2(0.5,1) + float2(1,3);
  r0.xy = r0.xy * float2(8,16) + r3.xy;
  r0.x = dot(r0.xy, float2(12.9898005,78.2330017));
  r0.x = 0.318471313 * r0.x;
  r0.y = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.y ? r0.x : -r0.x;
  r0.x = 3.1400001 * r0.x;
  r0.x = sin(r0.x);
  r0.x = 43758.5469 * r0.x;
  r0.x = frac(r0.x);
  r0.xz = r0.xw * r0.xz;
  r0.x = 20 * r0.x;
  r0.x = r0.x * r0.z;
  r0.y = frac((float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w);
  r0.y = 0.0700000003 * r0.y;
  r2.xzw = -(float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx * float3(0.5,0.5,0.5) + r2.xyz;
  r3.xyz = float3(0.00999999978,0.0109999999,0.50999999) * r2.yyy;
  r0.yzw = r2.xzw * float3(0.5,0.5,0.5) + r0.yyy;
  r0.yzw = float3(443.897491,397.297302,491.187103) * r0.yzw;
  r0.yzw = frac(r0.yzw);
  r2.xyz = float3(19.1900005,19.1900005,19.1900005) + r0.zwy;
  r1.w = dot(r0.yzw, r2.xyz);
  r0.yzw = r1.www + r0.yzw;
  r0.y = r0.y * r0.w;
  r0.y = r0.y * r0.z;
  r0.y = frac(r0.y);
  r0.z = r0.y * r0.y;
  r0.y = r0.z * r0.y;
  r0.y = (float4(tapeNoiseTH,0.0,tapeNoiseSpeed,filmGrainAmount)).w * r0.y;
  o0.z = r0.x * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).y + r0.y;
  r0.xyz = v0.xyx * float3(1,-1,1) + float3(0.00999999978,1.01999998,0.00999999978);
  r0.xyz = float3(443.897491,397.297302,491.187103) * r0.xyz;
  r0.xyz = frac(r0.xyz);
  r2.xyz = float3(19.1900005,19.1900005,19.1900005) + r0.yzx;
  r0.w = dot(r0.xyz, r2.xyz);
  r0.xyz = r0.xyz + r0.www;
  r0.x = r0.x * r0.z;
  r0.x = r0.x * r0.y;
  o0.w = frac(r0.x);
  r0.x = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(tapeNoiseTH,0.0,tapeNoiseSpeed,filmGrainAmount)).z;
  r0.yzw = r0.xxx * float3(0.233999997,0.637000024,0.233999997) + r1.xyz;
  r1.xyz = r0.xxx * float3(2,2,2) + r3.xyz;
  r0.xyz = frac(r0.yzw);
  r0.xyz = float3(443.897491,397.297302,491.187103) * r0.xyz;
  r0.xyz = frac(r0.xyz);
  r2.xyz = float3(19.1900005,19.1900005,19.1900005) + r0.yzx;
  r0.w = dot(r0.xyz, r2.xyz);
  r0.xyz = r0.xyz + r0.www;
  r0.x = r0.x * r0.z;
  r0.x = r0.x * r0.y;
  r0.x = frac(r0.x);
  r0.x = r0.x * r0.x;
  r0.x = r0.x * r0.x + 0.300000012;
  r0.y = floor(r1.x);
  r0.yz = float2(170,171) + r0.yy;
  r0.yz = sin(r0.yz);
  r0.yz = float2(43758.5469,43758.5469) * r0.yz;
  r0.yz = frac(r0.yz);
  r0.z = r0.z + -r0.y;
  r2.xyz = frac(r1.xyz);
  r1.xyzw = float4(1000,1000,421,421) + r1.yyzz;
  r1.xyzw = floor(r1.xyzw);
  r1.xyzw = float4(170,171,170,171) + r1.xyzw;
  r1.xyzw = sin(r1.xyzw);
  r1.xyzw = float4(43758.5469,43758.5469,43758.5469,43758.5469) * r1.xyzw;
  r1.xyzw = frac(r1.xyzw);
  r3.xyz = r2.xyz * r2.xyz;
  r2.xyz = -r2.xyz * float3(2,2,2) + float3(3,3,3);
  r2.xyz = r3.xyz * r2.xyz;
  r0.y = r2.x * r0.z + r0.y;
  r0.zw = r1.yw + -r1.xz;
  r0.zw = r2.yz * r0.zw + r1.xz;
  r0.y = r0.y * r0.z;
  r0.y = r0.y * r0.w;
  r0.x = r0.y * r0.x;
  o0.y = r0.y;
  r0.x = cmp(r0.x < (float4(tapeNoiseTH,0.0,tapeNoiseSpeed,filmGrainAmount)).x);
  o0.x = r0.x ? 0 : 1;
  return;
}
#elif defined(VHS_FILMGRAIN_ON) && defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 14, SHA256 9651872ce7d51828e54009e833de6b018a828f7bad7f3a1d08ad3d96d47c9f60
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).z;
  r0.zw = float2(0.5,0.629999995) * r0.xx;
  r0.w = sin(r0.w);
  r0.w = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).z + r0.w;
  r0.w = sin(r0.w);
  r1.xyz = v0.xyx * float3(1,-1,1) + float3(0,1,0);
  r1.xyz = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx * r1.xyz;
  r0.z = r1.y * 4 + r0.z;
  r0.z = r0.z + r0.w;
  sincos(r0.x, r2.x, r3.x);
  r0.z = r0.z / abs(r2.x);
  r0.w = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r0.w ? r0.z : -r0.z;
  r0.w = r0.z * abs(r2.x);
  r0.z = -r0.z * abs(r2.x) + 0.949999988;
  r0.y = r3.x * r0.x;
  r0.w = 1 / -r0.w;
  r0.z = saturate(r0.z * r0.w);
  r0.w = r0.z * -2 + 3;
  r0.z = r0.z * r0.z;
  r2.xy = r1.zy * float2(0.5,1) + float2(1,3);
  r1.xyz = -(float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx * float3(0.5,0.5,0.5) + r1.xyz;
  r0.xy = r0.xy * float2(8,16) + r2.xy;
  r0.x = dot(r0.xy, float2(12.9898005,78.2330017));
  r0.x = 0.318471313 * r0.x;
  r0.y = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.y ? r0.x : -r0.x;
  r0.x = 3.1400001 * r0.x;
  r0.x = sin(r0.x);
  r0.x = 43758.5469 * r0.x;
  r0.x = frac(r0.x);
  r0.xz = r0.xw * r0.xz;
  r0.x = 20 * r0.x;
  r0.x = r0.x * r0.z;
  r0.y = frac((float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w);
  r0.y = 0.0700000003 * r0.y;
  r0.yzw = r1.xyz * float3(0.5,0.5,0.5) + r0.yyy;
  r0.yzw = float3(443.897491,397.297302,491.187103) * r0.yzw;
  r0.yzw = frac(r0.yzw);
  r1.xyz = float3(19.1900005,19.1900005,19.1900005) + r0.zwy;
  r1.x = dot(r0.yzw, r1.xyz);
  r0.yzw = r1.xxx + r0.yzw;
  r0.y = r0.y * r0.w;
  r0.y = r0.y * r0.z;
  r0.y = frac(r0.y);
  r0.z = r0.y * r0.y;
  r0.y = r0.z * r0.y;
  r0.y = (float4(0.0,0.0,0.0,filmGrainAmount)).w * r0.y;
  o0.z = r0.x * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).y + r0.y;
  o0.xyw = float3(0,0,0);
  return;
}
#elif defined(VHS_FILMGRAIN_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 12, SHA256 01a468d9b26accd95ec26253612140a59844fde3ad1beccb3c5271a0518a0bac
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = v0.xyx * float3(1,-1,1) + float3(0,1,0);
  r1.xyz = float3(0.5,0.5,0.5) * (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx;
  r0.xyz = r0.xyz * (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx + -r1.xyz;
  r0.w = frac((float4(0.0,0.0,0.0,time_)).w);
  r0.w = 0.0700000003 * r0.w;
  r0.xyz = r0.xyz * float3(0.5,0.5,0.5) + r0.www;
  r0.xyz = float3(443.897491,397.297302,491.187103) * r0.xyz;
  r0.xyz = frac(r0.xyz);
  r1.xyz = float3(19.1900005,19.1900005,19.1900005) + r0.yzx;
  r0.w = dot(r0.xyz, r1.xyz);
  r0.xyz = r0.xyz + r0.www;
  r0.x = r0.x * r0.z;
  r0.x = r0.x * r0.y;
  r0.x = frac(r0.x);
  r0.y = r0.x * r0.x;
  r0.x = r0.y * r0.x;
  o0.z = (float4(0.0,0.0,0.0,filmGrainAmount)).w * r0.x;
  o0.xyw = float3(0,0,0);
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 13, SHA256 ec4fe6b48914e892cda6769869b407348c770b22fd08d63b86c5c7fcf1d041d7
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).z;
  r0.zw = float2(0.5,0.629999995) * r0.xx;
  r0.w = sin(r0.w);
  r0.w = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).w * (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).z + r0.w;
  r0.w = sin(r0.w);
  r1.xyz = v0.xyy * float3(1,-1,-1) + float3(0,1,1);
  r1.xyz = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyy * r1.xyz;
  r0.z = r1.z * 4 + r0.z;
  r1.xy = r1.xy * float2(0.5,1) + float2(1,3);
  r0.z = r0.z + r0.w;
  sincos(r0.x, r2.x, r3.x);
  r0.z = r0.z / abs(r2.x);
  r0.w = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r0.w ? r0.z : -r0.z;
  r0.w = r0.z * abs(r2.x);
  r0.z = -r0.z * abs(r2.x) + 0.949999988;
  r0.y = r3.x * r0.x;
  r0.xy = r0.xy * float2(8,16) + r1.xy;
  r0.x = dot(r0.xy, float2(12.9898005,78.2330017));
  r0.x = 0.318471313 * r0.x;
  r0.y = 1 / -r0.w;
  r0.y = saturate(r0.z * r0.y);
  r0.z = r0.y * -2 + 3;
  r0.y = r0.y * r0.y;
  r0.y = r0.z * r0.y;
  r0.z = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.z ? r0.x : -r0.x;
  r0.x = 3.1400001 * r0.x;
  r0.x = sin(r0.x);
  r0.x = 43758.5469 * r0.x;
  r0.x = frac(r0.x);
  r0.x = r0.x * r0.x;
  r0.x = 20 * r0.x;
  r0.x = r0.x * r0.y;
  o0.z = (float4(0.0,lineNoiseAmount,lineNoiseSpeed,time_)).y * r0.x;
  o0.xyw = float3(0,0,0);
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_TAPENOISE_ON)
// Original program 11, SHA256 ffecf15574cbb5bcb7ee2f228b989834a8120ddc7e543b6d76aff85b13458273



// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#else
// Unsupported stripped keyword combination: original baseline fallback.



// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif
ENDHLSL
} } Fallback Off
}
