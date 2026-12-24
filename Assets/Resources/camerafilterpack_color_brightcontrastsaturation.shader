Shader "CameraFilterPack/Color_BrightContrastSaturation" {
	Properties {
		_MainTex ("Base (RGB)", 2D) = "white" {}
		_TimeX ("Time", Range(0, 1)) = 1
		_Distortion ("_Distortion", Range(0, 1)) = 1
		_Brightness ("_Brightness", Range(0, 1)) = 1.5
		_Saturation ("_Saturation", Range(0, 1)) = 3
		_Contrast ("_Contrast", Range(0, 1)) = 3
		_ScreenResolution ("_ScreenResolution", Vector) = (0,0,0,0)
	}
// RECOVERED FROM ORIGINAL LOCAL DXBC; decompiled instructions and original bindings.
// New ShaderLab glue. Only variants present in the player are recoverable.
SubShader { Tags {  } Pass { Cull Off ZWrite Off ZTest Always
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredVS
#pragma fragment RecoveredPS
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float _Brightness;
float _Saturation;
float _Contrast;
float4 _MainTex_ST;
Texture2D<float4> _MainTex;
SamplerState sampler_MainTex;
#if 1
// Original program 1, SHA256 c386e17e5b559068cdef92c2a86990cc757693fef7167694eb2a74e2cd8574c5
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  out float2 o0 : TEXCOORD0,
  out float4 o1 : SV_POSITION0,
  out float4 o2 : COLOR0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v2.xy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o2.xyzw = v1.xyzw;
  return;
}
#else
// Unsupported stripped keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : COLOR0,
  float2 v2 : TEXCOORD0,
  out float2 o0 : TEXCOORD0,
  out float4 o1 : SV_POSITION0,
  out float4 o2 : COLOR0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.xy = v2.xy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][1],unity_ObjectToWorld[1][1],unity_ObjectToWorld[2][1],unity_ObjectToWorld[3][1])).xyzw * v0.yyyy;
  r0.xyzw = (float4(unity_ObjectToWorld[0][0],unity_ObjectToWorld[1][0],unity_ObjectToWorld[2][0],unity_ObjectToWorld[3][0])).xyzw * v0.xxxx + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][2],unity_ObjectToWorld[1][2],unity_ObjectToWorld[2][2],unity_ObjectToWorld[3][2])).xyzw * v0.zzzz + r0.xyzw;
  r0.xyzw = (float4(unity_ObjectToWorld[0][3],unity_ObjectToWorld[1][3],unity_ObjectToWorld[2][3],unity_ObjectToWorld[3][3])).xyzw + r0.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r1.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r1.xyzw;
  r1.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r1.xyzw;
  o1.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r1.xyzw;
  o2.xyzw = v1.xyzw;
  return;
}
#endif
#if 1
// Original program 3, SHA256 602dbcabbaac488508dda505b234a4d2a00471c51b539dda576bb577553f21f9




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float2 v0 : TEXCOORD0,
  float4 v1 : SV_POSITION0,
  float4 v2 : COLOR0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = v0.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r1.xyz = (float4(_Brightness,_Saturation,_Contrast,0.0)).xxx * r0.xyz;
  r0.w = dot(r1.xyz, float3(0.212500006,0.715399981,0.0720999986));
  r0.xyz = r0.xyz * (float4(_Brightness,_Saturation,_Contrast,0.0)).xxx + -r0.www;
  r0.xyz = (float4(_Brightness,_Saturation,_Contrast,0.0)).yyy * r0.xyz + r0.www;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  o0.xyz = (float4(_Brightness,_Saturation,_Contrast,0.0)).zzz * r0.xyz + float3(0.5,0.5,0.5);
  o0.w = 1;
  return;
}
#else
// Unsupported stripped keyword combination: original baseline fallback.




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float2 v0 : TEXCOORD0,
  float4 v1 : SV_POSITION0,
  float4 v2 : COLOR0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = v0.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r1.xyz = (float4(_Brightness,_Saturation,_Contrast,0.0)).xxx * r0.xyz;
  r0.w = dot(r1.xyz, float3(0.212500006,0.715399981,0.0720999986));
  r0.xyz = r0.xyz * (float4(_Brightness,_Saturation,_Contrast,0.0)).xxx + -r0.www;
  r0.xyz = (float4(_Brightness,_Saturation,_Contrast,0.0)).yyy * r0.xyz + r0.www;
  r0.xyz = float3(-0.5,-0.5,-0.5) + r0.xyz;
  o0.xyz = (float4(_Brightness,_Saturation,_Contrast,0.0)).zzz * r0.xyz + float3(0.5,0.5,0.5);
  o0.w = 1;
  return;
}
#endif
ENDHLSL
} } Fallback Off
}
