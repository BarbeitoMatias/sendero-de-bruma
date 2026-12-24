Shader "Transparent/Cutout/CullOffAlpha" {
	Properties {
		_Color ("Main Color", Color) = (1,1,1,1)
		_MainTex ("Base (RGB) Trans (A)", 2D) = "white" {}
		_Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 200
Tags { "IgnoreProjector"="true" "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardBase" "Queue"="AlphaTest" "RenderType"="TransparentCutout" "ShadowSupport"="true" }
Cull Off
ZWrite On
ZTest LEqual
Blend One Zero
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
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ VERTEXLIGHT_ON


#if defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 30 SHA256 6edd21739594d99b8df87462b5aa92a04b3f618119daf98de10531a3769381e2
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o5.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.z = dot(r1.xyz, r1.xyz);
  r0.z = rsqrt(r0.z);
  r1.xyz = r1.xyz * r0.zzz;
  o2.xyz = r1.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o5.xy = r0.xw + r0.zz;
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
  o6.y = r2.x;
  o6.z = r1.x;
  o6.x = r0.z;
  o7.x = r0.x;
  o8.x = r0.y;
  o7.z = r1.y;
  o8.z = r1.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 18 SHA256 560aee671b01596eeca047f0d5f3559a966fb2e4dc50462d0209b7d79b43de52
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o5.zw = r0.zw;
  o5.xy = r2.xw + r2.zz;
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
  o6.y = r2.x;
  o6.z = r1.x;
  o6.x = r0.z;
  o7.x = r0.x;
  o8.x = r0.y;
  o7.z = r1.y;
  o8.z = r1.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 26 SHA256 3968811cf33c8dc0397bc713c9d5b4f167527fe224dd8aca52b5dbcab44f2f2d
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  o5.xyzw = float4(0,0,0,0);
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.zxy;
  r2.xyz = r0.yzx * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o6.y = r2.x;
  o6.z = r0.x;
  o6.x = r1.z;
  o7.x = r1.x;
  o8.x = r1.y;
  o7.z = r0.y;
  o8.z = r0.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 29 SHA256 6edd21739594d99b8df87462b5aa92a04b3f618119daf98de10531a3769381e2
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o5.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.z = dot(r1.xyz, r1.xyz);
  r0.z = rsqrt(r0.z);
  r1.xyz = r1.xyz * r0.zzz;
  o2.xyz = r1.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o5.xy = r0.xw + r0.zz;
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
  o6.y = r2.x;
  o6.z = r1.x;
  o6.x = r0.z;
  o7.x = r0.x;
  o8.x = r0.y;
  o7.z = r1.y;
  o8.z = r1.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 34 SHA256 f834776f863b9e3088a4a815e3299eb415abfa67274df34f8a71d9e6ff5cfa05
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6)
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
  o5.zw = r1.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o2.xyz = r2.xyz;
  o3.xyz = r0.xyz;
  r3.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r4.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r5.xyzw = r4.xyzw * r2.yyyy;
  r4.xyzw = r4.xyzw * r4.xyzw;
  r4.xyzw = r3.xyzw * r3.xyzw + r4.xyzw;
  r3.xyzw = r3.xyzw * r2.xxxx + r5.xyzw;
  r3.xyzw = r0.xyzw * r2.zzzz + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r4.xyzw;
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
  r0.w = r2.y * r2.y;
  r0.w = r2.x * r2.x + -r0.w;
  r2.xyzw = r2.xyzz * r2.yzzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r4.xyz;
  o4.xyz = r0.xyz * r3.xyz + r2.xyz;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r1.xz = float2(0.5,0.5) * r1.xw;
  r1.w = 0.5 * r0.x;
  o5.xy = r1.xw + r1.zz;
  o6.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 14 SHA256 2c0af34b13b4188ef43883bab0b7381db8a2708b4af82c6d90dca9b3af367166
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  o5.xyzw = float4(0,0,0,0);
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.zxy;
  r2.xyz = r0.yzx * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o6.y = r2.x;
  o6.z = r0.x;
  o6.x = r1.z;
  o7.x = r1.x;
  o8.x = r1.y;
  o7.z = r0.y;
  o8.z = r0.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 17 SHA256 560aee671b01596eeca047f0d5f3559a966fb2e4dc50462d0209b7d79b43de52
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o5.zw = r0.zw;
  o5.xy = r2.xw + r2.zz;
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
  o6.y = r2.x;
  o6.z = r1.x;
  o6.x = r0.z;
  o7.x = r0.x;
  o8.x = r0.y;
  o7.z = r1.y;
  o8.z = r1.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 22 SHA256 54554e8fbf738386633fa515c3d7d327448c194d4c7d01b666e8f8b86f1f087c
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o2.xyz = r2.xyz;
  o3.xyz = r0.xyz;
  r3.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r4.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r5.xyzw = r4.xyzw * r2.yyyy;
  r4.xyzw = r4.xyzw * r4.xyzw;
  r4.xyzw = r3.xyzw * r3.xyzw + r4.xyzw;
  r3.xyzw = r3.xyzw * r2.xxxx + r5.xyzw;
  r3.xyzw = r0.xyzw * r2.zzzz + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r4.xyzw;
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
  r0.w = r2.y * r2.y;
  r0.w = r2.x * r2.x + -r0.w;
  r2.xyzw = r2.xyzz * r2.yzzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r4.xyz;
  o4.xyz = r0.xyz * r3.xyz + r2.xyz;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r0.w = 0.5 * r0.x;
  r0.xz = float2(0.5,0.5) * r1.xw;
  o5.zw = r1.zw;
  o5.xy = r0.xw + r0.zz;
  o6.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 25 SHA256 3968811cf33c8dc0397bc713c9d5b4f167527fe224dd8aca52b5dbcab44f2f2d
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  o5.xyzw = float4(0,0,0,0);
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.zxy;
  r2.xyz = r0.yzx * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o6.y = r2.x;
  o6.z = r0.x;
  o6.x = r1.z;
  o7.x = r1.x;
  o8.x = r1.y;
  o7.z = r0.y;
  o8.z = r0.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 28 SHA256 5d5b0a60d93f24be1340892cdf9c1f91432313132e614832d383d92b33bd786e
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6)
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
  o5.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.z = dot(r1.xyz, r1.xyz);
  r0.z = rsqrt(r0.z);
  r1.xyz = r1.xyz * r0.zzz;
  o2.xyz = r1.xyz;
  r0.z = r1.y * r1.y;
  r0.z = r1.x * r1.x + -r0.z;
  r1.xyzw = r1.xyzz * r1.yzzx;
  r2.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r2.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r2.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  o4.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.zzz + r2.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o5.xy = r0.xw + r0.zz;
  o6.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 32 SHA256 72d8c0a4bd6bfe90bde6623b4f458c221f750f40d33d9f33510a861c4d790d2d
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5)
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
  r0.w = r1.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  p1.x = exp2(r0.w);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  o2.xyz = r1.xyz;
  o3.xyz = r0.xyz;
  r0.w = r1.y * r1.y;
  r0.w = r1.x * r1.x + -r0.w;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  r1.w = 1;
  r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  r2.xyz = r3.xyz + r2.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r4.xyzw = r3.xyzw * r1.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r5.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r5.xyzw * r1.xxxx + r4.xyzw;
  r1.xyzw = r0.xyzw * r1.zzzz + r4.xyzw;
  r3.xyzw = r5.xyzw * r5.xyzw + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r3.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r1.xyzw = r3.xyzw * r1.xyzw;
  r1.xyzw = max(float4(0,0,0,0), r1.xyzw);
  r0.xyzw = r1.xyzw * r0.xyzw;
  r1.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r1.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r1.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  o4.xyz = r0.xyz + r2.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 33 SHA256 4b5eb64e82d4786e374c6579c439c1daf268187ca615b1df893d54800556dc9c
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5,
  out float4 o5 : TEXCOORD6)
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
  o4.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.z = dot(r1.xyz, r1.xyz);
  r0.z = rsqrt(r0.z);
  o2.xyz = r1.xyz * r0.zzz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o4.xy = r0.xw + r0.zz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 13 SHA256 2c0af34b13b4188ef43883bab0b7381db8a2708b4af82c6d90dca9b3af367166
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float4 o7 : TEXCOORD7,
  out float3 o8 : TEXCOORD8)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  o5.xyzw = float4(0,0,0,0);
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.zxy;
  r2.xyz = r0.yzx * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o6.y = r2.x;
  o6.z = r0.x;
  o6.x = r1.z;
  o7.x = r1.x;
  o8.x = r1.y;
  o7.z = r0.y;
  o8.z = r0.z;
  o7.y = r2.y;
  o8.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 16 SHA256 c59e1b54b8061d2857e37ca40234e8d2b20c50e104b182703c4da933b1d872da
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz;
  r1.w = r1.y * r1.y;
  r1.w = r1.x * r1.x + -r1.w;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r1.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r1.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r1.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  o4.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o5.zw = r0.zw;
  o5.xy = r1.xw + r1.zz;
  o6.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 20 SHA256 0bca38cb02fed8f6a05bbc6f2d01d4f697fb73379274aca1d019787ecc8509c2
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  o2.xyz = r1.xyz;
  o3.xyz = r0.xyz;
  r0.w = r1.y * r1.y;
  r0.w = r1.x * r1.x + -r0.w;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  r1.w = 1;
  r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  r2.xyz = r3.xyz + r2.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r4.xyzw = r3.xyzw * r1.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r5.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r5.xyzw * r1.xxxx + r4.xyzw;
  r1.xyzw = r0.xyzw * r1.zzzz + r4.xyzw;
  r3.xyzw = r5.xyzw * r5.xyzw + r3.xyzw;
  r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
  r0.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r0.xyzw);
  r3.xyzw = rsqrt(r0.xyzw);
  r0.xyzw = r0.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r0.xyzw = float4(1,1,1,1) / r0.xyzw;
  r1.xyzw = r3.xyzw * r1.xyzw;
  r1.xyzw = max(float4(0,0,0,0), r1.xyzw);
  r0.xyzw = r1.xyzw * r0.xyzw;
  r1.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r0.yyy;
  r1.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r0.zzz + r1.xyz;
  r0.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r0.www + r0.xyz;
  o4.xyz = r0.xyz + r2.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 21 SHA256 15e9f5c3060a433b0f5d668dd9d14643aae5bf60a22d68cab0f812abd5742bf7
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5,
  out float4 o5 : TEXCOORD6)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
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
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 24 SHA256 13226b15676594fea09c395aaed0f35113a52afc8c39311478d28495b0c3bb0e
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5)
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
  r0.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.x = 1 + -r0.x;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.x;
  r0.x = max(0, r0.x);
  r0.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.x;
  r0.x = -r0.x * r0.x;
  p1.x = exp2(r0.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o4.xyz = max(float3(0,0,0), r0.xyz);
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 27 SHA256 4b5eb64e82d4786e374c6579c439c1daf268187ca615b1df893d54800556dc9c
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5,
  out float4 o5 : TEXCOORD6)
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
  o4.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.z = dot(r1.xyz, r1.xyz);
  r0.z = rsqrt(r0.z);
  o2.xyz = r1.xyz * r0.zzz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o4.xy = r0.xw + r0.zz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 31 SHA256 2dd0629295fb84cd368cc250cb7d5c87648b20035e23b876d480e92616b9f30c
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5)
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
  r0.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.x = 1 + -r0.x;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.x;
  r0.x = max(0, r0.x);
  r0.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.x;
  r0.x = -r0.x * r0.x;
  p1.x = exp2(r0.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 12 SHA256 6e518a292cc4fc45857e5f1fd11c02e56ca8be6c396b71141d88005a027ffbf6
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD5)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o4.xyz = max(float3(0,0,0), r0.xyz);
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 15 SHA256 15e9f5c3060a433b0f5d668dd9d14643aae5bf60a22d68cab0f812abd5742bf7
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5,
  out float4 o5 : TEXCOORD6)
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
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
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
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 19 SHA256 24534c872adf328b1d0fc456774f0d7e635995e274b444f70f58a666a375f58e
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 23 SHA256 2dd0629295fb84cd368cc250cb7d5c87648b20035e23b876d480e92616b9f30c
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5)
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
  r0.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.x = 1 + -r0.x;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.x;
  r0.x = max(0, r0.x);
  r0.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.x;
  r0.x = -r0.x * r0.x;
  p1.x = exp2(r0.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 11 SHA256 24534c872adf328b1d0fc456774f0d7e635995e274b444f70f58a666a375f58e
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD5)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 64 SHA256 eb91a54fbe2954732ca22152e87e6feb7c25265ede161003d443dc41b32e8b0e
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif


















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xy = v5.xy / v5.ww;
  r0.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r0.xy).xyzw;
  r0.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.y = dot(r0.yzw, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r0.z = dot(r2.xyz, r2.xyz);
  r0.z = sqrt(r0.z);
  r0.z = r0.z + -r0.y;
  r0.y = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r0.z + r0.y;
  r0.y = saturate(r0.y * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r0.z = 1 + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.www ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.w = 0.25 * r2.y;
    r2.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.x = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.w = max(r2.y, r0.w);
    r2.x = min(r0.w, r3.x);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
    r4.xyz = float3(0.25,0,0) + r2.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r2.xyz = float3(0.5,0,0) + r2.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r5.xyz = v2.xyz;
    r5.w = 1;
    r3.x = dot(r3.xyzw, r5.xyzw);
    r3.y = dot(r4.xyzw, r5.xyzw);
    r3.z = dot(r2.xyzw, r5.xyzw);
  } else {
    r2.xyz = v2.xyz;
    r2.w = 1;
    r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
    r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
    r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  }
  r2.xyzw = v2.xyzz * v2.yzzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r0.w = v2.y * v2.y;
  r0.w = v2.x * v2.x + -r0.w;
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r4.xyz;
  r2.xyz = r3.xyz + r2.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r4.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r4.xyz = float3(-0.5,-0.5,-0.5) + r4.xyz;
  r0.w = dot(v2.xyz, r4.xyz);
  r0.w = 0.5 + r0.w;
  r3.xyz = r3.xyz * r0.www;
  r0.w = max(9.99999975e-005, r4.w);
  r3.xyz = r3.xyz / r0.www;
  r2.xyz = r3.xyz + r2.xyz;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r1.xyz = r2.xyz * r1.xyz;
  r0.xyz = r0.xyz * r0.www + r1.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 56 SHA256 41aa0fe811b551ad793574f81b6bcba4ecbcfd7b29d9a4ca7258a769f85e0b4f
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif


















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xy = v5.xy / v5.ww;
  r0.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r0.xy).xyzw;
  r0.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.y = dot(r0.yzw, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r0.z = dot(r2.xyz, r2.xyz);
  r0.z = sqrt(r0.z);
  r0.z = r0.z + -r0.y;
  r0.y = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r0.z + r0.y;
  r0.y = saturate(r0.y * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r0.z = 1 + -r0.x;
  r0.x = r0.y * r0.z + r0.x;
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.www ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.w = 0.25 * r2.y;
    r2.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.x = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.w = max(r2.y, r0.w);
    r2.x = min(r0.w, r3.x);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
    r4.xyz = float3(0.25,0,0) + r2.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r2.xyz = float3(0.5,0,0) + r2.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r5.xyz = v2.xyz;
    r5.w = 1;
    r3.x = dot(r3.xyzw, r5.xyzw);
    r3.y = dot(r4.xyzw, r5.xyzw);
    r3.z = dot(r2.xyzw, r5.xyzw);
  } else {
    r2.xyz = v2.xyz;
    r2.w = 1;
    r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
    r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
    r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  }
  r2.xyzw = v2.xyzz * v2.yzzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r0.w = v2.y * v2.y;
  r0.w = v2.x * v2.x + -r0.w;
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r4.xyz;
  r2.xyz = r3.xyz + r2.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r4.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r4.xyz = float3(-0.5,-0.5,-0.5) + r4.xyz;
  r0.w = dot(v2.xyz, r4.xyz);
  r0.w = 0.5 + r0.w;
  r3.xyz = r3.xyz * r0.www;
  r0.w = max(9.99999975e-005, r4.w);
  r3.xyz = r3.xyz / r0.www;
  r2.xyz = r3.xyz + r2.xyz;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r1.xyz = r2.xyz * r1.xyz;
  o0.xyz = r0.xyz * r0.www + r1.xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 60 SHA256 2c1263bbb901b3714ef752abb4c0e013269c7fdd8a0159229d0de86d1e530d50
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif














// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = 0.25 * r0.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r2.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r2.x, r0.y);
    r0.x = min(r0.y, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
    r3.xyz = float3(0.25,0,0) + r0.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r0.xyz = float3(0.5,0,0) + r0.xzw;
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xyz).xyzw;
    r4.xyz = v2.xyz;
    r4.w = 1;
    r2.x = dot(r2.xyzw, r4.xyzw);
    r2.y = dot(r3.xyzw, r4.xyzw);
    r2.z = dot(r0.xyzw, r4.xyzw);
  } else {
    r0.xyz = v2.xyz;
    r0.w = 1;
    r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r0.xyzw = v2.xyzz * v2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r0.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r0.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r0.xyzw);
  r0.x = v2.y * v2.y;
  r0.x = v2.x * v2.x + -r0.x;
  r0.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.xxx + r3.xyz;
  r0.xyz = r2.xyz + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyz = float3(-0.5,-0.5,-0.5) + r3.xyz;
  r0.w = dot(v2.xyz, r3.xyz);
  r0.w = 0.5 + r0.w;
  r2.xyz = r2.xyz * r0.www;
  r0.w = max(9.99999975e-005, r3.w);
  r2.xyz = r2.xyz / r0.www;
  r0.xyz = r2.xyz + r0.xyz;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz;
  r0.xyz = r2.xyz * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 63 SHA256 90d765150ef478b584e2a546655b0981221e143be9c2aade6c073711081ac33e
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif














// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r1.x = dot(r1.xyz, r1.xyz);
  r1.x = sqrt(r1.x);
  r1.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.y = dot(r1.yzw, r2.xyz);
  r1.x = r1.x + -r1.y;
  r1.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r1.x + r1.y;
  r1.x = saturate(r1.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r1.yz = v5.xy / v5.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r1.yz).xyzw;
  r1.y = 1 + -r2.x;
  r1.x = r1.x * r1.y + r2.x;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.xxx;
  r1.xyz = r1.xyz * r0.xyz;
  r2.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyz = float3(-0.5,-0.5,-0.5) + r2.xyz;
  r1.w = max(9.99999975e-005, r2.w);
  r2.x = dot(v2.xyz, r2.xyz);
  r2.x = 0.5 + r2.x;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyz = r3.xyz * r2.xxx;
  r2.xyz = r2.xyz / r1.www;
  r0.xyz = r2.xyz * r0.xyz;
  o0.w = r0.w;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.www + r0.xyz;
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
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 52 SHA256 83da74fef6facc4f348dfb0cd3acbbb784e3bac5210e4bb554de14a07a4d22c0
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif














// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = 0.25 * r0.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r2.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r2.x, r0.y);
    r0.x = min(r0.y, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
    r3.xyz = float3(0.25,0,0) + r0.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r0.xyz = float3(0.5,0,0) + r0.xzw;
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xyz).xyzw;
    r4.xyz = v2.xyz;
    r4.w = 1;
    r2.x = dot(r2.xyzw, r4.xyzw);
    r2.y = dot(r3.xyzw, r4.xyzw);
    r2.z = dot(r0.xyzw, r4.xyzw);
  } else {
    r0.xyz = v2.xyz;
    r0.w = 1;
    r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r0.xyzw = v2.xyzz * v2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r0.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r0.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r0.xyzw);
  r0.x = v2.y * v2.y;
  r0.x = v2.x * v2.x + -r0.x;
  r0.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.xxx + r3.xyz;
  r0.xyz = r2.xyz + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyz = float3(-0.5,-0.5,-0.5) + r3.xyz;
  r0.w = dot(v2.xyz, r3.xyz);
  r0.w = 0.5 + r0.w;
  r2.xyz = r2.xyz * r0.www;
  r0.w = max(9.99999975e-005, r3.w);
  r2.xyz = r2.xyz / r0.www;
  r0.xyz = r2.xyz + r0.xyz;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.xyz;
  r0.xyz = r1.xyz * r0.xyz;
  o0.xyz = r2.xyz * r0.www + r0.xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 55 SHA256 96ff277508d30708173a200914f59b585974006673f4ac3bb6fb92f6a42067f0
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif














// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r1.x = dot(r1.xyz, r1.xyz);
  r1.x = sqrt(r1.x);
  r1.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.y = dot(r1.yzw, r2.xyz);
  r1.x = r1.x + -r1.y;
  r1.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r1.x + r1.y;
  r1.x = saturate(r1.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r1.yz = v5.xy / v5.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r1.yz).xyzw;
  r1.y = 1 + -r2.x;
  r1.x = r1.x * r1.y + r2.x;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.xxx;
  r1.xyz = r1.xyz * r0.xyz;
  r2.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyz = float3(-0.5,-0.5,-0.5) + r2.xyz;
  r1.w = max(9.99999975e-005, r2.w);
  r2.x = dot(v2.xyz, r2.xyz);
  r2.x = 0.5 + r2.x;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyz = r3.xyz * r2.xxx;
  r2.xyz = r2.xyz / r1.www;
  r0.xyz = r2.xyz * r0.xyz;
  o0.w = r0.w;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  o0.xyz = r1.xyz * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 59 SHA256 3e79c101b9476d4f7f65ded97e60413db585509aa65089b2ba94e854d540eecb
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif










// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.w = max(9.99999975e-005, r1.w);
  r1.x = dot(v2.xyz, r1.xyz);
  r1.x = 0.5 + r1.x;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz * r1.xxx;
  r1.xyz = r1.xyz / r1.www;
  r1.xyz = r1.xyz * r0.xyz;
  r1.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r1.w = max(0, r1.w);
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xyz;
  o0.w = r0.w;
  r0.xyz = r0.xyz * r1.www + r1.xyz;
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
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 62 SHA256 7f15f8946a17574201c1c2fd12519feb28515a1604a40ba47ee45edb7b6bf0a0
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.x = dot(r0.xyz, r2.xyz);
  r0.yzw = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r0.y = dot(r0.yzw, r0.yzw);
  r0.y = sqrt(r0.y);
  r0.y = r0.y + -r0.x;
  r0.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r0.y + r0.x;
  r0.x = saturate(r0.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.y != 0) {
    r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.zzz ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.z = r2.y * 0.25 + 0.75;
    r0.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.z, r0.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r0.z = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xy = v5.xy / v5.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.xy).xyzw;
  r0.z = -r2.x + r0.z;
  r0.x = r0.x * r0.z + r2.x;
  r0.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  if (r0.y != 0) {
    r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.yyy ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.y = 0.25 * r2.y;
    r2.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.x = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r2.y, r0.y);
    r2.x = min(r0.y, r3.x);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
    r4.xyz = float3(0.25,0,0) + r2.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r2.xyz = float3(0.5,0,0) + r2.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r5.xyz = v2.xyz;
    r5.w = 1;
    r3.x = dot(r3.xyzw, r5.xyzw);
    r3.y = dot(r4.xyzw, r5.xyzw);
    r3.z = dot(r2.xyzw, r5.xyzw);
  } else {
    r2.xyz = v2.xyz;
    r2.w = 1;
    r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
    r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
    r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  }
  r2.xyz = v4.xyz + r3.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r0.y = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.y = max(0, r0.y);
  r0.xzw = r1.xyz * r0.xzw;
  r1.xyz = r2.xyz * r1.xyz;
  r0.xyz = r0.xzw * r0.yyy + r1.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 51 SHA256 03127892aa86f2c8d15b2c0be2242416ad32eecb31b124612893be10f23bc820
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif










// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float4 v7 : TEXCOORD7,
  float3 v8 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r1.w = max(9.99999975e-005, r1.w);
  r1.x = dot(v2.xyz, r1.xyz);
  r1.x = 0.5 + r1.x;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz * r1.xxx;
  r1.xyz = r1.xyz / r1.www;
  r1.xyz = r1.xyz * r0.xyz;
  r1.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r1.w = max(0, r1.w);
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xyz;
  o0.w = r0.w;
  o0.xyz = r0.xyz * r1.www + r1.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 54 SHA256 868c76ad1dc02a0ff95cb349c1c035f1adb0bb9d1d25db226253abc9cb28c83d
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.x = dot(r0.xyz, r2.xyz);
  r0.yzw = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r0.y = dot(r0.yzw, r0.yzw);
  r0.y = sqrt(r0.y);
  r0.y = r0.y + -r0.x;
  r0.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r0.y + r0.x;
  r0.x = saturate(r0.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.y != 0) {
    r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.zzz ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.z = r2.y * 0.25 + 0.75;
    r0.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.z, r0.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r0.z = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xy = v5.xy / v5.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.xy).xyzw;
  r0.z = -r2.x + r0.z;
  r0.x = r0.x * r0.z + r2.x;
  r0.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  if (r0.y != 0) {
    r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.yyy ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.y = 0.25 * r2.y;
    r2.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.x = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r2.y, r0.y);
    r2.x = min(r0.y, r3.x);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
    r4.xyz = float3(0.25,0,0) + r2.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r2.xyz = float3(0.5,0,0) + r2.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r5.xyz = v2.xyz;
    r5.w = 1;
    r3.x = dot(r3.xyzw, r5.xyzw);
    r3.y = dot(r4.xyzw, r5.xyzw);
    r3.z = dot(r2.xyzw, r5.xyzw);
  } else {
    r2.xyz = v2.xyz;
    r2.w = 1;
    r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
    r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
    r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  }
  r2.xyz = v4.xyz + r3.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r0.y = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.y = max(0, r0.y);
  r0.xzw = r1.xyz * r0.xzw;
  r1.xyz = r2.xyz * r1.xyz;
  o0.xyz = r0.xzw * r0.yyy + r1.xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 58 SHA256 dcafc2b947e41acb41e5f9c4ce61f4ec369b7b5f38d7a16e5a0bc7c8cf2d9591
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r1.xyz = v4.xyz * r1.xyz;
  r0.xyz = r0.xyz * r0.www + r1.xyz;
  r0.w = saturate(w1.x);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 61 SHA256 dfefbfe62978ab10129fd39eefc2c525e52e512ae0d52fd7a5a5f5a822fe896e
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD5,
  float4 v5 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.x = dot(r0.xyz, r2.xyz);
  r0.yzw = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r0.y = dot(r0.yzw, r0.yzw);
  r0.y = sqrt(r0.y);
  r0.y = r0.y + -r0.x;
  r0.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r0.y + r0.x;
  r0.x = saturate(r0.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.y != 0) {
    r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r0.yzw = r0.yyy ? r2.xyz : v3.xyz;
    r0.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.yzw;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.yzw;
    r0.y = r2.y * 0.25 + 0.75;
    r0.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.y, r0.z);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r0.y = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.zw = v4.xy / v4.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r0.zw).xyzw;
  r0.y = -r2.x + r0.y;
  r0.x = r0.x * r0.y + r2.x;
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r1.x = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  r1.x = exp2(r1.x);
  r0.xyz = r0.xyz * r0.www + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.xyz = r1.xxx * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 50 SHA256 77b3098d3e0b5d054a5083bbc6a020be290eb71b2294dca356b4edf85926fb48
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r1.xyz = v4.xyz * r1.xyz;
  o0.xyz = r0.xyz * r0.www + r1.xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 53 SHA256 97a0f65b04cb5a23db21aa48dfa766c2c4ea7d487c8eba60504002088727ab20
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD5,
  float4 v5 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v3.xyz;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.x = dot(r0.xyz, r2.xyz);
  r0.yzw = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v3.xyz;
  r0.y = dot(r0.yzw, r0.yzw);
  r0.y = sqrt(r0.y);
  r0.y = r0.y + -r0.x;
  r0.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r0.y + r0.x;
  r0.x = saturate(r0.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.y != 0) {
    r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r0.yzw = r0.yyy ? r2.xyz : v3.xyz;
    r0.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.yzw;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.yzw;
    r0.y = r2.y * 0.25 + 0.75;
    r0.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.y, r0.z);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r0.y = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.zw = v4.xy / v4.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r0.zw).xyzw;
  r0.y = -r2.x + r0.y;
  r0.x = r0.x * r0.y + r2.x;
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  o0.xyz = r0.xyz * r0.www;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 57 SHA256 193106d58be7db23bee5e75dba010c94da247d0d184f1c5bec1866f88bb24ba9
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r1.x = saturate(w1.x);
  r0.xyz = r0.xyz * r0.www + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.xyz = r1.xxx * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r1.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 49 SHA256 d5332d4f7cde2455b41fb9476ace913a806977e9e965226ccc3a04c940ebfc90
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  o0.xyz = r0.xyz * r0.www;
  o0.w = r1.w;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  o0.xyz = r0.xyz * r0.www;
  o0.w = r1.w;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardAdd" "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
