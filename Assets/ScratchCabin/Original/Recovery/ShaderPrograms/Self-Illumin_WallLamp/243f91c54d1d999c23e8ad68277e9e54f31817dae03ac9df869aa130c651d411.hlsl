#ifndef RECOVERED_UNIFORM__SpecColor
#define RECOVERED_UNIFORM__SpecColor
float4 _SpecColor;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__EmisColor
#define RECOVERED_UNIFORM__EmisColor
float4 _EmisColor;
#endif
#ifndef RECOVERED_UNIFORM__Shininess
#define RECOVERED_UNIFORM__Shininess
float _Shininess;
#endif
#ifndef RECOVERED_UNIFORM__Emission
#define RECOVERED_UNIFORM__Emission
float _Emission;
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
#ifndef RECOVERED_DECL__BumpMap
#define RECOVERED_DECL__BumpMap
Texture2D<float4> _BumpMap;
#endif
#ifndef RECOVERED_DECL_sampler_BumpMap
#define RECOVERED_DECL_sampler_BumpMap
SamplerState sampler_BumpMap;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
#endif
#ifndef RECOVERED_DECL_unity_ShadowMask
#define RECOVERED_DECL_unity_ShadowMask
Texture2D<float4> unity_ShadowMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_ShadowMask
#define RECOVERED_DECL_samplerunity_ShadowMask
SamplerState samplerunity_ShadowMask;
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
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  o0.w = 1;
  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  o0.xyz = r1.xyz;
  r2.xyz = (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz * r0.www;
  o1.xyz = float3(0.318309873,0.318309873,0.318309873) * r2.xyz;
  o1.w = (float4(_Shininess,_Emission,0.0,0.0)).x;
  r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
  r2.x = r2.x * r2.w;
  r2.xy = r2.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r2.xy, r2.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r2.z = sqrt(r0.w);
  r3.x = dot(v3.xyz, r2.xyz);
  r3.y = dot(v4.xyz, r2.xyz);
  r3.z = dot(v5.xyz, r2.xyz);
  r0.w = dot(r3.xyz, r3.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r3.xyz * r0.www;
  o2.xyz = r2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r2.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r1.xyz = r2.xyz * r1.xyz;
  r2.xyz = (float4(_Shininess,_Emission,0.0,0.0)).yyy * (float4(_EmisColor.x,_EmisColor.y,_EmisColor.z,_EmisColor.w)).xyz;
  r3.xyzw = _Illum.Sample(sampler_Illum, v1.zw).xyzw;
  r2.xyz = r3.xyz * r2.xyz;
  r0.xyz = r2.xyz * r0.xyz + r1.xyz;
  o3.xyz = exp2(-r0.xyz);
  o3.w = 1;
  o4.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  return;
}