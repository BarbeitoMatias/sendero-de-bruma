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
#ifndef RECOVERED_UNIFORM_UnityDrawCallInfo
#define RECOVERED_UNIFORM_UnityDrawCallInfo
cbuffer UnityDrawCallInfo { int unity_BaseInstanceID : packoffset(c0.x); };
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
#ifndef RECOVERED_UNIFORM_unity_SHC
#define RECOVERED_UNIFORM_unity_SHC
float4 unity_SHC;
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
#ifndef RECOVERED_UNIFORM_unity_SHBr
#define RECOVERED_UNIFORM_unity_SHBr
float4 unity_SHBr;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBg
#define RECOVERED_UNIFORM_unity_SHBg
float4 unity_SHBg;
#endif
#ifndef RECOVERED_UNIFORM_unity_SHBb
#define RECOVERED_UNIFORM_unity_SHBb
float4 unity_SHBb;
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
#ifndef RECOVERED_DECL_Recovered_Linear_Repeat_Sampler3
#define RECOVERED_DECL_Recovered_Linear_Repeat_Sampler3
SamplerState Recovered_Linear_Repeat_Sampler3;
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
#ifndef RECOVERED_DECL_unity_Lightmap
#define RECOVERED_DECL_unity_Lightmap
Texture2D<float4> unity_Lightmap;
#endif
#ifndef RECOVERED_DECL_samplerunity_Lightmap
#define RECOVERED_DECL_samplerunity_Lightmap
SamplerState samplerunity_Lightmap;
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






















































// 3Dmigoto declarations
#define cmp -


