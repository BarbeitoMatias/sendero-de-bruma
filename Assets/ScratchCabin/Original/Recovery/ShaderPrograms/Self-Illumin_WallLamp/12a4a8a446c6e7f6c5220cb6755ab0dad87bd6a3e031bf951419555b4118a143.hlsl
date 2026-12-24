#ifndef RECOVERED_UNIFORM__Emission
#define RECOVERED_UNIFORM__Emission
float _Emission;
#endif
#ifndef RECOVERED_UNIFORM__EmisColor
#define RECOVERED_UNIFORM__EmisColor
float4 _EmisColor;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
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
#ifndef RECOVERED_DECL__Illum
#define RECOVERED_DECL__Illum
Texture2D<float4> _Illum;
#endif
#ifndef RECOVERED_DECL_sampler_Illum
#define RECOVERED_DECL_sampler_Illum
SamplerState sampler_Illum;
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
  float2 v2 : TEXCOORD1,
  float w2 : TEXCOORD6,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(0.0,_Emission,0.0,0.0)).yyy * (float4(_EmisColor.x,_EmisColor.y,_EmisColor.z,_EmisColor.w)).xyz;
  r1.xyzw = _Illum.Sample(sampler_Illum, v1.zw).xyzw;
  r0.xyz = r1.xyz * r0.xyz;
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.xyz = r1.xyz * r0.xyz;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r1.xyz;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r0.xyz = r1.xyz * r2.xyz + r0.xyz;
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  r0.w = saturate(w2.x);
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = 1;
  return;
}