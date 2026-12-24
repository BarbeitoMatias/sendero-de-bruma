#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__SpecColor
#define RECOVERED_UNIFORM__SpecColor
float4 _SpecColor;
#endif
#ifndef RECOVERED_UNIFORM__Shininess
#define RECOVERED_UNIFORM__Shininess
float _Shininess;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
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
  float2 v6 : TEXCOORD5,
  float w6 : TEXCOORD7,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v5.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
  r1.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r1.xyz;
  r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
  r2.x = r2.x * r2.w;
  r2.xy = r2.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r2.xy, r2.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r2.z = sqrt(r2.w);
  r3.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v5.yy;
  r3.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v5.xx + r3.xy;
  r3.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v5.zz + r3.xy;
  r3.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r3.xy;
  r2.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.w != 0) {
    r2.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v5.yyy;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v5.xxx + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.zzz + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r2.www ? r4.xyz : v5.xyz;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r2.w = r4.y * 0.25 + 0.75;
    r3.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r4.x = max(r3.z, r2.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
  } else {
    r4.xyzw = float4(1,1,1,1);
  }
  r2.w = saturate(dot(r4.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xy).xyzw;
  r2.w = r3.w * r2.w;
  r3.x = dot(v2.xyz, r2.xyz);
  r3.y = dot(v3.xyz, r2.xyz);
  r3.z = dot(v4.xyz, r2.xyz);
  r2.x = dot(r3.xyz, r3.xyz);
  r2.x = rsqrt(r2.x);
  r2.xyz = r3.xyz * r2.xxx;
  r3.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.www;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r0.x = dot(r2.xyz, r0.xyz);
  r0.xw = max(float2(0,0), r0.xw);
  r0.y = 128 * (float4(_Shininess,0.0,0.0,0.0)).x;
  r0.x = log2(r0.x);
  r0.x = r0.y * r0.x;
  r0.x = exp2(r0.x);
  r0.x = r0.x * r1.w;
  r1.xyz = r3.xyz * r1.xyz;
  r2.xyz = (float4(_SpecColor.x,_SpecColor.y,_SpecColor.z,_SpecColor.w)).xyz * r3.xyz;
  r0.xyz = r2.xyz * r0.xxx;
  r0.xyz = r1.xyz * r0.www + r0.xyz;
  r0.w = saturate(w6.x);
  o0.xyz = r0.www * r0.xyz;
  o0.w = 1;
  return;
}