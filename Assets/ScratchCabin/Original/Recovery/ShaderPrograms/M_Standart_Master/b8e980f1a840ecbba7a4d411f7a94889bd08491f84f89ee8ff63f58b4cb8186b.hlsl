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
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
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
float4 RecoveredPSCB2(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
case 0: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][0]);
case 1: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][1]);
case 2: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][2]);
case 3: return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][3]);
case 4: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][0]);
case 5: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][1]);
case 6: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][2]);
case 7: return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][3],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][3]);
case 8: return float4(unity_Builtins0Array[instanceIndex].unity_LODFadeArray.x,unity_Builtins0Array[instanceIndex].unity_LODFadeArray.y,0.0,0.0);
default: return 0; } }




























// 3Dmigoto declarations
#define cmp -


void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD5,
  float4 v6 : TEXCOORD6,
  nointerpolation uint v7 : SV_InstanceID0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.xy = float2(0.25,0.25) * v0.xy;
  r0.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r0.xy).xyzw;
  r0.x = (int)v7.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.x = (int)r0.x * 9;
  r0.y = cmp(0 < RecoveredPSCB2(r0.x+8).x);
  r0.y = r0.y ? 1 : -1;
  r0.x = -r0.w * r0.y + RecoveredPSCB2(r0.x+8).x;
  r0.x = cmp(r0.x < 0);
  if (r0.x != 0) discard;
  r0.xy = (float4(_UV,0.0,0.0,0.0)).xx * v1.xy;
  r1.xyzw = Material_Texture2D_1.Sample(samplerMaterial_Texture2D_1, r0.xy).xyzw;
  r2.xyz = r1.xyz * (float4(_Color.x,_Color.y,_Color.z,_Color.w)).xyz + -r1.xyz;
  r3.xyzw = Material_Texture2D_4.Sample(samplerMaterial_Texture2D_4, r0.xy).xyzw;
  r1.xyz = r3.xxx * r2.xyz + r1.xyz;
  r1.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).xxx * r1.xyz;
  r1.xyz = log2(r1.xyz);
  r1.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).yyy * r1.xyz;
  r1.xyz = exp2(r1.xyz);
  r0.z = dot(r1.xyz, float3(0.298999995,0.587000012,0.114));
  r2.xyz = r0.zzz + -r1.xyz;
  r1.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).zzz * r2.xyz + r1.xyz;
  r0.z = -(float4(_Brightness,_Contrast,_Desaturation,_Metallic)).w * 0.779083729 + 0.779083729;
  r2.xyz = r1.xyz * r0.zzz;
  r1.xyz = float3(-0.220916301,-0.220916301,-0.220916301) + r1.xyz;
  o1.xyz = (float4(_Brightness,_Contrast,_Desaturation,_Metallic)).www * r1.xyz + float3(0.220916301,0.220916301,0.220916301);
  o0.xyz = r2.xyz;
  o0.w = 1;
  r1.xyzw = Material_Texture2D_3.Sample(samplerMaterial_Texture2D_3, r0.xy).xyzw;
  r0.xyzw = Material_Texture2D_0.Sample(samplerMaterial_Texture2D_0, r0.xy).xyzw;
  r0.z = 1 + -r1.x;
  o1.w = (float4(_Roughness,0.0,0.0,0.0)).x * r0.z;
  r0.x = r0.x * r0.w;
  r0.xy = r0.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r0.xy, r0.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r0.z = sqrt(r0.w);
  r1.x = dot(v2.xyz, r0.xyz);
  r1.y = dot(v3.xyz, r0.xyz);
  r1.z = dot(v4.xyz, r0.xyz);
  r0.x = dot(r1.xyz, r1.xyz);
  r0.x = rsqrt(r0.x);
  r0.xyz = r1.xyz * r0.xxx;
  o2.xyz = r0.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  o2.w = 1;
  r0.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v5.xy).xyzw;
  r0.xyz = r2.xyz * r0.xyz;
  o3.xyz = exp2(-r0.xyz);
  o3.w = 1;
  o4.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v5.xy).xyzw;
  return;
}