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
  float4 r0,r1;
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
  o0.xyz = r0.xyz * r0.www;
  r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.xy).xyzw;
  r0.x = 1 + -(float4(0.0,_OcclusionStrength,0.0,0.0)).y;
  o0.w = r0.y * (float4(0.0,_OcclusionStrength,0.0,0.0)).y + r0.x;
  o1.xyz = (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  o1.w = (float4(_BumpScale,0.0,0.0,_Glossiness)).w;
  r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.xy).xyzw;
  r0.x = r0.x * r0.w;
  r0.xy = r0.xy * float2(2,2) + float2(-1,-1);
  r0.xy = (float4(_BumpScale,0.0,0.0,_Glossiness)).xx * r0.xy;
  r1.xyz = v4.xyz * r0.yyy;
  r1.xyz = v3.xyz * r0.xxx + r1.xyz;
  r0.x = dot(r0.xy, r0.xy);
  r0.x = min(1, r0.x);
  r0.x = 1 + -r0.x;
  r0.x = sqrt(r0.x);
  r0.xyz = v5.xyz * r0.xxx + r1.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  o2.xyz = r0.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  o3.xyzw = float4(1,1,1,1);
  return;
}