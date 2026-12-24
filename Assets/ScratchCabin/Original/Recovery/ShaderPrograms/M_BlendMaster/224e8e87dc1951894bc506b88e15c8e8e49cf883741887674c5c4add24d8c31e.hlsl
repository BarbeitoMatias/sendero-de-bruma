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
#ifndef RECOVERED_UNIFORM__Mat1_Roughness
#define RECOVERED_UNIFORM__Mat1_Roughness
float _Mat1_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_BakedUV1
#define RECOVERED_UNIFORM__Mat1_BakedUV1
float _Mat1_BakedUV1;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Color
#define RECOVERED_UNIFORM__Mat1_Color
float4 _Mat1_Color;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Color
#define RECOVERED_UNIFORM__Mat2_Color
float4 _Mat2_Color;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_BaseColor
#define RECOVERED_UNIFORM__Mat1_BaseColor
float _Mat1_BaseColor;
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
  float4 v5 : COLOR0,
  float4 v6 : TEXCOORD5,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3,r4;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = v1.xy * (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).xy + (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).zw;
  r1.xyzw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).xxyy * r0.xyxy;
  r0.zw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).zz * r0.xy;
  r2.xyzw = _T_VertexBlend_Mask.Sample(sampler_T_VertexBlend_Mask, r0.zw).xyzw;
  r0.z = v5.y + r2.x;
  r0.z = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).w * r0.z;
  r0.z = log2(r0.z);
  r0.z = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).x * r0.z;
  r0.z = exp2(r0.z);
  r0.z = min(1, r0.z);
  r0.z = -1 + r0.z;
  r0.z = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).y * r0.z + 1;
  r2.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r1.xy).xyzw;
  r2.x = r2.x * r2.w;
  r2.xy = r2.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r2.xy, r2.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r2.z = sqrt(r0.w);
  r3.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r1.zw).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r3.xy, r3.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r3.z = sqrt(r0.w);
  r3.xyz = r3.xyz + -r2.xyz;
  r2.xyz = r0.zzz * r3.xyz + r2.xyz;
  r0.xy = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).zz * r0.xy;
  r3.xyzw = _BakedNormal.Sample(sampler_BakedNormal, r0.xy).xyzw;
  r3.x = r3.x * r3.w;
  r0.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r0.xy, r0.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.w = sqrt(r0.w);
  r3.xy = r2.xy + r0.xy;
  r3.z = r2.z * r0.w;
  r0.x = dot(r3.xyz, r3.xyz);
  r0.x = rsqrt(r0.x);
  r0.xyw = r3.xyz * r0.xxx;
  r2.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r1.xy).xyzw;
  r2.xyz = (float4(_Mat2_Color.x,_Mat2_Color.y,_Mat2_Color.z,_Mat2_Color.w)).xyz * r2.xyz;
  r1.xyzw = _Mat1_BaseTexture.Sample(sampler_Mat1_BaseTexture, r1.zw).xyzw;
  r1.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * r1.xyz;
  r2.xyz = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).www * r2.xyz;
  r1.xyz = (float4(_Mat1_BaseColor,0.0,0.0,0.0)).xxx * r1.xyz + -r2.xyz;
  r1.xyz = r0.zzz * r1.xyz + r2.xyz;
  r2.xy = (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).yw + -(float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).xz;
  r1.w = r0.z * r2.x + (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).x;
  o1.w = r0.z * r2.y + (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).z;
  r2.x = dot(v2.xyz, r0.xyw);
  r2.y = dot(v3.xyz, r0.xyw);
  r2.z = dot(v4.xyz, r0.xyw);
  r0.x = dot(r2.xyz, r2.xyz);
  r0.x = rsqrt(r0.x);
  r0.xyz = r2.xyz * r0.xxx;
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
    r0.w = 1;
    r3.x = dot(r3.xyzw, r0.xyzw);
    r3.y = dot(r4.xyzw, r0.xyzw);
    r3.z = dot(r2.xyzw, r0.xyzw);
  } else {
    r0.w = 1;
    r3.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r3.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r3.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r2.xyzw = r0.xyzz * r0.yzzx;
  r4.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r2.xyzw);
  r4.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r2.xyzw);
  r4.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r2.xyzw);
  r0.w = r0.y * r0.y;
  r0.w = r0.x * r0.x + -r0.w;
  r2.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r0.www + r4.xyz;
  r2.xyz = r3.xyz + r2.xyz;
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r2.xyz = log2(r2.xyz);
  r2.xyz = float3(0.416666657,0.416666657,0.416666657) * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r2.xyz = r2.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.xyz = max(float3(0,0,0), r2.xyz);
  r3.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v6.xy).xyzw;
  r2.xyz = r3.xyz + r2.xyz;
  r3.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r1.xyz;
  o1.xyz = r1.www * r3.xyz + float3(0.220916301,0.220916301,0.220916301);
  r0.w = -r1.w * 0.779083729 + 0.779083729;
  r1.xyz = r1.xyz * r0.www;
  r2.xyz = r1.xyz * r2.xyz;
  o2.xyz = r0.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o4.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v6.xy).xyzw;
  o3.xyz = exp2(-r2.xyz);
  o0.xyz = r1.xyz;
  o0.w = 1;
  o2.w = 1;
  o3.w = 1;
  return;
}