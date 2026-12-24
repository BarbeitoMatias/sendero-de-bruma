Shader "EasyRoads3D/ER Edit Mode Surface" {
    Properties {
		_Color ("Color", Color) = (1,1,1,1)
		[Space] [Space] [Header(Active State)] [Space] [Toggle] _Show ("Show Surfaces", Range(0, 1)) = 1
		[Space] [Space] [Header(Terrain Z Fighting Offset)] [Space] _OffsetFactor ("Offset Factor", Range(0, -10)) = -1
		_OffsetUnit ("Offset Unit", Range(0, -10)) = -1
		[Space] [HideInInspector] __dirty ("", Float) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 200

Tags { "IgnoreProjector"="true" "Queue"="AlphaTest+2450" "RenderType"="Transparent" }
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardBase" "Queue"="AlphaTest+2450" "RenderType"="Transparent" "ShadowSupport"="true" }
Cull Back
ZWrite On
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset [_OffsetFactor], [_OffsetUnit]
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
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 unity_MatrixVP;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float4 unity_WorldTransformParams;
float4 unity_LightmapST;
float4 _ProjectionParams;
float4 unity_4LightPosX0;
float4 unity_4LightPosY0;
float4 unity_4LightPosZ0;
float4 unity_4LightAtten0;
float4 unity_LightColor[8];
float4 _LightColor0;
float4 _Color;
float _Show;
float3 _WorldSpaceCameraPos;
float4 _WorldSpaceLightPos0;
float4 unity_OcclusionMaskSelector;
float4 unity_ProbeVolumeParams;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
float4x4 unity_ProbeVolumeWorldToObject;
float4 unity_SpecCube0_BoxMax;
float4 unity_SpecCube0_BoxMin;
float4 unity_SpecCube0_ProbePosition;
float4 unity_SpecCube0_HDR;
float4 unity_SpecCube1_BoxMax;
float4 unity_SpecCube1_BoxMin;
float4 unity_SpecCube1_ProbePosition;
float4 unity_SpecCube1_HDR;
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;
float4x4 unity_MatrixV;
float4 _LightShadowData;
float4 unity_ShadowFadeCenterAndType;
float4 unity_FogColor;
float4 unity_FogParams;

#if defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 27 SHA256 632399cf9a04042d19345c2ac05f2b3f6369311e1a33cbd10f4ef2d8d1201b67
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o1.xyz = r1.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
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
  o5.y = r2.x;
  o5.z = r1.x;
  o5.x = r0.z;
  o6.x = r0.x;
  o7.x = r0.y;
  o6.z = r1.y;
  o7.z = r1.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 15 SHA256 04dfa99561c05a5e3993b851c2af9a03abf5905166c744637d50abf3db5f7004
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o1.xyz = r1.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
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
  o5.y = r2.x;
  o5.z = r1.x;
  o5.x = r0.z;
  o6.x = r0.x;
  o7.x = r0.y;
  o6.z = r1.y;
  o7.z = r1.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 23 SHA256 230826369ad3ae84d3023ee7cd81766b6730309257c6c9a03c97013b19adf4f2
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  o4.xyzw = float4(0,0,0,0);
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
  o5.y = r2.x;
  o5.z = r0.x;
  o5.x = r1.z;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.y;
  o7.z = r0.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 26 SHA256 632399cf9a04042d19345c2ac05f2b3f6369311e1a33cbd10f4ef2d8d1201b67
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o1.xyz = r1.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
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
  o5.y = r2.x;
  o5.z = r1.x;
  o5.x = r0.z;
  o6.x = r0.x;
  o7.x = r0.y;
  o6.z = r1.y;
  o7.z = r1.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 31 SHA256 ce6a086f276d448536847fb83971596b5f4d1c92eca6262bea5c68e826e9d694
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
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
  p1.x = r1.z;
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o1.xyz = r2.xyz;
  o2.xyz = r0.xyz;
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
  o3.xyz = r0.xyz * r3.xyz + r2.xyz;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r0.w = 0.5 * r0.x;
  r0.xz = float2(0.5,0.5) * r1.xw;
  o4.zw = r1.zw;
  o4.xy = r0.xw + r0.zz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 11 SHA256 d583a903289e7ba339c88bced201441438647c9756e0288492b659092de172b8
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  o4.xyzw = float4(0,0,0,0);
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
  o5.y = r2.x;
  o5.z = r0.x;
  o5.x = r1.z;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.y;
  o7.z = r0.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 14 SHA256 04dfa99561c05a5e3993b851c2af9a03abf5905166c744637d50abf3db5f7004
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o1.xyz = r1.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r2.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r2.xw + r2.zz;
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
  o5.y = r2.x;
  o5.z = r1.x;
  o5.x = r0.z;
  o6.x = r0.x;
  o7.x = r0.y;
  o6.z = r1.y;
  o7.z = r1.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 19 SHA256 d67e2ffc4d410bf0940271aac4fc9573dd869ac6d6f22b9322711dd3d87ea080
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
  out float4 o4 : TEXCOORD4,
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
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  o1.xyz = r2.xyz;
  o2.xyz = r0.xyz;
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
  o3.xyz = r0.xyz * r3.xyz + r2.xyz;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r0.w = 0.5 * r0.x;
  r0.xz = float2(0.5,0.5) * r1.xw;
  o4.zw = r1.zw;
  o4.xy = r0.xw + r0.zz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 22 SHA256 230826369ad3ae84d3023ee7cd81766b6730309257c6c9a03c97013b19adf4f2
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  o4.xyzw = float4(0,0,0,0);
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
  o5.y = r2.x;
  o5.z = r0.x;
  o5.x = r1.z;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.y;
  o7.z = r0.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 25 SHA256 c30649f96f29f22b3efde78b3f850fb43af10a1e2c1a8f300643d3fe27ef4f89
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o1.xyz = r1.xyz;
  r1.w = r1.y * r1.y;
  r1.w = r1.x * r1.x + -r1.w;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r1.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r1.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r1.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  o3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 29 SHA256 ec69b600b9a67b0e0f6abb38d4a98170043840e80489fc40be73373d960a4bb9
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5)
{
  float4 r0,r1,r2,r3,r4;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  o1.xyz = r1.xyz;
  o2.xyz = r0.xyz;
  r2.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r3.xyzw * r1.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r3.xyzw = r2.xyzw * r2.xyzw + r3.xyzw;
  r2.xyzw = r2.xyzw * r1.xxxx + r4.xyzw;
  r2.xyzw = r0.xyzw * r1.zzzz + r2.xyzw;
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
  r2.xyz = r0.xyz * float3(0.305306017,0.305306017,0.305306017) + float3(0.682171106,0.682171106,0.682171106);
  r2.xyz = r0.xyz * r2.xyz + float3(0.0125228781,0.0125228781,0.0125228781);
  r0.w = r1.y * r1.y;
  r0.w = r1.x * r1.x + -r0.w;
  r1.xyzw = r1.xyzz * r1.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  o3.xyz = r0.xyz * r2.xyz + r1.xyz;
  o4.xyzw = float4(0,0,0,0);
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 30 SHA256 653416b35d6e1a607b7e4700c08c3d1a75f21951c5bffea7286d7ce465700d6e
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  p1.x = r0.z;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 10 SHA256 d583a903289e7ba339c88bced201441438647c9756e0288492b659092de172b8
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5,
  out float4 o6 : TEXCOORD6,
  out float3 o7 : TEXCOORD7)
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  o3.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o3.zw = float2(0,0);
  o4.xyzw = float4(0,0,0,0);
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
  o5.y = r2.x;
  o5.z = r0.x;
  o5.x = r1.z;
  o6.x = r1.x;
  o7.x = r1.y;
  o6.z = r0.y;
  o7.z = r0.z;
  o6.y = r2.y;
  o7.y = r2.z;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 13 SHA256 21da6772e9777bddb9803188878f7038b6a341a4549849adb16c7569488ca420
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o1.xyz = r1.xyz;
  r1.w = r1.y * r1.y;
  r1.w = r1.x * r1.x + -r1.w;
  r2.xyzw = r1.xyzz * r1.yzzx;
  r1.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r1.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r1.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  o3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r1.xyz;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o4.zw = r0.zw;
  o4.xy = r1.xw + r1.zz;
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 17 SHA256 e6c676072f6ff129e8baac2c2d83998e8acb2d6ff6e5cf9cdb80ab3177afc2fc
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5)
{
  float4 r0,r1,r2,r3,r4;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  o1.xyz = r1.xyz;
  o2.xyz = r0.xyz;
  r2.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r3.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r0.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r4.xyzw = r3.xyzw * r1.yyyy;
  r3.xyzw = r3.xyzw * r3.xyzw;
  r3.xyzw = r2.xyzw * r2.xyzw + r3.xyzw;
  r2.xyzw = r2.xyzw * r1.xxxx + r4.xyzw;
  r2.xyzw = r0.xyzw * r1.zzzz + r2.xyzw;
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
  r2.xyz = r0.xyz * float3(0.305306017,0.305306017,0.305306017) + float3(0.682171106,0.682171106,0.682171106);
  r2.xyz = r0.xyz * r2.xyz + float3(0.0125228781,0.0125228781,0.0125228781);
  r0.w = r1.y * r1.y;
  r0.w = r1.x * r1.x + -r0.w;
  r1.xyzw = r1.xyzz * r1.yzzx;
  r3.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r3.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r3.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  r1.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r3.xyz;
  o3.xyz = r0.xyz * r2.xyz + r1.xyz;
  o4.xyzw = float4(0,0,0,0);
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 18 SHA256 01965ae139ce8b669f71ac924a610960bfd5196f7ef9f8fbad6a4bc1862568ae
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
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 21 SHA256 4d14c124f8670b574365e1499fb95a5aa207092cbce00816b31b0bf2b8605ad1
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5)
{
  float4 r0,r1;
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
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  r0.w = r0.y * r0.y;
  r0.w = r0.x * r0.x + -r0.w;
  r1.xyzw = r0.xyzz * r0.yzzx;
  r0.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r0.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r0.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  o3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 24 SHA256 653416b35d6e1a607b7e4700c08c3d1a75f21951c5bffea7286d7ce465700d6e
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  p1.x = r0.z;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 28 SHA256 03dcd0e4e7e90b1b179c70e481dff20259648844cb6ce8b6e4258a8fb2ed2b28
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 9 SHA256 50fd20f7cf1f426cffaba7052e14a1176981c7a7b634c6d828e2d647fa9ae53a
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
  out float4 o4 : TEXCOORD4,
  out float4 o5 : TEXCOORD5)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  r0.w = r0.y * r0.y;
  r0.w = r0.x * r0.x + -r0.w;
  r1.xyzw = r0.xyzz * r0.yzzx;
  r0.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r0.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r0.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  o3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  o5.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 12 SHA256 01965ae139ce8b669f71ac924a610960bfd5196f7ef9f8fbad6a4bc1862568ae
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
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
// Original program 16 SHA256 7627b9fe03f1eac871d7a180773bff1526d83d31f6fd65aabda39ab4a3754eae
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
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 20 SHA256 03dcd0e4e7e90b1b179c70e481dff20259648844cb6ce8b6e4258a8fb2ed2b28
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
  out float p1 : TEXCOORD3,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(VERTEXLIGHT_ON)
