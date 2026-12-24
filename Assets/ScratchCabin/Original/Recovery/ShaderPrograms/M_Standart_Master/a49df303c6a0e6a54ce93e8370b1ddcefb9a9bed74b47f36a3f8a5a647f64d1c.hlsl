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
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; float2 unity_LODFadeArray; float2 _RecoveredPadding136; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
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
#ifndef RECOVERED_DECL_Material_Texture2D_5
#define RECOVERED_DECL_Material_Texture2D_5
Texture2D<float4> Material_Texture2D_5;
#endif
#ifndef RECOVERED_DECL_samplerMaterial_Texture2D_5
#define RECOVERED_DECL_samplerMaterial_Texture2D_5
SamplerState samplerMaterial_Texture2D_5;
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
float4 RecoveredPSCB4(uint index) { uint instanceIndex=index/8; uint fieldIndex=index%8; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
case 7: return float4(unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.x,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.y,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.z,unity_Builtins2Array[instanceIndex].unity_ProbesOcclusionArray.w);
default: return 0; } }

float4 RecoveredPSCB3(uint index) { uint instanceIndex=index/9; uint fieldIndex=index%9; switch(fieldIndex) {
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
  float3 v6 : TEXCOORD6,
  nointerpolation uint v7 : SV_InstanceID0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3,r4,r5,r6;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v7.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.yz = (float4(_UV,0.0,0.0,0.0)).xx * v1.xy;
  r1.xyzw = Material_Texture2D_0.Sample(samplerMaterial_Texture2D_0, r0.yz).xyzw;
  r1.x = r1.x * r1.w;
  r1.xy = r1.xy * float2(2,2) + float2(-1,-1);
  r0.w = dot(r1.xy, r1.xy);
  r0.w = min(1, r0.w);
  r0.w = 1 + -r0.w;
  r1.z = sqrt(r0.w);
  r2.xyzw = Material_Texture2D_1.Sample(samplerMaterial_Texture2D_1, r0.yz).xyzw;
  r3.xyzw = Material_Texture2D_5.Sample(samplerMaterial_Texture2D_5, r0.yz).xyzw;
  r0.yzw = (float4(_Brightness,_Contrast,_Desaturation,0.0)).xxx * r2.xyz;
  r0.yzw = log2(r0.yzw);
  r0.yzw = (float4(_Brightness,_Contrast,_Desaturation,0.0)).yyy * r0.yzw;
  r0.yzw = exp2(r0.yzw);
  r1.w = dot(r0.yzw, float3(0.298999995,0.587000012,0.114));
  r2.xyz = r1.www + -r0.yzw;
  r0.yzw = (float4(_Brightness,_Contrast,_Desaturation,0.0)).zzz * r2.xyz + r0.yzw;
  r1.w = 1 + -r3.y;
  o1.w = (float4(_Roughness,0.0,0.0,0.0)).x * r1.w;
  r2.xy = float2(0.25,0.25) * v0.xy;
  r2.xyzw = unity_DitherMask.Sample(samplerunity_DitherMask, r2.xy).xyzw;
  r1.w = (int)r0.x * 9;
  r2.x = cmp(0 < RecoveredPSCB3(r1.w+8).x);
  r2.x = r2.x ? 1 : -1;
  r1.w = -r2.w * r2.x + RecoveredPSCB3(r1.w+8).x;
  r1.w = cmp(r1.w < 0);
  if (r1.w != 0) discard;
  r2.x = dot(v2.xyz, r1.xyz);
  r2.y = dot(v3.xyz, r1.xyz);
  r2.z = dot(v4.xyz, r1.xyz);
  r1.x = dot(r2.xyz, r2.xyz);
  r1.x = rsqrt(r1.x);
  r1.xyz = r2.xyz * r1.xxx;
  r2.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r2.x != 0) {
    r2.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r3.xyw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r3.xyw;
    r3.xyw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r3.xyw;
    r3.xyw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyw;
    r4.y = v2.w;
    r4.z = v3.w;
    r4.w = v4.w;
    r2.yzw = r2.yyy ? r3.xyw : r4.yzw;
    r2.yzw = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r2.yzw;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r2.yzw;
    r2.y = 0.25 * r4.y;
    r2.z = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r2.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r2.y = max(r2.y, r2.z);
    r4.x = min(r2.y, r2.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r2.yzw = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
    r2.yzw = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
    r1.w = 1;
    r5.x = dot(r5.xyzw, r1.xyzw);
    r5.y = dot(r6.xyzw, r1.xyzw);
    r5.z = dot(r4.xyzw, r1.xyzw);
  } else {
    r2.y = (uint)r0.x << 3;
    r1.w = 1;
    r5.x = dot(RecoveredPSCB4(r2.y+0).xyzw, r1.xyzw);
    r5.y = dot(RecoveredPSCB4(r2.y+1).xyzw, r1.xyzw);
    r5.z = dot(RecoveredPSCB4(r2.y+2).xyzw, r1.xyzw);
  }
  r2.yzw = v6.xyz + r5.xyz;
  r2.yzw = max(float3(0,0,0), r2.yzw);
  r2.yzw = log2(r2.yzw);
  r2.yzw = float3(0.416666657,0.416666657,0.416666657) * r2.yzw;
  r2.yzw = exp2(r2.yzw);
  r2.yzw = r2.yzw * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r2.yzw = max(float3(0,0,0), r2.yzw);
  r3.xyw = float3(-0.220916301,-0.220916301,-0.220916301) + r0.yzw;
  o1.xyz = r3.zzz * r3.xyw + float3(0.220916301,0.220916301,0.220916301);
  r1.w = -r3.z * 0.779083729 + 0.779083729;
  r0.yzw = r1.www * r0.yzw;
  r2.yzw = r0.yzw * r2.yzw;
  o2.xyz = r1.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  if (r2.x != 0) {
    r1.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r1.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r1.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r1.yzw;
    r1.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r1.yzw;
    r1.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r1.yzw;
    r3.y = v2.w;
    r3.z = v3.w;
    r3.w = v4.w;
    r1.xyz = r1.xxx ? r1.yzw : r3.yzw;
    r1.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r1.xyz;
    r1.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r1.xyz;
    r1.y = r1.y * 0.25 + 0.75;
    r2.x = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r1.x = max(r2.x, r1.y);
    o4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
  } else {
    r0.x = (uint)r0.x << 3;
    o4.xyzw = RecoveredPSCB4(r0.x+7).xyzw;
  }
  o3.xyz = exp2(-r2.yzw);
  o0.xyz = r0.yzw;
  o0.w = 1;
  o2.w = 1;
  o3.w = 1;
  return;
}