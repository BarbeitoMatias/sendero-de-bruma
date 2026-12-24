#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Normal_ST
#define RECOVERED_UNIFORM__Normal_ST
float4 _Normal_ST;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
#endif
#ifndef RECOVERED_UNIFORM__MainTex_ST
#define RECOVERED_UNIFORM__MainTex_ST
float4 _MainTex_ST;
#endif
#ifndef RECOVERED_UNIFORM__Metallic_ST
#define RECOVERED_UNIFORM__Metallic_ST
float4 _Metallic_ST;
#endif
#ifndef RECOVERED_UNIFORM__Smoothness
#define RECOVERED_UNIFORM__Smoothness
float _Smoothness;
#endif
#ifndef RECOVERED_UNIFORM__Occlusion_ST
#define RECOVERED_UNIFORM__Occlusion_ST
float4 _Occlusion_ST;
#endif
#ifndef RECOVERED_UNIFORM__Translucency
#define RECOVERED_UNIFORM__Translucency
float _Translucency;
#endif
#ifndef RECOVERED_UNIFORM__TransNormalDistortion
#define RECOVERED_UNIFORM__TransNormalDistortion
float _TransNormalDistortion;
#endif
#ifndef RECOVERED_UNIFORM__TransScattering
#define RECOVERED_UNIFORM__TransScattering
float _TransScattering;
#endif
#ifndef RECOVERED_UNIFORM__TransDirect
#define RECOVERED_UNIFORM__TransDirect
float _TransDirect;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__TransAmbient
#define RECOVERED_UNIFORM__TransAmbient
float _TransAmbient;
#endif
#ifndef RECOVERED_UNIFORM__TransShadow
#define RECOVERED_UNIFORM__TransShadow
float _TransShadow;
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
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw2
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw2
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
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
#ifndef RECOVERED_DECL__Normal
#define RECOVERED_DECL__Normal
Texture2D<float4> _Normal;
#endif
#ifndef RECOVERED_DECL_sampler_Normal
#define RECOVERED_DECL_sampler_Normal
SamplerState sampler_Normal;
#endif
#ifndef RECOVERED_DECL__MainTex
#define RECOVERED_DECL__MainTex
Texture2D<float4> _MainTex;
#endif
#ifndef RECOVERED_DECL_sampler_MainTex
#define RECOVERED_DECL_sampler_MainTex
SamplerState sampler_MainTex;
#endif
#ifndef RECOVERED_DECL__Metallic
#define RECOVERED_DECL__Metallic
Texture2D<float4> _Metallic;
#endif
#ifndef RECOVERED_DECL_sampler_Metallic
#define RECOVERED_DECL_sampler_Metallic
SamplerState sampler_Metallic;
#endif
#ifndef RECOVERED_DECL__Occlusion
#define RECOVERED_DECL__Occlusion
Texture2D<float4> _Occlusion;
#endif
#ifndef RECOVERED_DECL_sampler_Occlusion
#define RECOVERED_DECL_sampler_Occlusion
SamplerState sampler_Occlusion;
#endif
#ifndef RECOVERED_DECL_unity_DitherMask
#define RECOVERED_DECL_unity_DitherMask
Texture2D<float4> unity_DitherMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_DitherMask
#define RECOVERED_DECL_samplerunity_DitherMask
SamplerState samplerunity_DitherMask;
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
float4 RecoveredPSCB10(uint index) { uint instanceIndex=index/7; uint fieldIndex=index%7; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
default: return 0; } }

float4 RecoveredPSCB9(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
case 0: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][0]);
case 1: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][1]);
case 2: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][2]);
case 3: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][3]);
case 4: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][0]);
case 5: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][1]);
case 6: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][2]);
case 7: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][3]);
case 8: return float4(unity_Builtins0Array[instanceIndex].unity_LODFadeArray.x,unity_Builtins0Array[instanceIndex].unity_LODFadeArray.y,0.0,0.0);
default: return 0; } }






































// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD5,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD4,
  float4 v7 : TEXCOORD6,
  float4 v8 : TEXCOORD7,
  nointerpolation uint v9 : SV_InstanceID0,
  nointerpolation uint w9 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v9.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r1.x = v2.w;
  r1.y = v3.w;
  r1.z = v4.w;
  r0.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r1.xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = rsqrt(r1.w);
  r2.xyz = r1.www * r0.yzw;
  r3.xy = v1.xy * (float4(_Normal_ST.x,_Normal_ST.y,_Normal_ST.z,_Normal_ST.w)).xy + (float4(_Normal_ST.x,_Normal_ST.y,_Normal_ST.z,_Normal_ST.w)).zw;
  r3.xyzw = _Normal.Sample(sampler_Normal, r3.xy).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r3.xy, r3.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r3.z = sqrt(r2.w);
  r3.w = -r3.z;
  r3.xyz = w9 ? r3.xyz : r3.xyw;
  r4.xy = v1.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
  r5.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r4.xyz;
  r6.xy = v1.xy * (float4(_Metallic_ST.x,_Metallic_ST.y,_Metallic_ST.z,_Metallic_ST.w)).xy + (float4(_Metallic_ST.x,_Metallic_ST.y,_Metallic_ST.z,_Metallic_ST.w)).zw;
  r6.xyzw = _Metallic.Sample(sampler_Metallic, r6.xy).xyzw;
  r6.yz = v1.xy * (float4(_Occlusion_ST.x,_Occlusion_ST.y,_Occlusion_ST.z,_Occlusion_ST.w)).xy + (float4(_Occlusion_ST.x,_Occlusion_ST.y,_Occlusion_ST.z,_Occlusion_ST.w)).zw;
  r7.xyzw = _Occlusion.Sample(sampler_Occlusion, r6.yz).xyzw;
  r2.w = w9 ? r7.x : 1;
  r7.xyz = r7.xxx * r5.xyz;
  r7.xyz = v5.xxx * r7.xyz;
  r3.w = -(float4(_TransAmbient,_TransShadow,_Cutoff,0.0)).z + r4.w;
  r3.w = cmp(r3.w < 0);
  if (r3.w != 0) discard;
  r6.yz = float2(0.25,0.25) * v0.xy;
  r8.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r6.yz).xyzw;
  r3.w = (int)r0.x * 9;
  r4.w = cmp(0 < RecoveredPSCB9(r3.w+8).x);
  r4.w = r4.w ? 1 : -1;
  r3.w = -r8.w * r4.w + RecoveredPSCB9(r3.w+8).x;
  r3.w = cmp(r3.w < 0);
  if (r3.w != 0) discard;
  r8.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r8.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r8.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r3.w = dot(r0.yzw, r8.xyz);
  r8.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + r1.xyz;
  r4.w = dot(r8.xyz, r8.xyz);
  r4.w = sqrt(r4.w);
  r4.w = r4.w + -r3.w;
  r3.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r4.w + r3.w;
  r3.w = saturate(r3.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r4.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r4.w != 0) {
    r5.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r8.xyz;
    r8.xyz = r5.www ? r8.xyz : r1.xyz;
    r8.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r8.xyz;
    r8.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r8.xyz;
    r5.w = r8.y * 0.25 + 0.75;
    r6.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r8.x = max(r6.y, r5.w);
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xzw).xyzw;
  } else {
    r8.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v7.xy).xyzw;
  }
  r5.w = saturate(dot(r8.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r6.yz = v7.zw / v0.ww;
  r8.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r6.yz).xyzw;
  r3.w = saturate(r8.x + r3.w);
  r3.w = min(r3.w, r5.w);
  r8.x = dot(v2.xyz, r3.xyz);
  r8.y = dot(v3.xyz, r3.xyz);
  r8.z = dot(v4.xyz, r3.xyz);
  r3.x = dot(r8.xyz, r8.xyz);
  r3.x = rsqrt(r3.x);
  r8.xyz = r8.xyz * r3.xxx;
  r3.x = -r6.w * (float4(_Smoothness,0.0,0.0,0.0)).x + 1;
  r3.y = dot(-r2.xyz, r8.xyz);
  r3.y = r3.y + r3.y;
  r9.xyz = r8.xyz * -r3.yyy + -r2.xyz;
  r10.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r3.www;
  if (r4.w != 0) {
    r3.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r11.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r11.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r11.xyz;
    r11.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r11.xyz;
    r11.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r11.xyz;
    r11.xyz = r3.yyy ? r11.xyz : r1.xyz;
    r11.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r11.xyz;
    r11.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r11.xyz;
    r3.y = 0.25 * r11.y;
    r3.z = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r4.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r3.y = max(r3.y, r3.z);
    r11.x = min(r3.y, r4.w);
    r12.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r11.xzw).xyzw;
    r13.xyz = float3(0.25,0,0) + r11.xzw;
    r13.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r13.xyz).xyzw;
    r11.xyz = float3(0.5,0,0) + r11.xzw;
    r11.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r11.xyz).xyzw;
    r8.w = 1;
    r12.x = dot(r12.xyzw, r8.xyzw);
    r12.y = dot(r13.xyzw, r8.xyzw);
    r12.z = dot(r11.xyzw, r8.xyzw);
  } else {
    r0.x = (int)r0.x * 7;
    r8.w = 1;
    r12.x = dot(RecoveredPSCB10(r0.x+0).xyzw, r8.xyzw);
    r12.y = dot(RecoveredPSCB10(r0.x+1).xyzw, r8.xyzw);
    r12.z = dot(RecoveredPSCB10(r0.x+2).xyzw, r8.xyzw);
  }
  r11.xyz = v6.xyz + r12.xyz;
  r11.xyz = max(float3(0,0,0), r11.xyz);
  r11.xyz = log2(r11.xyz);
  r11.xyz = float3(0.416666657,0.416666657,0.416666657) * r11.xyz;
  r11.xyz = exp2(r11.xyz);
  r11.xyz = r11.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r11.xyz = max(float3(0,0,0), r11.xyz);
  r11.xyz = r11.xyz * r2.www;
  r0.x = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r0.x != 0) {
    r0.x = dot(r9.xyz, r9.xyz);
    r0.x = rsqrt(r0.x);
    r12.xyz = r9.xyz * r0.xxx;
    r13.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r1.xyz;
    r13.xyz = r13.xyz / r12.xyz;
    r14.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r1.xyz;
    r14.xyz = r14.xyz / r12.xyz;
    r15.xyz = cmp(float3(0,0,0) < r12.xyz);
    r13.xyz = r15.xyz ? r13.xyz : r14.xyz;
    r0.x = min(r13.x, r13.y);
    r0.x = min(r0.x, r13.z);
    r13.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r1.xyz;
    r12.xyz = r12.xyz * r0.xxx + r13.xyz;
  } else {
    r12.xyz = r9.xyz;
  }
  r0.x = -r3.x * 0.699999988 + 1.70000005;
  r0.x = r3.x * r0.x;
  r0.x = 6 * r0.x;
  r12.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r12.xyz, r0.x).xyzw;
  r3.y = -1 + r12.w;
  r3.y = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r3.y + 1;
  r3.y = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r3.y;
  r13.xyz = r3.yyy * r12.xyz;
  r3.z = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r3.z != 0) {
    r3.z = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r3.z != 0) {
      r3.z = dot(r9.xyz, r9.xyz);
      r3.z = rsqrt(r3.z);
      r14.xyz = r9.xyz * r3.zzz;
      r15.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r1.xyz;
      r15.xyz = r15.xyz / r14.xyz;
      r16.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r1.xyz;
      r16.xyz = r16.xyz / r14.xyz;
      r17.xyz = cmp(float3(0,0,0) < r14.xyz);
      r15.xyz = r17.xyz ? r15.xyz : r16.xyz;
      r3.z = min(r15.x, r15.y);
      r3.z = min(r3.z, r15.z);
      r1.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r1.xyz;
      r9.xyz = r14.xyz * r3.zzz + r1.xyz;
    }
    r9.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r9.xyz, r0.x).xyzw;
    r0.x = -1 + r9.w;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r0.x + 1;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r0.x;
    r1.xyz = r0.xxx * r9.xyz;
    r9.xyz = r3.yyy * r12.xyz + -r1.xyz;
    r13.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r9.xyz + r1.xyz;
  }
  r1.xyz = r13.xyz * r2.www;
  r3.yzw = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r3.www + -(float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz;
  r3.yzw = (float4(_TransAmbient,_TransShadow,_Cutoff,0.0)).yyy * r3.yzw + (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz;
  r9.xyz = r8.xyz * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).yyy + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.x = saturate(dot(r2.xyz, -r9.xyz));
  r0.x = log2(r0.x);
  r0.x = (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).z * r0.x;
  r0.x = exp2(r0.x);
  r9.xyz = (float4(_TransAmbient,_TransShadow,_Cutoff,0.0)).xxx * r11.xyz;
  r9.xyz = r0.xxx * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).www + r9.xyz;
  r3.yzw = r9.xyz * r3.yzw;
  r3.yzw = r3.yzw * r7.xyz;
  r3.yzw = r5.xyz * r3.yzw;
  r4.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r4.xyz + float3(-0.220916301,-0.220916301,-0.220916301);
  r4.xyz = r6.xxx * r4.xyz + float3(0.220916301,0.220916301,0.220916301);
  r0.x = -r6.x * 0.779083729 + 0.779083729;
  r5.xyz = r5.xyz * r0.xxx;
  r0.yzw = r0.yzw * r1.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = max(0.00100000005, r1.w);
  r1.w = rsqrt(r1.w);
  r0.yzw = r1.www * r0.yzw;
  r1.w = dot(r8.xyz, r2.xyz);
  r2.x = saturate(dot(r8.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r2.y = saturate(dot(r8.xyz, r0.yzw));
  r0.y = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.yzw));
  r0.z = r0.y * r0.y;
  r0.z = dot(r0.zz, r3.xx);
  r0.z = -0.5 + r0.z;
  r0.w = 1 + -r2.x;
  r2.z = r0.w * r0.w;
  r2.z = r2.z * r2.z;
  r0.w = r2.z * r0.w;
  r0.w = r0.z * r0.w + 1;
  r2.z = 1 + -abs(r1.w);
  r2.w = r2.z * r2.z;
  r2.w = r2.w * r2.w;
  r2.z = r2.w * r2.z;
  r0.z = r0.z * r2.z + 1;
  r0.z = r0.w * r0.z;
  r0.z = r0.z * r2.x;
  r0.w = r3.x * r3.x;
  r0.w = max(0.00200000009, r0.w);
  r2.w = 1 + -r0.w;
  r4.w = abs(r1.w) * r2.w + r0.w;
  r2.w = r2.x * r2.w + r0.w;
  r1.w = r2.w * abs(r1.w);
  r1.w = r2.x * r4.w + r1.w;
  r1.w = 9.99999975e-006 + r1.w;
  r1.w = 0.5 / r1.w;
  r2.w = r0.w * r0.w;
  r4.w = r2.y * r2.w + -r2.y;
  r2.y = r4.w * r2.y + 1;
  r2.w = 0.318309873 * r2.w;
  r2.y = r2.y * r2.y + 1.00000001e-007;
  r2.y = r2.w / r2.y;
  r1.w = r2.y * r1.w;
  r1.w = 3.14159274 * r1.w;
  r1.w = max(9.99999975e-005, r1.w);
  r1.w = sqrt(r1.w);
  r1.w = r1.w * r2.x;
  r0.w = 0.280000001 * r0.w;
  r0.w = -r0.w * r3.x + 1;
  r2.x = dot(r4.xyz, r4.xyz);
  r2.x = cmp(r2.x != 0.000000);
  r2.x = r2.x ? 1.000000 : 0;
  r1.w = r2.x * r1.w;
  r0.x = r6.w * (float4(_Smoothness,0.0,0.0,0.0)).x + -r0.x;
  r0.x = saturate(1 + r0.x);
  r2.xyw = r10.xyz * r0.zzz + r11.xyz;
  r6.xyz = r1.www * r10.xyz;
  r0.y = 1 + -r0.y;
  r0.z = r0.y * r0.y;
  r0.z = r0.z * r0.z;
  r0.y = r0.z * r0.y;
  r7.xyz = float3(1,1,1) + -r4.xyz;
  r7.xyz = r7.xyz * r0.yyy + r4.xyz;
  r6.xyz = r7.xyz * r6.xyz;
  r2.xyw = r5.xyz * r2.xyw + r6.xyz;
  r0.yzw = r0.www * r1.xyz;
  r1.xyz = r0.xxx + -r4.xyz;
  r1.xyz = r2.zzz * r1.xyz + r4.xyz;
  r0.xyz = r0.yzw * r1.xyz + r2.xyw;
  r0.xyz = r3.yzw * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).xxx + r0.xyz;
  o0.w = 1;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).y * r0.w;
  r0.w = exp2(-r0.w);
  r0.w = min(1, r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}