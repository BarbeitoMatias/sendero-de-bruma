Shader "EGA/Particles/FireSphere" {
    Properties {
		_MainTex ("Main Tex", 2D) = "white" {}
		_Color ("Color", Color) = (1,1,1,1)
		_Emission ("Emission", Float) = 2
		_StartFrequency ("Start Frequency", Float) = 4
		_Frequency ("Frequency", Float) = 10
		_Amplitude ("Amplitude", Float) = 1
		[Toggle] _Usedepth ("Use depth?", Float) = 0
		_Depthpower ("Depth power", Float) = 1
		[Toggle] _Useblack ("Use black", Float) = 0
		_Opacity ("Opacity", Float) = 1
		[HideInInspector] _tex3coord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader {
Tags { "IgnoreProjector"="true" "IsEmissive"="true" "PreviewType"="Plane" "Queue"="Transparent+0" "RenderType"="Transparent" }
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "IsEmissive"="true" "LightMode"="ForwardBase" "PreviewType"="Plane" "Queue"="Transparent+0" "RenderType"="Transparent" }
Cull Back
ZWrite Off
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGB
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
#pragma multi_compile __ DIRECTIONAL
#pragma multi_compile __ DIRLIGHTMAP_COMBINED
#pragma multi_compile __ FOG_EXP2
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ VERTEXLIGHT_ON
float4 _tex3coord_ST;
float4 _ProjectionParams;
float4x4 unity_MatrixVP;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 unity_LightmapST;
float4 unity_WorldTransformParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float _Useblack;
float _Emission;
float4 _Color;
float _StartFrequency;
float _Amplitude;
float _Frequency;
float _Usedepth;
float _Opacity;
float _Depthpower;
float4 _Time;
float4 _ZBufferParams;
float4 unity_FogColor;
float4 unity_FogParams;

#if defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 12 SHA256 aa530e96a390af6ab7586dada207bf17dbdbe1907961e8a476273eca6dbee653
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7,
  out float4 o8 : TEXCOORD8,
  out float3 o9 : TEXCOORD9)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  o6.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o6.zw = float2(0,0);
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r2.xyz = r1.zxy * r0.xyz;
  r2.xyz = r1.yzx * r0.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o7.y = r2.x;
  o7.z = r1.x;
  o7.x = r0.z;
  o8.x = r0.x;
  o9.x = r0.y;
  o8.z = r1.y;
  o9.z = r1.z;
  o8.y = r2.y;
  o9.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 7 SHA256 397e28229f31d1ff90b909ad9dd8364ce2090d0a21b9d3613059b58e4998356b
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7,
  out float4 o8 : TEXCOORD8,
  out float3 o9 : TEXCOORD9)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  o6.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o6.zw = float2(0,0);
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r2.xyz = r1.zxy * r0.xyz;
  r2.xyz = r1.yzx * r0.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o7.y = r2.x;
  o7.z = r1.x;
  o7.x = r0.z;
  o8.x = r0.x;
  o9.x = r0.y;
  o8.z = r1.y;
  o9.z = r1.z;
  o8.y = r2.y;
  o9.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 11 SHA256 aa530e96a390af6ab7586dada207bf17dbdbe1907961e8a476273eca6dbee653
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7,
  out float4 o8 : TEXCOORD8,
  out float3 o9 : TEXCOORD9)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  o6.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o6.zw = float2(0,0);
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r2.xyz = r1.zxy * r0.xyz;
  r2.xyz = r1.yzx * r0.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o7.y = r2.x;
  o7.z = r1.x;
  o7.x = r0.z;
  o8.x = r0.x;
  o9.x = r0.y;
  o8.z = r1.y;
  o9.z = r1.z;
  o8.y = r2.y;
  o9.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON)
