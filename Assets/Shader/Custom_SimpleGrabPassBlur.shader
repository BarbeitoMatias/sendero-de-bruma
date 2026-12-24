Shader "Custom/SimpleGrabPassBlur" {
	Properties {
		_Color ("Main Color", Color) = (1,1,1,1)
		_BumpAmt ("Distortion", Range(0, 128)) = 10
		_MainTex ("Tint Color (RGB)", 2D) = "white" {}
		_BumpMap ("Normalmap", 2D) = "bump" {}
		_Size ("Size", Range(0, 20)) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 0
Tags { "IgnoreProjector"="true" "Queue"="Transparent" "RenderType"="Opaque" }
GrabPass { "" Tags { "LightMode"="ALWAYS" }
}
Pass {
Name ""
Tags { "IgnoreProjector"="true" "LightMode"="ALWAYS" "Queue"="Transparent" "RenderType"="Opaque" }
Cull Back
ZWrite On
ZTest LEqual
Blend One Zero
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
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float4 _GrabTexture_TexelSize;
float _Size;

#if 1
// Original program 1 SHA256 07fa2eea39b848620f3cf7ecaf0b209dc2482753f2621e59469ae235ef5763dc
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Position0,
  out float4 o1 : TEXCOORD0)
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
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  r0.xy = r0.xy * float2(1,-1) + r0.ww;
  o1.zw = r0.zw;
  o1.xy = float2(0.5,0.5) * r0.xy;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Position0,
  out float4 o1 : TEXCOORD0)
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
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  r0.xy = r0.xy * float2(1,-1) + r0.ww;
  o1.zw = r0.zw;
  o1.xy = float2(0.5,0.5) * r0.xy;
  return;
}
#endif
#if 1
// Original program 3 SHA256 72252c84639dfec75d7836b3cf632cd9403f9ba599bea585d8cca86dfb2aff50
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.yw = v1.yy;
  r1.x = (float4(_Size,0.0,0.0,0.0)).x * (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).x;
  r2.xyzw = r1.xxxx * float4(3,-4,-3,-2) + v1.xxxx;
  r0.xz = r2.yz;
  r0.xyzw = r0.xyzw / v1.wwww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.zw).xyzw;
  r0.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.xy).xyzw;
  r3.xyzw = float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) * r3.xyzw;
  r0.xyzw = r0.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r3.xyzw;
  r3.x = r2.w;
  r3.yw = v1.yy;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r3.z = -(float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).x * (float4(_Size,0.0,0.0,0.0)).x + v1.x;
  r1.yz = r3.zw / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r1.yz = v1.xy / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.180000007,0.180000007,0.180000007,0.180000007) + r0.xyzw;
  r3.x = (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).x * (float4(_Size,0.0,0.0,0.0)).x + v1.x;
  r3.yw = v1.yy;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r3.z = r1.x * 2 + v1.x;
  r2.z = r1.x * 4 + v1.x;
  r1.xy = r3.zw / v1.ww;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r2.yw = v1.yy;
  r1.xyzw = r2.xyzw / v1.wwww;
  r2.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.zw).xyzw;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) + r0.xyzw;
  o0.xyzw = r2.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r0.xyzw;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.yw = v1.yy;
  r1.x = (float4(_Size,0.0,0.0,0.0)).x * (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).x;
  r2.xyzw = r1.xxxx * float4(3,-4,-3,-2) + v1.xxxx;
  r0.xz = r2.yz;
  r0.xyzw = r0.xyzw / v1.wwww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.zw).xyzw;
  r0.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.xy).xyzw;
  r3.xyzw = float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) * r3.xyzw;
  r0.xyzw = r0.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r3.xyzw;
  r3.x = r2.w;
  r3.yw = v1.yy;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r3.z = -(float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).x * (float4(_Size,0.0,0.0,0.0)).x + v1.x;
  r1.yz = r3.zw / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r1.yz = v1.xy / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.180000007,0.180000007,0.180000007,0.180000007) + r0.xyzw;
  r3.x = (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).x * (float4(_Size,0.0,0.0,0.0)).x + v1.x;
  r3.yw = v1.yy;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r3.z = r1.x * 2 + v1.x;
  r2.z = r1.x * 4 + v1.x;
  r1.xy = r3.zw / v1.ww;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r2.yw = v1.yy;
  r1.xyzw = r2.xyzw / v1.wwww;
  r2.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.zw).xyzw;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) + r0.xyzw;
  o0.xyzw = r2.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r0.xyzw;
  return;
}
#endif
ENDHLSL
}
GrabPass { "" Tags { "LightMode"="ALWAYS" }
}
Pass {
Name ""
Tags { "IgnoreProjector"="true" "LightMode"="ALWAYS" "Queue"="Transparent" "RenderType"="Opaque" }
Cull Back
ZWrite On
ZTest LEqual
Blend One Zero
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
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float4 _GrabTexture_TexelSize;
float _Size;

#if 1
// Original program 1 SHA256 07fa2eea39b848620f3cf7ecaf0b209dc2482753f2621e59469ae235ef5763dc
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Position0,
  out float4 o1 : TEXCOORD0)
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
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  r0.xy = r0.xy * float2(1,-1) + r0.ww;
  o1.zw = r0.zw;
  o1.xy = float2(0.5,0.5) * r0.xy;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Position0,
  out float4 o1 : TEXCOORD0)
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
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  r0.xy = r0.xy * float2(1,-1) + r0.ww;
  o1.zw = r0.zw;
  o1.xy = float2(0.5,0.5) * r0.xy;
  return;
}
#endif
#if 1
// Original program 4 SHA256 ae07a31146878acfe45e78c8e60addf1463313f42730ba3bdea953b50ae57225
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xz = v1.xx;
  r1.x = (float4(_Size,0.0,0.0,0.0)).x * (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).y;
  r2.xyzw = r1.xxxx * float4(-4,3,-3,-2) + v1.yyyy;
  r0.yw = r2.xz;
  r0.xyzw = r0.xyzw / v1.wwww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.zw).xyzw;
  r0.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.xy).xyzw;
  r3.xyzw = float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) * r3.xyzw;
  r0.xyzw = r0.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r3.xyzw;
  r3.y = r2.w;
  r3.xz = v1.xx;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r3.w = -(float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).y * (float4(_Size,0.0,0.0,0.0)).x + v1.y;
  r1.yz = r3.zw / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r1.yz = v1.xy / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.180000007,0.180000007,0.180000007,0.180000007) + r0.xyzw;
  r3.y = (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).y * (float4(_Size,0.0,0.0,0.0)).x + v1.y;
  r3.xz = v1.xx;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r3.w = r1.x * 2 + v1.y;
  r2.w = r1.x * 4 + v1.y;
  r1.xy = r3.zw / v1.ww;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r2.xz = v1.xx;
  r1.xyzw = r2.xyzw / v1.wwww;
  r2.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.zw).xyzw;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) + r0.xyzw;
  o0.xyzw = r2.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r0.xyzw;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xz = v1.xx;
  r1.x = (float4(_Size,0.0,0.0,0.0)).x * (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).y;
  r2.xyzw = r1.xxxx * float4(-4,3,-3,-2) + v1.yyyy;
  r0.yw = r2.xz;
  r0.xyzw = r0.xyzw / v1.wwww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.zw).xyzw;
  r0.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.xy).xyzw;
  r3.xyzw = float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) * r3.xyzw;
  r0.xyzw = r0.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r3.xyzw;
  r3.y = r2.w;
  r3.xz = v1.xx;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r3.w = -(float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).y * (float4(_Size,0.0,0.0,0.0)).x + v1.y;
  r1.yz = r3.zw / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r1.yz = v1.xy / v1.ww;
  r3.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r3.xyzw * float4(0.180000007,0.180000007,0.180000007,0.180000007) + r0.xyzw;
  r3.y = (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).y * (float4(_Size,0.0,0.0,0.0)).x + v1.y;
  r3.xz = v1.xx;
  r1.yz = r3.xy / v1.ww;
  r4.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.yz).xyzw;
  r0.xyzw = r4.xyzw * float4(0.150000006,0.150000006,0.150000006,0.150000006) + r0.xyzw;
  r3.w = r1.x * 2 + v1.y;
  r2.w = r1.x * 4 + v1.y;
  r1.xy = r3.zw / v1.ww;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.119999997,0.119999997,0.119999997,0.119999997) + r0.xyzw;
  r2.xz = v1.xx;
  r1.xyzw = r2.xyzw / v1.wwww;
  r2.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.zw).xyzw;
  r1.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r1.xy).xyzw;
  r0.xyzw = r1.xyzw * float4(0.0900000036,0.0900000036,0.0900000036,0.0900000036) + r0.xyzw;
  o0.xyzw = r2.xyzw * float4(0.0500000007,0.0500000007,0.0500000007,0.0500000007) + r0.xyzw;
  return;
}
#endif
ENDHLSL
}
GrabPass { "" Tags { "LightMode"="ALWAYS" }
}
Pass {
Name ""
Tags { "IgnoreProjector"="true" "LightMode"="ALWAYS" "Queue"="Transparent" "RenderType"="Opaque" }
Cull Back
ZWrite On
ZTest LEqual
Blend One Zero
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
float4 _BumpMap_ST;
float4 _MainTex_ST;
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float _BumpAmt;
float4 _Color;
float4 _GrabTexture_TexelSize;

#if 1
// Original program 6 SHA256 8abba4d78d32c27743123123262c38e4026e2c665b2656cb072c96889ac598d5
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Position0,
  out float4 o1 : TEXCOORD0,
  out float2 o2 : TEXCOORD1,
  out float2 p2 : TEXCOORD2)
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
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  r0.xy = r0.xy * float2(1,-1) + r0.ww;
  o1.zw = r0.zw;
  o1.xy = float2(0.5,0.5) * r0.xy;
  o2.xy = v1.xy * (float4(_BumpMap_ST.x,_BumpMap_ST.y,_BumpMap_ST.z,_BumpMap_ST.w)).xy + (float4(_BumpMap_ST.x,_BumpMap_ST.y,_BumpMap_ST.z,_BumpMap_ST.w)).zw;
  p2.xy = v1.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float2 v1 : TEXCOORD0,
  out float4 o0 : SV_Position0,
  out float4 o1 : TEXCOORD0,
  out float2 o2 : TEXCOORD1,
  out float2 p2 : TEXCOORD2)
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
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o0.xyzw = r0.xyzw;
  r0.xy = r0.xy * float2(1,-1) + r0.ww;
  o1.zw = r0.zw;
  o1.xy = float2(0.5,0.5) * r0.xy;
  o2.xy = v1.xy * (float4(_BumpMap_ST.x,_BumpMap_ST.y,_BumpMap_ST.z,_BumpMap_ST.w)).xy + (float4(_BumpMap_ST.x,_BumpMap_ST.y,_BumpMap_ST.z,_BumpMap_ST.w)).zw;
  p2.xy = v1.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  return;
}
#endif
#if 1
// Original program 8 SHA256 6f887c790cf1d05a096bd88cd13f95fe9a9001034ee263cd8c888de6e387304b
#ifndef RECOVERED_DECL__BumpMap
#define RECOVERED_DECL__BumpMap
Texture2D<float4> _BumpMap;
#endif
#ifndef RECOVERED_DECL_sampler_BumpMap
#define RECOVERED_DECL_sampler_BumpMap
SamplerState sampler_BumpMap;
#endif
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  float2 v2 : TEXCOORD1,
  float2 w2 : TEXCOORD2,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
  r0.x = r0.x * r0.w;
  r0.xy = r0.xy * float2(2,2) + float2(-1,-1);
  r0.xy = (float4(_BumpAmt,0.0,0.0,0.0)).xx * r0.xy;
  r0.xy = (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).xy * r0.xy;
  r0.xy = r0.xy * v1.zz + v1.xy;
  r0.xy = r0.xy / v1.ww;
  r0.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.xy).xyzw;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, w2.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  o0.xyzw = r1.xyzw * r0.xyzw;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_DECL__BumpMap
#define RECOVERED_DECL__BumpMap
Texture2D<float4> _BumpMap;
#endif
#ifndef RECOVERED_DECL_sampler_BumpMap
#define RECOVERED_DECL_sampler_BumpMap
SamplerState sampler_BumpMap;
#endif
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_Position0,
  float4 v1 : TEXCOORD0,
  float2 v2 : TEXCOORD1,
  float2 w2 : TEXCOORD2,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
  r0.x = r0.x * r0.w;
  r0.xy = r0.xy * float2(2,2) + float2(-1,-1);
  r0.xy = (float4(_BumpAmt,0.0,0.0,0.0)).xx * r0.xy;
  r0.xy = (float4(_GrabTexture_TexelSize.x,_GrabTexture_TexelSize.y,_GrabTexture_TexelSize.z,_GrabTexture_TexelSize.w)).xy * r0.xy;
  r0.xy = r0.xy * v1.zz + v1.xy;
  r0.xy = r0.xy / v1.ww;
  r0.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r0.xy).xyzw;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, w2.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  o0.xyzw = r1.xyzw * r0.xyzw;
  return;
}
#endif
ENDHLSL
}
}
Fallback Off
}
