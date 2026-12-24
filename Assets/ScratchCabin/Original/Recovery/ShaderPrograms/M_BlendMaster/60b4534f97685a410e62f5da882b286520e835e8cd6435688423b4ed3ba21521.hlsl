#ifndef RECOVERED_UNIFORM__Mat1_Roughness
#define RECOVERED_UNIFORM__Mat1_Roughness
float _Mat1_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__Tiling
#define RECOVERED_UNIFORM__Tiling
float2 _Tiling;
#endif
#ifndef RECOVERED_UNIFORM__Offset
#define RECOVERED_UNIFORM__Offset
float2 _Offset;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_UV
#define RECOVERED_UNIFORM__Mat2_UV
float _Mat2_UV;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_UV
#define RECOVERED_UNIFORM__Mat1_UV
float _Mat1_UV;
#endif
#ifndef RECOVERED_UNIFORM__VColor_G_Scale
#define RECOVERED_UNIFORM__VColor_G_Scale
float _VColor_G_Scale;
#endif
#ifndef RECOVERED_UNIFORM__VColor_Power
#define RECOVERED_UNIFORM__VColor_Power
float _VColor_Power;
#endif
#ifndef RECOVERED_UNIFORM__VColor_Details
#define RECOVERED_UNIFORM__VColor_Details
float _VColor_Details;
#endif
#ifndef RECOVERED_UNIFORM__Worn_Level
#define RECOVERED_UNIFORM__Worn_Level
float _Worn_Level;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_BaseColor
#define RECOVERED_UNIFORM__Mat2_BaseColor
float _Mat2_BaseColor;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Metallic
#define RECOVERED_UNIFORM__Mat2_Metallic
float _Mat2_Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Metallic
#define RECOVERED_UNIFORM__Mat1_Metallic
float _Mat1_Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Roughness
#define RECOVERED_UNIFORM__Mat2_Roughness
float _Mat2_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Color
#define RECOVERED_UNIFORM__Mat1_Color
float4 _Mat1_Color;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Color
#define RECOVERED_UNIFORM__Mat2_Color
float4 _Mat2_Color;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_BakedUV1
#define RECOVERED_UNIFORM__Mat1_BakedUV1
float _Mat1_BakedUV1;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_M_BlendMaster
#define RECOVERED_UNIFORM_UnityInstancing_M_BlendMaster
struct M_BlendMasterArray_RecoveredType { float _Mat1_BaseColor; float3 _RecoveredPadding4; };
cbuffer UnityInstancing_M_BlendMaster { M_BlendMasterArray_RecoveredType M_BlendMasterArray[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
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
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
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
#ifndef RECOVERED_DECL__T_VertexBlend_Mask
#define RECOVERED_DECL__T_VertexBlend_Mask
Texture2D<float4> _T_VertexBlend_Mask;
#endif
#ifndef RECOVERED_DECL_sampler_T_VertexBlend_Mask
#define RECOVERED_DECL_sampler_T_VertexBlend_Mask
SamplerState sampler_T_VertexBlend_Mask;
#endif
#ifndef RECOVERED_DECL__Mat2_Base_Normal
#define RECOVERED_DECL__Mat2_Base_Normal
Texture2D<float4> _Mat2_Base_Normal;
#endif
#ifndef RECOVERED_DECL_sampler_Mat2_Base_Normal
#define RECOVERED_DECL_sampler_Mat2_Base_Normal
SamplerState sampler_Mat2_Base_Normal;
#endif
#ifndef RECOVERED_DECL__Mat1_Base_Normal
#define RECOVERED_DECL__Mat1_Base_Normal
Texture2D<float4> _Mat1_Base_Normal;
#endif
#ifndef RECOVERED_DECL_sampler_Mat1_Base_Normal
#define RECOVERED_DECL_sampler_Mat1_Base_Normal
SamplerState sampler_Mat1_Base_Normal;
#endif
#ifndef RECOVERED_DECL__BakedNormal
#define RECOVERED_DECL__BakedNormal
Texture2D<float4> _BakedNormal;
#endif
#ifndef RECOVERED_DECL_sampler_BakedNormal
#define RECOVERED_DECL_sampler_BakedNormal
SamplerState sampler_BakedNormal;
#endif
#ifndef RECOVERED_DECL__Mat2_BaseTexture
#define RECOVERED_DECL__Mat2_BaseTexture
Texture2D<float4> _Mat2_BaseTexture;
#endif
#ifndef RECOVERED_DECL_sampler_Mat2_BaseTexture
#define RECOVERED_DECL_sampler_Mat2_BaseTexture
SamplerState sampler_Mat2_BaseTexture;
#endif
#ifndef RECOVERED_DECL__Mat1_BaseTexture
#define RECOVERED_DECL__Mat1_BaseTexture
Texture2D<float4> _Mat1_BaseTexture;
#endif
#ifndef RECOVERED_DECL_sampler_Mat1_BaseTexture
#define RECOVERED_DECL_sampler_Mat1_BaseTexture
SamplerState sampler_Mat1_BaseTexture;
#endif
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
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
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
float4 RecoveredPSCB9(uint index) { uint instanceIndex=index/1; uint fieldIndex=index%1; switch(fieldIndex) {
case 0: return float4(M_BlendMasterArray[instanceIndex]._Mat1_BaseColor,0.0,0.0,0.0);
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
  r2.xyz = r1.www * r0.yzw;
  r3.xy = v1.xy * (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).xy + (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).zw;
  r4.xyzw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).xxyy * r3.xyxy;
  r3.zw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).zz * r3.xy;
  r5.xyzw = _T_VertexBlend_Mask.Sample(sampler_T_VertexBlend_Mask, r3.zw).xyzw;
  r2.w = v5.y + r5.x;
  r2.w = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).w * r2.w;
  r2.w = log2(r2.w);
  r2.w = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).x * r2.w;
  r2.w = exp2(r2.w);
  r2.w = min(1, r2.w);
  r2.w = -1 + r2.w;
  r2.w = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).y * r2.w + 1;
  r5.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r4.xy).xyzw;
  r5.x = r5.x * r5.w;
  r5.xy = r5.xy * float2(2,2) + float2(-1,-1);
  r3.z = dot(r5.xy, r5.xy);
  r3.z = min(1, r3.z);
  r3.z = 1 + -r3.z;
  r5.z = sqrt(r3.z);
  r6.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r4.zw).xyzw;
  r6.x = r6.x * r6.w;
  r6.xy = r6.xy * float2(2,2) + float2(-1,-1);
  r3.z = dot(r6.xy, r6.xy);
  r3.z = min(1, r3.z);
  r3.z = 1 + -r3.z;
  r6.z = sqrt(r3.z);
  r6.xyz = r6.xyz + -r5.xyz;
  r5.xyz = r2.www * r6.xyz + r5.xyz;
  r3.xy = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).zz * r3.xy;
  r3.xyzw = _BakedNormal.Sample(sampler_BakedNormal, r3.xy).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r3.z = dot(r3.xy, r3.xy);
  r3.z = min(1, r3.z);
  r3.z = 1 + -r3.z;
  r3.z = sqrt(r3.z);
  r6.xy = r5.xy + r3.xy;
  r6.z = r5.z * r3.z;
  r3.x = dot(r6.xyz, r6.xyz);
  r3.x = rsqrt(r3.x);
  r3.xyz = r6.xyz * r3.xxx;
  r5.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r4.xy).xyzw;
  r5.xyz = (float4(_Mat2_Color.x,_Mat2_Color.y,_Mat2_Color.z,_Mat2_Color.w)).xyz * r5.xyz;
  r4.xyzw = _Mat1_BaseTexture.Sample(sampler_Mat1_BaseTexture, r4.zw).xyzw;
  r4.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * r4.xyz;
  r5.xyz = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).www * r5.xyz;
  r4.xyz = RecoveredPSCB9(r0.x+0).xxx * r4.xyz + -r5.xyz;
  r4.xyz = r2.www * r4.xyz + r5.xyz;
  r5.xy = (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).yw + -(float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).xz;
  r5.xy = r2.ww * r5.xy + (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).xz;
  r5.zw = v7.xy / v7.ww;
  r6.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r5.zw).xyzw;
  r7.x = dot(v2.xyz, r3.xyz);
  r7.y = dot(v3.xyz, r3.xyz);
  r7.z = dot(v4.xyz, r3.xyz);
  r0.x = dot(r7.xyz, r7.xyz);
  r0.x = rsqrt(r0.x);
  r3.xyz = r7.xyz * r0.xxx;
  r0.x = 1 + -r5.y;
  r2.w = dot(-r2.xyz, r3.xyz);
  r2.w = r2.w + r2.w;
  r6.yzw = r3.xyz * -r2.www + -r2.xyz;
  r7.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  r2.w = saturate(dot(r7.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r7.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r7.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r7.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r4.w = dot(r0.yzw, r7.xyz);
  r7.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + r1.xyz;
  r5.z = dot(r7.xyz, r7.xyz);
  r5.z = sqrt(r5.z);
  r5.z = r5.z + -r4.w;
  r4.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r5.z + r4.w;
  r4.w = saturate(r4.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r4.w = saturate(r6.x + r4.w);
  r2.w = min(r4.w, r2.w);
  r7.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.www;
  r2.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.w != 0) {
    r2.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r8.xyz;
    r8.xyz = r2.www ? r8.xyz : r1.xyz;
    r8.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r8.xyz;
    r8.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r8.xyz;
    r2.w = 0.25 * r8.y;
    r4.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r5.z = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r2.w = max(r4.w, r2.w);
    r8.x = min(r2.w, r5.z);
    r9.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xzw).xyzw;
    r10.xyz = float3(0.25,0,0) + r8.xzw;
    r10.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r10.xyz).xyzw;
    r8.xyz = float3(0.5,0,0) + r8.xzw;
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
    r3.w = 1;
    r9.x = dot(r9.xyzw, r3.xyzw);
    r9.y = dot(r10.xyzw, r3.xyzw);
    r9.z = dot(r8.xyzw, r3.xyzw);
  } else {
    r3.w = 1;
    r9.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r3.xyzw);
    r9.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r3.xyzw);
    r9.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r3.xyzw);
  }
  r8.xyzw = r3.xyzz * r3.yzzx;
  r10.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r8.xyzw);
  r10.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r8.xyzw);
  r10.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r8.xyzw);
  r2.w = r3.y * r3.y;
  r2.w = r3.x * r3.x + -r2.w;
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
  r2.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r2.w != 0) {
    r2.w = dot(r6.yzw, r6.yzw);
    r2.w = rsqrt(r2.w);
    r9.xyz = r6.yzw * r2.www;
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
    r9.xyz = r6.yzw;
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
      r4.w = dot(r6.yzw, r6.yzw);
      r4.w = rsqrt(r4.w);
      r11.xyz = r6.yzw * r4.www;
      r12.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r1.xyz;
      r12.xyz = r12.xyz / r11.xyz;
      r13.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r1.xyz;
      r13.xyz = r13.xyz / r11.xyz;
      r14.xyz = cmp(float3(0,0,0) < r11.xyz);
      r12.xyz = r14.xyz ? r12.xyz : r13.xyz;
      r4.w = min(r12.x, r12.y);
      r4.w = min(r4.w, r12.z);
      r1.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r1.xyz;
      r6.yzw = r11.xyz * r4.www + r1.xyz;
    }
    r6.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r6.yzw, r2.w).xyzw;
    r1.x = -1 + r6.w;
    r1.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r1.x + 1;
    r1.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r1.x;
    r1.xyz = r1.xxx * r6.xyz;
    r6.xyz = r3.www * r9.xyz + -r1.xyz;
    r10.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r6.xyz + r1.xyz;
  }
  r1.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r4.xyz;
  r1.xyz = r5.xxx * r1.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.w = -r5.x * 0.779083729 + 0.779083729;
  r4.xyz = r4.xyz * r2.www;
  r0.yzw = r0.yzw * r1.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = max(0.00100000005, r1.w);
  r1.w = rsqrt(r1.w);
  r0.yzw = r1.www * r0.yzw;
  r1.w = dot(r3.xyz, r2.xyz);
  r2.x = saturate(dot(r3.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r2.y = saturate(dot(r3.xyz, r0.yzw));
  r0.y = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.yzw));
  r0.z = r0.y * r0.y;
  r0.z = dot(r0.zz, r0.xx);
  r0.z = -0.5 + r0.z;
  r0.w = 1 + -r2.x;
  r2.z = r0.w * r0.w;
  r2.z = r2.z * r2.z;
  r0.w = r2.z * r0.w;
  r0.w = r0.z * r0.w + 1;
  r2.z = 1 + -abs(r1.w);
  r3.x = r2.z * r2.z;
  r3.x = r3.x * r3.x;
  r2.z = r3.x * r2.z;
  r0.z = r0.z * r2.z + 1;
  r0.z = r0.w * r0.z;
  r0.z = r0.z * r2.x;
  r0.w = r0.x * r0.x;
  r0.w = max(0.00200000009, r0.w);
  r3.x = 1 + -r0.w;
  r3.y = abs(r1.w) * r3.x + r0.w;
  r3.x = r2.x * r3.x + r0.w;
  r1.w = r3.x * abs(r1.w);
  r1.w = r2.x * r3.y + r1.w;
  r1.w = 9.99999975e-006 + r1.w;
  r1.w = 0.5 / r1.w;
  r3.x = r0.w * r0.w;
  r3.y = r2.y * r3.x + -r2.y;
  r2.y = r3.y * r2.y + 1;
  r3.x = 0.318309873 * r3.x;
  r2.y = r2.y * r2.y + 1.00000001e-007;
  r2.y = r3.x / r2.y;
  r1.w = r2.y * r1.w;
  r1.w = 3.14159274 * r1.w;
  r1.w = max(9.99999975e-005, r1.w);
  r1.w = sqrt(r1.w);
  r1.w = r1.w * r2.x;
  r0.w = 0.280000001 * r0.w;
  r0.x = -r0.w * r0.x + 1;
  r0.w = dot(r1.xyz, r1.xyz);
  r0.w = cmp(r0.w != 0.000000);
  r0.w = r0.w ? 1.000000 : 0;
  r0.w = r1.w * r0.w;
  r1.w = r5.y + -r2.w;
  r1.w = saturate(1 + r1.w);
  r2.xyw = r7.xyz * r0.zzz + r8.xyz;
  r3.xyz = r0.www * r7.xyz;
  r0.y = 1 + -r0.y;
  r0.z = r0.y * r0.y;
  r0.z = r0.z * r0.z;
  r0.y = r0.z * r0.y;
  r5.xyz = float3(1,1,1) + -r1.xyz;
  r0.yzw = r5.xyz * r0.yyy + r1.xyz;
  r0.yzw = r3.xyz * r0.yzw;
  r0.yzw = r4.xyz * r2.xyw + r0.yzw;
  r2.xyw = r0.xxx * r10.xyz;
  r3.xyz = r1.www + -r1.xyz;
  r1.xyz = r2.zzz * r3.xyz + r1.xyz;
  r0.xyz = r2.xyw * r1.xyz + r0.yzw;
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