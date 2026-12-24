Shader "Hidden/postVHSPro_Second" {
	Properties {
		_MainTex ("Render Input", 2D) = "white" {}
		_CurvesTex ("Render Input", 2D) = "white" {}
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
#pragma shader_feature_local __ VHS_BLEED_ON
#pragma shader_feature_local __ VHS_FISHEYE_ON
#pragma shader_feature_local __ VHS_OLD_THREE_PHASE
#pragma shader_feature_local __ VHS_VIGNETTE_ON
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float bleedAmount;
float4 _ScreenParams;
float time_;
float fisheyeSize;
float fisheyeBend;
float vignetteAmount;
float vignetteSpeed;
Texture2D<float4> _MainTex;
SamplerState sampler_MainTex;
#if defined(VHS_BLEED_ON) && defined(VHS_FISHEYE_ON) && defined(VHS_OLD_THREE_PHASE) && defined(VHS_VIGNETTE_ON)
// Original program 3, SHA256 bfc7fe6e156cec86806009a4eb836c39c49d3c24841514c1dd06f805d257e7df
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  out float4 o0 : TEXCOORD2,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : SV_POSITION0)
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
  o0.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  o1.xy = v1.xy;
  o1.zw = float2(0,0);
  return;
}
#elif defined(VHS_BLEED_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_OLD_THREE_PHASE) && !defined(VHS_VIGNETTE_ON)
// Original program 2, SHA256 bfc7fe6e156cec86806009a4eb836c39c49d3c24841514c1dd06f805d257e7df
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  out float4 o0 : TEXCOORD2,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : SV_POSITION0)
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
  o0.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  o1.xy = v1.xy;
  o1.zw = float2(0,0);
  return;
}
#elif !defined(VHS_BLEED_ON) && !defined(VHS_FISHEYE_ON) && !defined(VHS_OLD_THREE_PHASE) && !defined(VHS_VIGNETTE_ON)
// Original program 1, SHA256 bfc7fe6e156cec86806009a4eb836c39c49d3c24841514c1dd06f805d257e7df
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  out float4 o0 : TEXCOORD2,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : SV_POSITION0)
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
  o0.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  o1.xy = v1.xy;
  o1.zw = float2(0,0);
  return;
}
#else
// Unsupported stripped keyword combination: original baseline fallback.
// 3Dmigoto declarations
#define cmp -


