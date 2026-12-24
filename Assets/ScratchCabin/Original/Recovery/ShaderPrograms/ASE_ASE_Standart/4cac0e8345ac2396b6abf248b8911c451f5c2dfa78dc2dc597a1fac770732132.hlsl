#ifndef RECOVERED_UNIFORM__EmissionSwitch
#define RECOVERED_UNIFORM__EmissionSwitch
float _EmissionSwitch;
#endif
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
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeParams
#define RECOVERED_UNIFORM_unity_ProbeVolumeParams
float4 unity_ProbeVolumeParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
#define RECOVERED_UNIFORM_unity_ProbeVolumeSizeInv
float3 unity_ProbeVolumeSizeInv;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeMin
#define RECOVERED_UNIFORM_unity_ProbeVolumeMin
float3 unity_ProbeVolumeMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
#define RECOVERED_UNIFORM_unity_ProbeVolumeWorldToObject
float4x4 unity_ProbeVolumeWorldToObject;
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
#ifndef RECOVERED_UNIFORM_unity_SHAr
#define RECOVERED_UNIFORM_unity_SHAr
float4 unity_SHAr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAg
#define RECOVERED_UNIFORM_unity_SHAg
float4 unity_SHAg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHAb
#define RECOVERED_UNIFORM_unity_SHAb
float4 unity_SHAb;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBr
#define RECOVERED_UNIFORM_unity_SHBr
float4 unity_SHBr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBg
#define RECOVERED_UNIFORM_unity_SHBg
float4 unity_SHBg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBb
#define RECOVERED_UNIFORM_unity_SHBb
float4 unity_SHBb;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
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
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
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
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v2.w;
  r0.y = v3.w;
  r0.z = v4.w;
  r1.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = v3.xyz * r1.yyy;
  r2.xyz = v2.xyz * r1.xxx + r2.xyz;
  r2.xyz = v4.xyz * r1.zzz + r2.xyz;
  r3.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).yz * v1.xy;
  r3.zw = ddx(r3.xy);
  r0.w = 0.00100000005 * (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).w;
  r4.x = v2.z;
  r4.y = v3.z;
  r4.z = v4.z;
  r1.w = dot(r4.xyz, r1.xyz);
  r1.w = r1.w * -8 + 16;
  r2.w = (int)r1.w;
  r1.w = trunc(r1.w);
  r1.w = 1 / r1.w;
  r2.xy = r2.xy / r2.zz;
  r2.xy = r2.xy * r0.ww;
  r3.xy = r2.xy * float2(0.5,0.5) + r3.xy;
  r4.xy = -r2.xy * r1.ww;
  r0.w = 1 + -r1.w;
  r5.x = (int)r2.w + 1;
  r2.zw = float2(0,0);
  r4.zw = r4.xy;
  r6.xyz = float3(0,1,0);
  r6.w = r0.w;
  r7.z = 0;
  while (true) {
    r8.x = cmp((int)r6.x >= (int)r5.x);
    if (r8.x != 0) break;
    r8.xy = r4.zw + r3.xy;
    r7.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r8.xy, r3.zwzz, r3.zwzz).yzxw;
    r8.x = cmp(r6.w < r7.z);
    r7.x = (int)r6.x + 1;
    r8.yz = -r2.xy * r1.ww + r4.zw;
    r7.w = r6.w + -r1.w;
    r2.zw = r8.xx ? r2.zw : r4.zw;
    r4.zw = r8.xx ? r4.zw : r8.yz;
    r5.yzw = r6.yzw;
    r7.y = r5.w;
    r6.xyzw = r8.xxxx ? r5.xyzw : r7.xyzw;
  }
  r2.xy = r4.xy;
  r4.zw = r2.zw;
  r0.w = r1.w;
  r8.xyz = r6.yzw;
  r8.w = r7.z;
  r5.xyz = float3(0,0,0);
  while (true) {
    r5.w = cmp((int)r5.z >= 2);
    if (r5.w != 0) break;
    r5.w = r8.y + -r8.x;
    r6.x = r8.y + -r8.w;
    r6.x = r6.x + r8.z;
    r6.x = r6.x + -r8.x;
    r5.w = r5.w / r6.x;
    r7.xy = r5.ww * r2.xy;
    r5.xy = r5.ww * r2.xy + r4.zw;
    r6.x = r5.w * r0.w;
    r9.z = -r5.w * r0.w + r8.x;
    r10.xy = r5.xy + r3.xy;
    r10.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r10.xy, r3.zwzz, r3.zwzz).xyzw;
    r7.w = cmp(r9.z < r10.x);
    r5.w = 1 + -r5.w;
    r10.yz = r5.ww * r2.xy;
    r5.w = r5.w * r0.w;
    r2.xy = r7.ww ? r7.xy : r10.yz;
    r4.zw = r7.ww ? r4.zw : r5.xy;
    r0.w = r7.w ? r6.x : r5.w;
    r9.xy = r8.xy;
    r9.w = r10.x;
    r8.xy = r9.zw;
    r8.xyzw = r7.wwww ? r9.xyzw : r8.xyzw;
    r5.z = (int)r5.z + 1;
  }
  r2.xy = r5.xy + r3.xy;
  r3.xyzw = _NormalMap.Sample(sampler_NormalMap, r2.xy).xyzw;
  r3.x = r3.x * r3.w;
  r2.zw = r3.xy * float2(2,2) + float2(-1,-1);
  r3.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).xx * r2.zw;
  r0.w = dot(r3.xy, r3.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r3.z = sqrt(r0.w);
  r4.xyzw = _Albedo.Sample(sampler_Albedo, r2.xy).xyzw;
  r5.xyz = (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz * r4.xyz;
  r6.x = dot(v2.xyz, r3.xyz);
  r6.y = dot(v3.xyz, r3.xyz);
  r6.z = dot(v4.xyz, r3.xyz);
  r0.w = dot(-r1.xyz, r6.xyz);
  r0.w = r0.w + r0.w;
  r3.xyz = r6.xyz * -r0.www + -r1.xyz;
  r7.xyzw = _MetallicMap.Sample(sampler_MetallicMap, r2.xy).xyzw;
  r8.xyzw = _SmoothnessMap.Sample(sampler_SmoothnessMap, r2.xy).xyzw;
  r0.w = r8.x + -r7.w;
  r0.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).y * r0.w + r7.w;
  r1.w = 1 + -r0.w;
  r1.w = r1.w + -r0.w;
  r0.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).x * r1.w + r0.w;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z * r0.w;
  r8.xyzw = _CubemapBlured.Sample(sampler_CubemapBlured, r3.xyz).xyzw;
  r3.xyzw = _Cubmap.Sample(sampler_Cubmap, r3.xyz).xyzw;
  r3.xyz = r3.xyz + -r8.xyz;
  r3.xyz = r1.www * r3.xyz + r8.xyz;
  r3.xyz = (float4(_CubemapColor.x,_CubemapColor.y,_CubemapColor.z,_CubemapColor.w)).xyz * r3.xyz;
  r2.z = 1 + -r7.x;
  r2.z = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).y * r2.z + r7.x;
  r2.z = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).x * r2.z;
  r1.w = saturate(r1.w);
  r7.xyz = r3.xyz * r1.www;
  r3.xyz = r3.xyz * r5.xyz + -r7.xyz;
  r3.xyz = r2.zzz * r3.xyz + r7.xyz;
  r3.xyz = r4.xyz * (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz + r3.xyz;
  r4.xyzw = _EmissionMap.Sample(sampler_EmissionMap, r2.xy).xyzw;
  r2.xyw = r5.xyz * r4.www + -r4.xyz;
  r2.xyw = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).yyy * r2.xyw + r4.xyz;
  r2.xyw = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).xxx * r2.xyw;
  r1.w = dot(r6.xyz, r6.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = r6.xyz * r1.www;
  r1.w = -r0.w * (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z + 1;
  r3.w = dot(-r1.xyz, r4.xyz);
  r3.w = r3.w + r3.w;
  r5.xyz = r4.xyz * -r3.www + -r1.xyz;
  r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r3.w != 0) {
    r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r6.xyz;
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r6.xyz;
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r6.xyz;
    r6.xyz = r3.www ? r6.xyz : r0.xyz;
    r6.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r6.xyz;
    r6.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r6.xyz;
    r3.w = 0.25 * r6.y;
    r5.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r6.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r3.w = max(r5.w, r3.w);
    r6.x = min(r3.w, r6.y);
    r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
    r8.xyz = float3(0.25,0,0) + r6.xzw;
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
    r6.xyz = float3(0.5,0,0) + r6.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.w = 1;
    r7.x = dot(r7.xyzw, r4.xyzw);
    r7.y = dot(r8.xyzw, r4.xyzw);
    r7.z = dot(r6.xyzw, r4.xyzw);
  } else {
    r4.w = 1;
    r7.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r7.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r7.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r6.xyzw = r4.xyzz * r4.yzzx;
  r8.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r6.xyzw);
  r8.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r6.xyzw);
  r8.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r6.xyzw);
  r3.w = r4.y * r4.y;
  r3.w = r4.x * r4.x + -r3.w;
  r6.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r3.www + r8.xyz;
  r6.xyz = r7.xyz + r6.xyz;
  r6.xyz = max(float3(0,0,0), r6.xyz);
  r6.xyz = log2(r6.xyz);
  r6.xyz = float3(0.416666657,0.416666657,0.416666657) * r6.xyz;
  r6.xyz = exp2(r6.xyz);
  r6.xyz = r6.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r6.xyz = max(float3(0,0,0), r6.xyz);
  r7.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v5.xy).xyzw;
  r6.xyz = r7.xyz + r6.xyz;
  r3.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r3.w != 0) {
    r3.w = dot(r5.xyz, r5.xyz);
    r3.w = rsqrt(r3.w);
    r7.xyz = r5.xyz * r3.www;
    r8.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r0.xyz;
    r8.xyz = r8.xyz / r7.xyz;
    r9.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r0.xyz;
    r9.xyz = r9.xyz / r7.xyz;
    r10.xyz = cmp(float3(0,0,0) < r7.xyz);
    r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
    r3.w = min(r8.x, r8.y);
    r3.w = min(r3.w, r8.z);
    r8.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r0.xyz;
    r7.xyz = r7.xyz * r3.www + r8.xyz;
  } else {
    r7.xyz = r5.xyz;
  }
  r3.w = -r1.w * 0.699999988 + 1.70000005;
  r3.w = r3.w * r1.w;
  r3.w = 6 * r3.w;
  r7.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r7.xyz, r3.w).xyzw;
  r4.w = -1 + r7.w;
  r4.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r4.w + 1;
  r4.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r4.w;
  r8.xyz = r4.www * r7.xyz;
  r5.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r5.w != 0) {
    r5.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r5.w != 0) {
      r5.w = dot(r5.xyz, r5.xyz);
      r5.w = rsqrt(r5.w);
      r9.xyz = r5.xyz * r5.www;
      r10.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r0.xyz;
      r10.xyz = r10.xyz / r9.xyz;
      r11.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r0.xyz;
      r11.xyz = r11.xyz / r9.xyz;
      r12.xyz = cmp(float3(0,0,0) < r9.xyz);
      r10.xyz = r12.xyz ? r10.xyz : r11.xyz;
      r5.w = min(r10.x, r10.y);
      r5.w = min(r5.w, r10.z);
      r0.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r0.xyz;
      r5.xyz = r9.xyz * r5.www + r0.xyz;
    }
    r5.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r5.xyz, r3.w).xyzw;
    r0.x = -1 + r5.w;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r0.x + 1;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r0.x;
    r0.xyz = r0.xxx * r5.xyz;
    r5.xyz = r4.www * r7.xyz + -r0.xyz;
    r8.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r0.xyz;
  }
  r0.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r3.xyz;
  r0.xyz = r2.zzz * r0.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.z = -r2.z * 0.779083729 + 0.779083729;
  r3.xyz = r3.xyz * r2.zzz;
  r1.x = dot(r4.xyz, r1.xyz);
  r1.y = r1.w * r1.w;
  r1.y = max(0.00200000009, r1.y);
  r1.y = 0.280000001 * r1.y;
  r1.y = -r1.y * r1.w + 1;
  r0.w = r0.w * (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z + -r2.z;
  r0.w = saturate(1 + r0.w);
  r1.yzw = r1.yyy * r8.xyz;
  r1.x = 1 + -abs(r1.x);
  r2.z = r1.x * r1.x;
  r2.z = r2.z * r2.z;
  r1.x = r2.z * r1.x;
  r4.xyz = r0.www + -r0.xyz;
  r0.xyz = r1.xxx * r4.xyz + r0.xyz;
  r0.xyz = r1.yzw * r0.xyz;
  r0.xyz = r3.xyz * r6.xyz + r0.xyz;
  r0.xyz = (float4(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z,_EmissionColor.w)).xyz * r2.xyw + r0.xyz;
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