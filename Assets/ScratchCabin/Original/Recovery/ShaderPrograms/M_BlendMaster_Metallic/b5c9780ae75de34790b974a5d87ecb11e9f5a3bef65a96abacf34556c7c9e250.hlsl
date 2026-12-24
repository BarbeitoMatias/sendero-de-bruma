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
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; };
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
float4 RecoveredPSCB3(uint index) { uint instanceIndex=index/7; uint fieldIndex=index%7; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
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
  out float4 o3 : SV_Target3)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).xxyy * v1.xyxy;
  r1.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).zzww * v1.xyxy;
  r2.xyzw = _Blend_Mask_G.Sample(sampler_Blend_Mask_G, r1.zw).xyzw;
  r1.z = v5.y * r2.x + v5.y;
  r1.z = -1 + r1.z;
  r1.z = saturate((float4(_Global_G,_VColor_R_Scale,0.0,0.0)).x * r1.z + 1);
  r2.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r0.zw).xyzw;
  r2.x = r2.x * r2.w;
  r2.xy = r2.xy * float2(2,2) + float2(-1,-1);
  r1.w = dot(r2.xy, r2.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r2.z = sqrt(r1.w);
  r3.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r1.xy).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r1.w = dot(r3.xy, r3.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r3.z = sqrt(r1.w);
  r3.xyz = r3.xyz + -r2.xyz;
  r2.xyz = r1.zzz * r3.xyz + r2.xyz;
  r3.xy = v1.xy * (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).xy + (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).zw;
  r3.zw = (float4(_Global_G,_VColor_R_Scale,0.0,0.0)).yy * v1.xy;
  r4.xyzw = _BlendMask_R.Sample(sampler_BlendMask_R, r3.zw).xyzw;
  r3.xyzw = _BlendDetail_R.Sample(sampler_BlendDetail_R, r3.xy).xyzw;
  r1.w = r4.y + r3.x;
  r1.w = log2(r1.w);
  r1.w = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).x * r1.w;
  r1.w = exp2(r1.w);
  r1.w = v5.x * r1.w + v5.x;
  r1.w = log2(r1.w);
  r1.w = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).y * r1.w;
  r1.w = exp2(r1.w);
  r1.w = min(1, r1.w);
  r1.w = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).z * r1.w);
  r3.xyzw = _Mat3_Base_Normal.Sample(sampler_Mat3_Base_Normal, r0.xy).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r3.xy, r3.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r3.z = sqrt(r2.w);
  r2.xyz = -r3.xyz + r2.xyz;
  r2.xyz = r1.www * r2.xyz + r3.xyz;
  r3.y = ddy(v2.w);
  r3.z = ddy(v3.w);
  r3.x = ddy(v4.w);
  r4.z = v4.z;
  r4.x = v2.z;
  r4.y = v3.z;
  r5.xyz = r4.yzx * r3.xyz;
  r3.xyz = r3.zxy * r4.zxy + -r5.xyz;
  r5.z = ddx(v2.w);
  r5.x = ddx(v3.w);
  r5.y = ddx(v4.w);
  r2.w = dot(r3.yzx, r5.xyz);
  r3.w = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).w * r1.z);
  r4.w = ddx(r3.w);
  r3.w = ddy(r3.w);
  r5.w = cmp(0 < r2.w);
  r6.x = cmp(r2.w == 0.000000);
  r6.y = cmp(r2.w < 0);
  r6.y = r6.y ? -1.000000 : 0;
  r6.x = r6.x ? 0 : r6.y;
  r5.w = r5.w ? 1 : r6.x;
  r6.xyz = r5.xyz * r4.zxy;
  r5.xyz = r4.yzx * r5.yzx + -r6.xyz;
  r5.xyz = r5.xyz * r3.www;
  r3.xyz = r4.www * r3.xyz + r5.xyz;
  r3.xyz = r3.xyz * r5.www;
  r3.xyz = abs(r2.www) * r4.xyz + -r3.xyz;
  r2.w = dot(r3.xyz, r3.xyz);
  r2.w = rsqrt(r2.w);
  r3.xyz = r3.xyz * r2.www;
  r5.x = v2.x;
  r5.y = v3.x;
  r5.z = v4.x;
  r5.x = dot(r5.xyz, r3.xyz);
  r6.x = v2.y;
  r6.y = v3.y;
  r6.z = v4.y;
  r5.y = dot(r6.xyz, r3.xyz);
  r2.w = dot(r4.xyz, r3.xyz);
  r3.xy = r5.xy + r2.xy;
  r3.z = r2.z * r2.w;
  r2.x = dot(r3.xyz, r3.xyz);
  r2.x = rsqrt(r2.x);
  r2.xyz = r3.xyz * r2.xxx;
  r3.xyzw = _Mat3_BaseTexture.Sample(sampler_Mat3_BaseTexture, r0.xy).xyzw;
  r4.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r3.xyz;
  r0.x = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r3.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r3.xyz + r0.xxx;
  r3.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).zzz * r3.xyz + r4.xyz;
  r0.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r0.zw).xyzw;
  r4.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r0.xyz;
  r0.w = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r5.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r0.xyz + r0.www;
  r4.xyz = (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).xxx * r5.xyz + r4.xyz;
  r5.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).yyy;
  r6.xyzw = _Mat2_Mask_Variation.Sample(sampler_Mat2_Mask_Variation, r1.xy).xyzw;
  r0.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r0.xyz + -r5.xyz;
  r0.xyz = r6.xxx * r0.xyz;
  r0.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).xxx * r0.xyz + r5.xyz;
  r0.w = dot(r0.xyz, float3(0.298999995,0.587000012,0.114));
  r5.xyz = r0.www + -r0.xyz;
  r0.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).yyy * r5.xyz + r0.xyz;
  r0.xyz = r0.xyz + -r4.xyz;
  r0.xyz = r1.zzz * r0.xyz + r4.xyz;
  r0.xyz = r0.xyz + -r3.xyz;
  r0.xyz = r1.www * r0.xyz + r3.xyz;
  r0.w = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).x + -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r0.w = r1.z * r0.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r0.w = -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z + r0.w;
  r0.w = r1.w * r0.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z;
  r1.x = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r1.x = r6.x * r1.x + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r1.x = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + r1.x;
  r1.x = r1.z * r1.x + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z;
  r1.x = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y + r1.x;
  o1.w = r1.w * r1.x + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y;
  r1.x = dot(v2.xyz, r2.xyz);
  r1.y = dot(v3.xyz, r2.xyz);
  r1.z = dot(v4.xyz, r2.xyz);
  r1.w = dot(r1.xyz, r1.xyz);
  r1.w = rsqrt(r1.w);
  r1.xyz = r1.xyz * r1.www;
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r3.y = v2.w;
    r3.z = v3.w;
    r3.w = v4.w;
    r2.xyz = r2.xxx ? r2.yzw : r3.yzw;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = 0.25 * r2.y;
    r3.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r2.y = max(r3.x, r2.y);
    r2.x = min(r2.y, r3.y);
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
    r4.xyz = float3(0.25,0,0) + r2.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r2.xyz = float3(0.5,0,0) + r2.xzw;
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
    r1.w = 1;
    r3.x = dot(r3.xyzw, r1.xyzw);
    r3.y = dot(r4.xyzw, r1.xyzw);
    r3.z = dot(r2.xyzw, r1.xyzw);
  } else {
    r2.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
    r2.x = (int)r2.x * 7;
    r1.w = 1;
    r3.x = dot(RecoveredPSCB3(r2.x+0).xyzw, r1.xyzw);
    r3.y = dot(RecoveredPSCB3(r2.x+1).xyzw, r1.xyzw);
    r3.z = dot(RecoveredPSCB3(r2.x+2).xyzw, r1.xyzw);
  }
  r2.xyz = v7.xyz + r3.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r3.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r0.xyz;
  o1.xyz = r0.www * r3.xyz + float3(0.220916301,0.220916301,0.220916301);
  r0.w = -r0.w * 0.779083729 + 0.779083729;
  r0.xyz = r0.xyz * r0.www;
  r2.xyz = r0.xyz * r2.xyz;
  o2.xyz = r1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o3.xyz = exp2(-r2.xyz);
  o0.xyz = r0.xyz;
  o0.w = 1;
  o2.w = 1;
  o3.w = 1;
  return;
}