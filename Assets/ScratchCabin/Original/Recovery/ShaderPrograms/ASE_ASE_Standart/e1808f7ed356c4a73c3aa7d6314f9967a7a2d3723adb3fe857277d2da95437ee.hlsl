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
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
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
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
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
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_ShadowMask
#define RECOVERED_DECL_unity_ShadowMask
Texture2D<float4> unity_ShadowMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_ShadowMask
#define RECOVERED_DECL_samplerunity_ShadowMask
SamplerState samplerunity_ShadowMask;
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
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = v2.w;
  r0.y = v3.w;
  r0.z = v4.w;
  r1.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = r1.xyz * r0.www;
  r3.xyz = v3.xyz * r2.yyy;
  r3.xyz = v2.xyz * r2.xxx + r3.xyz;
  r3.xyz = v4.xyz * r2.zzz + r3.xyz;
  r4.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).yz * v1.xy;
  r4.zw = ddx(r4.xy);
  r1.w = 0.00100000005 * (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).w;
  r5.x = v2.z;
  r5.y = v3.z;
  r5.z = v4.z;
  r2.w = dot(r5.xyz, r2.xyz);
  r2.w = r2.w * -8 + 16;
  r3.w = (int)r2.w;
  r2.w = trunc(r2.w);
  r2.w = 1 / r2.w;
  r3.xy = r3.xy / r3.zz;
  r3.xy = r3.xy * r1.ww;
  r4.xy = r3.xy * float2(0.5,0.5) + r4.xy;
  r5.xy = -r3.xy * r2.ww;
  r1.w = 1 + -r2.w;
  r6.x = (int)r3.w + 1;
  r3.zw = float2(0,0);
  r5.zw = r5.xy;
  r7.xyz = float3(0,1,0);
  r7.w = r1.w;
  r8.z = 0;
  while (true) {
    r9.x = cmp((int)r7.x >= (int)r6.x);
    if (r9.x != 0) break;
    r9.xy = r5.zw + r4.xy;
    r8.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r9.xy, r4.zwzz, r4.zwzz).yzxw;
    r9.x = cmp(r7.w < r8.z);
    r8.x = (int)r7.x + 1;
    r9.yz = -r3.xy * r2.ww + r5.zw;
    r8.w = r7.w + -r2.w;
    r3.zw = r9.xx ? r3.zw : r5.zw;
    r5.zw = r9.xx ? r5.zw : r9.yz;
    r6.yzw = r7.yzw;
    r8.y = r6.w;
    r7.xyzw = r9.xxxx ? r6.xyzw : r8.xyzw;
  }
  r3.xy = r5.xy;
  r5.zw = r3.zw;
  r1.w = r2.w;
  r9.xyz = r7.yzw;
  r9.w = r8.z;
  r6.xyz = float3(0,0,0);
  while (true) {
    r6.w = cmp((int)r6.z >= 2);
    if (r6.w != 0) break;
    r6.w = r9.y + -r9.x;
    r7.x = r9.y + -r9.w;
    r7.x = r7.x + r9.z;
    r7.x = r7.x + -r9.x;
    r6.w = r6.w / r7.x;
    r8.xy = r6.ww * r3.xy;
    r6.xy = r6.ww * r3.xy + r5.zw;
    r7.x = r6.w * r1.w;
    r10.z = -r6.w * r1.w + r9.x;
    r11.xy = r6.xy + r4.xy;
    r11.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r11.xy, r4.zwzz, r4.zwzz).xyzw;
    r8.w = cmp(r10.z < r11.x);
    r6.w = 1 + -r6.w;
    r11.yz = r6.ww * r3.xy;
    r6.w = r6.w * r1.w;
    r3.xy = r8.ww ? r8.xy : r11.yz;
    r5.zw = r8.ww ? r5.zw : r6.xy;
    r1.w = r8.w ? r7.x : r6.w;
    r10.xy = r9.xy;
    r10.w = r11.x;
    r9.xy = r10.zw;
    r9.xyzw = r8.wwww ? r10.xyzw : r9.xyzw;
    r6.z = (int)r6.z + 1;
  }
  r3.xy = r6.xy + r4.xy;
  r4.xyzw = _NormalMap.Sample(sampler_NormalMap, r3.xy).xyzw;
  r4.x = r4.x * r4.w;
  r3.zw = r4.xy * float2(2,2) + float2(-1,-1);
  r4.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).xx * r3.zw;
  r1.w = dot(r4.xy, r4.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r4.z = sqrt(r1.w);
  r5.xyzw = _Albedo.Sample(sampler_Albedo, r3.xy).xyzw;
  r6.xyz = (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz * r5.xyz;
  r7.x = dot(v2.xyz, r4.xyz);
  r7.y = dot(v3.xyz, r4.xyz);
  r7.z = dot(v4.xyz, r4.xyz);
  r1.w = dot(-r2.xyz, r7.xyz);
  r1.w = r1.w + r1.w;
  r4.xyz = r7.xyz * -r1.www + -r2.xyz;
  r8.xyzw = _MetallicMap.Sample(sampler_MetallicMap, r3.xy).xyzw;
  r9.xyzw = _SmoothnessMap.Sample(sampler_SmoothnessMap, r3.xy).xyzw;
  r1.w = r9.x + -r8.w;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).y * r1.w + r8.w;
  r2.w = 1 + -r1.w;
  r2.w = r2.w + -r1.w;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).x * r2.w + r1.w;
  r2.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z * r1.w;
  r9.xyzw = _CubemapBlured.Sample(sampler_CubemapBlured, r4.xyz).xyzw;
  r4.xyzw = _Cubmap.Sample(sampler_Cubmap, r4.xyz).xyzw;
  r4.xyz = r4.xyz + -r9.xyz;
  r4.xyz = r2.www * r4.xyz + r9.xyz;
  r4.xyz = (float4(_CubemapColor.x,_CubemapColor.y,_CubemapColor.z,_CubemapColor.w)).xyz * r4.xyz;
  r3.z = 1 + -r8.x;
  r3.z = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).y * r3.z + r8.x;
  r3.z = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).x * r3.z;
  r2.w = saturate(r2.w);
  r8.xyz = r4.xyz * r2.www;
  r4.xyz = r4.xyz * r6.xyz + -r8.xyz;
  r4.xyz = r3.zzz * r4.xyz + r8.xyz;
  r4.xyz = r5.xyz * (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz + r4.xyz;
  r5.xyzw = _EmissionMap.Sample(sampler_EmissionMap, r3.xy).xyzw;
  r3.xyw = r6.xyz * r5.www + -r5.xyz;
  r3.xyw = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).yyy * r3.xyw + r5.xyz;
  r3.xyw = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).xxx * r3.xyw;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r2.w = dot(r1.xyz, r5.xyz);
  r5.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + r0.xyz;
  r4.w = dot(r5.xyz, r5.xyz);
  r4.w = sqrt(r4.w);
  r4.w = r4.w + -r2.w;
  r2.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r4.w + r2.w;
  r2.w = saturate(r2.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r4.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r4.w != 0) {
    r5.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r5.yzw;
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r5.yzw;
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r5.yzw;
    r5.xyz = r5.xxx ? r5.yzw : r0.xyz;
    r5.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r5.xyz;
    r5.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r5.xyz;
    r5.y = r5.y * 0.25 + 0.75;
    r6.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r5.x = max(r6.x, r5.y);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
  } else {
    r5.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  }
  r5.x = saturate(dot(r5.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r5.yz = v6.zw / v0.ww;
  r6.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r5.yz).xyzw;
  r2.w = saturate(r6.x + r2.w);
  r2.w = min(r2.w, r5.x);
  r5.x = dot(r7.xyz, r7.xyz);
  r5.x = rsqrt(r5.x);
  r5.xyz = r7.xyz * r5.xxx;
  r6.x = -r1.w * (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z + 1;
  r6.y = dot(-r2.xyz, r5.xyz);
  r6.y = r6.y + r6.y;
  r6.yzw = r5.xyz * -r6.yyy + -r2.xyz;
  r7.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.www;
  if (r4.w != 0) {
    r2.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r8.xyz;
    r8.xyz = r2.www ? r8.xyz : r0.xyz;
    r8.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r8.xyz;
    r8.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r8.xyz;
    r2.w = 0.25 * r8.y;
    r4.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r7.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r2.w = max(r4.w, r2.w);
    r8.x = min(r2.w, r7.w);
    r9.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xzw).xyzw;
    r10.xyz = float3(0.25,0,0) + r8.xzw;
    r10.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r10.xyz).xyzw;
    r8.xyz = float3(0.5,0,0) + r8.xzw;
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
    r5.w = 1;
    r9.x = dot(r9.xyzw, r5.xyzw);
    r9.y = dot(r10.xyzw, r5.xyzw);
    r9.z = dot(r8.xyzw, r5.xyzw);
  } else {
    r5.w = 1;
    r9.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r5.xyzw);
    r9.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r5.xyzw);
    r9.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r5.xyzw);
  }
  r8.xyz = v5.xyz + r9.xyz;
  r8.xyz = max(float3(0,0,0), r8.xyz);
  r8.xyz = log2(r8.xyz);
  r8.xyz = float3(0.416666657,0.416666657,0.416666657) * r8.xyz;
  r8.xyz = exp2(r8.xyz);
  r8.xyz = r8.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r8.xyz = max(float3(0,0,0), r8.xyz);
  r2.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r2.w != 0) {
    r2.w = dot(r6.yzw, r6.yzw);
    r2.w = rsqrt(r2.w);
    r9.xyz = r6.yzw * r2.www;
    r10.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r0.xyz;
    r10.xyz = r10.xyz / r9.xyz;
    r11.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r0.xyz;
    r11.xyz = r11.xyz / r9.xyz;
    r12.xyz = cmp(float3(0,0,0) < r9.xyz);
    r10.xyz = r12.xyz ? r10.xyz : r11.xyz;
    r2.w = min(r10.x, r10.y);
    r2.w = min(r2.w, r10.z);
    r10.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r0.xyz;
    r9.xyz = r9.xyz * r2.www + r10.xyz;
  } else {
    r9.xyz = r6.yzw;
  }
  r2.w = -r6.x * 0.699999988 + 1.70000005;
  r2.w = r6.x * r2.w;
  r2.w = 6 * r2.w;
  r9.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r9.xyz, r2.w).xyzw;
  r4.w = -1 + r9.w;
  r4.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r4.w + 1;
  r4.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r4.w;
  r10.xyz = r4.www * r9.xyz;
  r5.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r5.w != 0) {
    r5.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r5.w != 0) {
      r5.w = dot(r6.yzw, r6.yzw);
      r5.w = rsqrt(r5.w);
      r11.xyz = r6.yzw * r5.www;
      r12.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r0.xyz;
      r12.xyz = r12.xyz / r11.xyz;
      r13.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r0.xyz;
      r13.xyz = r13.xyz / r11.xyz;
      r14.xyz = cmp(float3(0,0,0) < r11.xyz);
      r12.xyz = r14.xyz ? r12.xyz : r13.xyz;
      r5.w = min(r12.x, r12.y);
      r5.w = min(r5.w, r12.z);
      r0.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r0.xyz;
      r6.yzw = r11.xyz * r5.www + r0.xyz;
    }
    r11.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r6.yzw, r2.w).xyzw;
    r0.x = -1 + r11.w;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r0.x + 1;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r0.x;
    r0.xyz = r0.xxx * r11.xyz;
    r6.yzw = r4.www * r9.xyz + -r0.xyz;
    r10.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r6.yzw + r0.xyz;
  }
  r0.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r4.xyz;
  r0.xyz = r3.zzz * r0.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.w = -r3.z * 0.779083729 + 0.779083729;
  r4.xyz = r4.xyz * r2.www;
  r1.xyz = r1.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r0.w = dot(r5.xyz, r2.xyz);
  r2.x = saturate(dot(r5.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r2.y = saturate(dot(r5.xyz, r1.xyz));
  r1.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r1.xyz));
  r1.y = r1.x * r1.x;
  r1.y = dot(r1.yy, r6.xx);
  r1.y = -0.5 + r1.y;
  r1.z = 1 + -r2.x;
  r2.z = r1.z * r1.z;
  r2.z = r2.z * r2.z;
  r1.z = r2.z * r1.z;
  r1.z = r1.y * r1.z + 1;
  r2.z = 1 + -abs(r0.w);
  r3.z = r2.z * r2.z;
  r3.z = r3.z * r3.z;
  r2.z = r3.z * r2.z;
  r1.y = r1.y * r2.z + 1;
  r1.y = r1.z * r1.y;
  r1.y = r1.y * r2.x;
  r1.z = r6.x * r6.x;
  r1.z = max(0.00200000009, r1.z);
  r3.z = 1 + -r1.z;
  r4.w = abs(r0.w) * r3.z + r1.z;
  r3.z = r2.x * r3.z + r1.z;
  r0.w = r3.z * abs(r0.w);
  r0.w = r2.x * r4.w + r0.w;
  r0.w = 9.99999975e-006 + r0.w;
  r0.w = 0.5 / r0.w;
  r3.z = r1.z * r1.z;
  r4.w = r2.y * r3.z + -r2.y;
  r2.y = r4.w * r2.y + 1;
  r3.z = 0.318309873 * r3.z;
  r2.y = r2.y * r2.y + 1.00000001e-007;
  r2.y = r3.z / r2.y;
  r0.w = r2.y * r0.w;
  r0.w = 3.14159274 * r0.w;
  r0.w = max(9.99999975e-005, r0.w);
  r0.w = sqrt(r0.w);
  r0.w = r0.w * r2.x;
  r1.z = 0.280000001 * r1.z;
  r1.z = -r1.z * r6.x + 1;
  r2.x = dot(r0.xyz, r0.xyz);
  r2.x = cmp(r2.x != 0.000000);
  r2.x = r2.x ? 1.000000 : 0;
  r0.w = r2.x * r0.w;
  r1.w = r1.w * (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z + -r2.w;
  r1.w = saturate(1 + r1.w);
  r2.xyw = r7.xyz * r1.yyy + r8.xyz;
  r5.xyz = r0.www * r7.xyz;
  r0.w = 1 + -r1.x;
  r1.x = r0.w * r0.w;
  r1.x = r1.x * r1.x;
  r0.w = r1.x * r0.w;
  r6.xyz = float3(1,1,1) + -r0.xyz;
  r6.xyz = r6.xyz * r0.www + r0.xyz;
  r5.xyz = r6.xyz * r5.xyz;
  r2.xyw = r4.xyz * r2.xyw + r5.xyz;
  r1.xyz = r1.zzz * r10.xyz;
  r4.xyz = r1.www + -r0.xyz;
  r0.xyz = r2.zzz * r4.xyz + r0.xyz;
  r0.xyz = r1.xyz * r0.xyz + r2.xyw;
  r0.xyz = (float4(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z,_EmissionColor.w)).xyz * r3.xyw + r0.xyz;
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