#ifndef RECOVERED_UNIFORM__SmallCascadeAngleFalloff
#define RECOVERED_UNIFORM__SmallCascadeAngleFalloff
float _SmallCascadeAngleFalloff;
#endif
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
#ifndef RECOVERED_UNIFORM__LightColor0
#define RECOVERED_UNIFORM__LightColor0
float4 _LightColor0;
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
struct unity_Builtins2Array_RecoveredType { float4 unity_SHArArray; float4 unity_SHAgArray; float4 unity_SHAbArray; float4 unity_SHBrArray; float4 unity_SHBgArray; float4 unity_SHBbArray; float4 unity_SHCArray; };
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
#ifndef RECOVERED_UNIFORM_unity_OcclusionMaskSelector
#define RECOVERED_UNIFORM_unity_OcclusionMaskSelector
float4 unity_OcclusionMaskSelector;
#endif
#ifndef RECOVERED_UNIFORM__LightShadowData
#define RECOVERED_UNIFORM__LightShadowData
float4 _LightShadowData;
#endif
#ifndef RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
#define RECOVERED_UNIFORM_unity_ShadowFadeCenterAndType
float4 unity_ShadowFadeCenterAndType;
#endif
#ifndef RECOVERED_UNIFORM_unity_MatrixV
#define RECOVERED_UNIFORM_unity_MatrixV
float4x4 unity_MatrixV;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogColor
#define RECOVERED_UNIFORM_unity_FogColor
float4 unity_FogColor;
#endif
#ifndef RECOVERED_UNIFORM_unity_FogParams
#define RECOVERED_UNIFORM_unity_FogParams
float4 unity_FogParams;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_BoxMax
#define RECOVERED_UNIFORM_unity_SpecCube0_BoxMax
float4 unity_SpecCube0_BoxMax;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_BoxMin
#define RECOVERED_UNIFORM_unity_SpecCube0_BoxMin
float4 unity_SpecCube0_BoxMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_ProbePosition
#define RECOVERED_UNIFORM_unity_SpecCube0_ProbePosition
float4 unity_SpecCube0_ProbePosition;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube0_HDR
#define RECOVERED_UNIFORM_unity_SpecCube0_HDR
float4 unity_SpecCube0_HDR;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_BoxMax
#define RECOVERED_UNIFORM_unity_SpecCube1_BoxMax
float4 unity_SpecCube1_BoxMax;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_BoxMin
#define RECOVERED_UNIFORM_unity_SpecCube1_BoxMin
float4 unity_SpecCube1_BoxMin;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_ProbePosition
#define RECOVERED_UNIFORM_unity_SpecCube1_ProbePosition
float4 unity_SpecCube1_ProbePosition;
#endif
#ifndef RECOVERED_UNIFORM_unity_SpecCube1_HDR
#define RECOVERED_UNIFORM_unity_SpecCube1_HDR
float4 unity_SpecCube1_HDR;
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
#ifndef RECOVERED_DECL_Recovered_Linear_Repeat_Sampler4
#define RECOVERED_DECL_Recovered_Linear_Repeat_Sampler4
SamplerState Recovered_Linear_Repeat_Sampler4;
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
#ifndef RECOVERED_DECL__ShadowMapTexture
#define RECOVERED_DECL__ShadowMapTexture
Texture2D<float4> _ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_sampler_ShadowMapTexture
#define RECOVERED_DECL_sampler_ShadowMapTexture
SamplerState sampler_ShadowMapTexture;
#endif
#ifndef RECOVERED_DECL_unity_ShadowMask
#define RECOVERED_DECL_unity_ShadowMask
Texture2D<float4> unity_ShadowMask;
#endif
#ifndef RECOVERED_DECL_samplerunity_ShadowMask
#define RECOVERED_DECL_samplerunity_ShadowMask
SamplerState samplerunity_ShadowMask;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube0
#define RECOVERED_DECL_unity_SpecCube0
TextureCube<float4> unity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_samplerunity_SpecCube0
#define RECOVERED_DECL_samplerunity_SpecCube0
SamplerState samplerunity_SpecCube0;
#endif
#ifndef RECOVERED_DECL_unity_SpecCube1
#define RECOVERED_DECL_unity_SpecCube1
TextureCube<float4> unity_SpecCube1;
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

float4 RecoveredPSCB10(uint index) { uint instanceIndex=index/7; uint fieldIndex=index%7; switch(fieldIndex) {
case 0: return float4(unity_Builtins2Array[instanceIndex].unity_SHArArray.x,unity_Builtins2Array[instanceIndex].unity_SHArArray.y,unity_Builtins2Array[instanceIndex].unity_SHArArray.z,unity_Builtins2Array[instanceIndex].unity_SHArArray.w);
case 1: return float4(unity_Builtins2Array[instanceIndex].unity_SHAgArray.x,unity_Builtins2Array[instanceIndex].unity_SHAgArray.y,unity_Builtins2Array[instanceIndex].unity_SHAgArray.z,unity_Builtins2Array[instanceIndex].unity_SHAgArray.w);
case 2: return float4(unity_Builtins2Array[instanceIndex].unity_SHAbArray.x,unity_Builtins2Array[instanceIndex].unity_SHAbArray.y,unity_Builtins2Array[instanceIndex].unity_SHAbArray.z,unity_Builtins2Array[instanceIndex].unity_SHAbArray.w);
case 3: return float4(unity_Builtins2Array[instanceIndex].unity_SHBrArray.x,unity_Builtins2Array[instanceIndex].unity_SHBrArray.y,unity_Builtins2Array[instanceIndex].unity_SHBrArray.z,unity_Builtins2Array[instanceIndex].unity_SHBrArray.w);
case 4: return float4(unity_Builtins2Array[instanceIndex].unity_SHBgArray.x,unity_Builtins2Array[instanceIndex].unity_SHBgArray.y,unity_Builtins2Array[instanceIndex].unity_SHBgArray.z,unity_Builtins2Array[instanceIndex].unity_SHBgArray.w);
case 5: return float4(unity_Builtins2Array[instanceIndex].unity_SHBbArray.x,unity_Builtins2Array[instanceIndex].unity_SHBbArray.y,unity_Builtins2Array[instanceIndex].unity_SHBbArray.z,unity_Builtins2Array[instanceIndex].unity_SHBbArray.w);
case 6: return float4(unity_Builtins2Array[instanceIndex].unity_SHCArray.x,unity_Builtins2Array[instanceIndex].unity_SHCArray.y,unity_Builtins2Array[instanceIndex].unity_SHCArray.z,unity_Builtins2Array[instanceIndex].unity_SHCArray.w);
default: return 0; } }


























































// 3Dmigoto declarations
#define cmp -


