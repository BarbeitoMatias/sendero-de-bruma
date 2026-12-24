Shader "Hidden/postVHSPro_First" {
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
#pragma shader_feature_local __ VHS_FISHEYE_ON
#pragma shader_feature_local __ VHS_JITTER_H_ON
#pragma shader_feature_local __ VHS_LINENOISE_ON
#pragma shader_feature_local __ VHS_LINESFLOAT_ON
#pragma shader_feature_local __ VHS_SCANLINES_ON
#pragma shader_feature_local __ VHS_STRETCH_ON
#pragma shader_feature_local __ VHS_TAPENOISE_ON
#pragma shader_feature_local __ VHS_YIQNOISE_ON
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float screenLinesNum;
float4 _ScreenParams;
float time_;
float jitterHAmount;
float noiseLinesNum;
float noiseQuantizeX;
float linesFloatSpeed;
float tapeNoiseAmount;
float signalNoisePower;
float signalNoiseAmount;
float cutoffX;
float cutoffY;
float cutoffFadeX;
float cutoffFadeY;
float scanLineWidth;
Texture2D<float4> _MainTex;
SamplerState sampler_MainTex;
Texture2D<float4> _TapeTex;
SamplerState sampler_TapeTex;
#if defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && defined(VHS_LINENOISE_ON) && defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && defined(VHS_TAPENOISE_ON) && defined(VHS_YIQNOISE_ON)
// Original program 5, SHA256 a0c6b88f9d48993c923072c3a198e0744c3f817de507fcd020d3bb61749c879b
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD3,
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
#elif defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && defined(VHS_LINENOISE_ON) && defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 4, SHA256 a0c6b88f9d48993c923072c3a198e0744c3f817de507fcd020d3bb61749c879b
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD3,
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
#elif !defined(VHS_FILMGRAIN_ON) && defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 6, SHA256 a0c6b88f9d48993c923072c3a198e0744c3f817de507fcd020d3bb61749c879b
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD3,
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
#elif defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 3, SHA256 a0c6b88f9d48993c923072c3a198e0744c3f817de507fcd020d3bb61749c879b
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD3,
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
#elif !defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 2, SHA256 a0c6b88f9d48993c923072c3a198e0744c3f817de507fcd020d3bb61749c879b
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD3,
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
#elif !defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && !defined(VHS_JITTER_H_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && !defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 1, SHA256 a0c6b88f9d48993c923072c3a198e0744c3f817de507fcd020d3bb61749c879b
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD3,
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
  float4 v2 : TEXCOORD3,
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
#if defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && defined(VHS_LINENOISE_ON) && defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && defined(VHS_TAPENOISE_ON) && defined(VHS_YIQNOISE_ON)
// Original program 17, SHA256 7d2a600da2cec181eff5acd45ae4fcd88691b33fc9eaa6a255e4122f149d93ec








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((float4(screenLinesNum,0.0,0.0,0.0)).x == 0.000000);
  r0.x = r0.x ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,0.0,0.0,0.0)).x;
  r0.y = cmp((float4(0.0,noiseLinesNum,noiseQuantizeX,tapeNoiseAmount)).y == 0.000000);
  r0.z = cmp(r0.x < (float4(0.0,noiseLinesNum,noiseQuantizeX,tapeNoiseAmount)).y);
  r0.y = (int)r0.z | (int)r0.y;
  r0.y = r0.y ? r0.x : (float4(0.0,noiseLinesNum,noiseQuantizeX,tapeNoiseAmount)).y;
  r0.z = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r0.w = -(float4(0.0,time_,0.0,0.0)).y * (float4(signalNoisePower,signalNoiseAmount,linesFloatSpeed,0.0)).z;
  r0.w = frac(r0.w);
  r1.x = -v0.y * r0.x + r0.w;
  r1.x = floor(r1.x);
  r1.x = -r1.x / r0.x;
  r0.w = r0.w / r0.x;
  r0.w = r1.x + r0.w;
  r1.x = (float4(0.0,time_,0.0,0.0)).y + (float4(0.0,time_,0.0,0.0)).y;
  r1.y = cmp(r1.x >= -r1.x);
  r1.x = frac(abs(r1.x));
  r1.x = r1.y ? r1.x : -r1.x;
  r1.x = -r1.x * 0.5 + (float4(0.0,time_,0.0,0.0)).y;
  r1.y = frac(r1.x);
  r1.zw = float2(1,3.14159274) + -r1.yx;
  r1.z = r1.z + r1.z;
  r2.x = 6.28318548 * r0.w;
  r1.z = r2.x * r1.z + r1.w;
  r1.z = cos(r1.z);
  r1.z = 1 + r1.z;
  r1.x = r2.x * r1.y + r1.x;
  r1.x = cos(r1.x);
  r1.x = 1 + r1.x;
  r1.xz = float2(0.5,0.5) * r1.xz;
  r1.x = max(0.5, r1.x);
  r1.x = r1.z * r1.x;
  r1.x = 15 * r1.x;
  r1.x = floor(r1.x);
  r1.y = 1 * r1.x;
  r2.xyz = float3(0.5,1.20000005,2.4000001) * (float4(0.0,time_,0.0,0.0)).yyy;
  r1.z = frac(r2.x);
  r1.z = 1 + -r1.z;
  r1.w = r1.z * r0.x;
  r1.w = frac(r1.w);
  r1.z = r1.z * r0.x + -r1.w;
  r1.w = 1 / r0.x;
  r2.w = r1.z / r1.y;
  r3.x = cmp(r2.w >= -r2.w);
  r2.w = frac(abs(r2.w));
  r2.w = r3.x ? r2.w : -r2.w;
  r2.w = r2.w * r1.y;
  r2.w = r2.w / r1.y;
  r3.x = 1 + -r2.w;
  r1.y = r0.x / r1.y;
  r3.y = r1.w * r1.z;
  r3.y = cmp(r0.w < r3.y);
  r1.x = -r1.x * 1 + r1.z;
  r1.x = r1.w * r1.x;
  r1.x = cmp(r1.x < r0.w);
  r1.x = r1.x ? r3.y : 0;
  r1.z = r0.w * r1.y + r3.x;
  r1.z = floor(r1.z);
  r1.z = r1.z / r1.y;
  r1.y = -r2.w / r1.y;
  r1.y = r1.z + -r1.y;
  r0.w = r1.x ? r1.y : r0.w;
  r1.x = cmp(r2.z >= -r2.z);
  r1.y = frac(abs(r2.z));
  r1.x = r1.x ? r1.y : -r1.y;
  r1.x = -r1.x * 0.5 + r2.y;
  r1.y = frac(r1.x);
  r1.z = 1 + -r1.y;
  r1.z = r1.z + r1.z;
  r2.y = 3.14159274 + -r1.x;
  r2.z = 6.28318548 * r0.w;
  r1.z = r2.z * r1.z + r2.y;
  r1.z = cos(r1.z);
  r1.z = 1 + r1.z;
  r1.x = r2.z * r1.y + r1.x;
  r1.x = cos(r1.x);
  r1.x = 1 + r1.x;
  r1.xz = float2(0.5,0.5) * r1.xz;
  r1.x = max(0.5, r1.x);
  r1.x = r1.z * r1.x;
  r1.x = 8 * r1.x;
  r1.x = floor(r1.x);
  r1.y = 1 * r1.x;
  r1.z = (float4(0.0,time_,0.0,0.0)).y * 0.449999988 + 0.5;
  r1.z = frac(r1.z);
  r1.z = 1 + -r1.z;
  r2.y = r1.z * r0.x;
  r2.y = frac(r2.y);
  r1.z = r1.z * r0.x + -r2.y;
  r2.y = r1.z / r1.y;
  r2.z = cmp(r2.y >= -r2.y);
  r2.y = frac(abs(r2.y));
  r2.y = r2.z ? r2.y : -r2.y;
  r2.y = r2.y * r1.y;
  r2.y = r2.y / r1.y;
  r2.z = 1 + -r2.y;
  r1.y = r0.x / r1.y;
  r2.w = r1.w * r1.z;
  r2.w = cmp(r0.w < r2.w);
  r1.x = -r1.x * 1 + r1.z;
  r1.x = r1.w * r1.x;
  r1.x = cmp(r1.x < r0.w);
  r1.x = r1.x ? r2.w : 0;
  r1.z = r0.w * r1.y + r2.z;
  r1.z = floor(r1.z);
  r1.z = r1.z / r1.y;
  r1.y = -r2.y / r1.y;
  r1.y = r1.z + -r1.y;
  r0.w = r1.x ? r1.y : r0.w;
  r1.xy = float2(1,13000) * (float4(0.0,time_,0.0,0.0)).yy;
  r1.z = cmp(r1.x >= -r1.x);
  r1.x = frac(abs(r1.x));
  r1.x = r1.z ? r1.x : -r1.x;
  r1.x = -r1.x * 0.5 + r2.x;
  r1.z = frac(r1.x);
  r2.xy = float2(1,3.14159274) + -r1.zx;
  r2.x = r2.x + r2.x;
  r2.z = 6.28318548 * r0.w;
  r2.x = r2.z * r2.x + r2.y;
  r2.x = cos(r2.x);
  r2.x = 1 + r2.x;
  r2.x = 0.5 * r2.x;
  r1.x = r2.z * r1.z + r1.x;
  r1.x = cos(r1.x);
  r1.x = 1 + r1.x;
  r1.x = 0.5 * r1.x;
  r1.x = max(0.5, r1.x);
  r1.x = r2.x * r1.x;
  r1.x = 11 * r1.x;
  r1.x = floor(r1.x);
  r1.z = 1 * r1.x;
  r2.x = (float4(0.0,time_,0.0,0.0)).y * -0.349999994 + 0.25;
  r2.x = frac(r2.x);
  r2.x = 1 + -r2.x;
  r2.y = r2.x * r0.x;
  r2.y = frac(r2.y);
  r2.x = r2.x * r0.x + -r2.y;
  r2.y = r2.x / r1.z;
  r2.z = cmp(r2.y >= -r2.y);
  r2.y = frac(abs(r2.y));
  r2.y = r2.z ? r2.y : -r2.y;
  r2.y = r2.y * r1.z;
  r2.y = r2.y / r1.z;
  r2.z = 1 + -r2.y;
  r1.z = r0.x / r1.z;
  r2.w = r2.x * r1.w;
  r2.w = cmp(r0.w < r2.w);
  r1.x = -r1.x * 1 + r2.x;
  r1.x = r1.w * r1.x;
  r1.x = cmp(r1.x < r0.w);
  r1.x = r1.x ? r2.w : 0;
  r1.w = r0.w * r1.z + r2.z;
  r1.w = floor(r1.w);
  r1.w = r1.w / r1.z;
  r1.z = -r2.y / r1.z;
  r1.z = r1.w + -r1.z;
  r2.z = r1.x ? r1.z : r0.w;
  r0.w = r2.z * r0.x;
  r0.w = 0.5 * r0.w;
  r1.x = cmp(r0.w >= -r0.w);
  r0.w = frac(abs(r0.w));
  r0.w = r1.x ? r0.w : -r0.w;
  r0.w = cmp(r0.w < 0.5);
  r1.x = sin(r1.y);
  r0.z = r1.x * r0.z;
  r0.z = r0.z * (float4(0.0,0.0,jitterHAmount,0.0)).z + v0.x;
  r0.z = r0.w ? r0.z : v0.x;
  r0.x = cmp(r0.y != r0.x);
  r0.w = frac((float4(0.0,time_,0.0,0.0)).y);
  r1.x = r2.z * r0.y + r0.w;
  r1.x = floor(r1.x);
  r1.x = r1.x / r0.y;
  r1.y = r0.w / r0.y;
  r1.x = r1.x + -r1.y;
  r1.z = r0.x ? r1.x : r2.z;
  r0.x = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x * r0.y;
  r0.x = r0.x / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y;
  r0.y = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x + -r0.x;
  r0.x = (float4(0.0,noiseLinesNum,noiseQuantizeX,tapeNoiseAmount)).z * r0.y + r0.x;
  r0.y = r0.z * r0.x;
  r0.y = floor(r0.y);
  r1.y = r0.y / r0.x;
  r0.x = 1 / r0.x;
  r3.x = 0;
  r2.x = r0.z;
  r2.y = 0;
  r0.y = 0;
  while (true) {
    r1.w = cmp((int)r0.y >= 20);
    if (r1.w != 0) break;
    r1.w = (int)r0.y;
    r3.y = -r0.x * r1.w + r1.z;
    r4.xyzw = _TapeTex.SampleLevel(sampler_TapeTex, r3.xy, 0).xyzw;
    r2.w = cmp(0.550000012 < r4.y);
    r1.w = 0.157079637 * r1.w;
    r1.w = sin(r1.w);
    r3.y = trunc(r1.w);
    r3.y = r3.y * r0.x;
    r4.x = -r3.y * 4 + r2.x;
    r4.y = r2.y + r1.w;
    r2.xy = r2.ww ? r4.xy : r2.xy;
    r0.y = (int)r0.y + 1;
  }
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.xz).xyzw;
  r0.y = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.z = 0.274399996 * r3.y;
  r0.z = r3.x * 0.587000012 + -r0.z;
  r0.z = -r3.z * 0.522899985 + r0.z;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r1.w = r3.z * 0.311399996 + r1.w;
  r3.xyzw = _TapeTex.Sample(sampler_TapeTex, r1.yz).xyzw;
  r0.y = r3.z + r0.y;
  r2.x = 1 + -(float4(signalNoisePower,signalNoiseAmount,linesFloatSpeed,0.0)).x;
  r0.w = 0.0700000003 * r0.w;
  r3.yzw = r1.yzy * (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx + r0.www;
  r3.yzw = float3(443.897491,397.297302,491.187103) * r3.yzw;
  r3.yzw = frac(r3.yzw);
  r4.xyz = float3(19.1900005,19.1900005,19.1900005) + r3.zwy;
  r0.w = dot(r3.wyz, r4.xyz);
  r3.yzw = r3.yzw + r0.www;
  r2.zw = r3.yy + r3.zw;
  r2.zw = r2.zw * r3.wz;
  r2.zw = frac(r2.zw);
  r0.w = 10 * r2.x;
  r0.w = 1 / r0.w;
  r2.xz = log2(r2.zw);
  r2.xz = r2.xz * r0.ww;
  r2.xz = exp2(r2.xz);
  r2.xz = r2.xz * float2(2,2) + float2(-1,-1);
  r2.xz = (float4(signalNoisePower,signalNoiseAmount,linesFloatSpeed,0.0)).yy * r2.xz;
  r4.x = r2.x * r0.y + r0.z;
  r4.y = r2.z * r0.y + r1.w;
  r0.y = 1 + -r0.y;
  r0.z = -r3.x * (float4(0.0,noiseLinesNum,noiseQuantizeX,tapeNoiseAmount)).w + 1;
  r0.y = -r0.y * r0.z + 1;
  r0.z = r0.y;
  r0.w = 0;
  while (true) {
    r1.w = cmp((int)r0.w >= 10);
    if (r1.w != 0) break;
    r1.w = (int)r0.w;
    r1.x = -r0.x * r1.w + r1.y;
    r3.xyzw = _TapeTex.SampleLevel(sampler_TapeTex, r1.xz, 0).xyzw;
    r5.xyzw = _TapeTex.Sample(sampler_TapeTex, r1.xz).xyzw;
    r1.x = cmp(0.800000012 < r3.x);
    r2.x = 1 + -r5.w;
    r2.x = 10 * r2.x;
    r2.z = cmp(r2.x >= r1.w);
    r1.w = r1.w / r2.x;
    r1.w = 1 + -r1.w;
    r1.w = r2.z ? r1.w : 0;
    r2.x = 1 + -r0.z;
    r1.w = -r1.w * (float4(0.0,noiseLinesNum,noiseQuantizeX,tapeNoiseAmount)).w + 1;
    r1.w = -r2.x * r1.w + 1;
    r0.z = r1.x ? r1.w : r0.z;
    r0.w = (int)r0.w + 1;
  }
  r0.x = cmp(0.400000006 < r2.y);
  if (r0.x != 0) {
    r0.x = 1 / r2.y;
    r4.xy = r4.xy * r0.xx;
  }
  r0.x = r4.x + r0.z;
  o0.x = r0.x + r4.y;
  r0.xy = float2(0.272000015,0.647400022) * r4.xx;
  r0.xy = r0.zz * float2(0.95599997,0.620999992) + -r0.xy;
  o0.y = -r4.y * 1.10599995 + r0.x;
  o0.z = r4.y * 1.70459998 + r0.y;
  o0.w = 1;
  return;
}
#elif defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && defined(VHS_LINENOISE_ON) && defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 16, SHA256 a6b93704d78c240faff35c32c76d1d4e37304b8035d5ed349adf1c9ba3b38c8e








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,time_,0.0,0.0)).y + (float4(0.0,time_,0.0,0.0)).y;
  r0.y = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.y ? r0.x : -r0.x;
  r0.x = -r0.x * 0.5 + (float4(0.0,time_,0.0,0.0)).y;
  r0.z = frac(r0.x);
  r0.yw = float2(3.14159274,1) + -r0.xz;
  r0.w = r0.w + r0.w;
  r1.x = -(float4(0.0,time_,0.0,0.0)).y * (float4(0.0,0.0,linesFloatSpeed,0.0)).z;
  r1.x = frac(r1.x);
  r1.y = cmp((float4(screenLinesNum,0.0,0.0,0.0)).x == 0.000000);
  r1.y = r1.y ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,0.0,0.0,0.0)).x;
  r1.z = -v0.y * r1.y + r1.x;
  r1.x = r1.x / r1.y;
  r1.z = floor(r1.z);
  r1.z = -r1.z / r1.y;
  r1.x = r1.z + r1.x;
  r1.z = 6.28318548 * r1.x;
  r0.y = r1.z * r0.w + r0.y;
  r0.x = r1.z * r0.z + r0.x;
  r0.xy = cos(r0.xy);
  r0.xy = float2(1,1) + r0.xy;
  r0.xy = float2(0.5,0.5) * r0.xy;
  r0.x = max(0.5, r0.x);
  r0.x = r0.y * r0.x;
  r0.x = 15 * r0.x;
  r0.x = floor(r0.x);
  r0.y = 1 * r0.x;
  r2.xyz = float3(0.5,1.20000005,2.4000001) * (float4(0.0,time_,0.0,0.0)).yyy;
  r0.z = frac(r2.x);
  r0.z = 1 + -r0.z;
  r0.w = r0.z * r1.y;
  r0.w = frac(r0.w);
  r0.z = r0.z * r1.y + -r0.w;
  r0.w = r0.z / r0.y;
  r1.z = cmp(r0.w >= -r0.w);
  r0.w = frac(abs(r0.w));
  r0.w = r1.z ? r0.w : -r0.w;
  r0.w = r0.w * r0.y;
  r0.w = r0.w / r0.y;
  r0.y = r1.y / r0.y;
  r1.z = 1 + -r0.w;
  r0.w = -r0.w / r0.y;
  r1.z = r1.x * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.w;
  r0.x = -r0.x * 1 + r0.z;
  r0.w = 1 / r1.y;
  r0.xz = r0.ww * r0.xz;
  r0.x = cmp(r0.x < r1.x);
  r0.z = cmp(r1.x < r0.z);
  r0.x = r0.x ? r0.z : 0;
  r0.x = r0.x ? r0.y : r1.x;
  r0.y = 6.28318548 * r0.x;
  r0.z = cmp(r2.z >= -r2.z);
  r1.x = frac(abs(r2.z));
  r0.z = r0.z ? r1.x : -r1.x;
  r0.z = -r0.z * 0.5 + r2.y;
  r1.x = frac(r0.z);
  r1.z = 1 + -r1.x;
  r1.x = r0.y * r1.x + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.x = cos(r1.x);
  r1.x = 1 + r1.x;
  r1.x = 0.5 * r1.x;
  r1.x = max(0.5, r1.x);
  r1.z = r1.z + r1.z;
  r0.y = r0.y * r1.z + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.x;
  r0.y = 8 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * 0.449999988 + 0.5;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.x = r0.z * r1.y;
  r1.x = frac(r1.x);
  r0.z = r0.z * r1.y + -r1.x;
  r1.x = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.x = r1.x * r0.w;
  r1.x = cmp(r1.x < r0.x);
  r1.z = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r1.z = cmp(r0.x < r1.z);
  r1.x = r1.x ? r1.z : 0;
  r1.z = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.z ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.y / r0.y;
  r1.z = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.z = r0.x * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.z;
  r0.x = r1.x ? r0.y : r0.x;
  r0.y = 6.28318548 * r0.x;
  r1.xz = float2(1,13000) * (float4(0.0,time_,0.0,0.0)).yy;
  r0.z = cmp(r1.x >= -r1.x);
  r1.x = frac(abs(r1.x));
  r1.z = sin(r1.z);
  r0.z = r0.z ? r1.x : -r1.x;
  r0.z = -r0.z * 0.5 + r2.x;
  r1.x = frac(r0.z);
  r1.w = 1 + -r1.x;
  r1.x = r0.y * r1.x + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.x = cos(r1.x);
  r1.x = 1 + r1.x;
  r1.x = 0.5 * r1.x;
  r1.x = max(0.5, r1.x);
  r1.w = r1.w + r1.w;
  r0.y = r0.y * r1.w + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.x;
  r0.y = 11 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * -0.349999994 + 0.25;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.x = r0.z * r1.y;
  r1.x = frac(r1.x);
  r0.z = r0.z * r1.y + -r1.x;
  r1.x = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.x = r1.x * r0.w;
  r0.w = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r0.w = cmp(r0.x < r0.w);
  r1.x = cmp(r1.x < r0.x);
  r0.w = r0.w ? r1.x : 0;
  r1.x = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.x ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.y / r0.y;
  r1.x = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.x = r0.x * r0.y + r1.x;
  r1.x = floor(r1.x);
  r0.y = r1.x / r0.y;
  r0.y = r0.y + -r0.z;
  r0.y = r0.w ? r0.y : r0.x;
  r0.z = frac((float4(0.0,time_,0.0,0.0)).y);
  r0.w = cmp((float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).y == 0.000000);
  r1.x = cmp(r1.y < (float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).y);
  r0.w = (int)r0.w | (int)r1.x;
  r0.w = r0.w ? r1.y : (float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).y;
  r1.x = r0.y * r0.w + r0.z;
  r0.z = r0.z / r0.w;
  r1.x = floor(r1.x);
  r1.x = r1.x / r0.w;
  r0.z = r1.x + -r0.z;
  r1.x = cmp(r0.w != r1.y);
  r1.y = r0.y * r1.y;
  r1.y = 0.5 * r1.y;
  r0.w = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x * r0.w;
  r0.w = r0.w / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y;
  r2.y = r1.x ? r0.z : r0.y;
  r0.z = cmp(r1.y >= -r1.y);
  r1.x = frac(abs(r1.y));
  r0.z = r0.z ? r1.x : -r1.x;
  r0.z = cmp(r0.z < 0.5);
  r1.x = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r1.x = r1.x * r1.z;
  r1.x = r1.x * (float4(0.0,0.0,jitterHAmount,0.0)).z + v0.x;
  r0.x = r0.z ? r1.x : v0.x;
  r0.z = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x + -r0.w;
  r0.z = (float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).z * r0.z + r0.w;
  r0.w = r0.x * r0.z;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = floor(r0.w);
  r2.x = r0.x / r0.z;
  r0.xyzw = _TapeTex.Sample(sampler_TapeTex, r2.xy).xyzw;
  r0.x = dot(r1.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.x = r0.x + r0.z;
  r0.y = 0.274399996 * r1.y;
  r0.y = r1.x * 0.587000012 + -r0.y;
  r0.y = -r1.z * 0.522899985 + r0.y;
  r0.z = r0.x + r0.y;
  r0.yw = float2(0.272000015,0.647400022) * r0.yy;
  r0.xy = r0.xx * float2(0.95599997,0.620999992) + -r0.yw;
  r0.w = 0.32159999 * r1.y;
  r0.w = r1.x * 0.114 + -r0.w;
  r0.w = r1.z * 0.311399996 + r0.w;
  o0.x = r0.z + r0.w;
  o0.y = -r0.w * 1.10599995 + r0.x;
  o0.z = r0.w * 1.70459998 + r0.y;
  o0.w = 1;
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 18, SHA256 a2fd54433769bb09f2465fd9826a3272ced60e6e91c27ce4945ce6700fa17c71








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,time_,0.0,0.0)).y + (float4(0.0,time_,0.0,0.0)).y;
  r0.y = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.y ? r0.x : -r0.x;
  r0.x = -r0.x * 0.5 + (float4(0.0,time_,0.0,0.0)).y;
  r0.z = frac(r0.x);
  r0.yw = float2(3.14159274,1) + -r0.xz;
  r0.w = r0.w + r0.w;
  r1.x = cmp((float4(screenLinesNum,cutoffX,cutoffY,cutoffFadeX)).x == 0.000000);
  r1.x = r1.x ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,cutoffX,cutoffY,cutoffFadeX)).x;
  r1.y = -v0.y * r1.x;
  r1.y = floor(r1.y);
  r1.y = -r1.y / r1.x;
  r1.z = 6.28318548 * r1.y;
  r0.y = r1.z * r0.w + r0.y;
  r0.x = r1.z * r0.z + r0.x;
  r0.xy = cos(r0.xy);
  r0.xy = float2(1,1) + r0.xy;
  r0.xy = float2(0.5,0.5) * r0.xy;
  r0.x = max(0.5, r0.x);
  r0.x = r0.y * r0.x;
  r0.x = 15 * r0.x;
  r0.x = floor(r0.x);
  r0.y = 1 * r0.x;
  r2.xyz = float3(0.5,1.20000005,2.4000001) * (float4(0.0,time_,0.0,0.0)).yyy;
  r0.z = frac(r2.x);
  r0.z = 1 + -r0.z;
  r0.w = r0.z * r1.x;
  r0.w = frac(r0.w);
  r0.z = r0.z * r1.x + -r0.w;
  r0.w = r0.z / r0.y;
  r1.z = cmp(r0.w >= -r0.w);
  r0.w = frac(abs(r0.w));
  r0.w = r1.z ? r0.w : -r0.w;
  r0.w = r0.w * r0.y;
  r0.w = r0.w / r0.y;
  r0.y = r1.x / r0.y;
  r1.z = 1 + -r0.w;
  r0.w = -r0.w / r0.y;
  r1.z = r1.y * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.w;
  r0.x = -r0.x * 1 + r0.z;
  r0.w = 1 / r1.x;
  r0.xz = r0.ww * r0.xz;
  r0.x = cmp(r0.x < r1.y);
  r0.z = cmp(r1.y < r0.z);
  r0.x = r0.x ? r0.z : 0;
  r0.x = r0.x ? r0.y : r1.y;
  r0.y = 6.28318548 * r0.x;
  r0.z = cmp(r2.z >= -r2.z);
  r1.y = frac(abs(r2.z));
  r0.z = r0.z ? r1.y : -r1.y;
  r0.z = -r0.z * 0.5 + r2.y;
  r1.y = frac(r0.z);
  r1.z = 1 + -r1.y;
  r1.y = r0.y * r1.y + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.y = cos(r1.y);
  r1.y = 1 + r1.y;
  r1.y = 0.5 * r1.y;
  r1.y = max(0.5, r1.y);
  r1.z = r1.z + r1.z;
  r0.y = r0.y * r1.z + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.y;
  r0.y = 8 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * 0.449999988 + 0.5;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.y = r0.z * r1.x;
  r1.y = frac(r1.y);
  r0.z = r0.z * r1.x + -r1.y;
  r1.y = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.y = r1.y * r0.w;
  r1.y = cmp(r1.y < r0.x);
  r1.z = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r1.z = cmp(r0.x < r1.z);
  r1.y = r1.y ? r1.z : 0;
  r1.z = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.z ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.x / r0.y;
  r1.z = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.z = r0.x * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.z;
  r0.x = r1.y ? r0.y : r0.x;
  r0.y = 6.28318548 * r0.x;
  r1.yz = float2(1,13000) * (float4(0.0,time_,0.0,0.0)).yy;
  r0.z = cmp(r1.y >= -r1.y);
  r1.y = frac(abs(r1.y));
  r1.z = sin(r1.z);
  r0.z = r0.z ? r1.y : -r1.y;
  r0.z = -r0.z * 0.5 + r2.x;
  r1.y = frac(r0.z);
  r1.w = 1 + -r1.y;
  r1.y = r0.y * r1.y + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.y = cos(r1.y);
  r1.y = 1 + r1.y;
  r1.y = 0.5 * r1.y;
  r1.y = max(0.5, r1.y);
  r1.w = r1.w + r1.w;
  r0.y = r0.y * r1.w + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.y;
  r0.y = 11 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * -0.349999994 + 0.25;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.y = r0.z * r1.x;
  r1.y = frac(r1.y);
  r0.z = r0.z * r1.x + -r1.y;
  r1.y = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.y = r1.y * r0.w;
  r0.w = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r0.w = cmp(r0.x < r0.w);
  r1.y = cmp(r1.y < r0.x);
  r0.w = r0.w ? r1.y : 0;
  r1.y = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.y ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.x / r0.y;
  r1.y = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.y = r0.x * r0.y + r1.y;
  r1.y = floor(r1.y);
  r0.y = r1.y / r0.y;
  r0.y = r0.y + -r0.z;
  r0.y = r0.w ? r0.y : r0.x;
  r0.z = cmp((float4(cutoffFadeY,noiseLinesNum,noiseQuantizeX,0.0)).y == 0.000000);
  r0.w = cmp(r1.x < (float4(cutoffFadeY,noiseLinesNum,noiseQuantizeX,0.0)).y);
  r0.z = (int)r0.w | (int)r0.z;
  r0.z = r0.z ? r1.x : (float4(cutoffFadeY,noiseLinesNum,noiseQuantizeX,0.0)).y;
  r0.w = r0.y * r0.z;
  r0.w = floor(r0.w);
  r0.w = r0.w / r0.z;
  r1.y = cmp(r0.z != r1.x);
  r0.z = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x * r0.z;
  r0.z = r0.z / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y;
  r2.y = r1.y ? r0.w : r0.y;
  r0.w = r0.y * r1.x;
  r1.x = v0.y * r1.x;
  r1.x = 6.28318548 * r1.x;
  r1.x = cos(r1.x);
  r1.x = 1 + r1.x;
  r1.x = 0.5 * r1.x;
  r1.x = log2(r1.x);
  r1.x = (float4(0.0,0.0,0.0,scanLineWidth)).w * r1.x;
  r1.x = exp2(r1.x);
  r1.x = 1 + -r1.x;
  r0.w = 0.5 * r0.w;
  r1.y = cmp(r0.w >= -r0.w);
  r0.w = frac(abs(r0.w));
  r0.w = r1.y ? r0.w : -r0.w;
  r0.w = cmp(r0.w < 0.5);
  r3.xyz = float3(1,1,1) / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xyx;
  r1.y = r3.z * r1.z;
  r1.y = r1.y * (float4(0.0,0.0,jitterHAmount,0.0)).z + v0.x;
  r0.x = r0.w ? r1.y : v0.x;
  r0.w = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x + -r0.z;
  r0.z = (float4(cutoffFadeY,noiseLinesNum,noiseQuantizeX,0.0)).z * r0.w + r0.z;
  r0.w = r0.x * r0.z;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = floor(r0.w);
  r2.x = r0.x / r0.z;
  r0.xyzw = _TapeTex.Sample(sampler_TapeTex, r2.xy).xyzw;
  r0.x = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.x = r0.x + r0.z;
  r0.y = 0.274399996 * r4.y;
  r0.y = r4.x * 0.587000012 + -r0.y;
  r0.y = -r4.z * 0.522899985 + r0.y;
  r0.z = r0.x + r0.y;
  r0.yw = float2(0.272000015,0.647400022) * r0.yy;
  r0.xy = r0.xx * float2(0.95599997,0.620999992) + -r0.yw;
  r0.w = 0.32159999 * r4.y;
  r0.w = r4.x * 0.114 + -r0.w;
  r0.w = r4.z * 0.311399996 + r0.w;
  r2.x = r0.z + r0.w;
  r2.y = -r0.w * 1.10599995 + r0.x;
  r2.z = r0.w * 1.70459998 + r0.y;
  r0.xyz = r2.xyz * r1.xxx;
  r1.xy = cmp(v0.xy < float2(0.5,0.5));
  r1.zw = -r3.xy * (float4(screenLinesNum,cutoffX,cutoffY,cutoffFadeX)).yz + v0.xy;
  r2.xyz = (float4(screenLinesNum,cutoffX,cutoffY,cutoffFadeX)).yzw * r3.xyz;
  r0.w = r1.z / r2.z;
  r3.xz = -r3.xy * (float4(screenLinesNum,cutoffX,cutoffY,cutoffFadeX)).yz + float2(1,1);
  r4.xy = -v0.xy + r3.xz;
  r1.z = r4.x / r2.z;
  r0.w = r1.x ? r0.w : r1.z;
  r4.xzw = r0.xyz * r0.www;
  r0.w = r2.z + r2.x;
  r1.x = cmp(v0.x < r0.w);
  r0.w = 1 + -r0.w;
  r0.w = cmp(r0.w < v0.x);
  r2.zw = cmp(r2.xy < v0.xy);
  r1.x = r1.x ? r2.z : 0;
  r5.xy = cmp(v0.xy < r3.xz);
  r3.xz = cmp(v0.xy >= r3.xz);
  r0.w = r0.w ? r5.x : 0;
  r0.w = (int)r0.w | (int)r1.x;
  r0.xyz = r0.www ? r4.xzw : r0.xyz;
  r0.w = (float4(cutoffFadeY,noiseLinesNum,noiseQuantizeX,0.0)).x * r3.y;
  r1.x = r3.y * (float4(cutoffFadeY,noiseLinesNum,noiseQuantizeX,0.0)).x + r2.y;
  r2.xy = cmp(r2.xy >= v0.xy);
  r1.z = r4.y / r0.w;
  r0.w = r1.w / r0.w;
  r0.w = r1.y ? r0.w : r1.z;
  r1.yzw = r0.xyz * r0.www;
  r0.w = cmp(v0.y < r1.x);
  r1.x = 1 + -r1.x;
  r1.x = cmp(r1.x < v0.y);
  r1.x = r5.y ? r1.x : 0;
  r0.w = r0.w ? r2.w : 0;
  r0.w = (int)r1.x | (int)r0.w;
  r0.xyz = r0.www ? r1.yzw : r0.xyz;
  r0.w = (int)r3.x | (int)r2.x;
  r0.w = (int)r2.y | (int)r0.w;
  r0.w = (int)r3.z | (int)r0.w;
  o0.xyz = r0.www ? float3(0,0,0) : r0.xyz;
  o0.w = 1;
  return;
}
#elif defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 15, SHA256 76b61375ec7c97ee004edbb809b6f70ff75f0d2e6796b49bf44005f9db4378d9








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,time_,0.0,0.0)).y + (float4(0.0,time_,0.0,0.0)).y;
  r0.y = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.y ? r0.x : -r0.x;
  r0.x = -r0.x * 0.5 + (float4(0.0,time_,0.0,0.0)).y;
  r0.z = frac(r0.x);
  r0.yw = float2(3.14159274,1) + -r0.xz;
  r0.w = r0.w + r0.w;
  r1.x = cmp((float4(screenLinesNum,0.0,0.0,0.0)).x == 0.000000);
  r1.x = r1.x ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,0.0,0.0,0.0)).x;
  r1.y = -v0.y * r1.x;
  r1.y = floor(r1.y);
  r1.y = -r1.y / r1.x;
  r1.z = 6.28318548 * r1.y;
  r0.y = r1.z * r0.w + r0.y;
  r0.x = r1.z * r0.z + r0.x;
  r0.xy = cos(r0.xy);
  r0.xy = float2(1,1) + r0.xy;
  r0.xy = float2(0.5,0.5) * r0.xy;
  r0.x = max(0.5, r0.x);
  r0.x = r0.y * r0.x;
  r0.x = 15 * r0.x;
  r0.x = floor(r0.x);
  r0.y = 1 * r0.x;
  r2.xyz = float3(0.5,1.20000005,2.4000001) * (float4(0.0,time_,0.0,0.0)).yyy;
  r0.z = frac(r2.x);
  r0.z = 1 + -r0.z;
  r0.w = r0.z * r1.x;
  r0.w = frac(r0.w);
  r0.z = r0.z * r1.x + -r0.w;
  r0.w = r0.z / r0.y;
  r1.z = cmp(r0.w >= -r0.w);
  r0.w = frac(abs(r0.w));
  r0.w = r1.z ? r0.w : -r0.w;
  r0.w = r0.w * r0.y;
  r0.w = r0.w / r0.y;
  r0.y = r1.x / r0.y;
  r1.z = 1 + -r0.w;
  r0.w = -r0.w / r0.y;
  r1.z = r1.y * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.w;
  r0.x = -r0.x * 1 + r0.z;
  r0.w = 1 / r1.x;
  r0.xz = r0.ww * r0.xz;
  r0.x = cmp(r0.x < r1.y);
  r0.z = cmp(r1.y < r0.z);
  r0.x = r0.x ? r0.z : 0;
  r0.x = r0.x ? r0.y : r1.y;
  r0.y = 6.28318548 * r0.x;
  r0.z = cmp(r2.z >= -r2.z);
  r1.y = frac(abs(r2.z));
  r0.z = r0.z ? r1.y : -r1.y;
  r0.z = -r0.z * 0.5 + r2.y;
  r1.y = frac(r0.z);
  r1.z = 1 + -r1.y;
  r1.y = r0.y * r1.y + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.y = cos(r1.y);
  r1.y = 1 + r1.y;
  r1.y = 0.5 * r1.y;
  r1.y = max(0.5, r1.y);
  r1.z = r1.z + r1.z;
  r0.y = r0.y * r1.z + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.y;
  r0.y = 8 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * 0.449999988 + 0.5;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.y = r0.z * r1.x;
  r1.y = frac(r1.y);
  r0.z = r0.z * r1.x + -r1.y;
  r1.y = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.y = r1.y * r0.w;
  r1.y = cmp(r1.y < r0.x);
  r1.z = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r1.z = cmp(r0.x < r1.z);
  r1.y = r1.y ? r1.z : 0;
  r1.z = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.z ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.x / r0.y;
  r1.z = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.z = r0.x * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.z;
  r0.x = r1.y ? r0.y : r0.x;
  r0.y = 6.28318548 * r0.x;
  r1.yz = float2(1,13000) * (float4(0.0,time_,0.0,0.0)).yy;
  r0.z = cmp(r1.y >= -r1.y);
  r1.y = frac(abs(r1.y));
  r1.z = sin(r1.z);
  r0.z = r0.z ? r1.y : -r1.y;
  r0.z = -r0.z * 0.5 + r2.x;
  r1.y = frac(r0.z);
  r1.w = 1 + -r1.y;
  r1.y = r0.y * r1.y + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.y = cos(r1.y);
  r1.y = 1 + r1.y;
  r1.y = 0.5 * r1.y;
  r1.y = max(0.5, r1.y);
  r1.w = r1.w + r1.w;
  r0.y = r0.y * r1.w + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.y;
  r0.y = 11 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * -0.349999994 + 0.25;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.y = r0.z * r1.x;
  r1.y = frac(r1.y);
  r0.z = r0.z * r1.x + -r1.y;
  r1.y = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.y = r1.y * r0.w;
  r0.w = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r0.w = cmp(r0.x < r0.w);
  r1.y = cmp(r1.y < r0.x);
  r0.w = r0.w ? r1.y : 0;
  r1.y = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.y ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.x / r0.y;
  r1.y = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.y = r0.x * r0.y + r1.y;
  r1.y = floor(r1.y);
  r0.y = r1.y / r0.y;
  r0.y = r0.y + -r0.z;
  r0.y = r0.w ? r0.y : r0.x;
  r0.z = cmp((float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).y == 0.000000);
  r0.w = cmp(r1.x < (float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).y);
  r0.z = (int)r0.w | (int)r0.z;
  r0.z = r0.z ? r1.x : (float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).y;
  r0.w = r0.y * r0.z;
  r0.w = floor(r0.w);
  r0.w = r0.w / r0.z;
  r1.y = cmp(r0.z != r1.x);
  r1.x = r0.y * r1.x;
  r1.x = 0.5 * r1.x;
  r0.z = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x * r0.z;
  r0.z = r0.z / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y;
  r2.y = r1.y ? r0.w : r0.y;
  r0.w = cmp(r1.x >= -r1.x);
  r1.x = frac(abs(r1.x));
  r0.w = r0.w ? r1.x : -r1.x;
  r0.w = cmp(r0.w < 0.5);
  r1.x = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r1.x = r1.x * r1.z;
  r1.x = r1.x * (float4(0.0,0.0,jitterHAmount,0.0)).z + v0.x;
  r0.x = r0.w ? r1.x : v0.x;
  r0.w = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x + -r0.z;
  r0.z = (float4(0.0,noiseLinesNum,noiseQuantizeX,0.0)).z * r0.w + r0.z;
  r0.w = r0.x * r0.z;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = floor(r0.w);
  r2.x = r0.x / r0.z;
  r0.xyzw = _TapeTex.Sample(sampler_TapeTex, r2.xy).xyzw;
  r0.x = dot(r1.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.x = r0.x + r0.z;
  r0.y = 0.274399996 * r1.y;
  r0.y = r1.x * 0.587000012 + -r0.y;
  r0.y = -r1.z * 0.522899985 + r0.y;
  r0.z = r0.x + r0.y;
  r0.yw = float2(0.272000015,0.647400022) * r0.yy;
  r0.xy = r0.xx * float2(0.95599997,0.620999992) + -r0.yw;
  r0.w = 0.32159999 * r1.y;
  r0.w = r1.x * 0.114 + -r0.w;
  r0.w = r1.z * 0.311399996 + r0.w;
  o0.x = r0.z + r0.w;
  o0.y = -r0.w * 1.10599995 + r0.x;
  o0.z = r0.w * 1.70459998 + r0.y;
  o0.w = 1;
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_JITTER_H_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 14, SHA256 23a2ff37cc943b1642c46596dd1439a8aad7375852897b7fb3d64f73e7d49472




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD1,
  float2 v1 : TEXCOORD2,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(0.0,time_,0.0,0.0)).y + (float4(0.0,time_,0.0,0.0)).y;
  r0.y = cmp(r0.x >= -r0.x);
  r0.x = frac(abs(r0.x));
  r0.x = r0.y ? r0.x : -r0.x;
  r0.x = -r0.x * 0.5 + (float4(0.0,time_,0.0,0.0)).y;
  r0.z = frac(r0.x);
  r0.yw = float2(3.14159274,1) + -r0.xz;
  r0.w = r0.w + r0.w;
  r1.x = cmp((float4(screenLinesNum,0.0,0.0,0.0)).x == 0.000000);
  r1.x = r1.x ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,0.0,0.0,0.0)).x;
  r1.y = -v0.y * r1.x;
  r1.y = floor(r1.y);
  r1.y = -r1.y / r1.x;
  r1.z = 6.28318548 * r1.y;
  r0.y = r1.z * r0.w + r0.y;
  r0.x = r1.z * r0.z + r0.x;
  r0.xy = cos(r0.xy);
  r0.xy = float2(1,1) + r0.xy;
  r0.xy = float2(0.5,0.5) * r0.xy;
  r0.x = max(0.5, r0.x);
  r0.x = r0.y * r0.x;
  r0.x = 15 * r0.x;
  r0.x = floor(r0.x);
  r0.y = 1 * r0.x;
  r2.xyz = float3(0.5,1.20000005,2.4000001) * (float4(0.0,time_,0.0,0.0)).yyy;
  r0.z = frac(r2.x);
  r0.z = 1 + -r0.z;
  r0.w = r0.z * r1.x;
  r0.w = frac(r0.w);
  r0.z = r0.z * r1.x + -r0.w;
  r0.w = r0.z / r0.y;
  r1.z = cmp(r0.w >= -r0.w);
  r0.w = frac(abs(r0.w));
  r0.w = r1.z ? r0.w : -r0.w;
  r0.w = r0.w * r0.y;
  r0.w = r0.w / r0.y;
  r0.y = r1.x / r0.y;
  r1.z = 1 + -r0.w;
  r0.w = -r0.w / r0.y;
  r1.z = r1.y * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.w;
  r0.x = -r0.x * 1 + r0.z;
  r0.w = 1 / r1.x;
  r0.xz = r0.ww * r0.xz;
  r0.x = cmp(r0.x < r1.y);
  r0.z = cmp(r1.y < r0.z);
  r0.x = r0.x ? r0.z : 0;
  r0.x = r0.x ? r0.y : r1.y;
  r0.y = 6.28318548 * r0.x;
  r0.z = cmp(r2.z >= -r2.z);
  r1.y = frac(abs(r2.z));
  r0.z = r0.z ? r1.y : -r1.y;
  r0.z = -r0.z * 0.5 + r2.y;
  r1.y = frac(r0.z);
  r1.z = 1 + -r1.y;
  r1.y = r0.y * r1.y + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.y = cos(r1.y);
  r1.y = 1 + r1.y;
  r1.y = 0.5 * r1.y;
  r1.y = max(0.5, r1.y);
  r1.z = r1.z + r1.z;
  r0.y = r0.y * r1.z + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.y;
  r0.y = 8 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * 0.449999988 + 0.5;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.y = r0.z * r1.x;
  r1.y = frac(r1.y);
  r0.z = r0.z * r1.x + -r1.y;
  r1.y = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.y = r1.y * r0.w;
  r1.y = cmp(r1.y < r0.x);
  r1.z = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r1.z = cmp(r0.x < r1.z);
  r1.y = r1.y ? r1.z : 0;
  r1.z = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.z ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.x / r0.y;
  r1.z = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.z = r0.x * r0.y + r1.z;
  r1.z = floor(r1.z);
  r0.y = r1.z / r0.y;
  r0.y = r0.y + -r0.z;
  r0.x = r1.y ? r0.y : r0.x;
  r0.y = 6.28318548 * r0.x;
  r1.yz = float2(1,13000) * (float4(0.0,time_,0.0,0.0)).yy;
  r0.z = cmp(r1.y >= -r1.y);
  r1.y = frac(abs(r1.y));
  r1.z = sin(r1.z);
  r0.z = r0.z ? r1.y : -r1.y;
  r0.z = -r0.z * 0.5 + r2.x;
  r1.y = frac(r0.z);
  r1.w = 1 + -r1.y;
  r1.y = r0.y * r1.y + r0.z;
  r0.z = 3.14159274 + -r0.z;
  r1.y = cos(r1.y);
  r1.y = 1 + r1.y;
  r1.y = 0.5 * r1.y;
  r1.y = max(0.5, r1.y);
  r1.w = r1.w + r1.w;
  r0.y = r0.y * r1.w + r0.z;
  r0.y = cos(r0.y);
  r0.y = 1 + r0.y;
  r0.y = 0.5 * r0.y;
  r0.y = r0.y * r1.y;
  r0.y = 11 * r0.y;
  r0.y = floor(r0.y);
  r0.z = (float4(0.0,time_,0.0,0.0)).y * -0.349999994 + 0.25;
  r0.z = frac(r0.z);
  r0.z = 1 + -r0.z;
  r1.y = r0.z * r1.x;
  r1.y = frac(r1.y);
  r0.z = r0.z * r1.x + -r1.y;
  r1.y = -r0.y * 1 + r0.z;
  r0.y = 1 * r0.y;
  r1.y = r1.y * r0.w;
  r0.w = r0.w * r0.z;
  r0.z = r0.z / r0.y;
  r0.w = cmp(r0.x < r0.w);
  r1.y = cmp(r1.y < r0.x);
  r0.w = r0.w ? r1.y : 0;
  r1.y = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r1.y ? r0.z : -r0.z;
  r0.z = r0.z * r0.y;
  r0.z = r0.z / r0.y;
  r0.y = r1.x / r0.y;
  r1.y = 1 + -r0.z;
  r0.z = -r0.z / r0.y;
  r1.y = r0.x * r0.y + r1.y;
  r1.y = floor(r1.y);
  r0.y = r1.y / r0.y;
  r0.y = r0.y + -r0.z;
  r0.y = r0.w ? r0.y : r0.x;
  r0.z = r0.y * r1.x;
  r0.z = 0.5 * r0.z;
  r0.w = cmp(r0.z >= -r0.z);
  r0.z = frac(abs(r0.z));
  r0.z = r0.w ? r0.z : -r0.z;
  r0.z = cmp(r0.z < 0.5);
  r0.w = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r0.w = r0.w * r1.z;
  r0.w = r0.w * (float4(0.0,0.0,jitterHAmount,0.0)).z + v0.x;
  r0.x = r0.z ? r0.w : v0.x;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = 0.274399996 * r0.y;
  r0.w = r0.x * 0.587000012 + -r0.w;
  r0.w = -r0.z * 0.522899985 + r0.w;
  r1.x = dot(r0.xyz, float3(0.298900008,0.595899999,0.211500004));
  r1.y = r1.x + r0.w;
  r1.zw = float2(0.272000015,0.647400022) * r0.ww;
  r1.xz = r1.xx * float2(0.95599997,0.620999992) + -r1.zw;
  r0.y = 0.32159999 * r0.y;
  r0.x = r0.x * 0.114 + -r0.y;
  r0.x = r0.z * 0.311399996 + r0.x;
  o0.x = r1.y + r0.x;
  o0.y = -r0.x * 1.10599995 + r1.x;
  o0.z = r0.x * 1.70459998 + r1.z;
  o0.w = 1;
  return;
}
#elif !defined(VHS_FILMGRAIN_ON) && !defined(VHS_FISHEYE_ON) && !defined(VHS_JITTER_H_ON) && !defined(VHS_LINENOISE_ON) && !defined(VHS_LINESFLOAT_ON) && !defined(VHS_SCANLINES_ON) && !defined(VHS_STRETCH_ON) && !defined(VHS_TAPENOISE_ON) && !defined(VHS_YIQNOISE_ON)
// Original program 13, SHA256 bc8eea6f932c9a53dcbfb353668ad4ad9ceec17d6982f7b3f96537bd02b9c6ed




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

  r0.x = cmp((float4(screenLinesNum,0.0,0.0,0.0)).x == 0.000000);
  r0.x = r0.x ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,0.0,0.0,0.0)).x;
  r0.y = -v0.y * r0.x;
  r0.y = floor(r0.y);
  r0.y = -r0.y / r0.x;
  r0.x = v0.x;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = 0.274399996 * r0.y;
  r0.w = r0.x * 0.587000012 + -r0.w;
  r0.w = -r0.z * 0.522899985 + r0.w;
  r1.x = dot(r0.xyz, float3(0.298900008,0.595899999,0.211500004));
  r1.y = r1.x + r0.w;
  r1.zw = float2(0.272000015,0.647400022) * r0.ww;
  r1.xz = r1.xx * float2(0.95599997,0.620999992) + -r1.zw;
  r0.y = 0.32159999 * r0.y;
  r0.x = r0.x * 0.114 + -r0.y;
  r0.x = r0.z * 0.311399996 + r0.x;
  o0.x = r1.y + r0.x;
  o0.y = -r0.x * 1.10599995 + r1.x;
  o0.z = r0.x * 1.70459998 + r1.z;
  o0.w = 1;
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
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((float4(screenLinesNum,0.0,0.0,0.0)).x == 0.000000);
  r0.x = r0.x ? (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).y : (float4(screenLinesNum,0.0,0.0,0.0)).x;
  r0.y = -v0.y * r0.x;
  r0.y = floor(r0.y);
  r0.y = -r0.y / r0.x;
  r0.x = v0.x;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = 0.274399996 * r0.y;
  r0.w = r0.x * 0.587000012 + -r0.w;
  r0.w = -r0.z * 0.522899985 + r0.w;
  r1.x = dot(r0.xyz, float3(0.298900008,0.595899999,0.211500004));
  r1.y = r1.x + r0.w;
  r1.zw = float2(0.272000015,0.647400022) * r0.ww;
  r1.xz = r1.xx * float2(0.95599997,0.620999992) + -r1.zw;
  r0.y = 0.32159999 * r0.y;
  r0.x = r0.x * 0.114 + -r0.y;
  r0.x = r0.z * 0.311399996 + r0.x;
  o0.x = r1.y + r0.x;
  o0.y = -r0.x * 1.10599995 + r1.x;
  o0.z = r0.x * 1.70459998 + r1.z;
  o0.w = 1;
  return;
}
#endif
ENDHLSL
} } Fallback Off
}
