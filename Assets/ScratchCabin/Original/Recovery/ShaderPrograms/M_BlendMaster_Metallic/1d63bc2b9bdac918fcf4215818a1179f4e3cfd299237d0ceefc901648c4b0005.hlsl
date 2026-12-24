#ifndef RECOVERED_UNIFORM__Mat3_UV
#define RECOVERED_UNIFORM__Mat3_UV
float _Mat3_UV;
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
#ifndef RECOVERED_UNIFORM__Global_G
#define RECOVERED_UNIFORM__Global_G
float _Global_G;
#endif
#ifndef RECOVERED_UNIFORM__VColor_R_Scale
#define RECOVERED_UNIFORM__VColor_R_Scale
float _VColor_R_Scale;
#endif
#ifndef RECOVERED_UNIFORM__BlendDetail_R_ST
#define RECOVERED_UNIFORM__BlendDetail_R_ST
float4 _BlendDetail_R_ST;
#endif
#ifndef RECOVERED_UNIFORM__Detail_Fallof_R
#define RECOVERED_UNIFORM__Detail_Fallof_R
float _Detail_Fallof_R;
#endif
#ifndef RECOVERED_UNIFORM__Detail_Sharp_R
#define RECOVERED_UNIFORM__Detail_Sharp_R
float _Detail_Sharp_R;
#endif
#ifndef RECOVERED_UNIFORM__Global_R
#define RECOVERED_UNIFORM__Global_R
float _Global_R;
#endif
#ifndef RECOVERED_UNIFORM__Normal_Power
#define RECOVERED_UNIFORM__Normal_Power
float _Normal_Power;
#endif
#ifndef RECOVERED_UNIFORM__Mat3_BaseColor
#define RECOVERED_UNIFORM__Mat3_BaseColor
float _Mat3_BaseColor;
#endif
#ifndef RECOVERED_UNIFORM__Mat3_Desaturation
#define RECOVERED_UNIFORM__Mat3_Desaturation
float _Mat3_Desaturation;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_BaseColor
#define RECOVERED_UNIFORM__Mat2_BaseColor
float _Mat2_BaseColor;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Desaturation
#define RECOVERED_UNIFORM__Mat2_Desaturation
float _Mat2_Desaturation;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_BaseColor
#define RECOVERED_UNIFORM__Mat1_BaseColor
float _Mat1_BaseColor;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_TextureDetails
#define RECOVERED_UNIFORM__Mat1_TextureDetails
float _Mat1_TextureDetails;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Desaturation
#define RECOVERED_UNIFORM__Mat1_Desaturation
float _Mat1_Desaturation;
#endif
#ifndef RECOVERED_UNIFORM__Mat3_Metallic
#define RECOVERED_UNIFORM__Mat3_Metallic
float _Mat3_Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Metallic
#define RECOVERED_UNIFORM__Mat2_Metallic
float _Mat2_Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Metallic
#define RECOVERED_UNIFORM__Mat1_Metallic
float _Mat1_Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Mat3_Roughness
#define RECOVERED_UNIFORM__Mat3_Roughness
float _Mat3_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Roughness
#define RECOVERED_UNIFORM__Mat2_Roughness
float _Mat2_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Roughness
#define RECOVERED_UNIFORM__Mat1_Roughness
float _Mat1_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Color
#define RECOVERED_UNIFORM__Mat1_Color
float4 _Mat1_Color;
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw2
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw2
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; float4 unity_ProbesOcclusionArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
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
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
#endif
#ifndef RECOVERED_DECL__Blend_Mask_G
#define RECOVERED_DECL__Blend_Mask_G
Texture2D<float4> _Blend_Mask_G;
#endif
#ifndef RECOVERED_DECL_sampler_Blend_Mask_G
#define RECOVERED_DECL_sampler_Blend_Mask_G
SamplerState sampler_Blend_Mask_G;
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
#ifndef RECOVERED_DECL__BlendMask_R
#define RECOVERED_DECL__BlendMask_R
Texture2D<float4> _BlendMask_R;
#endif
#ifndef RECOVERED_DECL_sampler_BlendMask_R
#define RECOVERED_DECL_sampler_BlendMask_R
SamplerState sampler_BlendMask_R;
#endif
#ifndef RECOVERED_DECL__BlendDetail_R
#define RECOVERED_DECL__BlendDetail_R
Texture2D<float4> _BlendDetail_R;
#endif
#ifndef RECOVERED_DECL_sampler_BlendDetail_R
#define RECOVERED_DECL_sampler_BlendDetail_R
SamplerState sampler_BlendDetail_R;
#endif
#ifndef RECOVERED_DECL__Mat3_Base_Normal
#define RECOVERED_DECL__Mat3_Base_Normal
Texture2D<float4> _Mat3_Base_Normal;
#endif
#ifndef RECOVERED_DECL_sampler_Mat3_Base_Normal
#define RECOVERED_DECL_sampler_Mat3_Base_Normal
SamplerState sampler_Mat3_Base_Normal;
#endif
#ifndef RECOVERED_DECL__Mat3_BaseTexture
#define RECOVERED_DECL__Mat3_BaseTexture
Texture2D<float4> _Mat3_BaseTexture;
#endif
#ifndef RECOVERED_DECL_sampler_Mat3_BaseTexture
#define RECOVERED_DECL_sampler_Mat3_BaseTexture
SamplerState sampler_Mat3_BaseTexture;
#endif
#ifndef RECOVERED_DECL__Mat2_BaseTexture
#define RECOVERED_DECL__Mat2_BaseTexture
Texture2D<float4> _Mat2_BaseTexture;
#endif
#ifndef RECOVERED_DECL_sampler_Mat2_BaseTexture
#define RECOVERED_DECL_sampler_Mat2_BaseTexture
SamplerState sampler_Mat2_BaseTexture;
#endif
#ifndef RECOVERED_DECL__Mat2_Mask_Variation
#define RECOVERED_DECL__Mat2_Mask_Variation
Texture2D<float4> _Mat2_Mask_Variation;
#endif
#ifndef RECOVERED_DECL_sampler_Mat2_Mask_Variation
#define RECOVERED_DECL_sampler_Mat2_Mask_Variation
SamplerState sampler_Mat2_Mask_Variation;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
float4 RecoveredPSCB3(uint index) { uint instanceIndex=index/8; uint fieldIndex=index%8; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
case 7: return float4(unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.x,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.y,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.z,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.w);
default: return 0; } }








































// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD5,
  float3 v7 : TEXCOORD6,
  nointerpolation uint v8 : SV_InstanceID0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r1.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).xxyy * v1.xyxy;
  r2.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).zzww * v1.xyxy;
  r3.xyzw = _Blend_Mask_G.Sample(sampler_Blend_Mask_G, r2.zw).xyzw;
  r0.y = v5.y * r3.x + v5.y;
  r0.y = -1 + r0.y;
  r0.y = saturate((float4(_Global_G,_VColor_R_Scale,0.0,0.0)).x * r0.y + 1);
  r3.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r1.zw).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r0.z = dot(r3.xy, r3.xy);
  r0.z = min(1, r0.z);
  r0.z = 1 + -r0.z;
  r3.z = sqrt(r0.z);
  r4.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r2.xy).xyzw;
  r4.x = r4.x * r4.w;
  r4.xy = r4.xy * float2(2,2) + float2(-1,-1);
  r0.z = dot(r4.xy, r4.xy);
  r0.z = min(1, r0.z);
  r0.z = 1 + -r0.z;
  r4.z = sqrt(r0.z);
  r4.xyz = r4.xyz + -r3.xyz;
  r3.xyz = r0.yyy * r4.xyz + r3.xyz;
  r0.zw = v1.xy * (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).xy + (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).zw;
  r2.zw = (float4(_Global_G,_VColor_R_Scale,0.0,0.0)).yy * v1.xy;
  r4.xyzw = _BlendMask_R.Sample(sampler_BlendMask_R, r2.zw).xyzw;
  r5.xyzw = _BlendDetail_R.Sample(sampler_BlendDetail_R, r0.zw).xyzw;
  r0.z = r5.x + r4.y;
  r0.z = log2(r0.z);
  r0.z = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).x * r0.z;
  r0.z = exp2(r0.z);
  r0.z = v5.x * r0.z + v5.x;
  r0.z = log2(r0.z);
  r0.z = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).y * r0.z;
  r0.z = exp2(r0.z);
  r0.z = min(1, r0.z);
  r0.z = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).z * r0.z);
  r4.xyzw = _Mat3_Base_Normal.Sample(sampler_Mat3_Base_Normal, r1.xy).xyzw;
  r4.x = r4.x * r4.w;
  r4.xy = r4.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r4.xy, r4.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r4.z = sqrt(r0.w);
  r3.xyz = -r4.xyz + r3.xyz;
  r3.xyz = r0.zzz * r3.xyz + r4.xyz;
  r4.y = ddy(v2.w);
  r4.z = ddy(v3.w);
  r4.x = ddy(v4.w);
  r5.z = v4.z;
  r5.x = v2.z;
  r5.y = v3.z;
  r6.xyz = r5.yzx * r4.xyz;
  r4.xyz = r4.zxy * r5.zxy + -r6.xyz;
  r6.z = ddx(v2.w);
  r6.x = ddx(v3.w);
  r6.y = ddx(v4.w);
  r0.w = dot(r4.yzx, r6.xyz);
  r2.z = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).w * r0.y);
  r2.w = ddx(r2.z);
  r2.z = ddy(r2.z);
  r3.w = cmp(0 < r0.w);
  r4.w = cmp(r0.w == 0.000000);
  r5.w = cmp(r0.w < 0);
  r5.w = r5.w ? -1.000000 : 0;
  r4.w = r4.w ? 0 : r5.w;
  r3.w = r3.w ? 1 : r4.w;
  r7.xyz = r6.xyz * r5.zxy;
  r6.xyz = r5.yzx * r6.yzx + -r7.xyz;
  r6.xyz = r6.xyz * r2.zzz;
  r4.xyz = r2.www * r4.xyz + r6.xyz;
  r4.xyz = r4.xyz * r3.www;
  r4.xyz = abs(r0.www) * r5.xyz + -r4.xyz;
  r0.w = dot(r4.xyz, r4.xyz);
  r0.w = rsqrt(r0.w);
  r4.xyz = r4.xyz * r0.www;
  r6.x = v2.x;
  r6.y = v3.x;
  r6.z = v4.x;
  r6.x = dot(r6.xyz, r4.xyz);
  r7.x = v2.y;
  r7.y = v3.y;
  r7.z = v4.y;
  r6.y = dot(r7.xyz, r4.xyz);
  r0.w = dot(r5.xyz, r4.xyz);
  r4.xy = r6.xy + r3.xy;
  r4.z = r3.z * r0.w;
  r0.w = dot(r4.xyz, r4.xyz);
  r0.w = rsqrt(r0.w);
  r3.xyz = r4.xyz * r0.www;
  r4.xyzw = _Mat3_BaseTexture.Sample(sampler_Mat3_BaseTexture, r1.xy).xyzw;
  r5.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r4.xyz;
  r0.w = dot(r5.xyz, float3(0.298999995,0.587000012,0.114));
  r4.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r4.xyz + r0.www;
  r4.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).zzz * r4.xyz + r5.xyz;
  r1.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r1.zw).xyzw;
  r5.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r1.xyz;
  r0.w = dot(r5.xyz, float3(0.298999995,0.587000012,0.114));
  r6.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r1.xyz + r0.www;
  r5.xyz = (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).xxx * r6.xyz + r5.xyz;
  r6.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).yyy;
  r2.xyzw = _Mat2_Mask_Variation.Sample(sampler_Mat2_Mask_Variation, r2.xy).xyzw;
  r1.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r1.xyz + -r6.xyz;
  r1.xyz = r2.xxx * r1.xyz;
  r1.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).xxx * r1.xyz + r6.xyz;
  r0.w = dot(r1.xyz, float3(0.298999995,0.587000012,0.114));
  r2.yzw = r0.www + -r1.xyz;
  r1.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).yyy * r2.yzw + r1.xyz;
  r1.xyz = r1.xyz + -r5.xyz;
  r1.xyz = r0.yyy * r1.xyz + r5.xyz;
  r1.xyz = r1.xyz + -r4.xyz;
  r1.xyz = r0.zzz * r1.xyz + r4.xyz;
  r0.w = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).x + -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r0.w = r0.y * r0.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r0.w = -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z + r0.w;
  r0.w = r0.z * r0.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z;
  r1.w = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r1.w = r2.x * r1.w + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r1.w = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + r1.w;
  r0.y = r0.y * r1.w + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z;
  r0.y = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y + r0.y;
  o1.w = r0.z * r0.y + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y;
  r2.x = dot(v2.xyz, r3.xyz);
  r2.y = dot(v3.xyz, r3.xyz);
  r2.z = dot(v4.xyz, r3.xyz);
  r0.y = dot(r2.xyz, r2.xyz);
  r0.y = rsqrt(r0.y);
  r2.xyz = r2.xyz * r0.yyy;
  r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.y != 0) {
    r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r4.y = v2.w;
    r4.z = v3.w;
    r4.w = v4.w;
    r3.xyz = r0.zzz ? r3.xyz : r4.yzw;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.z = 0.25 * r3.y;
    r1.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.z = max(r1.w, r0.z);
    r3.x = min(r0.z, r3.y);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
    r5.xyz = float3(0.25,0,0) + r3.xzw;
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
    r3.xyz = float3(0.5,0,0) + r3.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
    r2.w = 1;
    r4.x = dot(r4.xyzw, r2.xyzw);
    r4.y = dot(r5.xyzw, r2.xyzw);
    r4.z = dot(r3.xyzw, r2.xyzw);
  } else {
    r0.z = (uint)r0.x << 3;
    r2.w = 1;
    r4.x = dot(RecoveredPSCB3(r0.z+0).xyzw, r2.xyzw);
    r4.y = dot(RecoveredPSCB3(r0.z+1).xyzw, r2.xyzw);
    r4.z = dot(RecoveredPSCB3(r0.z+2).xyzw, r2.xyzw);
  }
  r3.xyz = v7.xyz + r4.xyz;
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r3.xyz = log2(r3.xyz);
  r3.xyz = float3(0.416666657,0.416666657,0.416666657) * r3.xyz;
  r3.xyz = exp2(r3.xyz);
  r3.xyz = r3.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r4.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r1.xyz;
  o1.xyz = r0.www * r4.xyz + float3(0.220916301,0.220916301,0.220916301);
  r0.z = -r0.w * 0.779083729 + 0.779083729;
  r1.xyz = r1.xyz * r0.zzz;
  r3.xyz = r1.xyz * r3.xyz;
  o2.xyz = r2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  if (r0.y != 0) {
    r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r2.xyz;
    r2.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.xyz;
    r4.y = v2.w;
    r4.z = v3.w;
    r4.w = v4.w;
    r0.yzw = r0.yyy ? r2.xyz : r4.yzw;
    r0.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.yzw;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.yzw;
    r0.y = r2.y * 0.25 + 0.75;
    r0.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r0.y, r0.z);
    o4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r0.x = (uint)r0.x << 3;
    o4.xyzw = RecoveredPSCB3(r0.x+7).xyzw;
  }
  o3.xyz = exp2(-r3.xyz);
  o0.xyz = r1.xyz;
  o0.w = 1;
  o2.w = 1;
  o3.w = 1;
  return;
}