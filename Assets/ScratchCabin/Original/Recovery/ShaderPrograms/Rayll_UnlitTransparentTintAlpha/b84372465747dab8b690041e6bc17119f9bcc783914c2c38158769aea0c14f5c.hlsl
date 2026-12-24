#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Transparency
#define RECOVERED_UNIFORM__Transparency
float _Transparency;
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
  float2 v0 : TEXCOORD0,
  float4 v1 : SV_POSITION0,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v0.xy).xyzw;
  r0.xyzw = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyzw * r0.xyzw;
  o0.w = (float4(_Transparency,0.0,0.0,0.0)).x * r0.w;
  o0.xyz = r0.xyz;
  return;
}