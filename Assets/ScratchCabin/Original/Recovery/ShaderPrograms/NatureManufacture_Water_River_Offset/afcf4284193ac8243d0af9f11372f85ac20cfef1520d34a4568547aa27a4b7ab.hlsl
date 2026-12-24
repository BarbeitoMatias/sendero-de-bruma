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
#ifndef RECOVERED_UNIFORM__Time
#define RECOVERED_UNIFORM__Time
float4 _Time;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceCameraPos
#define RECOVERED_UNIFORM__WorldSpaceCameraPos
float3 _WorldSpaceCameraPos;
#endif
#ifndef RECOVERED_UNIFORM__ProjectionParams
#define RECOVERED_UNIFORM__ProjectionParams
float4 _ProjectionParams;
#endif
#ifndef RECOVERED_UNIFORM__ScreenParams
#define RECOVERED_UNIFORM__ScreenParams
float4 _ScreenParams;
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
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; float4 unity_ProbesOcclusionArray; };
cbuffer UnityInstancing_PerDraw2 { unity_Builtins2Array_RecoveredType unity_Builtins2Array[2] : packoffset(c0); };
#endif
#ifndef RECOVERED_UNIFORM_unity_CameraInvProjection
#define RECOVERED_UNIFORM_unity_CameraInvProjection
float4x4 unity_CameraInvProjection;
#endif
#ifndef RECOVERED_UNIFORM_unity_CameraToWorld
#define RECOVERED_UNIFORM_unity_CameraToWorld
float4x4 unity_CameraToWorld;
#endif
#ifndef RECOVERED_UNIFORM__WorldSpaceLightPos0
#define RECOVERED_UNIFORM__WorldSpaceLightPos0
float4 _WorldSpaceLightPos0;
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
#ifndef RECOVERED_DECL_Recovered_Linear_Repeat_Sampler1
#define RECOVERED_DECL_Recovered_Linear_Repeat_Sampler1
SamplerState Recovered_Linear_Repeat_Sampler1;
#endif
#ifndef RECOVERED_DECL__CameraDepthTexture
#define RECOVERED_DECL__CameraDepthTexture
Texture2D<float4> _CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL_sampler_CameraDepthTexture
#define RECOVERED_DECL_sampler_CameraDepthTexture
SamplerState sampler_CameraDepthTexture;
#endif
#ifndef RECOVERED_DECL__GrabTexture
#define RECOVERED_DECL__GrabTexture
Texture2D<float4> _GrabTexture;
#endif
#ifndef RECOVERED_DECL_sampler_GrabTexture
#define RECOVERED_DECL_sampler_GrabTexture
SamplerState sampler_GrabTexture;
#endif
#ifndef RECOVERED_DECL_unity_ProbeVolumeSH
#define RECOVERED_DECL_unity_ProbeVolumeSH
Texture3D<float4> unity_ProbeVolumeSH;
#endif
#ifndef RECOVERED_DECL_samplerunity_ProbeVolumeSH
#define RECOVERED_DECL_samplerunity_ProbeVolumeSH
SamplerState samplerunity_ProbeVolumeSH;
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
#ifndef RECOVERED_DECL__Small_Cascade_Foam_Normal
#define RECOVERED_DECL__Small_Cascade_Foam_Normal
Texture2D<float4> _Small_Cascade_Foam_Normal;
#endif
#ifndef RECOVERED_DECL__BigCascadeNormal
#define RECOVERED_DECL__BigCascadeNormal
Texture2D<float4> _BigCascadeNormal;
#endif
#ifndef RECOVERED_DECL__Big_Cascade_Foam_Normal
#define RECOVERED_DECL__Big_Cascade_Foam_Normal
Texture2D<float4> _Big_Cascade_Foam_Normal;
#endif
#ifndef RECOVERED_DECL__Caustic
#define RECOVERED_DECL__Caustic
Texture2D<float4> _Caustic;
#endif
#ifndef RECOVERED_DECL_sampler_Caustic
#define RECOVERED_DECL_sampler_Caustic
SamplerState sampler_Caustic;
#endif
#ifndef RECOVERED_DECL__SmallCascade
#define RECOVERED_DECL__SmallCascade
Texture2D<float4> _SmallCascade;
#endif
#ifndef RECOVERED_DECL__BigCascade
#define RECOVERED_DECL__BigCascade
Texture2D<float4> _BigCascade;
#endif

