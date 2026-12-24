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
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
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
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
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
float4 RecoveredPSCB7(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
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
  nointerpolation uint v8 : SV_InstanceID0,
  nointerpolation uint w8 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r1.x = v2.w;
  r1.y = v3.w;
  r1.z = v4.w;
  r0.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r1.xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = rsqrt(r1.w);
  r0.yzw = r1.www * r0.yzw;
  r2.xy = v1.xy * (float4(_Normal_ST.x,_Normal_ST.y,_Normal_ST.z,_Normal_ST.w)).xy + (float4(_Normal_ST.x,_Normal_ST.y,_Normal_ST.z,_Normal_ST.w)).zw;
  r2.xyzw = _Normal.Sample(sampler_Normal, r2.xy).xyzw;
  r2.x = r2.x * r2.w;
  r2.xy = r2.xy * float2(2,2) + float2(-1,-1);
  r1.w = dot(r2.xy, r2.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r2.z = sqrt(r1.w);
  r2.w = -r2.z;
  r2.xyz = w8 ? r2.xyz : r2.xyw;
  r3.xy = v1.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
  r4.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r3.xyz;
  r5.xy = v1.xy * (float4(_Metallic_ST.x,_Metallic_ST.y,_Metallic_ST.z,_Metallic_ST.w)).xy + (float4(_Metallic_ST.x,_Metallic_ST.y,_Metallic_ST.z,_Metallic_ST.w)).zw;
  r5.xyzw = _Metallic.Sample(sampler_Metallic, r5.xy).xyzw;
  r5.yz = v1.xy * (float4(_Occlusion_ST.x,_Occlusion_ST.y,_Occlusion_ST.z,_Occlusion_ST.w)).xy + (float4(_Occlusion_ST.x,_Occlusion_ST.y,_Occlusion_ST.z,_Occlusion_ST.w)).zw;
  r6.xyzw = _Occlusion.Sample(sampler_Occlusion, r5.yz).xyzw;
  r1.w = w8 ? r6.x : 1;
  r6.xyz = r6.xxx * r4.xyz;
  r6.xyz = v5.xxx * r6.xyz;
  r2.w = -(float4(_TransAmbient,_TransShadow,_Cutoff,0.0)).z + r3.w;
  r2.w = cmp(r2.w < 0);
  if (r2.w != 0) discard;
  r5.yz = float2(0.25,0.25) * v0.xy;
  r7.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r5.yz).xyzw;
  r0.x = (int)r0.x * 9;
  r2.w = cmp(0 < RecoveredPSCB7(r0.x+8).x);
  r2.w = r2.w ? 1 : -1;
  r0.x = -r7.w * r2.w + RecoveredPSCB7(r0.x+8).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r7.x = dot(v2.xyz, r2.xyz);
  r7.y = dot(v3.xyz, r2.xyz);
  r7.z = dot(v4.xyz, r2.xyz);
  r0.x = dot(r7.xyz, r7.xyz);
  r0.x = rsqrt(r0.x);
  r2.xyz = r7.xyz * r0.xxx;
  r0.x = -r5.w * (float4(_Smoothness,0.0,0.0,0.0)).x + 1;
  r3.w = dot(-r0.yzw, r2.xyz);
  r3.w = r3.w + r3.w;
  r7.xyz = r2.xyz * -r3.www + -r0.yzw;
  r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r3.w != 0) {
    r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r8.xyz;
    r8.xyz = r3.www ? r8.xyz : r1.xyz;
    r8.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r8.xyz;
    r8.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r8.xyz;
    r3.w = 0.25 * r8.y;
    r4.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r5.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r3.w = max(r4.w, r3.w);
    r8.x = min(r3.w, r5.y);
    r9.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xzw).xyzw;
    r10.xyz = float3(0.25,0,0) + r8.xzw;
    r10.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r10.xyz).xyzw;
    r8.xyz = float3(0.5,0,0) + r8.xzw;
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
    r2.w = 1;
    r9.x = dot(r9.xyzw, r2.xyzw);
    r9.y = dot(r10.xyzw, r2.xyzw);
    r9.z = dot(r8.xyzw, r2.xyzw);
  } else {
    r2.w = 1;
    r9.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r2.xyzw);
    r9.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r2.xyzw);
    r9.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r2.xyzw);
  }
  r8.xyzw = r2.xyzz * r2.yzzx;
  r10.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r8.xyzw);
  r10.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r8.xyzw);
  r10.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r8.xyzw);
  r2.w = r2.y * r2.y;
  r2.w = r2.x * r2.x + -r2.w;
  r8.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r2.www + r10.xyz;
  r8.xyz = r9.xyz + r8.xyz;
  r8.xyz = max(float3(0,0,0), r8.xyz);
  r8.xyz = log2(r8.xyz);
  r8.xyz = float3(0.416666657,0.416666657,0.416666657) * r8.xyz;
  r8.xyz = exp2(r8.xyz);
  r8.xyz = r8.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r8.xyz = max(float3(0,0,0), r8.xyz);
  r9.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r8.xyz = r9.xyz + r8.xyz;
  r8.xyz = r8.xyz * r1.www;
  r2.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r2.w != 0) {
    r2.w = dot(r7.xyz, r7.xyz);
    r2.w = rsqrt(r2.w);
    r9.xyz = r7.xyz * r2.www;
    r10.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r1.xyz;
    r10.xyz = r10.xyz / r9.xyz;
    r11.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r1.xyz;
    r11.xyz = r11.xyz / r9.xyz;
    r12.xyz = cmp(float3(0,0,0) < r9.xyz);
    r10.xyz = r12.xyz ? r10.xyz : r11.xyz;
    r2.w = min(r10.x, r10.y);
    r2.w = min(r2.w, r10.z);
    r10.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r1.xyz;
    r9.xyz = r9.xyz * r2.www + r10.xyz;
  } else {
    r9.xyz = r7.xyz;
  }
  r2.w = -r0.x * 0.699999988 + 1.70000005;
  r2.w = r2.w * r0.x;
  r2.w = 6 * r2.w;
  r9.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r9.xyz, r2.w).xyzw;
  r3.w = -1 + r9.w;
  r3.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r3.w + 1;
  r3.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r3.w;
  r10.xyz = r3.www * r9.xyz;
  r4.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r4.w != 0) {
    r4.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r4.w != 0) {
      r4.w = dot(r7.xyz, r7.xyz);
      r4.w = rsqrt(r4.w);
      r11.xyz = r7.xyz * r4.www;
      r12.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r1.xyz;
      r12.xyz = r12.xyz / r11.xyz;
      r13.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r1.xyz;
      r13.xyz = r13.xyz / r11.xyz;
      r14.xyz = cmp(float3(0,0,0) < r11.xyz);
      r12.xyz = r14.xyz ? r12.xyz : r13.xyz;
      r4.w = min(r12.x, r12.y);
      r4.w = min(r4.w, r12.z);
      r1.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r1.xyz;
      r7.xyz = r11.xyz * r4.www + r1.xyz;
    }
    r7.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r7.xyz, r2.w).xyzw;
    r1.x = -1 + r7.w;
    r1.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r1.x + 1;
    r1.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r1.x;
    r1.xyz = r1.xxx * r7.xyz;
    r7.xyz = r3.www * r9.xyz + -r1.xyz;
    r10.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r7.xyz + r1.xyz;
  }
  r1.xyz = r10.xyz * r1.www;
  r7.xyz = (float4(_TransAmbient,_TransShadow,_Cutoff,0.0)).yyy * -(float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz + (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz;
  r9.xyz = r2.xyz * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).yyy + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = saturate(dot(r0.yzw, -r9.xyz));
  r1.w = log2(r1.w);
  r1.w = (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).z * r1.w;
  r1.w = exp2(r1.w);
  r9.xyz = (float4(_TransAmbient,_TransShadow,_Cutoff,0.0)).xxx * r8.xyz;
  r9.xyz = r1.www * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).www + r9.xyz;
  r7.xyz = r9.xyz * r7.xyz;
  r6.xyz = r7.xyz * r6.xyz;
  r6.xyz = r6.xyz * r4.xyz;
  r3.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r3.xyz + float3(-0.220916301,-0.220916301,-0.220916301);
  r3.xyz = r5.xxx * r3.xyz + float3(0.220916301,0.220916301,0.220916301);
  r1.w = -r5.x * 0.779083729 + 0.779083729;
  r4.xyz = r4.xyz * r1.www;
  r0.y = dot(r2.xyz, r0.yzw);
  r0.z = r0.x * r0.x;
  r0.z = max(0.00200000009, r0.z);
  r0.z = 0.280000001 * r0.z;
  r0.x = -r0.z * r0.x + 1;
  r0.z = 1 + -r1.w;
  r0.z = saturate(r5.w * (float4(_Smoothness,0.0,0.0,0.0)).x + r0.z);
  r1.xyz = r0.xxx * r1.xyz;
  r0.x = 1 + -abs(r0.y);
  r0.y = r0.x * r0.x;
  r0.y = r0.y * r0.y;
  r0.x = r0.y * r0.x;
  r0.yzw = r0.zzz + -r3.xyz;
  r0.xyz = r0.xxx * r0.yzw + r3.xyz;
  r0.xyz = r1.xyz * r0.xyz;
  r0.xyz = r4.xyz * r8.xyz + r0.xyz;
  r0.xyz = r6.xyz * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).xxx + r0.xyz;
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