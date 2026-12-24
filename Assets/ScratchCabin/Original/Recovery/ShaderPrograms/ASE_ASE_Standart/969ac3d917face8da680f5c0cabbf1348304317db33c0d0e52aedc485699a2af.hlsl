#ifndef RECOVERED_UNIFORM__NormalMapDepth
#define RECOVERED_UNIFORM__NormalMapDepth
float _NormalMapDepth;
#endif
#ifndef RECOVERED_UNIFORM__TilingX
#define RECOVERED_UNIFORM__TilingX
float _TilingX;
#endif
#ifndef RECOVERED_UNIFORM__TilingY
#define RECOVERED_UNIFORM__TilingY
float _TilingY;
#endif
#ifndef RECOVERED_UNIFORM__ParalaxOffset
#define RECOVERED_UNIFORM__ParalaxOffset
float _ParalaxOffset;
#endif
#ifndef RECOVERED_UNIFORM__AlbedoColor
#define RECOVERED_UNIFORM__AlbedoColor
float4 _AlbedoColor;
#endif
#ifndef RECOVERED_UNIFORM__SmoothRough
#define RECOVERED_UNIFORM__SmoothRough
float _SmoothRough;
#endif
#ifndef RECOVERED_UNIFORM__SmoothFromMapSwitch
#define RECOVERED_UNIFORM__SmoothFromMapSwitch
float _SmoothFromMapSwitch;
#endif
#ifndef RECOVERED_UNIFORM__Snoothness
#define RECOVERED_UNIFORM__Snoothness
float _Snoothness;
#endif
#ifndef RECOVERED_UNIFORM__CubemapColor
#define RECOVERED_UNIFORM__CubemapColor
float4 _CubemapColor;
#endif
#ifndef RECOVERED_UNIFORM__Metallic
#define RECOVERED_UNIFORM__Metallic
float _Metallic;
#endif
#ifndef RECOVERED_UNIFORM__MetalicBrightnes
#define RECOVERED_UNIFORM__MetalicBrightnes
float _MetalicBrightnes;
#endif
#ifndef RECOVERED_UNIFORM__EmissionColor
#define RECOVERED_UNIFORM__EmissionColor
float4 _EmissionColor;
#endif
#ifndef RECOVERED_UNIFORM__EmissionMultiplayer
#define RECOVERED_UNIFORM__EmissionMultiplayer
float _EmissionMultiplayer;
#endif
#ifndef RECOVERED_UNIFORM__EmissionSwitch
#define RECOVERED_UNIFORM__EmissionSwitch
float _EmissionSwitch;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_DECL__HeightMap
#define RECOVERED_DECL__HeightMap
Texture2D<float4> _HeightMap;
#endif
#ifndef RECOVERED_DECL_sampler_HeightMap
#define RECOVERED_DECL_sampler_HeightMap
SamplerState sampler_HeightMap;
#endif
#ifndef RECOVERED_DECL__NormalMap
#define RECOVERED_DECL__NormalMap
Texture2D<float4> _NormalMap;
#endif
#ifndef RECOVERED_DECL_sampler_NormalMap
#define RECOVERED_DECL_sampler_NormalMap
SamplerState sampler_NormalMap;
#endif
#ifndef RECOVERED_DECL__Albedo
#define RECOVERED_DECL__Albedo
Texture2D<float4> _Albedo;
#endif
#ifndef RECOVERED_DECL_sampler_Albedo
#define RECOVERED_DECL_sampler_Albedo
SamplerState sampler_Albedo;
#endif
#ifndef RECOVERED_DECL__MetallicMap
#define RECOVERED_DECL__MetallicMap
Texture2D<float4> _MetallicMap;
#endif
#ifndef RECOVERED_DECL_sampler_MetallicMap
#define RECOVERED_DECL_sampler_MetallicMap
SamplerState sampler_MetallicMap;
#endif
#ifndef RECOVERED_DECL__SmoothnessMap
#define RECOVERED_DECL__SmoothnessMap
Texture2D<float4> _SmoothnessMap;
#endif
#ifndef RECOVERED_DECL_sampler_SmoothnessMap
#define RECOVERED_DECL_sampler_SmoothnessMap
SamplerState sampler_SmoothnessMap;
#endif
#ifndef RECOVERED_DECL__CubemapBlured
#define RECOVERED_DECL__CubemapBlured
TextureCube<float4> _CubemapBlured;
#endif
#ifndef RECOVERED_DECL_sampler_CubemapBlured
#define RECOVERED_DECL_sampler_CubemapBlured
SamplerState sampler_CubemapBlured;
#endif
#ifndef RECOVERED_DECL__Cubmap
#define RECOVERED_DECL__Cubmap
TextureCube<float4> _Cubmap;
#endif
#ifndef RECOVERED_DECL_sampler_Cubmap
#define RECOVERED_DECL_sampler_Cubmap
SamplerState sampler_Cubmap;
#endif
#ifndef RECOVERED_DECL__EmissionMap
#define RECOVERED_DECL__EmissionMap
Texture2D<float4> _EmissionMap;
#endif
#ifndef RECOVERED_DECL_sampler_EmissionMap
#define RECOVERED_DECL_sampler_EmissionMap
SamplerState sampler_EmissionMap;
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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v2.w;
  r0.y = v3.w;
  r0.z = v4.w;
  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(v5.xyz, v5.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = v5.xyz * r0.www;
  r2.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).yz * v1.xy;
  r2.zw = ddx(r2.xy);
  r0.w = 0.00100000005 * (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).w;
  r3.x = v2.z;
  r3.y = v3.z;
  r3.z = v4.z;
  r1.w = dot(r3.xyz, r0.xyz);
  r1.w = r1.w * -8 + 16;
  r3.x = (int)r1.w;
  r1.w = trunc(r1.w);
  r1.w = 1 / r1.w;
  r1.xy = r1.xy / r1.zz;
  r1.xy = r1.xy * r0.ww;
  r2.xy = r1.xy * float2(0.5,0.5) + r2.xy;
  r3.yz = -r1.xy * r1.ww;
  r0.w = 1 + -r1.w;
  r4.x = (int)r3.x + 1;
  r3.xw = float2(0,0);
  r5.xy = r3.yz;
  r6.xyz = float3(0,1,0);
  r6.w = r0.w;
  r7.z = 0;
  while (true) {
    r1.z = cmp((int)r6.x >= (int)r4.x);
    if (r1.z != 0) break;
    r5.zw = r5.xy + r2.xy;
    r7.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r5.zw, r2.zwzz, r2.zwzz).yzxw;
    r1.z = cmp(r6.w < r7.z);
    r7.x = (int)r6.x + 1;
    r5.zw = -r1.xy * r1.ww + r5.xy;
    r7.w = r6.w + -r1.w;
    r3.xw = r1.zz ? r3.xw : r5.xy;
    r5.xy = r1.zz ? r5.xy : r5.zw;
    r4.yzw = r6.yzw;
    r7.y = r4.w;
    r6.xyzw = r1.zzzz ? r4.xyzw : r7.xyzw;
  }
  r1.xy = r3.yz;
  r4.xy = r3.xw;
  r4.zw = float2(0,0);
  r0.w = r1.w;
  r5.xyz = r6.yzw;
  r5.w = r7.z;
  r1.z = 0;
  while (true) {
    r6.x = cmp((int)r1.z >= 2);
    if (r6.x != 0) break;
    r6.x = r5.y + -r5.x;
    r7.x = r5.y + -r5.w;
    r7.x = r7.x + r5.z;
    r7.x = r7.x + -r5.x;
    r6.x = r6.x / r7.x;
    r7.xy = r6.xx * r1.xy;
    r4.zw = r6.xx * r1.xy + r4.xy;
    r7.w = r6.x * r0.w;
    r8.z = -r6.x * r0.w + r5.x;
    r9.xy = r4.zw + r2.xy;
    r9.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r9.xy, r2.zwzz, r2.zwzz).xyzw;
    r9.y = cmp(r8.z < r9.x);
    r6.x = 1 + -r6.x;
    r9.zw = r6.xx * r1.xy;
    r6.x = r6.x * r0.w;
    r1.xy = r9.yy ? r7.xy : r9.zw;
    r4.xy = r9.yy ? r4.xy : r4.zw;
    r0.w = r9.y ? r7.w : r6.x;
    r8.xy = r5.xy;
    r8.w = r9.x;
    r5.xy = r8.zw;
    r5.xyzw = r9.yyyy ? r8.xyzw : r5.xyzw;
    r1.z = (int)r1.z + 1;
  }
  r1.xy = r4.zw + r2.xy;
  r2.xyzw = _NormalMap.Sample(sampler_NormalMap, r1.xy).xyzw;
  r2.x = r2.x * r2.w;
  r1.zw = r2.xy * float2(2,2) + float2(-1,-1);
  r2.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).xx * r1.zw;
  r0.w = dot(r2.xy, r2.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r2.z = sqrt(r0.w);
  r3.xyzw = _Albedo.Sample(sampler_Albedo, r1.xy).xyzw;
  r4.xyz = (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz * r3.xyz;
  r5.x = dot(v2.xyz, r2.xyz);
  r5.y = dot(v3.xyz, r2.xyz);
  r5.z = dot(v4.xyz, r2.xyz);
  r0.w = dot(-r0.xyz, r5.xyz);
  r0.w = r0.w + r0.w;
  r0.xyz = r5.xyz * -r0.www + -r0.xyz;
  r2.xyzw = _MetallicMap.Sample(sampler_MetallicMap, r1.xy).xyzw;
  r6.xyzw = _SmoothnessMap.Sample(sampler_SmoothnessMap, r1.xy).xyzw;
  r0.w = r6.x + -r2.w;
  r0.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).y * r0.w + r2.w;
  r1.z = 1 + -r0.w;
  r1.z = r1.z + -r0.w;
  r0.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).x * r1.z + r0.w;
  r0.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z * r0.w;
  r6.xyzw = _CubemapBlured.Sample(sampler_CubemapBlured, r0.xyz).xyzw;
  r7.xyzw = _Cubmap.Sample(sampler_Cubmap, r0.xyz).xyzw;
  r0.xyz = r7.xyz + -r6.xyz;
  r0.xyz = r0.www * r0.xyz + r6.xyz;
  r0.xyz = (float4(_CubemapColor.x,_CubemapColor.y,_CubemapColor.z,_CubemapColor.w)).xyz * r0.xyz;
  r1.z = 1 + -r2.x;
  r1.z = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).y * r1.z + r2.x;
  r1.z = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).x * r1.z;
  r1.w = saturate(r0.w);
  r2.xyz = r1.www * r0.xyz;
  r0.xyz = r0.xyz * r4.xyz + -r2.xyz;
  r0.xyz = r1.zzz * r0.xyz + r2.xyz;
  r0.xyz = r3.xyz * (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz + r0.xyz;
  r2.xyzw = _EmissionMap.Sample(sampler_EmissionMap, r1.xy).xyzw;
  r1.xyw = r4.xyz * r2.www + -r2.xyz;
  r1.xyw = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).yyy * r1.xyw + r2.xyz;
  r1.xyw = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).xxx * r1.xyw;
  r2.x = dot(r5.xyz, r5.xyz);
  r2.x = rsqrt(r2.x);
  r2.xyz = r5.xyz * r2.xxx;
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r4.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r0.xyz;
  o1.xyz = r1.zzz * r4.xyz + float3(0.220916301,0.220916301,0.220916301);
  r1.z = -r1.z * 0.779083729 + 0.779083729;
  r0.xyz = r1.zzz * r0.xyz;
  r3.xyz = r0.xyz * r3.xyz;
  o2.xyz = r2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  r1.xyz = (float4(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z,_EmissionColor.w)).xyz * r1.xyw + r3.xyz;
  o4.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  o3.xyz = exp2(-r1.xyz);
  o0.xyz = r0.xyz;
  o0.w = 1;
  o1.w = r0.w;
  o2.w = 1;
  o3.w = 1;
  return;
}