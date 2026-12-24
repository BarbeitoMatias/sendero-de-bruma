#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Roughness
#define RECOVERED_UNIFORM__Mat1_Roughness
float _Mat1_Roughness;
#endif
#ifndef RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
#define RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
float4 _ShadowMapTexture_TexelSize;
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
#ifndef RECOVERED_UNIFORM__Mat1_BakedUV1
#define RECOVERED_UNIFORM__Mat1_BakedUV1
float _Mat1_BakedUV1;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_BaseColor
#define RECOVERED_UNIFORM__Mat2_BaseColor
float _Mat2_BaseColor;
#endif
#ifndef RECOVERED_UNIFORM__Mat2_Color
#define RECOVERED_UNIFORM__Mat2_Color
float4 _Mat2_Color;
#endif
#ifndef RECOVERED_UNIFORM__Mat1_Color
#define RECOVERED_UNIFORM__Mat1_Color
float4 _Mat1_Color;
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
#ifndef RECOVERED_UNIFORM__Mat1_BaseColor
#define RECOVERED_UNIFORM__Mat1_BaseColor
float _Mat1_BaseColor;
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
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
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
  r4.xy = v1.xy * (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).xy + (float4(_Tiling.x,_Tiling.y,_Offset.x,_Offset.y)).zw;
  r5.xyzw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).xxyy * r4.xyxy;
  r4.zw = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).zz * r4.xy;
  r6.xyzw = _T_VertexBlend_Mask.Sample(sampler_T_VertexBlend_Mask, r4.zw).xyzw;
  r1.w = v6.y + r6.x;
  r1.w = (float4(_Mat2_UV,_Mat1_UV,_VColor_G_Scale,_VColor_Power)).w * r1.w;
  r1.w = log2(r1.w);
  r1.w = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).x * r1.w;
  r1.w = exp2(r1.w);
  r1.w = min(1, r1.w);
  r1.w = -1 + r1.w;
  r1.w = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).y * r1.w + 1;
  r6.xyzw = _Mat2_Base_Normal.Sample(sampler_Mat2_Base_Normal, r5.xy).xyzw;
  r6.x = r6.x * r6.w;
  r6.xy = r6.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r6.xy, r6.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r6.z = sqrt(r2.w);
  r7.xyzw = _Mat1_Base_Normal.Sample(sampler_Mat1_Base_Normal, r5.zw).xyzw;
  r7.x = r7.x * r7.w;
  r7.xy = r7.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r7.xy, r7.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r7.z = sqrt(r2.w);
  r7.xyz = r7.xyz + -r6.xyz;
  r6.xyz = r1.www * r7.xyz + r6.xyz;
  r4.xy = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).zz * r4.xy;
  r4.xyzw = _BakedNormal.Sample(sampler_BakedNormal, r4.xy).xyzw;
  r4.x = r4.x * r4.w;
  r4.xy = r4.xy * float2(2,2) + float2(-1,-1);
  r2.w = dot(r4.xy, r4.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r2.w = sqrt(r2.w);
  r4.xy = r6.xy + r4.xy;
  r4.z = r6.z * r2.w;
  r2.w = dot(r4.xyz, r4.xyz);
  r2.w = rsqrt(r2.w);
  r4.xyz = r4.xyz * r2.www;
  r6.xyzw = _Mat2_BaseTexture.Sample(sampler_Mat2_BaseTexture, r5.xy).xyzw;
  r6.xyz = (float4(_Mat2_Color.x,_Mat2_Color.y,_Mat2_Color.z,_Mat2_Color.w)).xyz * r6.xyz;
  r5.xyzw = _Mat1_BaseTexture.Sample(sampler_Mat1_BaseTexture, r5.zw).xyzw;
  r5.xyz = (float4(_Mat1_Color.x,_Mat1_Color.y,_Mat1_Color.z,_Mat1_Color.w)).xyz * r5.xyz;
  r6.xyz = (float4(_VColor_Details,_Worn_Level,_Mat1_BakedUV1,_Mat2_BaseColor)).www * r6.xyz;
  r5.xyz = (float4(_Mat1_BaseColor,0.0,0.0,0.0)).xxx * r5.xyz + -r6.xyz;
  r5.xyz = r1.www * r5.xyz + r6.xyz;
  r6.xy = (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).yw + -(float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).xz;
  r6.xy = r1.ww * r6.xy + (float4(_Mat2_Metallic,_Mat1_Metallic,_Mat2_Roughness,_Mat1_Roughness)).xz;
  r7.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v5.yyyy;
  r7.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v5.xxxx + r7.xyzw;
  r7.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v5.zzzz + r7.xyzw;
  r7.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r7.xyzw;
  r8.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r8.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r8.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r8.xyz);
  r2.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + v5.xyz;
  r2.x = dot(r2.xyz, r2.xyz);
  r2.x = sqrt(r2.x);
  r2.x = r2.x + -r1.w;
  r1.w = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r2.x + r1.w;
  r1.w = saturate(r1.w * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v5.yyy;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v5.xxx + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v5.zzz + r2.yzw;
    r2.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r2.yzw;
    r2.xyz = r2.xxx ? r2.yzw : v5.xyz;
    r2.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.xyz;
    r2.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.xyz;
    r2.y = r2.y * 0.25 + 0.75;
    r3.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r2.x = max(r3.w, r2.y);
    r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
  } else {
    r2.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v8.xy).xyzw;
  }
  r2.x = saturate(dot(r2.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r2.y = cmp(r1.w < 0.99000001);
  if (r2.y != 0) {
    r8.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v5.yyyy;
    r8.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v5.xxxx + r8.xyzw;
    r8.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v5.zzzz + r8.xyzw;
    r8.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r8.xyzw;
    r2.yzw = r8.xyz / r8.www;
    r6.zw = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r6.zw = floor(r6.zw);
    r2.yz = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r6.zw;
    r8.xyzw = float4(0.5,1,0.5,1) + r2.yyzz;
    r9.xw = r8.xz * r8.xz;
    r8.xz = r9.xw * float2(0.5,0.5) + -r2.yz;
    r10.xy = float2(1,1) + -r2.yz;
    r10.zw = min(float2(0,0), r2.yz);
    r10.xy = -r10.zw * r10.zw + r10.xy;
    r2.yz = max(float2(0,0), r2.yz);
    r2.yz = -r2.yz * r2.yz + r8.yw;
    r11.x = r8.x;
    r11.y = r10.x;
    r11.z = r2.y;
    r11.w = r9.x;
    r11.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r11.xyzw;
    r9.x = r8.z;
    r9.y = r10.y;
    r9.z = r2.z;
    r8.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r9.xyzw;
    r9.xyzw = r11.xzxz + r11.ywyw;
    r10.xyzw = r8.xxzz + r8.yyww;
    r2.yz = r11.yw / r9.zw;
    r2.yz = float2(-1.5,0.5) + r2.yz;
    r8.xy = r8.yw / r10.yw;
    r8.xy = float2(-1.5,0.5) + r8.xy;
    r11.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r2.yz;
    r11.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r8.xy;
    r8.xyzw = r10.xyzw * r9.xyzw;
    r9.xyzw = r6.zwzw * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r11.xzyz;
    r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.xy, r2.w).x;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.zw, r2.w).x;
    r2.z = r8.y * r2.z;
    r2.y = r8.x * r2.y + r2.z;
    r9.xyzw = r6.zwzw * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r11.xwyw;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.xy, r2.w).x;
    r2.y = r8.z * r2.z + r2.y;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r9.zw, r2.w).x;
    r2.y = r8.w * r2.z + r2.y;
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = cmp(0 < r7.z);
  r2.x = r2.x ? 1.000000 : 0;
  r2.yz = r7.xy / r7.ww;
  r2.yz = float2(0.5,0.5) + r2.yz;
  r8.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
  r2.x = r8.w * r2.x;
  r2.y = dot(r7.xyz, r7.xyz);
  r7.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
  r2.x = r7.x * r2.x;
  r1.w = r2.x * r1.w;
  r2.x = dot(v2.xyz, r4.xyz);
  r2.y = dot(v3.xyz, r4.xyz);
  r2.z = dot(v4.xyz, r4.xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  r2.xyz = r2.xyz * r2.www;
  r4.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r7.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r5.xyz;
  r7.xyz = r6.xxx * r7.xyz + float3(0.220916301,0.220916301,0.220916301);
  r1.w = -r6.x * 0.779083729 + 0.779083729;
  r5.xyz = r5.xyz * r1.www;
  r1.w = 1 + -r6.y;
  r0.xyz = r0.xyz * r0.www + r3.xyz;
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = max(0.00100000005, r0.w);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r0.w = dot(r2.xyz, r3.xyz);
  r2.w = saturate(dot(r2.xyz, r1.xyz));
  r2.x = saturate(dot(r2.xyz, r0.xyz));
  r0.x = saturate(dot(r1.xyz, r0.xyz));
  r0.y = r0.x * r0.x;
  r0.y = dot(r0.yy, r1.ww);
  r0.y = -0.5 + r0.y;
  r0.z = 1 + -r2.w;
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
  r1.x = r2.w * r1.x + r0.z;
  r0.w = r1.x * abs(r0.w);
  r0.w = r2.w * r1.y + r0.w;
  r0.w = 9.99999975e-006 + r0.w;
  r0.w = 0.5 / r0.w;
  r0.z = r0.z * r0.z;
  r1.x = r2.x * r0.z + -r2.x;
  r1.x = r1.x * r2.x + 1;
  r0.z = 0.318309873 * r0.z;
  r1.x = r1.x * r1.x + 1.00000001e-007;
  r0.z = r0.z / r1.x;
  r0.z = r0.w * r0.z;
  r0.z = 3.14159274 * r0.z;
  r0.z = max(9.99999975e-005, r0.z);
  r0.z = sqrt(r0.z);
  r0.yz = r0.yz * r2.ww;
  r0.w = dot(r7.xyz, r7.xyz);
  r0.w = cmp(r0.w != 0.000000);
  r0.w = r0.w ? 1.000000 : 0;
  r0.z = r0.z * r0.w;
  r1.xyz = r4.xyz * r0.yyy;
  r0.yzw = r0.zzz * r4.xyz;
  r0.x = 1 + -r0.x;
  r1.w = r0.x * r0.x;
  r1.w = r1.w * r1.w;
  r0.x = r1.w * r0.x;
  r2.xyz = float3(1,1,1) + -r7.xyz;
  r2.xyz = r2.xyz * r0.xxx + r7.xyz;
  r0.xyz = r2.xyz * r0.yzw;
  r0.xyz = r5.xyz * r1.xyz + r0.xyz;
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