// Original program 8 SHA256 7627b9fe03f1eac871d7a180773bff1526d83d31f6fd65aabda39ab4a3754eae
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
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  o4.xyzw = float4(0,0,0,0);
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
  out float4 o3 : TEXCOORD4,
  out float4 o4 : TEXCOORD5)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  o4.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 63 SHA256 31a23321794014b129daa49ae8242f54e296de7b12aeefeb50f0a551843c3441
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = v4.xy / v4.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.xy).xyzw;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.yzw = v1.xyz * -r1.www + -r1.xyz;
  r3.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r3.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r3.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r3.xyz);
  r3.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r3.x = dot(r3.xyz, r3.xyz);
  r3.x = sqrt(r3.x);
  r3.x = r3.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.x = 1 + -r2.x;
  r1.w = r1.w * r3.x + r2.x;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = 0.25 * r4.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.x, r1.w);
    r4.x = min(r1.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r7.xyz = v1.xyz;
    r7.w = 1;
    r5.x = dot(r5.xyzw, r7.xyzw);
    r5.y = dot(r6.xyzw, r7.xyzw);
    r5.z = dot(r4.xyzw, r7.xyzw);
  } else {
    r4.xyz = v1.xyz;
    r4.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r4.xyzw = v1.xyzz * v1.yzzx;
  r6.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r4.xyzw);
  r6.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r4.xyzw);
  r6.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r4.xyzw);
  r1.w = v1.y * v1.y;
  r1.w = v1.x * v1.x + -r1.w;
  r4.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r6.xyz;
  r4.xyz = r5.xyz + r4.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r5.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r6.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r6.xyz = float3(-0.5,-0.5,-0.5) + r6.xyz;
  r1.w = dot(v1.xyz, r6.xyz);
  r1.w = 0.5 + r1.w;
  r5.xyz = r5.xyz * r1.www;
  r1.w = max(9.99999975e-005, r6.w);
  r5.xyz = r5.xyz / r1.www;
  r4.xyz = r5.xyz + r4.xyz;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 55 SHA256 ea80a90701d2c9b083541f9660ab95aea7ea3dc89c8f9d87427c7b1f6b439757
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = v4.xy / v4.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.xy).xyzw;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.yzw = v1.xyz * -r1.www + -r1.xyz;
  r3.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r3.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r3.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r3.xyz);
  r3.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r3.x = dot(r3.xyz, r3.xyz);
  r3.x = sqrt(r3.x);
  r3.x = r3.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.x = 1 + -r2.x;
  r1.w = r1.w * r3.x + r2.x;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = 0.25 * r4.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.x, r1.w);
    r4.x = min(r1.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r7.xyz = v1.xyz;
    r7.w = 1;
    r5.x = dot(r5.xyzw, r7.xyzw);
    r5.y = dot(r6.xyzw, r7.xyzw);
    r5.z = dot(r4.xyzw, r7.xyzw);
  } else {
    r4.xyz = v1.xyz;
    r4.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r4.xyzw = v1.xyzz * v1.yzzx;
  r6.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r4.xyzw);
  r6.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r4.xyzw);
  r6.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r4.xyzw);
  r1.w = v1.y * v1.y;
  r1.w = v1.x * v1.x + -r1.w;
  r4.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r6.xyz;
  r4.xyz = r5.xyz + r4.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r5.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r6.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r6.xyz = float3(-0.5,-0.5,-0.5) + r6.xyz;
  r1.w = dot(v1.xyz, r6.xyz);
  r1.w = 0.5 + r1.w;
  r5.xyz = r5.xyz * r1.www;
  r1.w = max(9.99999975e-005, r6.w);
  r5.xyz = r5.xyz / r1.www;
  r4.xyz = r5.xyz + r4.xyz;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 59 SHA256 ff5bf1a8239dca0bb4b60f7d83dd60ea86b3542d40c753325a47348d828bac2a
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.xyz = v1.xyz * -r1.www + -r1.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r1.www ? r3.xyz : v2.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r1.w = 0.25 * r3.y;
    r2.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.w, r1.w);
    r3.x = min(r1.w, r3.y);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
    r5.xyz = float3(0.25,0,0) + r3.xzw;
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
    r3.xyz = float3(0.5,0,0) + r3.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r6.xyz = v1.xyz;
    r6.w = 1;
    r4.x = dot(r4.xyzw, r6.xyzw);
    r4.y = dot(r5.xyzw, r6.xyzw);
    r4.z = dot(r3.xyzw, r6.xyzw);
  } else {
    r3.xyz = v1.xyz;
    r3.w = 1;
    r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r3.xyzw);
    r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r3.xyzw);
    r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r3.xyzw);
  }
  r3.xyzw = v1.xyzz * v1.yzzx;
  r5.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r3.xyzw);
  r5.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r3.xyzw);
  r5.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r3.xyzw);
  r1.w = v1.y * v1.y;
  r1.w = v1.x * v1.x + -r1.w;
  r3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r5.xyz;
  r3.xyz = r4.xyz + r3.xyz;
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r3.xyz = log2(r3.xyz);
  r3.xyz = float3(0.416666657,0.416666657,0.416666657) * r3.xyz;
  r3.xyz = exp2(r3.xyz);
  r3.xyz = r3.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r4.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyz = float3(-0.5,-0.5,-0.5) + r5.xyz;
  r1.w = dot(v1.xyz, r5.xyz);
  r1.w = 0.5 + r1.w;
  r4.xyz = r4.xyz * r1.www;
  r1.w = max(9.99999975e-005, r5.w);
  r4.xyz = r4.xyz / r1.www;
  r3.xyz = r4.xyz + r3.xyz;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.yyy + r3.xyz;
  r0.yzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.zzz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 62 SHA256 6a441d13a1519bba921063a0139946aaa48c65a6b53e5acc32069e38f8764c62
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = v4.xy / v4.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.xy).xyzw;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.yzw = v1.xyz * -r1.www + -r1.xyz;
  r3.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r3.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r3.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r3.xyz);
  r3.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r3.x = dot(r3.xyz, r3.xyz);
  r3.x = sqrt(r3.x);
  r3.x = r3.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.x = 1 + -r2.x;
  r1.w = r1.w * r3.x + r2.x;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r4.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyz = float3(-0.5,-0.5,-0.5) + r5.xyz;
  r1.w = dot(v1.xyz, r5.xyz);
  r1.w = 0.5 + r1.w;
  r4.xyz = r4.xyz * r1.www;
  r1.w = max(9.99999975e-005, r5.w);
  r4.xyz = r4.xyz / r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 51 SHA256 36a445334bd81b95861772f59829fab4e9cb4e692509a9be0570954a213797e5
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.xyz = v1.xyz * -r1.www + -r1.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r1.www ? r3.xyz : v2.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r1.w = 0.25 * r3.y;
    r2.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.w, r1.w);
    r3.x = min(r1.w, r3.y);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
    r5.xyz = float3(0.25,0,0) + r3.xzw;
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
    r3.xyz = float3(0.5,0,0) + r3.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r6.xyz = v1.xyz;
    r6.w = 1;
    r4.x = dot(r4.xyzw, r6.xyzw);
    r4.y = dot(r5.xyzw, r6.xyzw);
    r4.z = dot(r3.xyzw, r6.xyzw);
  } else {
    r3.xyz = v1.xyz;
    r3.w = 1;
    r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r3.xyzw);
    r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r3.xyzw);
    r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r3.xyzw);
  }
  r3.xyzw = v1.xyzz * v1.yzzx;
  r5.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r3.xyzw);
  r5.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r3.xyzw);
  r5.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r3.xyzw);
  r1.w = v1.y * v1.y;
  r1.w = v1.x * v1.x + -r1.w;
  r3.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r1.www + r5.xyz;
  r3.xyz = r4.xyz + r3.xyz;
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r3.xyz = log2(r3.xyz);
  r3.xyz = float3(0.416666657,0.416666657,0.416666657) * r3.xyz;
  r3.xyz = exp2(r3.xyz);
  r3.xyz = r3.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r4.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyz = float3(-0.5,-0.5,-0.5) + r5.xyz;
  r1.w = dot(v1.xyz, r5.xyz);
  r1.w = 0.5 + r1.w;
  r4.xyz = r4.xyz * r1.www;
  r1.w = max(9.99999975e-005, r5.w);
  r4.xyz = r4.xyz / r1.www;
  r3.xyz = r4.xyz + r3.xyz;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.yyy + r3.xyz;
  r0.yzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.zzz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 54 SHA256 2929d46ee44fdc2ca7c432a4f7a5133b3c585dc40fac67498e3171b6d46bd951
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = v4.xy / v4.ww;
  r2.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.xy).xyzw;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.yzw = v1.xyz * -r1.www + -r1.xyz;
  r3.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r3.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r3.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r3.xyz);
  r3.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r3.x = dot(r3.xyz, r3.xyz);
  r3.x = sqrt(r3.x);
  r3.x = r3.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.x = 1 + -r2.x;
  r1.w = r1.w * r3.x + r2.x;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r4.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r5.xyz = float3(-0.5,-0.5,-0.5) + r5.xyz;
  r1.w = dot(v1.xyz, r5.xyz);
  r1.w = 0.5 + r1.w;
  r4.xyz = r4.xyz * r1.www;
  r1.w = max(9.99999975e-005, r5.w);
  r4.xyz = r4.xyz / r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 58 SHA256 07217f824e02032e62174c133515158924bbb73e59aae9748e592cdc2aa153c3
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.xyz = v1.xyz * -r1.www + -r1.xyz;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r4.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r4.xyz = float3(-0.5,-0.5,-0.5) + r4.xyz;
  r1.w = dot(v1.xyz, r4.xyz);
  r1.w = 0.5 + r1.w;
  r3.xyz = r3.xyz * r1.www;
  r1.w = max(9.99999975e-005, r4.w);
  r3.xyz = r3.xyz / r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.yyy + r3.xyz;
  r0.yzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.zzz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 61 SHA256 443034bdb41b0b35ec370cbdec48a3059e6c086f3ec351b2a845e66efc0765a5
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r2.yzw = r2.yyy ? r3.xyz : v2.xyz;
    r2.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.yzw;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.yzw;
    r2.y = r3.y * 0.25 + 0.75;
    r2.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r2.y, r2.z);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r2.y = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.zw = v4.xy / v4.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.zw).xyzw;
  r2.y = -r3.x + r2.y;
  r1.w = r1.w * r2.y + r3.x;
  r2.y = dot(-r1.xyz, v1.xyz);
  r2.y = r2.y + r2.y;
  r2.yzw = v1.xyz * -r2.yyy + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  if (r2.x != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = 0.25 * r4.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.x, r1.w);
    r4.x = min(r1.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r7.xyz = v1.xyz;
    r7.w = 1;
    r5.x = dot(r5.xyzw, r7.xyzw);
    r5.y = dot(r6.xyzw, r7.xyzw);
    r5.z = dot(r4.xyzw, r7.xyzw);
  } else {
    r4.xyz = v1.xyz;
    r4.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r4.xyz = v3.xyz + r5.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 50 SHA256 5f1f63de663e0ddbe5e592153b727122b0771d461ff9f81f3c08bd58da52d138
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
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  float3 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = dot(-r1.xyz, v1.xyz);
  r1.w = r1.w + r1.w;
  r2.xyz = v1.xyz * -r1.www + -r1.xyz;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r4.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v3.xy).xyzw;
  r4.xyz = float3(-0.5,-0.5,-0.5) + r4.xyz;
  r1.w = dot(v1.xyz, r4.xyz);
  r1.w = 0.5 + r1.w;
  r3.xyz = r3.xyz * r1.www;
  r1.w = max(9.99999975e-005, r4.w);
  r3.xyz = r3.xyz / r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.yyy + r3.xyz;
  r0.yzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.zzz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 53 SHA256 2de2ed65857dee1122d9ace7d50469d3c6a23b140ae6e935f0386801dfd9d8a7
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r2.yzw = r2.yyy ? r3.xyz : v2.xyz;
    r2.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.yzw;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.yzw;
    r2.y = r3.y * 0.25 + 0.75;
    r2.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r2.y, r2.z);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r2.y = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.zw = v4.xy / v4.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.zw).xyzw;
  r2.y = -r3.x + r2.y;
  r1.w = r1.w * r2.y + r3.x;
  r2.y = dot(-r1.xyz, v1.xyz);
  r2.y = r2.y + r2.y;
  r2.yzw = v1.xyz * -r2.yyy + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  if (r2.x != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = 0.25 * r4.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.x, r1.w);
    r4.x = min(r1.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r7.xyz = v1.xyz;
    r7.w = 1;
    r5.x = dot(r5.xyzw, r7.xyzw);
    r5.y = dot(r6.xyzw, r7.xyzw);
    r5.z = dot(r4.xyzw, r7.xyzw);
  } else {
    r4.xyz = v1.xyz;
    r4.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r4.xyz = v3.xyz + r5.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 57 SHA256 41709b89a2786bfba1eb6f218d496b7826340d6572a8210d1e47793d75a64c18
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD4,
  float4 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.x, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = dot(-r1.xyz, v1.xyz);
  r2.y = r2.y + r2.y;
  r2.yzw = v1.xyz * -r2.yyy + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.xxx;
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = 0.25 * r4.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.x, r1.w);
    r4.x = min(r1.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r7.xyz = v1.xyz;
    r7.w = 1;
    r5.x = dot(r5.xyzw, r7.xyzw);
    r5.y = dot(r6.xyzw, r7.xyzw);
    r5.z = dot(r4.xyzw, r7.xyzw);
  } else {
    r4.xyz = v1.xyz;
    r4.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r4.xyz = v3.xyz + r5.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 60 SHA256 b268ef94ffa35fcf9d8e332b2263fc362b38779967f031c57f904d63801d3b2e
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD4,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.x, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yz = v3.xy / v3.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.yz).xyzw;
  r2.x = -r3.x + r2.x;
  r1.w = r1.w * r2.x + r3.x;
  r2.x = dot(-r1.xyz, v1.xyz);
  r2.x = r2.x + r2.x;
  r2.xyz = v1.xyz * -r2.xxx + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 49 SHA256 da22da2713606518183d99cd1549fe5d54dc8f0af043c98f6aa347faad0a88b4
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v5 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.x, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = dot(-r1.xyz, v1.xyz);
  r2.y = r2.y + r2.y;
  r2.yzw = v1.xyz * -r2.yyy + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.xxx;
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = 0.25 * r4.y;
    r2.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.w = max(r2.x, r1.w);
    r4.x = min(r1.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r7.xyz = v1.xyz;
    r7.w = 1;
    r5.x = dot(r5.xyzw, r7.xyzw);
    r5.y = dot(r6.xyzw, r7.xyzw);
    r5.z = dot(r4.xyzw, r7.xyzw);
  } else {
    r4.xyz = v1.xyz;
    r4.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r4.xyz = v3.xyz + r5.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.yzw, r2.yzw);
    r1.w = rsqrt(r1.w);
    r5.xyz = r2.yzw * r1.www;
    r6.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r5.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r7.xyz = r7.xyz / r5.xyz;
    r8.xyz = cmp(float3(0,0,0) < r5.xyz);
    r6.xyz = r8.xyz ? r6.xyz : r7.xyz;
    r1.w = min(r6.x, r6.y);
    r1.w = min(r1.w, r6.z);
    r6.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r5.xyz = r5.xyz * r1.www + r6.xyz;
  } else {
    r5.xyz = r2.yzw;
  }
  r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6).xyzw;
  r1.w = -1 + r5.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r6.xyz = r1.www * r5.xyz;
  r2.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.x != 0) {
    r2.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.x != 0) {
      r2.x = dot(r2.yzw, r2.yzw);
      r2.x = rsqrt(r2.x);
      r7.xyz = r2.yzw * r2.xxx;
      r8.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r7.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r9.xyz = r9.xyz / r7.xyz;
      r10.xyz = cmp(float3(0,0,0) < r7.xyz);
      r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
      r2.x = min(r8.x, r8.y);
      r2.x = min(r2.x, r8.z);
      r8.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.yzw = r7.xyz * r2.xxx + r8.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.yzw, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r5.xyz = r1.www * r5.xyz + -r2.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy + r4.xyz;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r6.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
// Original program 52 SHA256 541de7dc4cbfd907c44a526a280bc1aecfb0bf95477c2adfa81067dbd512ffe0
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v3 : TEXCOORD4,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.x, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yz = v3.xy / v3.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.yz).xyzw;
  r2.x = -r3.x + r2.x;
  r1.w = r1.w * r2.x + r3.x;
  r2.x = dot(-r1.xyz, v1.xyz);
  r2.x = r2.x + r2.x;
  r2.xyz = v1.xyz * -r2.xxx + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 56 SHA256 0f508487bb9dd155380b3d1c0bd39f2e676b7c6a385700e603e877310a93ad37
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD3,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD4,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r1.www ? r2.xyz : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r1.w = r2.y * 0.25 + 0.75;
    r2.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r2.y, r1.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.x = dot(-r1.xyz, v1.xyz);
  r2.x = r2.x + r2.x;
  r2.xyz = v1.xyz * -r2.xxx + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  r0.xyz = r1.xzw * r0.www + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRLIGHTMAP_COMBINED) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN)