float4 RecoveredPSCB6(uint index) { uint instanceIndex=index/8; uint fieldIndex=index%8; switch(fieldIndex) {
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


float4 RecoveredPSCB7_Field6(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.y); }
float4 RecoveredPSCB7_Field12(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.x,Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.y,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.x,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.y); }
float4 RecoveredPSCB7_Field13(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.y); }
float4 RecoveredPSCB7_Field28(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._GlobalTiling,Graph_NM_River_SSArray[instanceIndex]._WaterFlowUVRefresSpeed,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoisePower); }
float4 RecoveredPSCB7_Field27(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTessScale,Graph_NM_River_SSArray[instanceIndex].MacroWaveTessScale,Graph_NM_River_SSArray[instanceIndex]._SlowNormalScale); }
float4 RecoveredPSCB7_Field10(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.x,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.y); }
float4 RecoveredPSCB7_Field26(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamDepth,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNormalScale,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Noise_Flow_UV_Refresh_Speed); }
float4 RecoveredPSCB7_Field25(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamWaveMultiply,Graph_NM_River_SSArray[instanceIndex]._FoamWavePower,Graph_NM_River_SSArray[instanceIndex]._FoamWaveHardness,Graph_NM_River_SSArray[instanceIndex]._FoamFalloff); }
float4 RecoveredPSCB7_Field14(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.y); }
float4 RecoveredPSCB7_Field8(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.y); }
float4 RecoveredPSCB7_Field24(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FarNormalPower,Graph_NM_River_SSArray[instanceIndex]._Caustic_Tiling,Graph_NM_River_SSArray[instanceIndex]._MacroWaveNormalScale,Graph_NM_River_SSArray[instanceIndex]._MicroWaveNormalScale); }
float4 RecoveredPSCB7_Field15(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Translucency_Global_Power,Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Power); }
float4 RecoveredPSCB7_Field7(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.y); }
float4 RecoveredPSCB7_Field11(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.x,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.y); }
float4 RecoveredPSCB7_Field29(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Falloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Intensivity); }
float4 RecoveredPSCB7_Field32(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoisePower); }
float4 RecoveredPSCB7_Field33(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Triplanar_Hardness); }
float4 RecoveredPSCB7_Field31(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeSmoothness,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNormalScale); }
float4 RecoveredPSCB7_Field9(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.y); }
float4 RecoveredPSCB7_Field30(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Clean_Water_Background_Brightness,Graph_NM_River_SSArray[instanceIndex]._Distortion,Graph_NM_River_SSArray[instanceIndex]._FarNormalBlendThreshold,Graph_NM_River_SSArray[instanceIndex]._FarNormalBlendStartDistance); }
float4 RecoveredPSCB7_Field23(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._CleanFalloffMultiply,Graph_NM_River_SSArray[instanceIndex]._WaterAlphaPower,Graph_NM_River_SSArray[instanceIndex]._Translucency_Direct_Sun_Power,Graph_NM_River_SSArray[instanceIndex]._Caustic_Speed); }
float4 RecoveredPSCB7_Field1(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.x,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.y,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.z,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.w); }
float4 RecoveredPSCB7_Field22(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._EdgeFalloffMultiply,Graph_NM_River_SSArray[instanceIndex].Big_Cascade_Foam_Falloff,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFoamFalloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Blend); }
float4 RecoveredPSCB7_Field16(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Multiply,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyFallOffDistance,Graph_NM_River_SSArray[instanceIndex]._ShalowFalloffMultiply,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyMultiply); }
float4 RecoveredPSCB7_Field17(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._ShalowFalloffPower,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyPower,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTransparency,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyHardness); }
float4 RecoveredPSCB7_Field2(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._ShalowColor.x,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.y,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.z,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.w); }
float4 RecoveredPSCB7_Field0(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._DeepColor.x,Graph_NM_River_SSArray[instanceIndex]._DeepColor.y,Graph_NM_River_SSArray[instanceIndex]._DeepColor.z,Graph_NM_River_SSArray[instanceIndex]._DeepColor.w); }
float4 RecoveredPSCB7_Field18(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._CleanFalloffPower); }
float4 RecoveredPSCB7_Field19(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._WaterAlphaMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeSmoothness,Graph_NM_River_SSArray[instanceIndex]._NMFoamSmoothness,Graph_NM_River_SSArray[instanceIndex]._NMWaterSmoothness); }
float4 RecoveredPSCB7_Field3(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamColor.x,Graph_NM_River_SSArray[instanceIndex]._FoamColor.y,Graph_NM_River_SSArray[instanceIndex]._FoamColor.z,0.0); }
float4 RecoveredPSCB7_Field4(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.z,0.0); }
float4 RecoveredPSCB7_Field5(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.z,0.0); }
float4 RecoveredPSCB7_Field20(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._WaterSpecularThreshold); }
float4 RecoveredPSCB7_Field21(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Water_Specular_Close,Graph_NM_River_SSArray[instanceIndex]._Water_Specular_Far,Graph_NM_River_SSArray[instanceIndex].BackfaceAlpha,Graph_NM_River_SSArray[instanceIndex]._EdgeFalloffPower); }
float4 RecoveredPSCB7_Field34(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._AOPower,0.0,0.0,0.0); }
void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : COLOR0,
  float v7 : TEXCOORD5,
  float3 w7 : TEXCOORD8,
  float4 v8 : TEXCOORD7,
  nointerpolation uint v9 : SV_InstanceID0,
  nointerpolation uint w9 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0,
  out float4 o1 : SV_Target1,
  out float4 o2 : SV_Target2,
  out float4 o3 : SV_Target3,
  out float4 o4 : SV_Target4)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v9.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r0.y = min(1, abs(v3.z));
  r0.z = (int)r0.x * 35;
  r0.w = 1 + -r0.y;
  r1.xy = r0.ww * RecoveredPSCB7_Field6(r0.z + 6).xy + RecoveredPSCB7_Field12(r0.z + 12).zw;
  r1.xy = RecoveredPSCB7_Field13(r0.z + 13).xy * r1.xy;
  r1.xy = v1.xy * r1.xy;
  r1.zw = RecoveredPSCB7_Field28(r0.z + 28).yz * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r1.zw = frac(r1.zw);
  r0.w = 1 / RecoveredPSCB7_Field28(r0.z + 28).x;
  r2.xyzw = RecoveredPSCB7_Field13(r0.z + 13).xyzw * v1.zwzw;
  r2.xyzw = r2.xyzw * r0.wwww;
  r3.xy = r1.xy * r1.zz + r2.xy;
  r3.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredPSCB7_Field28(r0.z + 28).yz + float2(-0.5,-0.5);
  r3.zw = frac(r3.zw);
  r1.xy = r1.xy * r3.zz + r2.xy;
  r2.xy = r1.zw * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r2.xy = sin(r2.xy);
  r4.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler1, r3.xy).xyzw;
  r4.x = r4.x * r4.w;
  r4.xy = r4.xy * float2(2,2) + float2(-1,-1);
  r4.xy = RecoveredPSCB7_Field27(r0.z + 27).ww * r4.xy;
  r1.z = dot(r4.xy, r4.xy);
  r1.z = min(1, r1.z);
  r1.z = 1 + -r1.z;
  r4.z = sqrt(r1.z);
  r5.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler1, r1.xy).xyzw;
  r5.x = r5.x * r5.w;
  r5.xy = r5.xy * float2(2,2) + float2(-1,-1);
  r5.xy = RecoveredPSCB7_Field27(r0.z + 27).ww * r5.xy;
  r1.z = dot(r5.xy, r5.xy);
  r1.z = min(1, r1.z);
  r1.z = 1 + -r1.z;
  r5.z = sqrt(r1.z);
  r5.xyz = r5.xyz + -r4.xyz;
  r4.xyz = abs(r2.xxx) * r5.xyz + r4.xyz;
  r1.z = 1 + v3.z;
  r1.z = 0.5 * r1.z;
  r1.z = rsqrt(abs(r1.z));
  r1.z = 1 / r1.z;
  r5.xy = RecoveredPSCB7_Field6(r0.z + 6).xy * r1.zz;
  r5.zw = RecoveredPSCB7_Field10(r0.z + 10).zw * -r5.xy + RecoveredPSCB7_Field10(r0.z + 10).zw;
  r5.zw = RecoveredPSCB7_Field10(r0.z + 10).xy * r5.zw;
  r5.zw = v1.xy * r5.zw;
  r6.xy = RecoveredPSCB7_Field10(r0.z + 10).xy * v1.zw;
  r6.xy = r6.xy * r0.ww;
  r6.zw = r5.zw * r1.ww + r6.xy;
  r6.zw = r4.xy * float2(0.0500000007,0.0500000007) + r6.zw;
  r3.zw = r5.zw * r3.ww + r6.xy;
  r3.zw = r4.xy * float2(0.0500000007,0.0500000007) + r3.zw;
  r7.xyzw = _Foam.Sample(Recovered_Linear_Repeat_Sampler1, r6.zw).xyzw;
  r8.xyzw = _Foam.Sample(Recovered_Linear_Repeat_Sampler1, r3.zw).xyzw;
  r1.w = r8.x + -r7.x;
  r1.w = abs(r2.y) * r1.w + r7.x;
  r4.w = 9.99999996e-012 + v5.w;
  r5.z = cmp((float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x < 0);
  r5.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y + -(float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
  r6.xy = v5.xy / r4.ww;
  r7.x = cmp((float4(unity_OrthoParams.x,unity_OrthoParams.y,unity_OrthoParams.z,unity_OrthoParams.w)).w >= 1);
  if (r7.x != 0) {
    r8.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v5.xy).xyzw;
    r7.y = 1 + -r8.x;
    r7.y = r5.z ? r8.x : r7.y;
    r7.y = r7.y * r5.w + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
    r7.y = saturate(-v7.x + r7.y);
  } else {
    r8.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r6.xy).xyzw;
    r7.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r8.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
    r7.z = 1 / r7.z;
    r7.y = -v7.x + r7.z;
  }
  r7.zw = float2(0.0222222228,0.0222222228) * (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz;
  r8.xy = -(float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz * float2(0.0222222228,0.0222222228) + float2(1,1);
  r8.xy = -r8.xy + r0.yy;
  r8.xy = max(float2(0,0), r8.xy);
  r8.xy = min(float2(2,2), r8.xy);
  r7.zw = float2(1,1) / r7.zw;
  r7.zw = saturate(r8.xy * r7.zw);
  r7.zw = float2(1,1) + -r7.zw;
  r7.zw = log2(r7.zw);
  r7.zw = (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).yw * r7.zw;
  r7.zw = exp2(r7.zw);
  r0.y = min(1, r7.z);
  r7.y = RecoveredPSCB7_Field26(r0.z + 26).x + r7.y;
  r7.y = log2(abs(r7.y));
  r7.y = RecoveredPSCB7_Field25(r0.z + 25).w * r7.y;
  r7.y = exp2(r7.y);
  r7.y = min(1, r7.y);
  r1.w = r7.y * r1.w;
  r1.w = saturate(r0.y * -r1.w + r1.w);
  r8.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler1, r3.xy).xyzw;
  r9.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler1, r1.xy).xyzw;
  r1.x = r9.x + -r8.x;
  r1.x = abs(r2.x) * r1.x + r8.x;
  r1.y = RecoveredPSCB7_Field25(r0.z + 25).z * r1.x;
  r1.y = log2(abs(r1.y));
  r1.y = RecoveredPSCB7_Field25(r0.z + 25).y * r1.y;
  r1.y = exp2(r1.y);
  r1.y = saturate(RecoveredPSCB7_Field25(r0.z + 25).x * r1.y);
  r1.y = r1.w * r1.y;
  r1.w = RecoveredPSCB7_Field26(r0.z + 26).z * r1.y;
  r8.xyzw = _Side_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler1, r6.zw).xyzw;
  r8.x = r8.x * r8.w;
  r3.xy = r8.xy * float2(2,2) + float2(-1,-1);
  r8.xy = r3.xy * r1.ww;
  r2.x = dot(r8.xy, r8.xy);
  r2.x = min(1, r2.x);
  r2.x = 1 + -r2.x;
  r8.z = sqrt(r2.x);
  r3.xyzw = _Side_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler1, r3.zw).xyzw;
  r3.x = r3.x * r3.w;
  r3.xy = r3.xy * float2(2,2) + float2(-1,-1);
  r3.xy = r3.xy * r1.ww;
  r1.w = dot(r3.xy, r3.xy);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r3.z = sqrt(r1.w);
  r3.xyz = r3.xyz + -r8.xyz;
  r3.xyz = abs(r2.yyy) * r3.xyz + r8.xyz;
  r2.xy = RecoveredPSCB7_Field14(r0.z + 14).zw * float2(1.20000005,1.20000005);
  r6.zw = RecoveredPSCB7_Field8(r0.z + 8).xy * r2.xy;
  r8.y = v2.w;
  r8.w = v4.w;
  r7.yz = RecoveredPSCB7_Field8(r0.z + 8).xy * r8.yw;
  r7.yz = r7.yz * r0.ww;
  r6.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r6.zw + r7.yz;
  r6.zw = r4.xy * float2(0.0500000007,0.0500000007) + r6.zw;
  r9.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler1, r6.zw).xzyw;
  r9.x = r9.x * r9.w;
  r6.zw = r9.xz * float2(2,2) + float2(-1,-1);
  r1.w = dot(r6.zw, r6.zw);
  r1.w = min(1, r1.w);
  r1.w = 1 + -r1.w;
  r1.w = sqrt(r1.w);
  r3.w = cmp(0 < v3.z);
  r7.y = cmp(v3.z < 0);
  r3.w = (int)-r3.w + (int)r7.y;
  r9.x = (int)r3.w;
  r9.z = 1;
  r10.x = v2.z;
  r10.z = v4.z;
  r11.xz = r6.zw * r9.xz + r10.xz;
  r11.y = v3.z * r1.w;
  r12.x = v2.x;
  r12.y = v3.x;
  r12.z = v4.x;
  r13.x = dot(r12.xyz, r11.xyz);
  r14.x = v2.y;
  r14.y = v3.y;
  r14.z = v4.y;
  r13.y = dot(r14.xyz, r11.xyz);
  r10.y = v3.z;
  r1.w = dot(r10.xyz, r11.xyz);
  r6.zw = saturate(RecoveredPSCB7_Field24(r0.z + 24).wz);
  r1.w = -1 + r1.w;
  r1.w = r6.z * r1.w + 1;
  r2.xy = RecoveredPSCB7_Field15(r0.z + 15).xy * r2.xy;
  r7.yz = RecoveredPSCB7_Field15(r0.z + 15).xy * r8.yw;
  r7.yz = r7.yz * r0.ww;
  r2.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r2.xy + r7.yz;
  r2.xy = r4.xy * float2(0.0500000007,0.0500000007) + r2.xy;
  r11.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler1, r2.xy).xzyw;
  r11.x = r11.x * r11.w;
  r7.yz = r11.xz * float2(2,2) + float2(-1,-1);
  r3.w = dot(r7.yz, r7.yz);
  r3.w = min(1, r3.w);
  r3.w = 1 + -r3.w;
  r3.w = sqrt(r3.w);
  r9.xz = r7.yz * r9.xz + r10.xz;
  r9.y = v3.z * r3.w;
  r11.x = dot(r12.xyz, r9.xyz);
  r11.y = dot(r14.xyz, r9.xyz);
  r3.w = dot(r10.xyz, r9.xyz);
  r3.w = -1 + r3.w;
  r3.w = r6.w * r3.w + 1;
  r6.zw = RecoveredPSCB7_Field24(r0.z + 24).zz * r11.xy;
  r9.xy = r3.xy + r4.xy;
  r9.z = r3.z * r4.z;
  r3.x = dot(r9.xyz, r9.xyz);
  r3.x = rsqrt(r3.x);
  r3.y = r9.z * r3.x;
  r4.xy = r13.xy * RecoveredPSCB7_Field24(r0.z + 24).ww + r6.zw;
  r4.z = r3.w * r1.w;
  r1.w = dot(r4.xyz, r4.xyz);
  r1.w = rsqrt(r1.w);
  r4.xyz = r4.xyz * r1.www;
  r9.xy = r9.xy * r3.xx + r4.xy;
  r9.z = r4.z * r3.y;
  r1.w = dot(r9.xyz, r9.xyz);
  r1.w = rsqrt(r1.w);
  r3.xyz = r9.xyz * r1.www;
  r4.xy = RecoveredPSCB7_Field14(r0.z + 14).xy * -r5.xy + RecoveredPSCB7_Field14(r0.z + 14).xy;
  r6.zw = RecoveredPSCB7_Field13(r0.z + 13).zw * r4.xy;
  r6.zw = v1.xy * r6.zw;
  r3.w = RecoveredPSCB7_Field27(r0.z + 27).x * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r3.w = frac(r3.w);
  r7.yz = r6.zw * r3.ww + r2.zw;
  r4.z = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredPSCB7_Field27(r0.z + 27).x + -0.5;
  r4.z = frac(r4.z);
  r2.zw = r6.zw * r4.zz + r2.zw;
  r6.z = r3.w * 3.14159274 + 4.71238899;
  r6.z = sin(r6.z);
  r11.xyzw = _SmallCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler1, r7.yz).xyzw;
  r11.x = r11.x * r11.w;
  r9.zw = r11.xy * float2(2,2) + float2(-1,-1);
  r11.xy = RecoveredPSCB7_Field26(r0.z + 26).yy * r9.zw;
  r6.w = dot(r11.xy, r11.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r11.z = sqrt(r6.w);
  r12.xyzw = _SmallCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler1, r2.zw).xyzw;
  r12.x = r12.x * r12.w;
  r9.zw = r12.xy * float2(2,2) + float2(-1,-1);
  r12.xy = RecoveredPSCB7_Field26(r0.z + 26).yy * r9.zw;
  r6.w = dot(r12.xy, r12.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r12.z = sqrt(r6.w);
  r12.xyz = r12.xyz + -r11.xyz;
  r11.xyz = abs(r6.zzz) * r12.xyz + r11.xyz;
  r4.xy = RecoveredPSCB7_Field7(r0.z + 7).zw * r4.xy;
  r4.xy = v1.xy * r4.xy;
  r9.zw = RecoveredPSCB7_Field7(r0.z + 7).zw * v1.zw;
  r9.zw = r9.zw * r0.ww;
  r12.xy = r4.xy * r3.ww + r9.zw;
  r3.w = saturate(v6.x);
  r3.w = 1 + -r3.w;
  r12.zw = RecoveredPSCB7_Field12(r0.z + 12).xy * -r5.xy + RecoveredPSCB7_Field12(r0.z + 12).xy;
  r12.zw = RecoveredPSCB7_Field11(r0.z + 11).zw * r12.zw;
  r12.zw = v1.xy * r12.zw;
  r6.w = RecoveredPSCB7_Field26(r0.z + 26).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r6.w = frac(r6.w);
  r13.xyzw = RecoveredPSCB7_Field11(r0.z + 11).zwxy * v1.zwzw;
  r13.xyzw = r13.xyzw * r0.wwww;
  r7.w = saturate(r7.w + -r0.y);
  r9.xy = -r9.xy * r1.ww + r11.xy;
  r9.xy = r7.ww * r9.xy + r3.xy;
  r1.w = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredPSCB7_Field26(r0.z + 26).w + -0.5;
  r1.w = frac(r1.w);
  r8.x = r6.w * 3.14159274 + 4.71238899;
  r8.x = sin(r8.x);
  r14.xy = r12.zw * r6.ww + r13.xy;
  r14.xy = r9.xy * float2(0.0299999993,0.0299999993) + r14.xy;
  r14.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler1, r14.xy).xyzw;
  r12.zw = r12.zw * r1.ww + r13.xy;
  r9.xy = r9.xy * float2(0.0299999993,0.0299999993) + r12.zw;
  r15.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler1, r9.xy).xyzw;
  r1.w = r15.x + -r14.x;
  r1.w = abs(r8.x) * r1.w + r14.x;
  r1.w = log2(abs(r1.w));
  r1.w = RecoveredPSCB7_Field28(r0.z + 28).w * r1.w;
  r1.w = exp2(r1.w);
  r1.w = saturate(RecoveredPSCB7_Field29(r0.z + 29).x * r1.w);
  r14.xyzw = _SmallCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler1, r7.yz).xyzw;
  r15.xyzw = _SmallCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler1, r2.zw).xyzw;
  r2.z = r15.x + -r14.x;
  r2.z = abs(r6.z) * r2.z + r14.x;
  r2.w = log2(abs(r2.z));
  r2.w = RecoveredPSCB7_Field32(r0.z + 32).x * r2.w;
  r2.w = exp2(r2.w);
  r6.w = RecoveredPSCB7_Field32(r0.z + 32).y * r3.w;
  r2.w = r2.w * r1.w;
  r6.w = r6.w * r2.w;
  r4.xy = r4.xy * r4.zz + r9.zw;
  r9.xyzw = _Small_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler1, r12.xy).xyzw;
  r9.x = r9.x * r9.w;
  r7.yz = r9.xy * float2(2,2) + float2(-1,-1);
  r9.xy = r7.yz * r6.ww;
  r4.z = dot(r9.xy, r9.xy);
  r4.z = min(1, r4.z);
  r4.z = 1 + -r4.z;
  r9.z = sqrt(r4.z);
  r14.xyzw = _Small_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler1, r4.xy).xyzw;
  r14.x = r14.x * r14.w;
  r7.yz = r14.xy * float2(2,2) + float2(-1,-1);
  r14.xy = r7.yz * r6.ww;
  r4.z = dot(r14.xy, r14.xy);
  r4.z = min(1, r4.z);
  r4.z = 1 + -r4.z;
  r14.z = sqrt(r4.z);
  r14.xyz = r14.xyz + -r9.xyz;
  r9.xyz = abs(r6.zzz) * r14.xyz + r9.xyz;
  r14.xy = r11.xy + r9.xy;
  r14.z = r11.z * r9.z;
  r4.z = dot(r14.xyz, r14.xyz);
  r4.z = rsqrt(r4.z);
  r9.xyz = r14.xyz * r4.zzz + -r3.xyz;
  r3.xyz = r7.www * r9.xyz + r3.xyz;
  r7.yz = RecoveredPSCB7_Field7(r0.z + 7).xy * -r5.xy + RecoveredPSCB7_Field7(r0.z + 7).xy;
  r7.yz = RecoveredPSCB7_Field6(r0.z + 6).zw * r7.yz;
  r7.yz = v1.xy * r7.yz;
  r9.xy = RecoveredPSCB7_Field33(r0.z + 33).yx * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r9.xy = frac(r9.xy);
  r9.zw = RecoveredPSCB7_Field6(r0.z + 6).zw * v1.zw;
  r9.zw = r9.zw * r0.ww;
  r11.xy = r7.yz * r9.xx + r9.zw;
  r11.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredPSCB7_Field33(r0.z + 33).yx + float2(-0.5,-0.5);
  r11.zw = frac(r11.zw);
  r7.yz = r7.yz * r11.zz + r9.zw;
  r9.zw = r9.xy * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r9.zw = sin(r9.zw);
  r15.xyzw = _BigCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler1, r11.xy).xyzw;
  r15.x = r15.x * r15.w;
  r12.zw = r15.xy * float2(2,2) + float2(-1,-1);
  r15.xy = RecoveredPSCB7_Field31(r0.z + 31).ww * r12.zw;
  r6.w = dot(r15.xy, r15.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r15.z = sqrt(r6.w);
  r16.xyzw = _BigCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler1, r7.yz).xyzw;
  r16.x = r16.x * r16.w;
  r12.zw = r16.xy * float2(2,2) + float2(-1,-1);
  r16.xy = RecoveredPSCB7_Field31(r0.z + 31).ww * r12.zw;
  r6.w = dot(r16.xy, r16.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r16.z = sqrt(r6.w);
  r16.xyz = r16.xyz + -r15.xyz;
  r15.xyz = abs(r9.zzz) * r16.xyz + r15.xyz;
  r12.zw = RecoveredPSCB7_Field8(r0.z + 8).zw * r1.zz;
  r12.zw = RecoveredPSCB7_Field7(r0.z + 7).xy * -r12.zw + RecoveredPSCB7_Field7(r0.z + 7).xy;
  r12.zw = RecoveredPSCB7_Field9(r0.z + 9).xy * r12.zw;
  r12.zw = v1.xy * r12.zw;
  r13.xy = RecoveredPSCB7_Field9(r0.z + 9).xy * v1.zw;
  r13.xy = r13.xy * r0.ww;
  r16.xy = r12.zw * r9.xx + r13.xy;
  r5.xy = RecoveredPSCB7_Field9(r0.z + 9).zw * -r5.xy + RecoveredPSCB7_Field9(r0.z + 9).zw;
  r5.xy = RecoveredPSCB7_Field11(r0.z + 11).xy * r5.xy;
  r5.xy = v1.xy * r5.xy;
  r9.xy = r5.xy * r9.yy + r13.zw;
  r17.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler1, r9.xy).xyzw;
  r5.xy = r5.xy * r11.ww + r13.zw;
  r18.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler1, r5.xy).xyzw;
  r0.w = r18.x + -r17.x;
  r0.w = abs(r9.w) * r0.w + r17.x;
  r0.w = log2(abs(r0.w));
  r0.w = RecoveredPSCB7_Field32(r0.z + 32).w * r0.w;
  r0.w = exp2(r0.w);
  r0.w = saturate(RecoveredPSCB7_Field32(r0.z + 32).z * r0.w);
  r17.xyzw = BigCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler1, r11.xy).xyzw;
  r18.xyzw = BigCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler1, r7.yz).xyzw;
  r1.z = r18.x + -r17.x;
  r1.z = abs(r9.z) * r1.z + r17.x;
  r5.x = log2(abs(r1.z));
  r5.x = RecoveredPSCB7_Field31(r0.z + 31).y * r5.x;
  r5.x = exp2(r5.x);
  r5.y = RecoveredPSCB7_Field31(r0.z + 31).z * r3.w;
  r5.x = r5.x * r0.w;
  r5.y = r5.y * r5.x;
  r7.yz = r12.zw * r11.zz + r13.xy;
  r11.xyzw = _Big_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler1, r16.xy).xyzw;
  r11.x = r11.x * r11.w;
  r9.xy = r11.xy * float2(2,2) + float2(-1,-1);
  r11.xy = r9.xy * r5.yy;
  r6.w = dot(r11.xy, r11.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r11.z = sqrt(r6.w);
  r13.xyzw = _Big_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler1, r7.yz).xyzw;
  r13.x = r13.x * r13.w;
  r9.xy = r13.xy * float2(2,2) + float2(-1,-1);
  r13.xy = r9.xy * r5.yy;
  r5.y = dot(r13.xy, r13.xy);
  r5.y = min(1, r5.y);
  r5.y = 1 + -r5.y;
  r13.z = sqrt(r5.y);
  r9.xyw = r13.xyz + -r11.xyz;
  r9.xyw = abs(r9.zzz) * r9.xyw + r11.xyz;
  r11.xy = r15.xy + r9.xy;
  r11.z = r15.z * r9.w;
  r5.y = dot(r11.xyz, r11.xyz);
  r5.y = rsqrt(r5.y);
  r9.xyw = r11.xyz * r5.yyy + -r3.xyz;
  r3.xyz = r0.yyy * r9.xyw + r3.xyz;
  r9.xyw = r14.xyz * r4.zzz + -r3.xyz;
  r3.xyz = v6.yyy * r9.xyw + r3.xyz;
  r9.xyw = r11.xyz * r5.yyy + -r3.xyz;
  r3.xyz = v6.zzz * r9.xyw + r3.xyz;
  r8.z = v3.w;
  r9.xyw = -(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + r8.yzw;
  r4.z = dot(r9.xyw, r9.xyw);
  r4.z = sqrt(r4.z);
  r5.y = r4.z / RecoveredPSCB7_Field30(r0.z + 30).w;
  r5.y = log2(abs(r5.y));
  r5.y = RecoveredPSCB7_Field30(r0.z + 30).z * r5.y;
  r5.y = exp2(r5.y);
  r5.y = min(1, r5.y);
  r11.x = RecoveredPSCB7_Field24(r0.z + 24).x;
  r11.z = 1;
  r9.xyw = r3.xyz * r11.xxz + -r3.xyz;
  r3.xyz = r5.yyy * r9.xyw + r3.xyz;
  r5.y = dot(r3.xyz, r3.xyz);
  r5.y = rsqrt(r5.y);
  r9.xy = r5.yy * r3.xy;
  r11.xy = RecoveredPSCB7_Field30(r0.z + 30).yy * r9.xy;
  r11.zw = float2(1,1) / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy;
  r9.xy = r9.xy * RecoveredPSCB7_Field30(r0.z + 30).yy + r6.xy;
  r9.xy = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy * r9.xy;
  r9.xy = floor(r9.xy);
  r9.xy = float2(0.5,0.5) + r9.xy;
  r9.xy = r9.xy * abs(r11.zw);
  r13.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r9.xy).xyzw;
  r5.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r13.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r5.y = 1 / r5.y;
  r5.y = -v7.x + r5.y;
  r6.xy = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy * r6.xy;
  r6.xy = floor(r6.xy);
  r6.xy = float2(0.5,0.5) + r6.xy;
  r6.xy = r6.xy * abs(r11.zw);
  r6.w = saturate(r5.y);
  r9.xy = r11.xy / r4.ww;
  r9.xy = r6.ww * r9.xy + r6.xy;
  r4.w = cmp(r5.y >= 0);
  r11.xy = r4.ww ? r9.xy : r6.xy;
  r13.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r11.xy).xyzw;
  r6.xyw = RecoveredPSCB7_Field30(r0.z + 30).xxx * r13.xyz;
  r4.w = RecoveredPSCB7_Field23(r0.z + 23).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r14.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r11.xy).xyzw;
  r11.z = 1 + -r14.x;
  r9.xyw = r11.xyz * float3(2,2,2) + float3(-1,-1,-1);
  r15.xyzw = (float4(unity_CameraInvProjection[0][1],unity_CameraInvProjection[1][1],unity_CameraInvProjection[2][1],unity_CameraInvProjection[3][1])).xyzw * r9.yyyy;
  r15.xyzw = (float4(unity_CameraInvProjection[0][0],unity_CameraInvProjection[1][0],unity_CameraInvProjection[2][0],unity_CameraInvProjection[3][0])).xyzw * r9.xxxx + r15.xyzw;
  r15.xyzw = (float4(unity_CameraInvProjection[0][2],unity_CameraInvProjection[1][2],unity_CameraInvProjection[2][2],unity_CameraInvProjection[3][2])).xyzw * r9.wwww + r15.xyzw;
  r15.xyzw = (float4(unity_CameraInvProjection[0][3],unity_CameraInvProjection[1][3],unity_CameraInvProjection[2][3],unity_CameraInvProjection[3][3])).xyzw + r15.xyzw;
  r9.xyw = r15.xyz / r15.www;
  r9.xyw = float3(1,1,-1) * r9.xyw;
  r15.xyzw = (float4(unity_CameraToWorld[0][1],unity_CameraToWorld[1][1],unity_CameraToWorld[2][1],unity_CameraToWorld[3][1])).zyxz * r9.yyyy;
  r15.xyzw = (float4(unity_CameraToWorld[0][0],unity_CameraToWorld[1][0],unity_CameraToWorld[2][0],unity_CameraToWorld[3][0])).zyxz * r9.xxxx + r15.xyzw;
  r15.xyzw = (float4(unity_CameraToWorld[0][2],unity_CameraToWorld[1][2],unity_CameraToWorld[2][2],unity_CameraToWorld[3][2])).zyxz * r9.wwww + r15.xyzw;
  r15.xyzw = (float4(unity_CameraToWorld[0][3],unity_CameraToWorld[1][3],unity_CameraToWorld[2][3],unity_CameraToWorld[3][3])).zyxz + r15.xyzw;
  r17.xyzw = r4.wwww * float4(0.790000021,0.730000019,0.75999999,0.790000021) + r15.wyzw;
  r9.xyw = log2(abs(r10.xyz));
  r9.xyw = RecoveredPSCB7_Field33(r0.z + 33).www * r9.xyw;
  r9.xyw = exp2(r9.xyw);
  r5.y = r9.x + r9.y;
  r5.y = r5.y + r9.w;
  r5.y = 9.99999975e-006 + r5.y;
  r9.xyw = r9.xyw / r5.yyy;
  r11.xyw = cmp(float3(0,0,0) < r10.xyz);
  r10.xyz = cmp(r10.xyz < float3(0,0,0));
  r10.xyz = (int3)-r11.xyw + (int3)r10.xyz;
  r10.xyz = (int3)r10.xyz;
  r18.xyzw = RecoveredPSCB7_Field24(r0.z + 24).yyyy * r17.xyzw;
  r10.w = 1;
  r18.xyzw = r18.xyzw * r10.xwyw;
  r19.xyzw = _Caustic.Sample(sampler_Caustic, r18.xy).xyzw;
  r18.xyzw = _Caustic.Sample(sampler_Caustic, r18.zw).xyzw;
  r11.xy = RecoveredPSCB7_Field24(r0.z + 24).yy * r17.zy;
  r12.zw = float2(-1,1) * r10.zw;
  r11.xy = r12.zw * r11.xy;
  r17.xyzw = _Caustic.Sample(sampler_Caustic, r11.xy).xyzw;
  r11.xyw = r18.xyz * r9.yyy;
  r11.xyw = r19.xyz * r9.xxx + r11.xyw;
  r11.xyw = r17.xyz * r9.www + r11.xyw;
  r15.xyzw = r4.wwww * float4(-1.07000005,-1.07000005,-1.07000005,-1.07000005) + r15.xyzw;
  r17.xyzw = RecoveredPSCB7_Field24(r0.z + 24).yyyy * r15.xyzw;
  r10.xyzw = r17.xyzw * r10.xwyw;
  r17.xyzw = _Caustic.Sample(sampler_Caustic, r10.xy).xyzw;
  r10.xyzw = _Caustic.Sample(sampler_Caustic, r10.zw).xyzw;
  r14.yz = RecoveredPSCB7_Field24(r0.z + 24).yy * r15.zy;
  r12.zw = r14.yz * r12.zw;
  r15.xyzw = _Caustic.Sample(sampler_Caustic, r12.zw).xyzw;
  r10.xyz = r10.xyz * r9.yyy;
  r10.xyz = r17.xyz * r9.xxx + r10.xyz;
  r9.xyw = r15.xyz * r9.www + r10.xyz;
  r9.xyw = min(r11.xyw, r9.xyw);
  r9.xyw = saturate(RecoveredPSCB7_Field29(r0.z + 29).zzz * r9.xyw);
  r10.xyz = r6.xyw / RecoveredPSCB7_Field29(r0.z + 29).www;
  r9.xyw = RecoveredPSCB7_Field1(r0.z + 1).xyz * r9.xyw;
  r9.xyw = log2(abs(r9.xyw));
  r9.xyw = RecoveredPSCB7_Field29(r0.z + 29).www * r9.xyw;
  r9.xyw = exp2(r9.xyw);
  r9.xyw = r9.xyw * RecoveredPSCB7_Field29(r0.z + 29).www + r10.xyz;
  r9.xyw = -r13.xyz * RecoveredPSCB7_Field30(r0.z + 30).xxx + r9.xyw;
  r6.xyw = RecoveredPSCB7_Field22(r0.z + 22).www * r9.xyw + r6.xyw;
  if (r7.x != 0) {
    r4.w = r5.z ? r14.x : r11.z;
    r4.w = r4.w * r5.w + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
    r4.w = saturate(-v7.x + r4.w);
  } else {
    r5.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r14.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
    r5.y = 1 / r5.y;
    r4.w = -v7.x + r5.y;
  }
  r5.yz = RecoveredPSCB7_Field16(r0.z + 16).xz * r4.ww;
  r5.z = log2(abs(r5.z));
  r5.z = -RecoveredPSCB7_Field17(r0.z + 17).x * r5.z;
  r5.z = exp2(r5.z);
  r5.w = RecoveredPSCB7_Field17(r0.z + 17).z * r0.y;
  r7.x = 100 + -r5.z;
  r5.z = saturate(r5.w * r7.x + r5.z);
  r9.xyw = RecoveredPSCB7_Field2(r0.z + 2).xyz + -RecoveredPSCB7_Field0(r0.z + 0).xyz;
  r9.xyw = r5.zzz * r9.xyw + RecoveredPSCB7_Field0(r0.z + 0).xyz;
  r10.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler1, r2.xy).xyzw;
  r1.w = r2.z * r1.w;
  r1.x = RecoveredPSCB7_Field18(r0.z + 18).y * r1.x;
  r1.x = r10.x * RecoveredPSCB7_Field18(r0.z + 18).y + r1.x;
  r2.x = r1.w * RecoveredPSCB7_Field18(r0.z + 18).z + -r1.x;
  r1.x = r7.w * r2.x + r1.x;
  r0.w = r1.z * r0.w;
  r1.z = RecoveredPSCB7_Field18(r0.z + 18).x * r0.w;
  r0.w = r0.w * RecoveredPSCB7_Field18(r0.z + 18).x + -r1.x;
  r0.w = r0.y * r0.w + r1.x;
  r1.x = r1.w * RecoveredPSCB7_Field18(r0.z + 18).z + -r0.w;
  r0.w = v6.y * r1.x + r0.w;
  r1.x = r1.z * r0.y + -r0.w;
  r0.w = v6.z * r1.x + r0.w;
  r0.w = RecoveredPSCB7_Field17(r0.z + 17).w * r0.w;
  r0.w = log2(abs(r0.w));
  r0.w = RecoveredPSCB7_Field17(r0.z + 17).y * r0.w;
  r0.w = exp2(r0.w);
  r0.w = RecoveredPSCB7_Field16(r0.z + 16).w * r0.w;
  r1.x = r4.z / RecoveredPSCB7_Field16(r0.z + 16).y;
  r0.w = r1.x * -r0.w + r0.w;
  r5.y = saturate(r5.y);
  r1.x = log2(r5.y);
  r1.x = RecoveredPSCB7_Field15(r0.z + 15).w * r1.x;
  r1.x = exp2(r1.x);
  r1.x = min(1, r1.x);
  r0.w = -r1.x + r0.w;
  r0.w = saturate(1 + r0.w);
  r1.xzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r8.yzw;
  r2.x = dot(r1.xzw, r1.xzw);
  r2.x = rsqrt(r2.x);
  r1.xzw = r2.xxx * r1.xzw;
  r2.xyz = -r8.yzw * (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r4.z = dot(r2.xyz, r2.xyz);
  r4.z = rsqrt(r4.z);
  r2.xyz = r4.zzz * r2.xyz;
  r1.x = dot(r1.xzw, r2.xyz);
  r1.x = saturate(-r1.x);
  r1.x = RecoveredPSCB7_Field23(r0.z + 23).z * r1.x;
  r1.x = r1.x * r0.w;
  r0.w = saturate(r0.w * RecoveredPSCB7_Field15(r0.z + 15).z + r1.x);
  r1.xzw = RecoveredPSCB7_Field2(r0.z + 2).xyz + -r9.xyw;
  r1.xzw = r0.www * r1.xzw + r9.xyw;
  r0.w = saturate(RecoveredPSCB7_Field19(r0.z + 19).x * r4.w);
  r0.w = log2(r0.w);
  r0.w = RecoveredPSCB7_Field23(r0.z + 23).y * r0.w;
  r0.w = exp2(r0.w);
  r0.w = min(1, r0.w);
  r2.xyz = r1.xzw * r6.xyw;
  r1.xzw = -r1.xzw * r6.xyw + r1.xzw;
  r1.xzw = r0.www * r1.xzw + r2.xyz;
  r0.w = saturate(RecoveredPSCB7_Field23(r0.z + 23).x * r4.w);
  r0.w = log2(r0.w);
  r0.w = RecoveredPSCB7_Field18(r0.z + 18).w * r0.w;
  r0.w = exp2(r0.w);
  r0.w = min(1, r0.w);
  r1.xzw = r1.xzw + -r6.xyw;
  r1.xzw = r0.www * r1.xzw + r6.xyw;
  r2.xyz = RecoveredPSCB7_Field3(r0.z + 3).xyz + -r1.xzw;
  r2.xyz = r1.yyy * r2.xyz + r1.xzw;
  r10.xyzw = _SmallCascade.Sample(Recovered_Linear_Repeat_Sampler1, r12.xy).xyzw;
  r4.xyzw = _SmallCascade.Sample(Recovered_Linear_Repeat_Sampler1, r4.xy).xyzw;
  r0.w = r4.x + -r10.x;
  r0.w = abs(r6.z) * r0.w + r10.x;
  r0.w = r0.w * r3.w;
  r0.w = r0.w * r2.w;
  r2.w = log2(abs(r0.w));
  r2.w = RecoveredPSCB7_Field22(r0.z + 22).z * r2.w;
  r2.w = exp2(r2.w);
  r2.w = min(1, r2.w);
  r4.x = r7.w * r2.w;
  r4.yzw = r0.www * RecoveredPSCB7_Field4(r0.z + 4).xyz + -r2.xyz;
  r2.xyz = r4.xxx * r4.yzw + r2.xyz;
  r6.xyzw = _BigCascade.Sample(Recovered_Linear_Repeat_Sampler1, r16.xy).xyzw;
  r7.xyzw = _BigCascade.Sample(Recovered_Linear_Repeat_Sampler1, r7.yz).xyzw;
  r4.y = r7.x + -r6.x;
  r4.y = abs(r9.z) * r4.y + r6.x;
  r3.w = r4.y * r3.w;
  r3.w = r3.w * r5.x;
  r4.y = log2(abs(r3.w));
  r4.y = RecoveredPSCB7_Field22(r0.z + 22).y * r4.y;
  r4.y = exp2(r4.y);
  r4.y = min(1, r4.y);
  r0.y = r4.y * r0.y;
  r5.xyw = r3.www * RecoveredPSCB7_Field5(r0.z + 5).xyz + -r2.xyz;
  r2.xyz = r0.yyy * r5.xyw + r2.xyz;
  r5.xyw = r0.www * RecoveredPSCB7_Field4(r0.z + 4).xyz + -r1.xzw;
  r5.xyw = r2.www * r5.xyw + r1.xzw;
  r5.xyw = r5.xyw + -r2.xyz;
  r2.xyz = v6.yyy * r5.xyw + r2.xyz;
  r5.xyw = r3.www * RecoveredPSCB7_Field5(r0.z + 5).xyz + -r1.xzw;
  r1.xzw = r4.yyy * r5.xyw + r1.xzw;
  r1.xzw = r1.xzw + -r2.xyz;
  r1.xzw = v6.zzz * r1.xzw + r2.xyz;
  r0.w = log2(r5.z);
  r0.w = RecoveredPSCB7_Field20(r0.z + 20).w * r0.w;
  r0.w = exp2(r0.w);
  r0.w = min(1, r0.w);
  r2.x = RecoveredPSCB7_Field21(r0.z + 21).x + -RecoveredPSCB7_Field21(r0.z + 21).y;
  r0.w = r0.w * r2.x + RecoveredPSCB7_Field21(r0.z + 21).y;
  r2.xyz = RecoveredPSCB7_Field20(r0.z + 20).zyx + -r0.www;
  r2.x = r1.y * r2.x + r0.w;
  r3.w = RecoveredPSCB7_Field20(r0.z + 20).y + -r2.x;
  r2.x = r4.x * r3.w + r2.x;
  r3.w = RecoveredPSCB7_Field20(r0.z + 20).x + -r2.x;
  r2.x = r0.y * r3.w + r2.x;
  r2.y = r2.w * r2.y + r0.w;
  r2.y = r2.y + -r2.x;
  r2.x = v6.y * r2.y + r2.x;
  r0.w = r4.y * r2.z + r0.w;
  r0.w = r0.w + -r2.x;
  r2.xyz = v6.zzz * r0.www + r2.xxx;
  r4.zw = RecoveredPSCB7_Field19(r0.z + 19).zy + -RecoveredPSCB7_Field19(r0.z + 19).ww;
  r0.w = r1.y * r4.z + RecoveredPSCB7_Field19(r0.z + 19).w;
  r1.y = RecoveredPSCB7_Field19(r0.z + 19).y + -r0.w;
  r0.w = r4.x * r1.y + r0.w;
  r1.y = RecoveredPSCB7_Field31(r0.z + 31).x + -r0.w;
  r0.y = r0.y * r1.y + r0.w;
  r0.w = r2.w * r4.w + RecoveredPSCB7_Field19(r0.z + 19).w;
  r0.w = r0.w + -r0.y;
  r0.y = v6.y * r0.w + r0.y;
  r0.w = RecoveredPSCB7_Field31(r0.z + 31).x + -RecoveredPSCB7_Field19(r0.z + 19).w;
  r0.w = r4.y * r0.w + RecoveredPSCB7_Field19(r0.z + 19).w;
  r0.w = r0.w + -r0.y;
  o1.w = v6.z * r0.w + r0.y;
  r4.x = dot(v2.xyz, r3.xyz);
  r4.y = dot(v3.xyz, r3.xyz);
  r4.z = dot(v4.xyz, r3.xyz);
  r0.y = dot(r4.xyz, r4.xyz);
  r0.y = rsqrt(r0.y);
  r3.xyz = r4.xyz * r0.yyy;
  r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r0.y != 0) {
    r0.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r4.xyz;
    r4.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r4.xyz;
    r4.xyz = r0.www ? r4.xyz : r8.yzw;
    r4.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r4.xyz;
    r4.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r4.xyz;
    r0.w = 0.25 * r4.y;
    r1.y = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r2.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r0.w = max(r1.y, r0.w);
    r4.x = min(r0.w, r2.w);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
    r6.xyz = float3(0.25,0,0) + r4.xzw;
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
    r4.xyz = float3(0.5,0,0) + r4.xzw;
    r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
    r3.w = 1;
    r5.x = dot(r5.xyzw, r3.xyzw);
    r5.y = dot(r6.xyzw, r3.xyzw);
    r5.z = dot(r4.xyzw, r3.xyzw);
  } else {
    r0.w = (uint)r0.x << 3;
    r3.w = 1;
    r5.x = dot(RecoveredPSCB6(r0.w+0).xyzw, r3.xyzw);
    r5.y = dot(RecoveredPSCB6(r0.w+1).xyzw, r3.xyzw);
    r5.z = dot(RecoveredPSCB6(r0.w+2).xyzw, r3.xyzw);
  }
  r4.xyz = w7.xyz + r5.xyz;
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = log2(r4.xyz);
  r4.xyz = float3(0.416666657,0.416666657,0.416666657) * r4.xyz;
  r4.xyz = exp2(r4.xyz);
  r4.xyz = r4.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r4.xyz = max(float3(0,0,0), r4.xyz);
  r4.xyz = RecoveredPSCB7_Field34(r0.z + 34).xxx * r4.xyz;
  r0.w = max(r2.z, r2.z);
  r0.w = max(r0.w, r2.z);
  r0.w = 1 + -r0.w;
  r1.xyz = r1.xzw * r0.www;
  r4.xyz = r1.xyz * r4.xyz;
  o2.xyz = r3.xyz * float3(0.5,0.5,0.5) + float3(0.5,0.5,0.5);
  if (r0.y != 0) {
    r0.y = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r3.xyz;
    r3.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r3.xyz;
    r3.xyz = r0.yyy ? r3.xyz : r8.yzw;
    r3.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r3.xyz;
    r3.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r3.xyz;
    r0.y = r3.y * 0.25 + 0.75;
    r0.w = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r3.x = max(r0.y, r0.w);
    o4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
  } else {
    r0.x = (uint)r0.x << 3;
    o4.xyzw = RecoveredPSCB6(r0.x+7).xyzw;
  }
  o3.xyz = exp2(-r4.xyz);
  o0.w = RecoveredPSCB7_Field34(r0.z + 34).x;
  o0.xyz = r1.xyz;
  o1.xyz = r2.xyz;
  o2.w = 1;
  o3.w = 1;
  return;
}