void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  out float4 o0 : TEXCOORD2,
  out float4 o1 : TEXCOORD1,
  out float4 o2 : SV_POSITION0)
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
  o0.xy = r0.xy / r0.ww;
  o2.xyzw = r0.xyzw;
  o1.xy = v1.xy;
  o1.zw = float2(0,0);
  return;
}
#endif
#if defined(VHS_BLEED_ON) && defined(VHS_FISHEYE_ON) && defined(VHS_OLD_THREE_PHASE) && defined(VHS_VIGNETTE_ON)
// Original program 9, SHA256 786f7b6b155d573deb3cf653544832d7ec8880c9d530821fa3c83b828008c6d3




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD2,
  float4 v1 : TEXCOORD1,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.yw = float2(0,0);
  r1.x = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r1.x = (float4(bleedAmount,0.0,0.0,0.0)).x * r1.x;
  r2.xyzw = float4(0.5,-20,-21,-19) * r1.xxxx;
  r0.xz = r2.yw;
  r1.y = 1 / (float4(time_,fisheyeSize,fisheyeBend,vignetteAmount)).y;
  r1.zw = float2(-0.5,-0.5) + v1.yx;
  r3.xy = r1.wz * r1.wz;
  r3.x = (float4(time_,fisheyeSize,fisheyeBend,vignetteAmount)).z * r3.x;
  r1.y = r3.y * r3.x + r1.y;
  r1.y = (float4(time_,fisheyeSize,fisheyeBend,vignetteAmount)).y * r1.y;
  r3.xy = r1.wz * r1.yy + float2(0.5,0.5);
  r1.yz = r1.zw * r1.yy;
  r1.yz = r1.yz * r1.yz;
  r2.yw = float2(0,0);
  r2.xy = r3.xy + -r2.xy;
  r2.zw = r2.xy + r2.zw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r0.xyzw = r2.xyxy + r0.xyzw;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.zw).xyzw;
  r0.w = 0.274399996 * r4.y;
  r0.w = r4.x * 0.587000012 + -r0.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r0.ww;
  r0.w = 0.32159999 * r4.y;
  r0.w = r4.x * 0.114 + -r0.w;
  r5.y = r4.z * 0.311399996 + r0.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r4.xyzw = float4(0.00238160603,0.00238160603,-0.000226705,0.00238160603) * r5.xyzw;
  r0.w = 0.274399996 * r3.y;
  r0.w = r3.x * 0.587000012 + -r0.w;
  r5.xw = -r3.zz * float2(0.522899985,0.522899985) + r0.ww;
  r0.w = 0.32159999 * r3.y;
  r0.w = r3.x * 0.114 + -r0.w;
  r5.y = r3.z * 0.311399996 + r0.w;
  r5.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r3.xyzw = r5.xyzw * float4(0.00184556202,0.00184556202,0.000134710994,0.00184556202) + r4.xyzw;
  r0.w = 0.274399996 * r0.y;
  r0.w = r0.x * 0.587000012 + -r0.w;
  r4.xw = -r0.zz * float2(0.522899985,0.522899985) + r0.ww;
  r0.w = 0.32159999 * r0.y;
  r0.w = r0.x * 0.114 + -r0.w;
  r4.y = r0.z * 0.311399996 + r0.w;
  r4.z = dot(r0.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.00304017705,0.00304017705,-0.000777987996,0.00304017705) + r3.xyzw;
  r3.yw = float2(0,0);
  r4.xyzw = float4(-16,-18,-15,-17) * r1.xxxx;
  r3.xz = r4.yw;
  r3.xyzw = r3.xyzw + r2.xyxy;
  r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r5.y;
  r1.w = r5.x * 0.587000012 + -r1.w;
  r6.xw = -r5.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r5.y;
  r1.w = r5.x * 0.114 + -r1.w;
  r6.y = r5.z * 0.311399996 + r1.w;
  r6.z = dot(r5.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r6.xyzw * float4(0.00383897591,0.00383897591,-0.000997808995,0.00383897591) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r5.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r5.y = r3.z * 0.311399996 + r1.w;
  r5.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.00479534082,0.00479534082,-0.000522802002,0.00479534082) + r0.xyzw;
  r4.yw = float2(0,0);
  r3.xyzw = r4.xyzw + r2.xyxy;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.00592531217,0.00592531217,0.000344691012,0.00592531217) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.00724253384,0.00724253384,0.000768930011,0.00724253384) + r0.xyzw;
  r3.yw = float2(0,0);
  r4.xyzw = float4(-12,-14,-11,-13) * r1.xxxx;
  r3.xz = r4.yw;
  r3.xyzw = r3.xyzw + r2.xyxy;
  r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r5.y;
  r1.w = r5.x * 0.587000012 + -r1.w;
  r6.xw = -r5.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r5.y;
  r1.w = r5.x * 0.114 + -r1.w;
  r6.y = r5.z * 0.311399996 + r1.w;
  r6.z = dot(r5.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r6.xyzw * float4(0.0087570427,0.0087570427,0.00027559101,0.0087570427) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r5.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r5.y = r3.z * 0.311399996 + r1.w;
  r5.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0104739871,0.0104739871,-0.000373434013,0.0104739871) + r0.xyzw;
  r4.yw = float2(0,0);
  r3.xyzw = r4.xyzw + r2.xyxy;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0123923654,0.0123923654,0.000522796006,0.0123923654) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.014503872,0.014503872,0.00381381693,0.014503872) + r0.xyzw;
  r3.yw = float2(0,0);
  r4.xyzw = float4(-8,-10,-7,-9) * r1.xxxx;
  r3.xz = r4.yw;
  r3.xyzw = r3.xyzw + r2.xyxy;
  r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r5.y;
  r1.w = r5.x * 0.587000012 + -r1.w;
  r6.xw = -r5.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r5.y;
  r1.w = r5.x * 0.114 + -r1.w;
  r6.y = r5.z * 0.311399996 + r1.w;
  r6.z = dot(r5.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r6.xyzw * float4(0.0167919565,0.0167919565,0.007502825,0.0167919565) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r5.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r5.y = r3.z * 0.311399996 + r1.w;
  r5.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0192311946,0.0192311946,0.00678600091,0.0192311946) + r0.xyzw;
  r4.yw = float2(0,0);
  r3.xyzw = r4.xyzw + r2.xyxy;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0217870697,0.0217870697,-0.00263672601,0.0217870697) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0244162511,0.0244162511,-0.0194611829,0.0244162511) + r0.xyzw;
  r3.yw = float2(0,0);
  r4.xyzw = float4(-4,-6,-3,-5) * r1.xxxx;
  r3.xz = r4.yw;
  r3.xyzw = r3.xyzw + r2.xyxy;
  r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r5.y;
  r1.w = r5.x * 0.587000012 + -r1.w;
  r6.xw = -r5.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r5.y;
  r1.w = r5.x * 0.114 + -r1.w;
  r6.y = r5.z * 0.311399996 + r1.w;
  r6.z = dot(r5.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r6.xyzw * float4(0.0270674136,0.0270674136,-0.0337924808,0.0270674136) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r5.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r5.y = r3.z * 0.311399996 + r1.w;
  r5.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0296826139,0.0296826139,-0.0299219713,0.0296826139) + r0.xyzw;
  r4.yw = float2(0,0);
  r3.xyzw = r4.xyzw + r2.xyxy;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0321992002,0.0321992002,0.00503255194,0.0321992002) + r0.xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0345521979,0.0345521979,0.0712264627,0.0345521979) + r0.xyzw;
  r3.x = -2 * r1.x;
  r3.z = -r1.x;
  r3.yw = float2(0,0);
  r1.xw = r3.xy + r2.xy;
  r2.zw = r3.zw + r2.xy;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r1.xw).xyzw;
  r1.x = 0.274399996 * r4.y;
  r1.x = r4.x * 0.587000012 + -r1.x;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.xx;
  r1.x = 0.32159999 * r4.y;
  r1.x = r4.x * 0.114 + -r1.x;
  r5.y = r4.z * 0.311399996 + r1.x;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0366770066,0.0366770066,0.151755914,0.0366770066) + r0.xyzw;
  r1.x = 0.274399996 * r2.y;
  r1.x = r2.x * 0.587000012 + -r1.x;
  r4.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.xx;
  r1.x = 0.32159999 * r2.y;
  r1.x = r2.x * 0.114 + -r1.x;
  r4.y = r2.z * 0.311399996 + r1.x;
  r4.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0385123156,0.0385123156,0.218166471,0.0385123156) + r0.xyzw;
  r1.x = 0.274399996 * r3.y;
  r1.x = r3.x * 0.587000012 + -r1.x;
  r2.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.xx;
  r1.x = 0.32159999 * r3.y;
  r1.x = r3.x * 0.114 + -r1.x;
  r2.y = r3.z * 0.311399996 + r1.x;
  r2.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r2.xyzw * float4(0.0400030427,0.0400030427,0.0712264627,0.0400030427) + r0.xyzw;
  r1.xw = float2(2.22793484,2.52450657) * r0.zw;
  r1.x = r1.x + r1.w;
  r2.x = r0.y * 2.52450657 + r1.x;
  r0.xw = float2(0.686665833,1.63436556) * r0.xw;
  r0.x = r0.z * 2.1299057 + -r0.x;
  r0.z = r0.z * 1.38354754 + -r0.w;
  r2.z = r0.y * 4.30327368 + r0.z;
  r2.y = -r0.y * 2.79210424 + r0.x;
  r0.x = (float4(vignetteSpeed,0.0,0.0,0.0)).x * (float4(time_,fisheyeSize,fisheyeBend,vignetteAmount)).x;
  r0.y = 5 * r0.x;
  r0.y = cos(r0.y);
  r0.x = r0.y * 5 + r0.x;
  r0.x = sin(r0.x);
  r0.x = r0.x * 0.100000001 + 2.5;
  r0.xy = -r1.yz * r0.xx + float2(1,1);
  r0.x = r0.x * r0.y;
  r0.x = log2(r0.x);
  r0.x = (float4(time_,fisheyeSize,fisheyeBend,vignetteAmount)).w * r0.x;
  r0.x = exp2(r0.x);
  o0.xyz = r2.xyz * r0.xxx;
  o0.w = 1;
  return;
}
#elif defined(VHS_BLEED_ON) && !defined(VHS_FISHEYE_ON) && defined(VHS_OLD_THREE_PHASE) && !defined(VHS_VIGNETTE_ON)
// Original program 8, SHA256 882fbf5d7c8a72f30e1e3bc7533e88102e1eb6a65fb0b14c33e3f7c158e1155d




// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD2,
  float4 v1 : TEXCOORD1,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.yw = float2(0,0);
  r1.x = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r1.x = (float4(bleedAmount,0.0,0.0,0.0)).x * r1.x;
  r2.xyzw = float4(0.5,-20,-21,-19) * r1.xxxx;
  r0.xz = r2.yw;
  r2.yw = float2(0,0);
  r1.yz = v1.xy + -r2.xy;
  r2.xy = r1.yz + r2.zw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r0.xyzw = r1.yzyz + r0.xyzw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.zw).xyzw;
  r0.w = 0.274399996 * r3.y;
  r0.w = r3.x * 0.587000012 + -r0.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r0.ww;
  r0.w = 0.32159999 * r3.y;
  r0.w = r3.x * 0.114 + -r0.w;
  r4.y = r3.z * 0.311399996 + r0.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r3.xyzw = float4(0.00238160603,0.00238160603,-0.000226705,0.00238160603) * r4.xyzw;
  r0.w = 0.274399996 * r2.y;
  r0.w = r2.x * 0.587000012 + -r0.w;
  r4.xw = -r2.zz * float2(0.522899985,0.522899985) + r0.ww;
  r0.w = 0.32159999 * r2.y;
  r0.w = r2.x * 0.114 + -r0.w;
  r4.y = r2.z * 0.311399996 + r0.w;
  r4.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r2.xyzw = r4.xyzw * float4(0.00184556202,0.00184556202,0.000134710994,0.00184556202) + r3.xyzw;
  r0.w = 0.274399996 * r0.y;
  r0.w = r0.x * 0.587000012 + -r0.w;
  r3.xw = -r0.zz * float2(0.522899985,0.522899985) + r0.ww;
  r0.w = 0.32159999 * r0.y;
  r0.w = r0.x * 0.114 + -r0.w;
  r3.y = r0.z * 0.311399996 + r0.w;
  r3.z = dot(r0.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r3.xyzw * float4(0.00304017705,0.00304017705,-0.000777987996,0.00304017705) + r2.xyzw;
  r2.yw = float2(0,0);
  r3.xyzw = float4(-16,-18,-15,-17) * r1.xxxx;
  r2.xz = r3.yw;
  r2.xyzw = r2.xyzw + r1.yzyz;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.00383897591,0.00383897591,-0.000997808995,0.00383897591) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r4.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r4.y = r2.z * 0.311399996 + r1.w;
  r4.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.00479534082,0.00479534082,-0.000522802002,0.00479534082) + r0.xyzw;
  r3.yw = float2(0,0);
  r2.xyzw = r3.xyzw + r1.yzyz;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.00592531217,0.00592531217,0.000344691012,0.00592531217) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r3.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r3.y = r2.z * 0.311399996 + r1.w;
  r3.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r3.xyzw * float4(0.00724253384,0.00724253384,0.000768930011,0.00724253384) + r0.xyzw;
  r2.yw = float2(0,0);
  r3.xyzw = float4(-12,-14,-11,-13) * r1.xxxx;
  r2.xz = r3.yw;
  r2.xyzw = r2.xyzw + r1.yzyz;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0087570427,0.0087570427,0.00027559101,0.0087570427) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r4.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r4.y = r2.z * 0.311399996 + r1.w;
  r4.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0104739871,0.0104739871,-0.000373434013,0.0104739871) + r0.xyzw;
  r3.yw = float2(0,0);
  r2.xyzw = r3.xyzw + r1.yzyz;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0123923654,0.0123923654,0.000522796006,0.0123923654) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r3.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r3.y = r2.z * 0.311399996 + r1.w;
  r3.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r3.xyzw * float4(0.014503872,0.014503872,0.00381381693,0.014503872) + r0.xyzw;
  r2.yw = float2(0,0);
  r3.xyzw = float4(-8,-10,-7,-9) * r1.xxxx;
  r2.xz = r3.yw;
  r2.xyzw = r2.xyzw + r1.yzyz;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0167919565,0.0167919565,0.007502825,0.0167919565) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r4.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r4.y = r2.z * 0.311399996 + r1.w;
  r4.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0192311946,0.0192311946,0.00678600091,0.0192311946) + r0.xyzw;
  r3.yw = float2(0,0);
  r2.xyzw = r3.xyzw + r1.yzyz;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0217870697,0.0217870697,-0.00263672601,0.0217870697) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r3.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r3.y = r2.z * 0.311399996 + r1.w;
  r3.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r3.xyzw * float4(0.0244162511,0.0244162511,-0.0194611829,0.0244162511) + r0.xyzw;
  r2.yw = float2(0,0);
  r3.xyzw = float4(-4,-6,-3,-5) * r1.xxxx;
  r2.xz = r3.yw;
  r2.xyzw = r2.xyzw + r1.yzyz;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r4.y;
  r1.w = r4.x * 0.587000012 + -r1.w;
  r5.xw = -r4.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r4.y;
  r1.w = r4.x * 0.114 + -r1.w;
  r5.y = r4.z * 0.311399996 + r1.w;
  r5.z = dot(r4.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r5.xyzw * float4(0.0270674136,0.0270674136,-0.0337924808,0.0270674136) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r4.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r4.y = r2.z * 0.311399996 + r1.w;
  r4.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0296826139,0.0296826139,-0.0299219713,0.0296826139) + r0.xyzw;
  r3.yw = float2(0,0);
  r2.xyzw = r3.xyzw + r1.yzyz;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
  r1.w = 0.274399996 * r3.y;
  r1.w = r3.x * 0.587000012 + -r1.w;
  r4.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r3.y;
  r1.w = r3.x * 0.114 + -r1.w;
  r4.y = r3.z * 0.311399996 + r1.w;
  r4.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0321992002,0.0321992002,0.00503255194,0.0321992002) + r0.xyzw;
  r1.w = 0.274399996 * r2.y;
  r1.w = r2.x * 0.587000012 + -r1.w;
  r3.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r2.y;
  r1.w = r2.x * 0.114 + -r1.w;
  r3.y = r2.z * 0.311399996 + r1.w;
  r3.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r3.xyzw * float4(0.0345521979,0.0345521979,0.0712264627,0.0345521979) + r0.xyzw;
  r2.x = -2 * r1.x;
  r2.z = -r1.x;
  r2.yw = float2(0,0);
  r1.xw = r2.xy + r1.yz;
  r2.xy = r2.zw + r1.yz;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r1.yz).xyzw;
  r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, r1.xw).xyzw;
  r1.w = 0.274399996 * r1.y;
  r1.w = r1.x * 0.587000012 + -r1.w;
  r4.xw = -r1.zz * float2(0.522899985,0.522899985) + r1.ww;
  r1.w = 0.32159999 * r1.y;
  r1.w = r1.x * 0.114 + -r1.w;
  r4.y = r1.z * 0.311399996 + r1.w;
  r4.z = dot(r1.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r4.xyzw * float4(0.0366770066,0.0366770066,0.151755914,0.0366770066) + r0.xyzw;
  r1.x = 0.274399996 * r2.y;
  r1.x = r2.x * 0.587000012 + -r1.x;
  r1.xw = -r2.zz * float2(0.522899985,0.522899985) + r1.xx;
  r2.w = 0.32159999 * r2.y;
  r2.w = r2.x * 0.114 + -r2.w;
  r1.y = r2.z * 0.311399996 + r2.w;
  r1.z = dot(r2.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r1.xyzw * float4(0.0385123156,0.0385123156,0.218166471,0.0385123156) + r0.xyzw;
  r1.x = 0.274399996 * r3.y;
  r1.x = r3.x * 0.587000012 + -r1.x;
  r1.xw = -r3.zz * float2(0.522899985,0.522899985) + r1.xx;
  r2.x = 0.32159999 * r3.y;
  r2.x = r3.x * 0.114 + -r2.x;
  r1.y = r3.z * 0.311399996 + r2.x;
  r1.z = dot(r3.xyz, float3(0.298900008,0.595899999,0.211500004));
  r0.xyzw = r1.xyzw * float4(0.0400030427,0.0400030427,0.0712264627,0.0400030427) + r0.xyzw;
  r1.xy = float2(2.22793484,2.52450657) * r0.zw;
  r1.x = r1.x + r1.y;
  o0.x = r0.y * 2.52450657 + r1.x;
  r0.xw = float2(0.686665833,1.63436556) * r0.xw;
  r0.x = r0.z * 2.1299057 + -r0.x;
  r0.z = r0.z * 1.38354754 + -r0.w;
  o0.z = r0.y * 4.30327368 + r0.z;
  o0.y = -r0.y * 2.79210424 + r0.x;
  o0.w = 1;
  return;
}
#elif !defined(VHS_BLEED_ON) && !defined(VHS_FISHEYE_ON) && !defined(VHS_OLD_THREE_PHASE) && !defined(VHS_VIGNETTE_ON)
// Original program 7, SHA256 b74af205a50465258b8f756750e2bf403cce8c5371754a3e38c9da4bfe26073a







// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD2,
  float4 v1 : TEXCOORD1,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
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
  float4 v0 : TEXCOORD2,
  float4 v1 : TEXCOORD1,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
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
