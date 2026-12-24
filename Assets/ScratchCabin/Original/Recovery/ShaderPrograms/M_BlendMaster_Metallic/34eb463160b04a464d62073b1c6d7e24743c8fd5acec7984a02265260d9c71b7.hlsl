#ifndef RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
#define RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
float4 _ShadowMapTexture_TexelSize;
#endif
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
#ifndef RECOVERED_UNIFORM_unity_WorldToShadow
#define RECOVERED_UNIFORM_unity_WorldToShadow
float4x4 unity_WorldToShadow[4];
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
  float2 v1 : TEXCOORD0,
  float w1 : TEXCOORD7,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float3 v5 : TEXCOORD4,
  float4 v6 : COLOR0,
  float4 v7 : TEXCOORD5,
  float4 v8 : TEXCOORD6,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz + -v5.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r1.xyz = r0.xyz * r0.www;
  r2.xyz = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -v5.xyz;
  r1.w = dot(r2.xyz, r2.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r2.xyz * r1.www;
  r4.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).xxyy * v1.xyxy;
  r5.xyzw = (float4(_Mat3_UV,_Mat2_UV,_Mat1_UV,_VColor_G_Scale)).zzww * v1.xyxy;
  r6.xyzw = _Blend_Mask_G.Sample(sampler_Blend_Mask_G, r5.zw).xyzw;
  r1.w = v6.y * r6.x + v6.y;
  r1.w = -1 + r1.w;
  r1.w = saturate((float4(_Global_G,_VColor_R_Scale,0.0,0.0)).x * r1.w + 1);
  r6.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r4.zw).xyzw;
  r6.x = r6.x * r6.w;
  r6.xy = r6.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r6.xy, r6.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r6.z = sqrt(r2.w);
  r7.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r5.xy).xyzw;
  r7.x = r7.x * r7.w;
  r7.xy = r7.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r7.xy, r7.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r7.z = sqrt(r2.w);
  r7.xyz = r7.xyz + -r6.xyz;
  r6.xyz = r1.www * r7.xyz + r6.xyz;
  r5.zw = v1.xy * (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).xy + (float4(_BlendDetail_R_ST.x,_BlendDetail_R_ST.y,_BlendDetail_R_ST.z,_BlendDetail_R_ST.w)).zw;
  r7.xy = (float4(_Global_G,_VColor_R_Scale,0.0,0.0)).yy * v1.xy;
  r7.xyzw = _BlendMask_R.Sample(sampler_BlendMask_R, r7.xy).xyzw;
  r8.xyzw = _BlendDetail_R.Sample(sampler_BlendDetail_R, r5.zw).xyzw;
  r2.w = r8.x + r7.y;
  r2.w = log2(r2.w);
  r2.w = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).x * r2.w;
  r2.w = exp2(r2.w);
  r2.w = v6.x * r2.w + v6.x;
  r2.w = log2(r2.w);
  r2.w = (float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).y * r2.w;
  r2.w = exp2(r2.w);
  r2.w = min(1, r2.w);
  r2.w = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).z * r2.w);
  r7.xyzw = _Mat3_Base_Normal.Sample(sampler_Mat3_Base_Normal, r4.xy).xyzw;
  r7.x = r7.x * r7.w;
  r7.xy = r7.xy * float2(2,2) + float2(-1,-1);
  r3.w = dot(r7.xy, r7.xy);
  r3.w = min(1, r3.w);
  r3.w = 1 + -r3.w;
  r7.z = sqrt(r3.w);
  r6.xyz = -r7.xyz + r6.xyz;
  r6.xyz = r2.www * r6.xyz + r7.xyz;
  r7.xyz = ddy(v5.zxy);
  r8.z = v4.z;
  r8.x = v2.z;
  r8.y = v3.z;
  r9.xyz = r8.yzx * r7.xyz;
  r7.xyz = r7.zxy * r8.zxy + -r9.xyz;
  r9.xyz = ddx(v5.yzx);
  r3.w = dot(r7.yzx, r9.xyz);
  r5.z = saturate((float4(_Detail_Fallof_R,_Detail_Sharp_R,_Global_R,_Normal_Power)).w * r1.w);
  r5.w = ddx(r5.z);
  r5.z = ddy(r5.z);
  r6.w = cmp(0 < r3.w);
  r7.w = cmp(r3.w == 0.000000);
  r8.w = cmp(r3.w < 0);
  r8.w = r8.w ? -1.000000 : 0;
  r7.w = r7.w ? 0 : r8.w;
  r6.w = r6.w ? 1 : r7.w;
  r10.xyz = r9.xyz * r8.zxy;
  r9.xyz = r8.yzx * r9.yzx + -r10.xyz;
  r9.xyz = r9.xyz * r5.zzz;
  r7.xyz = r5.www * r7.xyz + r9.xyz;
  r7.xyz = r7.xyz * r6.www;
  r7.xyz = abs(r3.www) * r8.xyz + -r7.xyz;
  r3.w = dot(r7.xyz, r7.xyz);
  r3.w = rsqrt(r3.w);
  r7.xyz = r7.xyz * r3.www;
  r9.x = v2.x;
  r9.y = v3.x;
  r9.z = v4.x;
  r9.x = dot(r9.xyz, r7.xyz);
  r10.x = v2.y;
  r10.y = v3.y;
  r10.z = v4.y;
  r9.y = dot(r10.xyz, r7.xyz);
  r3.w = dot(r8.xyz, r7.xyz);
  r7.xy = r9.xy + r6.xy;
  r7.z = r6.z * r3.w;
  r3.w = dot(r7.xyz, r7.xyz);
  r3.w = rsqrt(r3.w);
  r6.xyz = r7.xyz * r3.www;
  r7.xyzw = _Mat3_BaseTexture.Sample(sampler_Mat3_BaseTexture, r4.xy).xyzw;
  r8.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r7.xyz;
  r3.w = dot(r8.xyz, float3(0.298999995,0.587000012,0.114));
  r7.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).yyy * r7.xyz + r3.www;
  r7.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).zzz * r7.xyz + r8.xyz;
  r4.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r4.zw).xyzw;
  r8.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r4.xyz;
  r3.w = dot(r8.xyz, float3(0.298999995,0.587000012,0.114));
  r9.xyz = -(float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r4.xyz + r3.www;
  r8.xyz = (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).xxx * r9.xyz + r8.xyz;
  r9.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * (float4(_Mat2_Desaturation,_Mat1_BaseColor,0.0,0.0)).yyy;
  r5.xyzw = _Mat2_Mask_Variation.Sample(sampler_Mat2_Mask_Variation, r5.xy).xyzw;
  r4.xyz = (float4(0.0,_Mat3_BaseColor,_Mat3_Desaturation,_Mat2_BaseColor)).www * r4.xyz + -r9.xyz;
  r4.xyz = r5.xxx * r4.xyz;
  r4.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).xxx * r4.xyz + r9.xyz;
  r3.w = dot(r4.xyz, float3(0.298999995,0.587000012,0.114));
  r5.yzw = r3.www + -r4.xyz;
  r4.xyz = (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).yyy * r5.yzw + r4.xyz;
  r4.xyz = r4.xyz + -r8.xyz;
  r4.xyz = r1.www * r4.xyz + r8.xyz;
  r4.xyz = r4.xyz + -r7.xyz;
  r4.xyz = r2.www * r4.xyz + r7.xyz;
  r3.w = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).x + -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r3.w = r1.w * r3.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).w;
  r3.w = -(float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z + r3.w;
  r3.w = r2.w * r3.w + (float4(_Mat1_TextureDetails,_Mat1_Desaturation,_Mat3_Metallic,_Mat2_Metallic)).z;
  r4.w = (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r4.w = r5.x * r4.w + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).w;
  r4.w = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z + r4.w;
  r1.w = r1.w * r4.w + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).z;
  r1.w = -(float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y + r1.w;
  r1.w = r2.w * r1.w + (float4(_Mat1_Metallic,_Mat3_Roughness,_Mat2_Roughness,_Mat1_Roughness)).y;
  r5.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v5.yyyy;
  r5.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v5.xxxx + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v5.zzzz + r5.xyzw;
  r5.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r5.xyzw;
  r7.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r7.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r7.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r2.x = dot(r2.xyz, r7.xyz);
  r2.yzw = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v5.xyz;
  r2.y = dot(r2.yzw, r2.yzw);
  r2.y = sqrt(r2.y);
  r2.y = r2.y + -r2.x;
  r2.x = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.y + r2.x;
  r2.x = saturate(r2.x * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.y != 0) {
    r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v5.yyy;
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v5.xxx + r7.xyz;
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.zzz + r7.xyz;
    r7.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r7.xyz;
    r2.yzw = r2.yyy ? r7.xyz : v5.xyz;
    r2.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.yzw;
    r7.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.yzw;
    r2.y = r7.y * 0.25 + 0.75;
    r2.z = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r7.x = max(r2.y, r2.z);
    r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r7.xzw).xyzw;
  } else {
    r7.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v8.xy).xyzw;
  }
  r2.y = saturate(dot(r7.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.z = cmp(r2.x < 0.99000001);
  if (r2.z != 0) {
    r7.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v5.yyyy;
    r7.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v5.xxxx + r7.xyzw;
    r7.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v5.zzzz + r7.xyzw;
    r7.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r7.xyzw;
    r7.xyz = r7.xyz / r7.www;
    r2.zw = r7.xy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r2.zw = floor(r2.zw);
    r7.xy = r7.xy * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r2.zw;
    r8.xyzw = float4(0.5,1,0.5,1) + r7.xxyy;
    r9.xw = r8.xz * r8.xz;
    r8.xz = r9.xw * float2(0.5,0.5) + -r7.xy;
    r10.xy = float2(1,1) + -r7.xy;
    r10.zw = min(float2(0,0), r7.xy);
    r10.xy = -r10.zw * r10.zw + r10.xy;
    r7.xy = max(float2(0,0), r7.xy);
    r7.xy = -r7.xy * r7.xy + r8.yw;
    r11.x = r8.x;
    r11.y = r10.x;
    r11.z = r7.x;
    r11.w = r9.x;
    r11.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r11.xyzw;
    r9.x = r8.z;
    r9.y = r10.y;
    r9.z = r7.y;
    r8.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r9.xyzw;
    r9.xyzw = r11.xzxz + r11.ywyw;
    r10.xyzw = r8.xxzz + r8.yyww;
    r7.xy = r11.yw / r9.zw;
    r7.xy = float2(-1.5,0.5) + r7.xy;
    r8.xy = r8.yw / r10.yw;
    r8.xy = float2(-1.5,0.5) + r8.xy;
    r11.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r7.xy;
    r11.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r8.xy;
    r8.xyzw = r10.xyzw * r9.xyzw;
    r9.xyzw = r2.zwzw * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r11.xzyz;
    r4.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.xy, r7.z).x;
    r6.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.zw, r7.z).x;
    r6.w = r8.y * r6.w;
    r4.w = r8.x * r4.w + r6.w;
    r9.xyzw = r2.zwzw * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r11.xwyw;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.xy, r7.z).x;
    r2.z = r8.z * r2.z + r4.w;
    r2.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.zw, r7.z).x;
    r2.z = r8.w * r2.w + r2.z;
    r2.w = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.z = r2.z * r2.w + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.z = 1;
  }
  r2.y = r2.y + -r2.z;
  r2.x = r2.x * r2.y + r2.z;
  r2.y = cmp(0 < r5.z);
  r2.y = r2.y ? 1.000000 : 0;
  r2.zw = r5.xy / r5.ww;
  r2.zw = float2(0.5,0.5) + r2.zw;
  r7.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.zw).xyzw;
  r2.y = r7.w * r2.y;
  r2.z = dot(r5.xyz, r5.xyz);
  r5.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.zz).xyzw;
  r2.y = r5.x * r2.y;
  r2.x = r2.y * r2.x;
  r5.x = dot(v2.xyz, r6.xyz);
  r5.y = dot(v3.xyz, r6.xyz);
  r5.z = dot(v4.xyz, r6.xyz);
  r2.y = dot(r5.xyz, r5.xyz);
  r2.y = rsqrt(r2.y);
  r2.yzw = r5.xyz * r2.yyy;
  r5.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r2.xxx;
  r6.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r4.xyz;
  r6.xyz = r3.www * r6.xyz + float3(0.220916301,0.220916301,0.220916301);
  r2.x = -r3.w * 0.779083729 + 0.779083729;
  r4.xyz = r4.xyz * r2.xxx;
  r1.w = 1 + -r1.w;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.yzw, r3.xyz);
  r2.x = saturate(dot(r2.yzw, r1.xyz));
  r2.y = saturate(dot(r2.yzw, r0.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = r0.x * r0.x;
  r0.y = dot(r0.yy, r1.ww);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r2.x;
  r1.x = r0.z * r0.z;
  r1.x = r1.x * r1.x;
  r0.z = r1.x * r0.z;
  r0.z = r0.y * r0.z + 1;
  r1.x = 1 + -abs(r0.w);
  r1.y = r1.x * r1.x;
  r1.y = r1.y * r1.y;
  r1.x = r1.y * r1.x;
  r0.y = r0.y * r1.x + 1;
  r0.y = r0.z * r0.y;
  r0.z = r1.w * r1.w;
  r0.z = max(0.00200000009, r0.z);
  r1.x = 1 + -r0.z;
  r1.y = abs(r0.w) * r1.x + r0.z;
  r1.x = r2.x * r1.x + r0.z;
  r0.w = r1.x * abs(r0.w);
  r0.w = r2.x * r1.y + r0.w;
  r0.w = 9.99999975e-006 + r0.w;
  r0.w = 0.5 / r0.w;
  r0.z = r0.z * r0.z;
  r1.x = r2.y * r0.z + -r2.y;
  r1.x = r1.x * r2.y + 1;
  r0.z = 0.318309873 * r0.z;
  r1.x = r1.x * r1.x + 1.00000001e-007;
  r0.z = r0.z / r1.x;
  r0.z = r0.w * r0.z;
  r0.z = 3.14159274 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r2.xx;
  r0.w = dot(r6.xyz, r6.xyz);
  r0.w = cmp(r0.w != 0.000000);
  r0.w = r0.w ? 1.000000 : 0;
  r0.z = r0.z * r0.w;
  r1.xyz = r5.xyz * r0.yyy;
  r0.yzw = r0.zzz * r5.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r2.xyz = float3(1,1,1) + -r6.xyz;
  r2.xyz = r2.xyz * r0.xxx + r6.xyz;
  r0.xyz = r2.xyz * r0.yzw;
  r0.xyz = r4.xyz * r1.xyz + r0.xyz;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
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