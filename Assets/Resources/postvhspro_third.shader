Shader "Hidden/postVHSPro_Third" {
	Properties {
		_MainTex ("Render Input", 2D) = "white" {}
		_LastTex ("Render Input", 2D) = "white" {}
		_FeedbackTex ("Render Input", 2D) = "white" {}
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
float4x4 unity_ObjectToWorld;
float4x4 unity_MatrixVP;
float feedbackAmount;
float feedbackFade;
float feedbackThresh;
float3 feedbackColor;
float4 _ScreenParams;
Texture2D<float4> _MainTex;
SamplerState sampler_MainTex;
Texture2D<float4> _LastTex;
SamplerState sampler_LastTex;
Texture2D<float4> _FeedbackTex;
SamplerState sampler_FeedbackTex;
#if 1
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
#if 1
// Original program 3, SHA256 b9885abeef54f9c89eafbf874b47c23bcc85ad42deb9abe38b8ab5f7d6b56e02












// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : TEXCOORD2,
  float4 v1 : TEXCOORD1,
  float4 v2 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _LastTex.Sample(sampler_LastTex, v1.xy).xyzw;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.x = -r1.x + r0.x;
  r0.x = r0.x + r0.y;
  r0.x = r0.x + -r1.y;
  r0.x = r0.x + r0.z;
  r0.x = r0.x + -r1.z;
  r0.x = 0.333333343 * abs(r0.x);
  r0.y = cmp(r0.x < (float4(feedbackAmount,feedbackFade,feedbackThresh,0.0)).z);
  r0.x = r0.y ? 0 : r0.x;
  r0.xyz = r1.xyz * r0.xxx;
  r0.xyz = -r0.xyz * (float4(feedbackAmount,feedbackFade,feedbackThresh,0.0)).xxx + float3(1,1,1);
  r1.xyzw = _FeedbackTex.Sample(sampler_FeedbackTex, v1.xy).xyzw;
  r2.x = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r2.y = 0;
  r2.zw = v1.xy + r2.xy;
  r2.xy = v1.xy + -r2.xy;
  r3.xyzw = _FeedbackTex.Sample(sampler_FeedbackTex, r2.xy).xyzw;
  r2.xyzw = _FeedbackTex.Sample(sampler_FeedbackTex, r2.zw).xyzw;
  r1.xyz = r2.xyz + r1.xyz;
  r1.xyz = r1.xyz + r3.xyz;
  r1.xyz = float3(0.333333343,0.333333343,0.333333343) * r1.xyz;
  r1.xyz = -r1.xyz * (float4(feedbackAmount,feedbackFade,feedbackThresh,0.0)).yyy + float3(1,1,1);
  r0.xyz = -r0.xyz * r1.xyz + float3(1,1,1);
  o0.xyz = (float4(feedbackColor.x,feedbackColor.y,feedbackColor.z,0.0)).xyz * r0.xyz;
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
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _LastTex.Sample(sampler_LastTex, v1.xy).xyzw;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.x = -r1.x + r0.x;
  r0.x = r0.x + r0.y;
  r0.x = r0.x + -r1.y;
  r0.x = r0.x + r0.z;
  r0.x = r0.x + -r1.z;
  r0.x = 0.333333343 * abs(r0.x);
  r0.y = cmp(r0.x < (float4(feedbackAmount,feedbackFade,feedbackThresh,0.0)).z);
  r0.x = r0.y ? 0 : r0.x;
  r0.xyz = r1.xyz * r0.xxx;
  r0.xyz = -r0.xyz * (float4(feedbackAmount,feedbackFade,feedbackThresh,0.0)).xxx + float3(1,1,1);
  r1.xyzw = _FeedbackTex.Sample(sampler_FeedbackTex, v1.xy).xyzw;
  r2.x = 1 / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).x;
  r2.y = 0;
  r2.zw = v1.xy + r2.xy;
  r2.xy = v1.xy + -r2.xy;
  r3.xyzw = _FeedbackTex.Sample(sampler_FeedbackTex, r2.xy).xyzw;
  r2.xyzw = _FeedbackTex.Sample(sampler_FeedbackTex, r2.zw).xyzw;
  r1.xyz = r2.xyz + r1.xyz;
  r1.xyz = r1.xyz + r3.xyz;
  r1.xyz = float3(0.333333343,0.333333343,0.333333343) * r1.xyz;
  r1.xyz = -r1.xyz * (float4(feedbackAmount,feedbackFade,feedbackThresh,0.0)).yyy + float3(1,1,1);
  r0.xyz = -r0.xyz * r1.xyz + float3(1,1,1);
  o0.xyz = (float4(feedbackColor.x,feedbackColor.y,feedbackColor.z,0.0)).xyz * r0.xyz;
  o0.w = 1;
  return;
}
#endif
ENDHLSL
} } Fallback Off
}