// Original program 48 SHA256 5c44e34f8260223f0cbe8f04fba59f9eff81c1ab6de26a83a6a35945dda9f878
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v3 : TEXCOORD4,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r1.www ? r2.xyz : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r1.w = r2.y * 0.25 + 0.75;
    r2.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r2.y, r1.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.x = dot(-r1.xyz, v1.xyz);
  r2.x = r2.x + r2.x;
  r2.xyz = v1.xyz * -r2.xxx + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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
  float4 v3 : TEXCOORD4,
  float4 v4 : TEXCOORD5,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r1.www ? r2.xyz : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r1.w = r2.y * 0.25 + 0.75;
    r2.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r2.y, r1.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.x = dot(-r1.xyz, v1.xyz);
  r2.x = r2.x + r2.x;
  r2.xyz = v1.xyz * -r2.xxx + -r1.xyz;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r2.xyz, r2.xyz);
    r1.w = rsqrt(r1.w);
    r4.xyz = r2.xyz * r1.www;
    r5.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -v2.xyz;
    r5.xyz = r5.xyz / r4.xyz;
    r6.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -v2.xyz;
    r6.xyz = r6.xyz / r4.xyz;
    r7.xyz = cmp(float3(0,0,0) < r4.xyz);
    r5.xyz = r7.xyz ? r5.xyz : r6.xyz;
    r1.w = min(r5.x, r5.y);
    r1.w = min(r1.w, r5.z);
    r5.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + v2.xyz;
    r4.xyz = r4.xyz * r1.www + r5.xyz;
  } else {
    r4.xyz = r2.xyz;
  }
  r4.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r4.xyz, 6).xyzw;
  r1.w = -1 + r4.w;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r1.w + 1;
  r1.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r1.w;
  r5.xyz = r1.www * r4.xyz;
  r2.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r2.w != 0) {
    r2.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r2.w != 0) {
      r2.w = dot(r2.xyz, r2.xyz);
      r2.w = rsqrt(r2.w);
      r6.xyz = r2.xyz * r2.www;
      r7.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -v2.xyz;
      r7.xyz = r7.xyz / r6.xyz;
      r8.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -v2.xyz;
      r8.xyz = r8.xyz / r6.xyz;
      r9.xyz = cmp(float3(0,0,0) < r6.xyz);
      r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
      r2.w = min(r7.x, r7.y);
      r2.w = min(r2.w, r7.z);
      r7.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + v2.xyz;
      r2.xyz = r6.xyz * r2.www + r7.xyz;
    }
    r2.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r2.xyz, 6).xyzw;
    r2.w = -1 + r2.w;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r2.w + 1;
    r2.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r2.w;
    r2.xyz = r2.www * r2.xyz;
    r4.xyz = r1.www * r4.xyz + -r2.xyz;
    r5.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r4.xyz + r2.xyz;
  }
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r1.xyz);
  r1.x = saturate(dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xzw = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r2.x = r0.x * r0.x;
  r2.x = r2.x * r2.x;
  r0.x = r2.x * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xzw + r0.xyz;
  r1.xzw = float3(0.720000029,0.720000029,0.720000029) * r5.xyz;
  r0.w = r1.y * -2.98023224e-008 + 0.220916301;
  o0.xyz = r1.xzw * r0.www + r0.xyz;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardAdd" "Queue"="AlphaTest+2450" "RenderType"="Transparent" "ShadowSupport"="true" }
Cull Back
ZWrite Off
ZTest LEqual
Blend One One
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset [_OffsetFactor], [_OffsetUnit]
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
#pragma multi_compile __ SHADOWS_CUBE
#pragma multi_compile __ SHADOWS_DEPTH
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ SHADOWS_SOFT
#pragma multi_compile __ SPOT
float4x4 unity_WorldToLight;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 unity_MatrixVP;
float4 _ProjectionParams;
float4 _LightColor0;
float4 _Color;
float _Show;
float3 _WorldSpaceCameraPos;
float4 _WorldSpaceLightPos0;
float4 unity_OcclusionMaskSelector;
float4 unity_ProbeVolumeParams;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
float4x4 unity_ProbeVolumeWorldToObject;
float4x4 unity_MatrixV;
float4 _LightShadowData;
float4 unity_ShadowFadeCenterAndType;
float4x4 unity_WorldToShadow[4];
float4 _ShadowMapTexture_TexelSize;
float4 _LightProjectionParams;
float4 _LightPositionRange;
float4 unity_FogParams;

#if !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 86 SHA256 d1eb36117d15493a1250180cb96042fcc863cdcad1518facde70bbc96d0c496c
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 90 SHA256 fc54f34d54f987f5d19aebb60981332c119563c964463fe506df7bdb43007596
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 92 SHA256 fc54f34d54f987f5d19aebb60981332c119563c964463fe506df7bdb43007596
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 73 SHA256 1316edf3c2bc9810fb60e233f0f073d51c4fb0a064d1fad1bab6846ae791e021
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 77 SHA256 709c8ead541485caa808907ef7f26e489a8825dcc3a568888ea44ffba91e135e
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 79 SHA256 709c8ead541485caa808907ef7f26e489a8825dcc3a568888ea44ffba91e135e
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 85 SHA256 cadcb60c2db476e9ae2438766c19855df5b460e831d555e9d1de34ee1f336de3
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 87 SHA256 5a5c859e4ada4aef8874c19723500a4fca8f47a5a1bb2feacb307b3650ba8f50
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  p1.x = r0.z;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 88 SHA256 4af66f20460360e1aebe427042046374bdf1df84d24035621e818dbec76d6317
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
  out float2 o3 : TEXCOORD2,
  out float p3 : TEXCOORD4,
  out float4 o4 : TEXCOORD3)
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
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o1.xyz = r2.xyz * r2.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r2.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r0.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r0.xx + r2.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r0.zz + r0.xy;
  o3.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r0.ww + r0.xy;
  p3.x = r1.z;
  o4.zw = r1.zw;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r1.xz = float2(0.5,0.5) * r1.xw;
  r1.w = 0.5 * r0.x;
  o4.xy = r1.xw + r1.zz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 89 SHA256 fc54f34d54f987f5d19aebb60981332c119563c964463fe506df7bdb43007596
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 91 SHA256 fc54f34d54f987f5d19aebb60981332c119563c964463fe506df7bdb43007596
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 72 SHA256 17f0dd6d720bfbdcd200a7428ab2a36db3b2ab39af0944cbdafd97adc1b2a447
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 74 SHA256 18feb32c5fd3b6e3c89060925a20e150b6157f649bfbb0d4ac30e9c0b6832c53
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
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  r0.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r0.y;
  r1.xzw = float3(0.5,0.5,0.5) * r0.xwy;
  o3.zw = r0.zw;
  o3.xy = r1.xw + r1.zz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 75 SHA256 6a1531f121cb489f10b465ab3c77c0290c7fb3b6d8ac4435d473a246bf5000bd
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
  r2.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r2.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r2.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  o1.xyz = r2.xyz * r2.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r2.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r0.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r0.xx + r2.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r0.zz + r0.xy;
  o3.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r0.ww + r0.xy;
  r0.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x * r1.y;
  r0.w = 0.5 * r0.x;
  r0.xz = float2(0.5,0.5) * r1.xw;
  o4.zw = r1.zw;
  o4.xy = r0.xw + r0.zz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 76 SHA256 709c8ead541485caa808907ef7f26e489a8825dcc3a568888ea44ffba91e135e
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 78 SHA256 709c8ead541485caa808907ef7f26e489a8825dcc3a568888ea44ffba91e135e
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 80 SHA256 fc54f34d54f987f5d19aebb60981332c119563c964463fe506df7bdb43007596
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 81 SHA256 ace847fb7c8bc279b768577ccb5e724b39e91e1fe2b2af19e5281091fea0a3cd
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 82 SHA256 cadcb60c2db476e9ae2438766c19855df5b460e831d555e9d1de34ee1f336de3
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 83 SHA256 fc54f34d54f987f5d19aebb60981332c119563c964463fe506df7bdb43007596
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
  out float p1 : TEXCOORD4,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3)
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
  p1.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 84 SHA256 66252b1e47b0bf34c301726547902f6ecd0f532eac931cd3c64afefc1f6beac0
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
  out float2 o3 : TEXCOORD2,
  out float p3 : TEXCOORD4,
  out float4 o4 : TEXCOORD3)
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
  p3.x = r1.z;
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r0.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r0.xx + r1.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r0.zz + r0.xy;
  o3.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r0.ww + r0.xy;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 67 SHA256 709c8ead541485caa808907ef7f26e489a8825dcc3a568888ea44ffba91e135e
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 68 SHA256 2ac9dda587a8068e812d24c257ca8788fbdc65e6988e3cfb33269336b6e4803a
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
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 69 SHA256 17f0dd6d720bfbdcd200a7428ab2a36db3b2ab39af0944cbdafd97adc1b2a447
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw * r0.wwww + r1.xyzw;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 70 SHA256 709c8ead541485caa808907ef7f26e489a8825dcc3a568888ea44ffba91e135e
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 71 SHA256 f81d5d761eeb9e27e42dc55dae747cd8fdb9d4ccff169f233a2d15f435442db1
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * r0.yy;
  r0.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * r0.xx + r1.xy;
  r0.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * r0.zz + r0.xy;
  o3.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy * r0.ww + r0.xy;
  o4.xyzw = float4(0,0,0,0);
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
  out float4 o4 : TEXCOORD3)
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  o1.xyz = r1.xyz * r1.www;
  o2.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r0.xyzw;
  r1.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * r0.yyy;
  r1.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * r0.xxx + r1.xyz;
  r0.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * r0.zzz + r1.xyz;
  o3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz * r0.www + r0.xyz;
  o4.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 132 SHA256 77b79e563cfdbb92981f5e94901cb82c5431f4bae3c8a8df16ff887dceb14073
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v2.yyyy;
  r4.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v2.xxxx + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v2.zzzz + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r4.xyzw;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r5.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v2.yyyy;
    r5.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v2.xxxx + r5.xyzw;
    r5.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v2.zzzz + r5.xyzw;
    r5.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r5.xyzw;
    r2.yzw = r5.xyz / r5.www;
    r5.xy = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r5.xy = floor(r5.xy);
    r2.yz = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r5.xy;
    r6.xyzw = float4(0.5,1,0.5,1) + r2.yyzz;
    r7.xw = r6.xz * r6.xz;
    r5.zw = r7.xw * float2(0.5,0.5) + -r2.yz;
    r6.xz = float2(1,1) + -r2.yz;
    r8.xy = min(float2(0,0), r2.yz);
    r6.xz = -r8.xy * r8.xy + r6.xz;
    r2.yz = max(float2(0,0), r2.yz);
    r2.yz = -r2.yz * r2.yz + r6.yw;
    r8.x = r5.z;
    r8.y = r6.x;
    r8.z = r2.y;
    r8.w = r7.x;
    r8.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r8.xyzw;
    r7.x = r5.w;
    r7.y = r6.z;
    r7.z = r2.z;
    r6.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r7.xyzw;
    r7.xyzw = r8.xzxz + r8.ywyw;
    r9.xyzw = r6.xxzz + r6.yyww;
    r2.yz = r8.yw / r7.zw;
    r2.yz = float2(-1.5,0.5) + r2.yz;
    r5.zw = r6.yw / r9.yw;
    r5.zw = float2(-1.5,0.5) + r5.zw;
    r6.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r2.yz;
    r6.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r5.zw;
    r7.xyzw = r9.xyzw * r7.xyzw;
    r8.xyzw = r5.xyxy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r6.xzyz;
    r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xy, r2.w).x;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.zw, r2.w).x;
    r2.z = r7.y * r2.z;
    r2.y = r7.x * r2.y + r2.z;
    r5.xyzw = r5.xyxy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r6.xwyw;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xy, r2.w).x;
    r2.y = r7.z * r2.z + r2.y;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.zw, r2.w).x;
    r2.y = r7.w * r2.z + r2.y;
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = cmp(0 < r4.z);
  r2.x = r2.x ? 1.000000 : 0;
  r2.yz = r4.xy / r4.ww;
  r2.yz = float2(0.5,0.5) + r2.yz;
  r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
  r2.x = r5.w * r2.x;
  r2.y = dot(r4.xyz, r4.xyz);
  r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
  r2.x = r4.x * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 136 SHA256 a4efd19e1949dea8d8e9ca0edc5c062a6a6f027e35e680ff2f319394a248698d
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
    r3.w = max(abs(r2.y), abs(r2.z));
    r3.w = max(r3.w, abs(r2.w));
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
    r3.w = max(9.99999975e-006, r3.w);
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
    r3.w = 1 + -r3.w;
    r5.xyz = float3(0.0078125,0.0078125,0.0078125) + r2.yzw;
    r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,-0.0078125,0.0078125) + r2.yzw;
    r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,0.0078125,-0.0078125) + r2.yzw;
    r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r2.yzw = float3(0.0078125,-0.0078125,-0.0078125) + r2.yzw;
    r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
    r2.y = dot(r5.xyzw, float4(0.25,0.25,0.25,0.25));
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 138 SHA256 7290c2699934615cd480db4dfa9659fd06b6284c7752bde7f3209a2c77c15a5d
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
    r3.w = max(abs(r2.y), abs(r2.z));
    r3.w = max(r3.w, abs(r2.w));
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
    r3.w = max(9.99999975e-006, r3.w);
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
    r3.w = 1 + -r3.w;
    r5.xyz = float3(0.0078125,0.0078125,0.0078125) + r2.yzw;
    r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,-0.0078125,0.0078125) + r2.yzw;
    r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,0.0078125,-0.0078125) + r2.yzw;
    r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r2.yzw = float3(0.0078125,-0.0078125,-0.0078125) + r2.yzw;
    r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
    r2.y = dot(r5.xyzw, float4(0.25,0.25,0.25,0.25));
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
  r2.x = r4.w * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 119 SHA256 bb0638c039b262dcf19f61d155d83be73356863a8f2df57bf34cf728c37b7b9a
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v2.yyyy;
  r4.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v2.xxxx + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v2.zzzz + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r4.xyzw;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r5.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v2.yyyy;
    r5.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v2.xxxx + r5.xyzw;
    r5.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v2.zzzz + r5.xyzw;
    r5.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r5.xyzw;
    r2.yzw = r5.xyz / r5.www;
    r5.xy = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r5.xy = floor(r5.xy);
    r2.yz = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r5.xy;
    r6.xyzw = float4(0.5,1,0.5,1) + r2.yyzz;
    r7.xw = r6.xz * r6.xz;
    r5.zw = r7.xw * float2(0.5,0.5) + -r2.yz;
    r6.xz = float2(1,1) + -r2.yz;
    r8.xy = min(float2(0,0), r2.yz);
    r6.xz = -r8.xy * r8.xy + r6.xz;
    r2.yz = max(float2(0,0), r2.yz);
    r2.yz = -r2.yz * r2.yz + r6.yw;
    r8.x = r5.z;
    r8.y = r6.x;
    r8.z = r2.y;
    r8.w = r7.x;
    r8.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r8.xyzw;
    r7.x = r5.w;
    r7.y = r6.z;
    r7.z = r2.z;
    r6.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r7.xyzw;
    r7.xyzw = r8.xzxz + r8.ywyw;
    r9.xyzw = r6.xxzz + r6.yyww;
    r2.yz = r8.yw / r7.zw;
    r2.yz = float2(-1.5,0.5) + r2.yz;
    r5.zw = r6.yw / r9.yw;
    r5.zw = float2(-1.5,0.5) + r5.zw;
    r6.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r2.yz;
    r6.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r5.zw;
    r7.xyzw = r9.xyzw * r7.xyzw;
    r8.xyzw = r5.xyxy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r6.xzyz;
    r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xy, r2.w).x;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.zw, r2.w).x;
    r2.z = r7.y * r2.z;
    r2.y = r7.x * r2.y + r2.z;
    r5.xyzw = r5.xyxy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r6.xwyw;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xy, r2.w).x;
    r2.y = r7.z * r2.z + r2.y;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.zw, r2.w).x;
    r2.y = r7.w * r2.z + r2.y;
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = cmp(0 < r4.z);
  r2.x = r2.x ? 1.000000 : 0;
  r2.yz = r4.xy / r4.ww;
  r2.yz = float2(0.5,0.5) + r2.yz;
  r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
  r2.x = r5.w * r2.x;
  r2.y = dot(r4.xyz, r4.xyz);
  r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
  r2.x = r4.x * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 123 SHA256 6ff94fecd3fa7d4b0c3d865362c9c21b50b39a1826f573109147f9cc4f7951e3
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
    r3.w = max(abs(r2.y), abs(r2.z));
    r3.w = max(r3.w, abs(r2.w));
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
    r3.w = max(9.99999975e-006, r3.w);
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
    r3.w = 1 + -r3.w;
    r5.xyz = float3(0.0078125,0.0078125,0.0078125) + r2.yzw;
    r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,-0.0078125,0.0078125) + r2.yzw;
    r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,0.0078125,-0.0078125) + r2.yzw;
    r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r2.yzw = float3(0.0078125,-0.0078125,-0.0078125) + r2.yzw;
    r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
    r2.y = dot(r5.xyzw, float4(0.25,0.25,0.25,0.25));
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 125 SHA256 e3348fea01dacbc46f536ce0fef9795896877c672402ff389895a8b4a03845e3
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
    r3.w = max(abs(r2.y), abs(r2.z));
    r3.w = max(r3.w, abs(r2.w));
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
    r3.w = max(9.99999975e-006, r3.w);
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
    r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
    r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
    r3.w = 1 + -r3.w;
    r5.xyz = float3(0.0078125,0.0078125,0.0078125) + r2.yzw;
    r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,-0.0078125,0.0078125) + r2.yzw;
    r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r6.xyz = float3(-0.0078125,0.0078125,-0.0078125) + r2.yzw;
    r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w).x;
    r2.yzw = float3(0.0078125,-0.0078125,-0.0078125) + r2.yzw;
    r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
    r2.y = dot(r5.xyzw, float4(0.25,0.25,0.25,0.25));
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
  r2.x = r4.w * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 131 SHA256 99ae791ffaf3af36d978d4e39d30166bf210e68f7bef6e8cc0cfb12db9e574a7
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v2.yyyy;
  r4.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v2.xxxx + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v2.zzzz + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r4.xyzw;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r5.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v2.yyyy;
  r5.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v2.xxxx + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v2.zzzz + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r5.xyzw;
  r2.yzw = r5.xyz / r5.www;
  r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yz, r2.w).x;
  r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = cmp(0 < r4.z);
  r2.x = r2.x ? 1.000000 : 0;
  r2.yz = r4.xy / r4.ww;
  r2.yz = float2(0.5,0.5) + r2.yz;
  r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
  r2.x = r5.w * r2.x;
  r2.y = dot(r4.xyz, r4.xyz);
  r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
  r2.x = r4.x * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 133 SHA256 04bd3dc71f55ba7f55fdf2d53b92a35a461f7afd26525d72535a07ce01030c26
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.x, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yz = v3.xy / v3.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.yz).xyzw;
  r2.x = -r3.x + r2.x;
  r1.w = r1.w * r2.x + r3.x;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 134 SHA256 329c48f307eb30d74a7517cfb0a809a2c1fe8a33a033ce2c87ba553dcd3e33de
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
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
  float2 v3 : TEXCOORD2,
  float w3 : TEXCOORD4,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v2.yy;
  r2.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v2.xx + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v2.zz + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r2.xy;
  r3.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r3.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r3.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r3.xyz);
  r3.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.z = dot(r3.xyz, r3.xyz);
  r2.z = sqrt(r2.z);
  r2.z = r2.z + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.z + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.z != 0) {
    r2.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r2.zzz ? r3.xyz : v2.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r2.z = r3.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r2.z, r2.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r2.z = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r3.xy = v4.xy / v4.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
  r2.z = -r3.x + r2.z;
  r1.w = r1.w * r2.z + r3.x;
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
  r1.w = r2.w * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xyz + r0.xyz;
  r0.w = w3.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 135 SHA256 a6f5e1adc7f175c2569e160e403b17b598fd945f58cae475d84991e928467892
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
  r3.w = max(abs(r2.y), abs(r2.z));
  r3.w = max(r3.w, abs(r2.w));
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
  r3.w = max(9.99999975e-006, r3.w);
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
  r3.w = 1 + -r3.w;
  r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
  r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 137 SHA256 c43e6f7ccfc707882f9b21dcda9f7ca55bc965a7bd8abba6562ffcc83ae9c10e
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
  r3.w = max(abs(r2.y), abs(r2.z));
  r3.w = max(r3.w, abs(r2.w));
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
  r3.w = max(9.99999975e-006, r3.w);
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
  r3.w = 1 + -r3.w;
  r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
  r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
  r2.x = r4.w * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 118 SHA256 c2a25806a717b7e9c3b57b42f46e5c8ce1fb06b61350506a32019237939ad303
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v2.yyyy;
  r4.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v2.xxxx + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v2.zzzz + r4.xyzw;
  r4.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r4.xyzw;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r5.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v2.yyyy;
  r5.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v2.xxxx + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v2.zzzz + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r5.xyzw;
  r2.yzw = r5.xyz / r5.www;
  r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yz, r2.w).x;
  r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = cmp(0 < r4.z);
  r2.x = r2.x ? 1.000000 : 0;
  r2.yz = r4.xy / r4.ww;
  r2.yz = float2(0.5,0.5) + r2.yz;
  r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
  r2.x = r5.w * r2.x;
  r2.y = dot(r4.xyz, r4.xyz);
  r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
  r2.x = r4.x * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 120 SHA256 c3ae4843ddbbf5910d0a7696d6400da45ff36b9c761a5b9d961e5d12b25d0582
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
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r2.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r2.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r2.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.x, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yz = v3.xy / v3.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.yz).xyzw;
  r2.x = -r3.x + r2.x;
  r1.w = r1.w * r2.x + r3.x;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r4.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 121 SHA256 89a93c689c2bedd723d5ab95f35af96de6d9f0970676e758924a0000a44a6562
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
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
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v2.yy;
  r2.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v2.xx + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v2.zz + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r2.xy;
  r3.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r3.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r3.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r0.xyz, r3.xyz);
  r3.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.z = dot(r3.xyz, r3.xyz);
  r2.z = sqrt(r2.z);
  r2.z = r2.z + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.z + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.z != 0) {
    r2.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r2.zzz ? r3.xyz : v2.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r2.z = r3.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r2.z, r2.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r2.z = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r3.xy = v4.xy / v4.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
  r2.z = -r3.x + r2.z;
  r1.w = r1.w * r2.z + r3.x;
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
  r1.w = r2.w * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r4.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 122 SHA256 b7568b8b9f190439f579d36e0b682df8dce25abba05df0a9a60494f1a57742b5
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
  r3.w = max(abs(r2.y), abs(r2.z));
  r3.w = max(r3.w, abs(r2.w));
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
  r3.w = max(9.99999975e-006, r3.w);
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
  r3.w = 1 + -r3.w;
  r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
  r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 124 SHA256 d615e1cbc9c79af77a37cb8c82a42c7a52f394a64172fbdebd1eba8a9f50a93a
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
TextureCube<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r4.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r4.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r4.xyz;
  r4.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r4.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r5.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v2.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.yzw = -(float4(_LightPositionRange.x,_LightPositionRange.y,_LightPositionRange.z,_LightPositionRange.w)).xyz + v2.xyz;
  r3.w = max(abs(r2.y), abs(r2.z));
  r3.w = max(r3.w, abs(r2.w));
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).z + r3.w;
  r3.w = max(9.99999975e-006, r3.w);
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).w * r3.w;
  r3.w = (float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).y / r3.w;
  r3.w = -(float4(_LightProjectionParams.x,_LightProjectionParams.y,_LightProjectionParams.z,_LightProjectionParams.w)).x + r3.w;
  r3.w = 1 + -r3.w;
  r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w).x;
  r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
  r2.x = r4.w * r2.x;
  r1.w = r2.x * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r3.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 126 SHA256 9eb82e83dfb4f257640e94142b5b7cca747ee4d602b013a7d1f33a6a1c8215bc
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r3.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r3.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = dot(r3.xyz, r3.xyz);
  r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
  r1.w = r3.x * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 127 SHA256 08810cf8c7945e4ad94c501b095ddf8bf9c07087d3302c14ac6dd16f773d72ba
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r1.www ? r2.xyz : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r1.w = r2.y * 0.25 + 0.75;
    r2.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r2.y, r1.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 128 SHA256 0fddb3826510ae8b94ba487956975ac0092e64f78c9598454c7a66f00703b7f7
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v2.yyyy;
  r3.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v2.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v2.zzzz + r3.xyzw;
  r3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r3.xyzw;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = cmp(0 < r3.z);
  r2.w = r2.w ? 1.000000 : 0;
  r4.xy = r3.xy / r3.ww;
  r4.xy = float2(0.5,0.5) + r4.xy;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
  r2.w = r4.w * r2.w;
  r3.x = dot(r3.xyz, r3.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.xx).xyzw;
  r2.w = r3.x * r2.w;
  r1.w = r2.w * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 129 SHA256 6ca021a393d3674df534b54ccdafedbda0a62a264eb17aff59cf80e06e3a368e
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
  float3 v1 : TEXCOORD0,
  float w1 : TEXCOORD4,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r3.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r3.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = dot(r3.xyz, r3.xyz);
  r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
  r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xyz).xyzw;
  r2.w = r4.x * r3.w;
  r1.w = r2.w * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 130 SHA256 e8bf8fd53cc516bfb901520a60918c62464cb17cf6cd3fb3ceecc44dae31a242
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
  float2 v3 : TEXCOORD2,
  float w3 : TEXCOORD4,
  float4 v4 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v2.yy;
  r2.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v2.xx + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v2.zz + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r2.xy;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r1.www ? r3.xyz : v2.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r1.w = r3.y * 0.25 + 0.75;
    r2.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r2.z, r1.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
  r1.w = r2.w * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  r0.xyz = r4.xyz * r1.xyz + r0.xyz;
  r0.w = w3.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).x * r0.w;
  r0.w = -r0.w * r0.w;
  r0.w = exp2(r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 113 SHA256 b2d4865e5cfbb87a3ef51746c9f1da08e32f20ccea9892329f7a4f734a3ba408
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
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r3.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r3.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = dot(r3.xyz, r3.xyz);
  r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
  r1.w = r3.x * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 114 SHA256 5a4f24258bb8a7e2a8fb8c6ff81edb4c65fffd30c31c1a3b979319ea336dea18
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
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r2.xyz = r1.www ? r2.xyz : v2.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r1.w = r2.y * 0.25 + 0.75;
    r2.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r2.y, r1.w);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r4.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && defined(SPOT)
