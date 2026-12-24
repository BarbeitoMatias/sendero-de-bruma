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
#ifndef RECOVERED_UNIFORM_UnityInstancing_M_BlendMaster
#define RECOVERED_UNIFORM_UnityInstancing_M_BlendMaster
struct M_BlendMasterArray_RecoveredType { float _Mat1_BaseColor; float3 _RecoveredPadding4; };
cbuffer UnityInstancing_M_BlendMaster { M_BlendMasterArray_RecoveredType M_BlendMasterArray[2] : packoffset(c0); };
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
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw2
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw2
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; float4 unity_ProbesOcclusionArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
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
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
#endif
float4 RecoveredPSCB4(uint index) { uint instanceIndex=index/1; uint fieldIndex=index%1; switch(fieldIndex) {
case 0: return float4(M_BlendMasterArray[instanceIndex]._Mat1_BaseColor,0.0,0.0,0.0);
default: return 0; } }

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
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.yz = v1.xy * (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).xy + (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).zw;
  r1.xyzw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).xxyy * r0.yzyz;
  r2.xy = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).zz * r0.yz;
  r2.xyzw = _T_VertexBlend_Mask.Sample(sampler_T_VertexBlend_Mask, r2.xy).xyzw;
  r0.w = v5.y + r2.x;
  r0.w = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).w * r0.w;
  r0.w = log2(r0.w);
  r0.w = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).x * r0.w;
  r0.w = exp2(r0.w);
  r0.w = min(1, r0.w);
  r0.w = -1 + r0.w;
  r0.w = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).y * r0.w + 1;
  r2.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r1.xy).xyzw;
  r2.x = r2.x * r2.w;
  r2.xy = r2.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r2.xy, r2.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r2.z = sqrt(r2.w);
  r3.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r1.zw).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r3.xy, r3.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r3.z = sqrt(r2.w);
  r3.xyz = r3.xyz + -r2.xyz;
  r2.xyz = r0.www * r3.xyz + r2.xyz;
  r0.yz = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).zz * r0.yz;
  r3.xyzw = _BakedNormal.Sample(sampler_BakedNormal, r0.yz).xyzw;
  r3.x = r3.x * r3.w;
  r0.yz = r3.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r0.yz, r0.yz);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r2.w = sqrt(r2.w);
  r3.xy = r2.xy + r0.yz;
  r3.z = r2.z * r2.w;
  r0.y = dot(r3.xyz, r3.xyz);
  r0.y = rsqrt(r0.y);
  r2.xyz = r3.xyz * r0.yyy;
  r3.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r1.xy).xyzw;
  r3.xyz = (float4(_Mat2_Color.x,_Mat2_Color.y,_Mat2_Color.z,_Mat2_Color.w)).xyz * r3.xyz;
  r1.xyzw = _Mat1_BaseTexture.Sample(sampler_Mat1_BaseTexture, r1.zw).xyzw;
  r1.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * r1.xyz;
  r3.xyz = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).www * r3.xyz;
  r1.xyz = RecoveredPSCB4(r0.x+0).xxx * r1.xyz + -r3.xyz;
  r1.xyz = r0.www * r1.xyz + r3.xyz;
  r0.yz = (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).yw + -(float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).xz;
  r0.y = r0.w * r0.y + (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).x;
  o1.w = r0.w * r0.z + (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).z;
  r3.x = dot(v2.xyz, r2.xyz);
  r3.y = dot(v3.xyz, r2.xyz);
  r3.z = dot(v4.xyz, r2.xyz);
  r0.z = dot(r3.xyz, r3.xyz);
  r0.z = rsqrt(r0.z);
  r2.xyz = r3.xyz * r0.zzz;
  r0.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.z != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r4.y = v2.w;
    r4.z = v3.w;
    r4.w = v4.w;
    r3.xyz = r0.www ? r3.xyz : r4.yzw;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.w = 0.25 * r3.y;
    r1.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r3.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.w = max(r1.w, r0.w);
    r3.x = min(r0.w, r3.y);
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
    r0.w = (uint)r0.x << 3;
    r2.w = 1;
    r4.x = dot(RecoveredPSCB3(r0.w+0).xyzw, r2.xyzw);
    r4.y = dot(RecoveredPSCB3(r0.w+1).xyzw, r2.xyzw);
    r4.z = dot(RecoveredPSCB3(r0.w+2).xyzw, r2.xyzw);
  }
  r3.xyz = v7.xyz + r4.xyz;
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r3.xyz = log2(r3.xyz);
  r3.xyz = float3(0.416666657,0.416666657,0.416666657) * r3.xyz;
  r3.xyz = exp2(r3.xyz);
  r3.xyz = r3.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r3.xyz = max(float3(0,0,0), r3.xyz);
  r4.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r1.xyz;
  o1.xyz = r0.yyy * r4.xyz + float3(0.220916301,0.220916301,0.220916301);
  r0.y = -r0.y * 0.779083729 + 0.779083729;
  r1.xyz = r1.xyz * r0.yyy;
  r3.xyz = r1.xyz * r3.xyz;
  o2.xyz = r2.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  if (r0.z != 0) {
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