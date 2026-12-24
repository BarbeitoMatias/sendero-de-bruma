#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
#endif
#ifndef RECOVERED_UNIFORM__Cutoff
#define RECOVERED_UNIFORM__Cutoff
float _Cutoff;
#endif
#ifndef RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
#define RECOVERED_UNIFORM__ShadowMapTexture_TexelSize
float4 _ShadowMapTexture_TexelSize;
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
#ifndef RECOVERED_UNIFORM_unity_LODFade
#define RECOVERED_UNIFORM_unity_LODFade
float4 unity_LODFade;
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
  uint v9 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13;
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
  r4.xy = v1.xy * (float4(_Normal_ST.x,_Normal_ST.y,_Normal_ST.z,_Normal_ST.w)).xy + (float4(_Normal_ST.x,_Normal_ST.y,_Normal_ST.z,_Normal_ST.w)).zw;
  r4.xyzw = _Normal.Sample(sampler_Normal, r4.xy).xyzw;
  r4.x = r4.x * r4.w;
  r4.xy = r4.xy * float2(2,2) + float2(-1,-1);
  r1.w = dot(r4.xy, r4.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r4.z = sqrt(r1.w);
  r4.w = -r4.z;
  r4.xyz = v9 ? r4.xyz : r4.xyw;
  r5.xy = v1.xy * (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).xy + (float4(_MainTex_ST.x,_MainTex_ST.y,_MainTex_ST.z,_MainTex_ST.w)).zw;
  r5.xyzw = _MainTex.Sample(sampler_MainTex, r5.xy).xyzw;
  r6.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r5.xyz;
  r7.xy = v1.xy * (float4(_Metallic_ST.x,_Metallic_ST.y,_Metallic_ST.z,_Metallic_ST.w)).xy + (float4(_Metallic_ST.x,_Metallic_ST.y,_Metallic_ST.z,_Metallic_ST.w)).zw;
  r7.xyzw = _Metallic.Sample(sampler_Metallic, r7.xy).xyzw;
  r7.yz = v1.xy * (float4(_Occlusion_ST.x,_Occlusion_ST.y,_Occlusion_ST.z,_Occlusion_ST.w)).xy + (float4(_Occlusion_ST.x,_Occlusion_ST.y,_Occlusion_ST.z,_Occlusion_ST.w)).zw;
  r8.xyzw = _Occlusion.Sample(sampler_Occlusion, r7.yz).xyzw;
  r8.xyz = r8.xxx * r6.xyz;
  r8.xyz = v6.xxx * r8.xyz;
  r1.w = -(float4(0.0,0.0,_Cutoff,0.0)).z + r5.w;
  r1.w = cmp(r1.w < 0);
  if (r1.w != 0) discard;
  r7.yz = float2(0.25,0.25) * v0.xy;
  r9.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r7.yz).xyzw;
  r1.w = cmp(0 < (float4(unity_LODFade.x,unity_LODFade.y,unity_LODFade.z,unity_LODFade.w)).x);
  r1.w = r1.w ? 1 : -1;
  r1.w = -r9.w * r1.w + (float4(unity_LODFade.x,unity_LODFade.y,unity_LODFade.z,unity_LODFade.w)).x;
  r1.w = cmp(r1.w < 0);
  if (r1.w != 0) discard;
  r9.xyzw = (float4(unity_WorldToLight[0][1],unity_WorldToLight[1][1],unity_WorldToLight[2][1],unity_WorldToLight[3][1])).xyzw * v5.yyyy;
  r9.xyzw = (float4(unity_WorldToLight[0][0],unity_WorldToLight[1][0],unity_WorldToLight[2][0],unity_WorldToLight[3][0])).xyzw * v5.xxxx + r9.xyzw;
  r9.xyzw = (float4(unity_WorldToLight[0][2],unity_WorldToLight[1][2],unity_WorldToLight[2][2],unity_WorldToLight[3][2])).xyzw * v5.zzzz + r9.xyzw;
  r9.xyzw = (float4(unity_WorldToLight[0][3],unity_WorldToLight[1][3],unity_WorldToLight[2][3],unity_WorldToLight[3][3])).xyzw + r9.xyzw;
  r10.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r10.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r10.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r1.w = dot(r2.xyz, r10.xyz);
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
    r10.xyzw = (float4(unity_WorldToShadow[0][0][1],unity_WorldToShadow[0][1][1],unity_WorldToShadow[0][2][1],unity_WorldToShadow[0][3][1])).xyzw * v5.yyyy;
    r10.xyzw = (float4(unity_WorldToShadow[0][0][0],unity_WorldToShadow[0][1][0],unity_WorldToShadow[0][2][0],unity_WorldToShadow[0][3][0])).xyzw * v5.xxxx + r10.xyzw;
    r10.xyzw = (float4(unity_WorldToShadow[0][0][2],unity_WorldToShadow[0][1][2],unity_WorldToShadow[0][2][2],unity_WorldToShadow[0][3][2])).xyzw * v5.zzzz + r10.xyzw;
    r10.xyzw = (float4(unity_WorldToShadow[0][0][3],unity_WorldToShadow[0][1][3],unity_WorldToShadow[0][2][3],unity_WorldToShadow[0][3][3])).xyzw + r10.xyzw;
    r2.yzw = r10.xyz / r10.www;
    r7.yz = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + float2(0.5,0.5);
    r7.yz = floor(r7.yz);
    r2.yz = r2.yz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).zw + -r7.yz;
    r10.xyzw = float4(0.5,1,0.5,1) + r2.yyzz;
    r11.xw = r10.xz * r10.xz;
    r10.xz = r11.xw * float2(0.5,0.5) + -r2.yz;
    r12.xy = float2(1,1) + -r2.yz;
    r12.zw = min(float2(0,0), r2.yz);
    r12.xy = -r12.zw * r12.zw + r12.xy;
    r2.yz = max(float2(0,0), r2.yz);
    r2.yz = -r2.yz * r2.yz + r10.yw;
    r13.x = r10.x;
    r13.y = r12.x;
    r13.z = r2.y;
    r13.w = r11.x;
    r13.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r13.xyzw;
    r11.x = r10.z;
    r11.y = r12.y;
    r11.z = r2.z;
    r10.xyzw = float4(0.444440007,0.444440007,0.444440007,0.222220004) * r11.xyzw;
    r11.xyzw = r13.xzxz + r13.ywyw;
    r12.xyzw = r10.xxzz + r10.yyww;
    r2.yz = r13.yw / r11.zw;
    r2.yz = float2(-1.5,0.5) + r2.yz;
    r10.xy = r10.yw / r12.yw;
    r10.xy = float2(-1.5,0.5) + r10.xy;
    r13.xy = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xx * r2.yz;
    r13.zw = (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).yy * r10.xy;
    r10.xyzw = r12.xyzw * r11.xyzw;
    r11.xyzw = r7.yzyz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r13.xzyz;
    r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r11.xy, r2.w).x;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r11.zw, r2.w).x;
    r2.z = r10.y * r2.z;
    r2.y = r10.x * r2.y + r2.z;
    r11.xyzw = r7.yzyz * (float4(_ShadowMapTexture_TexelSize.x,_ShadowMapTexture_TexelSize.y,_ShadowMapTexture_TexelSize.z,_ShadowMapTexture_TexelSize.w)).xyxy + r13.xwyw;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r11.xy, r2.w).x;
    r2.y = r10.z * r2.z + r2.y;
    r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r11.zw, r2.w).x;
    r2.y = r10.w * r2.z + r2.y;
    r2.z = 1 + -(float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
    r2.y = r2.y * r2.z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).x;
  } else {
    r2.y = 1;
  }
  r2.x = r2.x + -r2.y;
  r1.w = r1.w * r2.x + r2.y;
  r2.x = cmp(0 < r9.z);
  r2.x = r2.x ? 1.000000 : 0;
  r2.yz = r9.xy / r9.ww;
  r2.yz = float2(0.5,0.5) + r2.yz;
  r10.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
  r2.x = r10.w * r2.x;
  r2.y = dot(r9.xyz, r9.xyz);
  r9.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
  r2.x = r9.x * r2.x;
  r1.w = r2.x * r1.w;
  r2.x = dot(v2.xyz, r4.xyz);
  r2.y = dot(v3.xyz, r4.xyz);
  r2.z = dot(v4.xyz, r4.xyz);
  r2.w = dot(r2.xyz, r2.xyz);
  r2.w = rsqrt(r2.w);
  r2.xyz = r2.xyz * r2.www;
  r4.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r1.www;
  r9.xyz = r2.xyz * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).yyy + r1.xyz;
  r1.w = saturate(dot(r3.xyz, -r9.xyz));
  r1.w = log2(r1.w);
  r1.w = (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).z * r1.w;
  r1.w = exp2(r1.w);
  r1.w = (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).w * r1.w;
  r9.xyz = r4.xyz * r1.www;
  r8.xyz = r9.xyz * r8.xyz;
  r8.xyz = r8.xyz * r6.xyz;
  r5.xyz = (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz * r5.xyz + float3(-0.220916301,-0.220916301,-0.220916301);
  r5.xyz = r7.xxx * r5.xyz + float3(0.220916301,0.220916301,0.220916301);
  r1.w = -r7.x * 0.779083729 + 0.779083729;
  r6.xyz = r6.xyz * r1.www;
  r1.w = -r7.w * (float4(_Smoothness,0.0,0.0,0.0)).x + 1;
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
  r2.xyz = float3(1,1,1) + -r5.xyz;
  r2.xyz = r2.xyz * r0.xxx + r5.xyz;
  r0.xyz = r2.xyz * r0.yzw;
  r0.xyz = r6.xyz * r1.xyz + r0.xyz;
  r0.xyz = r8.xyz * (float4(_Translucency,_TransNormalDistortion,_TransScattering,_TransDirect)).xxx + r0.xyz;
  o0.w = 1;
  r0.w = w1.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).y * r0.w;
  r0.w = exp2(-r0.w);
  r0.w = min(1, r0.w);
  o0.xyz = r0.www * r0.xyz;
  return;
}