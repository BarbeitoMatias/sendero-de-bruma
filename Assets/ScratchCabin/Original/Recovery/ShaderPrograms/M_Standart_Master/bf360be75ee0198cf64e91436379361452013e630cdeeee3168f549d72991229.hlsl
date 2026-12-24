#ifndef RECOVERED_UNIFORM__UV
#define RECOVERED_UNIFORM__UV
float _UV;
#endif
#ifndef RECOVERED_UNIFORM__Brightness
#define RECOVERED_UNIFORM__Brightness
float _Brightness;
#endif
#ifndef RECOVERED_UNIFORM__Contrast
#define RECOVERED_UNIFORM__Contrast
float _Contrast;
#endif
#ifndef RECOVERED_UNIFORM__Desaturation
#define RECOVERED_UNIFORM__Desaturation
float _Desaturation;
#endif
#ifndef RECOVERED_UNIFORM__Roughness
#define RECOVERED_UNIFORM__Roughness
float _Roughness;
#endif
#ifndef RECOVERED_UNIFORM__Metallic
#define RECOVERED_UNIFORM__Metallic
float _Metallic;
#endif
#ifndef RECOVERED_UNIFORM__Color
#define RECOVERED_UNIFORM__Color
float4 _Color;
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
#ifndef RECOVERED_UNIFORM_unity_ProbesOcclusion
#define RECOVERED_UNIFORM_unity_ProbesOcclusion
float4 unity_ProbesOcclusion;
#endif
#ifndef RECOVERED_UNIFORM_unity_LODFade
#define RECOVERED_UNIFORM_unity_LODFade
float4 unity_LODFade;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_0
#define RECOVERED_DECL_Material_Texture2D_0
Texture2D<float4> Material_Texture2D_0;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_0
#define RECOVERED_DECL_samplerMaterial_Texture2D_0
SamplerState samplerMaterial_Texture2D_0;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_1
#define RECOVERED_DECL_Material_Texture2D_1
Texture2D<float4> Material_Texture2D_1;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_1
#define RECOVERED_DECL_samplerMaterial_Texture2D_1
SamplerState samplerMaterial_Texture2D_1;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_4
#define RECOVERED_DECL_Material_Texture2D_4
Texture2D<float4> Material_Texture2D_4;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_4
#define RECOVERED_DECL_samplerMaterial_Texture2D_4
SamplerState samplerMaterial_Texture2D_4;
#endif
#ifndef RECOVERED_DECL_Material_Texture2D_3
#define RECOVERED_DECL_Material_Texture2D_3
Texture2D<float4> Material_Texture2D_3;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_3
#define RECOVERED_DECL_samplerMaterial_Texture2D_3
SamplerState samplerMaterial_Texture2D_3;
#endif
#ifndef RECOVERED_DECL_unity_DitherMask
#define RECOVERED_DECL_unity_DitherMask
Texture2D<float4> unity_DitherMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_DitherMask
#define RECOVERED_DECL_samplerunity_DitherMask
SamplerState samplerunity_DitherMask;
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
  float4 v5 : TEXCOORD5,
  float3 v6 : TEXCOORD6,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3,r4,r5;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = (float4(_UV,0.0,0.0,0.0)).xx * v1.xy;
  r1.xyzw = Material_Texture2D_0.Sample(samplerMaterial_Texture2D_0, r0.xy).xyzw;
  r1.x = r1.x * r1.w;
  r1.xy = r1.xy * float2(2,2) + float2(-1,-1);
  r0.z = dot(r1.xy, r1.xy);
  r0.z = min(1, r0.z);
  r0.z = 1 + -r0.z;
  r1.z = sqrt(r0.z);
  r2.xyzw = Material_Texture2D_1.Sample(samplerMaterial_Texture2D_1, r0.xy).xyzw;
  r3.xyzw = Material_Texture2D_4.Sample(samplerMaterial_Texture2D_4, r0.xy).xyzw;
  r3.yzw = r2.xyz * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz + -r2.xyz;
  r2.xyz = r3.xxx * r3.yzw + r2.xyz;
  r2.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).xxx * r2.xyz;
  r2.xyz = log2(r2.xyz);
  r2.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).yyy * r2.xyz;
  r2.xyz = exp2(r2.xyz);
  r0.z = dot(r2.xyz, float3(0.298999995,0.587000012,0.114));
  r3.xyz = r0.zzz + -r2.xyz;
  r2.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).zzz * r3.xyz + r2.xyz;
  r0.xyzw = Material_Texture2D_3.Sample(samplerMaterial_Texture2D_3, r0.xy).xyzw;
  r0.x = 1 + -r0.x;
  o1.w = (float4(_Roughness,0.0,0.0,0.0)).x * r0.x;
  r0.xy = float2(0.25,0.25) * v0.xy;
  r0.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r0.xy).xyzw;
  r0.x = cmp(0 < (float4(unity_LODFade.x,unity_LODFade.y,unity_LODFade.z,unity_LODFade.w)).x);
  r0.x = r0.x ? 1 : -1;
  r0.x = -r0.w * r0.x + (float4(unity_LODFade.x,unity_LODFade.y,unity_LODFade.z,unity_LODFade.w)).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.x = dot(v2.xyz, r1.xyz);
  r0.y = dot(v3.xyz, r1.xyz);
  r0.z = dot(v4.xyz, r1.xyz);
  r0.w = dot(r0.xyz, r0.xyz);
  r0.w = rsqrt(r0.w);
  r0.xyz = r0.xyz * r0.www;
  r1.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r1.x != 0) {
    r1.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r4.y = v2.w;
    r4.z = v3.w;
    r4.w = v4.w;
    r1.yzw = r1.yyy ? r3.xyz : r4.yzw;
    r1.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r1.yzw;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r1.yzw;
    r1.y = 0.25 * r3.y;
    r1.z = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r1.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r1.y = max(r1.y, r1.z);
    r3.x = min(r1.y, r1.w);
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
    r1.yzw = float3(0.25,0,0) + r3.xzw;
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
    r1.yzw = float3(0.5,0,0) + r3.xzw;
    r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
    r0.w = 1;
    r4.x = dot(r4.xyzw, r0.xyzw);
    r4.y = dot(r5.xyzw, r0.xyzw);
    r4.z = dot(r3.xyzw, r0.xyzw);
  } else {
    r0.w = 1;
    r4.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r0.xyzw);
    r4.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r0.xyzw);
    r4.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r0.xyzw);
  }
  r1.yzw = v6.xyz + r4.xyz;
  r1.yzw = max(float3(0,0,0), r1.yzw);
  r1.yzw = log2(r1.yzw);
  r1.yzw = float3(0.416666657,0.416666657,0.416666657) * r1.yzw;
  r1.yzw = exp2(r1.yzw);
  r1.yzw = r1.yzw * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r1.yzw = max(float3(0,0,0), r1.yzw);
  r3.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r2.xyz;
  o1.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).www * r3.xyz + float3(0.220916301,0.220916301,0.220916301);
  r0.w = -(float4(_Brightness,_Contrast,_Desaturation,_Metallic)).w * 0.779083729 + 0.779083729;
  r2.xyz = r2.xyz * r0.www;
  r1.yzw = r2.xyz * r1.yzw;
  o2.xyz = r0.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  if (r1.x != 0) {
    r0.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r0.yzw;
    r0.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r0.yzw;
    r3.y = v2.w;
    r3.z = v3.w;
    r3.w = v4.w;
    r0.xyz = r0.xxx ? r0.yzw : r3.yzw;
    r0.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r0.xyz;
    r0.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r0.xyz;
    r0.y = r0.y * 0.25 + 0.75;
    r1.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r0.x = max(r1.x, r0.y);
    o4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
  } else {
    o4.xyzw = (float4(unity_ProbesOcclusion.x,unity_ProbesOcclusion.y,unity_ProbesOcclusion.z,unity_ProbesOcclusion.w)).xyzw;
  }
  o3.xyz = exp2(-r1.yzw);
  o0.xyz = r2.xyz;
  o0.w = 1;
  o2.w = 1;
  o3.w = 1;
  return;
}