// Original program 13 SHA256 f88e7ba7b910b537f839b5a5ffe9c956dbd06ccebd61d58d1d1862c3087a64b6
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r0.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  p1.x = r1.z;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o2.xyz = r2.xyz;
  o3.xyz = r0.xyz;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r3.w = 0.5 * r0.w;
  r3.xz = float2(0.5,0.5) * r1.xw;
  o4.zw = r1.zw;
  o4.xy = r3.xw + r3.zz;
  o5.xyzw = v7.xyzw;
  r0.w = r2.y * r2.y;
  r0.w = r2.x * r2.x + -r0.w;
  r1.xyzw = r2.xyzz * r2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  r2.w = 1;
  r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  r1.xyz = r3.xyz + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = log2(r1.xyz);
  r1.xyz = float3(0.416666657,0.416666657,0.416666657) * r1.xyz;
  r1.xyz = exp2(r1.xyz);
  r1.xyz = r1.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r4.xyzw = r3.xyzw * r2.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r5.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r5.xyzw * r2.xxxx + r4.xyzw;
  r2.xyzw = r0.xyzw * r2.zzzz + r4.xyzw;
  r3.xyzw = r5.xyzw * r5.xyzw + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r3.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r2.xyzw = r3.xyzw * r2.xyzw;
  r2.xyzw = max(float4(0,0,0,0), r2.xyzw);
  r0.xyzw = r2.xyzw * r0.xyzw;
  r2.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r2.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r2.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r2.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  o6.xyz = r1.xyz + r0.xyz;
  o7.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 6 SHA256 397e28229f31d1ff90b909ad9dd8364ce2090d0a21b9d3613059b58e4998356b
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7,
  out float4 o8 : TEXCOORD8,
  out float3 o9 : TEXCOORD9)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  o6.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o6.zw = float2(0,0);
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r2.xyz = r1.zxy * r0.xyz;
  r2.xyz = r1.yzx * r0.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o7.y = r2.x;
  o7.z = r1.x;
  o7.x = r0.z;
  o8.x = r0.x;
  o9.x = r0.y;
  o8.z = r1.y;
  o9.z = r1.z;
  o8.y = r2.y;
  o9.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON)
// Original program 8 SHA256 dc9c5722a69a8c03f6f29c095c3392b4a0e82c4386e60ae7abc085e3a6d31f39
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r0.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o2.xyz = r2.xyz;
  o3.xyz = r0.xyz;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r3.w = 0.5 * r0.w;
  r3.xz = float2(0.5,0.5) * r1.xw;
  o4.zw = r1.zw;
  o4.xy = r3.xw + r3.zz;
  o5.xyzw = v7.xyzw;
  r0.w = r2.y * r2.y;
  r0.w = r2.x * r2.x + -r0.w;
  r1.xyzw = r2.xyzz * r2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  r2.w = 1;
  r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  r1.xyz = r3.xyz + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = log2(r1.xyz);
  r1.xyz = float3(0.416666657,0.416666657,0.416666657) * r1.xyz;
  r1.xyz = exp2(r1.xyz);
  r1.xyz = r1.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r4.xyzw = r3.xyzw * r2.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r5.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r5.xyzw * r2.xxxx + r4.xyzw;
  r2.xyzw = r0.xyzw * r2.zzzz + r4.xyzw;
  r3.xyzw = r5.xyzw * r5.xyzw + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r3.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r2.xyzw = r3.xyzw * r2.xyzw;
  r2.xyzw = max(float4(0,0,0,0), r2.xyzw);
  r0.xyzw = r2.xyzw * r0.xyzw;
  r2.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r2.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r2.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r2.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  o6.xyz = r1.xyz + r0.xyz;
  o7.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 10 SHA256 15da4a5687b638cb03a631056d95a5044d48d03bfb904649813a5f0ec0cd1079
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r0.x = r1.y * r1.y;
  r0.x = r1.x * r1.x + -r0.x;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r0.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.xxx + r3.xyz;
  r1.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  r0.xyz = r2.xyz + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o6.xyz = max(float3(0,0,0), r0.xyz);
  o7.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 5 SHA256 20fa8097179189b257cab080ca4e8550b118184197b028ee184b03ded8a996c7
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r0.x = r1.y * r1.y;
  r0.x = r1.x * r1.x + -r0.x;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r0.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.xxx + r3.xyz;
  r1.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  r0.xyz = r2.xyz + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o6.xyz = max(float3(0,0,0), r0.xyz);
  o7.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 9 SHA256 38258393e6986b23bcec519480c568996c14ba4974cc3df3d486c4663cf330a7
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = v7.xyzw;
  o6.xyz = float3(0,0,0);
  o7.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON)