Cull Off
ZWrite Off
ZTest LEqual
Blend One One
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


#if !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 74 SHA256 7567cbc677737d3dc3813759df2aa9f6f1aacd40a4131a82d3e07fe022090530
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float4 o5 : TEXCOORD4)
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
  r1.x = r1.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 75 SHA256 cd3edbf4cb9e577b364a9486cd61143b72afc5116eff7fbca426b64ac6182c3f
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float4 o4 : TEXCOORD4)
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
  r0.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.x = 1 + -r0.x;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.x;
  r0.x = max(0, r0.x);
  r0.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.x;
  r0.x = -r0.x * r0.x;
  p1.x = exp2(r0.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 76 SHA256 48204cd9cd6d0a1f0edd13dcbdef18db76be7d0adfd6ad66c2e2bd8efd2a585f
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float4 o5 : TEXCOORD4)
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
  r1.x = r1.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o4.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 77 SHA256 7567cbc677737d3dc3813759df2aa9f6f1aacd40a4131a82d3e07fe022090530
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float4 o5 : TEXCOORD4)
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
  r1.x = r1.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 78 SHA256 abb256cdefb8a31bb82a2cc0b4f20da7cf7328296ebaad2900976c90ccd681ab
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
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
  out float2 p1 : TEXCOORD3,
  out float3 o2 : TEXCOORD1,
  out float p2 : TEXCOORD5,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4)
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
  r1.x = r1.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p2.x = exp2(r1.x);
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r1.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r1.xx + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r1.zz + r0.xy;
  p1.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r1.ww + r0.xy;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 69 SHA256 22a89bc61335906cd8dbf58c5f9babbc1cff617b89b045fe5a0219e9b8617ac1
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 70 SHA256 6af4cb8efa95b6afb057476d1d4c928618e7025f8a17f8bb099356c91adfdaef
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 71 SHA256 d02f40d141155e13fa6cbb1384d49875d7ef20d6e12a98744ed93dada5fbf0af
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o4.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 72 SHA256 22a89bc61335906cd8dbf58c5f9babbc1cff617b89b045fe5a0219e9b8617ac1
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 73 SHA256 5a349af635e3b65a052180d536a78fee83ce5e86c317b9514faecc390a19d1ed
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float2 p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r1.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r1.xx + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r1.zz + r0.xy;
  p1.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r1.ww + r0.xy;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r2.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o2.xyz = r1.xyz * r1.www;
  o3.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 88 SHA256 c5b45112926f64e2f3fcb1d013fb212e8f9f867b5e00c108f918a5ce3b40457b
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v3.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v3.xxx + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v3.zzz + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r1.xyz;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r1.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r1.w, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r1.x = dot(r1.xyz, r1.xyz);
  r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xx).xyzw;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  r0.xyz = r0.yzw * r0.xxx;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz;
  o0.w = r2.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 89 SHA256 e229a9f21bc5f2fcd6889b0090e41cfaf4396e83b38dae7ceb60cb8bb87d9bfa
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r0.xyz = r0.xyz * r0.www;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz;
  o0.w = r1.w;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 90 SHA256 b46d9b9b54273f73aec16e396a21f6ab073124ee1c8376a90498508adcbe0560
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL__LightTextureB0
#define RECOVERED_DECL__LightTextureB0
Texture2D<float4> _LightTextureB0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTextureB0
#define RECOVERED_DECL_sampler_LightTextureB0
SamplerState sampler_LightTextureB0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v3.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v3.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v3.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r1.xyzw;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r3.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r3.y, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r3.x = cmp(0 < r1.z);
  r3.x = r3.x ? 1.000000 : 0;
  r3.yz = r1.xy / r1.ww;
  r3.yz = float2(0.5,0.5) + r3.yz;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.yz).xyzw;
  r1.w = r4.w * r3.x;
  r1.x = dot(r1.xyz, r1.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.xx).xyzw;
  r1.x = r3.x * r1.w;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  r0.xyz = r0.yzw * r0.xxx;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz;
  o0.w = r2.w;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 91 SHA256 649a4fe02694cb8a97ac60802b419d27114774479cf833fee728d32c24e4499e
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTextureB0
#define RECOVERED_DECL__LightTextureB0
Texture2D<float4> _LightTextureB0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTextureB0
#define RECOVERED_DECL_sampler_LightTextureB0
SamplerState sampler_LightTextureB0;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
TextureCube<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v3.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v3.xxx + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v3.zzz + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r1.xyz;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r1.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r1.w, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r1.w = dot(r1.xyz, r1.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
  r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xyz).xyzw;
  r1.x = r3.x * r1.w;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  r0.xyz = r0.yzw * r0.xxx;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz;
  o0.w = r2.w;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 92 SHA256 a0695298b9b66d7f33080700ee33d639829ec58e4d9beb21f7762896525913bb
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float2 w1 : TEXCOORD3,
  float3 v2 : TEXCOORD1,
  float w2 : TEXCOORD5,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v3.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v3.xx + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v3.zz + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r0.xy;
  r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.z != 0) {
    r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.zzz ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.z = r2.y * 0.25 + 0.75;
    r0.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.z, r0.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r0.z = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r0.xy).xyzw;
  r0.x = r2.w * r0.z;
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  r0.xyz = r0.xyz * r0.www;
  r0.w = saturate(w2.x);
  o0.xyz = r0.www * r0.xyz;
  o0.w = r1.w;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 83 SHA256 60e098b1ba71577836a833c54b76205fcf1430869e0ae9f2165bfb6a94249b4a
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v3.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v3.xxx + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v3.zzz + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r1.xyz;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r1.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r1.w, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r1.x = dot(r1.xyz, r1.xyz);
  r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xx).xyzw;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  o0.xyz = r0.yzw * r0.xxx;
  o0.w = r2.w;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 84 SHA256 2326052b3262480395ca9badb1c4db33ceeb00e0e70b5d7dad487931121fcb09
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v3.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r2.x, r0.y);
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    r0.xyzw = float4(1,1,1,1);
  }
  r0.x = saturate(dot(r0.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  o0.xyz = r0.xyz * r0.www;
  o0.w = r1.w;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)
// Original program 85 SHA256 238149ac3e0e5e47a9a3a38066c19e3ae4022e8dd35c03db72f3fe8e7d490323
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL__LightTextureB0
#define RECOVERED_DECL__LightTextureB0
Texture2D<float4> _LightTextureB0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTextureB0
#define RECOVERED_DECL_sampler_LightTextureB0
SamplerState sampler_LightTextureB0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v3.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v3.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v3.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r1.xyzw;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r3.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r3.y, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r3.x = cmp(0 < r1.z);
  r3.x = r3.x ? 1.000000 : 0;
  r3.yz = r1.xy / r1.ww;
  r3.yz = float2(0.5,0.5) + r3.yz;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.yz).xyzw;
  r1.w = r4.w * r3.x;
  r1.x = dot(r1.xyz, r1.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.xx).xyzw;
  r1.x = r3.x * r1.w;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  o0.xyz = r0.yzw * r0.xxx;
  o0.w = r2.w;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)