float4 RecoveredPSCB8_Field6(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Slope_Speed_Influence.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTiling.y); }
float4 RecoveredPSCB8_Field12(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.x,Graph_NM_River_SSArray[instanceIndex]._NoiseSpeed.y,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.x,Graph_NM_River_SSArray[instanceIndex]._MainWaterSpeed.y); }
float4 RecoveredPSCB8_Field13(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTiling.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTiling.y); }
float4 RecoveredPSCB8_Field28(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._GlobalTiling,Graph_NM_River_SSArray[instanceIndex]._WaterFlowUVRefresSpeed,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoisePower); }
float4 RecoveredPSCB8_Field27(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTessScale,Graph_NM_River_SSArray[instanceIndex].MacroWaveTessScale,Graph_NM_River_SSArray[instanceIndex]._SlowNormalScale); }
float4 RecoveredPSCB8_Field10(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.x,Graph_NM_River_SSArray[instanceIndex]._FoamSpeed.y); }
float4 RecoveredPSCB8_Field26(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamDepth,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNormalScale,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Noise_Flow_UV_Refresh_Speed); }
float4 RecoveredPSCB8_Field25(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamWaveMultiply,Graph_NM_River_SSArray[instanceIndex]._FoamWavePower,Graph_NM_River_SSArray[instanceIndex]._FoamWaveHardness,Graph_NM_River_SSArray[instanceIndex]._FoamFalloff); }
float4 RecoveredPSCB8_Field14(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.x,Graph_NM_River_SSArray[instanceIndex]._SlowWaterMixSpeed.y); }
float4 RecoveredPSCB8_Field8(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex].WindMicroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Slope_Speed_Influence.y); }
float4 RecoveredPSCB8_Field24(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FarNormalPower,Graph_NM_River_SSArray[instanceIndex]._Caustic_Tiling,Graph_NM_River_SSArray[instanceIndex]._MacroWaveNormalScale,Graph_NM_River_SSArray[instanceIndex]._MicroWaveNormalScale); }
float4 RecoveredPSCB8_Field15(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.x,Graph_NM_River_SSArray[instanceIndex]._MacroWaveTiling.y,Graph_NM_River_SSArray[instanceIndex]._Translucency_Global_Power,Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Power); }
float4 RecoveredPSCB8_Field7(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeMainSpeed.y,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Tiling.y); }
float4 RecoveredPSCB8_Field11(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.x,Graph_NM_River_SSArray[instanceIndex]._NoiseTiling.y); }
float4 RecoveredPSCB8_Field29(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Falloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Intensivity); }
float4 RecoveredPSCB8_Field32(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoiseMultiply,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNoisePower); }
float4 RecoveredPSCB8_Field33(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Flow_UV_Refresh_Speed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeFlowUVRefreshSpeed,Graph_NM_River_SSArray[instanceIndex]._BigCascadeWaterTessScale,Graph_NM_River_SSArray[instanceIndex]._Caustic_Triplanar_Hardness); }
float4 RecoveredPSCB8_Field31(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeSmoothness,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Height_Mask,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Normal_Scale,Graph_NM_River_SSArray[instanceIndex]._BigCascadeNormalScale); }
float4 RecoveredPSCB8_Field9(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.x,Graph_NM_River_SSArray[instanceIndex]._Big_Foam_Cascade_Tiling.y,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.x,Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Noise_Speed.y); }
float4 RecoveredPSCB8_Field30(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Clean_Water_Background_Brightness,Graph_NM_River_SSArray[instanceIndex]._Distortion,Graph_NM_River_SSArray[instanceIndex]._FarNormalBlendThreshold,Graph_NM_River_SSArray[instanceIndex]._FarNormalBlendStartDistance); }
float4 RecoveredPSCB8_Field23(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._CleanFalloffMultiply,Graph_NM_River_SSArray[instanceIndex]._WaterAlphaPower,Graph_NM_River_SSArray[instanceIndex]._Translucency_Direct_Sun_Power,Graph_NM_River_SSArray[instanceIndex]._Caustic_Speed); }
float4 RecoveredPSCB8_Field1(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.x,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.y,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.z,Graph_NM_River_SSArray[instanceIndex]._Caustic_Color.w); }
float4 RecoveredPSCB8_Field22(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._EdgeFalloffMultiply,Graph_NM_River_SSArray[instanceIndex].Big_Cascade_Foam_Falloff,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeFoamFalloff,Graph_NM_River_SSArray[instanceIndex]._Caustic_Blend); }
float4 RecoveredPSCB8_Field16(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Shore_Translucency_Multiply,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyFallOffDistance,Graph_NM_River_SSArray[instanceIndex]._ShalowFalloffMultiply,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyMultiply); }
float4 RecoveredPSCB8_Field17(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._ShalowFalloffPower,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyPower,Graph_NM_River_SSArray[instanceIndex]._BigCascadeTransparency,Graph_NM_River_SSArray[instanceIndex]._WaveTranslucencyHardness); }
float4 RecoveredPSCB8_Field2(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._ShalowColor.x,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.y,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.z,Graph_NM_River_SSArray[instanceIndex]._ShalowColor.w); }
float4 RecoveredPSCB8_Field0(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._DeepColor.x,Graph_NM_River_SSArray[instanceIndex]._DeepColor.y,Graph_NM_River_SSArray[instanceIndex]._DeepColor.z,Graph_NM_River_SSArray[instanceIndex]._DeepColor.w); }
float4 RecoveredPSCB8_Field18(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._SlowWaterTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeTranslucencyMultiply,Graph_NM_River_SSArray[instanceIndex]._CleanFalloffPower); }
float4 RecoveredPSCB8_Field19(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._WaterAlphaMultiply,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeSmoothness,Graph_NM_River_SSArray[instanceIndex]._NMFoamSmoothness,Graph_NM_River_SSArray[instanceIndex]._NMWaterSmoothness); }
float4 RecoveredPSCB8_Field3(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._FoamColor.x,Graph_NM_River_SSArray[instanceIndex]._FoamColor.y,Graph_NM_River_SSArray[instanceIndex]._FoamColor.z,0.0); }
float4 RecoveredPSCB8_Field4(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.x,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.y,Graph_NM_River_SSArray[instanceIndex]._SmallCascadeColor.z,0.0); }
float4 RecoveredPSCB8_Field5(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.x,Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.y,Graph_NM_River_SSArray[instanceIndex]._BigCascadeColor.z,0.0); }
float4 RecoveredPSCB8_Field21(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Water_Specular_Close,Graph_NM_River_SSArray[instanceIndex]._Water_Specular_Far,Graph_NM_River_SSArray[instanceIndex].BackfaceAlpha,Graph_NM_River_SSArray[instanceIndex]._EdgeFalloffPower); }
float4 RecoveredPSCB8_Field20(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._Big_Cascade_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._Small_Cascade_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._Side_Foam_Specular,Graph_NM_River_SSArray[instanceIndex]._WaterSpecularThreshold); }
float4 RecoveredPSCB8_Field34(uint index) { uint instanceIndex=index/35; return float4(Graph_NM_River_SSArray[instanceIndex]._AOPower,0.0,0.0,0.0); }
void RecoveredPS(
  float4 v0 : SV_POSITION0,
  float4 v1 : TEXCOORD0,
  float4 v2 : TEXCOORD1,
  float4 v3 : TEXCOORD2,
  float4 v4 : TEXCOORD3,
  float4 v5 : TEXCOORD4,
  float4 v6 : COLOR0,
  float v7 : TEXCOORD5,
  float w7 : TEXCOORD7,
  float4 v8 : TEXCOORD6,
  float4 v9 : TEXCOORD8,
  nointerpolation uint v10 : SV_InstanceID0,
  nointerpolation uint w10 : SV_IsFrontFace0,
  out float4 o0 : SV_Target0)
{
  float4 r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20;
  uint4 bitmask, uiDest;
  float4 fDest;

  r0.x = (int)v10.x + asint((float4(asfloat(unity_BaseInstanceID),0.0,0.0,0.0)).x);
  r1.x = v2.w;
  r1.y = v3.w;
  r1.z = v4.w;
  r0.yzw = (float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + -r1.xyz;
  r1.w = dot(r0.yzw, r0.yzw);
  r1.w = rsqrt(r1.w);
  r0.yzw = r1.www * r0.yzw;
  r1.w = min(1, abs(v3.z));
  r0.x = (int)r0.x * 35;
  r2.x = 1 + -r1.w;
  r2.xy = r2.xx * RecoveredPSCB8_Field6(r0.x + 6).yx + RecoveredPSCB8_Field12(r0.x + 12).wz;
  r2.xy = RecoveredPSCB8_Field13(r0.x + 13).yx * r2.xy;
  r2.xy = v1.yx * r2.xy;
  r2.zw = RecoveredPSCB8_Field28(r0.x + 28).yz * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r2.zw = frac(r2.zw);
  r3.x = 1 / RecoveredPSCB8_Field28(r0.x + 28).x;
  r4.xyzw = RecoveredPSCB8_Field13(r0.x + 13).xyzw * v1.zwzw;
  r4.xyzw = r4.xyzw * r3.xxxx;
  r3.yz = r2.xy * r2.zz + r4.xy;
  r5.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredPSCB8_Field28(r0.x + 28).yz + float2(-0.5,-0.5);
  r5.xy = frac(r5.xy);
  r2.xy = r2.xy * r5.xx + r4.xy;
  r4.xy = r2.zw * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r4.xy = sin(r4.xy);
  r6.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler3, r3.yz).xyzw;
  r6.x = r6.x * r6.w;
  r5.xz = r6.xy * float2(2,2) + float2(-1,-1);
  r6.xy = RecoveredPSCB8_Field27(r0.x + 27).ww * r5.xz;
  r2.z = dot(r6.xy, r6.xy);
  r2.z = min(1, r2.z);
  r2.z = 1 + -r2.z;
  r6.z = sqrt(r2.z);
  r7.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler3, r2.xy).xyzw;
  r7.x = r7.x * r7.w;
  r5.xz = r7.xy * float2(2,2) + float2(-1,-1);
  r7.xy = RecoveredPSCB8_Field27(r0.x + 27).ww * r5.xz;
  r2.z = dot(r7.xy, r7.xy);
  r2.z = min(1, r2.z);
  r2.z = 1 + -r2.z;
  r7.z = sqrt(r2.z);
  r5.xzw = r7.xyz + -r6.xyz;
  r5.xzw = abs(r4.xxx) * r5.xzw + r6.xyz;
  r2.z = 1 + v3.z;
  r2.z = 0.5 * r2.z;
  r2.z = rsqrt(abs(r2.z));
  r2.z = 1 / r2.z;
  r6.xy = RecoveredPSCB8_Field6(r0.x + 6).yx * r2.zz;
  r6.zw = RecoveredPSCB8_Field10(r0.x + 10).wz * -r6.xy + RecoveredPSCB8_Field10(r0.x + 10).wz;
  r6.zw = RecoveredPSCB8_Field10(r0.x + 10).yx * r6.zw;
  r6.zw = v1.yx * r6.zw;
  r7.xy = RecoveredPSCB8_Field10(r0.x + 10).xy * v1.zw;
  r7.xy = r7.xy * r3.xx;
  r7.zw = r6.zw * r2.ww + r7.xy;
  r7.zw = r5.xz * float2(0.0500000007,0.0500000007) + r7.zw;
  r6.zw = r6.zw * r5.yy + r7.xy;
  r6.zw = r5.xz * float2(0.0500000007,0.0500000007) + r6.zw;
  r8.xyzw = _Foam.Sample(Recovered_Linear_Repeat_Sampler3, r7.zw).xyzw;
  r9.xyzw = _Foam.Sample(Recovered_Linear_Repeat_Sampler3, r6.zw).xyzw;
  r2.w = r9.x + -r8.x;
  r2.w = abs(r4.y) * r2.w + r8.x;
  r3.w = 9.99999996e-012 + v5.w;
  r8.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v5.xy).xyzw;
  r5.y = cmp((float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).x < 0);
  r7.x = 1 + -r8.x;
  r7.x = r5.y ? r8.x : r7.x;
  r7.y = (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y + -(float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
  r7.x = r7.x * r7.y + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
  r7.x = saturate(-v7.x + r7.x);
  r8.xy = v5.xy / r3.ww;
  r9.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r8.xy).xyzw;
  r8.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r9.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r8.z = 1 / r8.z;
  r8.w = cmp((float4(unity_OrthoParams.x,unity_OrthoParams.y,unity_OrthoParams.z,unity_OrthoParams.w)).w >= 1);
  if (r8.w != 0) {
    r9.x = r7.x;
  } else {
    r9.x = -v7.x + r8.z;
  }
  r9.yz = float2(0.0222222228,0.0222222228) * (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz;
  r10.xy = -(float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).xz * float2(0.0222222228,0.0222222228) + float2(1,1);
  r10.xy = -r10.xy + r1.ww;
  r10.xy = max(float2(0,0), r10.xy);
  r10.xy = min(float2(2,2), r10.xy);
  r9.yz = float2(1,1) / r9.yz;
  r9.yz = saturate(r10.xy * r9.yz);
  r9.yz = float2(1,1) + -r9.yz;
  r9.yz = log2(r9.yz);
  r9.yz = (float4(_BigCascadeAngle,_BigCascadeAngleFalloff,_SmallCascadeAngle,_SmallCascadeAngleFalloff)).yw * r9.yz;
  r9.yz = exp2(r9.yz);
  r1.w = min(1, r9.y);
  r9.x = RecoveredPSCB8_Field26(r0.x + 26).x + r9.x;
  r9.x = log2(abs(r9.x));
  r9.x = RecoveredPSCB8_Field25(r0.x + 25).w * r9.x;
  r9.x = exp2(r9.x);
  r9.x = min(1, r9.x);
  r2.w = r9.x * r2.w;
  r2.w = saturate(r1.w * -r2.w + r2.w);
  r10.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler3, r3.yz).xyzw;
  r11.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler3, r2.xy).xyzw;
  r2.x = r11.x + -r10.x;
  r2.x = abs(r4.x) * r2.x + r10.x;
  r2.y = RecoveredPSCB8_Field25(r0.x + 25).z * r2.x;
  r2.y = log2(abs(r2.y));
  r2.y = RecoveredPSCB8_Field25(r0.x + 25).y * r2.y;
  r2.y = exp2(r2.y);
  r2.y = saturate(RecoveredPSCB8_Field25(r0.x + 25).x * r2.y);
  r2.y = r2.w * r2.y;
  r2.w = RecoveredPSCB8_Field26(r0.x + 26).z * r2.y;
  r10.xyzw = _Side_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler3, r7.zw).xyzw;
  r10.x = r10.x * r10.w;
  r3.yz = r10.xy * float2(2,2) + float2(-1,-1);
  r10.xy = r3.yz * r2.ww;
  r3.y = dot(r10.xy, r10.xy);
  r3.y = min(1, r3.y);
  r3.y = 1 + -r3.y;
  r10.z = sqrt(r3.y);
  r11.xyzw = _Side_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler3, r6.zw).xyzw;
  r11.x = r11.x * r11.w;
  r3.yz = r11.xy * float2(2,2) + float2(-1,-1);
  r11.xy = r3.yz * r2.ww;
  r2.w = dot(r11.xy, r11.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r11.z = sqrt(r2.w);
  r9.xyw = r11.xyz + -r10.xyz;
  r9.xyw = abs(r4.yyy) * r9.xyw + r10.xyz;
  r3.yz = RecoveredPSCB8_Field14(r0.x + 14).zw * float2(1.20000005,1.20000005);
  r4.xy = RecoveredPSCB8_Field8(r0.x + 8).xy * r3.yz;
  r6.zw = RecoveredPSCB8_Field8(r0.x + 8).xy * r1.xz;
  r6.zw = r6.zw * r3.xx;
  r4.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r4.xy + r6.zw;
  r4.xy = r5.xz * float2(0.0500000007,0.0500000007) + r4.xy;
  r10.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler3, r4.xy).xzyw;
  r10.x = r10.x * r10.w;
  r4.xy = r10.xz * float2(2,2) + float2(-1,-1);
  r2.w = dot(r4.xy, r4.xy);
  r2.w = min(1, r2.w);
  r2.w = 1 + -r2.w;
  r2.w = sqrt(r2.w);
  r6.z = cmp(0 < v3.z);
  r6.w = cmp(v3.z < 0);
  r6.z = (int)-r6.z + (int)r6.w;
  r10.x = (int)r6.z;
  r10.z = 1;
  r11.x = v2.z;
  r11.z = v4.z;
  r12.xz = r4.xy * r10.xz + r11.xz;
  r12.y = v3.z * r2.w;
  r13.x = v2.x;
  r13.y = v3.x;
  r13.z = v4.x;
  r4.x = dot(r13.xyz, r12.xyz);
  r14.x = v2.y;
  r14.y = v3.y;
  r14.z = v4.y;
  r4.y = dot(r14.xyz, r12.xyz);
  r11.y = v3.z;
  r2.w = dot(r11.xyz, r12.xyz);
  r6.zw = saturate(RecoveredPSCB8_Field24(r0.x + 24).wz);
  r2.w = -1 + r2.w;
  r2.w = r6.z * r2.w + 1;
  r3.yz = RecoveredPSCB8_Field15(r0.x + 15).xy * r3.yz;
  r7.zw = RecoveredPSCB8_Field15(r0.x + 15).xy * r1.xz;
  r7.zw = r7.zw * r3.xx;
  r3.yz = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * r3.yz + r7.zw;
  r3.yz = r5.xz * float2(0.0500000007,0.0500000007) + r3.yz;
  r12.xyzw = _SlowWaterNormal.Sample(Recovered_Linear_Repeat_Sampler3, r3.yz).xzyw;
  r12.x = r12.x * r12.w;
  r7.zw = r12.xz * float2(2,2) + float2(-1,-1);
  r6.z = dot(r7.zw, r7.zw);
  r6.z = min(1, r6.z);
  r6.z = 1 + -r6.z;
  r6.z = sqrt(r6.z);
  r10.xz = r7.zw * r10.xz + r11.xz;
  r10.y = v3.z * r6.z;
  r12.x = dot(r13.xyz, r10.xyz);
  r12.y = dot(r14.xyz, r10.xyz);
  r6.z = dot(r11.xyz, r10.xyz);
  r6.z = -1 + r6.z;
  r6.z = r6.w * r6.z + 1;
  r7.zw = RecoveredPSCB8_Field24(r0.x + 24).zz * r12.xy;
  r10.xy = r9.xy + r5.xz;
  r10.z = r9.w * r5.w;
  r5.x = dot(r10.xyz, r10.xyz);
  r5.x = rsqrt(r5.x);
  r5.z = r10.z * r5.x;
  r12.xy = r4.xy * RecoveredPSCB8_Field24(r0.x + 24).ww + r7.zw;
  r12.z = r6.z * r2.w;
  r2.w = dot(r12.xyz, r12.xyz);
  r2.w = rsqrt(r2.w);
  r9.xyw = r12.xyz * r2.www;
  r10.xy = r10.xy * r5.xx + r9.xy;
  r10.z = r9.w * r5.z;
  r2.w = dot(r10.xyz, r10.xyz);
  r2.w = rsqrt(r2.w);
  r5.xzw = r10.xyz * r2.www;
  r4.xy = RecoveredPSCB8_Field14(r0.x + 14).yx * -r6.xy + RecoveredPSCB8_Field14(r0.x + 14).yx;
  r6.zw = RecoveredPSCB8_Field13(r0.x + 13).wz * r4.xy;
  r6.zw = v1.yx * r6.zw;
  r7.z = RecoveredPSCB8_Field27(r0.x + 27).x * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r7.z = frac(r7.z);
  r9.xy = r6.zw * r7.zz + r4.zw;
  r7.w = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredPSCB8_Field27(r0.x + 27).x + -0.5;
  r7.w = frac(r7.w);
  r4.zw = r6.zw * r7.ww + r4.zw;
  r6.z = r7.z * 3.14159274 + 4.71238899;
  r6.z = sin(r6.z);
  r12.xyzw = _SmallCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler3, r9.xy).xyzw;
  r12.x = r12.x * r12.w;
  r10.zw = r12.xy * float2(2,2) + float2(-1,-1);
  r12.xy = RecoveredPSCB8_Field26(r0.x + 26).yy * r10.zw;
  r6.w = dot(r12.xy, r12.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r12.z = sqrt(r6.w);
  r13.xyzw = _SmallCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler3, r4.zw).xyzw;
  r13.x = r13.x * r13.w;
  r10.zw = r13.xy * float2(2,2) + float2(-1,-1);
  r13.xy = RecoveredPSCB8_Field26(r0.x + 26).yy * r10.zw;
  r6.w = dot(r13.xy, r13.xy);
  r6.w = min(1, r6.w);
  r6.w = 1 + -r6.w;
  r13.z = sqrt(r6.w);
  r13.xyz = r13.xyz + -r12.xyz;
  r12.xyz = abs(r6.zzz) * r13.xyz + r12.xyz;
  r4.xy = RecoveredPSCB8_Field7(r0.x + 7).wz * r4.xy;
  r4.xy = v1.yx * r4.xy;
  r10.zw = RecoveredPSCB8_Field7(r0.x + 7).zw * v1.zw;
  r10.zw = r10.zw * r3.xx;
  r13.xy = r4.xy * r7.zz + r10.zw;
  r6.w = saturate(v6.x);
  r6.w = 1 + -r6.w;
  r13.zw = RecoveredPSCB8_Field12(r0.x + 12).yx * -r6.xy + RecoveredPSCB8_Field12(r0.x + 12).yx;
  r13.zw = RecoveredPSCB8_Field11(r0.x + 11).wz * r13.zw;
  r13.zw = v1.yx * r13.zw;
  r7.z = RecoveredPSCB8_Field26(r0.x + 26).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r7.z = frac(r7.z);
  r14.xyzw = RecoveredPSCB8_Field11(r0.x + 11).zwxy * v1.zwzw;
  r14.xyzw = r14.xyzw * r3.xxxx;
  r9.z = saturate(r9.z + -r1.w);
  r10.xy = -r10.xy * r2.ww + r12.xy;
  r10.xy = r9.zz * r10.xy + r5.xz;
  r2.w = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y * RecoveredPSCB8_Field26(r0.x + 26).w + -0.5;
  r2.w = frac(r2.w);
  r9.w = r7.z * 3.14159274 + 4.71238899;
  r9.w = sin(r9.w);
  r15.xy = r13.zw * r7.zz + r14.xy;
  r15.xy = r10.xy * float2(0.0299999993,0.0299999993) + r15.xy;
  r15.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler3, r15.xy).xyzw;
  r13.zw = r13.zw * r2.ww + r14.xy;
  r10.xy = r10.xy * float2(0.0299999993,0.0299999993) + r13.zw;
  r16.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler3, r10.xy).xyzw;
  r2.w = r16.x + -r15.x;
  r2.w = abs(r9.w) * r2.w + r15.x;
  r2.w = log2(abs(r2.w));
  r2.w = RecoveredPSCB8_Field28(r0.x + 28).w * r2.w;
  r2.w = exp2(r2.w);
  r2.w = saturate(RecoveredPSCB8_Field29(r0.x + 29).x * r2.w);
  r15.xyzw = _SmallCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler3, r9.xy).xyzw;
  r16.xyzw = _SmallCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler3, r4.zw).xyzw;
  r4.z = r16.x + -r15.x;
  r4.z = abs(r6.z) * r4.z + r15.x;
  r4.w = log2(abs(r4.z));
  r4.w = RecoveredPSCB8_Field32(r0.x + 32).x * r4.w;
  r4.w = exp2(r4.w);
  r7.z = RecoveredPSCB8_Field32(r0.x + 32).y * r6.w;
  r4.w = r4.w * r2.w;
  r7.z = r7.z * r4.w;
  r4.xy = r4.xy * r7.ww + r10.zw;
  r10.xyzw = _Small_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler3, r13.xy).xyzw;
  r10.x = r10.x * r10.w;
  r9.xy = r10.xy * float2(2,2) + float2(-1,-1);
  r10.xy = r9.xy * r7.zz;
  r7.w = dot(r10.xy, r10.xy);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r10.z = sqrt(r7.w);
  r15.xyzw = _Small_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler3, r4.xy).xyzw;
  r15.x = r15.x * r15.w;
  r9.xy = r15.xy * float2(2,2) + float2(-1,-1);
  r15.xy = r9.xy * r7.zz;
  r7.z = dot(r15.xy, r15.xy);
  r7.z = min(1, r7.z);
  r7.z = 1 + -r7.z;
  r15.z = sqrt(r7.z);
  r9.xyw = r15.xyz + -r10.xyz;
  r9.xyw = abs(r6.zzz) * r9.xyw + r10.xyz;
  r10.xy = r12.xy + r9.xy;
  r10.z = r12.z * r9.w;
  r7.z = dot(r10.xyz, r10.xyz);
  r7.z = rsqrt(r7.z);
  r9.xyw = r10.xyz * r7.zzz + -r5.xzw;
  r5.xzw = r9.zzz * r9.xyw + r5.xzw;
  r9.xy = RecoveredPSCB8_Field7(r0.x + 7).yx * -r6.xy + RecoveredPSCB8_Field7(r0.x + 7).yx;
  r9.xy = RecoveredPSCB8_Field6(r0.x + 6).wz * r9.xy;
  r9.xy = v1.yx * r9.xy;
  r12.xy = RecoveredPSCB8_Field33(r0.x + 33).yx * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy;
  r12.xy = frac(r12.xy);
  r12.zw = RecoveredPSCB8_Field6(r0.x + 6).zw * v1.zw;
  r12.zw = r12.zw * r3.xx;
  r13.zw = r9.xy * r12.xx + r12.zw;
  r14.xy = (float4(_Time.x,_Time.y,_Time.z,_Time.w)).yy * RecoveredPSCB8_Field33(r0.x + 33).yx + float2(-0.5,-0.5);
  r14.xy = frac(r14.xy);
  r9.xy = r9.xy * r14.xx + r12.zw;
  r12.zw = r12.xy * float2(3.14159274,3.14159274) + float2(4.71238899,4.71238899);
  r12.zw = sin(r12.zw);
  r15.xyzw = _BigCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler3, r13.zw).xyzw;
  r15.x = r15.x * r15.w;
  r15.xy = r15.xy * float2(2,2) + float2(-1,-1);
  r15.xy = RecoveredPSCB8_Field31(r0.x + 31).ww * r15.xy;
  r7.w = dot(r15.xy, r15.xy);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r15.z = sqrt(r7.w);
  r16.xyzw = _BigCascadeNormal.Sample(Recovered_Linear_Repeat_Sampler3, r9.xy).xyzw;
  r16.x = r16.x * r16.w;
  r16.xy = r16.xy * float2(2,2) + float2(-1,-1);
  r16.xy = RecoveredPSCB8_Field31(r0.x + 31).ww * r16.xy;
  r7.w = dot(r16.xy, r16.xy);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r16.z = sqrt(r7.w);
  r16.xyz = r16.xyz + -r15.xyz;
  r15.xyz = abs(r12.zzz) * r16.xyz + r15.xyz;
  r16.xy = RecoveredPSCB8_Field8(r0.x + 8).wz * r2.zz;
  r16.xy = RecoveredPSCB8_Field7(r0.x + 7).yx * -r16.xy + RecoveredPSCB8_Field7(r0.x + 7).yx;
  r16.xy = RecoveredPSCB8_Field9(r0.x + 9).yx * r16.xy;
  r16.xy = v1.yx * r16.xy;
  r16.zw = RecoveredPSCB8_Field9(r0.x + 9).xy * v1.zw;
  r16.zw = r16.zw * r3.xx;
  r17.xy = r16.xy * r12.xx + r16.zw;
  r6.xy = RecoveredPSCB8_Field9(r0.x + 9).wz * -r6.xy + RecoveredPSCB8_Field9(r0.x + 9).wz;
  r6.xy = RecoveredPSCB8_Field11(r0.x + 11).yx * r6.xy;
  r6.xy = v1.yx * r6.xy;
  r12.xy = r6.xy * r12.yy + r14.zw;
  r18.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler3, r12.xy).xyzw;
  r6.xy = r6.xy * r14.yy + r14.zw;
  r19.xyzw = _Noise.Sample(Recovered_Linear_Repeat_Sampler3, r6.xy).xyzw;
  r2.z = r19.x + -r18.x;
  r2.z = abs(r12.w) * r2.z + r18.x;
  r2.z = log2(abs(r2.z));
  r2.z = RecoveredPSCB8_Field32(r0.x + 32).w * r2.z;
  r2.z = exp2(r2.z);
  r2.z = saturate(RecoveredPSCB8_Field32(r0.x + 32).z * r2.z);
  r18.xyzw = BigCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler3, r13.zw).xyzw;
  r19.xyzw = BigCascadeWaterTess.Sample(Recovered_Linear_Repeat_Sampler3, r9.xy).xyzw;
  r3.x = r19.x + -r18.x;
  r3.x = abs(r12.z) * r3.x + r18.x;
  r6.x = log2(abs(r3.x));
  r6.xy = RecoveredPSCB8_Field31(r0.x + 31).yz * r6.xw;
  r6.x = exp2(r6.x);
  r6.x = r6.x * r2.z;
  r6.y = r6.y * r6.x;
  r9.xy = r16.xy * r14.xx + r16.zw;
  r14.xyzw = _Big_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler3, r17.xy).xyzw;
  r14.x = r14.x * r14.w;
  r12.xy = r14.xy * float2(2,2) + float2(-1,-1);
  r14.xy = r12.xy * r6.yy;
  r7.w = dot(r14.xy, r14.xy);
  r7.w = min(1, r7.w);
  r7.w = 1 + -r7.w;
  r14.z = sqrt(r7.w);
  r16.xyzw = _Big_Cascade_Foam_Normal.Sample(Recovered_Linear_Repeat_Sampler3, r9.xy).xyzw;
  r16.x = r16.x * r16.w;
  r12.xy = r16.xy * float2(2,2) + float2(-1,-1);
  r16.xy = r12.xy * r6.yy;
  r6.y = dot(r16.xy, r16.xy);
  r6.y = min(1, r6.y);
  r6.y = 1 + -r6.y;
  r16.z = sqrt(r6.y);
  r12.xyw = r16.xyz + -r14.xyz;
  r12.xyw = abs(r12.zzz) * r12.xyw + r14.xyz;
  r14.xy = r15.xy + r12.xy;
  r14.z = r15.z * r12.w;
  r6.y = dot(r14.xyz, r14.xyz);
  r6.y = rsqrt(r6.y);
  r12.xyw = r14.xyz * r6.yyy + -r5.xzw;
  r5.xzw = r1.www * r12.xyw + r5.xzw;
  r10.xyz = r10.xyz * r7.zzz + -r5.xzw;
  r5.xzw = v6.yyy * r10.xyz + r5.xzw;
  r10.xyz = r14.xyz * r6.yyy + -r5.xzw;
  r5.xzw = v6.zzz * r10.xyz + r5.xzw;
  r10.xyz = -(float4(_WorldSpaceCameraPos.x,_WorldSpaceCameraPos.y,_WorldSpaceCameraPos.z,0.0)).xyz + r1.xyz;
  r6.y = dot(r10.xyz, r10.xyz);
  r6.y = sqrt(r6.y);
  r7.z = r6.y / RecoveredPSCB8_Field30(r0.x + 30).w;
  r7.z = log2(abs(r7.z));
  r7.z = RecoveredPSCB8_Field30(r0.x + 30).z * r7.z;
  r7.z = exp2(r7.z);
  r7.z = min(1, r7.z);
  r10.x = RecoveredPSCB8_Field24(r0.x + 24).x;
  r10.z = 1;
  r10.xyz = r5.xzw * r10.xxz + -r5.xzw;
  r5.xzw = r7.zzz * r10.xyz + r5.xzw;
  r7.z = dot(r5.xzw, r5.xzw);
  r7.z = rsqrt(r7.z);
  r7.zw = r7.zz * r5.xz;
  r10.xy = RecoveredPSCB8_Field30(r0.x + 30).yy * r7.zw;
  r10.zw = float2(1,1) / (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy;
  r7.zw = r7.zw * RecoveredPSCB8_Field30(r0.x + 30).yy + r8.xy;
  r7.zw = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy * r7.zw;
  r7.zw = floor(r7.zw);
  r7.zw = float2(0.5,0.5) + r7.zw;
  r7.zw = r7.zw * abs(r10.zw);
  r14.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r7.zw).xyzw;
  r7.z = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r14.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
  r7.z = 1 / r7.z;
  r7.z = -v7.x + r7.z;
  r8.xy = (float4(_ScreenParams.x,_ScreenParams.y,_ScreenParams.z,_ScreenParams.w)).xy * r8.xy;
  r8.xy = floor(r8.xy);
  r8.xy = float2(0.5,0.5) + r8.xy;
  r8.xy = r8.xy * abs(r10.zw);
  r7.w = saturate(r7.z);
  r10.xy = r10.xy / r3.ww;
  r10.xy = r7.ww * r10.xy + r8.xy;
  r3.w = cmp(r7.z >= 0);
  r10.xy = r3.ww ? r10.xy : r8.xy;
  r14.xyzw = _GrabTexture.Sample(sampler_GrabTexture, r10.xy).xyzw;
  r12.xyw = RecoveredPSCB8_Field30(r0.x + 30).xxx * r14.xyz;
  r3.w = RecoveredPSCB8_Field23(r0.x + 23).w * (float4(_Time.x,_Time.y,_Time.z,_Time.w)).y;
  r15.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r10.xy).xyzw;
  r10.z = 1 + -r15.x;
  r10.xyw = r10.xyz * float3(2,2,2) + float3(-1,-1,-1);
  r16.xyzw = (float4(unity_CameraInvProjection[0][1],unity_CameraInvProjection[1][1],unity_CameraInvProjection[2][1],unity_CameraInvProjection[3][1])).xyzw * r10.yyyy;
  r16.xyzw = (float4(unity_CameraInvProjection[0][0],unity_CameraInvProjection[1][0],unity_CameraInvProjection[2][0],unity_CameraInvProjection[3][0])).xyzw * r10.xxxx + r16.xyzw;
  r16.xyzw = (float4(unity_CameraInvProjection[0][2],unity_CameraInvProjection[1][2],unity_CameraInvProjection[2][2],unity_CameraInvProjection[3][2])).xyzw * r10.wwww + r16.xyzw;
  r16.xyzw = (float4(unity_CameraInvProjection[0][3],unity_CameraInvProjection[1][3],unity_CameraInvProjection[2][3],unity_CameraInvProjection[3][3])).xyzw + r16.xyzw;
  r10.xyw = r16.xyz / r16.www;
  r10.xyw = float3(1,1,-1) * r10.xyw;
  r16.xyzw = (float4(unity_CameraToWorld[0][1],unity_CameraToWorld[1][1],unity_CameraToWorld[2][1],unity_CameraToWorld[3][1])).zyxz * r10.yyyy;
  r16.xyzw = (float4(unity_CameraToWorld[0][0],unity_CameraToWorld[1][0],unity_CameraToWorld[2][0],unity_CameraToWorld[3][0])).zyxz * r10.xxxx + r16.xyzw;
  r16.xyzw = (float4(unity_CameraToWorld[0][2],unity_CameraToWorld[1][2],unity_CameraToWorld[2][2],unity_CameraToWorld[3][2])).zyxz * r10.wwww + r16.xyzw;
  r16.xyzw = (float4(unity_CameraToWorld[0][3],unity_CameraToWorld[1][3],unity_CameraToWorld[2][3],unity_CameraToWorld[3][3])).zyxz + r16.xyzw;
  r18.xyzw = r3.wwww * float4(0.790000021,0.730000019,0.75999999,0.790000021) + r16.wyzw;
  r10.xyw = log2(abs(r11.xyz));
  r10.xyw = RecoveredPSCB8_Field33(r0.x + 33).www * r10.xyw;
  r10.xyw = exp2(r10.xyw);
  r7.z = r10.x + r10.y;
  r7.z = r7.z + r10.w;
  r7.z = 9.99999975e-006 + r7.z;
  r10.xyw = r10.xyw / r7.zzz;
  r15.yzw = cmp(float3(0,0,0) < r11.xyz);
  r11.xyz = cmp(r11.xyz < float3(0,0,0));
  r11.xyz = (int3)-r15.yzw + (int3)r11.xyz;
  r11.xyz = (int3)r11.xyz;
  r19.xyzw = RecoveredPSCB8_Field24(r0.x + 24).yyyy * r18.xyzw;
  r11.w = 1;
  r19.xyzw = r19.xyzw * r11.xwyw;
  r20.xyzw = _Caustic.Sample(sampler_Caustic, r19.xy).xyzw;
  r19.xyzw = _Caustic.Sample(sampler_Caustic, r19.zw).xyzw;
  r7.zw = RecoveredPSCB8_Field24(r0.x + 24).yy * r18.zy;
  r8.xy = float2(-1,1) * r11.zw;
  r7.zw = r8.xy * r7.zw;
  r18.xyzw = _Caustic.Sample(sampler_Caustic, r7.zw).xyzw;
  r15.yzw = r19.xyz * r10.yyy;
  r15.yzw = r20.xyz * r10.xxx + r15.yzw;
  r15.yzw = r18.xyz * r10.www + r15.yzw;
  r16.xyzw = r3.wwww * float4(-1.07000005,-1.07000005,-1.07000005,-1.07000005) + r16.xyzw;
  r18.xyzw = RecoveredPSCB8_Field24(r0.x + 24).yyyy * r16.xyzw;
  r11.xyzw = r18.xyzw * r11.xwyw;
  r18.xyzw = _Caustic.Sample(sampler_Caustic, r11.xy).xyzw;
  r11.xyzw = _Caustic.Sample(sampler_Caustic, r11.zw).xyzw;
  r7.zw = RecoveredPSCB8_Field24(r0.x + 24).yy * r16.zy;
  r7.zw = r7.zw * r8.xy;
  r16.xyzw = _Caustic.Sample(sampler_Caustic, r7.zw).xyzw;
  r11.xyz = r11.xyz * r10.yyy;
  r11.xyz = r18.xyz * r10.xxx + r11.xyz;
  r10.xyw = r16.xyz * r10.www + r11.xyz;
  r10.xyw = min(r15.yzw, r10.xyw);
  r10.xyw = saturate(RecoveredPSCB8_Field29(r0.x + 29).zzz * r10.xyw);
  r11.xyz = r12.xyw / RecoveredPSCB8_Field29(r0.x + 29).www;
  r10.xyw = RecoveredPSCB8_Field1(r0.x + 1).xyz * r10.xyw;
  r10.xyw = log2(abs(r10.xyw));
  r10.xyw = RecoveredPSCB8_Field29(r0.x + 29).www * r10.xyw;
  r10.xyw = exp2(r10.xyw);
  r10.xyw = r10.xyw * RecoveredPSCB8_Field29(r0.x + 29).www + r11.xyz;
  r10.xyw = -r14.xyz * RecoveredPSCB8_Field30(r0.x + 30).xxx + r10.xyw;
  r10.xyw = RecoveredPSCB8_Field22(r0.x + 22).www * r10.xyw + r12.xyw;
  if (r8.w != 0) {
    r3.w = r5.y ? r15.x : r10.z;
    r3.w = r3.w * r7.y + (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).z;
    r3.w = saturate(-v7.x + r3.w);
  } else {
    r5.y = (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).z * r15.x + (float4(_ZBufferParams.x,_ZBufferParams.y,_ZBufferParams.z,_ZBufferParams.w)).w;
    r5.y = 1 / r5.y;
    r3.w = -v7.x + r5.y;
  }
  r7.yz = RecoveredPSCB8_Field16(r0.x + 16).xz * r3.ww;
  r5.y = log2(abs(r7.z));
  r5.y = -RecoveredPSCB8_Field17(r0.x + 17).x * r5.y;
  r5.y = exp2(r5.y);
  r7.z = RecoveredPSCB8_Field17(r0.x + 17).z * r1.w;
  r7.w = 100 + -r5.y;
  r5.y = saturate(r7.z * r7.w + r5.y);
  r11.xyz = RecoveredPSCB8_Field2(r0.x + 2).xyz + -RecoveredPSCB8_Field0(r0.x + 0).xyz;
  r11.xyz = r5.yyy * r11.xyz + RecoveredPSCB8_Field0(r0.x + 0).xyz;
  r14.xyzw = _SlowWaterTesselation.Sample(Recovered_Linear_Repeat_Sampler3, r3.yz).xyzw;
  r2.w = r4.z * r2.w;
  r2.x = RecoveredPSCB8_Field18(r0.x + 18).y * r2.x;
  r2.x = r14.x * RecoveredPSCB8_Field18(r0.x + 18).y + r2.x;
  r3.y = r2.w * RecoveredPSCB8_Field18(r0.x + 18).z + -r2.x;
  r2.x = r9.z * r3.y + r2.x;
  r2.z = r3.x * r2.z;
  r3.x = RecoveredPSCB8_Field18(r0.x + 18).x * r2.z;
  r2.z = r2.z * RecoveredPSCB8_Field18(r0.x + 18).x + -r2.x;
  r2.x = r1.w * r2.z + r2.x;
  r2.z = r2.w * RecoveredPSCB8_Field18(r0.x + 18).z + -r2.x;
  r2.x = v6.y * r2.z + r2.x;
  r2.z = r3.x * r1.w + -r2.x;
  r2.x = v6.z * r2.z + r2.x;
  r2.x = RecoveredPSCB8_Field17(r0.x + 17).w * r2.x;
  r2.x = log2(abs(r2.x));
  r2.x = RecoveredPSCB8_Field17(r0.x + 17).y * r2.x;
  r2.x = exp2(r2.x);
  r2.x = RecoveredPSCB8_Field16(r0.x + 16).w * r2.x;
  r2.z = r6.y / RecoveredPSCB8_Field16(r0.x + 16).y;
  r2.x = r2.z * -r2.x + r2.x;
  r7.y = saturate(r7.y);
  r2.z = log2(r7.y);
  r2.z = RecoveredPSCB8_Field15(r0.x + 15).w * r2.z;
  r2.z = exp2(r2.z);
  r2.z = min(1, r2.z);
  r2.x = r2.x + -r2.z;
  r2.x = saturate(1 + r2.x);
  r2.z = dot((float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz, (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz);
  r2.z = rsqrt(r2.z);
  r3.xyz = (float4(_WorldSpaceLightPos0.x,_WorldSpaceLightPos0.y,_WorldSpaceLightPos0.z,_WorldSpaceLightPos0.w)).xyz * r2.zzz;
  r2.z = dot(r0.yzw, r3.xyz);
  r2.z = saturate(-r2.z);
  r2.z = RecoveredPSCB8_Field23(r0.x + 23).z * r2.z;
  r2.z = r2.z * r2.x;
  r2.x = saturate(r2.x * RecoveredPSCB8_Field15(r0.x + 15).z + r2.z);
  r3.xyz = RecoveredPSCB8_Field2(r0.x + 2).xyz + -r11.xyz;
  r2.xzw = r2.xxx * r3.xyz + r11.xyz;
  r3.x = saturate(RecoveredPSCB8_Field19(r0.x + 19).x * r3.w);
  r3.x = log2(r3.x);
  r3.x = RecoveredPSCB8_Field23(r0.x + 23).y * r3.x;
  r3.x = exp2(r3.x);
  r3.x = min(1, r3.x);
  r7.yzw = r2.xzw * r10.xyw;
  r2.xzw = -r2.xzw * r10.xyw + r2.xzw;
  r2.xzw = r3.xxx * r2.xzw + r7.yzw;
  r3.x = saturate(RecoveredPSCB8_Field23(r0.x + 23).x * r3.w);
  r3.x = log2(r3.x);
  r3.x = RecoveredPSCB8_Field18(r0.x + 18).w * r3.x;
  r3.x = exp2(r3.x);
  r3.x = min(1, r3.x);
  r2.xzw = r2.xzw + -r10.xyw;
  r2.xzw = r3.xxx * r2.xzw + r10.xyw;
  r3.xyz = RecoveredPSCB8_Field3(r0.x + 3).xyz + -r2.xzw;
  r3.xyz = r2.yyy * r3.xyz + r2.xzw;
  r10.xyzw = _SmallCascade.Sample(Recovered_Linear_Repeat_Sampler3, r13.xy).xyzw;
  r11.xyzw = _SmallCascade.Sample(Recovered_Linear_Repeat_Sampler3, r4.xy).xyzw;
  r3.w = r11.x + -r10.x;
  r3.w = abs(r6.z) * r3.w + r10.x;
  r3.w = r3.w * r6.w;
  r3.w = r3.w * r4.w;
  r4.x = log2(abs(r3.w));
  r4.x = RecoveredPSCB8_Field22(r0.x + 22).z * r4.x;
  r4.x = exp2(r4.x);
  r4.x = min(1, r4.x);
  r4.y = r9.z * r4.x;
  r7.yzw = r3.www * RecoveredPSCB8_Field4(r0.x + 4).xyz + -r3.xyz;
  r3.xyz = r4.yyy * r7.yzw + r3.xyz;
  r10.xyzw = _BigCascade.Sample(Recovered_Linear_Repeat_Sampler3, r17.xy).xyzw;
  r9.xyzw = _BigCascade.Sample(Recovered_Linear_Repeat_Sampler3, r9.xy).xyzw;
  r4.z = r9.x + -r10.x;
  r4.z = abs(r12.z) * r4.z + r10.x;
  r4.z = r6.w * r4.z;
  r4.z = r4.z * r6.x;
  r4.w = log2(abs(r4.z));
  r4.w = RecoveredPSCB8_Field22(r0.x + 22).y * r4.w;
  r4.w = exp2(r4.w);
  r4.w = min(1, r4.w);
  r1.w = r4.w * r1.w;
  r6.xyz = r4.zzz * RecoveredPSCB8_Field5(r0.x + 5).xyz + -r3.xyz;
  r3.xyz = r1.www * r6.xyz + r3.xyz;
  r6.xyz = r3.www * RecoveredPSCB8_Field4(r0.x + 4).xyz + -r2.xzw;
  r6.xyz = r4.xxx * r6.xyz + r2.xzw;
  r6.xyz = r6.xyz + -r3.xyz;
  r3.xyz = v6.yyy * r6.xyz + r3.xyz;
  r6.xyz = r4.zzz * RecoveredPSCB8_Field5(r0.x + 5).xyz + -r2.xzw;
  r2.xzw = r4.www * r6.xyz + r2.xzw;
  r2.xzw = r2.xzw + -r3.xyz;
  r2.xzw = v6.zzz * r2.xzw + r3.xyz;
  if (r8.w == 0) {
    r7.x = -v7.x + r8.z;
  }
  r3.x = saturate(RecoveredPSCB8_Field22(r0.x + 22).x * r7.x);
  r3.x = log2(r3.x);
  r3.x = RecoveredPSCB8_Field21(r0.x + 21).w * r3.x;
  r3.x = exp2(r3.x);
  r3.x = min(1, r3.x);
  r3.x = v6.w * r3.x;
  r3.y = RecoveredPSCB8_Field21(r0.x + 21).z * r3.x;
  o0.w = saturate(w10 ? r3.x : r3.y);
  r3.x = log2(r5.y);
  r3.x = RecoveredPSCB8_Field20(r0.x + 20).w * r3.x;
  r3.x = exp2(r3.x);
  r3.x = min(1, r3.x);
  r3.y = RecoveredPSCB8_Field21(r0.x + 21).x + -RecoveredPSCB8_Field21(r0.x + 21).y;
  r3.x = r3.x * r3.y + RecoveredPSCB8_Field21(r0.x + 21).y;
  r3.yzw = RecoveredPSCB8_Field20(r0.x + 20).zyx + -r3.xxx;
  r3.y = r2.y * r3.y + r3.x;
  r4.z = RecoveredPSCB8_Field20(r0.x + 20).y + -r3.y;
  r3.y = r4.y * r4.z + r3.y;
  r4.z = RecoveredPSCB8_Field20(r0.x + 20).x + -r3.y;
  r3.y = r1.w * r4.z + r3.y;
  r3.z = r4.x * r3.z + r3.x;
  r3.z = r3.z + -r3.y;
  r3.y = v6.y * r3.z + r3.y;
  r3.x = r4.w * r3.w + r3.x;
  r3.x = r3.x + -r3.y;
  r3.x = v6.z * r3.x + r3.y;
  r3.yz = RecoveredPSCB8_Field19(r0.x + 19).zy + -RecoveredPSCB8_Field19(r0.x + 19).ww;
  r2.y = r2.y * r3.y + RecoveredPSCB8_Field19(r0.x + 19).w;
  r3.y = RecoveredPSCB8_Field19(r0.x + 19).y + -r2.y;
  r2.y = r4.y * r3.y + r2.y;
  r3.y = RecoveredPSCB8_Field31(r0.x + 31).x + -r2.y;
  r1.w = r1.w * r3.y + r2.y;
  r2.y = r4.x * r3.z + RecoveredPSCB8_Field19(r0.x + 19).w;
  r2.y = r2.y + -r1.w;
  r1.w = v6.y * r2.y + r1.w;
  r2.y = RecoveredPSCB8_Field31(r0.x + 31).x + -RecoveredPSCB8_Field19(r0.x + 19).w;
  r2.y = r4.w * r2.y + RecoveredPSCB8_Field19(r0.x + 19).w;
  r2.y = r2.y + -r1.w;
  r1.w = v6.z * r2.y + r1.w;
  r4.x = dot(v2.xyz, r5.xzw);
  r4.y = dot(v3.xyz, r5.xzw);
  r4.z = dot(v4.xyz, r5.xzw);
  r2.y = dot(r4.xyz, r4.xyz);
  r2.y = rsqrt(r2.y);
  r4.xyz = r4.xyz * r2.yyy;
  r2.y = 1 + -r1.w;
  r3.y = dot(-r0.yzw, r4.xyz);
  r3.y = r3.y + r3.y;
  r3.yzw = r4.xyz * -r3.yyy + -r0.yzw;
  r5.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).x == 1.000000);
  if (r5.x != 0) {
    r5.x = cmp((float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).y == 1.000000);
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][1],unity_ProbeVolumeWorldToObject[1][1],unity_ProbeVolumeWorldToObject[2][1],unity_ProbeVolumeWorldToObject[3][1])).xyz * v3.www;
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][0],unity_ProbeVolumeWorldToObject[1][0],unity_ProbeVolumeWorldToObject[2][0],unity_ProbeVolumeWorldToObject[3][0])).xyz * v2.www + r5.yzw;
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][2],unity_ProbeVolumeWorldToObject[1][2],unity_ProbeVolumeWorldToObject[2][2],unity_ProbeVolumeWorldToObject[3][2])).xyz * v4.www + r5.yzw;
    r5.yzw = (float4(unity_ProbeVolumeWorldToObject[0][3],unity_ProbeVolumeWorldToObject[1][3],unity_ProbeVolumeWorldToObject[2][3],unity_ProbeVolumeWorldToObject[3][3])).xyz + r5.yzw;
    r5.xyz = r5.xxx ? r5.yzw : r1.xyz;
    r5.xyz = -(float4(unity_ProbeVolumeMin.x,unity_ProbeVolumeMin.y,unity_ProbeVolumeMin.z,0.0)).xyz + r5.xyz;
    r5.yzw = (float4(unity_ProbeVolumeSizeInv.x,unity_ProbeVolumeSizeInv.y,unity_ProbeVolumeSizeInv.z,0.0)).xyz * r5.xyz;
    r5.y = 0.25 * r5.y;
    r6.x = 0.5 * (float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z;
    r6.y = -(float4(unity_ProbeVolumeParams.x,unity_ProbeVolumeParams.y,unity_ProbeVolumeParams.z,unity_ProbeVolumeParams.w)).z * 0.5 + 0.25;
    r5.y = max(r6.x, r5.y);
    r5.x = min(r5.y, r6.y);
    r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
    r7.xyz = float3(0.25,0,0) + r5.xzw;
    r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r7.xyz).xyzw;
    r5.xyz = float3(0.5,0,0) + r5.xzw;
    r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
    r4.w = 1;
    r6.x = dot(r6.xyzw, r4.xyzw);
    r6.y = dot(r7.xyzw, r4.xyzw);
    r6.z = dot(r5.xyzw, r4.xyzw);
  } else {
    r4.w = 1;
    r6.x = dot((float4(unity_SHAr.x,unity_SHAr.y,unity_SHAr.z,unity_SHAr.w)).xyzw, r4.xyzw);
    r6.y = dot((float4(unity_SHAg.x,unity_SHAg.y,unity_SHAg.z,unity_SHAg.w)).xyzw, r4.xyzw);
    r6.z = dot((float4(unity_SHAb.x,unity_SHAb.y,unity_SHAb.z,unity_SHAb.w)).xyzw, r4.xyzw);
  }
  r5.xyzw = r4.xyzz * r4.yzzx;
  r7.x = dot((float4(unity_SHBr.x,unity_SHBr.y,unity_SHBr.z,unity_SHBr.w)).xyzw, r5.xyzw);
  r7.y = dot((float4(unity_SHBg.x,unity_SHBg.y,unity_SHBg.z,unity_SHBg.w)).xyzw, r5.xyzw);
  r7.z = dot((float4(unity_SHBb.x,unity_SHBb.y,unity_SHBb.z,unity_SHBb.w)).xyzw, r5.xyzw);
  r4.w = r4.y * r4.y;
  r4.w = r4.x * r4.x + -r4.w;
  r5.xyz = (float4(unity_SHC.x,unity_SHC.y,unity_SHC.z,unity_SHC.w)).xyz * r4.www + r7.xyz;
  r5.xyz = r6.xyz + r5.xyz;
  r5.xyz = max(float3(0,0,0), r5.xyz);
  r5.xyz = log2(r5.xyz);
  r5.xyz = float3(0.416666657,0.416666657,0.416666657) * r5.xyz;
  r5.xyz = exp2(r5.xyz);
  r5.xyz = r5.xyz * float3(1.05499995,1.05499995,1.05499995) + float3(-0.0549999997,-0.0549999997,-0.0549999997);
  r5.xyz = max(float3(0,0,0), r5.xyz);
  r6.xyzw = unity_Lightmap.Sample(samplerunity_Lightmap, v8.xy).xyzw;
  r5.xyz = r6.xyz + r5.xyz;
  r5.xyz = RecoveredPSCB8_Field34(r0.x + 34).xxx * r5.xyz;
  r4.w = cmp(0 < (float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).w);
  if (r4.w != 0) {
    r4.w = dot(r3.yzw, r3.yzw);
    r4.w = rsqrt(r4.w);
    r6.xyz = r4.www * r3.yzw;
    r7.xyz = (float4(unity_SpecCube0_BoxMax.x,unity_SpecCube0_BoxMax.y,unity_SpecCube0_BoxMax.z,unity_SpecCube0_BoxMax.w)).xyz + -r1.xyz;
    r7.xyz = r7.xyz / r6.xyz;
    r8.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).xyz + -r1.xyz;
    r8.xyz = r8.xyz / r6.xyz;
    r9.xyz = cmp(float3(0,0,0) < r6.xyz);
    r7.xyz = r9.xyz ? r7.xyz : r8.xyz;
    r4.w = min(r7.x, r7.y);
    r4.w = min(r4.w, r7.z);
    r7.xyz = -(float4(unity_SpecCube0_ProbePosition.x,unity_SpecCube0_ProbePosition.y,unity_SpecCube0_ProbePosition.z,unity_SpecCube0_ProbePosition.w)).xyz + r1.xyz;
    r6.xyz = r6.xyz * r4.www + r7.xyz;
  } else {
    r6.xyz = r3.yzw;
  }
  r4.w = -r2.y * 0.699999988 + 1.70000005;
  r4.w = r4.w * r2.y;
  r4.w = 6 * r4.w;
  r6.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r6.xyz, r4.w).xyzw;
  r5.w = -1 + r6.w;
  r5.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).w * r5.w + 1;
  r5.w = (float4(unity_SpecCube0_HDR.x,unity_SpecCube0_HDR.y,unity_SpecCube0_HDR.z,unity_SpecCube0_HDR.w)).x * r5.w;
  r7.xyz = r5.www * r6.xyz;
  r6.w = cmp((float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).w < 0.999989986);
  if (r6.w != 0) {
    r6.w = cmp(0 < (float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).w);
    if (r6.w != 0) {
      r6.w = dot(r3.yzw, r3.yzw);
      r6.w = rsqrt(r6.w);
      r8.xyz = r6.www * r3.yzw;
      r9.xyz = (float4(unity_SpecCube1_BoxMax.x,unity_SpecCube1_BoxMax.y,unity_SpecCube1_BoxMax.z,unity_SpecCube1_BoxMax.w)).xyz + -r1.xyz;
      r9.xyz = r9.xyz / r8.xyz;
      r10.xyz = (float4(unity_SpecCube1_BoxMin.x,unity_SpecCube1_BoxMin.y,unity_SpecCube1_BoxMin.z,unity_SpecCube1_BoxMin.w)).xyz + -r1.xyz;
      r10.xyz = r10.xyz / r8.xyz;
      r11.xyz = cmp(float3(0,0,0) < r8.xyz);
      r9.xyz = r11.xyz ? r9.xyz : r10.xyz;
      r6.w = min(r9.x, r9.y);
      r6.w = min(r6.w, r9.z);
      r1.xyz = -(float4(unity_SpecCube1_ProbePosition.x,unity_SpecCube1_ProbePosition.y,unity_SpecCube1_ProbePosition.z,unity_SpecCube1_ProbePosition.w)).xyz + r1.xyz;
      r3.yzw = r8.xyz * r6.www + r1.xyz;
    }
    r8.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.yzw, r4.w).xyzw;
    r1.x = -1 + r8.w;
    r1.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).w * r1.x + 1;
    r1.x = (float4(unity_SpecCube1_HDR.x,unity_SpecCube1_HDR.y,unity_SpecCube1_HDR.z,unity_SpecCube1_HDR.w)).x * r1.x;
    r1.xyz = r1.xxx * r8.xyz;
    r3.yzw = r5.www * r6.xyz + -r1.xyz;
    r7.xyz = (float4(unity_SpecCube0_BoxMin.x,unity_SpecCube0_BoxMin.y,unity_SpecCube0_BoxMin.z,unity_SpecCube0_BoxMin.w)).www * r3.yzw + r1.xyz;
  }
  r1.xyz = RecoveredPSCB8_Field34(r0.x + 34).xxx * r7.xyz;
  r0.x = max(r3.x, r3.x);
  r0.x = max(r0.x, r3.x);
  r0.x = 1 + -r0.x;
  r2.xzw = r2.xzw * r0.xxx;
  r0.y = dot(r4.xyz, r0.yzw);
  r0.z = r2.y * r2.y;
  r0.z = max(0.00200000009, r0.z);
  r0.z = 0.280000001 * r0.z;
  r0.z = -r0.z * r2.y + 1;
  r0.x = r1.w + -r0.x;
  r0.x = saturate(1 + r0.x);
  r1.xyz = r0.zzz * r1.xyz;
  r0.y = 1 + -abs(r0.y);
  r0.z = r0.y * r0.y;
  r0.z = r0.z * r0.z;
  r0.y = r0.z * r0.y;
  r0.x = r0.x + -r3.x;
  r0.x = r0.y * r0.x + r3.x;
  r0.xyz = r1.xyz * r0.xxx;
  r0.xyz = r2.xzw * r5.xyz + r0.xyz;
  r0.w = w7.x / (float4(_ProjectionParams.x,_ProjectionParams.y,_ProjectionParams.z,_ProjectionParams.w)).y;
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