// Original program 4 SHA256 77b23b9ff35f91002105005bb0f0dc9bd63d336d56506f1f6494d94fe4f399b5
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = v7.xyzw;
  o6.xyz = float3(0,0,0);
  o7.xyzw = float4(0,0,0,0);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4,
  out float4 o7 : TEXCOORD7)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = v7.xyzw;
  o6.xyz = float3(0,0,0);
  o7.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH)
// Original program 23 SHA256 d02a99087b232da36f4f6caa6580bdb84f1436a259823e47c196447b39812c28
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  float4 v8 : TEXCOORD8,
  float3 v9 : TEXCOORD9,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  r0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH)
// Original program 19 SHA256 f675e334121fbdddd42d5d6fcef669255d02f7ecfc278747c42a089c3aad9415
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  float4 v8 : TEXCOORD8,
  float3 v9 : TEXCOORD9,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  o0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH)
// Original program 22 SHA256 d02a99087b232da36f4f6caa6580bdb84f1436a259823e47c196447b39812c28
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  float4 v8 : TEXCOORD8,
  float3 v9 : TEXCOORD9,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  r0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH)
// Original program 18 SHA256 f675e334121fbdddd42d5d6fcef669255d02f7ecfc278747c42a089c3aad9415
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  float4 v8 : TEXCOORD8,
  float3 v9 : TEXCOORD9,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  o0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH)
// Original program 21 SHA256 177c7226bf6b67e9cfa4a4759e9e861b7179db2983d2b6528c0922d02e4f43d6
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  r0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH)
// Original program 17 SHA256 5228dcab176e624da3d5a31acb3a3c4066e9da0689f58d40c6f38505f7ebe61a
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  o0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH)
// Original program 20 SHA256 177c7226bf6b67e9cfa4a4759e9e861b7179db2983d2b6528c0922d02e4f43d6
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  r0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH)
// Original program 16 SHA256 5228dcab176e624da3d5a31acb3a3c4066e9da0689f58d40c6f38505f7ebe61a
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  o0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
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
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.w = v5.w * r0.x;
  r0.w = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.w);
  r1.x = 9.99999996e-012 + v4.w;
  r1.xyz = v4.xyz / r1.xxx;
  r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r1.xy).xyzw;
  r1.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.z + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.x = 1 / r1.x;
  r1.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r2.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r1.y = 1 / r1.y;
  r1.x = r1.y + -r1.x;
  r1.x = r1.x / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r1.x = min(1, abs(r1.x));
  r1.x = r0.w * r1.x + -r0.w;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r1.x + r0.w;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * (float4(_Useblack,_Emission,0.0,0.0)).yyy;
  r1.xyz = v5.xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz + -r1.xyz;
  o0.xyz = (float4(_Useblack,_Emission,0.0,0.0)).xxx * r0.xyz + r1.xyz;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "IsEmissive"="true" "LightMode"="ForwardAdd" "PreviewType"="Plane" "Queue"="Transparent+0" "RenderType"="Transparent" }
