#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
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
  float2 v1 : TEXCOORD1,
  out float4 o0 : SV_Target0)
{
  float4 r0;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.x = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w * r0.w;
  r0.z = 0.9375 * r0.x;
  r0.xy = float2(0.25,0.25) * v0.xy;
  r0.xyzw = _DitherMaskLOD.Sample(sampler_DitherMaskLOD, r0.xyz).xyzw;
  r0.x = -0.00999999978 + r0.w;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  o0.xyzw = float4(0,0,0,0);
  return;
}