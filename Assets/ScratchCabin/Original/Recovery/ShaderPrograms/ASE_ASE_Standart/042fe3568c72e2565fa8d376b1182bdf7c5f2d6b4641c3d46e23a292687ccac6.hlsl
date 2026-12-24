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
#ifndef RECOVERED_UNIFORM_unity_ProbesOcclusion
#define RECOVERED_UNIFORM_unity_ProbesOcclusion
float4 unity_ProbesOcclusion;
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
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float3 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.y = v2.w;
  r0.z = v3.w;
  r0.w = v4.w;
  r1.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r0.yzw;
  r0.x = dot(r1.xyz, r1.xyz);
  r0.x = rsqrt(r0.x);
  r1.xyz = r1.xyz * r0.xxx;
  r0.x = dot(v5.xyz, v5.xyz);
  r0.x = rsqrt(r0.x);
  r2.xyz = v5.xyz * r0.xxx;
  r3.xy = (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).yz * v1.xy;
  r3.zw = ddx(r3.xy);
  r0.x = 0.00100000005 * (float4(_NormalMapDepth,_TilingX,_TilingY,_ParalaxOffset)).w;
  r4.x = v2.z;
  r4.y = v3.z;
  r4.z = v4.z;
  r1.w = dot(r4.xyz, r1.xyz);
  r1.w = r1.w * -8 + 16;
  r2.w = (int)r1.w;
  r1.w = trunc(r1.w);
  r1.w = 1 / r1.w;
  r2.xy = r2.xy / r2.zz;
  r2.xy = r2.xy * r0.xx;
  r3.xy = r2.xy * float2(0.5,0.5) + r3.xy;
  r4.xy = -r2.xy * r1.ww;
  r0.x = 1 + -r1.w;
  r5.x = (int)r2.w + 1;
  r2.zw = float2(0,0);
  r4.zw = r4.xy;
  r6.xyz = float3(0,1,0);
  r6.w = r0.x;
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
  r0.x = r1.w;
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
    r6.x = r5.w * r0.x;
    r9.z = -r5.w * r0.x + r8.x;
    r10.xy = r5.xy + r3.xy;
    r10.xyzw = _HeightMap.SampleGrad(sampler_HeightMap, r10.xy, r3.zwzz, r3.zwzz).xyzw;
    r7.w = cmp(r9.z < r10.x);
    r5.w = 1 + -r5.w;
    r10.yz = r5.ww * r2.xy;
    r5.w = r5.w * r0.x;
    r2.xy = r7.ww ? r7.xy : r10.yz;
    r4.zw = r7.ww ? r4.zw : r5.xy;
    r0.x = r7.w ? r6.x : r5.w;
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
  r0.x = dot(r3.xy, r3.xy);
  r0.x = min(1, r0.x);
  r0.x = 1 + -r0.x;
  r3.z = sqrt(r0.x);
  r4.xyzw = _Albedo.Sample(sampler_Albedo, r2.xy).xyzw;
  r5.xyz = (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz * r4.xyz;
  r6.x = dot(v2.xyz, r3.xyz);
  r6.y = dot(v3.xyz, r3.xyz);
  r6.z = dot(v4.xyz, r3.xyz);
  r0.x = dot(-r1.xyz, r6.xyz);
  r0.x = r0.x + r0.x;
  r1.xyz = r6.xyz * -r0.xxx + -r1.xyz;
  r3.xyzw = _MetallicMap.Sample(sampler_MetallicMap, r2.xy).xyzw;
  r7.xyzw = _SmoothnessMap.Sample(sampler_SmoothnessMap, r2.xy).xyzw;
  r0.x = r7.x + -r3.w;
  r0.x = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).y * r0.x + r3.w;
  r1.w = 1 + -r0.x;
  r1.w = r1.w + -r0.x;
  r0.x = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).x * r1.w + r0.x;
  r0.x = (float4(_SmoothRough,_SmoothFromMapSwitch,_Snoothness,0.0)).z * r0.x;
  r7.xyzw = _CubemapBlured.Sample(sampler_CubemapBlured, r1.xyz).xyzw;
  r1.xyzw = _Cubmap.Sample(sampler_Cubmap, r1.xyz).xyzw;
  r1.xyz = r1.xyz + -r7.xyz;
  r1.xyz = r0.xxx * r1.xyz + r7.xyz;
  r1.xyz = (float4(_CubemapColor.x,_CubemapColor.y,_CubemapColor.z,_CubemapColor.w)).xyz * r1.xyz;
  r1.w = 1 + -r3.x;
  r1.w = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).y * r1.w + r3.x;
  r1.w = (float4(_Metallic,_MetalicBrightnes,0.0,0.0)).x * r1.w;
  r2.z = saturate(r0.x);
  r3.xyz = r2.zzz * r1.xyz;
  r1.xyz = r1.xyz * r5.xyz + -r3.xyz;
  r1.xyz = r1.www * r1.xyz + r3.xyz;
  r1.xyz = r4.xyz * (float4(_AlbedoColor.x,_AlbedoColor.y,_AlbedoColor.z,_AlbedoColor.w)).xyz + r1.xyz;
  r2.xyzw = _EmissionMap.Sample(sampler_EmissionMap, r2.xy).xyzw;
  r3.xyz = r5.xyz * r2.www + -r2.xyz;
  r2.xyz = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).yyy * r3.xyz + r2.xyz;
  r2.xyz = (float4(_EmissionMultiplayer,_EmissionSwitch,0.0,0.0)).xxx * r2.xyz;
  r2.w = dot(r6.xyz, r6.xyz);
  r2.w = rsqrt(r2.w);
  r3.xyz = r6.xyz * r2.www;
  r2.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.w != 0) {
    r4.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r4.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r4.yzw;
    r4.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r4.yzw;
    r4.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.yzw;
    r4.xyz = r4.xxx ? r4.yzw : r0.yzw;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r4.y = 0.25 * r4.y;
    r5.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r5.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r4.y = max(r5.x, r4.y);
    r4.x = min(r4.y, r5.y);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r3.w = 1;
    r5.x = dot(r5.xyzw, r3.xyzw);
    r5.y = dot(r6.xyzw, r3.xyzw);
    r5.z = dot(r4.xyzw, r3.xyzw);
  } else {
    r3.w = 1;
    r5.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r3.xyzw);
    r5.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r3.xyzw);
    r5.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r3.xyzw);
  }
  r4.xyz = v7.xyz + r5.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r5.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r1.xyz;
  o1.xyz = r1.www * r5.xyz + float3(0.220916301,0.220916301,0.220916301);
  r1.w = -r1.w * 0.779083729 + 0.779083729;
  r1.xyz = r1.xyz * r1.www;
  r4.xyz = r1.xyz * r4.xyz;
  o2.xyz = r3.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  r2.xyz = (float4(_EmissionColor.x,_EmissionColor.y,_EmissionColor.z,_EmissionColor.w)).xyz * r2.xyz + r4.xyz;
  if (r2.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r0.yzw = r1.www ? r3.xyz : r0.yzw;
    r0.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.yzw;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.yzw;
    r0.y = r3.y * 0.25 + 0.75;
    r0.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r0.y, r0.z);
    o4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    o4.xyzw = (float4(unity_ProbesOcclusion.x,unity_ProbesOcclusion.y,unity_ProbesOcclusion.z,unity_ProbesOcclusion.w)).xyzw;
  }
  o3.xyz = exp2(-r2.xyz);
  o0.xyz = r1.xyz;
  o0.w = 1;
  o1.w = r0.x;
  o2.w = 1;
  o3.w = 1;
  return;
}