#ifndef RECOVERED_UNIFORM__SpecColor
#define RECOVERED_UNIFORM__SpecColor
float4 _SpecColor;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Glossiness
#define RECOVERED_UNIFORM__Glossiness
float _Glossiness;
#endif
#ifndef RECOVERED_UNIFORM__OcclusionStrength
#define RECOVERED_UNIFORM__OcclusionStrength
float _OcclusionStrength;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__BumpScale
#define RECOVERED_UNIFORM__BumpScale
float _BumpScale;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__BumpMap
#define RECOVERED_DECL__BumpMap
Texture2D<float4> _BumpMap;
#endif
#ifndef RECOVERED_DECL_sampler_BumpMap
#define RECOVERED_DECL_sampler_BumpMap
SamplerState sampler_BumpMap;
#endif
#ifndef RECOVERED_DECL__OcclusionMap
#define RECOVERED_DECL__OcclusionMap
Texture2D<float4> _OcclusionMap;
#endif
#ifndef RECOVERED_DECL_sampler_OcclusionMap
#define RECOVERED_DECL_sampler_OcclusionMap
SamplerState sampler_OcclusionMap;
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
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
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
  r0.w = max((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).x, (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).y);
  r0.w = max((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).z, r0.w);
  r0.w = 1 + -r0.w;
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.xy).xyzw;
  r1.x = 1 + -(float4(0.0,_OcclusionStrength,0.0,0.0)).y;
  r0.w = r1.y * (float4(0.0,_OcclusionStrength,0.0,0.0)).y + r1.x;
  o0.xyzw = r0.xyzw;
  o1.xyz = (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  o1.w = (float4(_BumpScale,0.0,0.0,_Glossiness)).w;
  r1.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.xy).xyzw;
  r1.x = r1.x * r1.w;
  r1.xy = r1.xy * float2(2,2) + float2(-1,-1);
  r1.xy = (float4(_BumpScale,0.0,0.0,_Glossiness)).xx * r1.xy;
  r2.xyz = v4.xyz * r1.yyy;
  r2.xyz = v3.xyz * r1.xxx + r2.xyz;
  r1.x = dot(r1.xy, r1.xy);
  r1.x = min(1, r1.x);
  r1.x = 1 + -r1.x;
  r1.x = sqrt(r1.x);
  r1.xyz = v5.xyz * r1.xxx + r2.xyz;
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  o2.xyz = r1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r1.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r1.xyz = r1.xyz * r0.www;
  r0.xyz = r1.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o3.w = 1;
  return;
}