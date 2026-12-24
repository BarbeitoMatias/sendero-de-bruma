#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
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
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
#endif
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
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
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL_unity_ShadowMask
#define RECOVERED_DECL_unity_ShadowMask
Texture2D<float4> unity_ShadowMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_ShadowMask
#define RECOVERED_DECL_samplerunity_ShadowMask
SamplerState samplerunity_ShadowMask;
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
  float2 w1 : TEXCOORD5,
  float3 v2 : TEXCOORD1,
  float w2 : TEXCOORD7,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v5.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = v3.xyz * r1.yyy;
  r2.xyz = v2.xyz * r1.xxx + r2.xyz;
  r2.xyz = v4.xyz * r1.zzz + r2.xyz;
  r3.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).yz * v1.xy;
  r3.zw = ddx(r3.xy);
  r1.w = 0.00100000005 * (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).w;
  r4.x = v2.z;
  r4.y = v3.z;
  r4.z = v4.z;
  r2.w = dot(r4.xyz, r1.xyz);
  r2.w = r2.w * -8 + 16;
  r4.x = (int)r2.w;
  r2.w = trunc(r2.w);
  r2.w = 1 / r2.w;
  r2.xy = r2.xy / r2.zz;
  r2.xy = r2.xy * r1.ww;
  r3.xy = r2.xy * float2(0.5,0.5) + r3.xy;
  r4.yz = -r2.xy * r2.ww;
  r1.w = 1 + -r2.w;
  r5.x = (int)r4.x + 1;
  r4.xw = float2(0,0);
  r6.xy = r4.yz;
  r7.xyz = float3(0,1,0);
  r7.w = r1.w;
  r8.z = 0;
  while (true) {
    r2.z = cmp((int)r7.x >= (int)r5.x);
    if (r2.z != 0) break;
    r6.zw = r6.xy + r3.xy;
    r8.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r6.zw, r3.zwzz, r3.zwzz).yzxw;
    r2.z = cmp(r7.w < r8.z);
    r8.x = (int)r7.x + 1;
    r6.zw = -r2.xy * r2.ww + r6.xy;
    r8.w = r7.w + -r2.w;
    r4.xw = r2.zz ? r4.xw : r6.xy;
    r6.xy = r2.zz ? r6.xy : r6.zw;
    r5.yzw = r7.yzw;
    r8.y = r5.w;
    r7.xyzw = r2.zzzz ? r5.xyzw : r8.xyzw;
  }
  r2.xy = r4.yz;
  r5.xy = r4.xw;
  r5.zw = float2(0,0);
  r1.w = r2.w;
  r6.xyz = r7.yzw;
  r6.w = r8.z;
  r2.z = 0;
  while (true) {
    r7.x = cmp((int)r2.z >= 2);
    if (r7.x != 0) break;
    r7.x = r6.y + -r6.x;
    r8.x = r6.y + -r6.w;
    r8.x = r8.x + r6.z;
    r8.x = r8.x + -r6.x;
    r7.x = r7.x / r8.x;
    r8.xy = r7.xx * r2.xy;
    r5.zw = r7.xx * r2.xy + r5.xy;
    r8.w = r7.x * r1.w;
    r9.z = -r7.x * r1.w + r6.x;
    r10.xy = r5.zw + r3.xy;
    r10.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r10.xy, r3.zwzz, r3.zwzz).xyzw;
    r10.y = cmp(r9.z < r10.x);
    r7.x = 1 + -r7.x;
    r10.zw = r7.xx * r2.xy;
    r7.x = r7.x * r1.w;
    r2.xy = r10.yy ? r8.xy : r10.zw;
    r5.xy = r10.yy ? r5.xy : r5.zw;
    r1.w = r10.y ? r8.w : r7.x;
    r9.xy = r6.xy;
    r9.w = r10.x;
    r6.xy = r9.zw;
    r6.xyzw = r10.yyyy ? r9.xyzw : r6.xyzw;
    r2.z = (int)r2.z + 1;
  }
  r2.xy = r5.zw + r3.xy;
  r3.xyzw = _NormalMap.Sample(sampler_NormalMap, r2.xy).xyzw;
  r3.x = r3.x * r3.w;
  r2.zw = r3.xy * float2(2,2) + float2(-1,-1);
  r3.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).xx * r2.zw;
  r1.w = dot(r3.xy, r3.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r3.z = sqrt(r1.w);
  r4.xyzw = _Albedo.Sample(sampler_Albedo, r2.xy).xyzw;
  r5.xyz = (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz * r4.xyz;
  r6.x = dot(v2.xyz, r3.xyz);
  r6.y = dot(v3.xyz, r3.xyz);
  r6.z = dot(v4.xyz, r3.xyz);
  r1.w = dot(-r1.xyz, r6.xyz);
  r1.w = r1.w + r1.w;
  r3.xyz = r6.xyz * -r1.www + -r1.xyz;
  r7.xyzw = _MetallicMap.Sample(sampler_MetallicMap, r2.xy).xyzw;
  r2.xyzw = _SmoothnessMap.Sample(sampler_SmoothnessMap, r2.xy).xyzw;
  r1.w = r2.x + -r7.w;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).y * r1.w + r7.w;
  r2.x = r1.w * -2 + 1;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).x * r2.x + r1.w;
  r2.x = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z * r1.w;
  r8.xyzw = _CubemapBlured.Sample(sampler_CubemapBlured, r3.xyz).xyzw;
  r3.xyzw = _Cubmap.Sample(sampler_Cubmap, r3.xyz).xyzw;
  r2.yzw = r3.xyz + -r8.xyz;
  r2.yzw = r2.xxx * r2.yzw + r8.xyz;
  r2.yzw = (float4(_CubemapColor.x,_CubemapColor.y,_CubemapColor.z,_CubemapColor.w)).xyz * r2.yzw;
  r3.x = 1 + -r7.x;
  r3.x = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).y * r3.x + r7.x;
  r3.x = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).x * r3.x;
  r2.x = saturate(r2.x);
  r3.yzw = r2.yzw * r2.xxx;
  r2.xyz = r2.yzw * r5.xyz + -r3.yzw;
  r2.xyz = r3.xxx * r2.xyz + r3.yzw;
  r2.xyz = r4.xyz * (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz + r2.xyz;
  r3.yz = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v5.yy;
  r3.yz = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v5.xx + r3.yz;
  r3.yz = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v5.zz + r3.yz;
  r3.yz = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r3.yz;
  r4.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r4.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r4.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r2.w = dot(r0.xyz, r4.xyz);
  r4.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v5.xyz;
  r3.w = dot(r4.xyz, r4.xyz);
  r3.w = sqrt(r3.w);
  r3.w = r3.w + -r2.w;
  r2.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.w + r2.w;
  r2.w = saturate(r2.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r3.w != 0) {
    r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v5.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v5.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r3.www ? r4.xyz : v5.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r3.w = r4.y * 0.25 + 0.75;
    r4.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r4.y, r3.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  }
  r3.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r4.xy = v6.zw / v0.ww;
  r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
  r2.w = saturate(r4.x + r2.w);
  r2.w = min(r2.w, r3.w);
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.yz).xyzw;
  r2.w = r4.w * r2.w;
  r3.y = dot(r6.xyz, r6.xyz);
  r3.y = rsqrt(r3.y);
  r3.yzw = r6.xyz * r3.yyy;
  r4.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.www;
  r5.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r2.xyz;
  r5.xyz = r3.xxx * r5.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.w = -r3.x * 0.779083729 + 0.779083729;
  r2.xyz = r2.xyz * r2.www;
  r1.w = -r1.w * (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z + 1;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.yzw, r1.xyz);
  r1.x = saturate(dot(r3.yzw, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r1.y = saturate(dot(r3.yzw, r0.xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = r0.x * r0.x;
  r0.y = dot(r0.yy, r1.ww);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.z = r0.z * r0.z;
  r1.z = r1.z * r1.z;
  r0.z = r1.z * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.z = 1 + -abs(r0.w);
  r2.w = r1.z * r1.z;
  r2.w = r2.w * r2.w;
  r1.z = r2.w * r1.z;
  r0.y = r0.y * r1.z + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w * r1.w;
  r0.z = max(0.00200000009, r0.z);
  r1.z = 1 + -r0.z;
  r1.w = abs(r0.w) * r1.z + r0.z;
  r1.z = r1.x * r1.z + r0.z;
  r0.w = r1.z * abs(r0.w);
  r0.w = r1.x * r1.w + r0.w;
  r0.w = 9.99999975e-006 + r0.w;
  r0.w = 0.5 / r0.w;
  r0.z = r0.z * r0.z;
  r1.z = r1.y * r0.z + -r1.y;
  r1.y = r1.z * r1.y + 1;
  r0.z = 0.318309873 * r0.z;
  r1.y = r1.y * r1.y + 1.00000001e-007;
  r0.z = r0.z / r1.y;
  r0.z = r0.w * r0.z;
  r0.z = 3.14159274 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r0.w = dot(r5.xyz, r5.xyz);
  r0.w = cmp(r0.w != 0.000000);
  r0.w = r0.w ? 1.000000 : 0;
  r0.z = r0.z * r0.w;
  r1.xyz = r4.xyz * r0.yyy;
  r0.yzw = r0.zzz * r4.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r3.xyz = float3(1,1,1) + -r5.xyz;
  r3.xyz = r3.xyz * r0.xxx + r5.xyz;
  r0.xyz = r3.xyz * r0.yzw;
  r0.xyz = r2.xyz * r1.xyz + r0.xyz;
  r0.w = w2.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).y * r0.w;
  r0.w = exp2(-r0.w);
  r0.w = min(1, r0.w);
  o0.xyz = r0.www * r0.xyz;
  o0.w = 1;
  return;
}