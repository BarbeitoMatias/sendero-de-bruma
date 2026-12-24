#ifndef RECOVERED_UNIFORM__OcclusionStrength
#define RECOVERED_UNIFORM__OcclusionStrength
float _OcclusionStrength;
#endif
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
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__BumpScale
#define RECOVERED_UNIFORM__BumpScale
float _BumpScale;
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL__OcclusionMap
#define RECOVERED_DECL__OcclusionMap
Texture2D<float4> _OcclusionMap;
#endif
#ifndef RECOVERED_DECL_sampler_OcclusionMap
#define RECOVERED_DECL_sampler_OcclusionMap
SamplerState sampler_OcclusionMap;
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
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r0.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r0.xyz;
  r0.w = r0.w * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).w + -(float4(_Cutoff,0.0,0.0,0.0)).x;
  r0.w = cmp(r0.w < 0);
  if (r0.w != 0) discard;
  r0.w = max((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).x, (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).y);
  r0.w = max((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).z, r0.w);
  r0.w = 1 + -r0.w;
  r0.xyz = r0.xyz * r0.www;
  r1.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.xy).xyzw;
  r1.x = r1.x * r1.w;
  r1.xy = r1.xy * float2(2,2) + float2(-1,-1);
  r1.xy = (float4(_BumpScale,0.0,0.0,_Glossiness)).xx * r1.xy;
  r1.z = dot(r1.xy, r1.xy);
  r1.z = min(1, r1.z);
  r1.z = 1 + -r1.z;
  r1.z = sqrt(r1.z);
  r2.xyz = v4.xyz * r1.yyy;
  r1.xyw = v3.xyz * r1.xxx + r2.xyz;
  r1.xyz = v5.xyz * r1.zzz + r1.xyw;
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.x = dot(v2.xyz, v2.xyz);
  r2.x = rsqrt(r2.x);
  r2.yzw = v2.xyz * r2.xxx;
  r3.x = v3.w;
  r3.y = v4.w;
  r3.z = v5.w;
  r4.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r3.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r3.w = dot(r4.xyz, r5.xyz);
  r4.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + r3.xyz;
  r4.x = dot(r4.xyz, r4.xyz);
  r4.x = sqrt(r4.x);
  r4.x = r4.x + -r3.w;
  r3.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r4.x + r3.w;
  r3.w = saturate(r3.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r4.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r4.x != 0) {
    r4.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v4.www;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.www + r5.xyz;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.www + r5.xyz;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r5.xyz;
    r4.yzw = r4.yyy ? r5.xyz : r3.xyz;
    r4.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.yzw;
    r5.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.yzw;
    r4.y = r5.y * 0.25 + 0.75;
    r4.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r5.x = max(r4.y, r4.z);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
  } else {
    r5.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v7.xy).xyzw;
  }
  r4.y = saturate(dot(r5.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r4.zw = v7.zw / v0.ww;
  r5.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.zw).xyzw;
  r3.w = saturate(r5.x + r3.w);
  r3.w = min(r3.w, r4.y);
  r5.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.xy).xyzw;
  r4.y = 1 + -(float4(0.0,_OcclusionStrength,0.0,0.0)).y;
  r4.y = r5.y * (float4(0.0,_OcclusionStrength,0.0,0.0)).y + r4.y;
  r4.z = 1 + -(float4(_BumpScale,0.0,0.0,_Glossiness)).w;
  r4.w = dot(r2.yzw, r1.xyz);
  r4.w = r4.w + r4.w;
  r5.xyz = r1.xyz * -r4.www + r2.yzw;
  r6.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r3.www;
  if (r4.x != 0) {
    r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v4.www;
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v3.www + r7.xyz;
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.www + r7.xyz;
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r7.xyz;
    r7.xyz = r3.www ? r7.xyz : r3.xyz;
    r7.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r7.xyz;
    r7.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r7.xyz;
    r3.w = 0.25 * r7.y;
    r4.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r4.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r3.w = max(r4.x, r3.w);
    r7.x = min(r3.w, r4.w);
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r7.xzw).xyzw;
    r9.xyz = float3(0.25,0,0) + r7.xzw;
    r9.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r9.xyz).xyzw;
    r7.xyz = float3(0.5,0,0) + r7.xzw;
    r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r7.xyz).xyzw;
    r1.w = 1;
    r8.x = dot(r8.xyzw, r1.xyzw);
    r8.y = dot(r9.xyzw, r1.xyzw);
    r8.z = dot(r7.xyzw, r1.xyzw);
  } else {
    r1.w = 1;
    r8.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r1.xyzw);
    r8.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r1.xyzw);
    r8.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r1.xyzw);
  }
  r7.xyz = v6.xyz + r8.xyz;
  r7.xyz = max(float3(0,0,0), r7.xyz);
  r7.xyz = log2(r7.xyz);
  r7.xyz = float3(0.416666657,0.416666657,0.416666657) * r7.xyz;
  r7.xyz = exp2(r7.xyz);
  r7.xyz = r7.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r7.xyz = max(float3(0,0,0), r7.xyz);
  r1.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r1.w != 0) {
    r1.w = dot(r5.xyz, r5.xyz);
    r1.w = rsqrt(r1.w);
    r8.xyz = r5.xyz * r1.www;
    r9.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r3.xyz;
    r9.xyz = r9.xyz / r8.xyz;
    r10.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r3.xyz;
    r10.xyz = r10.xyz / r8.xyz;
    r11.xyz = cmp(float3(0,0,0) < r8.xyz);
    r9.xyz = r11.xyz ? r9.xyz : r10.xyz;
    r1.w = min(r9.x, r9.y);
    r1.w = min(r1.w, r9.z);
    r9.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r3.xyz;
    r8.xyz = r8.xyz * r1.www + r9.xyz;
  } else {
    r8.xyz = r5.xyz;
  }
  r1.w = -r4.z * 0.699999988 + 1.70000005;
  r1.w = r4.z * r1.w;
  r1.w = 6 * r1.w;
  r8.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r8.xyz, r1.w).xyzw;
  r3.w = -1 + r8.w;
  r3.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r3.w + 1;
  r3.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r3.w;
  r9.xyz = r3.www * r8.xyz;
  r4.x = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r4.x != 0) {
    r4.x = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r4.x != 0) {
      r4.x = dot(r5.xyz, r5.xyz);
      r4.x = rsqrt(r4.x);
      r10.xyz = r5.xyz * r4.xxx;
      r11.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r3.xyz;
      r11.xyz = r11.xyz / r10.xyz;
      r12.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r3.xyz;
      r12.xyz = r12.xyz / r10.xyz;
      r13.xyz = cmp(float3(0,0,0) < r10.xyz);
      r11.xyz = r13.xyz ? r11.xyz : r12.xyz;
      r4.x = min(r11.x, r11.y);
      r4.x = min(r4.x, r11.z);
      r3.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r3.xyz;
      r5.xyz = r10.xyz * r4.xxx + r3.xyz;
    }
    r5.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r5.xyz, r1.w).xyzw;
    r1.w = -1 + r5.w;
    r1.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r1.w + 1;
    r1.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r1.w;
    r3.xyz = r1.www * r5.xyz;
    r5.xyz = r3.www * r8.xyz + -r3.xyz;
    r9.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r3.xyz;
  }
  r3.xyz = r9.xyz * r4.yyy;
  r5.xyz = -v2.xyz * r2.xxx + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = dot(r5.xyz, r5.xyz);
  r1.w = max(0.00100000005, r1.w);
  r1.w = rsqrt(r1.w);
  r5.xyz = r5.xyz * r1.www;
  r1.w = dot(r1.xyz, -r2.yzw);
  r2.x = saturate(dot(r1.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r1.x = saturate(dot(r1.xyz, r5.xyz));
  r1.y = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r5.xyz));
  r1.z = r1.y * r1.y;
  r1.z = dot(r1.zz, r4.zz);
  r1.z = -0.5 + r1.z;
  r2.y = 1 + -r2.x;
  r2.z = r2.y * r2.y;
  r2.z = r2.z * r2.z;
  r2.y = r2.z * r2.y;
  r2.y = r1.z * r2.y + 1;
  r2.z = 1 + -abs(r1.w);
  r2.w = r2.z * r2.z;
  r2.w = r2.w * r2.w;
  r2.z = r2.w * r2.z;
  r1.z = r1.z * r2.z + 1;
  r1.z = r2.y * r1.z;
  r2.y = r4.z * r4.z;
  r2.y = max(0.00200000009, r2.y);
  r2.w = 1 + -r2.y;
  r3.w = abs(r1.w) * r2.w + r2.y;
  r2.w = r2.x * r2.w + r2.y;
  r1.w = r2.w * abs(r1.w);
  r1.w = r2.x * r3.w + r1.w;
  r1.w = 9.99999975e-006 + r1.w;
  r1.w = 0.5 / r1.w;
  r2.w = r2.y * r2.y;
  r3.w = r1.x * r2.w + -r1.x;
  r1.x = r3.w * r1.x + 1;
  r2.w = 0.318309873 * r2.w;
  r1.x = r1.x * r1.x + 1.00000001e-007;
  r1.x = r2.w / r1.x;
  r1.x = r1.w * r1.x;
  r1.x = 3.14159274 * r1.x;
  r1.x = max(9.99999975e-005, r1.x);
  r1.x = sqrt(r1.x);
  r1.xz = r1.xz * r2.xx;
  r1.w = 0.280000001 * r2.y;
  r1.w = -r1.w * r4.z + 1;
  r2.x = dot((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz, (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz);
  r2.x = cmp(r2.x != 0.000000);
  r2.x = r2.x ? 1.000000 : 0;
  r1.x = r2.x * r1.x;
  r0.w = 1 + -r0.w;
  r0.w = saturate((float4(_BumpScale,0.0,0.0,_Glossiness)).w + r0.w);
  r2.xyw = r6.xyz * r1.zzz;
  r2.xyw = r7.xyz * r4.yyy + r2.xyw;
  r4.xyz = r1.xxx * r6.xyz;
  r1.x = 1 + -r1.y;
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r5.xyz = float3(1,1,1) + -(float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r1.xyz = r5.xyz * r1.xxx + (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r1.xyz = r4.xyz * r1.xyz;
  r0.xyz = r0.xyz * r2.xyw + r1.xyz;
  r1.xyz = r1.www * r3.xyz;
  r2.xyw = -(float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz + r0.www;
  r2.xyz = r2.zzz * r2.xyw + (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r0.xyz = r1.xyz * r2.xyz + r0.xyz;
  r0.w = v2.w / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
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