// Original program 115 SHA256 07379f0006c1ee2437bfd787efd3ca3e2a38a199719c2455e39d1784180f31db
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
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v2.yyyy;
  r3.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v2.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v2.zzzz + r3.xyzw;
  r3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r3.xyzw;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = cmp(0 < r3.z);
  r2.w = r2.w ? 1.000000 : 0;
  r4.xy = r3.xy / r3.ww;
  r4.xy = float2(0.5,0.5) + r4.xy;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
  r2.w = r4.w * r2.w;
  r3.x = dot(r3.xyz, r3.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.xx).xyzw;
  r2.w = r3.x * r2.w;
  r1.w = r2.w * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 116 SHA256 b905994336f00027b691ac90f3be7f888fb3cd853ba60122fa8a329723486171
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
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r3.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r3.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = dot(r3.xyz, r3.xyz);
  r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
  r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xyz).xyzw;
  r2.w = r4.x * r3.w;
  r1.w = r2.w * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#elif !defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SOFT) && !defined(SPOT)
// Original program 117 SHA256 c45815143d56eb4c2b02464e05a6804d27983e3e2d3994afbbf95f689d3e9d54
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
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r2.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v2.yy;
  r2.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v2.xx + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v2.zz + r2.xy;
  r2.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r2.xy;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r1.www ? r3.xyz : v2.xyz;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r1.w = r3.y * 0.25 + 0.75;
    r2.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r2.z, r1.w);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r3.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r3.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
  r1.w = r2.w * r1.w;
  r2.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = v1.xyz * r1.www;
  r4.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.xyz, r1.xyz);
  r1.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.y = r0.z * r0.z;
  r1.y = r1.y * r1.y;
  r0.z = r1.y * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.y = 1 + -abs(r0.w);
  r1.z = r1.y * r1.y;
  r1.z = r1.z * r1.z;
  r1.y = r1.z * r1.y;
  r0.y = r0.y * r1.y + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.x + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r1.xyz = r2.xyz * r0.yyy;
  r0.yzw = r0.zzz * r2.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r4.xyz * r1.xyz + r0.xyz;
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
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
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v2.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  o0.w = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r3.xyz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyz * v2.yyy;
  r3.xyz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyz * v2.xxx + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyz * v2.zzz + r3.xyz;
  r3.xyz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyz + r3.xyz;
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v2.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = dot(r3.xyz, r3.xyz);
  r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
  r1.w = r3.x * r1.w;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r1.w = dot(v1.xyz, v1.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = v1.xyz * r1.www;
  r5.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r0.xyz * r0.www + r2.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r4.xyz, r2.xyz);
  r1.w = saturate(dot(r4.xyz, r1.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = dot(r0.xx, r0.xx);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.w;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w + abs(r0.w);
  r0.z = 9.99999975e-006 + r0.z;
  r0.z = 0.5 / r0.z;
  r0.z = 0.999999881 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.ww;
  r1.xyz = r3.xyz * r0.yyy;
  r0.yzw = r0.zzz * r3.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r0.x = r0.x * 0.779083729 + 0.220916301;
  r0.xyz = r0.yzw * r0.xxx;
  o0.xyz = r5.xyz * r1.xyz + r0.xyz;
  return;
}
#endif
ENDHLSL
}
Pass {
Name "DEFERRED"
Tags { "IgnoreProjector"="true" "LightMode"="Deferred" "Queue"="AlphaTest+2450" "RenderType"="Transparent" }
Cull Back
ZWrite On
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset [_OffsetFactor], [_OffsetUnit]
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
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 unity_MatrixVP;
float4 unity_SHBr;
float4 unity_SHBg;
float4 unity_SHBb;
float4 unity_SHC;
float3 _WorldSpaceCameraPos;
float4 unity_LightmapST;
float4 _Color;
float4 unity_ProbeVolumeParams;
float3 unity_ProbeVolumeSizeInv;
float3 unity_ProbeVolumeMin;
float4x4 unity_ProbeVolumeWorldToObject;
float4 unity_SHAr;
float4 unity_SHAg;
float4 unity_SHAb;

#if defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 147 SHA256 8a61c056f45c6a12f5a425f16c4034850758c9774a326645767cf2708938ae5b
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
  float4 r0,r1,r2;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r1.xyz * r0.www;
  o2.xyz = r0.xyz;
  o3.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 143 SHA256 8a61c056f45c6a12f5a425f16c4034850758c9774a326645767cf2708938ae5b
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
  float4 r0,r1,r2;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r1.xyz * r0.www;
  o2.xyz = r0.xyz;
  o3.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 146 SHA256 8a61c056f45c6a12f5a425f16c4034850758c9774a326645767cf2708938ae5b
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
  float4 r0,r1,r2;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r1.xyz * r0.www;
  o2.xyz = r0.xyz;
  o3.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 142 SHA256 8a61c056f45c6a12f5a425f16c4034850758c9774a326645767cf2708938ae5b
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
  float4 r0,r1,r2;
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
  r1.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r1.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r1.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r1.xyz * r0.www;
  o2.xyz = r0.xyz;
  o3.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  o4.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o4.zw = float2(0,0);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 145 SHA256 a0380833a1541746e232f4b00e2ebc46d5e3eadb5bb21ddd285769761658f015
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
  out float4 o3 : TEXCOORD3,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  o3.xyzw = float4(0,0,0,0);
  r0.w = r0.y * r0.y;
  r0.w = r0.x * r0.x + -r0.w;
  r1.xyzw = r0.xyzz * r0.yzzx;
  r0.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r0.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r0.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  o4.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r0.xyz;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 141 SHA256 a0380833a1541746e232f4b00e2ebc46d5e3eadb5bb21ddd285769761658f015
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
  out float4 o3 : TEXCOORD3,
  out float3 o4 : TEXCOORD4)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o1.xyz = r0.xyz;
  o3.xyzw = float4(0,0,0,0);
  r0.w = r0.y * r0.y;
  r0.w = r0.x * r0.x + -r0.w;
  r1.xyzw = r0.xyzz * r0.yzzx;
  r0.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r1.xyzw);
  r0.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r1.xyzw);
  r0.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r1.xyzw);
  o4.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r0.xyz;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 144 SHA256 2ac9dda587a8068e812d24c257ca8788fbdc65e6988e3cfb33269336b6e4803a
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
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 140 SHA256 2ac9dda587a8068e812d24c257ca8788fbdc65e6988e3cfb33269336b6e4803a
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
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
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
  out float4 o3 : TEXCOORD3)
{
  float4 r0,r1;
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
  o0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  o1.xyz = r0.xyz * r0.www;
  o3.xyzw = float4(0,0,0,0);
  return;
}
#endif
#if defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 159 SHA256 7b2e6d7fc5764b96d199e32b6892ee20f71a77eec46e7c8c2fb547189a4d438a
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
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v2.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = 0.25 * r0.y;
    r1.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r1.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r1.x, r0.y);
    r0.x = min(r0.y, r1.y);
    r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
    r2.xyz = float3(0.25,0,0) + r0.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r0.xyz = float3(0.5,0,0) + r0.xzw;
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xyz).xyzw;
    r3.xyz = v1.xyz;
    r3.w = 1;
    r1.x = dot(r1.xyzw, r3.xyzw);
    r1.y = dot(r2.xyzw, r3.xyzw);
    r1.z = dot(r0.xyzw, r3.xyzw);
  } else {
    r0.xyz = v1.xyz;
    r0.w = 1;
    r1.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r1.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r1.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r0.xyzw = v1.xyzz * v1.yzzx;
  r2.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r0.xyzw);
  r0.x = v1.y * v1.y;
  r0.x = v1.x * v1.x + -r0.x;
  r0.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.xxx + r2.xyz;
  r0.xyz = r1.xyz + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyz = float3(-0.5,-0.5,-0.5) + r2.xyz;
  r0.w = dot(v1.xyz, r2.xyz);
  r0.w = 0.5 + r0.w;
  r1.xyz = r1.xyz * r0.www;
  r0.w = max(9.99999975e-005, r2.w);
  r1.xyz = r1.xyz / r0.www;
  r0.xyz = r1.xyz + r0.xyz;
  r1.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o3.xyz = r1.xyz * r0.xyz;
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 155 SHA256 11481025d4811b43c19dffe0486435a1ecc7ad1871cd565cb8ea8c20de0694a6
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
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v2.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = 0.25 * r0.y;
    r1.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r1.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r1.x, r0.y);
    r0.x = min(r0.y, r1.y);
    r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
    r2.xyz = float3(0.25,0,0) + r0.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r0.xyz = float3(0.5,0,0) + r0.xzw;
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xyz).xyzw;
    r3.xyz = v1.xyz;
    r3.w = 1;
    r1.x = dot(r1.xyzw, r3.xyzw);
    r1.y = dot(r2.xyzw, r3.xyzw);
    r1.z = dot(r0.xyzw, r3.xyzw);
  } else {
    r0.xyz = v1.xyz;
    r0.w = 1;
    r1.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r1.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r1.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r0.xyzw = v1.xyzz * v1.yzzx;
  r2.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r0.xyzw);
  r2.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r0.xyzw);
  r2.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r0.xyzw);
  r0.x = v1.y * v1.y;
  r0.x = v1.x * v1.x + -r0.x;
  r0.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.xxx + r2.xyz;
  r0.xyz = r1.xyz + r0.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r2.xyz = float3(-0.5,-0.5,-0.5) + r2.xyz;
  r0.w = dot(v1.xyz, r2.xyz);
  r0.w = 0.5 + r0.w;
  r1.xyz = r1.xyz * r0.www;
  r0.w = max(9.99999975e-005, r2.w);
  r1.xyz = r1.xyz / r0.www;
  r0.xyz = r1.xyz + r0.xyz;
  r1.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r1.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 158 SHA256 ec0cadbc706b9937031709d6bd8decaabadb0355b52a516b45710e398b0ea273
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
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r0.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.w = max(9.99999975e-005, r0.w);
  r0.x = dot(v1.xyz, r0.xyz);
  r0.x = 0.5 + r0.x;
  r1.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r0.xyz = r1.xyz * r0.xxx;
  r0.xyz = r0.xyz / r0.www;
  r1.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o3.xyz = r1.xyz * r0.xyz;
  o3.w = 1;
  return;
}
#elif defined(DIRLIGHTMAP_COMBINED) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 154 SHA256 144050579687131ed311e327acd3f513be2487b306e9492dd8b9e1d4da6ed831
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
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r0.xyzw = unity_LightmapInd.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  r0.w = max(9.99999975e-005, r0.w);
  r0.x = dot(v1.xyz, r0.xyz);
  r0.x = 0.5 + r0.x;
  r1.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v4.xy).xyzw;
  r0.xyz = r1.xyz * r0.xxx;
  r0.xyz = r0.xyz / r0.www;
  r1.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r1.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o3.w = 1;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 157 SHA256 85a07e1577eb5df6813fac3350e97c88f449abf973ad2111ab97d5d9756f446d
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
  float4 v3 : TEXCOORD3,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v2.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = 0.25 * r0.y;
    r1.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r1.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r1.x, r0.y);
    r0.x = min(r0.y, r1.y);
    r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
    r2.xyz = float3(0.25,0,0) + r0.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r0.xyz = float3(0.5,0,0) + r0.xzw;
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xyz).xyzw;
    r3.xyz = v1.xyz;
    r3.w = 1;
    r1.x = dot(r1.xyzw, r3.xyzw);
    r1.y = dot(r2.xyzw, r3.xyzw);
    r1.z = dot(r0.xyzw, r3.xyzw);
  } else {
    r0.xyz = v1.xyz;
    r0.w = 1;
    r1.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r1.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r1.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r0.xyz = v4.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o3.xyz = r1.xyz * r0.xyz;
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 153 SHA256 a79afaaa0e4fb531cb8b7283cd2bdc21c61734fea87b138afd1fdc499ec2a60b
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
  float4 v3 : TEXCOORD3,
  float3 v4 : TEXCOORD4,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v2.yyy;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.xxx + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v2.zzz + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r0.xyz = r0.xxx ? r0.yzw : v2.xyz;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = 0.25 * r0.y;
    r1.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r1.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.y = max(r1.x, r0.y);
    r0.x = min(r0.y, r1.y);
    r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
    r2.xyz = float3(0.25,0,0) + r0.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r0.xyz = float3(0.5,0,0) + r0.xzw;
    r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xyz).xyzw;
    r3.xyz = v1.xyz;
    r3.w = 1;
    r1.x = dot(r1.xyzw, r3.xyzw);
    r1.y = dot(r2.xyzw, r3.xyzw);
    r1.z = dot(r0.xyzw, r3.xyzw);
  } else {
    r0.xyz = v1.xyz;
    r0.w = 1;
    r1.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r1.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r1.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r0.xyz = v4.xyz + r1.xyz;
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r0.xyz = log2(r0.xyz);
  r0.xyz = float3(0.416666657,0.416666657,0.416666657) * r0.xyz;
  r0.xyz = exp2(r0.xyz);
  r0.xyz = r0.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r0.xyz = max(float3(0,0,0), r0.xyz);
  r1.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  r0.xyz = r1.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.w = 1;
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
// Original program 156 SHA256 c461caac6ede0e7044025bfb750d99853dfd62b257766e1081fe83e88c97664e
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(0,0,0,1);
  return;
}
#elif !defined(DIRLIGHTMAP_COMBINED) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(UNITY_HDR_ON)
// Original program 152 SHA256 866c901e2de7d345ff8581cbd4851ecc4bbfa058df8891a7dacd4892b0a8c7dd
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(1,1,1,1);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD3,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3)
{
  o0.xyz = float3(0.779083729,0.779083729,0.779083729) * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz;
  o0.w = 1;
  o1.xyzw = float4(0.220916301,0.220916301,0.220916301,0);
  o2.xyz = v1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(1,1,1,1);
  return;
}
#endif
ENDHLSL
}
Pass {
Name "ShadowCaster"
Tags { "IgnoreProjector"="true" "LightMode"="ShadowCaster" "Queue"="AlphaTest+2450" "RenderType"="Transparent" "ShadowSupport"="true" }
Cull Back
ZWrite On
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset [_OffsetFactor], [_OffsetUnit]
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
#pragma multi_compile __ SHADOWS_CUBE
#pragma multi_compile __ SHADOWS_DEPTH
#pragma multi_compile __ UNITY_PASS_SHADOWCASTER
float4 _WorldSpaceLightPos0;
float4 unity_LightShadowBias;
float4x4 unity_ObjectToWorld;
float4x4 unity_WorldToObject;
float4x4 unity_MatrixVP;
float4 _Color;
float _Show;

#if !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER)
// Original program 161 SHA256 e8617cb6290a1233c8f7d11bac0335c31c26f030baea7fdfd8eeb0179fa37987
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
  out float3 o1 : TEXCOORD1)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r1.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r1.xyzw;
  r2.xyz = -r1.xyz * (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  r0.w = dot(r0.xyz, r2.xyz);
  r0.w = -r0.w * r0.w + 1;
  r0.w = sqrt(r0.w);
  r0.w = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z * r0.w;
  r0.xyz = -r0.xyz * r0.www + r1.xyz;
  r0.w = cmp((float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z != 0.000000);
  r0.xyz = r0.www ? r0.xyz : r1.xyz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r2.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r2.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r1.x = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).x / r0.w;
  r1.x = min(0, r1.x);
  r1.x = max(-1, r1.x);
  r0.z = r1.x + r0.z;
  r1.x = min(r0.z, r0.w);
  o0.xyw = r0.xyw;
  r0.x = r1.x + -r0.z;
  o0.z = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).y * r0.x + r0.z;
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyz * v0.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyz * v0.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyz * v0.zzz + r0.xyz;
  o1.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  return;
}
#elif defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER)
// Original program 162 SHA256 1eb8ee7e74648834e220a25f29856e842174c2f0347462c292e97d3d71c27152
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
  out float3 o1 : TEXCOORD1)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r1.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r1.xyzw;
  r2.xyz = -r1.xyz * (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  r0.w = dot(r0.xyz, r2.xyz);
  r0.w = -r0.w * r0.w + 1;
  r0.w = sqrt(r0.w);
  r0.w = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z * r0.w;
  r0.xyz = -r0.xyz * r0.www + r1.xyz;
  r0.w = cmp((float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z != 0.000000);
  r0.xyz = r0.www ? r0.xyz : r1.xyz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r2.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r2.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r1.x = min(r0.z, r0.w);
  r1.x = r1.x + -r0.z;
  o0.z = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).y * r1.x + r0.z;
  o0.xyw = r0.xyw;
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyz * v0.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyz * v0.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyz * v0.zzz + r0.xyz;
  o1.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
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
  out float3 o1 : TEXCOORD1)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = dot(v2.xyz, (float4(unity_WorldToObject[0][0],unity_WorldToObject[1][0],unity_WorldToObject[2][0],unity_WorldToObject[3][0])).xyz);
  r0.y = dot(v2.xyz, (float4(unity_WorldToObject[0][1],unity_WorldToObject[1][1],unity_WorldToObject[2][1],unity_WorldToObject[3][1])).xyz);
  r0.z = dot(v2.xyz, (float4(unity_WorldToObject[0][2],unity_WorldToObject[1][2],unity_WorldToObject[2][2],unity_WorldToObject[3][2])).xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r1.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r1.xyzw;
  r1.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw * v0.wwww + r1.xyzw;
  r2.xyz = -r1.xyz * (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r2.xyz, r2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r2.xyz * r0.www;
  r0.w = dot(r0.xyz, r2.xyz);
  r0.w = -r0.w * r0.w + 1;
  r0.w = sqrt(r0.w);
  r0.w = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z * r0.w;
  r0.xyz = -r0.xyz * r0.www + r1.xyz;
  r0.w = cmp((float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).z != 0.000000);
  r0.xyz = r0.www ? r0.xyz : r1.xyz;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r2.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r2.xyzw;
  r0.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r1.wwww + r0.xyzw;
  r1.x = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).x / r0.w;
  r1.x = min(0, r1.x);
  r1.x = max(-1, r1.x);
  r0.z = r1.x + r0.z;
  r1.x = min(r0.z, r0.w);
  o0.xyw = r0.xyw;
  r0.x = r1.x + -r0.z;
  o0.z = (float4(unity_LightShadowBias.x,unity_LightShadowBias.y,unity_LightShadowBias.z,unity_LightShadowBias.w)).y * r0.x + r0.z;
  r0.xyz = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyz * v0.yyy;
  r0.xyz = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyz * v0.xxx + r0.xyz;
  r0.xyz = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyz * v0.zzz + r0.xyz;
  o1.xyz = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyz * v0.www + r0.xyz;
  return;
}
#endif
#if !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER)
// Original program 164 SHA256 c59404a1e884b920e1cb022bd23a298b780d028044e630c1ba10f419ecc408d1
#ifndef RECOVERED_DECL__DitherMaskLOD
#define RECOVERED_DECL__DitherMaskLOD
Texture3D<float4> _DitherMaskLOD;
#endif
#ifndef RECOVERED_DECL_sampler_DitherMaskLOD
#define RECOVERED_DECL_sampler_DitherMaskLOD
SamplerState sampler_DitherMaskLOD;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD1,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r0.z = 0.9375 * r0.x;
  r0.xy = float2(0.25,0.25) * v0.xy;
  r0.xyzw = _DitherMaskLOD.Sample(sampler_DitherMaskLOD, r0.xyz).xyzw;
  r0.x = -0.00999999978 + r0.w;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyzw = float4(0,0,0,0);
  return;
}
#elif defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER)
// Original program 165 SHA256 c59404a1e884b920e1cb022bd23a298b780d028044e630c1ba10f419ecc408d1
#ifndef RECOVERED_DECL__DitherMaskLOD
#define RECOVERED_DECL__DitherMaskLOD
Texture3D<float4> _DitherMaskLOD;
#endif
#ifndef RECOVERED_DECL_sampler_DitherMaskLOD
#define RECOVERED_DECL_sampler_DitherMaskLOD
SamplerState sampler_DitherMaskLOD;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD1,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r0.z = 0.9375 * r0.x;
  r0.xy = float2(0.25,0.25) * v0.xy;
  r0.xyzw = _DitherMaskLOD.Sample(sampler_DitherMaskLOD, r0.xyz).xyzw;
  r0.x = -0.00999999978 + r0.w;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyzw = float4(0,0,0,0);
  return;
}
#else
// Stripped original keyword combination: original baseline fallback.
#ifndef RECOVERED_DECL__DitherMaskLOD
#define RECOVERED_DECL__DitherMaskLOD
Texture3D<float4> _DitherMaskLOD;
#endif
#ifndef RECOVERED_DECL_sampler_DitherMaskLOD
#define RECOVERED_DECL_sampler_DitherMaskLOD
SamplerState sampler_DitherMaskLOD;
#endif




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float3 v1 : TEXCOORD1,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (float4(_Show,0.0,0.0,0.0)).x * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w;
  r0.z = 0.9375 * r0.x;
  r0.xy = float2(0.25,0.25) * v0.xy;
  r0.xyzw = _DitherMaskLOD.Sample(sampler_DitherMaskLOD, r0.xyz).xyzw;
  r0.x = -0.00999999978 + r0.w;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyzw = float4(0,0,0,0);
  return;
}
#endif
ENDHLSL
}
}
Fallback Off
}