Cull Back
ZWrite Off
ZTest LEqual
Blend SrcAlpha One
BlendOp Add, Add
ColorMask RGB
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
#pragma multi_compile __ DIRECTIONAL
#pragma multi_compile __ DIRECTIONAL_COOKIE
#pragma multi_compile __ FOG_EXP2
#pragma multi_compile __ POINT
#pragma multi_compile __ POINT_COOKIE
#pragma multi_compile __ SPOT
float4 _tex3coord_ST;
float4x4 unity_WorldToLight;
float4 _ProjectionParams;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 unity_MatrixVP;
float _StartFrequency;
float _Amplitude;
float _Frequency;
float _Usedepth;
float _Opacity;
float _Depthpower;
float4 _Time;
float4 _ZBufferParams;

#if !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 31 SHA256 bb1ecad82439efb8ffbbcc6fc5a7105e0ca1b609113f111a6dfc2be0e0a87a05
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float3 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  p1.x = r1.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o6.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 32 SHA256 309f7d7cfb307051506bc253b47b50c4c3c53701f8f03a09b33eb6390f3fa0cd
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = v7.xyzw;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 33 SHA256 65c4f80c6da5fdf3defebdb466a3a550fc062ea1a3998859c38d96546ab58f1e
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  p1.x = r1.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o6.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 34 SHA256 bb1ecad82439efb8ffbbcc6fc5a7105e0ca1b609113f111a6dfc2be0e0a87a05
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
  out float3 o1 : TEXCOORD0,
  out float p1 : TEXCOORD5,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float3 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  p1.x = r1.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o6.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 35 SHA256 3a4974cda1689450c167ac2e9fe863e47a608179acca37284a4536dbba974921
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float2 o6 : TEXCOORD4,
  out float p6 : TEXCOORD5)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.xy = r2.xw + r2.zz;
  o4.zw = r1.zw;
  p6.x = r1.z;
  o5.xyzw = v7.xyzw;
  r1.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r0.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r0.xx + r1.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r0.zz + r0.xy;
  o6.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r0.ww + r0.xy;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 26 SHA256 19cba87daeac52029d4def56d84b750c1031d52bfb6fe2b9dfbc5d2ea75ef135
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float3 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o6.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 27 SHA256 2f7993b576f3cb3f58f6e992543d609f5ed06aaf2d13a64628424dd9419f892c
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = v7.xyzw;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 28 SHA256 c536c141d221d3ef3eb6fcfc7984a95f845154d55065e7457ce4d20e5c4bf0cf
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float4 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o6.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 29 SHA256 19cba87daeac52029d4def56d84b750c1031d52bfb6fe2b9dfbc5d2ea75ef135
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float3 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o6.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 30 SHA256 801988e1726498813f825fe6f2ef72ca5d372e7d12a40518ce13d85d72ff114a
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float2 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r0.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r0.xx + r1.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r0.zz + r0.xy;
  o6.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r0.ww + r0.xy;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : COLOR0,
  out float3 o6 : TEXCOORD4)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r2.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o0.xyzw = r1.xyzw;
  o1.xy = v3.xy * (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).xy + (float4(_tex3coord_ST.x,_tex3coord_ST.y,_tex3coord_ST.z,_tex3coord_ST.w)).zw;
  o1.z = v3.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o2.xyz = r2.xyz * r2.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r2.xzw = float3(0.5,0.5,0.5) * r1.xwy;
  o4.zw = r1.zw;
  o4.xy = r2.xw + r2.zz;
  o5.xyzw = v7.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o6.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  return;
}
#endif
#if !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 43 SHA256 145cbe045a9357c86c6dcbbe47d3eb274dfa36d3751c9163138315ca3d1684dc
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float3 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 44 SHA256 55a39750275e51f1ababc7c83c99ae3752f95e0b394c92d8dd22a7170890439c
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 45 SHA256 87a186bd9ad9dc6103136bad2c64a738812ba43c8b7a672b8d99c35ddd9054b9
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 46 SHA256 145cbe045a9357c86c6dcbbe47d3eb274dfa36d3751c9163138315ca3d1684dc
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float3 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 47 SHA256 a78bbbbb20a3c98e6c7f8c195feec63295afff34ddb486c084478420e61bb1c5
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float2 v6 : TEXCOORD4,
  float w6 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 38 SHA256 308c6c8c4e2814798ae42d6597229a3dc57e607479a64ed9a5e393ec07cef306
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float3 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 39 SHA256 8ec16635a7850c20972cf936e2432f75c175e67bce3816af42df5cfc4be7c971
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 40 SHA256 d2a7af073fc54e927f9dafc98b4954db1261b27bf7dcd6850be24469cc815096
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 41 SHA256 308c6c8c4e2814798ae42d6597229a3dc57e607479a64ed9a5e393ec07cef306
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float3 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 42 SHA256 79dab4188ad2ceb0e735ba9da92a0cf8faf1b6dc709906f20d7d1ff16c3007b0
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float2 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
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
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float3 v6 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * float2(0.200000003,0) + v1.xy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).xx * r0.xy;
  r0.zw = floor(r0.xy);
  r0.z = r0.w * 57 + r0.z;
  r1.xyz = float3(1,57,58) + r0.zzz;
  r0.z = sin(r0.z);
  r0.z = 473.5 * r0.z;
  r0.xyz = frac(r0.xyz);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r1.zw = r0.xy * r0.xy;
  r0.xy = -r0.xy * float2(2,2) + float2(3,3);
  r0.xy = r1.zw * r0.xy;
  r0.w = r0.x * r0.w + r1.y;
  r1.x = r1.x + -r0.z;
  r0.x = r0.x * r1.x + r0.z;
  r0.z = r0.w + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.y = 0.5 * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.xy = v1.xy * r0.xx + r0.yy;
  r0.xy = v1.zz + r0.xy;
  r0.xy = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).zz * r0.xy;
  r0.zw = frac(r0.xy);
  r0.xy = floor(r0.xy);
  r0.x = r0.y * 57 + r0.x;
  r1.xy = r0.zw * r0.zw;
  r0.yz = -r0.zw * float2(2,2) + float2(3,3);
  r0.yz = r1.xy * r0.yz;
  r1.xyz = float3(1,57,58) + r0.xxx;
  r0.x = sin(r0.x);
  r0.x = 473.5 * r0.x;
  r0.x = frac(r0.x);
  r1.xyz = sin(r1.xyz);
  r1.xyz = float3(473.5,473.5,473.5) * r1.xyz;
  r1.xyz = frac(r1.xyz);
  r0.w = r1.z + -r1.y;
  r0.w = r0.y * r0.w + r1.y;
  r1.x = r1.x + -r0.x;
  r0.x = r0.y * r1.x + r0.x;
  r0.y = r0.w + -r0.x;
  r0.x = r0.z * r0.y + r0.x;
  r0.x = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).y * r0.x;
  r0.xy = r0.xx * float2(0.200000003,0.200000003) + v1.xy;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.x = v5.w * r0.x;
  r0.x = saturate((float4(_Opacity,0.0,0.0,0.0)).x * r0.x);
  r0.y = 9.99999996e-012 + v4.w;
  r0.yzw = v4.xyz / r0.yyy;
  r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.yz).xyzw;
  r0.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r0.w + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.y = 1 / r0.y;
  r0.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r1.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r0.z = 1 / r0.z;
  r0.y = r0.z + -r0.y;
  r0.y = r0.y / (float4(_Depthpower,0.0,0.0,0.0)).x;
  r0.y = min(1, abs(r0.y));
  r0.y = r0.x * r0.y + -r0.x;
  o0.w = (float4(_StartFrequency,_Amplitude,_Frequency,_Usedepth)).w * r0.y + r0.x;
  o0.xyz = float3(0,0,0);
  return;
}
#endif
ENDHLSL
}
}
Fallback Off
}
