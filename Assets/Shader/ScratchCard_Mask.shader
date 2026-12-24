Shader "ScratchCard/Mask" {
	Properties {
		_MainTex ("Main", 2D) = "white" {}
		_MaskTex ("Mask", 2D) = "black" {}
		_Offset ("Offset", Vector) = (0,0,1,1)
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 0
Tags { "IgnoreProjector"="true" "PreviewType"="Plane" "Queue"="Transparent" "RenderType"="Transparent" }
Pass {
Name ""
Tags { "IgnoreProjector"="true" "PreviewType"="Plane" "Queue"="Transparent" "RenderType"="Transparent" }
Cull Back
ZWrite Off
ZTest Off
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset 0, 0
ZClip On
Stencil { Ref 0 ReadMask 255 WriteMask 255
CompFront Always PassFront Keep FailFront Keep ZFailFront Keep
CompBack Always PassBack Keep FailBack Keep ZFailBack Keep
}
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredVS
#pragma fragment RecoveredPS
float4 _MainTex_ST;
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float4 _Offset;

#if 1
// Original program 1 SHA256 dd1041e8aaff7b2efae9b4da1fcf8177ad18da2cf562c9b7f76942b80b5f8507
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : COLOR0,
  out float2 o2 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xyzw = v1.xyzw;
  o2.xy = v2.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : COLOR0,
  out float2 o2 : TEXCOORD0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o1.xyzw = v1.xyzw;
  o2.xy = v2.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  return;
}
#endif
#if 1
// Original program 3 SHA256 a9a0f06af129452936610c55c0f998c5c310e18d72bd0c0c979a42f4d8136614
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__MaskTex
#define RECOVERED_DECL__MaskTex
Texture2D<float4> _MaskTex;
#endif
#ifndef RECOVERED_DECL_sampler_MaskTex
#define RECOVERED_DECL_sampler_MaskTex
SamplerState sampler_MaskTex;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MaskTex.Sample(sampler_MaskTex, v2.xy).xyzw;
  r0.x = 1 + -r0.x;
  r0.yz = v2.xy * (float4(_Offset.x,_Offset.y,_Offset.z,_Offset.w)).zw + (float4(_Offset.x,_Offset.y,_Offset.z,_Offset.w)).xy;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.yz).xyzw;
  r0.y = v1.w * r1.w;
  o0.xyz = v1.xyz * r1.xyz;
  o0.w = r0.y * r0.x;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__MaskTex
#define RECOVERED_DECL__MaskTex
Texture2D<float4> _MaskTex;
#endif
#ifndef RECOVERED_DECL_sampler_MaskTex
#define RECOVERED_DECL_sampler_MaskTex
SamplerState sampler_MaskTex;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MaskTex.Sample(sampler_MaskTex, v2.xy).xyzw;
  r0.x = 1 + -r0.x;
  r0.yz = v2.xy * (float4(_Offset.x,_Offset.y,_Offset.z,_Offset.w)).zw + (float4(_Offset.x,_Offset.y,_Offset.z,_Offset.w)).xy;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.yz).xyzw;
  r0.y = v1.w * r1.w;
  o0.xyz = v1.xyz * r1.xyz;
  o0.w = r0.y * r0.x;
  return;
}
#endif
ENDHLSL
}
}
Fallback Off
}
