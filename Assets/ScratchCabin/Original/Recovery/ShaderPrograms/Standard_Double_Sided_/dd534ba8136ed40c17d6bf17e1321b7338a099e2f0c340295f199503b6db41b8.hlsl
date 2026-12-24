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
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12;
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
  r1.w = dot(v2.xyz, v2.xyz);
  r1.w = rsqrt(r1.w);
  r2.xyz = v2.xyz * r1.www;
  r3.xy = v7.xy / v7.ww;
  r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
  r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.xy).xyzw;
  r2.w = 1 + -(float4(0.0,_OcclusionStrength,0.0,0.0)).y;
  r2.w = r4.y * (float4(0.0,_OcclusionStrength,0.0,0.0)).y + r2.w;
  r3.y = 1 + -(float4(_BumpScale,0.0,0.0,_Glossiness)).w;
  r3.z = dot(r2.xyz, r1.xyz);
  r3.z = r3.z + r3.z;
  r4.xyz = r1.xyz * -r3.zzz + r2.xyz;
  r5.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  r3.z = saturate(dot(r5.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r5.x = v3.w;
  r5.y = v4.w;
  r5.z = v5.w;
  r6.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r5.xyz;
  r7.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r7.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r7.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r3.w = dot(r6.xyz, r7.xyz);
  r6.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + r5.xyz;
  r4.w = dot(r6.xyz, r6.xyz);
  r4.w = sqrt(r4.w);
  r4.w = r4.w + -r3.w;
  r3.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r4.w + r3.w;
  r3.w = saturate(r3.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.x = saturate(r3.x + r3.w);
  r3.x = min(r3.x, r3.z);
  r3.xzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r3.xxx;
  r6.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r4.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r4.w != 0) {
    r4.w = dot(r4.xyz, r4.xyz);
    r4.w = rsqrt(r4.w);
    r7.xyz = r4.xyz * r4.www;
    r8.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r5.xyz;
    r8.xyz = r8.xyz / r7.xyz;
    r9.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r5.xyz;
    r9.xyz = r9.xyz / r7.xyz;
    r10.xyz = cmp(float3(0,0,0) < r7.xyz);
    r8.xyz = r10.xyz ? r8.xyz : r9.xyz;
    r4.w = min(r8.x, r8.y);
    r4.w = min(r4.w, r8.z);
    r8.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r5.xyz;
    r7.xyz = r7.xyz * r4.www + r8.xyz;
  } else {
    r7.xyz = r4.xyz;
  }
  r4.w = -r3.y * 0.699999988 + 1.70000005;
  r4.w = r4.w * r3.y;
  r4.w = 6 * r4.w;
  r7.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r7.xyz, r4.w).xyzw;
  r5.w = -1 + r7.w;
  r5.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r5.w + 1;
  r5.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r5.w;
  r8.xyz = r5.www * r7.xyz;
  r6.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r6.w != 0) {
    r6.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r6.w != 0) {
      r6.w = dot(r4.xyz, r4.xyz);
      r6.w = rsqrt(r6.w);
      r9.xyz = r6.www * r4.xyz;
      r10.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r5.xyz;
      r10.xyz = r10.xyz / r9.xyz;
      r11.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r5.xyz;
      r11.xyz = r11.xyz / r9.xyz;
      r12.xyz = cmp(float3(0,0,0) < r9.xyz);
      r10.xyz = r12.xyz ? r10.xyz : r11.xyz;
      r6.w = min(r10.x, r10.y);
      r6.w = min(r6.w, r10.z);
      r5.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r5.xyz;
      r4.xyz = r9.xyz * r6.www + r5.xyz;
    }
    r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r4.w).xyzw;
    r4.w = -1 + r4.w;
    r4.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r4.w + 1;
    r4.w = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r4.w;
    r4.xyz = r4.www * r4.xyz;
    r5.xyz = r5.www * r7.xyz + -r4.xyz;
    r8.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r5.xyz + r4.xyz;
  }
  r4.xyz = r8.xyz * r2.www;
  r5.xyz = -v2.xyz * r1.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = dot(r5.xyz, r5.xyz);
  r1.w = max(0.00100000005, r1.w);
  r1.w = rsqrt(r1.w);
  r5.xyz = r5.xyz * r1.www;
  r1.w = dot(r1.xyz, -r2.xyz);
  r2.x = saturate(dot(r1.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r1.x = saturate(dot(r1.xyz, r5.xyz));
  r1.y = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r5.xyz));
  r1.z = r1.y * r1.y;
  r1.z = dot(r1.zz, r3.yy);
  r1.z = -0.5 + r1.z;
  r2.y = 1 + -r2.x;
  r2.z = r2.y * r2.y;
  r2.z = r2.z * r2.z;
  r2.y = r2.z * r2.y;
  r2.y = r1.z * r2.y + 1;
  r2.z = 1 + -abs(r1.w);
  r4.w = r2.z * r2.z;
  r4.w = r4.w * r4.w;
  r2.z = r4.w * r2.z;
  r1.z = r1.z * r2.z + 1;
  r1.z = r2.y * r1.z;
  r2.y = r3.y * r3.y;
  r2.y = max(0.00200000009, r2.y);
  r4.w = 1 + -r2.y;
  r5.x = abs(r1.w) * r4.w + r2.y;
  r4.w = r2.x * r4.w + r2.y;
  r1.w = r4.w * abs(r1.w);
  r1.w = r2.x * r5.x + r1.w;
  r1.w = 9.99999975e-006 + r1.w;
  r1.w = 0.5 / r1.w;
  r4.w = r2.y * r2.y;
  r5.x = r1.x * r4.w + -r1.x;
  r1.x = r5.x * r1.x + 1;
  r4.w = 0.318309873 * r4.w;
  r1.x = r1.x * r1.x + 1.00000001e-007;
  r1.x = r4.w / r1.x;
  r1.x = r1.w * r1.x;
  r1.x = 3.14159274 * r1.x;
  r1.x = max(9.99999975e-005, r1.x);
  r1.x = sqrt(r1.x);
  r1.xz = r1.xz * r2.xx;
  r1.w = 0.280000001 * r2.y;
  r1.w = -r1.w * r3.y + 1;
  r2.x = dot((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz, (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz);
  r2.x = cmp(r2.x != 0.000000);
  r2.x = r2.x ? 1.000000 : 0;
  r1.x = r2.x * r1.x;
  r0.w = 1 + -r0.w;
  r0.w = saturate((float4(_BumpScale,0.0,0.0,_Glossiness)).w + r0.w);
  r5.xyz = r3.xzw * r1.zzz;
  r2.xyw = r6.xyz * r2.www + r5.xyz;
  r3.xyz = r1.xxx * r3.xzw;
  r1.x = 1 + -r1.y;
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r5.xyz = float3(1,1,1) + -(float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r1.xyz = r5.xyz * r1.xxx + (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r1.xyz = r3.xyz * r1.xyz;
  r0.xyz = r0.xyz * r2.xyw + r1.xyz;
  r1.xyz = r1.www * r4.xyz;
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