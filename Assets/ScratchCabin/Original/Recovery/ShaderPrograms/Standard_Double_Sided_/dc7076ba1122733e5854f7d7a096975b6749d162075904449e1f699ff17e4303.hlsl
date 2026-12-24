#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__SpecColor
#define RECOVERED_UNIFORM__SpecColor
float4 _SpecColor;
#endif
#ifndef RECOVERED_UNIFORM__Glossiness
#define RECOVERED_UNIFORM__Glossiness
float _Glossiness;
#endif
#ifndef RECOVERED_UNIFORM__BumpScale
#define RECOVERED_UNIFORM__BumpScale
float _BumpScale;
#endif
#ifndef RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
#define RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
float4 _ShadowMapTexture_TexelSize;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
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
#ifndef RECOVERED_UNIFORM_unity_WorldToShadow
#define RECOVERED_UNIFORM_unity_WorldToShadow
float4x4 unity_WorldToShadow[4];
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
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
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD6,
  float4 v8 : TEXCOORD7,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9;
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
  r0.w = dot(r1.xy, r1.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r1.yzw = v4.xyz * r1.yyy;
  r1.xyz = v3.xyz * r1.xxx + r1.yzw;
  r1.xyz = v5.xyz * r0.www + r1.xyz;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r1.xyz * r0.www;
  r0.w = dot(v2.xyz, v2.xyz);
  r0.w = rsqrt(r0.w);
  r2.xyz = v2.xyz * r0.www;
  r3.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v6.yyyy;
  r3.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v6.xxxx + r3.xyzw;
  r3.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v6.zzzz + r3.xyzw;
  r3.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r3.xyzw;
  r4.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v6.xyz;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r0.w = dot(r4.xyz, r5.xyz);
  r4.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v6.xyz;
  r1.w = dot(r4.xyz, r4.xyz);
  r1.w = sqrt(r1.w);
  r1.w = r1.w + -r0.w;
  r0.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r1.w + r0.w;
  r0.w = saturate(r0.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.w != 0) {
    r1.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v6.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v6.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v6.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r1.www ? r4.xyz : v6.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r1.w = r4.y * 0.25 + 0.75;
    r2.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r2.w, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v8.xy).xyzw;
  }
  r1.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.w = cmp(r0.w < 0.99000001);
  if (r2.w != 0) {
    r4.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v6.yyyy;
    r4.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v6.xxxx + r4.xyzw;
    r4.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v6.zzzz + r4.xyzw;
    r4.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r4.xyzw;
    r4.xyz = r4.xyz / r4.www;
    r5.xy = r4.xy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r5.xy = floor(r5.xy);
    r4.xy = r4.xy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r5.xy;
    r6.xyzw = float4(0.5,1,0.5,1) + r4.xxyy;
    r7.xw = r6.xz * r6.xz;
    r5.zw = r7.xw * float2(0.5,0.5) + -r4.xy;
    r6.xz = float2(1,1) + -r4.xy;
    r8.xy = min(float2(0,0), r4.xy);
    r6.xz = -r8.xy * r8.xy + r6.xz;
    r4.xy = max(float2(0,0), r4.xy);
    r4.xy = -r4.xy * r4.xy + r6.yw;
    r8.x = r5.z;
    r8.y = r6.x;
    r8.z = r4.x;
    r8.w = r7.x;
    r8.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r8.xyzw;
    r7.x = r5.w;
    r7.y = r6.z;
    r7.z = r4.y;
    r6.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r7.xyzw;
    r7.xyzw = r8.xzxz + r8.ywyw;
    r9.xyzw = r6.xxzz + r6.yyww;
    r4.xy = r8.yw / r7.zw;
    r4.xy = float2(-1.5,0.5) + r4.xy;
    r5.zw = r6.yw / r9.yw;
    r5.zw = float2(-1.5,0.5) + r5.zw;
    r6.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r4.xy;
    r6.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r5.zw;
    r7.xyzw = r9.xyzw * r7.xyzw;
    r8.xyzw = r5.xyxy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r6.xzyz;
    r2.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xy, r4.z).x;
    r4.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.zw, r4.z).x;
    r4.x = r7.y * r4.x;
    r2.w = r7.x * r2.w + r4.x;
    r5.xyzw = r5.xyxy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r6.xwyw;
    r4.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xy, r4.z).x;
    r2.w = r7.z * r4.x + r2.w;
    r4.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.zw, r4.z).x;
    r2.w = r7.w * r4.x + r2.w;
    r4.x = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.w = r2.w * r4.x + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.w = 1;
  }
  r1.w = -r2.w + r1.w;
  r0.w = r0.w * r1.w + r2.w;
  r1.w = cmp(0 < r3.z);
  r1.w = r1.w ? 1.000000 : 0;
  r4.xy = r3.xy / r3.ww;
  r4.xy = float2(0.5,0.5) + r4.xy;
  r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
  r1.w = r4.w * r1.w;
  r2.w = dot(r3.xyz, r3.xyz);
  r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
  r1.w = r3.x * r1.w;
  r0.w = r1.w * r0.w;
  r3.x = v3.w;
  r3.y = v4.w;
  r3.z = v5.w;
  r1.w = dot(r3.xyz, r3.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = r3.xyz * r1.www;
  r5.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r0.www;
  r0.w = 1 + -(float4(_BumpScale,0.0,0.0,_Glossiness)).w;
  r3.xyz = r3.xyz * r1.www + -r2.xyz;
  r1.w = dot(r3.xyz, r3.xyz);
  r1.w = max(0.00100000005, r1.w);
  r1.w = rsqrt(r1.w);
  r3.xyz = r3.xyz * r1.www;
  r1.w = dot(r1.xyz, -r2.xyz);
  r2.x = saturate(dot(r1.xyz, r4.xyz));
  r1.x = saturate(dot(r1.xyz, r3.xyz));
  r1.y = saturate(dot(r4.xyz, r3.xyz));
  r1.z = r1.y * r1.y;
  r1.z = dot(r1.zz, r0.ww);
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
  r1.z = r1.z * r2.x;
  r0.w = r0.w * r0.w;
  r0.w = max(0.00200000009, r0.w);
  r2.y = 1 + -r0.w;
  r2.z = abs(r1.w) * r2.y + r0.w;
  r2.y = r2.x * r2.y + r0.w;
  r1.w = r2.y * abs(r1.w);
  r1.w = r2.x * r2.z + r1.w;
  r1.w = 9.99999975e-006 + r1.w;
  r1.w = 0.5 / r1.w;
  r0.w = r0.w * r0.w;
  r2.y = r1.x * r0.w + -r1.x;
  r1.x = r2.y * r1.x + 1;
  r0.w = 0.318309873 * r0.w;
  r1.x = r1.x * r1.x + 1.00000001e-007;
  r0.w = r0.w / r1.x;
  r0.w = r1.w * r0.w;
  r0.w = 3.14159274 * r0.w;
  r0.w = max(9.99999975e-005, r0.w);
  r0.w = sqrt(r0.w);
  r0.w = r0.w * r2.x;
  r1.x = dot((float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz, (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz);
  r1.x = cmp(r1.x != 0.000000);
  r1.x = r1.x ? 1.000000 : 0;
  r0.w = r1.x * r0.w;
  r1.xzw = r5.xyz * r1.zzz;
  r2.xyz = r0.www * r5.xyz;
  r0.w = 1 + -r1.y;
  r1.y = r0.w * r0.w;
  r1.y = r1.y * r1.y;
  r0.w = r1.y * r0.w;
  r3.xyz = float3(1,1,1) + -(float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r3.xyz = r3.xyz * r0.www + (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz;
  r2.xyz = r3.xyz * r2.xyz;
  r0.xyz = r0.xyz * r1.xzw + r2.xyz;
  r0.w = v2.w / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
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