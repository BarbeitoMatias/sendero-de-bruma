#ifndef RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
#define RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
float4 _ShadowMapTexture_TexelSize;
#endif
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
#ifndef RECOVERED_UNIFORM_unity_WorldToShadow
#define RECOVERED_UNIFORM_unity_WorldToShadow
float4x4 unity_WorldToShadow[4];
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
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
#endif
#ifndef RECOVERED_DECL__LightTextureB0
#define RECOVERED_DECL__LightTextureB0
Texture2D<float4> _LightTextureB0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTextureB0
#define RECOVERED_DECL_sampler_LightTextureB0
SamplerState sampler_LightTextureB0;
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerComparisonState sampler_ShadowMapTexture;
#endif
















































// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD7,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v5.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v5.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  r4.xyz = v3.xyz * r3.yyy;
  r4.xyz = v2.xyz * r3.xxx + r4.xyz;
  r4.xyz = v4.xyz * r3.zzz + r4.xyz;
  r5.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).yz * v1.xy;
  r5.zw = ddx(r5.xy);
  r1.w = 0.00100000005 * (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).w;
  r6.x = v2.z;
  r6.y = v3.z;
  r6.z = v4.z;
  r2.w = dot(r6.xyz, r3.xyz);
  r2.w = r2.w * -8 + 16;
  r3.w = (int)r2.w;
  r2.w = trunc(r2.w);
  r2.w = 1 / r2.w;
  r4.xy = r4.xy / r4.zz;
  r4.xy = r4.xy * r1.ww;
  r4.zw = r4.xy * float2(0.5,0.5) + r5.xy;
  r5.xy = -r4.xy * r2.ww;
  r1.w = 1 + -r2.w;
  r6.x = (int)r3.w + 1;
  r7.xy = float2(0,0);
  r7.zw = r5.xy;
  r8.xyz = float3(0,1,0);
  r8.w = r1.w;
  r9.z = 0;
  while (true) {
    r3.w = cmp((int)r8.x >= (int)r6.x);
    if (r3.w != 0) break;
    r10.xy = r7.zw + r4.zw;
    r9.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r10.xy, r5.zwzz, r5.zwzz).yzxw;
    r3.w = cmp(r8.w < r9.z);
    r9.x = (int)r8.x + 1;
    r10.xy = -r4.xy * r2.ww + r7.zw;
    r9.w = r8.w + -r2.w;
    r7.xy = r3.ww ? r7.xy : r7.zw;
    r7.zw = r3.ww ? r7.zw : r10.xy;
    r6.yzw = r8.yzw;
    r9.y = r6.w;
    r8.xyzw = r3.wwww ? r6.xyzw : r9.xyzw;
  }
  r4.xy = r5.xy;
  r6.xy = r7.xy;
  r6.zw = float2(0,0);
  r1.w = r2.w;
  r10.xyz = r8.yzw;
  r10.w = r9.z;
  r3.w = 0;
  while (true) {
    r7.z = cmp((int)r3.w >= 2);
    if (r7.z != 0) break;
    r7.zw = r10.yy + -r10.xw;
    r7.w = r7.w + r10.z;
    r7.w = r7.w + -r10.x;
    r7.z = r7.z / r7.w;
    r9.xy = r7.zz * r4.xy;
    r6.zw = r7.zz * r4.xy + r6.xy;
    r7.w = r7.z * r1.w;
    r11.z = -r7.z * r1.w + r10.x;
    r12.xy = r6.zw + r4.zw;
    r12.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r12.xy, r5.zwzz, r5.zwzz).xyzw;
    r8.x = cmp(r11.z < r12.x);
    r7.z = 1 + -r7.z;
    r12.yz = r7.zz * r4.xy;
    r7.z = r7.z * r1.w;
    r4.xy = r8.xx ? r9.xy : r12.yz;
    r6.xy = r8.xx ? r6.xy : r6.zw;
    r1.w = r8.x ? r7.w : r7.z;
    r11.xy = r10.xy;
    r11.w = r12.x;
    r10.xy = r11.zw;
    r10.xyzw = r8.xxxx ? r11.xyzw : r10.xyzw;
    r3.w = (int)r3.w + 1;
  }
  r4.xy = r6.zw + r4.zw;
  r5.xyzw = _NormalMap.Sample(sampler_NormalMap, r4.xy).xyzw;
  r5.x = r5.x * r5.w;
  r4.zw = r5.xy * float2(2,2) + float2(-1,-1);
  r5.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).xx * r4.zw;
  r1.w = dot(r5.xy, r5.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r5.z = sqrt(r1.w);
  r6.xyzw = _Albedo.Sample(sampler_Albedo, r4.xy).xyzw;
  r7.xyz = (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz * r6.xyz;
  r8.x = dot(v2.xyz, r5.xyz);
  r8.y = dot(v3.xyz, r5.xyz);
  r8.z = dot(v4.xyz, r5.xyz);
  r1.w = dot(-r3.xyz, r8.xyz);
  r1.w = r1.w + r1.w;
  r5.xyz = r8.xyz * -r1.www + -r3.xyz;
  r9.xyzw = _MetallicMap.Sample(sampler_MetallicMap, r4.xy).xyzw;
  r4.xyzw = _SmoothnessMap.Sample(sampler_SmoothnessMap, r4.xy).xyzw;
  r1.w = r4.x + -r9.w;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).y * r1.w + r9.w;
  r2.w = r1.w * -2 + 1;
  r1.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).x * r2.w + r1.w;
  r2.w = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z * r1.w;
  r4.xyzw = _CubemapBlured.Sample(sampler_CubemapBlured, r5.xyz).xyzw;
  r5.xyzw = _Cubmap.Sample(sampler_Cubmap, r5.xyz).xyzw;
  r5.xyz = r5.xyz + -r4.xyz;
  r4.xyz = r2.www * r5.xyz + r4.xyz;
  r4.xyz = (float4(_CubemapColor.x,_CubemapColor.y,_CubemapColor.z,_CubemapColor.w)).xyz * r4.xyz;
  r3.w = 1 + -r9.x;
  r3.w = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).y * r3.w + r9.x;
  r3.w = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).x * r3.w;
  r2.w = saturate(r2.w);
  r5.xyz = r4.xyz * r2.www;
  r4.xyz = r4.xyz * r7.xyz + -r5.xyz;
  r4.xyz = r3.www * r4.xyz + r5.xyz;
  r4.xyz = r6.xyz * (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz + r4.xyz;
  r5.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v5.yyyy;
  r5.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v5.xxxx + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v5.zzzz + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r5.xyzw;
  r6.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r6.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r6.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r2.x = dot(r2.xyz, r6.xyz);
  r2.yzw = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v5.xyz;
  r2.y = dot(r2.yzw, r2.yzw);
  r2.y = sqrt(r2.y);
  r2.y = r2.y + -r2.x;
  r2.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.y + r2.x;
  r2.x = saturate(r2.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.y != 0) {
    r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v5.yyy;
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v5.xxx + r6.xyz;
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.zzz + r6.xyz;
    r6.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r6.xyz;
    r2.yzw = r2.yyy ? r6.xyz : v5.xyz;
    r2.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.yzw;
    r6.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.yzw;
    r2.y = r6.y * 0.25 + 0.75;
    r2.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r6.x = max(r2.y, r2.z);
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
  } else {
    r6.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v7.xy).xyzw;
  }
  r2.y = saturate(dot(r6.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.z = cmp(r2.x < 0.99000001);
  if (r2.z != 0) {
    r6.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v5.yyyy;
    r6.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v5.xxxx + r6.xyzw;
    r6.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v5.zzzz + r6.xyzw;
    r6.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r6.xyzw;
    r6.xyz = r6.xyz / r6.www;
    r2.zw = r6.xy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r2.zw = floor(r2.zw);
    r6.xy = r6.xy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r2.zw;
    r7.xyzw = float4(0.5,1,0.5,1) + r6.xxyy;
    r9.xw = r7.xz * r7.xz;
    r7.xz = r9.xw * float2(0.5,0.5) + -r6.xy;
    r10.xy = float2(1,1) + -r6.xy;
    r10.zw = min(float2(0,0), r6.xy);
    r10.xy = -r10.zw * r10.zw + r10.xy;
    r6.xy = max(float2(0,0), r6.xy);
    r6.xy = -r6.xy * r6.xy + r7.yw;
    r11.x = r7.x;
    r11.y = r10.x;
    r11.z = r6.x;
    r11.w = r9.x;
    r11.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r11.xyzw;
    r9.x = r7.z;
    r9.y = r10.y;
    r9.z = r6.y;
    r7.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r9.xyzw;
    r9.xyzw = r11.xzxz + r11.ywyw;
    r10.xyzw = r7.xxzz + r7.yyww;
    r6.xy = r11.yw / r9.zw;
    r6.xy = float2(-1.5,0.5) + r6.xy;
    r7.xy = r7.yw / r10.yw;
    r7.xy = float2(-1.5,0.5) + r7.xy;
    r11.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r6.xy;
    r11.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r7.xy;
    r7.xyzw = r10.xyzw * r9.xyzw;
    r9.xyzw = r2.zwzw * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r11.xzyz;
    r4.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.xy, r6.z).x;
    r6.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.zw, r6.z).x;
    r6.x = r7.y * r6.x;
    r4.w = r7.x * r4.w + r6.x;
    r9.xyzw = r2.zwzw * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r11.xwyw;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.xy, r6.z).x;
    r2.z = r7.z * r2.z + r4.w;
    r2.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.zw, r6.z).x;
    r2.z = r7.w * r2.w + r2.z;
    r2.w = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.z = r2.z * r2.w + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.z = 1;
  }
  r2.y = r2.y + -r2.z;
  r2.x = r2.x * r2.y + r2.z;
  r2.y = cmp(0 < r5.z);
  r2.y = r2.y ? 1.000000 : 0;
  r2.zw = r5.xy / r5.ww;
  r2.zw = float2(0.5,0.5) + r2.zw;
  r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.zw).xyzw;
  r2.y = r6.w * r2.y;
  r2.z = dot(r5.xyz, r5.xyz);
  r5.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.zz).xyzw;
  r2.y = r5.x * r2.y;
  r2.x = r2.y * r2.x;
  r2.y = dot(r8.xyz, r8.xyz);
  r2.y = rsqrt(r2.y);
  r2.yzw = r8.xyz * r2.yyy;
  r5.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.xxx;
  r6.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r4.xyz;
  r6.xyz = r3.www * r6.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.x = -r3.w * 0.779083729 + 0.779083729;
  r4.xyz = r4.xyz * r2.xxx;
  r1.w = -r1.w * (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z + 1;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.yzw, r3.xyz);
  r2.x = saturate(dot(r2.yzw, r1.xyz));
  r2.y = saturate(dot(r2.yzw, r0.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = r0.x * r0.x;
  r0.y = dot(r0.yy, r1.ww);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r2.x;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w * r1.w;
  r0.z = max(0.00200000009, r0.z);
  r1.x = 1 + -r0.z;
  r1.y = abs(r0.w) * r1.x + r0.z;
  r1.x = r2.x * r1.x + r0.z;
  r0.w = r1.x * abs(r0.w);
  r0.w = r2.x * r1.y + r0.w;
  r0.w = 9.99999975e-006 + r0.w;
  r0.w = 0.5 / r0.w;
  r0.z = r0.z * r0.z;
  r1.x = r2.y * r0.z + -r2.y;
  r1.x = r1.x * r2.y + 1;
  r0.z = 0.318309873 * r0.z;
  r1.x = r1.x * r1.x + 1.00000001e-007;
  r0.z = r0.z / r1.x;
  r0.z = r0.w * r0.z;
  r0.z = 3.14159274 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r2.xx;
  r0.w = dot(r6.xyz, r6.xyz);
  r0.w = cmp(r0.w != 0.000000);
  r0.w = r0.w ? 1.000000 : 0;
  r0.z = r0.z * r0.w;
  r1.xyz = r5.xyz * r0.yyy;
  r0.yzw = r0.zzz * r5.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r2.xyz = float3(1,1,1) + -r6.xyz;
  r2.xyz = r2.xyz * r0.xxx + r6.xyz;
  r0.xyz = r2.xyz * r0.yzw;
  r0.xyz = r4.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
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