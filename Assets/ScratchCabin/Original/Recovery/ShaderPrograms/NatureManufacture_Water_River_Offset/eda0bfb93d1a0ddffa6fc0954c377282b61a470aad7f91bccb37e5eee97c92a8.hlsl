#ifndef RECOVERED_UNIFORM__BigCascadeAngle
#define RECOVERED_UNIFORM__BigCascadeAngle
float _BigCascadeAngle;
#endif
#ifndef RECOVERED_UNIFORM__BigCascadeAngleFalloff
#define RECOVERED_UNIFORM__BigCascadeAngleFalloff
float _BigCascadeAngleFalloff;
#endif
#ifndef RECOVERED_UNIFORM__SmallCascadeAngle
#define RECOVERED_UNIFORM__SmallCascadeAngle
float _SmallCascadeAngle;
#endif
#ifndef RECOVERED_UNIFORM__SmallCascadeAngleFalloff
#define RECOVERED_UNIFORM__SmallCascadeAngleFalloff
float _SmallCascadeAngleFalloff;
#endif
#ifndef RECOVERED_UNIFORM__texcoord4_ST
#define RECOVERED_UNIFORM__texcoord4_ST
float4 _texcoord4_ST;
#endif
#ifndef RECOVERED_UNIFORM__texcoord_ST
#define RECOVERED_UNIFORM__texcoord_ST
float4 _texcoord_ST;
#endif
#ifndef RECOVERED_UNIFORM__Time
#define RECOVERED_UNIFORM__Time
float4 _Time;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__ZBufferParams
#define RECOVERED_UNIFORM__ZBufferParams
float4 _ZBufferParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_OrthoParams
#define RECOVERED_UNIFORM_unity_OrthoParams
float4 unity_OrthoParams;
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_Graph_NM_River_SS
#define RECOVERED_UNIFORM_UnityInstancing_Graph_NM_River_SS
struct Graph_NM_River_SSArray_RecoveredType { float4 _DeepColor; float4 _Caustic_Color; float4 _ShalowColor; float3 _FoamColor; float _RecoveredPadding60; float3 _SmallCascadeColor; float _RecoveredPadding76; float3 _BigCascadeColor; float _RecoveredPadding92; float2 _Slope_Speed_Influence; float2 _BigCascadeTiling; float2 _BigCascadeMainSpeed; float2 _Small_Cascade_Foam_Tiling; float2 WindMicroWaveTiling; float2 _Big_Cascade_Slope_Speed_Influence; float2 _Big_Foam_Cascade_Tiling; float2 _Big_Cascade_Noise_Speed; float2 _Side_Foam_Tiling; float2 _FoamSpeed; float2 _Big_Cascade_Noise_Tiling; float2 _NoiseTiling; float2 _NoiseSpeed; float2 _MainWaterSpeed; float2 _SlowWaterTiling; float2 _SmallCascadeTiling; float2 _SmallCascadeMainSpeed; float2 _SlowWaterMixSpeed; float2 _MacroWaveTiling; float _Translucency_Global_Power; float _Shore_Translucency_Power; float _Shore_Translucency_Multiply; float _WaveTranslucencyFallOffDistance; float _ShalowFalloffMultiply; float _WaveTranslucencyMultiply; float _ShalowFalloffPower; float _WaveTranslucencyPower; float _BigCascadeTransparency; float _WaveTranslucencyHardness; float _BigCascadeTranslucencyMultiply; float _SlowWaterTranslucencyMultiply; float _SmallCascadeTranslucencyMultiply; float _CleanFalloffPower; float _WaterAlphaMultiply; float _SmallCascadeSmoothness; float _NMFoamSmoothness; float _NMWaterSmoothness; float _Big_Cascade_Foam_Specular; float _Small_Cascade_Foam_Specular; float _Side_Foam_Specular; float _WaterSpecularThreshold; float _Water_Specular_Close; float _Water_Specular_Far; float BackfaceAlpha; float _EdgeFalloffPower; float _EdgeFalloffMultiply; float Big_Cascade_Foam_Falloff; float _SmallCascadeFoamFalloff; float _Caustic_Blend; float _CleanFalloffMultiply; float _WaterAlphaPower; float _Translucency_Direct_Sun_Power; float _Caustic_Speed; float _FarNormalPower; float _Caustic_Tiling; float _MacroWaveNormalScale; float _MicroWaveNormalScale; float _FoamWaveMultiply; float _FoamWavePower; float _FoamWaveHardness; float _FoamFalloff; float _FoamDepth; float _SmallCascadeNormalScale; float _Side_Foam_Normal_Scale; float _Small_Cascade_Noise_Flow_UV_Refresh_Speed; float _SmallCascadeFlowUVRefreshSpeed; float _SlowWaterTessScale; float MacroWaveTessScale; float _SlowNormalScale; float _GlobalTiling; float _WaterFlowUVRefresSpeed; float _Side_Foam_Flow_UV_Refresh_Speed; float _SmallCascadeNoisePower; float _SmallCascadeNoiseMultiply; float _SmallCascadeWaterTessScale; float _Caustic_Falloff; float _Caustic_Intensivity; float _Clean_Water_Background_Brightness; float _Distortion; float _FarNormalBlendThreshold; float _FarNormalBlendStartDistance; float _BigCascadeSmoothness; float _Big_Cascade_Foam_Height_Mask; float _Big_Cascade_Foam_Normal_Scale; float _BigCascadeNormalScale; float _Small_Cascade_Foam_Height_Mask; float _Small_Cascade_Foam_Normal_Scale; float _BigCascadeNoiseMultiply; float _BigCascadeNoisePower; float _Big_Cascade_Noise_Flow_UV_Refresh_Speed; float _BigCascadeFlowUVRefreshSpeed; float _BigCascadeWaterTessScale; float _Caustic_Triplanar_Hardness; float _AOPower; float3 _RecoveredPadding548; };
cbuffer UnityInstancing_Graph_NM_River_SS { Graph_NM_River_SSArray_RecoveredType Graph_NM_River_SSArray[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw2
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw2
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightPosX0
#define RECOVERED_UNIFORM_unity_4LightPosX0
float4 unity_4LightPosX0;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightPosY0
#define RECOVERED_UNIFORM_unity_4LightPosY0
float4 unity_4LightPosY0;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightPosZ0
#define RECOVERED_UNIFORM_unity_4LightPosZ0
float4 unity_4LightPosZ0;
#endif
#ifndef RECOVERED_UNIFORM_unity_4LightAtten0
#define RECOVERED_UNIFORM_unity_4LightAtten0
float4 unity_4LightAtten0;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightColor
#define RECOVERED_UNIFORM_unity_LightColor
float4 unity_LightColor[8];
#endif
#ifndef RECOVERED_UNIFORM_unity_WorldTransformParams
#define RECOVERED_UNIFORM_unity_WorldTransformParams
float4 unity_WorldTransformParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixVP
#define RECOVERED_UNIFORM_unity_MatrixVP
float4x4 unity_MatrixVP;
#endif
#ifndef RECOVERED_UNIFORM_unity_LightmapST
#define RECOVERED_UNIFORM_unity_LightmapST
float4 unity_LightmapST;
#endif
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
#endif
#ifndef RECOVERED_UNIFORM_UnityInstancing_PerDraw0
#define RECOVERED_UNIFORM_UnityInstancing_PerDraw0
struct unity_Builtins0Array_RecoveredType { float4x4 unity_ObjectToWorldArray; float4x4 unity_WorldToObjectArray; };
cbuffer UnityInstancing_PerDraw0 { unity_Builtins0Array_RecoveredType unity_Builtins0Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_DECL_Recovered_Linear_Repeat_Sampler0
#define RECOVERED_DECL_Recovered_Linear_Repeat_Sampler0
SamplerState Recovered_Linear_Repeat_Sampler0;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL__SlowWaterTesselation
#define RECOVERED_DECL__SlowWaterTesselation
Texture2D<float4> _SlowWaterTesselation;
#endif
#ifndef RECOVERED_DECL__SlowWaterNormal
#define RECOVERED_DECL__SlowWaterNormal
Texture2D<float4> _SlowWaterNormal;
#endif
#ifndef RECOVERED_DECL__SmallCascadeWaterTess
#define RECOVERED_DECL__SmallCascadeWaterTess
Texture2D<float4> _SmallCascadeWaterTess;
#endif
#ifndef RECOVERED_DECL__Noise
#define RECOVERED_DECL__Noise
Texture2D<float4> _Noise;
#endif
#ifndef RECOVERED_DECL__Side_Foam_Normal
#define RECOVERED_DECL__Side_Foam_Normal
Texture2D<float4> _Side_Foam_Normal;
#endif
#ifndef RECOVERED_DECL__Foam
#define RECOVERED_DECL__Foam
Texture2D<float4> _Foam;
#endif
#ifndef RECOVERED_DECL__SmallCascadeNormal
#define RECOVERED_DECL__SmallCascadeNormal
Texture2D<float4> _SmallCascadeNormal;
#endif
#ifndef RECOVERED_DECL_BigCascadeWaterTess
#define RECOVERED_DECL_BigCascadeWaterTess
Texture2D<float4> BigCascadeWaterTess;
#endif
























// 3Dmigoto declarations
#define cmp -


float4 RecoveredVSCB7_Field1(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][1],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][1]); }
float4 RecoveredVSCB7_Field0(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][0],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][0]); }
float4 RecoveredVSCB7_Field2(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][2],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][2]); }
float4 RecoveredVSCB7_Field3(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[0][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[1][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[2][3],unity_Builtins0Array[instanceIndex].unity_ObjectToWorldArray[3][3]); }
float4 RecoveredVSCB7_Field4(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][0],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][0]); }
float4 RecoveredVSCB7_Field5(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][1],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][1]); }
float4 RecoveredVSCB7_Field6(uint index) { uint instanceIndex=index/8; return float4(unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[0][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[1][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[2][2],unity_Builtins0Array[instanceIndex].unity_WorldToObjectArray[3][2]); }
float4 RecoveredVSCB9_Field6(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.y); }
float4 RecoveredVSCB9_Field12(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.x,Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.y,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.x,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.y); }
float4 RecoveredVSCB9_Field13(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.y); }
float4 RecoveredVSCB9_Field28(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._GlobalTiling,Graph_NM_River_SSArray[instanceIndex]._WaterFlowUVRefresSpeed,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoisePower); }
float4 RecoveredVSCB9_Field27(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTessScale,Graph_NM_River_SSArray[instanceIndex].MacroWaveTessScale,Graph_NM_River_SSArray[instanceIndex]._SlowNormalScale); }
float4 RecoveredVSCB9_Field14(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.y); }
float4 RecoveredVSCB9_Field15(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Translucency_Global_Power,Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Power); }
float4 RecoveredVSCB9_Field11(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.x,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.y); }
float4 RecoveredVSCB9_Field26(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamDepth,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNormalScale,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Noise_Flow_UV_Refresh_Speed); }
float4 RecoveredVSCB9_Field10(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.x,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.y); }
float4 RecoveredVSCB9_Field25(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamWaveMultiply,Graph_NM_River_SSArray[instanceIndex]._FoamWavePower,Graph_NM_River_SSArray[instanceIndex]._FoamWaveHardness,Graph_NM_River_SSArray[instanceIndex]._FoamFalloff); }
float4 RecoveredVSCB9_Field8(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.y); }
float4 RecoveredVSCB9_Field24(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FarNormalPower,Graph_NM_River_SSArray[instanceIndex]._Caustic_Tiling,Graph_NM_River_SSArray[instanceIndex]._MacroWaveNormalScale,Graph_NM_River_SSArray[instanceIndex]._MicroWaveNormalScale); }
float4 RecoveredVSCB9_Field29(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Falloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Intensivity); }
float4 RecoveredVSCB9_Field7(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.y); }
float4 RecoveredVSCB9_Field33(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Triplanar_Hardness); }
float4 RecoveredVSCB9_Field9(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.y); }
float4 RecoveredVSCB9_Field32(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoisePower); }
float4 RecoveredVSCB8_Field3(uint index) { uint instanceIndex=index/7; return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w); }
float4 RecoveredVSCB8_Field4(uint index) { uint instanceIndex=index/7; return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w); }
float4 RecoveredVSCB8_Field5(uint index) { uint instanceIndex=index/7; return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w); }
float4 RecoveredVSCB8_Field6(uint index) { uint instanceIndex=index/7; return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w); }
void RecoveredVS(
  float4 v0 : POSITION0,
  float4 v1 : TANGENT0,
  float3 v2 : NORMAL0,
  float4 v3 : TEXCOORD0,
  float4 v4 : TEXCOORD1,
  float4 v5 : TEXCOORD2,
  float4 v6 : TEXCOORD3,
  float4 v7 : COLOR0,
  uint v8 : SV_InstanceID0,
  out float4 o0 : SV_POSITION0,
  out float4 o1 : TEXCOORD0,
  out float4 o2 : TEXCOORD1,
  out float4 o3 : TEXCOORD2,
  out float4 o4 : TEXCOORD3,
  out float4 o5 : TEXCOORD4,
  out float4 o6 : COLOR0,
  out float o7 : TEXCOORD5,
  out float3 p7 : TEXCOORD6,
  out float4 o8 : TEXCOORD7,
  out float4 o9 : TEXCOORD8,
  out float4 o10 : TEXCOORD9,
  out uint o11 : SV_InstanceID0)
{
// Needs manual fix for instruction:
// unknown dcl_: dcl_input_sgv v8.x, instance_id
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v8.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.y = (uint)r0.x << 3;
  r1.xyzw = RecoveredVSCB7_Field1(r0.y + 1).xyzw * v0.yyyy;
  r1.xyzw = RecoveredVSCB7_Field0(r0.y + 0).xyzw * v0.xxxx + r1.xyzw;
  r1.xyzw = RecoveredVSCB7_Field2(r0.y + 2).xyzw * v0.zzzz + r1.xyzw;
  r2.xyzw = RecoveredVSCB7_Field3(r0.y + 3).xyzw + r1.xyzw;
  r0.z = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z * r2.y;
  r0.z = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z * r2.x + r0.z;
  r0.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z * r2.z + r0.z;
  r0.z = (float4(unity_MatrixV[0][3],unity_MatrixV[1][3],unity_MatrixV[2][3],unity_MatrixV[3][3])).z * r2.w + r0.z;
  r3.x = dot(v2.xyz, RecoveredVSCB7_Field4(r0.y + 4).xyz);
  r3.y = dot(v2.xyz, RecoveredVSCB7_Field5(r0.y + 5).xyz);
  r3.z = dot(v2.xyz, RecoveredVSCB7_Field6(r0.y + 6).xyz);
  r0.w = dot(r3.xyz, r3.xyz);
  r0.w = rsqrt(r0.w);
  r4.xyzw = r3.xyzz * r0.wwww;
  r1.y = min(1, abs(r4.y));
  r3.xz = (int2)r0.xx * int2(35,7);
  r0.x = 1 + -r1.y;
  r5.xy = r0.xx * RecoveredVSCB9_Field6(r3.x + 6).xy + RecoveredVSCB9_Field12(r3.x + 12).zw;
  r5.xy = RecoveredVSCB9_Field13(r3.x + 13).xy * r5.xy;
  r5.xy = v6.xy * r5.xy;
  r5.zw = RecoveredVSCB9_Field28(r3.x + 28).yz * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r5.zw = frac(r5.zw);
  r0.x = 1 / RecoveredVSCB9_Field28(r3.x + 28).x;
  r6.xyzw = RecoveredVSCB9_Field13(r3.x + 13).xyzw * v3.xyxy;
  r6.xyzw = r6.xyzw * r0.xxxx;
  r7.xy = r5.xy * r5.zz + r6.xy;
  r7.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredVSCB9_Field28(r3.x + 28).yz + float2(-0.5,-0.5);
  r7.zw = frac(r7.zw);
  r5.xy = r5.xy * r7.zz + r6.xy;
  r6.xy = r5.zw * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r6.xy = sin(r6.xy);
  r8.xyzw = _SlowWaterNormal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r7.xy, 0).xyzw;
  r8.x = r8.x * r8.w;
  r8.xy = r8.xy * float2(2,2) + float2(-1,-1);
  r8.xy = RecoveredVSCB9_Field27(r3.x + 27).ww * r8.xy;
  r1.w = dot(r8.xy, r8.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r8.z = sqrt(r1.w);
  r9.xyzw = _SlowWaterNormal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r5.xy, 0).xyzw;
  r9.x = r9.x * r9.w;
  r9.xy = r9.xy * float2(2,2) + float2(-1,-1);
  r9.xy = RecoveredVSCB9_Field27(r3.x + 27).ww * r9.xy;
  r1.w = dot(r9.xy, r9.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r9.z = sqrt(r1.w);
  r9.xyz = r9.xyz + -r8.xyz;
  r8.xyz = abs(r6.xxx) * r9.xyz + r8.xyz;
  r1.xz = RecoveredVSCB7_Field3(r0.y + 3).xz * v0.ww + r1.xz;
  r9.xy = RecoveredVSCB9_Field14(r3.x + 14).zw * float2(1.20000005,1.20000005);
  r9.zw = RecoveredVSCB9_Field15(r3.x + 15).xy * r9.xy;
  r10.xy = RecoveredVSCB9_Field15(r3.x + 15).xy * r1.xz;
  r10.xy = r10.xy * r0.xx;
  r9.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r9.zw + r10.xy;
  r9.zw = r8.xy * float2(0.0500000007,0.0500000007) + r9.zw;
  r10.xyzw = _SlowWaterTesselation.SampleLevel(Recovered_Linear_Repeat_Sampler0, r9.zw, 0).xyzw;
  r11.xyzw = _SlowWaterTesselation.SampleLevel(Recovered_Linear_Repeat_Sampler0, r7.xy, 0).xyzw;
  r12.xyzw = _SlowWaterTesselation.SampleLevel(Recovered_Linear_Repeat_Sampler0, r5.xy, 0).xyzw;
  r1.w = r12.x + -r11.x;
  r1.w = abs(r6.x) * r1.w + r11.x;
  r0.w = r3.y * r0.w + 1;
  r0.w = 0.5 * r0.w;
  r0.w = rsqrt(abs(r0.w));
  r0.w = 1 / r0.w;
  r3.yw = RecoveredVSCB9_Field6(r3.x + 6).xy * r0.ww;
  r5.xy = RecoveredVSCB9_Field14(r3.x + 14).xy * -r3.yw + RecoveredVSCB9_Field14(r3.x + 14).xy;
  r5.xy = RecoveredVSCB9_Field13(r3.x + 13).zw * r5.xy;
  r5.xy = v6.xy * r5.xy;
  r0.w = RecoveredVSCB9_Field27(r3.x + 27).x * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r0.w = frac(r0.w);
  r7.xy = r5.xy * r0.ww + r6.zw;
  r5.z = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredVSCB9_Field27(r3.x + 27).x + -0.5;
  r5.z = frac(r5.z);
  r5.xy = r5.xy * r5.zz + r6.zw;
  r0.w = r0.w * 3.14159274 + 4.71238899;
  r0.w = sin(r0.w);
  r11.xyzw = _SmallCascadeWaterTess.SampleLevel(Recovered_Linear_Repeat_Sampler0, r7.xy, 0).xyzw;
  r12.xyzw = _SmallCascadeWaterTess.SampleLevel(Recovered_Linear_Repeat_Sampler0, r5.xy, 0).xyzw;
  r5.z = r12.x + -r11.x;
  r5.z = abs(r0.w) * r5.z + r11.x;
  r6.xz = RecoveredVSCB9_Field12(r3.x + 12).xy * -r3.yw + RecoveredVSCB9_Field12(r3.x + 12).xy;
  r6.xz = RecoveredVSCB9_Field11(r3.x + 11).zw * r6.xz;
  r6.xz = v6.xy * r6.xz;
  r6.w = RecoveredVSCB9_Field26(r3.x + 26).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r6.w = frac(r6.w);
  r11.xyzw = RecoveredVSCB9_Field11(r3.x + 11).zwxy * v3.xyxy;
  r11.xyzw = r11.xyzw * r0.xxxx;
  r10.yz = RecoveredVSCB9_Field10(r3.x + 10).zw * -r3.yw + RecoveredVSCB9_Field10(r3.x + 10).zw;
  r10.yz = RecoveredVSCB9_Field10(r3.x + 10).xy * r10.yz;
  r10.yz = v6.xy * r10.yz;
  r12.xy = RecoveredVSCB9_Field10(r3.x + 10).xy * v3.xy;
  r12.xy = r12.xy * r0.xx;
  r12.zw = r10.yz * r5.ww + r12.xy;
  r12.zw = r8.xy * float2(0.0500000007,0.0500000007) + r12.zw;
  r7.zw = r10.yz * r7.ww + r12.xy;
  r7.zw = r8.xy * float2(0.0500000007,0.0500000007) + r7.zw;
  r13.xyzw = _Foam.SampleLevel(Recovered_Linear_Repeat_Sampler0, r12.zw, 0).xyzw;
  r14.xyzw = _Foam.SampleLevel(Recovered_Linear_Repeat_Sampler0, r7.zw, 0).xyzw;
  r5.w = r14.x + -r13.x;
  r5.w = abs(r6.y) * r5.w + r13.x;
  r10.yzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyw * r2.yyy;
  r10.yzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyw * r2.xxx + r10.yzw;
  r2.xyz = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyw * r2.zzz + r10.yzw;
  r2.xyz = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyw * r2.www + r2.xyz;
  r13.xz = float2(0.5,0.5);
  r13.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x;
  r14.xyz = r13.xyz * r2.xyz;
  r14.w = 0.5 * r14.y;
  r2.xy = r14.xw + r14.zz;
  r2.w = cmp((float4(unity_OrthoParams.x,unity_OrthoParams.y,unity_OrthoParams.z,unity_OrthoParams.w)).w >= 1);
  if (r2.w != 0) {
    r14.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r2.xy, 0).xyzw;
    r2.w = cmp((float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x < 0);
    r8.w = 1 + -r14.x;
    r2.w = r2.w ? r14.x : r8.w;
    r8.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y + -(float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
    r2.w = r2.w * r8.w + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
    r2.w = saturate(r2.w + r0.z);
  } else {
    r2.xy = r2.xy / r2.zz;
    r14.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r2.xy, 0).xyzw;
    r2.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r14.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
    r2.x = 1 / r2.x;
    r2.w = r2.x + r0.z;
  }
  r2.xy = float2(0.0222222228,0.0222222228) * (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz;
  r10.yz = -(float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz * float2(0.0222222228,0.0222222228) + float2(1,1);
  r10.yz = -r10.yz + r1.yy;
  r10.yz = max(float2(0,0), r10.yz);
  r10.yz = min(float2(2,2), r10.yz);
  r2.xy = float2(1,1) / r2.xy;
  r2.xy = saturate(r10.yz * r2.xy);
  r2.xy = float2(1,1) + -r2.xy;
  r2.xy = log2(r2.xy);
  r2.xy = (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).yw * r2.xy;
  r2.xy = exp2(r2.xy);
  r0.z = min(1, r2.x);
  r1.y = RecoveredVSCB9_Field26(r3.x + 26).x + r2.w;
  r1.y = log2(abs(r1.y));
  r1.y = RecoveredVSCB9_Field25(r3.x + 25).w * r1.y;
  r1.y = exp2(r1.y);
  r1.y = min(1, r1.y);
  r1.y = r5.w * r1.y;
  r1.y = saturate(r0.z * -r1.y + r1.y);
  r2.x = RecoveredVSCB9_Field25(r3.x + 25).z * r1.w;
  r2.x = log2(abs(r2.x));
  r2.x = RecoveredVSCB9_Field25(r3.x + 25).y * r2.x;
  r2.x = exp2(r2.x);
  r2.x = saturate(RecoveredVSCB9_Field25(r3.x + 25).x * r2.x);
  r1.y = r2.x * r1.y;
  r1.y = RecoveredVSCB9_Field26(r3.x + 26).z * r1.y;
  r12.xyzw = _Side_Foam_Normal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r12.zw, 0).xyzw;
  r12.x = r12.x * r12.w;
  r2.xz = r12.xy * float2(2,2) + float2(-1,-1);
  r12.xy = r2.xz * r1.yy;
  r2.x = dot(r12.xy, r12.xy);
  r2.x = min(1, r2.x);
  r2.x = 1 + -r2.x;
  r12.z = sqrt(r2.x);
  r14.xyzw = _Side_Foam_Normal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r7.zw, 0).xyzw;
  r14.x = r14.x * r14.w;
  r2.xz = r14.xy * float2(2,2) + float2(-1,-1);
  r14.xy = r2.xz * r1.yy;
  r1.y = dot(r14.xy, r14.xy);
  r1.y = min(1, r1.y);
  r1.y = 1 + -r1.y;
  r14.z = sqrt(r1.y);
  r2.xzw = r14.xyz + -r12.xyz;
  r2.xzw = abs(r6.yyy) * r2.xzw + r12.xyz;
  r7.zw = RecoveredVSCB9_Field8(r3.x + 8).xy * r9.xy;
  r1.xy = RecoveredVSCB9_Field8(r3.x + 8).xy * r1.xz;
  r1.xy = r1.xy * r0.xx;
  r1.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r7.zw + r1.xy;
  r1.xy = r8.xy * float2(0.0500000007,0.0500000007) + r1.xy;
  r12.xyzw = _SlowWaterNormal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r1.xy, 0).xzyw;
  r12.x = r12.x * r12.w;
  r1.xy = r12.xz * float2(2,2) + float2(-1,-1);
  r1.z = dot(r1.xy, r1.xy);
  r1.z = min(1, r1.z);
  r1.z = 1 + -r1.z;
  r1.z = sqrt(r1.z);
  r5.w = cmp(0 < r4.y);
  r6.y = cmp(r4.y < 0);
  r5.w = (int)-r5.w + (int)r6.y;
  r12.x = (int)r5.w;
  r12.z = 1;
  r14.xz = r1.xy * r12.xz + r4.xz;
  r14.y = r4.y * r1.z;
  r1.xyz = RecoveredVSCB7_Field1(r0.y + 1).xyz * v1.yyy;
  r1.xyz = RecoveredVSCB7_Field0(r0.y + 0).xyz * v1.xxx + r1.xyz;
  r1.xyz = RecoveredVSCB7_Field2(r0.y + 2).xyz * v1.zzz + r1.xyz;
  r5.w = dot(r1.xyz, r1.xyz);
  r5.w = rsqrt(r5.w);
  r1.xyz = r5.www * r1.xyz;
  r5.w = cmp((float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w >= 0);
  r5.w = r5.w ? 1 : -1;
  r5.w = v1.w * r5.w;
  r10.yzw = r4.wxy * r1.yzx;
  r10.yzw = r4.ywx * r1.zxy + -r10.yzw;
  r15.xyz = r10.yzw * r5.www;
  r9.x = dot(r1.xyz, r14.xyz);
  r9.y = dot(r15.xyz, r14.xyz);
  r5.w = dot(r4.xyw, r14.xyz);
  r7.zw = saturate(RecoveredVSCB9_Field24(r3.x + 24).wz);
  r5.w = -1 + r5.w;
  r5.w = r7.z * r5.w + 1;
  r14.xyzw = _SlowWaterNormal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r9.zw, 0).xzyw;
  r14.x = r14.x * r14.w;
  r9.zw = r14.xz * float2(2,2) + float2(-1,-1);
  r6.y = dot(r9.zw, r9.zw);
  r6.y = min(1, r6.y);
  r6.y = 1 + -r6.y;
  r6.y = sqrt(r6.y);
  r12.xz = r9.zw * r12.xz + r4.xz;
  r12.y = r6.y * r4.y;
  r14.x = dot(r1.xyz, r12.xyz);
  r14.y = dot(r15.xyz, r12.xyz);
  r6.y = dot(r4.xyw, r12.xyz);
  r6.y = -1 + r6.y;
  r6.y = r7.w * r6.y + 1;
  r7.zw = RecoveredVSCB9_Field24(r3.x + 24).zz * r14.xy;
  r12.xy = r2.xz + r8.xy;
  r12.z = r2.w * r8.z;
  r2.x = dot(r12.xyz, r12.xyz);
  r2.x = rsqrt(r2.x);
  r2.z = r12.z * r2.x;
  r8.xy = r9.xy * RecoveredVSCB9_Field24(r3.x + 24).ww + r7.zw;
  r8.z = r6.y * r5.w;
  r2.w = dot(r8.xyz, r8.xyz);
  r2.w = rsqrt(r2.w);
  r8.xyz = r8.xyz * r2.www;
  r9.xy = r12.xy * r2.xx + r8.xy;
  r9.z = r8.z * r2.z;
  r2.x = dot(r9.xyz, r9.xyz);
  r2.x = rsqrt(r2.x);
  r2.zw = r9.xy * r2.xx;
  r7.xyzw = _SmallCascadeNormal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r7.xy, 0).xyzw;
  r7.x = r7.x * r7.w;
  r7.xy = r7.xy * float2(2,2) + float2(-1,-1);
  r7.xy = RecoveredVSCB9_Field26(r3.x + 26).yy * r7.xy;
  r8.xyzw = _SmallCascadeNormal.SampleLevel(Recovered_Linear_Repeat_Sampler0, r5.xy, 0).xyzw;
  r8.x = r8.x * r8.w;
  r5.xy = r8.xy * float2(2,2) + float2(-1,-1);
  r5.xy = r5.xy * RecoveredVSCB9_Field26(r3.x + 26).yy + -r7.xy;
  r5.xy = abs(r0.ww) * r5.xy + r7.xy;
  r0.w = saturate(r2.y + -r0.z);
  r2.xy = -r9.xy * r2.xx + r5.xy;
  r2.xy = r0.ww * r2.xy + r2.zw;
  r2.z = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredVSCB9_Field26(r3.x + 26).w + -0.5;
  r2.z = frac(r2.z);
  r2.w = r6.w * 3.14159274 + 4.71238899;
  r2.w = sin(r2.w);
  r5.xy = r6.xz * r6.ww + r11.xy;
  r5.xy = r2.xy * float2(0.0299999993,0.0299999993) + r5.xy;
  r7.xyzw = _Noise.SampleLevel(Recovered_Linear_Repeat_Sampler0, r5.xy, 0).xyzw;
  r5.xy = r6.xz * r2.zz + r11.xy;
  r2.xy = r2.xy * float2(0.0299999993,0.0299999993) + r5.xy;
  r6.xyzw = _Noise.SampleLevel(Recovered_Linear_Repeat_Sampler0, r2.xy, 0).xyzw;
  r2.x = r6.x + -r7.x;
  r2.x = abs(r2.w) * r2.x + r7.x;
  r2.x = log2(abs(r2.x));
  r2.x = RecoveredVSCB9_Field28(r3.x + 28).w * r2.x;
  r2.x = exp2(r2.x);
  r2.x = RecoveredVSCB9_Field29(r3.x + 29).x * r2.x;
  r2.x = max(0.400000006, r2.x);
  r2.x = min(1, r2.x);
  r2.y = -0.25 + r5.z;
  r2.x = r2.y * r2.x;
  r2.y = RecoveredVSCB9_Field29(r3.x + 29).y * r2.x;
  r2.zw = RecoveredVSCB9_Field7(r3.x + 7).xy * -r3.yw + RecoveredVSCB9_Field7(r3.x + 7).xy;
  r2.zw = RecoveredVSCB9_Field6(r3.x + 6).zw * r2.zw;
  r2.zw = v6.xy * r2.zw;
  r5.xy = RecoveredVSCB9_Field33(r3.x + 33).yx * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r5.xy = frac(r5.xy);
  r5.zw = RecoveredVSCB9_Field6(r3.x + 6).zw * v3.xy;
  r5.zw = r5.zw * r0.xx;
  r6.xy = r2.zw * r5.xx + r5.zw;
  r6.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredVSCB9_Field33(r3.x + 33).yx + float2(-0.5,-0.5);
  r6.zw = frac(r6.zw);
  r2.zw = r2.zw * r6.zz + r5.zw;
  r5.xz = r5.xy * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r5.xz = sin(r5.xz);
  r7.xyzw = BigCascadeWaterTess.SampleLevel(Recovered_Linear_Repeat_Sampler0, r6.xy, 0).xyzw;
  r8.xyzw = BigCascadeWaterTess.SampleLevel(Recovered_Linear_Repeat_Sampler0, r2.zw, 0).xyzw;
  r0.x = r8.x + -r7.x;
  r0.x = abs(r5.x) * r0.x + r7.x;
  r2.zw = RecoveredVSCB9_Field9(r3.x + 9).zw * -r3.yw + RecoveredVSCB9_Field9(r3.x + 9).zw;
  r2.zw = RecoveredVSCB9_Field11(r3.x + 11).xy * r2.zw;
  r2.zw = v6.xy * r2.zw;
  r3.yw = r2.zw * r5.yy + r11.zw;
  r7.xyzw = _Noise.SampleLevel(Recovered_Linear_Repeat_Sampler0, r3.yw, 0).xyzw;
  r2.zw = r2.zw * r6.ww + r11.zw;
  r6.xyzw = _Noise.SampleLevel(Recovered_Linear_Repeat_Sampler0, r2.zw, 0).xyzw;
  r2.z = r6.x + -r7.x;
  r2.z = abs(r5.z) * r2.z + r7.x;
  r2.z = log2(abs(r2.z));
  r2.z = RecoveredVSCB9_Field32(r3.x + 32).w * r2.z;
  r2.z = exp2(r2.z);
  r2.z = RecoveredVSCB9_Field32(r3.x + 32).z * r2.z;
  r2.z = max(0.600000024, r2.z);
  r2.z = min(1, r2.z);
  r0.x = -0.25 + r0.x;
  r0.x = r0.x * r2.z;
  r2.z = RecoveredVSCB9_Field33(r3.x + 33).z * r0.x;
  r2.w = -0.200000003 + r10.x;
  r1.w = -0.200000003 + r1.w;
  r1.w = RecoveredVSCB9_Field27(r3.x + 27).y * r1.w;
  r1.w = r2.w * RecoveredVSCB9_Field27(r3.x + 27).z + r1.w;
  r0.w = r2.y * r0.w + r1.w;
  r0.z = r2.z * r0.z + r0.w;
  r0.w = r2.x * RecoveredVSCB9_Field29(r3.x + 29).y + -r0.z;
  r0.z = v7.y * r0.w + r0.z;
  r0.x = RecoveredVSCB9_Field33(r3.x + 33).z * r0.x + -r0.z;
  r0.x = v7.z * r0.x + r0.z;
  r2.xyz = saturate(v2.xyz);
  r0.xzw = r0.xxx * r2.xyz + v0.xyz;
  r2.xyzw = RecoveredVSCB7_Field1(r0.y + 1).xyzw * r0.zzzz;
  r2.xyzw = RecoveredVSCB7_Field0(r0.y + 0).xyzw * r0.xxxx + r2.xyzw;
  r2.xyzw = RecoveredVSCB7_Field2(r0.y + 2).xyzw * r0.wwww + r2.xyzw;
  r0.xyzw = RecoveredVSCB7_Field3(r0.y + 3).xyzw + r2.xyzw;
  r1.w = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z * r0.y;
  r1.w = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z * r0.x + r1.w;
  r1.w = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z * r0.z + r1.w;
  r1.w = (float4(unity_MatrixV[0][3],unity_MatrixV[1][3],unity_MatrixV[2][3],unity_MatrixV[3][3])).z * r0.w + r1.w;
  o7.x = -r1.w;
  r2.xyzw = (float4(unity_MatrixVP[0][1],unity_MatrixVP[1][1],unity_MatrixVP[2][1],unity_MatrixVP[3][1])).xyzw * r0.yyyy;
  r2.xyzw = (float4(unity_MatrixVP[0][0],unity_MatrixVP[1][0],unity_MatrixVP[2][0],unity_MatrixVP[3][0])).xyzw * r0.xxxx + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][2],unity_MatrixVP[1][2],unity_MatrixVP[2][2],unity_MatrixVP[3][2])).xyzw * r0.zzzz + r2.xyzw;
  r2.xyzw = (float4(unity_MatrixVP[0][3],unity_MatrixVP[1][3],unity_MatrixVP[2][3],unity_MatrixVP[3][3])).xyzw * r0.wwww + r2.xyzw;
  o1.xy = v6.xy * (float4(_texcoord4_ST.x,_texcoord4_ST.y,_texcoord4_ST.z,_texcoord4_ST.w)).xy + (float4(_texcoord4_ST.x,_texcoord4_ST.y,_texcoord4_ST.z,_texcoord4_ST.w)).zw;
  o1.zw = v3.xy * (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).xy + (float4(_texcoord_ST.x,_texcoord_ST.y,_texcoord_ST.z,_texcoord_ST.w)).zw;
  r0.w = (float4(unity_WorldTransformParams.x,unity_WorldTransformParams.y,unity_WorldTransformParams.z,unity_WorldTransformParams.w)).w * v1.w;
  r3.xyw = r10.yzw * r0.www;
  r5.xyz = r2.xyw * r13.xyz;
  r5.w = 0.5 * r5.y;
  r5.xy = r5.xw + r5.zz;
  r6.xyzw = (float4(unity_4LightPosX0.x,unity_4LightPosX0.y,unity_4LightPosX0.z,unity_4LightPosX0.w)).xyzw + -r0.xxxx;
  r7.xyzw = (float4(unity_4LightPosY0.x,unity_4LightPosY0.y,unity_4LightPosY0.z,unity_4LightPosY0.w)).xyzw + -r0.yyyy;
  r8.xyzw = (float4(unity_4LightPosZ0.x,unity_4LightPosZ0.y,unity_4LightPosZ0.z,unity_4LightPosZ0.w)).xyzw + -r0.zzzz;
  r9.xyzw = r7.xyzw * r7.xyzw;
  r9.xyzw = r6.xyzw * r6.xyzw + r9.xyzw;
  r9.xyzw = r8.xyzw * r8.xyzw + r9.xyzw;
  r9.xyzw = max(float4(9.99999997e-007,9.99999997e-007,9.99999997e-007,9.99999997e-007), r9.xyzw);
  r7.xyzw = r7.xyzw * r4.yyyy;
  r6.xyzw = r6.xyzw * r4.xxxx + r7.xyzw;
  r6.xyzw = r8.xyzw * r4.wwzw + r6.xyzw;
  r7.xyzw = rsqrt(r9.xyzw);
  r6.xyzw = r7.xyzw * r6.xyzw;
  r6.xyzw = max(float4(0,0,0,0), r6.xyzw);
  r7.xyzw = r9.xyzw * (float4(unity_4LightAtten0.x,unity_4LightAtten0.y,unity_4LightAtten0.z,unity_4LightAtten0.w)).xyzw + float4(1,1,1,1);
  r7.xyzw = float4(1,1,1,1) / r7.xyzw;
  r6.xyzw = r7.xyzw * r6.xyzw;
  r7.xyz = (float4(unity_LightColor[1].x,unity_LightColor[1].y,unity_LightColor[1].z,unity_LightColor[1].w)).xyz * r6.yyy;
  r7.xyz = (float4(unity_LightColor[0].x,unity_LightColor[0].y,unity_LightColor[0].z,unity_LightColor[0].w)).xyz * r6.xxx + r7.xyz;
  r6.xyz = (float4(unity_LightColor[2].x,unity_LightColor[2].y,unity_LightColor[2].z,unity_LightColor[2].w)).xyz * r6.zzz + r7.xyz;
  r6.xyz = (float4(unity_LightColor[3].x,unity_LightColor[3].y,unity_LightColor[3].z,unity_LightColor[3].w)).xyz * r6.www + r6.xyz;
  r7.xyz = r6.xyz * float3(0.305306017,0.305306017,0.305306017) + float3(0.682171106,0.682171106,0.682171106);
  r7.xyz = r6.xyz * r7.xyz + float3(0.0125228781,0.0125228781,0.0125228781);
  r8.xyzw = r4.xyzw * r4.ywzx;
  r9.y = dot(RecoveredVSCB8_Field3(r3.z + 3).xyzw, r8.xyzw);
  r9.z = dot(RecoveredVSCB8_Field4(r3.z + 4).xyzw, r8.xyzw);
  r9.w = dot(RecoveredVSCB8_Field5(r3.z + 5).xyzw, r8.xyzw);
  r0.w = r4.y * r4.y;
  r0.w = r4.x * r4.x + -r0.w;
  r8.xyz = RecoveredVSCB8_Field6(r3.z + 6).xyz * r0.www + r9.yzw;
  p7.xyz = r6.xyz * r7.xyz + r8.xyz;
  o9.xy = v4.xy * (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).xy + (float4(unity_LightmapST.x,unity_LightmapST.y,unity_LightmapST.z,unity_LightmapST.w)).zw;
  o0.xyzw = r2.xyzw;
  o2.x = r1.x;
  o2.y = r3.x;
  o2.z = r4.x;
  o2.w = r0.x;
  o3.x = r1.y;
  o3.y = r3.y;
  o3.z = r4.y;
  o3.w = r0.y;
  o4.x = r1.z;
  o4.y = r3.w;
  o4.z = r4.w;
  o4.w = r0.z;
  o5.zw = r2.zw;
  o5.xy = r5.xy;
  o6.xyzw = v7.xyzw;
  o9.zw = r5.xy;
  o10.xyzw = float4(0,0,0,0);
  o8.x = r2.z;
  o11.x = v8.x;
  return;
}