float4 RecoveredPSCB11_Field6(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.y); }
float4 RecoveredPSCB11_Field12(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.x,Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.y,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.x,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.y); }
float4 RecoveredPSCB11_Field13(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.y); }
float4 RecoveredPSCB11_Field28(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._GlobalTiling,Graph_NM_River_SSArray[instanceIndex]._WaterFlowUVRefresSpeed,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoisePower); }
float4 RecoveredPSCB11_Field27(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTessScale,Graph_NM_River_SSArray[instanceIndex].MacroWaveTessScale,Graph_NM_River_SSArray[instanceIndex]._SlowNormalScale); }
float4 RecoveredPSCB11_Field10(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.x,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.y); }
float4 RecoveredPSCB11_Field26(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamDepth,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNormalScale,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Noise_Flow_UV_Refresh_Speed); }
float4 RecoveredPSCB11_Field25(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamWaveMultiply,Graph_NM_River_SSArray[instanceIndex]._FoamWavePower,Graph_NM_River_SSArray[instanceIndex]._FoamWaveHardness,Graph_NM_River_SSArray[instanceIndex]._FoamFalloff); }
float4 RecoveredPSCB11_Field14(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.y); }
float4 RecoveredPSCB11_Field8(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.y); }
float4 RecoveredPSCB11_Field24(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FarNormalPower,Graph_NM_River_SSArray[instanceIndex]._Caustic_Tiling,Graph_NM_River_SSArray[instanceIndex]._MacroWaveNormalScale,Graph_NM_River_SSArray[instanceIndex]._MicroWaveNormalScale); }
float4 RecoveredPSCB11_Field15(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Translucency_Global_Power,Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Power); }
float4 RecoveredPSCB11_Field7(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.y); }
float4 RecoveredPSCB11_Field11(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.x,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.y); }
float4 RecoveredPSCB11_Field29(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Falloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Intensivity); }
float4 RecoveredPSCB11_Field32(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoisePower); }
float4 RecoveredPSCB11_Field33(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Triplanar_Hardness); }
float4 RecoveredPSCB11_Field31(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeSmoothness,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNormalScale); }
float4 RecoveredPSCB11_Field9(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.y); }
float4 RecoveredPSCB11_Field30(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Clean_Water_Background_Brightness,Graph_NM_River_SSArray[instanceIndex]._Distortion,Graph_NM_River_SSArray[instanceIndex]._FarNormalBlendThreshold,Graph_NM_River_SSArray[instanceIndex]._FarNormalBlendStartDistance); }
float4 RecoveredPSCB11_Field23(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._CleanFalloffMultiply,Graph_NM_River_SSArray[instanceIndex]._WaterAlphaPower,Graph_NM_River_SSArray[instanceIndex]._Translucency_Direct_Sun_Power,Graph_NM_River_SSArray[instanceIndex]._Caustic_Speed); }
float4 RecoveredPSCB11_Field1(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.x,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.y,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.z,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.w); }
float4 RecoveredPSCB11_Field22(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._EdgeFalloffMultiply,Graph_NM_River_SSArray[instanceIndex].Big_Cascade_Foam_Falloff,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFoamFalloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Blend); }
float4 RecoveredPSCB11_Field16(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Multiply,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyFallOffDistance,Graph_NM_River_SSArray[instanceIndex]._ShalowFalloffMultiply,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyMultiply); }
float4 RecoveredPSCB11_Field17(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._ShalowFalloffPower,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyPower,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTransparency,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyHardness); }
float4 RecoveredPSCB11_Field2(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._ShalowColor.x,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.y,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.z,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.w); }
float4 RecoveredPSCB11_Field0(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._DeepColor.x,Graph_NM_River_SSArray[instanceIndex]._DeepColor.y,Graph_NM_River_SSArray[instanceIndex]._DeepColor.z,Graph_NM_River_SSArray[instanceIndex]._DeepColor.w); }
float4 RecoveredPSCB11_Field18(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._CleanFalloffPower); }
float4 RecoveredPSCB11_Field19(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._WaterAlphaMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeSmoothness,Graph_NM_River_SSArray[instanceIndex]._NMFoamSmoothness,Graph_NM_River_SSArray[instanceIndex]._NMWaterSmoothness); }
float4 RecoveredPSCB11_Field3(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamColor.x,Graph_NM_River_SSArray[instanceIndex]._FoamColor.y,Graph_NM_River_SSArray[instanceIndex]._FoamColor.z,0.0); }
float4 RecoveredPSCB11_Field4(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.z,0.0); }
float4 RecoveredPSCB11_Field5(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.z,0.0); }
float4 RecoveredPSCB11_Field21(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Water_Specular_Close,Graph_NM_River_SSArray[instanceIndex]._Water_Specular_Far,Graph_NM_River_SSArray[instanceIndex].BackfaceAlpha,Graph_NM_River_SSArray[instanceIndex]._EdgeFalloffPower); }
float4 RecoveredPSCB11_Field20(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._WaterSpecularThreshold); }
float4 RecoveredPSCB11_Field34(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._AOPower,0.0,0.0,0.0); }
void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : COLOR0,
  float v7 : TEXCOORD5,
  float3 w7 : TEXCOORD6,
  float4 v8 : TEXCOORD7,
  float4 v9 : TEXCOORD8,
  float4 v10 : TEXCOORD9,
  nointerpolation uint v11 : SV_InstanceID0,
  nointerpolation uint w11 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v11.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r1.x = v2.w;
  r1.y = v3.w;
  r1.z = v4.w;
  r0.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r1.xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = rsqrt(r1.w);
  r2.xyz = r1.www * r0.yzw;
  r2.w = min(1, abs(v3.z));
  r3.x = (int)r0.x * 35;
  r3.y = 1 + -r2.w;
  r3.yz = r3.yy * RecoveredPSCB11_Field6(r3.x + 6).yx + RecoveredPSCB11_Field12(r3.x + 12).wz;
  r3.yz = RecoveredPSCB11_Field13(r3.x + 13).yx * r3.yz;
  r3.yz = v1.yx * r3.yz;
  r4.xy = RecoveredPSCB11_Field28(r3.x + 28).yz * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r4.xy = frac(r4.xy);
  r3.w = 1 / RecoveredPSCB11_Field28(r3.x + 28).x;
  r5.xyzw = RecoveredPSCB11_Field13(r3.x + 13).xyzw * v1.zwzw;
  r5.xyzw = r5.xyzw * r3.wwww;
  r4.zw = r3.yz * r4.xx + r5.xy;
  r6.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredPSCB11_Field28(r3.x + 28).yz + float2(-0.5,-0.5);
  r6.xy = frac(r6.xy);
  r3.yz = r3.yz * r6.xx + r5.xy;
  r5.xy = r4.xy * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r5.xy = sin(r5.xy);
  r7.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler4, r4.zw).xyzw;
  r7.x = r7.x * r7.w;
  r6.xz = r7.xy * float2(2,2) + float2(-1,-1);
  r7.xy = RecoveredPSCB11_Field27(r3.x + 27).ww * r6.xz;
  r4.x = dot(r7.xy, r7.xy);
  r4.x = min(1, r4.x);
  r4.x = 1 + -r4.x;
  r7.z = sqrt(r4.x);
  r8.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler4, r3.yz).xyzw;
  r8.x = r8.x * r8.w;
  r6.xz = r8.xy * float2(2,2) + float2(-1,-1);
  r8.xy = RecoveredPSCB11_Field27(r3.x + 27).ww * r6.xz;
  r4.x = dot(r8.xy, r8.xy);
  r4.x = min(1, r4.x);
  r4.x = 1 + -r4.x;
  r8.z = sqrt(r4.x);
  r6.xzw = r8.xyz + -r7.xyz;
  r6.xzw = abs(r5.xxx) * r6.xzw + r7.xyz;
  r4.x = 1 + v3.z;
  r4.x = 0.5 * r4.x;
  r4.x = rsqrt(abs(r4.x));
  r4.x = 1 / r4.x;
  r7.xy = RecoveredPSCB11_Field6(r3.x + 6).yx * r4.xx;
  r7.zw = RecoveredPSCB11_Field10(r3.x + 10).wz * -r7.xy + RecoveredPSCB11_Field10(r3.x + 10).wz;
  r7.zw = RecoveredPSCB11_Field10(r3.x + 10).yx * r7.zw;
  r7.zw = v1.yx * r7.zw;
  r8.xy = RecoveredPSCB11_Field10(r3.x + 10).xy * v1.zw;
  r8.xy = r8.xy * r3.ww;
  r8.zw = r7.zw * r4.yy + r8.xy;
  r8.zw = r6.xz * float2(0.0500000007,0.0500000007) + r8.zw;
  r7.zw = r7.zw * r6.yy + r8.xy;
  r7.zw = r6.xz * float2(0.0500000007,0.0500000007) + r7.zw;
  r9.xyzw = _Foam.Sample(Recovered_Linear_Repeat_Sampler4, r8.zw).xyzw;
  r10.xyzw = _Foam.Sample(Recovered_Linear_Repeat_Sampler4, r7.zw).xyzw;
  r4.y = r10.x + -r9.x;
  r4.y = abs(r5.y) * r4.y + r9.x;
  r6.y = 9.99999996e-012 + v5.w;
  r9.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v5.xy).xyzw;
  r8.x = cmp((float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x < 0);
  r8.y = 1 + -r9.x;
  r8.y = r8.x ? r9.x : r8.y;
  r9.x = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y + -(float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
  r8.y = r8.y * r9.x + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
  r8.y = saturate(-v7.x + r8.y);
  r9.yz = v5.xy / r6.yy;
  r10.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r9.yz).xyzw;
  r9.w = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r10.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r9.w = 1 / r9.w;
  r10.x = cmp((float4(unity_OrthoParams.x,unity_OrthoParams.y,unity_OrthoParams.z,unity_OrthoParams.w)).w >= 1);
  if (r10.x != 0) {
    r10.y = r8.y;
  } else {
    r10.y = -v7.x + r9.w;
  }
  r10.zw = float2(0.0222222228,0.0222222228) * (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz;
  r11.xy = -(float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz * float2(0.0222222228,0.0222222228) + float2(1,1);
  r11.xy = -r11.xy + r2.ww;
  r11.xy = max(float2(0,0), r11.xy);
  r11.xy = min(float2(2,2), r11.xy);
  r10.zw = float2(1,1) / r10.zw;
  r10.zw = saturate(r11.xy * r10.zw);
  r10.zw = float2(1,1) + -r10.zw;
  r10.zw = log2(r10.zw);
  r10.zw = (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).yw * r10.zw;
  r10.zw = exp2(r10.zw);
  r2.w = min(1, r10.z);
  r10.y = RecoveredPSCB11_Field26(r3.x + 26).x + r10.y;
  r10.y = log2(abs(r10.y));
  r10.y = RecoveredPSCB11_Field25(r3.x + 25).w * r10.y;
  r10.y = exp2(r10.y);
  r10.y = min(1, r10.y);
  r4.y = r10.y * r4.y;
  r4.y = saturate(r2.w * -r4.y + r4.y);
  r11.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler4, r4.zw).xyzw;
  r12.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler4, r3.yz).xyzw;
  r3.y = r12.x + -r11.x;
  r3.y = abs(r5.x) * r3.y + r11.x;
  r3.z = RecoveredPSCB11_Field25(r3.x + 25).z * r3.y;
  r3.z = log2(abs(r3.z));
  r3.z = RecoveredPSCB11_Field25(r3.x + 25).y * r3.z;
  r3.z = exp2(r3.z);
  r3.z = saturate(RecoveredPSCB11_Field25(r3.x + 25).x * r3.z);
  r3.z = r4.y * r3.z;
  r4.y = RecoveredPSCB11_Field26(r3.x + 26).z * r3.z;
  r11.xyzw = _Side_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler4, r8.zw).xyzw;
  r11.x = r11.x * r11.w;
  r4.zw = r11.xy * float2(2,2) + float2(-1,-1);
  r11.xy = r4.zw * r4.yy;
  r4.z = dot(r11.xy, r11.xy);
  r4.z = min(1, r4.z);
  r4.z = 1 + -r4.z;
  r11.z = sqrt(r4.z);
  r12.xyzw = _Side_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler4, r7.zw).xyzw;
  r12.x = r12.x * r12.w;
  r4.zw = r12.xy * float2(2,2) + float2(-1,-1);
  r12.xy = r4.zw * r4.yy;
  r4.y = dot(r12.xy, r12.xy);
  r4.y = min(1, r4.y);
  r4.y = 1 + -r4.y;
  r12.z = sqrt(r4.y);
  r4.yzw = r12.xyz + -r11.xyz;
  r4.yzw = abs(r5.yyy) * r4.yzw + r11.xyz;
  r5.xy = RecoveredPSCB11_Field14(r3.x + 14).zw * float2(1.20000005,1.20000005);
  r7.zw = RecoveredPSCB11_Field8(r3.x + 8).xy * r5.xy;
  r8.zw = RecoveredPSCB11_Field8(r3.x + 8).xy * r1.xz;
  r8.zw = r8.zw * r3.ww;
  r7.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r7.zw + r8.zw;
  r7.zw = r6.xz * float2(0.0500000007,0.0500000007) + r7.zw;
  r11.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler4, r7.zw).xzyw;
  r11.x = r11.x * r11.w;
  r7.zw = r11.xz * float2(2,2) + float2(-1,-1);
  r8.z = dot(r7.zw, r7.zw);
  r8.z = min(1, r8.z);
  r8.z = 1 + -r8.z;
  r8.z = sqrt(r8.z);
  r8.w = cmp(0 < v3.z);
  r10.y = cmp(v3.z < 0);
  r8.w = (int)-r8.w + (int)r10.y;
  r11.x = (int)r8.w;
  r11.z = 1;
  r12.x = v2.z;
  r12.z = v4.z;
  r13.xz = r7.zw * r11.xz + r12.xz;
  r13.y = v3.z * r8.z;
  r14.x = v2.x;
  r14.y = v3.x;
  r14.z = v4.x;
  r15.x = dot(r14.xyz, r13.xyz);
  r16.x = v2.y;
  r16.y = v3.y;
  r16.z = v4.y;
  r15.y = dot(r16.xyz, r13.xyz);
  r12.y = v3.z;
  r7.z = dot(r12.xyz, r13.xyz);
  r8.zw = saturate(RecoveredPSCB11_Field24(r3.x + 24).wz);
  r7.z = -1 + r7.z;
  r7.z = r8.z * r7.z + 1;
  r5.xy = RecoveredPSCB11_Field15(r3.x + 15).xy * r5.xy;
  r10.yz = RecoveredPSCB11_Field15(r3.x + 15).xy * r1.xz;
  r10.yz = r10.yz * r3.ww;
  r5.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r5.xy + r10.yz;
  r5.xy = r6.xz * float2(0.0500000007,0.0500000007) + r5.xy;
  r13.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler4, r5.xy).xzyw;
  r13.x = r13.x * r13.w;
  r10.yz = r13.xz * float2(2,2) + float2(-1,-1);
  r7.w = dot(r10.yz, r10.yz);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r7.w = sqrt(r7.w);
  r11.xz = r10.yz * r11.xz + r12.xz;
  r11.y = v3.z * r7.w;
  r13.x = dot(r14.xyz, r11.xyz);
  r13.y = dot(r16.xyz, r11.xyz);
  r7.w = dot(r12.xyz, r11.xyz);
  r7.w = -1 + r7.w;
  r7.w = r8.w * r7.w + 1;
  r8.zw = RecoveredPSCB11_Field24(r3.x + 24).zz * r13.xy;
  r11.xy = r4.yz + r6.xz;
  r11.z = r4.w * r6.w;
  r4.y = dot(r11.xyz, r11.xyz);
  r4.y = rsqrt(r4.y);
  r4.z = r11.z * r4.y;
  r13.xy = r15.xy * RecoveredPSCB11_Field24(r3.x + 24).ww + r8.zw;
  r13.z = r7.z * r7.w;
  r4.w = dot(r13.xyz, r13.xyz);
  r4.w = rsqrt(r4.w);
  r6.xzw = r13.xyz * r4.www;
  r11.xy = r11.xy * r4.yy + r6.xz;
  r11.z = r6.w * r4.z;
  r4.y = dot(r11.xyz, r11.xyz);
  r4.y = rsqrt(r4.y);
  r6.xzw = r11.xyz * r4.yyy;
  r4.zw = RecoveredPSCB11_Field14(r3.x + 14).yx * -r7.xy + RecoveredPSCB11_Field14(r3.x + 14).yx;
  r7.zw = RecoveredPSCB11_Field13(r3.x + 13).wz * r4.zw;
  r7.zw = v1.yx * r7.zw;
  r8.z = RecoveredPSCB11_Field27(r3.x + 27).x * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r8.z = frac(r8.z);
  r10.yz = r7.zw * r8.zz + r5.zw;
  r8.w = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredPSCB11_Field27(r3.x + 27).x + -0.5;
  r8.w = frac(r8.w);
  r5.zw = r7.zw * r8.ww + r5.zw;
  r7.z = r8.z * 3.14159274 + 4.71238899;
  r7.z = sin(r7.z);
  r13.xyzw = _SmallCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler4, r10.yz).xyzw;
  r13.x = r13.x * r13.w;
  r11.zw = r13.xy * float2(2,2) + float2(-1,-1);
  r13.xy = RecoveredPSCB11_Field26(r3.x + 26).yy * r11.zw;
  r7.w = dot(r13.xy, r13.xy);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r13.z = sqrt(r7.w);
  r14.xyzw = _SmallCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler4, r5.zw).xyzw;
  r14.x = r14.x * r14.w;
  r11.zw = r14.xy * float2(2,2) + float2(-1,-1);
  r14.xy = RecoveredPSCB11_Field26(r3.x + 26).yy * r11.zw;
  r7.w = dot(r14.xy, r14.xy);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r14.z = sqrt(r7.w);
  r14.xyz = r14.xyz + -r13.xyz;
  r13.xyz = abs(r7.zzz) * r14.xyz + r13.xyz;
  r4.zw = RecoveredPSCB11_Field7(r3.x + 7).wz * r4.zw;
  r4.zw = v1.yx * r4.zw;
  r11.zw = RecoveredPSCB11_Field7(r3.x + 7).zw * v1.zw;
  r11.zw = r11.zw * r3.ww;
  r14.xy = r4.zw * r8.zz + r11.zw;
  r7.w = saturate(v6.x);
  r7.w = 1 + -r7.w;
  r14.zw = RecoveredPSCB11_Field12(r3.x + 12).yx * -r7.xy + RecoveredPSCB11_Field12(r3.x + 12).yx;
  r14.zw = RecoveredPSCB11_Field11(r3.x + 11).wz * r14.zw;
  r14.zw = v1.yx * r14.zw;
  r8.z = RecoveredPSCB11_Field26(r3.x + 26).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r8.z = frac(r8.z);
  r15.xyzw = RecoveredPSCB11_Field11(r3.x + 11).zwxy * v1.zwzw;
  r15.xyzw = r15.xyzw * r3.wwww;
  r10.w = saturate(r10.w + -r2.w);
  r11.xy = -r11.xy * r4.yy + r13.xy;
  r11.xy = r10.ww * r11.xy + r6.xz;
  r4.y = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredPSCB11_Field26(r3.x + 26).w + -0.5;
  r4.y = frac(r4.y);
  r12.w = r8.z * 3.14159274 + 4.71238899;
  r12.w = sin(r12.w);
  r16.xy = r14.zw * r8.zz + r15.xy;
  r16.xy = r11.xy * float2(0.0299999993,0.0299999993) + r16.xy;
  r16.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler4, r16.xy).xyzw;
  r14.zw = r14.zw * r4.yy + r15.xy;
  r11.xy = r11.xy * float2(0.0299999993,0.0299999993) + r14.zw;
  r17.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler4, r11.xy).xyzw;
  r4.y = r17.x + -r16.x;
  r4.y = abs(r12.w) * r4.y + r16.x;
  r4.y = log2(abs(r4.y));
  r4.y = RecoveredPSCB11_Field28(r3.x + 28).w * r4.y;
  r4.y = exp2(r4.y);
  r4.y = saturate(RecoveredPSCB11_Field29(r3.x + 29).x * r4.y);
  r16.xyzw = _SmallCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler4, r10.yz).xyzw;
  r17.xyzw = _SmallCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler4, r5.zw).xyzw;
  r5.z = r17.x + -r16.x;
  r5.z = abs(r7.z) * r5.z + r16.x;
  r5.w = log2(abs(r5.z));
  r5.w = RecoveredPSCB11_Field32(r3.x + 32).x * r5.w;
  r5.w = exp2(r5.w);
  r8.z = RecoveredPSCB11_Field32(r3.x + 32).y * r7.w;
  r5.w = r5.w * r4.y;
  r8.z = r8.z * r5.w;
  r4.zw = r4.zw * r8.ww + r11.zw;
  r11.xyzw = _Small_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler4, r14.xy).xyzw;
  r11.x = r11.x * r11.w;
  r10.yz = r11.xy * float2(2,2) + float2(-1,-1);
  r11.xy = r10.yz * r8.zz;
  r8.w = dot(r11.xy, r11.xy);
  r8.w = min(1, r8.w);
  r8.w = 1 + -r8.w;
  r11.z = sqrt(r8.w);
  r16.xyzw = _Small_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler4, r4.zw).xyzw;
  r16.x = r16.x * r16.w;
  r10.yz = r16.xy * float2(2,2) + float2(-1,-1);
  r16.xy = r10.yz * r8.zz;
  r8.z = dot(r16.xy, r16.xy);
  r8.z = min(1, r8.z);
  r8.z = 1 + -r8.z;
  r16.z = sqrt(r8.z);
  r16.xyz = r16.xyz + -r11.xyz;
  r11.xyz = abs(r7.zzz) * r16.xyz + r11.xyz;
  r16.xy = r13.xy + r11.xy;
  r16.z = r13.z * r11.z;
  r8.z = dot(r16.xyz, r16.xyz);
  r8.z = rsqrt(r8.z);
  r11.xyz = r16.xyz * r8.zzz + -r6.xzw;
  r6.xzw = r10.www * r11.xyz + r6.xzw;
  r10.yz = RecoveredPSCB11_Field7(r3.x + 7).yx * -r7.xy + RecoveredPSCB11_Field7(r3.x + 7).yx;
  r10.yz = RecoveredPSCB11_Field6(r3.x + 6).wz * r10.yz;
  r10.yz = v1.yx * r10.yz;
  r11.xy = RecoveredPSCB11_Field33(r3.x + 33).yx * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r11.xy = frac(r11.xy);
  r11.zw = RecoveredPSCB11_Field6(r3.x + 6).zw * v1.zw;
  r11.zw = r11.zw * r3.ww;
  r13.xy = r10.yz * r11.xx + r11.zw;
  r13.zw = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredPSCB11_Field33(r3.x + 33).yx + float2(-0.5,-0.5);
  r13.zw = frac(r13.zw);
  r10.yz = r10.yz * r13.zz + r11.zw;
  r11.zw = r11.xy * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r11.zw = sin(r11.zw);
  r17.xyzw = _BigCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler4, r13.xy).xyzw;
  r17.x = r17.x * r17.w;
  r14.zw = r17.xy * float2(2,2) + float2(-1,-1);
  r17.xy = RecoveredPSCB11_Field31(r3.x + 31).ww * r14.zw;
  r8.w = dot(r17.xy, r17.xy);
  r8.w = min(1, r8.w);
  r8.w = 1 + -r8.w;
  r17.z = sqrt(r8.w);
  r18.xyzw = _BigCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler4, r10.yz).xyzw;
  r18.x = r18.x * r18.w;
  r14.zw = r18.xy * float2(2,2) + float2(-1,-1);
  r18.xy = RecoveredPSCB11_Field31(r3.x + 31).ww * r14.zw;
  r8.w = dot(r18.xy, r18.xy);
  r8.w = min(1, r8.w);
  r8.w = 1 + -r8.w;
  r18.z = sqrt(r8.w);
  r18.xyz = r18.xyz + -r17.xyz;
  r17.xyz = abs(r11.zzz) * r18.xyz + r17.xyz;
  r14.zw = RecoveredPSCB11_Field8(r3.x + 8).wz * r4.xx;
  r14.zw = RecoveredPSCB11_Field7(r3.x + 7).yx * -r14.zw + RecoveredPSCB11_Field7(r3.x + 7).yx;
  r14.zw = RecoveredPSCB11_Field9(r3.x + 9).yx * r14.zw;
  r14.zw = v1.yx * r14.zw;
  r15.xy = RecoveredPSCB11_Field9(r3.x + 9).xy * v1.zw;
  r15.xy = r15.xy * r3.ww;
  r18.xy = r14.zw * r11.xx + r15.xy;
  r7.xy = RecoveredPSCB11_Field9(r3.x + 9).wz * -r7.xy + RecoveredPSCB11_Field9(r3.x + 9).wz;
  r7.xy = RecoveredPSCB11_Field11(r3.x + 11).yx * r7.xy;
  r7.xy = v1.yx * r7.xy;
  r11.xy = r7.xy * r11.yy + r15.zw;
  r19.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler4, r11.xy).xyzw;
  r7.xy = r7.xy * r13.ww + r15.zw;
  r20.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler4, r7.xy).xyzw;
  r3.w = r20.x + -r19.x;
  r3.w = abs(r11.w) * r3.w + r19.x;
  r3.w = log2(abs(r3.w));
  r3.w = RecoveredPSCB11_Field32(r3.x + 32).w * r3.w;
  r3.w = exp2(r3.w);
  r3.w = saturate(RecoveredPSCB11_Field32(r3.x + 32).z * r3.w);
  r19.xyzw = BigCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler4, r13.xy).xyzw;
  r20.xyzw = BigCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler4, r10.yz).xyzw;
  r4.x = r20.x + -r19.x;
  r4.x = abs(r11.z) * r4.x + r19.x;
  r7.x = log2(abs(r4.x));
  r7.xy = RecoveredPSCB11_Field31(r3.x + 31).yz * r7.xw;
  r7.x = exp2(r7.x);
  r7.x = r7.x * r3.w;
  r7.y = r7.y * r7.x;
  r10.yz = r14.zw * r13.zz + r15.xy;
  r13.xyzw = _Big_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler4, r18.xy).xyzw;
  r13.x = r13.x * r13.w;
  r11.xy = r13.xy * float2(2,2) + float2(-1,-1);
  r13.xy = r11.xy * r7.yy;
  r8.w = dot(r13.xy, r13.xy);
  r8.w = min(1, r8.w);
  r8.w = 1 + -r8.w;
  r13.z = sqrt(r8.w);
  r15.xyzw = _Big_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler4, r10.yz).xyzw;
  r15.x = r15.x * r15.w;
  r11.xy = r15.xy * float2(2,2) + float2(-1,-1);
  r15.xy = r11.xy * r7.yy;
  r7.y = dot(r15.xy, r15.xy);
  r7.y = min(1, r7.y);
  r7.y = 1 + -r7.y;
  r15.z = sqrt(r7.y);
  r11.xyw = r15.xyz + -r13.xyz;
  r11.xyw = abs(r11.zzz) * r11.xyw + r13.xyz;
  r13.xy = r17.xy + r11.xy;
  r13.z = r17.z * r11.w;
  r7.y = dot(r13.xyz, r13.xyz);
  r7.y = rsqrt(r7.y);
  r11.xyw = r13.xyz * r7.yyy + -r6.xzw;
  r6.xzw = r2.www * r11.xyw + r6.xzw;
  r11.xyw = r16.xyz * r8.zzz + -r6.xzw;
  r6.xzw = v6.yyy * r11.xyw + r6.xzw;
  r11.xyw = r13.xyz * r7.yyy + -r6.xzw;
  r6.xzw = v6.zzz * r11.xyw + r6.xzw;
  r11.xyw = -(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + r1.xyz;
  r7.y = dot(r11.xyw, r11.xyw);
  r7.y = sqrt(r7.y);
  r8.z = r7.y / RecoveredPSCB11_Field30(r3.x + 30).w;
  r8.z = log2(abs(r8.z));
  r8.z = RecoveredPSCB11_Field30(r3.x + 30).z * r8.z;
  r8.z = exp2(r8.z);
  r8.z = min(1, r8.z);
  r13.x = RecoveredPSCB11_Field24(r3.x + 24).x;
  r13.z = 1;
  r11.xyw = r6.xzw * r13.xxz + -r6.xzw;
  r6.xzw = r8.zzz * r11.xyw + r6.xzw;
  r8.z = dot(r6.xzw, r6.xzw);
  r8.z = rsqrt(r8.z);
  r8.zw = r8.zz * r6.xz;
  r11.xy = RecoveredPSCB11_Field30(r3.x + 30).yy * r8.zw;
  r13.xy = float2(1,1) / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy;
  r8.zw = r8.zw * RecoveredPSCB11_Field30(r3.x + 30).yy + r9.yz;
  r8.zw = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy * r8.zw;
  r8.zw = floor(r8.zw);
  r8.zw = float2(0.5,0.5) + r8.zw;
  r8.zw = r8.zw * abs(r13.xy);
  r15.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r8.zw).xyzw;
  r8.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r15.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r8.z = 1 / r8.z;
  r8.z = -v7.x + r8.z;
  r9.yz = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy * r9.yz;
  r9.yz = floor(r9.yz);
  r9.yz = float2(0.5,0.5) + r9.yz;
  r9.yz = r9.yz * abs(r13.xy);
  r8.w = saturate(r8.z);
  r11.xy = r11.xy / r6.yy;
  r11.xy = r8.ww * r11.xy + r9.yz;
  r6.y = cmp(r8.z >= 0);
  r13.xy = r6.yy ? r11.xy : r9.yz;
  r15.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r13.xy).xyzw;
  r11.xyw = RecoveredPSCB11_Field30(r3.x + 30).xxx * r15.xyz;
  r6.y = RecoveredPSCB11_Field23(r3.x + 23).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r16.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r13.xy).xyzw;
  r13.z = 1 + -r16.x;
  r13.xyw = r13.xyz * float3(2,2,2) + float3(-1,-1,-1);
  r17.xyzw = (float4(unity_CameraInvProjection[0][1],unity_CameraInvProjection[1][1],unity_CameraInvProjection[2][1],unity_CameraInvProjection[3][1])).xyzw * r13.yyyy;
  r17.xyzw = (float4(unity_CameraInvProjection[0][0],unity_CameraInvProjection[1][0],unity_CameraInvProjection[2][0],unity_CameraInvProjection[3][0])).xyzw * r13.xxxx + r17.xyzw;
  r17.xyzw = (float4(unity_CameraInvProjection[0][2],unity_CameraInvProjection[1][2],unity_CameraInvProjection[2][2],unity_CameraInvProjection[3][2])).xyzw * r13.wwww + r17.xyzw;
  r17.xyzw = (float4(unity_CameraInvProjection[0][3],unity_CameraInvProjection[1][3],unity_CameraInvProjection[2][3],unity_CameraInvProjection[3][3])).xyzw + r17.xyzw;
  r13.xyw = r17.xyz / r17.www;
  r13.xyw = float3(1,1,-1) * r13.xyw;
  r17.xyzw = (float4(unity_CameraToWorld[0][1],unity_CameraToWorld[1][1],unity_CameraToWorld[2][1],unity_CameraToWorld[3][1])).zyxz * r13.yyyy;
  r17.xyzw = (float4(unity_CameraToWorld[0][0],unity_CameraToWorld[1][0],unity_CameraToWorld[2][0],unity_CameraToWorld[3][0])).zyxz * r13.xxxx + r17.xyzw;
  r17.xyzw = (float4(unity_CameraToWorld[0][2],unity_CameraToWorld[1][2],unity_CameraToWorld[2][2],unity_CameraToWorld[3][2])).zyxz * r13.wwww + r17.xyzw;
  r17.xyzw = (float4(unity_CameraToWorld[0][3],unity_CameraToWorld[1][3],unity_CameraToWorld[2][3],unity_CameraToWorld[3][3])).zyxz + r17.xyzw;
  r19.xyzw = r6.yyyy * float4(0.790000021,0.730000019,0.75999999,0.790000021) + r17.wyzw;
  r13.xyw = log2(abs(r12.xyz));
  r13.xyw = RecoveredPSCB11_Field33(r3.x + 33).www * r13.xyw;
  r13.xyw = exp2(r13.xyw);
  r8.z = r13.x + r13.y;
  r8.z = r8.z + r13.w;
  r8.z = 9.99999975e-006 + r8.z;
  r13.xyw = r13.xyw / r8.zzz;
  r16.yzw = cmp(float3(0,0,0) < r12.xyz);
  r12.xyz = cmp(r12.xyz < float3(0,0,0));
  r12.xyz = (int3)-r16.yzw + (int3)r12.xyz;
  r12.xyz = (int3)r12.xyz;
  r20.xyzw = RecoveredPSCB11_Field24(r3.x + 24).yyyy * r19.xyzw;
  r12.w = 1;
  r20.xyzw = r20.xyzw * r12.xwyw;
  r21.xyzw = _Caustic.Sample(sampler_Caustic, r20.xy).xyzw;
  r20.xyzw = _Caustic.Sample(sampler_Caustic, r20.zw).xyzw;
  r8.zw = RecoveredPSCB11_Field24(r3.x + 24).yy * r19.zy;
  r9.yz = float2(-1,1) * r12.zw;
  r8.zw = r9.yz * r8.zw;
  r19.xyzw = _Caustic.Sample(sampler_Caustic, r8.zw).xyzw;
  r16.yzw = r20.xyz * r13.yyy;
  r16.yzw = r21.xyz * r13.xxx + r16.yzw;
  r16.yzw = r19.xyz * r13.www + r16.yzw;
  r17.xyzw = r6.yyyy * float4(-1.07000005,-1.07000005,-1.07000005,-1.07000005) + r17.xyzw;
  r19.xyzw = RecoveredPSCB11_Field24(r3.x + 24).yyyy * r17.xyzw;
  r12.xyzw = r19.xyzw * r12.xwyw;
  r19.xyzw = _Caustic.Sample(sampler_Caustic, r12.xy).xyzw;
  r12.xyzw = _Caustic.Sample(sampler_Caustic, r12.zw).xyzw;
  r8.zw = RecoveredPSCB11_Field24(r3.x + 24).yy * r17.zy;
  r8.zw = r8.zw * r9.yz;
  r17.xyzw = _Caustic.Sample(sampler_Caustic, r8.zw).xyzw;
  r12.xyz = r12.xyz * r13.yyy;
  r12.xyz = r19.xyz * r13.xxx + r12.xyz;
  r12.xyz = r17.xyz * r13.www + r12.xyz;
  r12.xyz = min(r16.yzw, r12.xyz);
  r12.xyz = saturate(RecoveredPSCB11_Field29(r3.x + 29).zzz * r12.xyz);
  r13.xyw = r11.xyw / RecoveredPSCB11_Field29(r3.x + 29).www;
  r12.xyz = RecoveredPSCB11_Field1(r3.x + 1).xyz * r12.xyz;
  r12.xyz = log2(abs(r12.xyz));
  r12.xyz = RecoveredPSCB11_Field29(r3.x + 29).www * r12.xyz;
  r12.xyz = exp2(r12.xyz);
  r12.xyz = r12.xyz * RecoveredPSCB11_Field29(r3.x + 29).www + r13.xyw;
  r12.xyz = -r15.xyz * RecoveredPSCB11_Field30(r3.x + 30).xxx + r12.xyz;
  r11.xyw = RecoveredPSCB11_Field22(r3.x + 22).www * r12.xyz + r11.xyw;
  if (r10.x != 0) {
    r6.y = r8.x ? r16.x : r13.z;
    r6.y = r6.y * r9.x + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
    r6.y = saturate(-v7.x + r6.y);
  } else {
    r8.x = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r16.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
    r8.x = 1 / r8.x;
    r6.y = -v7.x + r8.x;
  }
  r8.xz = RecoveredPSCB11_Field16(r3.x + 16).xz * r6.yy;
  r8.z = log2(abs(r8.z));
  r8.z = -RecoveredPSCB11_Field17(r3.x + 17).x * r8.z;
  r8.z = exp2(r8.z);
  r8.w = RecoveredPSCB11_Field17(r3.x + 17).z * r2.w;
  r9.x = 100 + -r8.z;
  r8.z = saturate(r8.w * r9.x + r8.z);
  r9.xyz = RecoveredPSCB11_Field2(r3.x + 2).xyz + -RecoveredPSCB11_Field0(r3.x + 0).xyz;
  r9.xyz = r8.zzz * r9.xyz + RecoveredPSCB11_Field0(r3.x + 0).xyz;
  r12.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler4, r5.xy).xyzw;
  r4.y = r5.z * r4.y;
  r3.y = RecoveredPSCB11_Field18(r3.x + 18).y * r3.y;
  r3.y = r12.x * RecoveredPSCB11_Field18(r3.x + 18).y + r3.y;
  r5.x = r4.y * RecoveredPSCB11_Field18(r3.x + 18).z + -r3.y;
  r3.y = r10.w * r5.x + r3.y;
  r3.w = r4.x * r3.w;
  r4.x = RecoveredPSCB11_Field18(r3.x + 18).x * r3.w;
  r3.w = r3.w * RecoveredPSCB11_Field18(r3.x + 18).x + -r3.y;
  r3.y = r2.w * r3.w + r3.y;
  r3.w = r4.y * RecoveredPSCB11_Field18(r3.x + 18).z + -r3.y;
  r3.y = v6.y * r3.w + r3.y;
  r3.w = r4.x * r2.w + -r3.y;
  r3.y = v6.z * r3.w + r3.y;
  r3.y = RecoveredPSCB11_Field17(r3.x + 17).w * r3.y;
  r3.y = log2(abs(r3.y));
  r3.y = RecoveredPSCB11_Field17(r3.x + 17).y * r3.y;
  r3.y = exp2(r3.y);
  r3.y = RecoveredPSCB11_Field16(r3.x + 16).w * r3.y;
  r3.w = r7.y / RecoveredPSCB11_Field16(r3.x + 16).y;
  r3.y = r3.w * -r3.y + r3.y;
  r8.x = saturate(r8.x);
  r3.w = log2(r8.x);
  r3.w = RecoveredPSCB11_Field15(r3.x + 15).w * r3.w;
  r3.w = exp2(r3.w);
  r3.w = min(1, r3.w);
  r3.y = r3.y + -r3.w;
  r3.y = saturate(1 + r3.y);
  r3.w = dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r3.w = rsqrt(r3.w);
  r5.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz * r3.www;
  r3.w = dot(r2.xyz, r5.xyz);
  r3.w = saturate(-r3.w);
  r3.w = RecoveredPSCB11_Field23(r3.x + 23).z * r3.w;
  r3.w = r3.w * r3.y;
  r3.y = saturate(r3.y * RecoveredPSCB11_Field15(r3.x + 15).z + r3.w);
  r5.xyz = RecoveredPSCB11_Field2(r3.x + 2).xyz + -r9.xyz;
  r5.xyz = r3.yyy * r5.xyz + r9.xyz;
  r3.y = saturate(RecoveredPSCB11_Field19(r3.x + 19).x * r6.y);
  r3.y = log2(r3.y);
  r3.y = RecoveredPSCB11_Field23(r3.x + 23).y * r3.y;
  r3.y = exp2(r3.y);
  r3.y = min(1, r3.y);
  r9.xyz = r5.xyz * r11.xyw;
  r5.xyz = -r5.xyz * r11.xyw + r5.xyz;
  r5.xyz = r3.yyy * r5.xyz + r9.xyz;
  r3.y = saturate(RecoveredPSCB11_Field23(r3.x + 23).x * r6.y);
  r3.y = log2(r3.y);
  r3.y = RecoveredPSCB11_Field18(r3.x + 18).w * r3.y;
  r3.y = exp2(r3.y);
  r3.y = min(1, r3.y);
  r5.xyz = r5.xyz + -r11.xyw;
  r5.xyz = r3.yyy * r5.xyz + r11.xyw;
  r9.xyz = RecoveredPSCB11_Field3(r3.x + 3).xyz + -r5.xyz;
  r9.xyz = r3.zzz * r9.xyz + r5.xyz;
  r12.xyzw = _SmallCascade.Sample(Recovered_Linear_Repeat_Sampler4, r14.xy).xyzw;
  r4.xyzw = _SmallCascade.Sample(Recovered_Linear_Repeat_Sampler4, r4.zw).xyzw;
  r3.y = r4.x + -r12.x;
  r3.y = abs(r7.z) * r3.y + r12.x;
  r3.y = r3.y * r7.w;
  r3.y = r3.y * r5.w;
  r3.w = log2(abs(r3.y));
  r3.w = RecoveredPSCB11_Field22(r3.x + 22).z * r3.w;
  r3.w = exp2(r3.w);
  r3.w = min(1, r3.w);
  r4.x = r10.w * r3.w;
  r4.yzw = r3.yyy * RecoveredPSCB11_Field4(r3.x + 4).xyz + -r9.xyz;
  r4.yzw = r4.xxx * r4.yzw + r9.xyz;
  r12.xyzw = _BigCascade.Sample(Recovered_Linear_Repeat_Sampler4, r18.xy).xyzw;
  r13.xyzw = _BigCascade.Sample(Recovered_Linear_Repeat_Sampler4, r10.yz).xyzw;
  r5.w = r13.x + -r12.x;
  r5.w = abs(r11.z) * r5.w + r12.x;
  r5.w = r7.w * r5.w;
  r5.w = r5.w * r7.x;
  r6.y = log2(abs(r5.w));
  r6.y = RecoveredPSCB11_Field22(r3.x + 22).y * r6.y;
  r6.y = exp2(r6.y);
  r6.y = min(1, r6.y);
  r2.w = r6.y * r2.w;
  r7.xyz = r5.www * RecoveredPSCB11_Field5(r3.x + 5).xyz + -r4.yzw;
  r4.yzw = r2.www * r7.xyz + r4.yzw;
  r7.xyz = r3.yyy * RecoveredPSCB11_Field4(r3.x + 4).xyz + -r5.xyz;
  r7.xyz = r3.www * r7.xyz + r5.xyz;
  r7.xyz = r7.xyz + -r4.yzw;
  r4.yzw = v6.yyy * r7.xyz + r4.yzw;
  r7.xyz = r5.www * RecoveredPSCB11_Field5(r3.x + 5).xyz + -r5.xyz;
  r5.xyz = r6.yyy * r7.xyz + r5.xyz;
  r5.xyz = r5.xyz + -r4.yzw;
  r4.yzw = v6.zzz * r5.xyz + r4.yzw;
  if (r10.x == 0) {
    r8.y = -v7.x + r9.w;
  }
  r3.y = saturate(RecoveredPSCB11_Field22(r3.x + 22).x * r8.y);
  r3.y = log2(r3.y);
  r3.y = RecoveredPSCB11_Field21(r3.x + 21).w * r3.y;
  r3.y = exp2(r3.y);
  r3.y = min(1, r3.y);
  r3.y = v6.w * r3.y;
  r5.x = RecoveredPSCB11_Field21(r3.x + 21).z * r3.y;
  o0.w = saturate(w11 ? r3.y : r5.x);
  r3.y = log2(r8.z);
  r3.y = RecoveredPSCB11_Field20(r3.x + 20).w * r3.y;
  r3.y = exp2(r3.y);
  r3.y = min(1, r3.y);
  r5.x = RecoveredPSCB11_Field21(r3.x + 21).x + -RecoveredPSCB11_Field21(r3.x + 21).y;
  r3.y = r3.y * r5.x + RecoveredPSCB11_Field21(r3.x + 21).y;
  r5.xyz = RecoveredPSCB11_Field20(r3.x + 20).zyx + -r3.yyy;
  r5.x = r3.z * r5.x + r3.y;
  r5.w = RecoveredPSCB11_Field20(r3.x + 20).y + -r5.x;
  r5.x = r4.x * r5.w + r5.x;
  r5.w = RecoveredPSCB11_Field20(r3.x + 20).x + -r5.x;
  r5.x = r2.w * r5.w + r5.x;
  r5.y = r3.w * r5.y + r3.y;
  r5.y = r5.y + -r5.x;
  r5.x = v6.y * r5.y + r5.x;
  r3.y = r6.y * r5.z + r3.y;
  r3.y = r3.y + -r5.x;
  r3.y = v6.z * r3.y + r5.x;
  r5.xy = RecoveredPSCB11_Field19(r3.x + 19).zy + -RecoveredPSCB11_Field19(r3.x + 19).ww;
  r3.z = r3.z * r5.x + RecoveredPSCB11_Field19(r3.x + 19).w;
  r5.x = RecoveredPSCB11_Field19(r3.x + 19).y + -r3.z;
  r3.z = r4.x * r5.x + r3.z;
  r4.x = RecoveredPSCB11_Field31(r3.x + 31).x + -r3.z;
  r2.w = r2.w * r4.x + r3.z;
  r3.z = r3.w * r5.y + RecoveredPSCB11_Field19(r3.x + 19).w;
  r3.z = r3.z + -r2.w;
  r2.w = v6.y * r3.z + r2.w;
  r3.z = RecoveredPSCB11_Field31(r3.x + 31).x + -RecoveredPSCB11_Field19(r3.x + 19).w;
  r3.z = r6.y * r3.z + RecoveredPSCB11_Field19(r3.x + 19).w;
  r3.z = r3.z + -r2.w;
  r2.w = v6.z * r3.z + r2.w;
  r5.x = (float4(unity_MatrixV[0][0],unity_MatrixV[1][0],unity_MatrixV[2][0],unity_MatrixV[3][0])).z;
  r5.y = (float4(unity_MatrixV[0][1],unity_MatrixV[1][1],unity_MatrixV[2][1],unity_MatrixV[3][1])).z;
  r5.z = (float4(unity_MatrixV[0][2],unity_MatrixV[1][2],unity_MatrixV[2][2],unity_MatrixV[3][2])).z;
  r3.z = dot(r0.yzw, r5.xyz);
  r5.xyz = -(float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).xyz + r1.xyz;
  r3.w = dot(r5.xyz, r5.xyz);
  r3.w = sqrt(r3.w);
  r3.w = r3.w + -r3.z;
  r3.z = (float4(unity_ShadowFadeCenterAndType.x,unity_ShadowFadeCenterAndType.y,unity_ShadowFadeCenterAndType.z,unity_ShadowFadeCenterAndType.w)).w * r3.w + r3.z;
  r3.z = saturate(r3.z * (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).z + (float4(_LightShadowData.x,_LightShadowData.y,_LightShadowData.z,_LightShadowData.w)).w);
  r3.w = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r3.w != 0) {
    r4.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r5.xyz;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r5.xyz;
    r5.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r5.xyz;
    r5.xyz = r4.xxx ? r5.xyz : r1.xyz;
    r5.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r5.xyz;
    r5.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r5.xyz;
    r4.x = r5.y * 0.25 + 0.75;
    r5.y = (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.75;
    r5.x = max(r5.y, r4.x);
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
  } else {
    r5.xyzw = unity_ShadowMask.Sample(samplerunity_ShadowMask, v9.xy).xyzw;
  }
  r4.x = saturate(dot(r5.xyzw, (float4(unity_OcclusionMaskSelector.x,unity_OcclusionMaskSelector.y,unity_OcclusionMaskSelector.z,unity_OcclusionMaskSelector.w)).xyzw));
  r5.xy = v9.zw / v0.ww;
  r5.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r5.xy).xyzw;
  r3.z = saturate(r5.x + r3.z);
  r3.z = min(r3.z, r4.x);
  r5.x = dot(v2.xyz, r6.xzw);
  r5.y = dot(v3.xyz, r6.xzw);
  r5.z = dot(v4.xyz, r6.xzw);
  r4.x = dot(r5.xyz, r5.xyz);
  r4.x = rsqrt(r4.x);
  r5.xyz = r5.xyz * r4.xxx;
  r4.x = 1 + -r2.w;
  r6.x = dot(-r2.xyz, r5.xyz);
  r6.x = r6.x + r6.x;
  r6.xyz = r5.xyz * -r6.xxx + -r2.xyz;
  r7.xyz = (float4(_LightColor0.x,_LightColor0.y,_LightColor0.z,_LightColor0.w)).xyz * r3.zzz;
  if (r3.w != 0) {
    r3.z = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r8.xyz;
    r8.xyz = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r8.xyz;
    r8.xyz = r3.zzz ? r8.xyz : r1.xyz;
    r8.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r8.xyz;
    r8.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r8.xyz;
    r3.z = 0.25 * r8.y;
    r3.w = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r6.w = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r3.z = max(r3.z, r3.w);
    r8.x = min(r3.z, r6.w);
    r9.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xzw).xyzw;
    r10.xyz = float3(0.25,0,0) + r8.xzw;
    r10.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r10.xyz).xyzw;
    r8.xyz = float3(0.5,0,0) + r8.xzw;
    r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
    r5.w = 1;
    r9.x = dot(r9.xyzw, r5.xyzw);
    r9.y = dot(r10.xyzw, r5.xyzw);
    r9.z = dot(r8.xyzw, r5.xyzw);
  } else {
    r0.x = (int)r0.x * 7;
    r5.w = 1;
    r9.x = dot(RecoveredPSCB10(r0.x+0).xyzw, r5.xyzw);
    r9.y = dot(RecoveredPSCB10(r0.x+1).xyzw, r5.xyzw);
    r9.z = dot(RecoveredPSCB10(r0.x+2).xyzw, r5.xyzw);
  }
  r8.xyz = w7.xyz + r9.xyz;
  r8.xyz = max(float3(0,0,0), r8.xyz);
  r8.xyz = log2(r8.xyz);
  r8.xyz = float3(0.416666657,0.416666657,0.416666657) * r8.xyz;
  r8.xyz = exp2(r8.xyz);
  r8.xyz = r8.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r8.xyz = max(float3(0,0,0), r8.xyz);
  r0.x = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r0.x != 0) {
    r0.x = dot(r6.xyz, r6.xyz);
    r0.x = rsqrt(r0.x);
    r9.xyz = r6.xyz * r0.xxx;
    r10.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r1.xyz;
    r10.xyz = r10.xyz / r9.xyz;
    r11.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r1.xyz;
    r11.xyz = r11.xyz / r9.xyz;
    r12.xyz = cmp(float3(0,0,0) < r9.xyz);
    r10.xyz = r12.xyz ? r10.xyz : r11.xyz;
    r0.x = min(r10.x, r10.y);
    r0.x = min(r0.x, r10.z);
    r10.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r1.xyz;
    r9.xyz = r9.xyz * r0.xxx + r10.xyz;
  } else {
    r9.xyz = r6.xyz;
  }
  r0.x = -r4.x * 0.699999988 + 1.70000005;
  r0.x = r4.x * r0.x;
  r0.x = 6 * r0.x;
  r9.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r9.xyz, r0.x).xyzw;
  r3.z = -1 + r9.w;
  r3.z = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r3.z + 1;
  r3.z = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r3.z;
  r10.xyz = r3.zzz * r9.xyz;
  r3.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r3.w != 0) {
    r3.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r3.w != 0) {
      r3.w = dot(r6.xyz, r6.xyz);
      r3.w = rsqrt(r3.w);
      r11.xyz = r6.xyz * r3.www;
      r12.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r1.xyz;
      r12.xyz = r12.xyz / r11.xyz;
      r13.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r1.xyz;
      r13.xyz = r13.xyz / r11.xyz;
      r14.xyz = cmp(float3(0,0,0) < r11.xyz);
      r12.xyz = r14.xyz ? r12.xyz : r13.xyz;
      r3.w = min(r12.x, r12.y);
      r3.w = min(r3.w, r12.z);
      r1.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r1.xyz;
      r6.xyz = r11.xyz * r3.www + r1.xyz;
    }
    r6.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r6.xyz, r0.x).xyzw;
    r0.x = -1 + r6.w;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r0.x + 1;
    r0.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r0.x;
    r1.xyz = r0.xxx * r6.xyz;
    r6.xyz = r3.zzz * r9.xyz + -r1.xyz;
    r10.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r6.xyz + r1.xyz;
  }
  r1.xyz = RecoveredPSCB11_Field34(r3.x + 34).xxx * r10.xyz;
  r0.x = max(r3.y, r3.y);
  r0.x = max(r0.x, r3.y);
  r0.x = 1 + -r0.x;
  r4.yzw = r4.yzw * r0.xxx;
  r0.yzw = r0.yzw * r1.www + (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = max(0.00100000005, r1.w);
  r1.w = rsqrt(r1.w);
  r0.yzw = r1.www * r0.yzw;
  r1.w = dot(r5.xyz, r2.xyz);
  r2.x = saturate(dot(r5.xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz));
  r2.y = saturate(dot(r5.xyz, r0.yzw));
  r0.y = saturate(dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, r0.yzw));
  r0.z = r0.y * r0.y;
  r0.z = dot(r0.zz, r4.xx);
  r0.z = -0.5 + r0.z;
  r0.w = 1 + -r2.x;
  r2.z = r0.w * r0.w;
  r2.z = r2.z * r2.z;
  r0.w = r2.z * r0.w;
  r0.w = r0.z * r0.w + 1;
  r2.z = 1 + -abs(r1.w);
  r3.z = r2.z * r2.z;
  r3.z = r3.z * r3.z;
  r2.z = r3.z * r2.z;
  r0.z = r0.z * r2.z + 1;
  r0.z = r0.w * r0.z;
  r0.z = r0.z * r2.x;
  r0.w = r4.x * r4.x;
  r0.w = max(0.00200000009, r0.w);
  r3.z = 1 + -r0.w;
  r3.w = abs(r1.w) * r3.z + r0.w;
  r3.z = r2.x * r3.z + r0.w;
  r1.w = r3.z * abs(r1.w);
  r1.w = r2.x * r3.w + r1.w;
  r1.w = 9.99999975e-006 + r1.w;
  r1.w = 0.5 / r1.w;
  r3.z = r0.w * r0.w;
  r3.w = r2.y * r3.z + -r2.y;
  r2.y = r3.w * r2.y + 1;
  r3.z = 0.318309873 * r3.z;
  r2.y = r2.y * r2.y + 1.00000001e-007;
  r2.y = r3.z / r2.y;
  r1.w = r2.y * r1.w;
  r1.w = 3.14159274 * r1.w;
  r1.w = max(9.99999975e-005, r1.w);
  r1.w = sqrt(r1.w);
  r1.w = r1.w * r2.x;
  r0.w = 0.280000001 * r0.w;
  r0.w = -r0.w * r4.x + 1;
  r2.x = dot(r3.yyy, r3.yyy);
  r2.x = cmp(r2.x != 0.000000);
  r2.x = r2.x ? 1.000000 : 0;
  r1.w = r2.x * r1.w;
  r0.x = r2.w + -r0.x;
  r0.x = saturate(1 + r0.x);
  r2.xyw = r7.xyz * r0.zzz;
  r2.xyw = r8.xyz * RecoveredPSCB11_Field34(r3.x + 34).xxx + r2.xyw;
  r3.xzw = r1.www * r7.xyz;
  r0.y = 1 + -r0.y;
  r0.z = r0.y * r0.y;
  r0.z = r0.z * r0.z;
  r0.y = r0.z * r0.y;
  r0.z = 1 + -r3.y;
  r0.y = r0.z * r0.y + r3.y;
  r3.xzw = r3.xzw * r0.yyy;
  r2.xyw = r4.yzw * r2.xyw + r3.xzw;
  r0.yzw = r0.www * r1.xyz;
  r0.x = r0.x + -r3.y;
  r0.x = r2.z * r0.x + r3.y;
  r0.xyz = r0.yzw * r0.xxx + r2.xyw;
  r0.w = v8.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
  r0.w = 1 + -r0.w;
  r0.w = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z * r0.w;
  r0.w = max(0, r0.w);
  r0.w = (float4(unity_FogParams.x,unity_FogParams.y,unity_FogParams.z,unity_FogParams.w)).y * r0.w;
  r0.w = exp2(-r0.w);
  r0.w = min(1, r0.w);
  r0.xyz = -(float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz + r0.xyz;
  o0.xyz = r0.www * r0.xyz + (float4(unity_FogColor.x,unity_FogColor.y,unity_FogColor.z,unity_FogColor.w)).xyz;
  return;
}