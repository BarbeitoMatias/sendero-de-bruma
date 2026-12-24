#ifndef RECOVERED_UNIFORM__Roughness
#define RECOVERED_UNIFORM__Roughness
float _Roughness;
#endif
#ifndef RECOVERED_UNIFORM__UV
#define RECOVERED_UNIFORM__UV
float _UV;
#endif
#ifndef RECOVERED_UNIFORM__Brightness
#define RECOVERED_UNIFORM__Brightness
float _Brightness;
#endif
#ifndef RECOVERED_UNIFORM__Contrast
#define RECOVERED_UNIFORM__Contrast
float _Contrast;
#endif
#ifndef RECOVERED_UNIFORM__Desaturation
#define RECOVERED_UNIFORM__Desaturation
float _Desaturation;
#endif
#ifndef RECOVERED_UNIFORM__Metallic
#define RECOVERED_UNIFORM__Metallic
float _Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_BoxMax
#define RECOVERED_UNIFORM_unity_SpecCube0_BoxMax
float4 unity_SpecCube0_BoxMax;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_BoxMin
#define RECOVERED_UNIFORM_unity_SpecCube0_BoxMin
float4 unity_SpecCube0_BoxMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_ProbePosition
#define RECOVERED_UNIFORM_unity_SpecCube0_ProbePosition
float4 unity_SpecCube0_ProbePosition;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_HDR
#define RECOVERED_UNIFORM_unity_SpecCube0_HDR
float4 unity_SpecCube0_HDR;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_BoxMax
#define RECOVERED_UNIFORM_unity_SpecCube1_BoxMax
float4 unity_SpecCube1_BoxMax;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_BoxMin
#define RECOVERED_UNIFORM_unity_SpecCube1_BoxMin
float4 unity_SpecCube1_BoxMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_ProbePosition
#define RECOVERED_UNIFORM_unity_SpecCube1_ProbePosition
float4 unity_SpecCube1_ProbePosition;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_HDR
#define RECOVERED_UNIFORM_unity_SpecCube1_HDR
float4 unity_SpecCube1_HDR;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_LODFade
#define RECOVERED_UNIFORM_unity_LODFade
float4 unity_LODFade;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_0
#define RECOVERED_DECL_Material_Texture2D_0
Texture2D<float4> Material_Texture2D_0;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_0
#define RECOVERED_DECL_samplerMaterial_Texture2D_0
SamplerState samplerMaterial_Texture2D_0;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_1
#define RECOVERED_DECL_Material_Texture2D_1
Texture2D<float4> Material_Texture2D_1;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_1
#define RECOVERED_DECL_samplerMaterial_Texture2D_1
SamplerState samplerMaterial_Texture2D_1;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_4
#define RECOVERED_DECL_Material_Texture2D_4
Texture2D<float4> Material_Texture2D_4;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_4
#define RECOVERED_DECL_samplerMaterial_Texture2D_4
SamplerState samplerMaterial_Texture2D_4;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_3
#define RECOVERED_DECL_Material_Texture2D_3
Texture2D<float4> Material_Texture2D_3;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_3
#define RECOVERED_DECL_samplerMaterial_Texture2D_3
SamplerState samplerMaterial_Texture2D_3;
#endif
#ifndef RECOVERED_DECL_unity_DitherMask
#define RECOVERED_DECL_unity_DitherMask
Texture2D<float4> unity_DitherMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_DitherMask
#define RECOVERED_DECL_samplerunity_DitherMask
SamplerState samplerunity_DitherMask;
#endif
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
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
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v2.w;
  r0.y = v3.w;
  r0.z = v4.w;
  r1.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xy = (float4(_UV,0.0,0.0,0.0)).xx * v1.xy;
  r3.xyzw = Material_Texture2D_0.Sample(samplerMaterial_Texture2D_0, r2.xy).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r3.xy, r3.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r3.z = sqrt(r0.w);
  r4.xyzw = Material_Texture2D_1.Sample(samplerMaterial_Texture2D_1, r2.xy).xyzw;
  r5.xyzw = Material_Texture2D_4.Sample(samplerMaterial_Texture2D_4, r2.xy).xyzw;
  r5.yzw = r4.xyz * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz + -r4.xyz;
  r4.xyz = r5.xxx * r5.yzw + r4.xyz;
  r4.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).xxx * r4.xyz;
  r4.xyz = log2(r4.xyz);
  r4.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).yyy * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r0.w = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r5.xyz = r0.www + -r4.xyz;
  r4.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).zzz * r5.xyz + r4.xyz;
  r2.xyzw = Material_Texture2D_3.Sample(samplerMaterial_Texture2D_3, r2.xy).xyzw;
  r0.w = 1 + -r2.x;
  r2.xy = float2(0.25,0.25) * v0.xy;
  r2.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r2.xy).xyzw;
  r1.w = cmp(0 < (float4(unity_LODFade.x,unity_LODFade.y,unity_LODFade.z,unity_LODFade.w)).x);
  r1.w = r1.w ? 1 : -1;
  r1.w = -r2.w * r1.w + (float4(unity_LODFade.x,unity_LODFade.y,unity_LODFade.z,unity_LODFade.w)).x;
  r1.w = cmp(r1.w < 0);
  if (r1.w != 0) discard;
  r2.x = dot(v2.xyz, r3.xyz);
  r2.y = dot(v3.xyz, r3.xyz);
  r2.z = dot(v4.xyz, r3.xyz);
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = r2.xyz * r1.www;
  r1.w = -r0.w * (float4(_Roughness,0.0,0.0,0.0)).x + 1;
  r2.w = dot(-r1.xyz, r2.xyz);
  r2.w = r2.w + r2.w;
  r3.xyz = r2.xyz * -r2.www + -r1.xyz;
  r5.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v5.xy).xyzw;
  r2.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r2.w != 0) {
    r2.w = dot(r3.xyz, r3.xyz);
    r2.w = rsqrt(r2.w);
    r6.xyz = r3.xyz * r2.www;
    r7.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r0.xyz;
    r7.xyz = r7.xyz / r6.xyz;
    r8.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r0.xyz;
    r8.xyz = r8.xyz / r6.xyz;
    r9.xyz = cmp(float3(0,0,0) < r6.xyz);
    r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
    r2.w = min(r7.x, r7.y);
    r2.w = min(r2.w, r7.z);
    r7.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r0.xyz;
    r6.xyz = r6.xyz * r2.www + r7.xyz;
  } else {
    r6.xyz = r3.xyz;
  }
  r2.w = -r1.w * 0.699999988 + 1.70000005;
  r2.w = r2.w * r1.w;
  r2.w = 6 * r2.w;
  r6.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r6.xyz, r2.w).xyzw;
  r3.w = -1 + r6.w;
  r3.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r3.w + 1;
  r3.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r3.w;
  r7.xyz = r3.www * r6.xyz;
  r4.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r4.w != 0) {
    r4.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r4.w != 0) {
      r4.w = dot(r3.xyz, r3.xyz);
      r4.w = rsqrt(r4.w);
      r8.xyz = r4.www * r3.xyz;
      r9.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r0.xyz;
      r9.xyz = r9.xyz / r8.xyz;
      r10.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r0.xyz;
      r10.xyz = r10.xyz / r8.xyz;
      r11.xyz = cmp(float3(0,0,0) < r8.xyz);
      r9.xyz = r11.xyz ? r9.xyz : r10.xyz;
      r4.w = min(r9.x, r9.y);
      r4.w = min(r4.w, r9.z);
      r0.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r0.xyz;
      r3.xyz = r8.xyz * r4.www + r0.xyz;
    }
    r8.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, r2.w).xyzw;
    r0.x = -1 + r8.w;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r0.x + 1;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r0.x;
    r0.xyz = r0.xxx * r8.xyz;
    r3.xyz = r3.www * r6.xyz + -r0.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r3.xyz + r0.xyz;
  }
  r0.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r4.xyz;
  r0.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).www * r0.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.w = -(float4(_Brightness,_Contrast,_Desaturation,_Metallic)).w * 0.779083729 + 0.779083729;
  r3.xyz = r4.xyz * r2.www;
  r1.x = dot(r2.xyz, r1.xyz);
  r1.y = r1.w * r1.w;
  r1.y = max(0.00200000009, r1.y);
  r1.y = 0.280000001 * r1.y;
  r1.y = -r1.y * r1.w + 1;
  r1.z = 1 + -r2.w;
  r0.w = saturate(r0.w * (float4(_Roughness,0.0,0.0,0.0)).x + r1.z);
  r1.yzw = r1.yyy * r7.xyz;
  r1.x = 1 + -abs(r1.x);
  r2.x = r1.x * r1.x;
  r2.x = r2.x * r2.x;
  r1.x = r2.x * r1.x;
  r2.xyz = r0.www + -r0.xyz;
  r0.xyz = r1.xxx * r2.xyz + r0.xyz;
  r0.xyz = r1.yzw * r0.xyz;
  r0.xyz = r3.xyz * r5.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).y * r0.w;
  r0.w = exp2(-r0.w);
  r0.w = min(1, r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  o0.w = 1;
  return;
}