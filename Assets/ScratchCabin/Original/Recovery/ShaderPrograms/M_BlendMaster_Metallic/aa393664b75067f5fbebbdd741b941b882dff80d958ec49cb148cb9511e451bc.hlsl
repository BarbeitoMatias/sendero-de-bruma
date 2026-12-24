#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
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
#ifndef RECOVERED_UNIFORM__Mat1_Color
#define RECOVERED_UNIFORM__Mat1_Color
float4 _Mat1_Color;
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
#ifndef RECOVERED_UNIFORM_unity_WorldToLight
#define RECOVERED_UNIFORM_unity_WorldToLight
float4x4 unity_WorldToLight;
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
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL__LightTexture0
#define RECOVERED_DECL__LightTexture0
Texture2D<float4> _LightTexture0;
#endif
#ifndef RECOVERED_DECL_sampler_LightTexture0
#define RECOVERED_DECL_sampler_LightTexture0
SamplerState sampler_LightTexture0;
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
  float2 v1 : TEXCOORD0,
  float2 w1 : TEXCOORD5,
  float3 v2 : TEXCOORD1,
  float w2 : TEXCOORD7,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  float4 v6 : COLOR0,
  float4 v7 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v5.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).xxyy * v1.xyxy;
  r3.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).zzww * v1.xyxy;
  r4.xyzw = _Blend_Mask_G.Sample(sampler_Blend_Mask_G, r3.zw).xyzw;
  r1.w = v6.y * r4.x + v6.y;
  r1.w = -1 + r1.w;
  r1.w = saturate((float4(_Global_G,_VColor_R_Scale,0.0,0.0)).x * r1.w + 1);
  r4.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r2.zw).xyzw;
  r4.x = r4.x * r4.w;
  r4.xy = r4.xy * float2(2,2) + float2(-1,-1);
  r3.z = dot(r4.xy, r4.xy);
  r3.z = min(1, r3.z);
  r3.z = 1 + -r3.z;
  r4.z = sqrt(r3.z);
  r5.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r3.xy).xyzw;
  r5.x = r5.x * r5.w;
  r5.xy = r5.xy * float2(2,2) + float2(-1,-1);
  r3.z = dot(r5.xy, r5.xy);
  r3.z = min(1, r3.z);
  r3.z = 1 + -r3.z;
  r5.z = sqrt(r3.z);
  r5.xyz = r5.xyz + -r4.xyz;
  r4.xyz = r1.www * r5.xyz + r4.xyz;
  r3.zw = v1.xy * (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).xy + (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).zw;
  r5.xy = (float4(_Global_G,_VColor_R_Scale,0.0,0.0)).yy * v1.xy;
  r5.xyzw = _BlendMask_R.Sample(sampler_BlendMask_R, r5.xy).xyzw;
  r6.xyzw = _BlendDetail_R.Sample(sampler_BlendDetail_R, r3.zw).xyzw;
  r3.z = r6.x + r5.y;
  r3.z = log2(r3.z);
  r3.z = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).x * r3.z;
  r3.z = exp2(r3.z);
  r3.z = v6.x * r3.z + v6.x;
  r3.z = log2(r3.z);
  r3.z = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).y * r3.z;
  r3.z = exp2(r3.z);
  r3.z = min(1, r3.z);
  r3.z = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).z * r3.z);
  r5.xyzw = _Mat3_Base_Normal.Sample(sampler_Mat3_Base_Normal, r2.xy).xyzw;
  r5.x = r5.x * r5.w;
  r5.xy = r5.xy * float2(2,2) + float2(-1,-1);
  r3.w = dot(r5.xy, r5.xy);
  r3.w = min(1, r3.w);
  r3.w = 1 + -r3.w;
  r5.z = sqrt(r3.w);
  r4.xyz = -r5.xyz + r4.xyz;
  r4.xyz = r3.zzz * r4.xyz + r5.xyz;
  r5.xyz = ddy(v5.zxy);
  r6.z = v4.z;
  r6.x = v2.z;
  r6.y = v3.z;
  r7.xyz = r6.yzx * r5.xyz;
  r5.xyz = r5.zxy * r6.zxy + -r7.xyz;
  r7.xyz = ddx(v5.yzx);
  r3.w = dot(r5.yzx, r7.xyz);
  r4.w = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).w * r1.w);
  r5.w = ddx(r4.w);
  r4.w = ddy(r4.w);
  r6.w = cmp(0 < r3.w);
  r7.w = cmp(r3.w == 0.000000);
  r8.x = cmp(r3.w < 0);
  r8.x = r8.x ? -1.000000 : 0;
  r7.w = r7.w ? 0 : r8.x;
  r6.w = r6.w ? 1 : r7.w;
  r8.xyz = r7.xyz * r6.zxy;
  r7.xyz = r6.yzx * r7.yzx + -r8.xyz;
  r7.xyz = r7.xyz * r4.www;
  r5.xyz = r5.www * r5.xyz + r7.xyz;
  r5.xyz = r5.xyz * r6.www;
  r5.xyz = abs(r3.www) * r6.xyz + -r5.xyz;
  r3.w = dot(r5.xyz, r5.xyz);
  r3.w = rsqrt(r3.w);
  r5.xyz = r5.xyz * r3.www;
  r7.x = v2.x;
  r7.y = v3.x;
  r7.z = v4.x;
  r7.x = dot(r7.xyz, r5.xyz);
  r8.x = v2.y;
  r8.y = v3.y;
  r8.z = v4.y;
  r7.y = dot(r8.xyz, r5.xyz);
  r3.w = dot(r6.xyz, r5.xyz);
  r5.xy = r7.xy + r4.xy;
  r5.z = r4.z * r3.w;
  r3.w = dot(r5.xyz, r5.xyz);
  r3.w = rsqrt(r3.w);
  r4.xyz = r5.xyz * r3.www;
  r5.xyzw = _Mat3_BaseTexture.Sample(sampler_Mat3_BaseTexture, r2.xy).xyzw;
  r6.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r5.xyz;
  r2.x = dot(r6.xyz, float3(0.298999995,0.587000012,0.114));
  r5.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r5.xyz + r2.xxx;
  r5.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).zzz * r5.xyz + r6.xyz;
  r2.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r2.zw).xyzw;
  r6.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r2.xyz;
  r2.w = dot(r6.xyz, float3(0.298999995,0.587000012,0.114));
  r7.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r2.xyz + r2.www;
  r6.xyz = (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).xxx * r7.xyz + r6.xyz;
  r7.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).yyy;
  r8.xyzw = _Mat2_Mask_Variation.Sample(sampler_Mat2_Mask_Variation, r3.xy).xyzw;
  r2.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r2.xyz + -r7.xyz;
  r2.xyz = r8.xxx * r2.xyz;
  r2.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).xxx * r2.xyz + r7.xyz;
  r2.w = dot(r2.xyz, float3(0.298999995,0.587000012,0.114));
  r3.xyw = r2.www + -r2.xyz;
  r2.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).yyy * r3.xyw + r2.xyz;
  r2.xyz = r2.xyz + -r6.xyz;
  r2.xyz = r1.www * r2.xyz + r6.xyz;
  r2.xyz = r2.xyz + -r5.xyz;
  r2.xyz = r3.zzz * r2.xyz + r5.xyz;
  r2.w = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).x + -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r2.w = r1.w * r2.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r2.w = -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z + r2.w;
  r2.w = r3.z * r2.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z;
  r3.x = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r3.x = r8.x * r3.x + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r3.x = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + r3.x;
  r1.w = r1.w * r3.x + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z;
  r1.w = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y + r1.w;
  r1.w = r3.z * r1.w + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y;
  r3.xy = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xy * v5.yy;
  r3.xy = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xy * v5.xx + r3.xy;
  r3.xy = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xy * v5.zz + r3.xy;
  r3.xy = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xy + r3.xy;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r3.z = dot(r0.xyz, r5.xyz);
  r5.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v5.xyz;
  r3.w = dot(r5.xyz, r5.xyz);
  r3.w = sqrt(r3.w);
  r3.w = r3.w + -r3.z;
  r3.z = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.w + r3.z;
  r3.z = saturate(r3.z * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r3.w != 0) {
    r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v5.yyy;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v5.xxx + r5.xyz;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.zzz + r5.xyz;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r5.xyz;
    r5.xyz = r3.www ? r5.xyz : v5.xyz;
    r5.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r5.xyz;
    r5.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r5.xyz;
    r3.w = r5.y * 0.25 + 0.75;
    r4.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r5.x = max(r4.w, r3.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
  } else {
    r5.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v7.xy).xyzw;
  }
  r3.w = saturate(dot(r5.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r5.xy = v7.zw / v0.ww;
  r5.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r5.xy).xyzw;
  r3.z = saturate(r5.x + r3.z);
  r3.z = min(r3.z, r3.w);
  r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xy).xyzw;
  r3.x = r5.w * r3.z;
  r5.x = dot(v2.xyz, r4.xyz);
  r5.y = dot(v3.xyz, r4.xyz);
  r5.z = dot(v4.xyz, r4.xyz);
  r3.y = dot(r5.xyz, r5.xyz);
  r3.y = rsqrt(r3.y);
  r3.yzw = r5.xyz * r3.yyy;
  r4.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r3.xxx;
  r5.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r2.xyz;
  r5.xyz = r2.www * r5.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.w = -r2.w * 0.779083729 + 0.779083729;
  r2.xyz = r2.xyz * r2.www;
  r1.w = 1 + -r1.w;
  r0.xyz = r0.xyz * r0.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r3.yzw, r1.xyz);
  r1.x = saturate(dot(r3.yzw, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r1.y = saturate(dot(r3.yzw, r0.xyz));
  r0.x = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.xyz));
  r0.y = r0.x * r0.x;
  r0.y = dot(r0.yy, r1.ww);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r1.x;
  r1.z = r0.z * r0.z;
  r1.z = r1.z * r1.z;
  r0.z = r1.z * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.z = 1 + -abs(r0.w);
  r2.w = r1.z * r1.z;
  r2.w = r2.w * r2.w;
  r1.z = r2.w * r1.z;
  r0.y = r0.y * r1.z + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w * r1.w;
  r0.z = max(0.00200000009, r0.z);
  r1.z = 1 + -r0.z;
  r1.w = abs(r0.w) * r1.z + r0.z;
  r1.z = r1.x * r1.z + r0.z;
  r0.w = r1.z * abs(r0.w);
  r0.w = r1.x * r1.w + r0.w;
  r0.w = 9.99999975e-006 + r0.w;
  r0.w = 0.5 / r0.w;
  r0.z = r0.z * r0.z;
  r1.z = r1.y * r0.z + -r1.y;
  r1.y = r1.z * r1.y + 1;
  r0.z = 0.318309873 * r0.z;
  r1.y = r1.y * r1.y + 1.00000001e-007;
  r0.z = r0.z / r1.y;
  r0.z = r0.w * r0.z;
  r0.z = 3.14159274 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r1.xx;
  r0.w = dot(r5.xyz, r5.xyz);
  r0.w = cmp(r0.w != 0.000000);
  r0.w = r0.w ? 1.000000 : 0;
  r0.z = r0.z * r0.w;
  r1.xyz = r4.xyz * r0.yyy;
  r0.yzw = r0.zzz * r4.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r3.xyz = float3(1,1,1) + -r5.xyz;
  r3.xyz = r3.xyz * r0.xxx + r5.xyz;
  r0.xyz = r3.xyz * r0.yzw;
  r0.xyz = r2.xyz * r1.xyz + r0.xyz;
  r0.w = w2.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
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