// Original program 86 SHA256 dcb79186fb2188e2362215d778c7ea24f7660075b4a76bf8fc7a21971b328289
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTextureB0
#define RECOVERED_DECL__LightTextureB0
Texture2D<float4> _LightTextureB0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTextureB0
#define RECOVERED_DECL_sampler_LightTextureB0
SamplerState sampler_LightTextureB0;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
TextureCube<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v3.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v3.xxx + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v3.zzz + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r1.xyz;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r1.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r1.w, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r1.w = dot(r1.xyz, r1.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
  r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xyz).xyzw;
  r1.x = r3.x * r1.w;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  o0.xyz = r0.yzw * r0.xxx;
  o0.w = r2.w;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)
// Original program 87 SHA256 8d17ef9e8ed6d2828d2104f545b39a6a66da766535d1ada5a46cf6f3cb262265
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float2 w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v3.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v3.xx + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v3.zz + r0.xy;
  r0.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r0.xy;
  r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.z != 0) {
    r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r0.zzz ? r2.xyz : v3.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r0.z = r2.y * 0.25 + 0.75;
    r0.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.z, r0.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r0.z = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r0.xy).xyzw;
  r0.x = r2.w * r0.z;
  r0.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.xxx;
  r0.w = dot(v2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.w = max(0, r0.w);
  r0.xyz = r1.xyz * r0.xyz;
  o0.xyz = r0.xyz * r0.www;
  o0.w = r1.w;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r2.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r1.xyzw;
  r0.w = r1.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v3.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v3.xxx + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v3.zzz + r1.xyz;
  r1.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r1.xyz;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.www ? r3.xyz : v3.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = r3.y * 0.25 + 0.75;
    r1.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r1.w, r0.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r0.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r1.x = dot(r1.xyz, r1.xyz);
  r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xx).xyzw;
  r0.w = r1.x * r0.w;
  r1.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.x = dot(v2.xyz, r0.xyz);
  r0.x = max(0, r0.x);
  r0.yzw = r2.xyz * r1.xyz;
  o0.xyz = r0.yzw * r0.xxx;
  o0.w = r2.w;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "PREPASS"
Tags { "IgnoreProjector"="true" "LightMode"="PrePassBase" "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
Cull Off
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


#if 1
// Original program 94 SHA256 076a18a4ee87d95ac30b6e9194bb62bca8d2389fbc7102b886583f29f125c6c9
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
  out float3 o3 : TEXCOORD2)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
  out float3 o3 : TEXCOORD2)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  return;
}
#endif
#if 1
// Original program 96 SHA256 02acbe6f105fd7de3710316bfb3d21b7630c0fbdf0baa433bea58cbf3cc4d959
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float3 v3 : TEXCOORD2,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 0;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float3 v3 : TEXCOORD2,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o0.w = 0;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "PREPASS"
Tags { "IgnoreProjector"="true" "LightMode"="PrePassFinal" "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
Cull Off
ZWrite Off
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
#pragma multi_compile __ DIRLIGHTMAP_COMBINED
#pragma multi_compile __ FOG_EXP2
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ UNITY_HDR_ON


#if defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 115 SHA256 cb1aa3d626fdf9f4091e2537a832bd1c8cf35f13480db5953c80a35e2303f87b
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o3.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o3.xy = r0.xw + r0.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 107 SHA256 937c9cd124e0adbe942db352cd8641794f8ff529346a3835f4071af13f77c4b5
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 111 SHA256 cb1aa3d626fdf9f4091e2537a832bd1c8cf35f13480db5953c80a35e2303f87b
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o3.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o3.xy = r0.xw + r0.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 114 SHA256 cb1aa3d626fdf9f4091e2537a832bd1c8cf35f13480db5953c80a35e2303f87b
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o3.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o3.xy = r0.xw + r0.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 103 SHA256 937c9cd124e0adbe942db352cd8641794f8ff529346a3835f4071af13f77c4b5
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 106 SHA256 937c9cd124e0adbe942db352cd8641794f8ff529346a3835f4071af13f77c4b5
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 110 SHA256 cb1aa3d626fdf9f4091e2537a832bd1c8cf35f13480db5953c80a35e2303f87b
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  p1.x = r0.z;
  o3.zw = r0.zw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r0.xz = float2(0.5,0.5) * r0.xw;
  r0.w = 0.5 * r0.y;
  o3.xy = r0.xw + r0.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 113 SHA256 1e8506016375ac06c85658b4e47dec563c9bd36e3fa54a47a7c9cb7bca10f5e8
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  r1.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 102 SHA256 937c9cd124e0adbe942db352cd8641794f8ff529346a3835f4071af13f77c4b5
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD6,
  out float4 o6 : TEXCOORD7,
  out float3 o7 : TEXCOORD8)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).yzx * v1.yyy;
  r1.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).yzx * v1.xxx + r1.xyz;
  r1.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).yzx * v1.zzz + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r0.xyz;
  r2.xyz = r0.zxy * r1.yzx + -r2.xyz;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r2.xyz = r2.xyz * r0.www;
  o5.y = r2.x;
  o5.x = r1.z;
  o5.z = r0.y;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.z;
  o7.z = r0.x;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 105 SHA256 73c2372fb9277b0da56dd54a108b1015834dfca81b7661e5b96b2c45f0bde4ef
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 109 SHA256 1e8506016375ac06c85658b4e47dec563c9bd36e3fa54a47a7c9cb7bca10f5e8
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  r1.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 112 SHA256 1e8506016375ac06c85658b4e47dec563c9bd36e3fa54a47a7c9cb7bca10f5e8
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  r1.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 101 SHA256 73c2372fb9277b0da56dd54a108b1015834dfca81b7661e5b96b2c45f0bde4ef
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 104 SHA256 73c2372fb9277b0da56dd54a108b1015834dfca81b7661e5b96b2c45f0bde4ef
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 108 SHA256 1e8506016375ac06c85658b4e47dec563c9bd36e3fa54a47a7c9cb7bca10f5e8
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  r1.x = r0.z / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  p1.x = exp2(r1.x);
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 100 SHA256 73c2372fb9277b0da56dd54a108b1015834dfca81b7661e5b96b2c45f0bde4ef
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
  out float3 o5 : TEXCOORD4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r1.yyyy;
  r0.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r1.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r1.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o0.xyzw = r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#endif
#if defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 135 SHA256 f2e3e930b0e420cd9d327fa9b17f476fc038ad6c753e2ebe7e7860e3d19fbd8a
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.x = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  r1.x = exp2(r1.x);
  r1.yz = v3.xy / v3.ww;
  r2.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.yz).xyzw;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.yzw = r3.xyz + r2.xyz;
  r0.xyz = r0.xyz * r1.yzw + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
  o0.xyz = r1.xxx * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 127 SHA256 3d394b1a29c66b367db52478c0c8884a4514f7e570eea12b0d68e5243d19eaa0
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz + r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 131 SHA256 e8816b1d60a71ae32eca4b5979b8a9dbfd189ad4da3599e36b7ba8b99ef7fea7
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz + -r1.xyz;
  r0.xyz = r0.xyz * r1.xyz + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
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
#elif defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 134 SHA256 f2e3e930b0e420cd9d327fa9b17f476fc038ad6c753e2ebe7e7860e3d19fbd8a
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.x = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r1.x = 1 + -r1.x;
  r1.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r1.x;
  r1.x = max(0, r1.x);
  r1.x = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r1.x;
  r1.x = -r1.x * r1.x;
  r1.x = exp2(r1.x);
  r1.yz = v3.xy / v3.ww;
  r2.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.yz).xyzw;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.yzw = r3.xyz + r2.xyz;
  r0.xyz = r0.xyz * r1.yzw + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
  o0.xyz = r1.xxx * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 123 SHA256 340d259f8121aa3949cebd1d18032bf2622a26a15fd42645b78c2332a30b0919
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz + -r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 126 SHA256 3d394b1a29c66b367db52478c0c8884a4514f7e570eea12b0d68e5243d19eaa0
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz + r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 130 SHA256 e8816b1d60a71ae32eca4b5979b8a9dbfd189ad4da3599e36b7ba8b99ef7fea7
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz + -r1.xyz;
  r0.xyz = r0.xyz * r1.xyz + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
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
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 133 SHA256 1ca607ea5d7f885fdeeef853ab2f165e248cad5ef9fc1ff053feec10a169bd98
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = v5.xyz + r1.xyz;
  r0.xyz = r0.xyz * r1.xyz + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 122 SHA256 340d259f8121aa3949cebd1d18032bf2622a26a15fd42645b78c2332a30b0919
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD6,
  float4 v6 : TEXCOORD7,
  float3 v7 : TEXCOORD8,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz + -r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 125 SHA256 aecf8af9890a0e52c6cb89dd1cc7526526db1cec2770443383bb7fffc3fe044f
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = v5.xyz + r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 129 SHA256 631b097d22d8045916dd43eca6c4b320be28206af4b01171120ee0cf0e30fff1
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r1.xyz = v5.xyz + -r1.xyz;
  r0.xyz = r0.xyz * r1.xyz + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 132 SHA256 1ca607ea5d7f885fdeeef853ab2f165e248cad5ef9fc1ff053feec10a169bd98
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = v5.xyz + r1.xyz;
  r0.xyz = r0.xyz * r1.xyz + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 121 SHA256 d3364c930d610264b28c49a7e605516e4898fa9e79869b7d581b0f90026851db
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r1.xyz = v5.xyz + -r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 124 SHA256 aecf8af9890a0e52c6cb89dd1cc7526526db1cec2770443383bb7fffc3fe044f
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = v5.xyz + r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 128 SHA256 631b097d22d8045916dd43eca6c4b320be28206af4b01171120ee0cf0e30fff1
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r1.xyz = v5.xyz + -r1.xyz;
  r0.xyz = r0.xyz * r1.xyz + -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = r0.w;
  r0.w = saturate(w1.x);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 120 SHA256 d3364c930d610264b28c49a7e605516e4898fa9e79869b7d581b0f90026851db
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r1.xyz = v5.xyz + -r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__LightBuffer
#define RECOVERED_DECL__LightBuffer
Texture2D<float4> _LightBuffer;
#endif
#ifndef RECOVERED_DECL_sampler_LightBuffer
#define RECOVERED_DECL_sampler_LightBuffer
SamplerState sampler_LightBuffer;
#endif








// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.x = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  r1.x = cmp(r1.x < 0);
  if (r1.x != 0) discard;
  r1.xy = v3.xy / v3.ww;
  r1.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r1.xy).xyzw;
  r1.xyz = log2(r1.xyz);
  r1.xyz = v5.xyz + -r1.xyz;
  o0.xyz = r1.xyz * r0.xyz;
  o0.w = r0.w;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "DEFERRED"
Tags { "IgnoreProjector"="true" "LightMode"="Deferred" "Queue"="AlphaTest" "RenderType"="TransparentCutout" }
Cull Off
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
#pragma multi_compile __ DIRLIGHTMAP_COMBINED
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ UNITY_HDR_ON


#if defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 146 SHA256 f1cb316baf5f7dc375eae213bc960a6a3ac61f4af74b60c1a7b3b5734684c6af
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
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
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 142 SHA256 f1cb316baf5f7dc375eae213bc960a6a3ac61f4af74b60c1a7b3b5734684c6af
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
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
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 145 SHA256 f1cb316baf5f7dc375eae213bc960a6a3ac61f4af74b60c1a7b3b5734684c6af
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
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
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 141 SHA256 f1cb316baf5f7dc375eae213bc960a6a3ac61f4af74b60c1a7b3b5734684c6af
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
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
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 144 SHA256 e6de901b200f7f0f1136a07b4c28395f9aa80dbb6da2a3b8491081908d479f03
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float3 o5 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 140 SHA256 e6de901b200f7f0f1136a07b4c28395f9aa80dbb6da2a3b8491081908d479f03
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float3 o5 : TEXCOORD4)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  r1.x = r0.y * r0.y;
  r1.x = r0.x * r0.x + -r1.x;
  r2.xyzw = r0.xyzz * r0.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.xxx + r3.xyz;
  r0.w = 1;
  r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  r0.xyz = r2.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  o5.xyz = max(float3(0,0,0), r0.xyz);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 143 SHA256 26f277d0b616b5160cdc04e8f6be0b70ad428badd5a7996491ba009d72075190
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 139 SHA256 26f277d0b616b5160cdc04e8f6be0b70ad428badd5a7996491ba009d72075190
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_ObjectToWorld
#define RECOVERED_UNIFORM_unity_ObjectToWorld
float4x4 unity_ObjectToWorld;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToObject
#define RECOVERED_UNIFORM_unity_WorldToObject
float4x4 unity_WorldToObject;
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
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  o1.xy = v3.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o2.xyz = r0.xyz * r0.www;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 157 SHA256 58297071bcb4754f980ccfa3513a63b0af102ca39640645cecb4d19f07abac2f
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif














// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r1.xyz;
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r1.xyz;
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r1.xyz;
    r1.xyz = r0.www ? r1.xyz : v3.xyz;
    r1.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r1.xyz;
    r1.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r1.xyz;
    r0.w = 0.25 * r1.y;
    r1.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r2.x = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.w = max(r1.y, r0.w);
    r1.x = min(r0.w, r2.x);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
    r3.xyz = float3(0.25,0,0) + r1.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r1.xyz = float3(0.5,0,0) + r1.xzw;
    r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xyz).xyzw;
    r4.xyz = v2.xyz;
    r4.w = 1;
    r2.x = dot(r2.xyzw, r4.xyzw);
    r2.y = dot(r3.xyzw, r4.xyzw);
    r2.z = dot(r1.xyzw, r4.xyzw);
  } else {
    r1.xyz = v2.xyz;
    r1.w = 1;
    r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
    r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
    r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  }
  r1.xyzw = v2.xyzz * v2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  r0.w = v2.y * v2.y;
  r0.w = v2.x * v2.x + -r0.w;
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  r1.xyz = r2.xyz + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = log2(r1.xyz);
  r1.xyz = float3(0.416666657,0.416666657,0.416666657) * r1.xyz;
  r1.xyz = exp2(r1.xyz);
  r1.xyz = r1.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyz = float3(-0.5,-0.5,-0.5) + r3.xyz;
  r0.w = dot(v2.xyz, r3.xyz);
  r0.w = 0.5 + r0.w;
  r2.xyz = r2.xyz * r0.www;
  r0.w = max(9.99999975e-005, r3.w);
  r2.xyz = r2.xyz / r0.www;
  r1.xyz = r2.xyz + r1.xyz;
  o3.xyz = r1.xyz * r0.xyz;
  o0.xyz = r0.xyz;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 153 SHA256 ce71b93e84b74733466cbb390cf472adf4f4a97068b214650d6ea1e7fce275b7
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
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
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif














// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.w != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.yyy;
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.xxx + r1.xyz;
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v3.zzz + r1.xyz;
    r1.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r1.xyz;
    r1.xyz = r0.www ? r1.xyz : v3.xyz;
    r1.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r1.xyz;
    r1.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r1.xyz;
    r0.w = 0.25 * r1.y;
    r1.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r2.x = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.w = max(r1.y, r0.w);
    r1.x = min(r0.w, r2.x);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
    r3.xyz = float3(0.25,0,0) + r1.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r1.xyz = float3(0.5,0,0) + r1.xzw;
    r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xyz).xyzw;
    r4.xyz = v2.xyz;
    r4.w = 1;
    r2.x = dot(r2.xyzw, r4.xyzw);
    r2.y = dot(r3.xyzw, r4.xyzw);
    r2.z = dot(r1.xyzw, r4.xyzw);
  } else {
    r1.xyz = v2.xyz;
    r1.w = 1;
    r2.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
    r2.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
    r2.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  }
  r1.xyzw = v2.xyzz * v2.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  r0.w = v2.y * v2.y;
  r0.w = v2.x * v2.x + -r0.w;
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  r1.xyz = r2.xyz + r1.xyz;
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r1.xyz = log2(r1.xyz);
  r1.xyz = float3(0.416666657,0.416666657,0.416666657) * r1.xyz;
  r1.xyz = exp2(r1.xyz);
  r1.xyz = r1.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r1.xyz = max(float3(0,0,0), r1.xyz);
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r3.xyz = float3(-0.5,-0.5,-0.5) + r3.xyz;
  r0.w = dot(v2.xyz, r3.xyz);
  r0.w = 0.5 + r0.w;
  r2.xyz = r2.xyz * r0.www;
  r0.w = max(9.99999975e-005, r3.w);
  r2.xyz = r2.xyz / r0.www;
  r1.xyz = r2.xyz + r1.xyz;
  r1.xyz = r1.xyz * r0.xyz;
  o3.xyz = exp2(-r1.xyz);
  o0.xyz = r0.xyz;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 156 SHA256 6be9d91534aced3bb777744f55460a7d9ee7603a5b623e89485edffd6ae31c4d
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif










// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  o0.xyz = r0.xyz;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r1.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r0.w = max(9.99999975e-005, r1.w);
  r1.x = dot(v2.xyz, r1.xyz);
  r1.x = 0.5 + r1.x;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz * r1.xxx;
  r1.xyz = r1.xyz / r0.www;
  o3.xyz = r1.xyz * r0.xyz;
  o3.w = 1;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 152 SHA256 c9740e32a773078900ddf35b050095cad7bf821f9a3dc01159f0969f32300fc7
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_LightmapInd
#define RECOVERED_DECL_unity_LightmapInd
Texture2D<float4> unity_LightmapInd;
#endif










// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  o0.xyz = r0.xyz;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r1.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = float3(-0.5,-0.5,-0.5) + r1.xyz;
  r0.w = max(9.99999975e-005, r1.w);
  r1.x = dot(v2.xyz, r1.xyz);
  r1.x = 0.5 + r1.x;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r1.xyz = r2.xyz * r1.xxx;
  r1.xyz = r1.xyz / r0.www;
  r0.xyz = r1.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o3.w = 1;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 155 SHA256 bf14dcde942e73b2ba4541982af5f1f97b14a82aa41b65608312317e04e2848c
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  o0.xyz = r0.xyz;
  o3.xyz = v5.xyz * r0.xyz;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 151 SHA256 e54b43f521333c68cba3d131a2845f47a0b1126fb541d8fa3110526574ae56cf
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  o0.xyz = r0.xyz;
  r0.xyz = v5.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 154 SHA256 d0467d804d4aa57be79b7e3f4935038f37423d6893caf05f91336ca908e0ade2
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  o0.xyz = r0.xyz;
  r0.x = cmp(r0.w < 0);
  if (r0.x != 0) discard;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(0,0,0,1);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 150 SHA256 1b5d4ce2b8286aa6dcbdd6bf1a57c9c948205cbfd4841d466d515727e9f05c93
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  o0.xyz = r0.xyz;
  r0.x = cmp(r0.w < 0);
  if (r0.x != 0) discard;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(1,1,1,1);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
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
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  o0.xyz = r0.xyz;
  r0.x = cmp(r0.w < 0);
  if (r0.x != 0) discard;
  o0.w = 1;
  o1.xyzw = float4(0,0,0,0);
  o2.xyz = v2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(1,1,1,1);
  return;
}
#endif
ENDHLSL
}
}
Fallback Off
}
