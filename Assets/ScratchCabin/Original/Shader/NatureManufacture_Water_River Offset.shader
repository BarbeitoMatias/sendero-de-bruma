Shader "ScratchCabin/NatureManufacture/Water/River Offset" {
	Properties {
		_CullModeOff0Front1Back2 ("CullMode Off 0 Front 1 Back 2", Float) = 0
		_GlobalTiling ("Global Tiling", Range(0.001, 100)) = 0
		[Toggle(_UVVDIRECTION1UDIRECTION0_ON)] _UVVDirection1UDirection0 ("UV Direction - V(T) U(F)", Float) = 0
		_Slope_Speed_Influence ("Slope Speed Influence", Vector) = (0,0,0,0)
		_Big_Cascade_Slope_Speed_Influence ("Big Cascade Slope Speed Influence", Vector) = (0.3,0.3,0,0)
		_MainWaterSpeed ("Main Water Speed", Vector) = (0.3,0.3,0,0)
		_WaterFlowUVRefresSpeed ("Water Flow UV Refresh Speed", Range(0, 1)) = 0.15
		_SlowWaterMixSpeed ("Wind Water Mix Speed", Vector) = (0,0,0,0)
		_SmallCascadeMainSpeed ("Small Cascade Main Speed", Vector) = (1,1,0,0)
		_SmallCascadeFlowUVRefreshSpeed ("Small Cascade Flow UV Refresh Speed", Range(0, 1)) = 0.15
		_BigCascadeMainSpeed ("Big Cascade Main Speed", Vector) = (1,1,0,0)
		_BigCascadeFlowUVRefreshSpeed ("Big Cascade Flow UV Refresh Speed", Range(0, 1)) = 0.15
		_EdgeFalloffMultiply ("Alpha Edge Falloff Multiply", Float) = 5.19
		_EdgeFalloffPower ("Alpha Edge Falloff Power", Float) = 0.74
		_WaterAlphaMultiply ("Alpha Global Multiply", Float) = 0.66
		_WaterAlphaPower ("Alpha Global Power", Float) = 1.39
		BackfaceAlpha ("Backface Alpha", Range(0, 1)) = 1
		_Clean_Water_Background_Brightness ("Clean Water Background Brightness", Float) = 0.9
		_CleanFalloffMultiply ("Clean Falloff Multiply", Float) = 1.29
		_CleanFalloffPower ("Clean Falloff Power", Float) = 0.38
		_ShalowColor ("Shalow Color", Color) = (0.4031684,0.5485649,0.5660378,0)
		_ShalowFalloffMultiply ("Shalow Falloff Multiply", Float) = 1.043
		_ShalowFalloffPower ("Shalow Falloff Power", Float) = 3.9
		_DeepColor ("Deep Color", Color) = (0.05660379,0.05660379,0.05660379,0)
		_BigCascadeTransparency ("Big Cascade Transparency", Range(0, 1)) = 3.9
		_Distortion ("Distortion", Range(0, 1)) = 0.03
		[NoScaleOffset] _SlowWaterNormal ("Water Normal", 2D) = "bump" {}
		_SlowWaterTiling ("Water Tiling", Vector) = (0,0,0,0)
		_SlowNormalScale ("Water Normal Scale", Float) = 0
		WindMicroWaveTiling ("Wind Micro Wave Tiling", Vector) = (0,0,0,0)
		_MicroWaveNormalScale ("Wind Micro Wave Normal Scale", Range(0, 2)) = 0
		_MacroWaveTiling ("Wind Macro Wave Tiling", Vector) = (0,0,0,0)
		_MacroWaveNormalScale ("Wind Macro Wave Normal Scale", Range(0, 2)) = 0
		_FarNormalPower ("Far Normal Power", Range(0, 1)) = 0.5
		_FarNormalBlendStartDistance ("Far Normal Blend Start Distance", Float) = 0
		_FarNormalBlendThreshold ("Far Normal Blend Threshold", Float) = 10
		_NMWaterSmoothness ("Water Smoothness", Range(0, 1)) = 0
		_NMFoamSmoothness ("Side Foam Smoothness", Range(0, 1)) = 0
		_SmallCascadeSmoothness ("Small Cascade Smoothness", Range(0, 1)) = 0
		_BigCascadeSmoothness ("Big Cascade Smoothness", Range(0, 1)) = 0
		_AOPower ("Water Ambient Occlusion", Float) = 1
		_Water_Specular_Close ("Water Specular Close", Range(0, 1)) = 0
		_Water_Specular_Far ("Water Specular Far", Range(0, 1)) = 0
		_WaterSpecularThreshold ("Water Specular Threshold", Range(0, 10)) = 0
		_Side_Foam_Specular ("Side Foam Specular", Range(0, 1)) = 0
		_Small_Cascade_Foam_Specular ("Small Cascade Foam Specular", Range(0, 1)) = 0
		_Big_Cascade_Foam_Specular ("Big Cascade Foam Specular", Range(0, 1)) = 0
		[NoScaleOffset] _Noise ("Cascade Noise", 2D) = "white" {}
		_SmallCascadeAngle ("Small Cascade Angle", Range(0.001, 90)) = 4
		_SmallCascadeAngleFalloff ("Small Cascade Angle Falloff", Range(0, 80)) = 0.7
		[NoScaleOffset] _SmallCascadeNormal ("Small Cascade Normal", 2D) = "bump" {}
		_SmallCascadeNormalScale ("Small Cascade Normal Scale", Float) = 0.5
		_SmallCascadeTiling ("Small Cascade Normal Tiling", Vector) = (2,2,0,0)
		[NoScaleOffset] _SmallCascade ("Small Cascade Foam", 2D) = "white" {}
		_Small_Cascade_Foam_Tiling ("Small Cascade Foam Tiling", Vector) = (2,2,0,0)
		_SmallCascadeColor ("Small Cascade Foam Color", Vector) = (0,0,0,0)
		_SmallCascadeFoamFalloff ("Small Cascade Foam Falloff", Range(0, 10)) = 0.01
		_Small_Cascade_Foam_Height_Mask ("Small Cascade Foam Height Mask", Range(0.01, 10)) = 0.01
		[NoScaleOffset] _Small_Cascade_Foam_Normal ("Small Cascade Foam Normal", 2D) = "bump" {}
		_Small_Cascade_Foam_Normal_Scale ("Small Cascade Foam Normal Scale", Float) = 0.5
		_NoiseTiling ("Small Cascade Noise Tiling", Vector) = (2,2,0,0)
		_NoiseSpeed ("Small Cascade Noise Speed", Vector) = (1,1,0,0)
		_Small_Cascade_Noise_Flow_UV_Refresh_Speed ("Small Cascade Noise Flow UV Refresh Speed", Range(0, 1)) = 0.15
		_SmallCascadeNoisePower ("Small Cascade Noise Power", Float) = 0
		_SmallCascadeNoiseMultiply ("Small Cascade Noise Multiply", Range(0, 40)) = 28.7
		_BigCascadeAngle ("Big Cascade Angle", Range(0.001, 90)) = 9.8
		_BigCascadeAngleFalloff ("Big Cascade Angle Falloff", Range(0, 80)) = 1.5
		_BigCascadeTiling ("Big Cascade Tiling", Vector) = (2,2,0,0)
		[NoScaleOffset] _BigCascadeNormal ("Big Cascade Normal", 2D) = "bump" {}
		_BigCascadeNormalScale ("Big Cascade Normal Scale", Float) = 0.5
		[NoScaleOffset] _BigCascade ("Big Cascade Foam", 2D) = "white" {}
		_Big_Foam_Cascade_Tiling ("Big Foam Cascade Tiling", Vector) = (20,20,0,0)
		_BigCascadeColor ("Big Cascade Foam Color", Vector) = (0,0,0,0)
		Big_Cascade_Foam_Falloff ("Big Cascade Foam Falloff", Range(0, 10)) = 0.01
		_Big_Cascade_Foam_Height_Mask ("Big Cascade Foam Height Mask", Range(1.5, 10)) = 1.5
		[NoScaleOffset] _Big_Cascade_Foam_Normal ("Big Cascade Foam Normal", 2D) = "bump" {}
		_Big_Cascade_Foam_Normal_Scale ("Big Cascade Foam Normal Scale", Float) = 0.5
		_Big_Cascade_Noise_Tiling ("Big Cascade Noise Tiling", Vector) = (2,2,0,0)
		_Big_Cascade_Noise_Speed ("Big Cascade Noise Speed", Vector) = (1,1,0,0)
		_Big_Cascade_Noise_Flow_UV_Refresh_Speed ("Big Cascade Noise Flow UV Refresh Speed", Range(0, 1)) = 0.15
		_BigCascadeNoisePower ("Big Cascade Noise Power", Float) = 0
		_BigCascadeNoiseMultiply ("Big Cascade Noise Multiply", Range(0, 40)) = 28.7
		_FoamDepth ("Side Foam Depth", Range(0, 10)) = 5.19
		_FoamFalloff ("Side Foam Falloff", Float) = 0.74
		_FoamWaveHardness ("Side Foam Wave Hardness", Range(0, 10)) = 0
		_FoamWavePower ("Side Foam Wave Power", Range(0, 10)) = 0
		_FoamWaveMultiply ("Side Foam Wave Multiply", Range(0, 10)) = 0
		_FoamColor ("Side Foam Color", Vector) = (0,0,0,0)
		[NoScaleOffset] _Foam ("Side Foam", 2D) = "white" {}
		_Side_Foam_Tiling ("Side Foam Tiling", Vector) = (8,8,0,0)
		_FoamSpeed ("Side Foam Speed", Vector) = (0.3,0.3,0,0)
		_Side_Foam_Flow_UV_Refresh_Speed ("Side Foam Flow UV Refresh Speed", Range(0, 1)) = 0.15
		[NoScaleOffset] _Side_Foam_Normal ("Side Foam Normal", 2D) = "bump" {}
		_Side_Foam_Normal_Scale ("Side Foam Normal Scale", Float) = 0
		[NoScaleOffset] _SlowWaterTesselation ("Water Tess", 2D) = "white" {}
		_SlowWaterTessScale ("Water Tess Scale", Float) = 0
		[HideInInspector] _texcoord4 ("", 2D) = "white" {}
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		MacroWaveTessScale ("Wind Macro Wave Tess Scale", Float) = 0
		[NoScaleOffset] _SmallCascadeWaterTess ("Small Cascade Water Tess", 2D) = "white" {}
		_SmallCascadeWaterTessScale ("Small Cascade Water Tess Scale", Float) = 0
		[NoScaleOffset] BigCascadeWaterTess ("Big Cascade Water Tess", 2D) = "white" {}
		_BigCascadeWaterTessScale ("Big Cascade Water Tess Scale", Float) = 0
		_Translucency_Global_Power ("Translucency Global Power", Range(0, 100)) = 10
		_Translucency_Direct_Sun_Power ("Translucency Direct Sun Power", Range(0, 100)) = 10
		_WaveTranslucencyFallOffDistance ("Wave Translucency FallOff Distance", Float) = 0
		_WaveTranslucencyPower ("Wave Translucency Power", Range(0, 10)) = 0
		_WaveTranslucencyHardness ("Wave Translucency Hardness", Float) = 0
		_WaveTranslucencyMultiply ("Wave Translucency Multiply", Range(0, 10)) = 0
		_SlowWaterTranslucencyMultiply ("Slow Water Translucency Multiply", Range(0, 10)) = 0
		_SmallCascadeTranslucencyMultiply ("Small Cascade Translucency Multiply", Range(0, 10)) = 0
		_BigCascadeTranslucencyMultiply ("Big Cascade Translucency Multiply", Range(0, 10)) = 0
		_Shore_Translucency_Multiply ("Shore Translucency Multiply", Range(0.01, 100)) = 0.66
		_Shore_Translucency_Power ("Shore Translucency Power", Range(0.01, 100)) = 1.39
		[Toggle(_USE_CAUSTIC)] _Use_Caustic ("Use_Caustic", Float) = 0
		_Caustic_Triplanar_Hardness ("Caustic Triplanar Hardness", Float) = 3
		[NoScaleOffset] _Caustic ("Caustic", 2D) = "white" {}
		[HDR] _Caustic_Color ("Caustic Color", Color) = (1,1,1,0)
		_Caustic_Tiling ("Caustic Tiling", Float) = 0.05
		_Caustic_Speed ("Caustic Speed", Float) = 0.4
		_Caustic_Falloff ("Caustic Falloff", Float) = 3.33
		_Caustic_Intensivity ("Caustic Intensivity", Float) = 7.07
		_Caustic_Blend ("Caustic Blend", Range(0, 1)) = 0.044
		[HideInInspector] __dirty ("", Float) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 0
Tags { "IgnoreProjector"="true" "Queue"="Transparent+0" "RenderType"="Custom" }
GrabPass { "" Tags {  }
}
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardBase" "Queue"="Transparent+0" "RenderType"="Custom" "ShadowSupport"="true" }
Cull [_CullModeOff0Front1Back2]
ZWrite On
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset 0, 0
ZClip On
Stencil { Ref 0 ReadMask 255 WriteMask 255
CompFront Always PassFront Keep FailFront Keep ZFailFront Keep
CompBack Always PassBack Keep FailBack Keep ZFailBack Keep
}
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredVS
#pragma fragment RecoveredPS
#pragma multi_compile_instancing
#pragma multi_compile __ DIRECTIONAL
#pragma multi_compile __ FOG_EXP
#pragma multi_compile __ FOG_EXP2
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTMAP_SHADOW_MIXING
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ VERTEXLIGHT_ON
#pragma multi_compile __ _USE_CAUSTIC
#pragma multi_compile __ _UVVDIRECTION1UDIRECTION0_ON
#pragma skip_optimizations d3d11
#pragma enable_d3d11_debug_symbols


#if defined(SHADER_STAGE_VERTEX)
#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 32 original keyword mappings.
// Original program 670 SHA256 66bde45addc9cad4eb8dbfc9f96d1d873f7db02767f2770d7678efccf7c5170c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/20126fc609300aca5c5221f45b06533421adf463c50f45a381f79c1849215fec.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 690 SHA256 2f8b1ea8b66c3cc92887accbb5dabc37187b2aa8e483592d23f702c26265cd63
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eda0bfb93d1a0ddffa6fc0954c377282b61a470aad7f91bccb37e5eee97c92a8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 32 original keyword mappings.
// Original program 262 SHA256 4da635a887f32a284d0232a3e229bd85acf650ec635f13894a9d8a5f8d01afdf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7958aa880e5eeaa682f28fc30725cc4904676af9a0e14676de987fcc8474bfab.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 282 SHA256 827fed43a3e929ca0e8c46848276f20c05bb929ace22b6d289199de23c3811b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e536e144367331e910c963bf794d0da894822d1bc5f8b02d3e3318ca2c1707f4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 534 SHA256 982b02e498cb3dce7111cc184eb9d3488a702809c53f4fb7d0e42afac598d6d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bcd4bbf4c327342cc1467d0040e41816a5ef21c902c1bf18e6af65f152b04671.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 554 SHA256 21a7e26f222677060e2108813152c22af4c78efcc5964de270646295842a7a9a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a43a430c0b584fb12a5cb44e9ae75b460eb22d596decc951cd4dc19dc8625faa.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 644 SHA256 89ae533c34dea8cfac792facda9aabbe57176318f3049215959306874698d458
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6a2946ef88d1083fd9140f6a3e3f37824dad2998e37661121827a78c9c13d410.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 654 SHA256 cfa75f377c75e2828648b9adfecf8e13dd0ec1a273551c8dead0d1f654152bed
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5b08aa366a8ffa53f741d35873a4ed4f1c07c807c74c96b2b44cabf0dc8ff886.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 32 original keyword mappings.
// Original program 671 SHA256 2e28272d8f93a8e1cfea25e7b578c8c6dcc2948ff5adf43aa96917577a416077
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f9a31ad6a6fb06a78b89fca2102d0f29d295a74f9771182046cd4ecfa871db0f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 682 SHA256 13b59ea61891aab88f3baa5f6dc830fbf81663fdaf8264f5d424e55d5930b3a8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/be0bec1b4c9f806d9d7629e86c3f4872fc6b51f466a04fbb05d08086d3c55f17.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 688 SHA256 4f86c01253e8f6bdfce9b3af84b2c261d886e0fbc0bad668bb0092b50f066e83
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bad07c8199b266750ea4dae6b7bb987d0459479b26aa26f5eea7981c3910092e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 691 SHA256 98a4516dc04c16ac23757dafcc210775ac0ed728c1ae356634365d698848812e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/10790da7cdafbb5a0f13b315803fc6560b54830b66fcf9537be3347d5fe355e2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 126 SHA256 6279123ce0522ac8f318babcea56a7b13679b48f926d72e34af36448920d40c5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9cabbff5237c7ce70803b5b72cad967c5eff3672eeedfd639a9325739cbc36fa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 146 SHA256 ccc39535d4dbf87802084c06b371457512c36b4ac08e64cd01d923e0a8028834
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f2d2ed17f2b361c1f7ff7067922ab66f65afcc162a259024aab4f1c59fc17a47.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 236 SHA256 2585c8532b01b9bf9900a993fb2a3317a7051a5bb1e640561e1bf56f9724549f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4c812de4b3cd4330d91352a250504ea580d95fd1aa8827d82d8dfe8cc9f07349.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 246 SHA256 32f4db4c07f454f57baffc1ccd97e61df2f31ff4399696cba81fc0f4bf2b8059
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f99594aa134bac8a7dea5d96af155277d2acf51e88f091fcc9004ccd72145969.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 32 original keyword mappings.
// Original program 263 SHA256 31d6e260c5f6282199abc1763154a6b18e49d77ab3bf11586da980162b3b068a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b037c9aed0bddc80c0b59396d2823210851e5db2a023855b6708633603c25c35.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 274 SHA256 fe39a423e40631bf3bd8e3b186947ba6eb55a9b788a3263146f88de6e8ede5c6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/80d315f4db221d48e944330b4e06247c70b731331db0537235ce60b0a30b8b3c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 280 SHA256 f9d634115eecd5f74f9d27d6b06ebe9a0445b2831cab5fcf8b3dd94a321ecb6c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ecc8b8778adfcb449e046b0450f96eff5900810a12b186430c6b5941eca28bf1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 283 SHA256 2a3858bfb29ba5ea03b3c82e14294b9274bd4c98fde8d82e394485f965624cb7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/caec41b9d82fa0ec6ae4a85ad1e402162af709a4ce7b17d9cc6b96ec2fd86c11.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 508 SHA256 e99bc223835629db57601f1d08f484e962e1ced7ebbc0782c1a11ac990edf8ba
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/98601760e17b1db3b546a8887ef838ebcf3269f75c2b8b161fa6b12a9367e043.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 518 SHA256 26cea062b369031917a857dbf76fb1e37746a4dcde35c0975dbf9f521c998f3e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f8a1f0ef699eaa73f58be8d7eda8bc499bf613d0c10a4b0befbfb95959753e81.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 535 SHA256 b5abbd2aba0193f6fef17259356f6c2ace1d75eacb5dc9f34425245b3670aa1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/262c7b18566fba55b53fa571612b9e272d37ff1fb1dba8d69fbda2a678584e89.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 546 SHA256 ed54ea84b74491461fc6cb0163c6ab88eaebc0f95cabb19d71287e4c0a6a31dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/68353f71a82cf4b764075f19532bec48a4c6351ce081c52aa8bdbdcd51290cb3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 552 SHA256 79dfccc44dca6ce18a519291e26b2cde6468710da9a598e3117d7c799584472a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fd24ed55a0176c61fdda885840dbcda9433bf546fe37aa65b20ff049284be6ed.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 555 SHA256 925e816ec2aa2b952581df539f50ee7edb187d92ba7ab528afe6416278e62db8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9d4406c6d17c1d6c979bbad42beeb2951b9fceed6346bdb1837eb72792726db0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 14 original keyword mappings.
// Original program 576 SHA256 f1cb076c00f2f410686547fd748eadb52790d6a56e10e60d67f57379e6a4c180
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/395c342b1d6b0cd6d59465e65ebad7b5ebf2de312f96ccbf40f0dcf03c7f54d5.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 586 SHA256 b4ef2de4bd8fad177278092fb45d1d4542cadceb429830cbf164c638da46c5a6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/484122e7a4995b3c6b04212d3f544cf4949cfee751d0d4fecdcc882b635c8995.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 636 SHA256 9d959d3e00daa0852afbda2fa04b30b69e1edbc50e162e1cc757626532c5edcd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6587a062cdd7fdfd833f3db05780dbffcf5561f49c567e9268d2402f71bee55c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 645 SHA256 11087377d0f3b64a83e2174dd222722a1f051277a731d360593eff69c201ee88
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9186e193b5bad667839b1f8c09d5b66162049c8c73d522defcee3d40e0d4f466.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 650 SHA256 ccc4f944d5f71a91960c891690ef44f2ecca447edb58ae0d998a9e87f66c33c1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e0a93598326957b2e720b1a3dfddd6b2343c517114b91f3fc0912070f4218764.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 655 SHA256 f5c0dea9a971f8499e5701dd4d277c2063b22f9d405365ffb3864eecece3502b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/79e4617f162f0f6988a3379df2f11c38a6909e50e8c70bb794ad9d747170235c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 680 SHA256 71ea1283f73e3bf7e2257f5c76037516df2d7b82ddefe402338a7899150c1f08
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1d34da5715bfacdc375f69f40edf756527a991b4b7a733035d7b0cd758c29fec.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 683 SHA256 af11069b1cba413f52e85054da16c0eefd1552039c3790eeee8f402e5a485ec9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c921eac6e71ebaee3621cc3b72e6729c6b4bbd2c59c7d06c0f90cc2e4cf83fb3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 689 SHA256 adc9d7dd5935b33e77e5d26bcddac9ff306879627a9248f33cefc18a3e444b31
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d4c74f5f9bc01ff97369f2fc67b930dd0123a4a75135804114831ab3cae8f1a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 100 SHA256 79ab6860609b432a27cf271b747865f92910e3b084440a6eda6c79233b1468d3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6e1b4eadee535bc6af03f8401508de31479a0d57d62b0a0d4e3f06ed6a5b7190.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 110 SHA256 bdaf2d5ec91ce8706cf3e9d43f25b4caf97a6798e2a0571d4648153dc547140a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c3f9d330b5c397550caa1a77c753b586c8f463621552e1bd0d1b0ba6bfc2e199.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 127 SHA256 3ec7fa530eb9a38a9fa97b16bc5494c853a5887e4c03921067486ecabe74c25e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/baf3afd92ac4155d6fe56ce683e19a0ec46e6f48cc9e43e7a0321ace3d5a3586.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 138 SHA256 78aaa696b26bac75a7a4ea2ff5c24dca6bc0c7854856ce8ccaa7a79e977b5980
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2f460fa562d577208ae83ad11ae3a6f0d00d4d6ec99e1f71d61490acbb12269f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 144 SHA256 4cabaf63c3bd51db55fd5c86540dcc66dc1ea5b3967bf0bb31646b2b84ad641d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c8a3fbcc9cf5f5b712b16dd1858b63899d4c3e8513f7cb2d586df298c509ddb5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 147 SHA256 c0580cba6ed159f082a9d3020a9cb3934fef8dedd80fc493d63951619cefd68d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c8762e248891aa7d9d1f28e64bc05adddca0a4e04f3ba0ba143555a4f9ff02dd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 228 SHA256 3acb0fcd8d7a6bc998df8d76a0032ba5ca6d18f05d86bbc272c9b320357da926
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bdc617da41fb3c113456179261c98f8ff4d088f068a8cf7184df84b1a46dfd4a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 237 SHA256 362323f8448c527aa6243d9ab8a8156e4f96071dcf5d65b940729c28e08e8958
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9feb804bc9b17039bb5791813ec07b3749cf716d60d5b4db5b5d2957e371850e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 242 SHA256 71c6d16eb1d3696c7cceb4496a4ad7a695f5c8a5774aac38704b77717f4b89ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/49baae540763ee869d5b1559009b8858b7ebdcad99174e19434ec463d25289d2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 247 SHA256 b5a27d8d344971d3713253996a93ac1223d31527f0001fa71e9393b4f32eca42
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6032117436f1c05257177d9f8381837194c2c44524f992f97132cbed0b95a5af.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 272 SHA256 0c0d1b0d48f33b1110786b65098292feefe18ae7a733c594355ca3ca88010e3a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a1643aea66a8d050e5535d992d4603c8dd219c1931eae52670835cbcc484b4d1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 275 SHA256 f83c5b29032c209a5efa82fac6cfec730b10ccd0bd5be0427eaf037ede8fd041
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f6ee80f617ef5e15ebbcdaac9f7abbbbd0a4d9540df51a0106c751f328b93c4b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 281 SHA256 7c2e7dd91332c86c9d5271fe02166a9c1d676397f973c4dec71fba4b4878df2d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/14ad63263cccb0dcd4ad2d5cd72e2e0e5637ffc1fae2de1192ac9983efd972ea.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 7 original keyword mappings.
// Original program 500 SHA256 c8d0f9b1a69f27280aab6efd29ac1f7ea4b3541bf7420d0ce78a8a6f65f17e24
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7141dc39e8827d9cb21a352393e510e02dadfe24f1887f483a03994675c33d89.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 509 SHA256 f9928e276544b3ca67c4e87e761fabcbc1e4fcc7e67331e630bf98f34df33589
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fb0af3d5acbda8743cbe7c701a48006a282bebd203fbaf23f636e4e2649f9acc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 514 SHA256 58a5aaa305d1a7c4e222f791594d4739b394c5c411911ffab77b5628e23b13e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3266462dbacff8e4735ef61ebd89a3066210b77ed918ade25b9eb8332928a371.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 519 SHA256 3fd36e58d6abbcbb46282e20b3cea3bc515c4f7717f2e67e7882f73f1a78bbbc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fa345b3c3b16e7a846b3e424d4364c7bb81de604168e7bc8194f1674633069aa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 544 SHA256 ee0d7f90c9e74f84cb9ec02fc625c1a5d1ff0bc95956820051f63d311e59ba67
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e7edc84434a4ba563b15681cb367030e6d2ab69ff49b6b2e6c6c49a9d484aa5d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 547 SHA256 139ab3e48fb0a736a3d560f20b9baf63fb3926f311648168d7810666360976fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f0a63975b1c9cd298539d091df5405f502ca94306039a663de5e59d05488bfc0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 553 SHA256 f71d0ed82650630f942255996ca7dd610e957ef102792fffc16ee3b8da37b53b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9ee99c7f9fc67e4cb6f8a0dc2f368a7cdcbce480d9711d281164ab1f526d47b9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 628 SHA256 db5c2e358c107216bcdaab7afdfa41cacfa0cc623ca887d9ec761f1d4e0f7cf8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a5ace35d9a81d445b00d9320c89901c9017b5a8955fc80ba293e544910850960.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 14 original keyword mappings.
// Original program 637 SHA256 54611a0f0d996575d8dcef16d83f30e61d65ccda35cf16cb14239c43a17eccd5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d6649f944a59e97de203ca8a18ce6e5bddbc316fcdc0fda6761858030d55841a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 651 SHA256 d032d24282529d0aae4c71d4740f3a0505358721e85b749326b415c7dc9d9e78
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2db41feb269ec6e2de4fe170681f6bc0b3cde7954e7b58b248bba0dd5d0b5433.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 674 SHA256 50b2b948bfb02647ba018d3af72c370c8273a6673b280ec6da6e2cc7c7953c69
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ce9f7ae4684ebb5977936f6b2a26c221fea135d6e5f8bb278bce3207abcbdef6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 681 SHA256 458680bdd59548fd943bb78c7119ccd293215d548c52aac5ce41909ede3946de
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f685f7cbcd0b2c8a1d8d3a88d52d05a4bee524ffbc2cfb8c05e53b8e74ee9930.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 92 SHA256 332c85009b5af37e8f6e11fd23097afa7a0dc38e46b7afc8ed6058cd717f115c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c06ef8c8c4f9b8a5709fd99572ad37c3532d668ad649423f33f6a64790855057.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 101 SHA256 89bf35dc24f70e3221f84f5af558998529e3fbf510fff24ea006d57fd4568ea2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6ce07df46e511df2d4aa21d90523f0c44fb187144af04f53504670b5d5cc9dd3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 106 SHA256 0a3c22083d6b642b5e81d4afcb37dafc1d452535a57821ee99f2e689b15ba5c3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/178deed860572e2c9fcff035bfad7edaf4b8222e10c5a7b9beeff8bf97dc8541.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 111 SHA256 20249db1d66a73495e983716a22af9a3a3311d51a3cef9bbde08a42e4d2cf9a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c2074aa7a1d78e59b9d27304ff2dffb1df71a5aa42c2c788b1ff90bc3fb0712b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 136 SHA256 7c9dc481dfa8fd106fc81e15789e155bc9a03b3e6047d8afd2788178fe1debfc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3211250101bb77689550ded2e66738a42383e49202bab7d8a5f8c52f6910b6ff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 139 SHA256 2ea4d65e7eca5dee2771a1c116c0409b79ba5f767d072aedd177805d4b351b2a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6bfb4399c8717084043f88824a374aa29e29c1a8b6ecc9da9378e63da95c2148.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 145 SHA256 f0ab662bb40e34a822ff35d2ff91417766595021db8d909ebafe8aa71d606d07
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/029c74c997421ef0eb914a73faf8ed1dd3fde0519a04498db3b9b4493b449b79.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 174 SHA256 f323841e7d2b16ec6a4303c5346dc838c647f899d524e62b06a5c43bdb451942
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6339f49ceeddab783a0a82aba1928c2365ce0956ae51258afb21d5ce504e01c1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 176 SHA256 13cffcf569484bc7a3881a4b9cac700a2f7291d4913411aad32097e07d6a1a03
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/36dee76e03defcadf42d01874da62d6553bcda8a8ef8b9e0c620463e26940847.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 179 SHA256 02be6bbc55d6d19fc3be388753eff0ab0a953d02e00d2a7267b8aed06e23bfc5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6d80295f900377f0ccad16ebcef8cacf450cb4794a04acba0350598b41d69477.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 220 SHA256 5bc61d32482280004ffb80060ac456aa9c538ae591e3e15de80e992dc7bb0164
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d461960073dd4509a4f44e3013db81c30066273af680bb567f9ac8da7ebf46bc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 229 SHA256 bb59977130de551118d68c12e4978a90367e011a292abfbae659e3887e66a360
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e0127e4e457425fa670da69da056e535bda1a0ec33604c3bdd9924e330bfc3d3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 243 SHA256 f1a69a38d102359975fccac41e8200e2b50a312990366df5430d37155a7d3b80
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c1ef56b9d370ce42c0e68ccf4b5e186c5a1150f10c5f03e062ef0f29920a4ccb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 266 SHA256 c5707603c32c4662c424ba85f594f3446944d5f50336ef781d50539aac8d4707
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2b79d667a67335743ab0a942ee49d0a19ec09b19907eb1a0093ab58101ec627c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 273 SHA256 290430fa5a869a4cec4c37812fdae3275f4658a7ff5f38052e9e041c94e5b846
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cf6b2ba2531b4bb645fdb7c55ced6ab28ed2eb3e67c0bc274be54684b2e82269.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 492 SHA256 8420725410603608c880ba4706b300fd1c8e1a63fa8294b49452794012b21a7f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/acbfcd44fe3e24618d318f2e91d1cbaebdd49d054a1713760ac092761fa12551.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 5 original keyword mappings.
// Original program 501 SHA256 3416cba5c8a9f96944b8a63fb673c9b244b30ab0b246eb18114b290f8ef96f47
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a658adff4e2795f43f7391b3124afd9210813432e209c36e7a19d86033c2f43e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 515 SHA256 23ab2989fa3a29d6b3a454df7a5ef02c2240d15c0a303a68fb05851668c0a1b2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/096665d53ae9183111f2c5adcbe62630fd105478ccb1a2343f145fbd51c20077.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 538 SHA256 aeb5e693d371f0150739361f6a2c2ce241f1c862c809fa0cd66f8f2a47cc61c0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1fd5e85fd80e7ad9157b3d62448e2ccb5c13306e64adb35a301d8e957c7712f2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 545 SHA256 c5e35630289c7c903070f770bea5a800922b58cbda804ab14c1a777f0c031085
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8f5e13eba317c0fb5e2f3c7110a5d18b12a6f42df9f809b9fd416ba1c8272199.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 626 SHA256 b98f5237322007a55a39c0f3f2015e3736dc6bbca6d498553947414ee7248b28
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c28ae5f9e9f80f56180fe8f582ea788adfc35f1c0639dbec5a1c875f3aa2eb51.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 629 SHA256 a8964fd2aaa7452572e5d4de047cb1e6d4c367dd610e288432c4e2625199adf6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7be23656a4ed8d290ced75bb74c714f16ba08b829d58aaece2984eefd507755e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 672 SHA256 1f06563a7ab97d20b0bfe5684a4cdd60f617eafaeca9a682503fb9119035837e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b5db36926f0f9e97740b766a1c3e0b83da541fabb79cff833cf55fdfa1d48a9f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 675 SHA256 25d5762d96738ed958654e4ae9665181a6992b14bbbbe8f7a43fe5f71d9a5443
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6be9cdfca5d603a27b9a211166ad27c22f697bac3eb5c6a1198f707b10c13b69.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 68 SHA256 05412a2ba8bb13088a246aab2b80de4309100afa3d1223e7644b34df5bcb18ee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/008311428953d4fc2987d12f84ce535630dc1d4496ec55e4bd4c8cedac98bbab.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 72 SHA256 6c20090cb3576d6a182dc9b4865e52a5ae5e499b186147bd8e4ff39006d8a2b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0560f490b8dd4544db6ebbc074727abb15764dd77d33dd79df8475b3106e152b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 77 SHA256 cdb901c1d640babc7d8eb39fb14c595ca174855c0ddb9a702736de818c029041
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fe9591d4b00b8ada95b16813e4dc6b215163d5a0a3dc2e829ef340b394fb1bf9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 84 SHA256 5c8c87a042ab6f9625993632207668b81268e6e333a01fb9ce238594e8cf489a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fdcaf9092c7d67b8da663d63af51e0c643318cd9511e0a125eb62c9b6bc1dd23.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 93 SHA256 99a10dbff218daee3a5cebde59c81bb73c1389f663d9a3b54715792fe584889a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d7ddc0870d9dc227d7abca383246c950dddbd9a81621628a337fec6586bd78a1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 107 SHA256 3773f9b11d61dc3f94294e7772ca2244ae926ca34f2b5d103f26a96d3672fb8f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/323e78e3a16b1d77bc5c1e2ce9122c182a1bbd5a3f5051592f9c634186352f9f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 130 SHA256 ea0b314140b298319d58be551bdfec15197413cb8922ffd88d00f1ae53299f96
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bc90cbfed48b975a2075bd1e6c684d63c23ec84bcb213773b53a8661a55bfd9d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 137 SHA256 d27dce082bc08b9c852807e610a52b3cf5122d4415aefe303bd9197afe47c4b5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1646f2f2ffb63975401c53fd9e716e5f783f2e1b4dbd640cf91726adbccc007e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 175 SHA256 0f19363e963641827c33b6d9b644c1b3c586e21094a30e2e234366e1df7c560b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f97d8af80c8360aa4f8eb4e7b8d20f677af42f0f3c89752846ee4f68c2ef7842.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 218 SHA256 5a66530de46a79f890bcbe1dcf9fbb1b3f592f5f04b915916197fdd96ca8a775
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/42976f74b59cdf4e238be488b489d145901c360a5a4af71d110a103c514b50db.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 221 SHA256 fd17e74f99a4af8821fd4ac656ad2c0ccea2bfa4c65eb4b57269d41555ff3bec
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f855dc541f0ac19987dd3034804bf68b73a71b35f477e5ff3c9c33014537ee1a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 264 SHA256 da258b6792553721b7560114fa9549ba95c5de393ef53b2be3d011b65fb064bc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c7a540d1107c498980dfdc32f48b6650c03350fa2e94bf8d1185a00fc8d6bcc6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 267 SHA256 769c86821d99f7d5b16c6a85336cb1c75ac1b7b2419f4c311efd8759c4364c2e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e5105e27377659d32c703e2652e55bbe8c39c62d52adcd947bb15a17494be488.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 490 SHA256 f9cc016c3e73c4c2233a807e529049a293d6ba71615d4d7255775e417ea0feeb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f4509f0dc3b9d0a6f58204d66b98b584f094557db751ca35d4a0cf7ac351eb60.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 493 SHA256 a6af302bb90361666a60238b2d65417139b0c57c46bf3a8a6cbe6b6783dc159e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b39259288b7441f44e5fdfbd1e84cd65ef29ee9c183753180b1b52653de973f9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 536 SHA256 fd5be3415bc58ebbe27acc0c1a663d8db6bc52a512985eb442a4fa2961a80d6b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ef018efc64d652d5745d91155668c36f20bc2d8387c5a402b45983141f6896a8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 539 SHA256 d49739e7c745a1a4144a724d7c809aa22a0dc8060f6d84c5e42a7dc08662d6f0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5dd7c66ad26cefe6ec5b62820b8eacdb3252fab79bcf2e80dc6e39a7342118ca.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 627 SHA256 b38e86ca37df3072480c8fccb9a5268439acde9a7601075a151b8b495bd1d317
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7daa46185cd9065662d7e8d6cbcbf73dbd698b4509624e53b6dafa94a84c8b1a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 673 SHA256 3a9d67bb726e9b409bb0f91e8dd8d5e548f2d48374e7afa3846b2c09b2748a6f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6b2e4c0cfb502585ab56d661a3d5f5ea92cfbabdd803a272e2022b55717d85e2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 5 original keyword mappings.
// Original program 69 SHA256 ba84834639b3e1c2b7cadb9c30077212cf832f19b370e15f7924f9fdc4a26203
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0181b3768c9d553e71e3f6d68ed7cce868f4c8f0ae67f737ecca63f667f23617.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 82 SHA256 4cebabb56e7855d0bff7907bbc8b382390722f9db6533f5fa36b97443ffef94b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/721744e0a1071738bb67cc1be91ef09635e8784bfd960950c500427d7ad5ab21.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 85 SHA256 f7996281bb2b7dcae7db4456155487b6ab28fe0aea2097bd92ff0113b16c3050
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/733dcc081b79c036cf452ce1f04e31c9a345f8d599a2ff355f556c7f721471ba.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 128 SHA256 efef16327cf06ace5d677c029df1c87e325d888128a8a54ca99ac23330c1e96a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b73d430a376ad97eae94f1d7719976eac413218aff68935c2f0dd16c1e85db89.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 131 SHA256 30ac79871430c84e00bd293bb282b03046191b3b5cee9de76ecffcb153f0c245
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b6dcefc5b951b395e96a8aa521694f642620cd4eed5d668c3af90ad307a4b0df.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 196 SHA256 56984d2d6daf065bde9be3b8d24560bed69be7ca8af7e54102f4398ca3dfbff7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d647369db2cf5461d230df04be512682a4af6749606ba8979b436b9a9fa03504.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 219 SHA256 fa9974cc7cd0ed252a7a5e948a946861ab7eb880aae642cc030eac72bf98599c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0e699d91ecf9e364ccc3f2cee301bc99536013e412b02a64169291562c3cb813.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 265 SHA256 718620866830b7502f17dba2a23a49249306363cd159ff2a5338e39bf7372d87
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7df531b44e714e9edc4367b36e6ca067a98c972e94dc64bb236ac59725697baf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 426 SHA256 e98608cf97312d1d5e9b4df7d339ac80875a735178eec5392b91e20bb7cacab6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/253250763000ead8d96663531d83c13e78e7c6217b3a462b1dd94c50ca329758.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 429 SHA256 8f271884306b22743f2388f411134888ef84e25b4f7296861299b61326aaf7eb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/37c9c7c5e0d87806a709cd4bf14793e863adf8f66d821c1d71186dbf478fb39a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 491 SHA256 de48c9e1ac2b508a76392c758da9fee8e954d27d13a7ec3b53d3478950c2f65e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4dbd6ca08f17636f690f43b3e25834fb0768dcc513f20b685fc89c2d687627f5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 537 SHA256 202f9cba86987cda03c77bddb4d1f9482a016ac38fb151b453022cc61164c5e0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/70d3804e172bf6764f28c3c1aaf62af103434641902c5846e98c0210a5d2144e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 563 SHA256 36333a829577b50424523e4e9b9e3acf15c342a4a4ae4f673e917248847c56b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/680770cc5ac8ae243b40945f3746b0a7847b4a3aba2e82ffaf600897391c195b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 83 SHA256 e2f540ad07c9b42deffe23fde6a446966dda343002e4f3550788e924ed200b84
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b0d2016f67e3d76cf3e8c5f10bc1e70e6c557da61fb467eecf35456314034cbf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 129 SHA256 f1a1a7b8e56a7707b3665fe45b8993fe819cc31478b034eb68837ded21ceff67
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b0d2effad1bb4eeaf3deb12b93a15ae6439e8384dd36c93f395993a2c1f541f9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 197 SHA256 553e899af347564b55f55076ef313a3cde0376d109157dde7407db46e12073ea
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dcec0c7791be2f1e2ad8fb9ff3a2208e49c3b511e9cf9a5f7d3bb4e82592bbb6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 469 SHA256 194c3772665a4f642ac33f8322799e788c90e3241fc826a14a059811ce4bf45a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ba15949ba0afd0b26d2690618dd3e4888ed52487003277ff0778858e459dc891.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 488 SHA256 6ce893cd63d65b9066f83a2eb602e833ebfb93e02f900d880fd2028f015d025c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6c9f816726195fd0857ce6a3a32842f91d812e6c101e41bacb21395d320f0c94.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b0d2effad1bb4eeaf3deb12b93a15ae6439e8384dd36c93f395993a2c1f541f9.hlsl"

#endif
#endif // Stage-specific original program
#if defined(SHADER_STAGE_FRAGMENT)
#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1450 SHA256 6077deb99939f8ace0995f91cf8c791705431957fe4e288b969186c7afb44646
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/daac6805b0d907c8a4be6bf3e814239c183304239fdd4424dee870fd70298970.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1546 SHA256 68f52a7c1733ea988edc3ba9af16b25852a32a0d17f623f1a867509d8bd4dcd8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cae6c2a3c36475c91633238d09375e57ae1a069cadc76d843aaf84b37f562b70.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1162 SHA256 9d776fef422ba92d01fd15e24c400d4d7f960c911df19487a8926ed83019853a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/210132d382922b0a6c96c2377da63021d8ae387e5726320e818e083c2a6cc30f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1258 SHA256 009d0a8442b954ebcb5fa0159d51ed62c730272a0b5180f2b5671ef67685f19b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e853a6ca2b04cb77f0549b002ae9685e8206587931fdb10ebda82bef45878b52.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1354 SHA256 9c62bc6585ec543e6d36b76c34901aa76faa6dbbda7d9ff9ebe03f2a9f1dcab8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c8ba2d668f97e34ae73a4d717d67e4754896d9cb3218c61d0b2bd94ca46866cc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1402 SHA256 e2bc34c4e2e389249e5d03926cfc2b5d77bd49821c3b8709ce917d201ffbdd02
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f23013f1991d91b22b972d5eb5aa44d43d8a4123df0646fb56788c98f4c9758d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1424 SHA256 0a2d38b0f3bbea194bf9d2c30a4d8415dee0a0e0029ba9f8189c0d7bb2c88cb1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a00ac35aa11d8573600654cde63c944c7b145f657b831c184e317b4a17c60f77.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1434 SHA256 f77f3e5fa396e66a110dbf60525f5bbf04f69598184cd61cf19aa5ca6801f15d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4a67d3415f2c7c37d25937cc209d6f81faecf6d95618d4c7dabcea8b95e583ac.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1442 SHA256 82d6078fec6b5fba9db3d6f37dbbdbfdc45d62b0bce59ae9a3552d0e6e04faac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d0e800f5d76e1ee411b8ae1fdfe061a840526725604fe0f066d6ae301f5a23ed.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1446 SHA256 3a7593d601f6ecee4282ff308e3a9dc7a69622c41c21d590ceb2bb0b0889e558
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4927862fc12f19e3e7b2b4d27b22dc3815a75da98a9245af6266ac47e4b65796.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1448 SHA256 38bfaf30e0e31201926c67ce2dc0e70c4f2373234ecd051c6a50587f02b4fa3f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/98722200ca29a4997f806a338e894faa555f6b173934118e1b45bb09526a1519.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1451 SHA256 977ed37de84fc9eaaee4f722f5b70c366622058ea3b4add16021029f976670b9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2a63b33c29574be794c7120920507deb3041bbbf621a6bd4b9839f1ae3b943a1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1498 SHA256 f98f09b6de613078dea5fcaf65d87e0faab1d6964e9ef554e33a86986be6d659
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e3e568fcb0d4a3d7a32a5f3079c55fd5d10d4a669df68f8bf5aa4bad08f633df.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1520 SHA256 b32d67d25fddf497f3b607319bb86813f37aa41d17919f3d431bdc59daf1d93d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7a9247b605a613d419e845432de3f5a2e0b4c37fdc75ed8749787a1238c6473f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1530 SHA256 056409d4eb7c122f16e32dff23b703ffc6d2ce725863ae5d1deca652570d1a5b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ee76cb2a7f137baec5299f53fcc72767ff72bb3967b20ada4921ac1a3fa058c0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1538 SHA256 75ba44d9d301880e7c506dac07568436186206a387f916ee863557c0d18d6c07
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0bceb5f4a7a07993c5350f80ee2505f315a506aa061f5774421eb1bb59486634.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1542 SHA256 7f30009f7e02075bc370bdd4c0fba09699961c4e565158cd69b3be482a8c65bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/72f9175a743f5a5c1e6fb68f4ae8e317ef6c65a3baa4e5f1cddeb489a33a12bb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1544 SHA256 79582405816765842fe4080e1e83a0df2288e76d6cb7ec0bc0f1f401e11a430d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1e6b1948df319b28f6f5d85b0dbab69d12a27cea5362474a235774bd4667d739.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1547 SHA256 2c7f80e7fd35df12f48669fe436ce731bfbe6f67e2f22ab9460f84111018eaa1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/33d8be4da5015911c64c98850e0b95f86f3b7b0eebf4c84c805d410e8c6f341e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1066 SHA256 a6f0c1a4157708d9316f7c61bf4da4fb99a667697735a4e8e03149d96aa3b0f5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ea0d67a21399d6a3f6e08b40f375c17b7c0fe001328541f43d8a01b6d44ce5f9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1114 SHA256 a7ab94cdf6fedece7ce66071207b2ccd41f526dac61ac464308cddf489a09d24
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/20ef087c7ad9dbf3db737fc483ef949225fb633b51fdb5185e87f57ecd0b3ff6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1136 SHA256 8619033a44775deac507c696182782bd856f0bf2414cd4df2a0728fd397b2d60
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/39f78a04549b8cd84d35503de3047c653f843d0de24282875b454b251f3a658b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1146 SHA256 e81282cf279b7cac73f2ce8d1588bc3b1a48fcdc340ecc1cdb4c2d6d0655b5f0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ef706e06778c4795a7c85e7b82629fa2c006a3a96978c1aa45af8b4d6eeeb853.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1154 SHA256 c499658cc35d7757f35fe520cb67c28e051fe3ad6806db32fc082e542aa96cbf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a65bf882a895c470edd34ff4788c2c5db079a5281faf115adc5fa7821e5cccfd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1158 SHA256 755bd7acf35afa11d332f4299976a165b784a20dc74470186488d8475bdbe2e7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9c30abe1c82df0b10189ea1c173e4fea0a014f3a8d8e4e6b726f72bd2b863cc7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1160 SHA256 0cca78eca1351e302503ae05b34a8c89f75fafa3949512c307848058bd58ebc8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d73549c450a39b43e358d5da8b8f48ce9990668a29a7a0ce186e962f931d1322.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1163 SHA256 6501746f5839f6f2c1f0ab69f582f35ebd55637f81a17133c19425461ce70925
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8f11f5a922d045ff74a30ca08b968fddf49f65bdfd4c99ebf1f595c0488dd755.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1210 SHA256 66ae90d5bda25f07cf1d23c123e985323a94886a663a1bd2b186258da800af2a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2259f37a5aa7b5fcce7ef734e1bde57cd2a50ea52c6d6fdc5e65e042064fe6fc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1232 SHA256 835ee01ce7cb6f5da91c4368ef968fa596fefc7d82f0bc9e5d110b75dca367ef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5afbd30174c5462fa15e17b3dc56e83758df99521a9355f04c67f8f2a8d514dc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1242 SHA256 2d340bf9683d95b00945bae67f03767cd6984fbbd648a5261d8443cf159970d9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/203b568f699ba465a3217251e86bc2506cb650d29ad64ef08e024c3c5cdf16d5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1250 SHA256 dca595e6e1d1ce66bd8e227071471b94e15789e3c65231a258e3832add23c27f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9c29f468f05e28746c99dcdc368a0e21e28549ab6ecbd6d0f0e41f391f2e0965.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1254 SHA256 9b6cbcd9b80f2df6591a53351e4c9062162de4599964af2f4f465a360f66ede6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6ef80c69cf38e869827ace3824ebc5d47d714f2013f3c30889ea71de11da58df.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1256 SHA256 2338c2dd421b4be9612980ea325d58b377939c4d6ddc1bfb762961434ad81f8e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/964503189a83dcb23aa20aa0b19a1abc49f2950b8eee810cf187b34f65e2002e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1259 SHA256 b5c56d2ec05276eb83c3515ff3b880f4c909fa9fc933391511b7430d4ef53566
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7b50da2f0bba9d65c301faef3ef16d5c985ad13b1e97a1f318037584186d5156.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1306 SHA256 ca174a1bb36f16d8f46c6571dcc6e2985f4d1745cf5625804a68098ace26e51d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/10f63972b63edf4b04c9c9939b88edf0ac5b1a998d1077c553c328d8323932c2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1328 SHA256 2a1a282775e45530bf080f85ed758dfc48bafe8a5dc0bb0aba5f2e71a8ef2014
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/77303706551cf4da6b74e1cffb14ecd09b82b7d9d30f03cd10a3443e0707bc52.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1338 SHA256 7c26ce380d916e9bc015d2b9bd999b89f2b0dc8f1f1bfb2d82b8a612cbc3899c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1b40989769e28c3bf8ee2d29ee3cb3571477a302399f5c3d7e2964a0750157b7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1346 SHA256 ae3e00839120d11439a66e20336de0f0bd4bed2bafd569c710d467c1a77581b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d981292693546d2681929e9abef7f9300c6fb7f2c867bdd0e200d91becdbfa3f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1350 SHA256 ccb3055b7d2622e09e95d51e4abf60e98ca38e903e3291116a34b7dbb4aba141
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f6f4c419c0bdbb8b486135248a1475caa2b9d5e0b021ec5f41ba8b4aaaec949f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1352 SHA256 605353c502f69fb285b3c80ea35e07c3811288213e1706233000dd4ac39cf7e4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/689686456d0ce94554e516a4c00d719de84cff0719578686d29544b33423f6f7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1355 SHA256 6526978c2c498f3a74a03fb04b8e9ec81d0a33f2e2fc5e3f8ae66ade29c20af6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/37736e27254aa8e2f95b245352e9a81834ca4282191fcb4a8b8ff69f2fa663e4.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1376 SHA256 852af7a9254107b454ca7bcbe8823554b2475cc77e9c8cdda7ef14f41ea8319c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/570f08657fb08d552a18e96c86293fb820a33a0133537b60fafd15223c17110e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1386 SHA256 450e1245513ea817fd0df9e231304c283e4e6910ff441540efcdb9008262f4d4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ee0514249a2903b7e22c63f8b52b702b753b67c1b2401b8afbf1535f4a1eb972.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1394 SHA256 de6f857c0cbd6e4f2c15875be1788f1ab7588dba8c25159a4e4ce5900865134f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9fa0d4d7535378ccf5aef7de14f1aca21a0aee62b9b82515eca884d6b5f5f6a6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1398 SHA256 e366ef7fc60452eecbfbc97c4d9596c02eebdb246ca05aefef3300b996fdbb58
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/07fed86870c2b9c66ceadb8f585852b5711941bd47edac34372b17e32a6472c3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1400 SHA256 d003102743e15acc6c296e572f5be947fcf856d7298951278f0e9af54768ddcf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/89bec686cb0dfee320f951088bacfb2ad4b47c692cb9034074e541c5b3cfee2a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1403 SHA256 a7b1861ea6f488e23194fb3aa0b268224808c60add7f7989c74895f3deacf60c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fba2a4de683a55223d6af74b1d73a6edcc303bbea18534ee727ba75e63f73b1e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1416 SHA256 3b6c14abef4938b26092a23e3d0a7db3bb43b7aed7d541fa5f47976a8e2c6a88
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d50c8102de562bb435148a3be9955019fe60711e3a80f18af067b37d69626a43.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1422 SHA256 e21b78372f6c7932f3d3ba3db2e373924f452c3cdaebce91f13a0f06a3b5fd0e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3aee392c3834b3c3fd794a56e5aa34dcbc9eb15d455bdc4803bea700d648489a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1425 SHA256 60c2c9fb5db3b14a0933e2522356e810517144ab6ac3d1a01588255f7bdd6682
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/34eb23cbd4d83e677800b17b70213125bc2fe6c06b4b941a2e8479d78b0e75d2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1430 SHA256 0cbf2ea49b3c27453a3d8b6f928bc73a75c129aa4f78a6432a7b38b75059256f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a89d12323995ea5be3741658e1ebb390bbf449645a7025a457537b0c39de1add.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1432 SHA256 3e0785f2141083716b80646352302471f5b0a33f5fd70d84a883cd58acbe66d5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ef1d83e785318a808afcab74def87d4d2e167526ac67ea9eab3caa437f181f61.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1435 SHA256 9397d2490493ea0a29383fca2abc3e88d56a740fa9a4f87c7805eeaabef465bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dc9af3bd2377d884a4b49fae2c76cc2c5b39cdf3356a3690a0651bdaf3607631.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1438 SHA256 55f9bc0a35d464b2c121dd53b012a5d88c52090ba1d2ce3903e5679758354df0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6a775a6efe82fb4384add2357bc484c2f9c5a019ef61366f9337cb97dfdef1ce.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1440 SHA256 5af2fb309da7eb1524ade681e26c639cfd0d1f7194a02492aa97dcf90cfab0ef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dd2026e8ab51d419d7d6333ca0734f6205201704c9ce39e48b32a73c34a63bff.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1443 SHA256 d8b3f7b2cd90821f0209cd4a2ade37892f351da0def7e782e18b0ecaf8c9e4e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/65cea2210ffeb6bb86e31a147b8c3927dddabf1f42b88e78090123e2946bc842.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1444 SHA256 7ee7b36a20c069ac470a717588b516825e8f657aaefa7187a29bb712ee2e3de8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/710a6fc346674ea1ff66b92aa53b0153e7206f39643ddab8d74b5da9f095717d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1447 SHA256 d7421e0a1c5e1f5d261ebb75fe141c531d0e8ab64b587d0ae211ac7b7b1f69cb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/70b5d4fecb5747b3b6af944b3d88a291333fc6cd1e8d6d198845ae93b3131a65.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1449 SHA256 5e007bef5b2d495ef16648a2edb8de9049c9b2f1a8f65fb602039b5140a4f54d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/13523f4f79872a02f553983abf4ea8664eb7765e50d3cdeca863f3d51a64f19b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1472 SHA256 ab925f6230a6d149aabeeb3c08fc180fa87d5895b93f4e06669acb9ed4058929
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ae8b619082ec086692ebb2a027b94dbb086f1cbc8a9a35d7d2f76c605c1dd7c2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1482 SHA256 0ba21c6397694e7bf84738217a068b53e6ea4d624e59bddab81c18c2d69d00af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e398feb70748df0229875787400e050ae3afe75f6d7fed7149aade19a2806578.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1490 SHA256 f685efd5830d00ef1a435c67373ed00136f3c06c67d11c6afc6b8bd481449c22
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/345c00a3be2f5b8c5dfad327a36241b76c99425e1c428ee394f23f064ebae8b2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1494 SHA256 eb481bdeb8b84e7e24f176f6814303f0c0b81d90987640b4cfbaa9c769d00b02
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/02d618505073a37db63e9706795e0dd7235455981b2c6797fa4d6ef7cc24c201.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1496 SHA256 860c4a7c6effa8c9534d08af643e7980c7ca3b992ac0b46387062da6dcddc1a2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fc9506f4854e46141f278426fd5983473e38d072ed17f95eb019e7b71995a24a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1499 SHA256 627af7c17fb278f059fc17ccf686deba3a70ae82f8c346e23c634e065e7a1d10
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ea7656d46bb6f33cad0b22476381fa9d266129001b9b9a650354c6b3c8faf0bb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1512 SHA256 119ddf80fa37f55021e2e7c5dd49aca64944fe9f7eec9b17e6c67d7f0a304f75
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/25c294f3549d296b6e4f3168d51d4f43f6aeebbe563cdead6e033996dec221d0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1518 SHA256 abbd4949d67ab1f86dd1cf864f31fa827b0fe30a9c080c23580ac118ab549659
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8af283b99f665442afded4a8389740cfa6d249ec1e883e308057de76e6484f35.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1521 SHA256 dc54fd2891d8e7bd252be40aaf173e7ffdfc956d9e80b1b7e3d1ff4a97ba1b97
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7753c9b6297c193d1d741a1b609fc8b2fee89f0a12fdfdb87545d379236eb2a2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1526 SHA256 7283ac8a606e744607f42580567f3638cbf97e157136e2284e2f22bd622a9070
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d5fecca9970834d6e0c8f083aa8d3d7d8a82e86af029e38b57c0186bedd94734.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1528 SHA256 e0cb3d19b87069f576c278d192ae8ec406818d69a4d49da45128ccf9d7cf0afe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e2f7ecb1c1b9dc3093f0c5ef446c1d4efcd088c1c7f195fe08d3ff35ceea9151.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1531 SHA256 50b711388ef149feafbebb15733d3046e7f7798507d2bd5cc7b18d23d62068c3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ca47197e52455efb9bcb8bc6d4fbe66c97b28ff3db676392a9ca4537a9396cc5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1534 SHA256 86aa3b15d8cce0d10959e782722a341763fbde4e1898caab71f8c8806f60740f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9e051f96065308dfa30a462f102905fe3a42984d2fddf1cc4d1bddebe0c88a91.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1536 SHA256 6279ecc6df83be87c79ad48c16310a64ae3442b24d27aa386ef174279c58ce46
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/92ad625d63eee434027003c1b0a0da7614161bd0996c08e81c789519cf9e901e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1539 SHA256 e3e6f5a5d18e5775e2c148ea5404bdcd876d08d404decb4883042c164c253135
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e4793a236590a9aff5677d2a8a0fc418d42e21c41a6a1f05635d290b3c13c47a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1540 SHA256 f59315486d737fe5e70da66de41726a69e64432f456538d14aa68bb1b7d26d31
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7fe88bec90d077182e877f715151685a426a6d21dd0583f2a5ce4ae01265bb43.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1543 SHA256 fd2372f26d9bb754cebced78eda9a183a11ba36afdc966e6f20ba735af046be0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4599be738674decf41666dc2fdd1ecd420be25ff7e2d747dd99091deb107d2ac.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1545 SHA256 3f89f9a0bd38f932774bc6f4518188fb2a5c537e33a51a5e3c79c671e43e6949
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/715f0942f408a0515d8e8764847eaad9ab13340c4fd5e36b1241e1087d30b1b3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1018 SHA256 ec10f90eec3f4371df6fa2494f5fc5dc24347376d9d006c312460f7c2df6c975
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7c3d3e0c26547c68859e496e2a352611e24e09ad9cc8d67688e2de3857884cfe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1040 SHA256 9292eb636bf154cf804842a10233db8a0739f8a8008473cd3ad6dbf3a4bb829d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8bc9a161e37a9ea6c87cc44dfcae3157b3bb9d804aac9060d9a821d0a4089f1b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1050 SHA256 9d1b069f95c2ca1d606f2a38575f4dda2d8d89f276426e4900c54d26f6fec80c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/79cb7be2c95523845cbd8e58c0f50bad8eab4e8c73749b1b0f9ff2a77718e012.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1058 SHA256 ea7faf0a443f6289525da7b413a4afc1404da69ee5c5b3ddeb9666a4c6aa6b69
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2b4e4b50dcb071b446b41bdec24f6798906372c8023a3363970d0294240a81d0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1062 SHA256 0c64a3cadf1c43aada9e60a8177b1575e3d26322d5820ec231b1dce806a66fe7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8e1b28a95e1c7ad33ddbf94ac1c7e4f5547c33f85c359a57a512e0407dd8d23a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1064 SHA256 72c6c5e5a12228b1befd592aeed5c030622a2a70a0f021456a7905ac12ce290f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ea28f86e39675bca42b5d0d4db363d5e0ff505ec1acc325a3693bd9ae986f9b6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1067 SHA256 27fbd2277f6adb662fd27d93c4afeca594275c8bd2f7c9840c34fbb55adcae1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/200c7b9f672a7a58e3c51ddf5f6a8979d6abd0d4c029eb83beb38dfdbe99b340.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1088 SHA256 d4bf5ed691f18a4a15dd3d29efd77cc5d5e30d6b4342436f8117f17e610e2790
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/368ad11e708c9ce62454dbf3683503f5366829fc54545cb6416eb7051f5ce9fb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1098 SHA256 18e377229b16af6aa4b0fd05693955580536ba5fd73b0e047a98250debdd02be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7ea4a47c77d4a8e7c5820c363c944e5ac58e02a80dba8fac75c2c2e297d0311b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1106 SHA256 c13da019036f8d4ead0543211e23a7ea47e1a49d263ff177d886588f3016f386
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e4cc79c468102d319d77c92f58a53c70528c22ab61e4dbcee06a8be49ba58fb9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1110 SHA256 f2cde35e852a35cc3cc92c2e679a009711ed0942d501ffa6880f39bc643f66bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a7d721583d909be30eb2422e12bee9b55f12fb7fd8cce00e974aef7f0fa18e4c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1112 SHA256 72fd0491c555b798c742bf639242cd3ad3ae0c7589cb6fa785237e4161f4a807
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bbed510a3c6ee579c862cd66aa793af929d4803582df6683ba1cff4616ba1af9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1115 SHA256 c2cb43c6e806377b82835de10f50da028b9c067a32bf24b4f8170d244d4dbc71
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/73fe98550e0c8fe00873c0f5253cb4eb0b472e82ff3226090bc4ba542803342b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1128 SHA256 4a1bc5f045bc0e0f1f5e45782923e58327b66ad325d69b78ae351fcbdd888d77
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/57b058349213292f336bec3b0793f0c7531ad85fd36fb890a33e96d871afdef0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1134 SHA256 9f5b41a7155a92297ffc399f99732a3aa8ebd0cd97e2f79240a5169ed2e00426
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d9de3cf305c839d6320feb093367a0791d1b10d3cfd9e1bc0fd482f4ed7380bb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1137 SHA256 0cefe7cce785380df686bb207f9ccf9707446f2ef565f6b92dc124a2f31ded1c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e7b6cdb47e50d8f0b1e6d03ef04f421982a7e6a48bf0848d3701ebe46ce2390e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1142 SHA256 400c95d8f2ae43f2396ce0e7ae4c88e299882d7e9896813672a7fb05881599d6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/08937b5d18037972099d92ab768de3807ec30c92d4881b3a2eaca500552f8b5e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1144 SHA256 fb443162993b9571c667f4c935732875dc6f91ab70b888f422c61b9309f8b601
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6f12fd8da017686e3b40a6e9fd0d289d79da4c94d003d7587316b98d02f5e63a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1147 SHA256 4052d454ee137b1e99184fb3e49598b38d9c4e6a6c6ebf86db7a62f65ce56718
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eb627603c2876f404f05f9d3dd02a381e546da7643254e938fb3d9a82207248f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1150 SHA256 46910024143e48a071b5689249c4db347394bd21e7bb85748a7f77987593ea4b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/54ea92fb648699221a0b369af4b4ab884ee75f630411904251a34a14b9d01128.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1152 SHA256 710c19ee4e436ff410f06b4b9a7a2ecc746863e7482211b277782a9d497e2876
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9aedb5a23c887ea786164b22d7f5b1f6fc0e8e01d5f7fb1c591f1e301611799a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1155 SHA256 19ab1982cac54125d642a2f55d736be47ced5a56b1fd680e5f1cec6611a0b980
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d6876ab54c453242706b97d2b16c7bade65d954a5ddd2896c209ef8a6aded584.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1156 SHA256 42577e374d586c6d7a63e6ce9beef1558736dccabf3dac5a6c95c43fb2e29475
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bb59217abe96e45b26b49501d9715040d2606888c72c94807bbe1461b7d11f46.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1159 SHA256 021840b31a76d00dbb50bbdc4b42d4fdfe102cee35680ba98fa00bf689bc39c0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6f525bd2287bb5e7798c9885b98336d2866b64fba23977a685fdd0594e6618f2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1161 SHA256 d08a96af45f0a803a60112b333d430b080efe825eb49b3721946a2f2b74caa50
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/56208175518e34d208412b41b78087d18ce0c90f8be81a2fac71791bd3bacc19.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1184 SHA256 b29bfacec12da1b49d585d0b40547c7d737e8095c07f85ee3ca4d0e82f318434
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7e19f3c7bc6eafed59e28deaf9475744eb22e621c187e0b50eae34258a325dc1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1194 SHA256 0831e021b9f58016c2893bf1e7d30733a7c03583f88b616afba6543910a9891c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4c16193db390bd41a99aad43829509bac8998469faed324522541f252bd9b569.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1202 SHA256 7d2e891343dcd7775571bb76decbb33932af1bbe6d661a4f0725b473d494ba96
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a405f12544b6e536ea73e481ae0dbd673a39cbd0713eed6cd4b7c7eb58b4c29c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1206 SHA256 d08f0878e503cb379021a004877a6f33ef8bf7fc0014a49d52c0c9c71ef68361
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0c794c7a8271e570a0c093c01be0b63e5d68ca061b554569b7ec8d4032ef25e7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1208 SHA256 6d48b468caff21336d2745a6c8bbd0d31859a1e039b208f4a9d24f4b0fa07985
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1f2bf7a7d7675c128a6002c21e0e406bb204ba8cb0b938368004374f97535622.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1211 SHA256 0e5333a96fede1593238eb7f7a4e22038bd85ecf3cf3705da1eead6c167803f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/feb75447d9bcecaa11465c14554b6d4f2ba262d5b7d977c0a52bb1172f754da8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1224 SHA256 26ca622f78c4582c62819a52844558fe770c87804bc6690fd00da3df39a5f7be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3e907ed9f5b9f06c501e7bbce163cd5d92b41968870beab3bc140c7d7c380126.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1230 SHA256 be192aaf73756c1af1d1330d8f8c2f213a89783d17a9f4499b2385c98553c4cb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b36588fb103c79204b274e863ea8ba4a0a9e3cc920aa6deab17896d0df28a3ac.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1233 SHA256 7e0117298be0371e5574d2c878eb62b6e70fcfbaf5f5d2a7221a354bd7405414
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3d52d89a990f3f59e3c8beec671d134e6f1a0111207712fc0e3fae90b59496de.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1238 SHA256 513172804ae1b59f00aeac3848037b69cbb43470bcd9b96a49d6b5b6a472b595
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/36ee0e0bb9876ec3b3789b47cc9d361b11f4531b226c2f251fd309d2f33ec9cb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1240 SHA256 ae4887752e6ce9821f9a583ef1f3b85209f5fb82ff18cf855a62bff03db89b36
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/30c2c2d064c05bd422d04d93c709ea5c8140a421bd2aa4c91b48dc96dfb87d53.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1243 SHA256 14ed14b52a3edb90bb3e6d5e50b2c41b5bf534705bf18091415aa14611d5f7f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f40477f98b324a5db45508e01f57ba34545991ffa4492df1de597c948207e37a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1246 SHA256 9d17b3b75c0c9e15d1f54b0caf4f7798867270f4473f5d45db641af36a86264c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d93c130e9b838080b0ca68dff81273d5a6e141fa20ef7a7c8ecc3a27fb996464.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1248 SHA256 d808a76f4e5365ec4a0aa2299590cecd5918ad9dfbf6398e000604593752545c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7e8d3f1f276a36d284129e267e077a297679af3fc4c14e8624cee6b9e086aec0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1251 SHA256 1894178509873277f41018c97a00103a12503443734c3f83f1de91d96c1026a8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/22ead0f12733ea9d1dec096bd33ba817ce06f6b6feecb57dc659f590d0e006fb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1252 SHA256 369d2019b07c5caa939d5c185fbd9383dfc508e5e19bfc3988e4ba878b1a221e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a5bc8f333704928d36b9a5578b528b0a574953dda9e64f6b0472034f0467cc1b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1255 SHA256 994759bde7d749e6b885168ae824e6c5a6a3d64b5f4afb779cf0596128263711
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/445e592ad0ecb31d24c6d79883f234cacd0ab3aee6d3b11d7e3fbb6dbec21e90.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1257 SHA256 0ced5f5c2faf060baf21b4f6added5b524e960d92f74a2c0059bd4b054b92f1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/050d9c36bbc7542aab318613186cfaa224093db04534e7daca76afa6ed22c051.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1280 SHA256 3316a2af9ed139ce1cb1d9aa138780626ccd77024b2288dc3e1272b304a05b1a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cebfed07dd6c6db05ba5247658e897d5535f1ce2ec65444ce25e578d7976f617.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1290 SHA256 540b04fa88b47177476349a2a53645b253349a4b21f4864d6e4fa0ff6dc5166f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/88f402aaa2e2c9da399564f38d4f7ff3037d8d78ca800fbf5630539ce6fb1ded.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1298 SHA256 dd9712d3e954c33f0c450b27116e03497f6427b018f358058ea02db67d5f6866
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e115e238caf7d4e7744c52c3d70ba0c40d568dea4277e70c1d96dd8fc88c0d48.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1302 SHA256 dc0e2dd965c2814acefff24567ae166baa0058e1cabef29e6fdfb4e4291b9b84
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e9f1664ce0a86e22b996a0097e030bc507e341cca0eb44ae74c38836d50fefac.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1304 SHA256 03be4c321b9622d9f52c4f92513d6bc438ef3c89ba5a481c4418a60f6d9a8494
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/05c303693f2ae46aa3efc7775a38ffe579d31856a19f3a032b94253efb60b7e6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1307 SHA256 16f941f17d6506396a8b919957d35e6e5f197353548fde4bed6123b312609153
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7711b37c4aed19a2ec324937f41c8b34ea27892067696cd486f4568739b84395.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1320 SHA256 5c2a90559edd7941cf343934149da4d7f1e406b481c4d98e00753b44af8bbbe7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d22e552be551d6990d27e92358a4bbf0249dd8e226b10c3954dbdcfb6338e077.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1326 SHA256 7d72f3d964b68564e70bc048b7011d40d0a4f976f3a88128d0105526f663d298
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/96744f742866e0f6f3a9030a011d298c8be985d681f8cda06f7c434a46214d15.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1329 SHA256 c7f091a0f4d56f39bfb67f9fc34ede81d9315928558b0942c6d820206da206b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1dd391a83aa9c61c0ea76ccb3f9a3dfb649eb117a4dae927455740e3e47c6c60.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1334 SHA256 8ccccd68f157f68d5dea184360050e4710a520cf9389c04636c0d596cc7ef4ea
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7492158cb8b69e61046d35d4d4b50ac1e890be08a4de83899f24657f496e0dca.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1336 SHA256 9abb40b1c3ea96d65c9616381d446740e6f273ea72ed4d824b8104a180abf5a4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2ae5d742289a686259aa629ac6cf6d8e34739575393fa74d2b317c155d03d736.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1339 SHA256 b52243fd7bc3e729470dd6404f29897fe24f44d6c0542f27b3f846b9288a81f4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6bd72c4cf0c716b2e33a6a3e353c4bd0a732d843a612897df9b864e3014983cc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1342 SHA256 d5623fccc35137f218ac2ea3f80ec20e64c58534b1639535adc29709155f9338
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e674a5acd1e38743ad2b297a56eafcca70f546f0ad23e748b22aae070fe24657.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1344 SHA256 60c36596a543eb2a5106c86962133755cb0f29727d45f6965a306abe4907f744
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fa7e7bb7ca58e847ffea0adf69c2d955f917ffaf8ea444583a025819a1794317.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1347 SHA256 f030452375872541090367d768de039f14d58c930e45995703092b92205c4cb8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/80b258cc4e34c046c7e8c436f09a282aa2428434ad8566856c4b4149df05c3d3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1348 SHA256 0862701102dabbbe20b6b94b144e61fd1be0dc7743bfa208cabc84c8f1686887
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e19f18d4dd61931856ff82f68abb5d0bebd0f8434f7d4ae1ed4cbcc91af00706.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1351 SHA256 0e549049e0ca05eba61968e872f56d88975a104107491aa41b85d213604e7c00
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fa2594a3e15c7ac40017e188e3a6ad623bb9327e88a95e9e041c8667d2229905.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1353 SHA256 0fd042a426e9e90f7e92d289603ce189d6dff5c42210930c761663f23ce02882
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9f7670e53d82249076cb0ca3ff3748ed7acc5cb431c3d7069970cc461e1a513e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1368 SHA256 ccb6f2ad5bc18d3ac6bbd3bac70addbfa944244b6be0d5c2ad644058eab6ae7f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/81e2e305088a63da86ece218aaefbc583d2405943055b5ee6bbde1456576b63f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1374 SHA256 5473abb4a22527ac0a41e1088db9a0f456ba83fdaede6903f8a3dfd260edad6a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fd97eb5567238aa3210dd1c3b404233a87a7e6de448f4ff25497787e0e9ffd41.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1377 SHA256 10fcfdb371d859b54e10c44a8c20f3f94180c0dc7305112e73a99a3f38cede9d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0a4a959b567af988b68ca122edfe5bacea028e2d7548a1c569a69871963c3d6e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1382 SHA256 e51ef41f517826487f5f1e70cf26dbd1123e4413fcf36156bbe2b5ead47fc186
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1017089111a3b35683364f75e682cfdff4a552856d85737eff1f825f3a677f0b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1384 SHA256 e95d73b7c34fd551652d46569857a9ba83baa32202ca8285dd4167d870baeab5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/37cd62ccf78fcb2dbfdc1ab53b8ddb0a139d0846f8cd95c4b5b476ff8329fb77.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1387 SHA256 60d56fb08a0d244eba360da2946d887ba53722f55b5f1653fbcfcf7dfbda40a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/093f3142763ef853732bc267b6d880178b0843bfdb7b1e51315927fbe57129c2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1390 SHA256 deafb0dc8f33ed2e9a94f92496101251ce29377cb6c4091cb3366f8cad058949
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/86b33c6054323fcc3ff616916b664bdb115b1e7b5205176051e7bfd8de679492.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1392 SHA256 bf2dd6d1c59864e5ab24338ba6a6a8e9c6f0e9f5c2c4d2585922741381478c93
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/984a7e01f790cd5cbb7f078f90d085bc0f5880043b1aece3c48a75e078f40c54.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1395 SHA256 da562675037ae95f57a87cf9db3c909447f3c220a96035a1e7a3429c71707f28
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d604e8987ccfe84937eb22760f230aa9937f09ba4be45b174f91951186c2e209.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1396 SHA256 d21f810e9b232baf5075b8c773d48f5084781397bfb9e4f59baea18ef272d19e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eb70c350c6a4e0fc4a72e72b3566bb596e88c23b5c1f62d0b2765bd726e84d19.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1399 SHA256 ed9c21b472ebc2a9586f06ebc1e7ad6be194f26553ed08b5a179a608a610ffe4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/002d5d0af46d1d44dca154b5363ab2e8f5a7dadd8fb4e37eef7b6321079ec999.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1401 SHA256 b447906153e2f349ff72c5d2e2a243b33bb5b6bf71e119466abf7cd2f5c2058c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/63ac40d00c861abb6137aaa09f0a523d3a26f60767e2b016fac85d4c8e8129f8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1408 SHA256 e347599026c18f45a9c45566461045f9c10d7a6cfd0c5ee5cc9fb5050c134b4e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/54a101bcfe598a75b1b362a75fee8fe9eeeba0519bd85a788fb9c33c5132dcac.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1412 SHA256 7164cec3c3b90d307cbc4a394fc903c6be86992f5dcec9f7521f16edb0921fc3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2781ea67c1d21219e8821619289dfdc19dc5a57732642917327989b75999f9c9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1414 SHA256 124629836ff4cd12be0852da3e33b3bb679409bf0664e3a06d03e908967f976b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/baf30b476f8b78ba27b190af16b536561304cc5eae931d8170fee8eac588ddce.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1417 SHA256 58195d3c0879c3fcc45de4706e30f4ca6ec3675886ddf0d936a19a8a7caf2820
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/90a703b4a9afac8790bf73213201e716f382a8ee51285f64ea9087c29b55d414.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1423 SHA256 069f650f3b57fdde1895c814e5ba892f8eed81c4e3a4d6ee3ca062751e6ee5df
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4102a4585888e9d818f58b08310e809727b66afe385b22584d11ad2f8c816c3a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1428 SHA256 2b088d7345c70b49222fdeb4f9d2596a406668abf9e9751182e194832665ebca
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5f3a2cda3cd23a4ad1935e72ea2f2cdd0f5a15d5a3af1c1bb751b6682e9d5209.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1431 SHA256 aa31d9f15cb8a19556f143217185f67caa92de8a7a514d69711f771de0061034
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1d6c2911124ec0db01cb346016253b37fca666ea2e0b1c9032b9629ac47a5457.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1433 SHA256 9f0d589306ee358b5187b629134edd376c8c6009d4d91067737a50798fea2b6a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/39eca73ea59444b9443c2ebcbdbfeb20b1ef6b4b8179319c5b80e088bf6aa941.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1436 SHA256 16305bead7ff04b4c43d6311edc7e45cc8b6510360c2f384768237e9c20d29a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0cf6f11a374b7bc93c20ec60bbf033b4f13ffa2f9f84e8b3f4c4751a6a5e5ef5.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1439 SHA256 dc88a44b906dde047c6225dc4a0443362b51c5f3d884f692f3725b4b88532ec6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2a1c1db32c68790705e14f3d91a9b57823fb74627cd69328e9baffffebf76597.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1441 SHA256 3b823da751db5e71be3102e43bb1a7cdb9a6ca29c4f133e38e1419ea40b597f5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/903c16debe64106ac32e2aea359f9917a084d46b8fc553736ed34acb6bbd24d8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1445 SHA256 4473245b76e437fc162eaaea544338b40b135e7ea4eb67e420c3251c72b8278b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5709bbbadb9e27229d6de0104e365175eb6c7210dfa2af4a12e68db104f2d496.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1464 SHA256 1bdf4dc1a215bec7b11614e4daa8576bbd1455abea62721bf2f54f33deca1171
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/466d00bbdf548a8723835b6b5184e673dfd16de1623d541dc52e9bec65c39010.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1470 SHA256 b373ef2bdbd0ed3934d81c2874f4412b490a42ef82f5e8c18596dd390feb7257
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3e3eeac817fc3fd0a5c4864ddeadc2231386cdf5ffc530974e61ee0804523713.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1473 SHA256 5b885b681c5e5b505e7cb8194c71f3eec344a52f8a7c77f8b735a148790e8010
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5613eb9c9601212b4ae7ce950e38fd7914b4911ad43d7f13ac787693bd9fa68e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1478 SHA256 15caf9a90211955082493de8f74a7921695f9bda9229ddba530e7ed503dc81c8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a14d2546b319cdc282bcf2a1930cc2f8d059252aaecd1a176d3d1619918d6923.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1480 SHA256 c76ed5de6ca9401ab911921fff25b51cdac8aee3f7e527a1a9f498e5354d6591
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cf4be7495d0bc6ebcb99848080ae387e46bf18e9201f2358b213f4b82b1210b5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1483 SHA256 dc747e2bb28f6ba13b6cf5dac6f8741a46d9ac92c9df7706043650bce1b46848
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/85dcc2c602f0fa39b080ce512a2cf7580c0291c71e70348344bf6410f2713abb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1486 SHA256 30af88fee02edab90626bfa8d196301927001f9bce6600f6f677e049d41de153
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/03f8dad8fdae6323f3fe1e23312f839d0d7077963895de769a695659e4323776.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1488 SHA256 fd89df6540e85197414155689eb1ca7888cf4c5660495cccd3ce4d60de34dd62
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/464674778916ec509b55989d992b188aa3cd47ea5dbc816c1c65932684b0607b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1491 SHA256 a4c48ad7bccca8d8484338c70f92c7642c72b15104cd4b6c6b3848613399e45a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/58fac6d44e022bd27629ba855e46a1d33a6cbebc6d6010f9a0da56f741ac88fc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1492 SHA256 2258f486cff05cacbbb2e5c936480136b1c3c3d560f54bf830c4f7d0e3da5109
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/92ec775f33e70d6f3310de3960fb32cda17b1a17b141c94939fd7b20780ac442.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1495 SHA256 429a4da1d2ced53ef335dc8993d3b6840837b64738750bd8fa63827dc9fb0087
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0a06fbdf074a6e8c57a09c577d0dd5a7a47f6ebf6435e4858e5760b34bac9adb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1497 SHA256 1979f72616f5a251512dee3ba3f1135b9236901acc2dd384bdc4fb86351cb3a9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ff2ff9118ef04322939dc978d36ba098cd75af8998a278a0c7a6ec75a623b8aa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1504 SHA256 c7b105c798f0de7a4266296232368e24a64d69f1dd91e299558c3d62c545faf9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/66fa26e6ec6a78a6f758380a070e1ee833033817053151d8683961036d579aff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1508 SHA256 5960576fc462856bb2835ee3f1017ed8430c63c29c60b4283e6de3dd81dc1483
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/061e07ce717bdbe4d1df50b2c0de5a411fea959345af019aff71ab5810f54772.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1510 SHA256 bbc80a06b5069cf64977b1b0248e3ad5b2ac9d485ec4979f2361c465d3b8403a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f821c1d08ded555ad1499aa8162402406380045a5dbc13fa4dcef71478e52893.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1513 SHA256 6c349cbcde338239544d20592583ca8ba653d42709205dead9f244f39c20ffe7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/265956f2178be3979a4360ae23afc4a6909c1ae780c656ac2ef079d86c46929a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1519 SHA256 97158211ae09af7c7f12c62c986e562bd8f5be04f38789a6fd176a253d83e749
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2b3cd6a9858287e3e36faea786b683c2f91dea517533d6ee90710aef838ed451.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1524 SHA256 7e624a47baca18aef7c1769bc01e68b7b7d557716323d0e69953cc9272b282af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/41ec6b68a291d9f7f6e8e44a927b938e85df36c6eb77ce4fad620277d95516d4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1527 SHA256 0a9d674cf5a39d092a54d960d43613d64cb7a34ea7a27f64b4a20b123907bba6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/71365beeb2117a88b6dbe1ac6934e58ea7acace24ff587d723a622e4ca4f7436.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1529 SHA256 f6f31a7b1f6dc2f4ad3e6a0a937d1e74b58c30aa3d2969b3a105b8a5efbd4fb0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/893f9606e7f970348eef96686ad422835a1ddaa9601ee454f0ab212786436f8a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1532 SHA256 407a3f7f9c587419355d4fbe313aa991ae8c481f19ff2b922092f89c35964a4f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2555297afbab24bb53c74b480c54574b500ffcff83f16dbcdeedab45907206c2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1535 SHA256 56f789a1127f7065adead0f305b1a06bdcb3891bda3ea87c24be8003cfc12fae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c41f6f9f13b71c4cfdfd9ecd2b4f612f2bcb075ad739368ded7776bbe90cd95d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1537 SHA256 34906a82666ddcabf2cccc64a8d546475c78fbe78dd458ff47c2b8f172aad002
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/87d145568d3dff50c0165cbfbd356fee20a6bd7ec91148406e3acca864c3bf14.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1541 SHA256 9704a15ff319a7e8afe4822f9c0481cdef5ddcb5b50c8b3eeed791c9b54e3b1c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b66b0c11b035d01771d66f71cde4ff897b1693aa954ccce1aa6a2c3b14d2b55e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 992 SHA256 ca16c38078fca963d964a55cfd30cccd04a1c87b18a22b11fdae7a7e5a3b9128
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/532518e2e7ec169accf3a5bab8dc7058603d3a8e9e1bce301be0b5a9bcb3bd47.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1002 SHA256 3af42f76cb9325d02f9b4c3fc9f1293bc376c7e7ab02b614785a21b310f98e8d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/55322009c27f0e09ddfc74dc2fec84fce1c287b16d896b2af27d8fd62122a8b1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1010 SHA256 c7dcf0f2b7fd5a5ffd6d826203651c717cbd0ed652debf41217da66a77fc8544
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/21bc11377d4271c0f32adf221cbec21ebdf06a9e16f69644572021f52aa3b262.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1014 SHA256 6411e137c252ea1f90b7a8d3b37fef7afa7e681fb67c7648aba8328871e0c721
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2f508c6faf5334f5526e5dfb9260fe258dbcfc41f1387d54630f6280be85fb1d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1016 SHA256 86ae995007db92ceffccff9beacf19e1788a81f043af9873df660271e8a00c78
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/37a54a3b27c872cce51d9a7333179b2f358f4f71f81b7181b02cd0a8dbcdf722.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1019 SHA256 97b2d0647c00d43e05310ef92415920fc026ca2f579269d1b7d83893d37f6eab
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1287f2a091206ba0bc7d84b324ff74674b5db74501bb0aa6ef52186824813543.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1032 SHA256 a31796a411e1ba903ffe87c7a4e7d640c7733e98385f116332bfadfde9fabfa4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ad5f5959c987a6486010e2debddf527315951e4ac222da1fe98ec9a19d20aef9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1038 SHA256 0a1ff3422fcaa62515d075b626b6bd3710ede01eb1270bb91bb95ccbc6c30833
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e47c669a19a2992162ada55276aae93691883c7569007a109d14bf58df212e0a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1041 SHA256 95809824db397dfc8e4269cf1b8dfa0545ba9cd0f4942d604ba50563f2526c59
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d7d1dfd744cbbe1dc916dd6d521fa150ef8ff652840d09fb66df4aa0413fcd59.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1046 SHA256 60998e789092226da9366588624f64a73e3c259d016cc898882945fe7040d7fd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c7dd46bf337c37ed9b22fc787b50a97927a8aae25d331e8c82ae25d9f179f1c2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1048 SHA256 252108dee8b8ac2d525cbad47843ca2ec096e957da88c17ff834d5f7270d0a28
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8b7b6e60483566b4e6f864444001705b5c7ce390e4087cb931533d4d90f055d7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1051 SHA256 a2a060e1c6e709eebc6f4b42c16698ab26a0b256752daba4f776733b16bdd821
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c95a29cdfa0ed81db6b2544b992f11c4a19be2edd1046e8e53b2aaada2feb1c1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1054 SHA256 4d7278a309e58104cc7554e106241619ce9cd3b5bced8e2799c0138c5cb01566
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d6a3de2bb1cae5312878947c431bcbe936fb7d5ab1de868d260cab12b907cc75.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1056 SHA256 a0ee4eb6e908cec4a7b0db03e19a3ac384255f545c92c37892b5338a8436e47d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/037d2c9a8d4ab7c343e6f5924f4cb2ce7a77c77ca6568d210a755b92187c61d6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1059 SHA256 54d76611b84347f708e908802c5b31263aff687436ea3a6ed1d1c5df9e58fb0f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2058477b161c7f8b5fb0569fb65ad317835175eb8ddecebe964be1d515948560.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1060 SHA256 04579afb23a13b51b89e66f7719ffc3fc9a02b7770f8a48670d3cdc285617ef1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d89c5c3d6878385bd5f44ec4257a28b182e02e4dd0bef69fb5e4c40e45f303cf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1063 SHA256 d17c5819e43ceb655ea2317eadd754c1555d5eda4b1d89956b882cdd8629a259
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/adfa4f8e00927e9591287837d4c26ea97b12243368359d55a31eed7972848494.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1065 SHA256 8b82e687acd0651d59bceb4fc0cb4da333cf3faedc33ff420c1ed0c1a9efe588
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6251504d3bc4b9ea570385b4dea29200e09c958521f942096ddfcd47b61ce4e4.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1080 SHA256 b166d904dbb2846caac22e0fb0d3268f6bd4fe782508cc6fe97418bfe01ea9aa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4df3b470bdbe89eb3c8aadd8bff4a0e7f02475cba9270dfa69408fb22de19dca.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1086 SHA256 50959c40db5414dfbd8a825572bc9c41e86523cd3fd393ea8a2d29658a3a697f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/63353f6badc8be38215e1c4002c08234249c9cf0e8ba23e9c495be255d0bc273.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1089 SHA256 fd09810f819b901446ea3916998862a73a200a2c1cf2074cbec02d46aac993f0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0afc49bc94300cd8b271ad8475e87f0b5cd6559a8a0ff247447e3c5c1c1eb142.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1094 SHA256 788a9bafc0bbd45907628e75ed9a950e9a23ffa52172f220c18fd819900988ae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/84658938ec5804c106da57fad02e6231d704424360be866b4463460b1bc86e49.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1096 SHA256 9d8ae8e9b4260d123437c20047ebf704d4c649016902c463d2a124e81c1bd854
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a6747645cddf1562f3e9947e796d959afa087e1052b43203237da31104d93552.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1099 SHA256 ffc06328877ac8d2bbf293e863b0a0ee282d6775c5aacafbd6c8c4e5640319a3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8fe888c74ef19eb6e257c67d3c260ab9c9f33c2e8e2af09823dcd8e7bf536cd8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1102 SHA256 6b146f3e89102507cbefb2806ac30b10995b44128787ba96a0f10511b91c3a67
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8592c279aa4710d50f31d5a5ad6bbc799aa97b66f8a026183650b5790e6acd49.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1104 SHA256 d3375a2cabfcc483dd7c0cb671774acc72d11176e52f66c92ffa66513478ac29
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/de9e81f0382f1e36e1d13d97d100f9b13f7de536a07e3bbbf656fc5d134d7d21.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1107 SHA256 0fcdcb53052dde868b5199067945143f3eeea7bc24d669a434da0944ebd428b9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a81efa47b374e2e11bcf12e08e9a5af410129a792121cd67e3eed018d721332c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1108 SHA256 702db47751f7c1806f3672dfbfb9b0ec697785576a92bfd5f236cd030c59d4ee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/495f3e46aa66680c9569067476c20f34855b6227ad2034416f8bec3f8e07cd2a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1111 SHA256 7d3ac27ed3043de4a93567ec6bf4a3b06c03a94fc04dc17e5b59b794f0b7905b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d7c2eb5453402d5a9e1e4f900af373bddb011fda9705d32c25744245f801cb6f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1113 SHA256 cb87acdeceb38b99eb0984f9293dbc663ace6e420c467b280c1fe699f3a1ccde
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/53533ffc737f2a555a006eb50193ee07fcc464facad6e6268ea13c1df13b6891.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1120 SHA256 02c9b318b63777a058eef09aa74e5fb4c79dfb0f8b3a9f2db36d1b4dffc8c929
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/49507a0ecec137f791bc9373eb0708c50966b16791da779c82d820a6518b017f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1124 SHA256 84da8caf71bd422e06199390d44843d441befe2398f9341243170befdd84d5d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6b2ad3dc0acdc3646884d06daa9084c10381024865c56b3cba4ab2b12f7ee7be.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1126 SHA256 f13d67eaf6bb6a508142f613cb7ee16fc3e22cfdd21cbc5cd35cb317ef794773
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7713d46345a145c8bde2f49c0aca8a572c60906751153d7b6e4c4dd2bb76c4cb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1129 SHA256 201a67dbe2235616c7774c12dd4f6ed0fbb96d69d9b200ee5a15efef3561af03
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/30015967fe1d350103a0b1e5533576229e0cc59ce18b74308aff6749855864af.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1130 SHA256 59a66fc08da0346c9cdd977e07fdd4fc54247316e87f05e9bb6dce19c8ce66af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b7543c13f8fcc60bbe4000a352d6f1a62dd5709bb11b56eadf688e4b09c18b6f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1135 SHA256 7aa4fda6e8c2711e94cb0397f6692d2c85441ca1328bd586b0c9d6eb1abaa4d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a0832d3b3c6a937a9424de6117cf15b5e3df9d67698e92a893b5983881b9c25f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1140 SHA256 9d68650a13472df96b61b6e28d1e06d8c424956f27e495c85535a10ed796d625
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9ff672326ec1f4923ab7b5769464b6bea825087e4f55627aae8ac5b1d6277081.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1143 SHA256 9f131b64ad88b9bf99dd1a94226ba98cf14427698377486bb90067426db4cfa8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/096877422bfcbdc9233dc037e8f6306cf7255ed0305032b01a26f2322d556a65.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1145 SHA256 050b9457248289246dcd92670fe055fa56fccc556bead01048c4158390d2610d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/50cb6cc90aa7835ea54b245d39614234f44a42d6b76c2b28d83946b899fc0204.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1148 SHA256 b2adce900dddcbede7576605d619ab9ad775efb9207bdf15f799263b298f0f0e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bdfce1359bce5ade587d771819d098154ae0e6183e4faf614c7e1055a229d567.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1151 SHA256 0137789b8c74ef872c154c59fd60c56ea62a82d6197edb987d967cce02ac3e18
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fd03ea3b75011d0470c4b284ad1be9e72c1196b2144a599f3b25862f9eb846c4.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1153 SHA256 0ce3e18c7bfe718f7bf1f2fef602e72356b82266db8ee195a4d74f64634e42dc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/37782234dddfe6fffdf3a22071b3bd448fda28c556848e746957e889810d6e54.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1157 SHA256 f9b5e0e9887ca2e5dc1278b1209269d15f68734546b0cc1c51afd20f07e614bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e5d016142b925effb6c83dbda7fce0ba4a3301e11ed8196adc181e14e1deb9f8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1176 SHA256 4db5ab15a0c9112a57bb5578a557756214d7fc8dc4f511de319983dce9f3154f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bf1f1efe7166b03ac6374b82d31841aa7ab5cdc45c5205f3776a31d64334fccf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1182 SHA256 e6566fac8e318889f62564841882a588cc1ffee130d12ba0fae5b2d3e6e5ca42
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/27c5d6642e77454d5698e3317bf57ce684edd70026afec91080f8a4b2b56db28.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1185 SHA256 f3fa6677acd6bd385f70f0e5ed2f507a53b8cbbdcda5579a91d0d3220f0f98ee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cae06e89f5cf24165dce9462693188c4240a7cfe022436a8cb03068bd218f92e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1190 SHA256 eab2a4ac63cbdd735d3dfb2ae612488915fbb0d2324913ca02239b2d3d8a4074
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c1d1eed168217ea5cddd1ec215f6fa1c57957e3113da8028c1de0cba9236d1db.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1192 SHA256 b1f8ad04332b58efe3cc9d2251ad5955be8bd4de6d93d482395fbab00e27516c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f2c8a666ae6c6d12375faecc1e83fbb48bb65e21e96d4fe60c3a4d53b2f814a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1195 SHA256 19b4885dd7e518f8646fd4587ac74a3ea7b8635bf208bd486d1d89a5f6a8a04e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c4880d98f0e8e8c8a74201d193e38864397c8dfbd36056662b67da4cbce3df63.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1198 SHA256 56476d5de56050748460af4b62c871656c33e980be32d75f869139cee3756f98
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1cb4ed2944258aa5c5f6b49c403f7b19039b3ca9e3c2b19138ca0c56e54bb7ee.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1200 SHA256 377f9d486264b3c41c2ac7ae6254c328e0d78681a52749da1d3439bde825b32f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c1a48b2f22fd3d92250e5412676af0e0047f7aa04b2c70e9d4ebb1e9adc03b76.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1203 SHA256 6350248943ce87544ac4100601bde7ac42ee092a4fa9af870fb07fc99711a28d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f871db4a48a085d8fcd7c2f19d9dc5745de3f10d4233dbd2c4c1a045de133081.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1204 SHA256 65d6efe6a1ff76b7c29e17b3c6351d3011ef9ede771cf2ec3c33d7644dcb9b97
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2213ce77a47c674a31d864b7a7bff66f0fa823ce7a87965e442f8e4d8b1cc48f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1207 SHA256 2ab67d19767282a10ae0a6487958d81c1bf3befb8c5fd7e1a7a11ed65f113006
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/abf5c58cc957e7e2f391177f6984133a2ef345b873e2a84eb200d7ba9d3cab57.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1209 SHA256 6c30528dc8ec223965200591f7c71aee014b1c5335dfed0fe7371d5f3cf071ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2660c749f94900468de0ca2bb527d3611a1c88de0de054a26e012057dd8ec269.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1216 SHA256 2efb53bb832addee6a6576e0a02babf3454ea62f81c6ca820d837d463d2883ce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e2487a6e708a9a7515fa9dcad790e9af8eceabca719d0a9d29d1440f7c68694e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1220 SHA256 b75d4090356d2c20edcd8e9cbad7965fbe709b91db917d79d01f8e32045967d3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0a5fa9b51b7d87c6348c3199a76f307098a9d36fe89ff8536ca83f9e84d7591a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1222 SHA256 f799522f509f90c859b484711aa6ded3a23f5d242fa27ad4dd61dd4922867bf8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/03ae52f7ba81be22e80119650a2279fd7a9f8d032d800c0a99e3832989b433aa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1225 SHA256 e5ac4dc7e41609c689a57b2a421a7f1d7249a5b5c86b138fefae8a2d25e0bc4e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/672d202bcb83d74cb9d40548b7b9d8ecbf2ea89d624e60328d3e8cea703799da.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1226 SHA256 fa46ae97a9a3c815d3e852bfccfc101f2cffad413b7461d6adfc5bfc334d6ba4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bbe269b7fc0a6d82ae6b4f8f8220fb640e8f50cd64c8b506e12d31227ce5e685.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1231 SHA256 0a32211499a47020e00da7ba3035056719b59048519a8a994887e8e9f5cac82a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b476383ce10a0a004b6ba2fa60383419efaa2e2bdf36b2ae4ca0ab5bfd2a42e6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1236 SHA256 ed3e202059a8fdf70f6f060a325090fd2d58419a17dfc95a514c64bc926e5128
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b8582a2964db67bf6ca637017c14dc10712f360d4d721895f888ed1d88cd57ef.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1239 SHA256 51f223c87d7032f3e6e99cceee4bbea22dd13ba0a80b5ae9a965fd0ab923fe84
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/56adc514551a3df2ad0bab3cab0f3b48c77f3c8bf57ef5994e0bba8e54dd2209.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1241 SHA256 94ddeb87c2d81195e848e8f900cc95a15a2a92f1783ea864c10ef08c948678d2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ba58ca9d1dddebaf7aaeb6c0021e10b7e4ff92af8e786c6995f5771cb97f075f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1244 SHA256 d13ec0ab6d54aeb5e1b678277ea6042c2452fdacdbdbecac2208f27947eab93c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/870c787d2e6df9e84f76c146ea944e48f271726aaee167afde90d167d8e6da3e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1247 SHA256 46150d5064beae0b594b86aa9cc63814d155bee5d3532fa7be24bc6ee2fe15d0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ad7dd9e565333d2d4cc2491ab4320394db646ead8a7835f2722de9f52545d817.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1249 SHA256 a8e7a7bc7b1ad8262be56e0c5f959da29f41dda06adb1d9074931ae819d61d77
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6f59ae53409f05bff517fd852dfcb22f020797682cf33a02aaacae395f760cd4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1253 SHA256 41228ff833baf742ddbe5572a20a64de8da38e2dd34809204933385ba8c91c1b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7769d2c0fdcfde31baf235283f2cd4a25ffc96b711ca89839b35a495776bfd30.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1272 SHA256 c61fab22a2c35287113ddcf7446a81ac7311cd737b418f2fafe2115b1c30a1ec
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2c2085457e4c32e8d68799c230acb288be7e88aa69582c697b1e0c45f0621b9c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1278 SHA256 7b6610192c672e5fcbe7d186504a71c32d43b2383b5b62153aade6550f3bd66a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a481d4363cf92958bb4181ee1944b8fb91c31ad0dc3733e7e1d88aadab3340cf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1281 SHA256 08cb664863233c5d996f1fe90f13324b397297a5b461601dd861b9e1e19c0edd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/adf90defe15788ca05bbfa962fe6c2e00d4bb590a261d754b8da8677a5380bc6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1286 SHA256 31922cbad2e491dbaf74edf70e869adea721dc63a579b0befc010eef835450aa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7883da8cd5e878a850fc8b19b406a1a3db349ee1ae843d1322323cc9447c53bd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1288 SHA256 a9caf4d6cb80802b7bcbff97c21e4c936e5c8cc5780140bfd986edce1d3699d5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f3a2c4a34b4f0646b25c8af93ff525dafddc52fdf16c7d9cad748680f53251da.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1291 SHA256 15c085cc5cc14406d93fa68b515229a66ff1d47881cc0e6585d374368824c121
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ec96d44da7e6872ea2d1b366c2a563dc1f5d51259b0a9dd4819b5644e1727df1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1294 SHA256 7a7b06b3dda476784e55620aad658cde199b5265d6b6961184aa3d7655defc3a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d6e0c6f72105449707b65c3a93a784eeda7e65963501c873a7cffe850af2deff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1296 SHA256 9803a56456d99b8247d8a58bf1cab160db81b61ea4d2cab5ca128120c982f1fe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c77907db333e75dda15c3b2ab0c8af90149d34b9522be1fd3e6d4558adeee103.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1299 SHA256 2580e07d922d5ee90e36ec0d6cb12dfa4f501ce77701021ad6501266d4533dd7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2f3c8c9d0285f02ac78d3ac0841f989ce54289e81b43cd2279f24b7049f90068.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1300 SHA256 043c8cd4fb48a0bbc9efaec76d1a5d1be4d021206321e2342d1492e3af14440a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/265dbc25a621a8631e2023d7cf4735dac9727ebc397598e6bf68ea63eba3dcd7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1303 SHA256 de1c46f42d9f0d4ca77e58de76010d90a49ec3365fefdc66ab56115970f97b61
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a1198c5a98db3ba0e57378936c8e5be2026df2e8e3e84dc352235324ca3713e1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1305 SHA256 fad96079e1a290db98ea718fe54dc0a41f5a6768700de9923d6e1cb3027d09ae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6cd6c20d91930c8a3541c1d5f64a163dea68afb50d966cc7016c7dfb4bd5534f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1312 SHA256 7b1460d6bda1c01a579a20697d497650b40caaf7fb6482a0e23eda76b8049a65
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2963a0ec5a80790e72eaefbafa91c316d298b1222df02436654c9f100c4dddaa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1316 SHA256 a409a1889e0e2e5daf41f26f58e5dc3bbda42c83b653fbf113df586c62155a05
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1583c1588131fb42ebb8d40bf03c48eb5c8d9a09d90dd4377b90a02ae1b63f3e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1318 SHA256 7573f05b3453420cc990b6eb3a2c279043448940b8a2ca1ff031a4e653bfa9ed
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/47335ec54dee2927d7d82c54ce24325d6528c969fb73eb39a79e91006db97ac3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1321 SHA256 c25b35b37863a14a38caa7ad8e082ca81a5f03ccd2db1e786a8f2afb78a98de7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b09b1e3cae5b7b4b4ba1382b764615c1f02554f2972999259b4c8f4c92a51db3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1327 SHA256 fae3b965626d713cda8024f0582161a7d00cf69e53bf2038b56145652b7cf037
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/421e4bc3117a1917e15b5f1647b1c3e5c4be96302b392a4bc753cdf5df44df18.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1332 SHA256 6f5cf00e105e9492a0e78016db4a0903793d181691d1a035d6ac521eae4904a9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4a727e69c56623e433d31df745ac9c5d44ac71a2ae68a6e579c86be26bc0bf79.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1335 SHA256 08979eb47c3907c2b2da50c30808111079ebacd0eff5414995dc7e93825a3e91
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0aca1aac1453ef2230d023a1a358b8a15d21bf852353e17d5c3c851a5bcc1ce1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1337 SHA256 3ca83fbfd6e2c329610d8d3a8b97f6c7e29742bb8885b583e95ad3196a82628b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ae137580a21adc43b7c63a3d0a124ab38027986b69de58a9a7b688bcace7307a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1340 SHA256 fae5cdeb5a2042db8f0ec1801f5887cd047bb5cd86454a46d3b8f64ab7dadad5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a8f8f9a7c8863fd6c308576b73cd1315784c41b8a3f6304fb961257263733edb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1343 SHA256 a45e66fe263455bdc4337dc553b6d08d22b2025183f9a514c1da834f18eca44e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7c814e8e93c14cfbf6a464c44ff7c62f4f0f70b29910dd64e7e6d82ba02a4e38.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1345 SHA256 b58bbc99c7faba89fe8eae2539d9ee4659257097fe82d1a7bd7996885ea09684
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b0a502c8537ec57cc29823fd975d5a62e07713ec46d3b595b4fda59acf87b1e5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1349 SHA256 b0e94704e069f8dd6b2e4fd825b3615c5b99720b68b697905bb8bc5d3927c25b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2670c919b70f14153ccfc376ab406898b1af7645c86635059c86f796a994121b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1360 SHA256 b4d5779e0733e2887ef0f33ac5b552a65c0db1c4841ea44219ccfcc110b7b9d5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/52510c178d502bcc11f74959bc133cb758d6ea9f0c8fb7eb9537e216cce06306.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1364 SHA256 310038863d9d7e0cabf932a90191f1e23d8707bf00a5777186d9c794b6c913b5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/674e3c874bb6a8f1d4772153e610f7667fc92dd7c8d8903866dee3e563a7429c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1366 SHA256 dd33f094c58a8fc5d3d194f6d5efb1f92865344eaed6eab25a313d5c9012051c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9f801552ae2b7249263c558ef57fc0c93d7676eec277c1b60dfc5b8f626566fc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1369 SHA256 1f60df9e6fece9fb629eb6f06d9c3a5b34196b57d666aa4c41df791e9a4eb5a4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3e9790891a4c17ab93bf848941085c689e4dcf1862eb4158591ce053053f45ad.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1375 SHA256 2d3f6d154b9ebc3d12adccd0cf7f593d3db5ef08860655c0b68c8fde6f4426bb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3165b9fa5c8d0a2b95f68bd40f5993009d6cb957fa325e7f79d008878d14fe77.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1380 SHA256 f279d9fa49a292d4811bd3e43449384805a127be256cabad826ed59a083e29ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8192d855970b5b99b55bb83fe0f8c94604993460e39dbc769b65a77320402cf9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1383 SHA256 c97906f752a78a85492365ab2f73bfb6afd577814bf9e2310bae1c1269fb4af8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8d07acc85038e294e7f0fa9ec6f995de8bc0b21451fa3d0c7b1897d058626329.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1385 SHA256 6d5f05158fc3f9467a4d4d8a80421794b4a3cf9c4a3f07151169335fb8df338a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f6011c7da0ee346a03476090429b7dbcecd6086efdd4ced13e70dcd83e767456.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1388 SHA256 211713bf43123094911369e5799970185745092a3f417cf338510f542b78c89b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9fe7542547901920339f6bf0b4f1d7159291dc5991d2260aff8029962db5a45b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1391 SHA256 e45379a8d414c6de4c6249fe85d0c2f65ffbd31c605987002ecf427470a7780d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ebde90f57c04560a34e085f8394f958348fa99d4654a740eb659f055abf9b766.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1393 SHA256 8c32f3a5e16f68c06744fd6f0d8d14189fa1a47880be58df4cffd5ce0ed26405
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bc7a0bc8bffdca1a75529587f54460766d6acdb6ce409f9679a3c7d30ea1a3e7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1397 SHA256 2b1dbb8d46e90ad7590a4e8ef53bc73568ae4b505b5f217335e43f297b055d65
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/02873bf09b1bfbff0a61f13708135ff5714751ca038fb45e1a10bdaa1dc24e72.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1406 SHA256 1fdd3081b5c868363f600464940eb7b9f7b69511bf2a8bb8230cf09e62f8978d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a0c8b7552bf9763b55fbc2f3411bc14227317aa598fb7d208d05d648e9541d48.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1409 SHA256 f6ac4630ba58575f2afabedb27a1bd40de86e909be218a40b1a523ac8607ba1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/edef4c83762bf0c8d19a9ef714d50bb902c15918e9a8fe6d4a9fdb1798569984.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1410 SHA256 5aee5bb6bc4149d2d2ce7cfbb7e9522bb6e5f8bb1f4b2e472e52799034d3a9a3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/405bd5d523505ae8ec42e895774f35513769b7f1f86da5ed4089dce028499a78.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1413 SHA256 25fe0e0b1e282f5a986c6714d3a8abc6b76bbafb1779d434df7a0c7aa74b17e5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ed0fcaa639a2e40551d595c2b14551bc42962a2364d04bd5f44c151a393873ce.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1415 SHA256 5a96186b9d0fbfd83671d393b216f31fa0c03f318491a4741f72dcb0a804be2c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1eb45ffedae50384a954309bfd56621874c0377e9873dac1476459f387530fcb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1426 SHA256 7f4aa5787c2f1f17790505696a4ab009338e96534edee8428a478603d4bf4fb9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2a409331ecf49e5981c154325fffe785227e4ea830468bf9b5b8b89b0614edbf.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1429 SHA256 772a7fba40ed65edf94f3a7c7939ebf8ecb55715ed76bb6926adeb51637f3b2a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/250930a31b369a04d6c19a05458f9fa7a58d3b3d7d6378621188973a12eff6c0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1437 SHA256 b310ba077332523a5ccc9ecea0740d43591ffd5880d103a74378f35d405c349e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7160d068690abfa793dec41827f0ea64f2d3480bf4813a2cc2c267f6e49bd628.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1456 SHA256 b9b1cf9facad40cf33bebeb6c7de4c3e1a4567a1ecd7cb1d82e9459e70b69ee2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8d7f499c0968686cebe6b17efb6ac28d4b180def29c9d52635670adb8a5d886a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1460 SHA256 b59532be0fba7d9b2c385d093295a461c22bec4de57ac1d34ca23587242a7f65
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cb341a859b7ed0dc6f158c9e0efbe7d4d86983fe2405bf721734b0862bec6b3a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1462 SHA256 ba2e1815f0ecb3f4b7a735fd990accbe6f47e18e77f7cb5c0ee5fc09e4be7b24
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5b568094a9173fd81eb151a4580438702155a9fc28ed6c531a0c83039e466ea5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1465 SHA256 d0081b7e0a2294a62f7dcde9c3fd228b95cf2f566c307830e2c1a7816cc46340
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a44458d3972d6aea2b905c2364294711afde965f3a4e706dc0f9f768eb566d76.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1471 SHA256 9fec93b39cc2c9f87b0132f40e815d6394ce0c6457ba7088ae525faa22e666d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6da72319ebe773c7d13f468287c8535089cc5e7cd0ac4bdbb1b0b9d5a84d6291.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1476 SHA256 737ff8f3ae03d7fc0273178f4df1a9b8fc90f99bc85fe9724dd8a8f581ee697e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8bec5319bc9c7f77ad415d25612f40ffef95a3061e927afe8d163f00bae7edb6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1479 SHA256 0e96b4c68b8b8dcaa128d5231d29331e3c18e7cb4d5b77baaa33dd8f994cf8f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a204d45c7e059c806ba70caed82de9af487638a71edbe6c732e2cd1873a87c71.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1481 SHA256 0796bcce8e619b26d57874d9d9b7c9e141005b1327bb0f40460b18915247e909
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/af9963ec29ec2e880c20a7fa5ad0eb6f995f705e43a29b56919ec29e56459bc7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1484 SHA256 f3b5a8ac89657902fb712a28fb5cb5dea0f538dc1c0f5eff9f8d50f76ef19d63
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7e2d5559b5f5f154626540e02086b0f2bf16e7fca013b6f11e42de46a04fb6f4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1487 SHA256 fec61d57353959edac69c10937886e7ac4e6c19ec0a69c4316f6a5b12a229b7c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/46916aee2ff9c9a0e5bf89cf2b12db02f6910d88cb143ec8d8ff213c8e141293.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1489 SHA256 1c34f3ffb19d08f65e96ef687c71dc978dd5baa1af59765b3608237eea7e2655
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a32ff1e1810d0e93b0f8f7cfbf12d96f221168fd677ba4afd4699dfeca61cd15.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1493 SHA256 046ca78e8e65ce4bcdd1db06197ae1d57f0444bf54e507cfaa26a6c38dfa3f99
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c36911adbcf6788a819890f9ac203743e2f37a0c99ea56434f5f37703426491b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1502 SHA256 69032e410503b45317f4b6b13e279ed11a5c2b80b10f312f8a6eff70e305325a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1209185549677f3ab4155bd5de0e3e4bf393ead915482e855bfbfbf1083b4bea.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1505 SHA256 e1461f70a08d420f7748282517f1eddb3e931cc3a3732a3365abdee275e3ce5f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4d08afe548972f675c96a38a1e9b872c4a8666c098e91cb0541014ced4aef083.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1506 SHA256 6e5ec4b76663b6c27254e5a0f03b702c893913b6d41bb2a45eedf6f11142a7c1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/22830146fbfe5e2eb443371efabc0b54c5921cb9b2869be8e3e50527930b8acd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1509 SHA256 7bf2187c38f3f6c6fa212a4b96528ed02eacde47789a43238e954f6ab0462d73
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6ea56057ce807180735332a603a692b3f565f113e4f2da158c262155838a8171.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1511 SHA256 1518a6cef22fdb87e2e478561fd019db3adc61dedfed25ce3510a0cf2a85f3a9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3dd20175c54544fb536009cc80dbd6ce15affaa7314b89fabbf7d0454dc135e1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1522 SHA256 ee9e7ea12b3ed7884df98f32fc294a8a7fe08a5675d1e89ec29292dd42776fee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e7d6ee6f285b37aee819ebaf5e606a874519da988018835b34c028b8ad0c172a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1525 SHA256 77066bac3ec447a606e22e671e6c38dc00c1450c7b76c27fcee0e9d9b5eaf024
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7da641b636f12589bcd8c55e0df8599d3800e2a830d4f712e0a4ff3c0dd602ac.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1533 SHA256 243c9924101c76ddd7162b2fc01f9a8154a6d5e52d59111c78a2291cbd2cdaf3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eb9f35238674dff257639429c86333d3a6cce7654bbd379f444230e7e2635c5a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 984 SHA256 2bb27217a6474273178257b5517d0fce2c21ba6ff86d6005ed474a2a36571720
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3d75effb69fccf389c9db6301970e542eec0abdc6cbf6d536838c4991f168f1d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 990 SHA256 e676f3fcaed0658dfb0326412c9261cffaca10660dec24da31935f73c8b6d96c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ba0d9168d084560a5563cb78f7e18536e3a736897010dab468f8a9d5a8dec08d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 993 SHA256 22a3bd91e7e7e6f58d827f3e82dbdd55d75231f19ff3041d38d294c0e9c60917
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e120c46ab4b394c3f3088ad31c4ac39b0284d0793842335ac42ee87dcaed0766.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 998 SHA256 e2dee9f95859046e08b34ab3e58f9710ac9ff4d51fafc9e80110a3f1ef22ae9a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0703cba6bfad43f2758662db431ee7d19b224fbd5dad0073764af5d27f481aa4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1000 SHA256 5dcd68bf1961bbfb8c3f00fc98ec732fe93ec5c3e1f3738366aef024fcd317cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/67fc7739fe6e0f24dedf4cf01199c7cab6c0dc8e96c19f208d0b4331e21ba588.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1003 SHA256 4da66bfd12cbd03c3eb2de2672a936e11ead2324f809b46e40d27924ccff2453
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5f7f9d2ea337d034af67f17f26cb122a90abbc8b0ff45af4a6114c6fae3c69c9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1006 SHA256 20c7da0ce3abaaf6951a4c1d24594b4c72f279be578afb09a90b87525e988aca
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fa5712e5542224dcb2344d276331f3a8a6d1f0840e39639005a093b91e0fc407.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1008 SHA256 c1f8c07b5b573108d3834efd71fb3c43342f1b24764a626bf7272b4ff62cc51e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7d4ed1a342bc082e4b4a472e12b53ff774c5e2cb8306b8a2e2c8602babac5b18.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1011 SHA256 df8f4215788195fdddd347f662e95602b221fef042c619e41ee3d7547975c0d3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/12c0de315fbbd93ee329d4a457670a05a9acc3200b17ad415c73d2c466ffd536.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1012 SHA256 d8b3bace87420a89c974848c727a2b3a2a311259556dac4da4967aa0d3bb2e58
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c9321ee475f80837554c55b60bdd3e17bfab492a0134c3c2bcf9c01c375b6d9c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1015 SHA256 fa8b6a60a88f092dbbecb8da064104a3c2b9100a5ca8de554e6d4a05df68c58a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7f60a10907cd24480b623926cb2d26f5f3c5a5c9d20abdbceae8d0418cdaf0d1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1017 SHA256 723c551efcbc581c775b9cca009259bcfad6907ff6b843c3ebfd18860c7c0903
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bcf009ee8696d7d8260503d1bb109f86251dfa7e0b388706ea9d6f8260b57876.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1024 SHA256 3cd42a6e55446ef639adf6d934521571d761111da7f810013db57efdeee445cf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/93e853edea9200039b9805be2ee647b7180d4c28c837359b6d8db33c0e645618.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1028 SHA256 15dde3a26f1e69dd1fef8fbda340285f164e78578dcaef7671138f2a3cb39055
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5611ebf5aaa01021fa5adc19ef4e329d4fafea9aab80e07d7f3a8ead0da1cbf6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1030 SHA256 74f5e03ae9289b03a3277ce8a86173a97b45c1be205af502ea92c15666fce9a6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6c07235b49f64a1fc7c58c627d9c68e01b9540638eba22d97ca9a8021fe676c2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1033 SHA256 ff1b0cd1cef4819ceeba21fd46e95ed10cf9383fbba96e2101de196aff5238da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d38ac4bea0e60c52cbc4ad704b4924aa545f55c2ed832860df29896fe0d97018.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1039 SHA256 052445bb345411260e8d898d30bb7f7f805979da531302dc1d48583a81ec3f93
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/08eb56f2b175c6e3c6f3d2ccf2adc61a31ab13c9920125b6c2fba4341ae4be0a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1044 SHA256 6af637cbbb1bc03188488514bba8da82326772037d165eaaa779b9a337c6298c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/27d274e360148b72563621de8e7cb46d872bfa96514036bc62d9c80c6d8d6416.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1047 SHA256 d3bbdca5b49da4c4d3782603801427a19b56d7557914014288d6512dd801281d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5e8b98690a735807c1fea7d58ba68f0d7c675409f0a400fab63fe1cfe8b5aee7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1049 SHA256 8241c5df9010966bc63d8d7d406ff5cb349b820389804b47f435c2a044117c48
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4301ad47436784963ad111ebf43ddbf35dfd537b57c362eb2c344bf5ed65963d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1052 SHA256 f1fca9d9544d6a8d50b8eb4b764cac7668306256679792182e65bd24ed52a137
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/50491df20ffcc8e9a7457236c137aa6587b7c39e6d5b437d10ab73aed3685b27.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1055 SHA256 ba152f5ac790366f6f57001d947c88f09f6bc947b575503bf697bb7710bfd019
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/87333d510d6a20614c9f2e7adce44f3dab76d68a0d1455e4ffb1f0316035f7c5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1057 SHA256 0607e7d0441ed23009421a33942aeadfe3360955881f42b90b36618290df59f2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/45280e4ae2f006ab173e28a2768741150e52699c466c5a55269770184d5dcb2a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1061 SHA256 3829a72f7698cc15ea2a833986208c122b383276443341319deb9c4053593866
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/96fde2c739a5bac5f947833682e234829f1d1527ceb99c0f37e45b1e04d05ce8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1072 SHA256 8bbc80d90a57b114d8e10b2a5b4263bfb30a84c524009612b92709879d5b93a9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6709ee27de97b5a518c99c87d715305201be24cd55d9ae9c31cbcfb2a59a4ca9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1076 SHA256 d43dd0f9b21deb208f949a5e1e9eb43d4c2f3458b6e2f1f4b15c96e6b166d884
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5c8ff3980e979cb46e43f3b96afa4f935afe74267712cc4f191bd133a54e06e7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1078 SHA256 079aff0df98f7de7f735c8e3f3c11e58549602077c67d6f04083349ee82e5ba6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/07494a5e9af80fedef20a027a2637bc1f889eab77dfb227a148e223ddc2a8488.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1081 SHA256 d3dfe9f9eb98781e0626757d219ddb864507a0593db6ee95908d449a805959cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8f41c7eb4fa5795358866816e2c712a1318994997c5740580d80a9ee59e1db4b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1087 SHA256 eed1c9c96d232e74161ae89a8e59135c81a879d2edc7bbd223c7345bee7b3adf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e1e84f413965dbfaece9be579577f720ce1d56e297ff3acec7dade139509099a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1092 SHA256 bb4dd61b0f80bd35396b556bae220227609c08c8b67f6ddcef99333cbbef8126
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dde94355e3c63291e4f8fb991dba9f6faef0f0e537f14091b62ca2b01532d897.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1095 SHA256 947c00fa0c1f75194eb1cf3dea2e246257725141b16f1985dc318f1eb0a81924
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d3c1fd1b8c317701e867bb6db8f2e7daeac2b19e7e4309fa5110276924810cfe.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1097 SHA256 0c294cb1f49838617f0fdc02a1aea388d5e66e8831e247ac8a108fd526c4b948
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f0c8d6de478a77021f77731d883805dad674988a49363554ccbc0f95c8eea724.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1100 SHA256 3d9a4f006ef38fb9f1b7aacf490be2f37b91b1d3bea23f964a3377ffbd079c35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/da014891b31eb6c6df52c8469ef391f47bb925fbf62c6c8d8bb5d156d15ecf9d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1103 SHA256 b8450afd3715b54d7f9066d419cd6a866b70f70414ff326ed7b4c54f298ebf9c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c8f14cef3938a95c523ed824971a51e7fe1d0c68b7887500dc2a62e6d89e5f09.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1105 SHA256 10c3b2641a943222d94973a44d71286f85b82608097f8b1f6c293b8a078a70f8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9b0da660ef88e4c2aafee42e0b4047407981a868eadb1381da441ba177499251.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1109 SHA256 b1d52945ce73e76d7e57840fdef23ed39b616814ef9fde958710da3774a7bb53
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/21319208dd36bea0244af69a247539a8e195a7d2e5156cef6d062036142ae4d2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1118 SHA256 1e4a5123f218b047f5f300c7e3ace60200460b62f1df1556d565f72b81e86ad3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bad29f2bdacde02a1e270929045d4437ccc12320785363f12bbe37234a47421a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1121 SHA256 895d3e01c92ec438b61b278eece5cb140aae021c94e825a0a470b34c624d0b89
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e35e7ed3418e12b659ed4cc4d7ebf1007df25c66cbdf0a04a83e0ef673cf9c7e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1122 SHA256 e07084140a5d0e9f84cac27299ae79266cbb3ca1550af0e63e8909fb0afed1fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a5ed522113d107c1b28e0d782a7199ed5d85cfecbf5a85f98eabfd6075bb4ecc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1125 SHA256 ee5262d36ac0991b12b4538509f427eb9ac84a4ecc87ed5a34cdda2ecf2300f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eb32cec9b8bf88645272b693bf540627861863e758964b15d5f18201fffa1792.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1127 SHA256 9eb768e783768083bad56347c6d08e3c3a886be13945eec7242a150bfee03372
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ca1815e60fcc82d2b7f3c1378b76158eb2573c99ace53eb151c2765fc35c867b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1138 SHA256 fecdc5bc01b0aa7d45bd67747fa88332ac8550f44d82f87597a648ff776a320f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7d4ac4f70531f5bdc1a1531614debf91be7be8ef8e948d0a79815862fe55e7f7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1141 SHA256 3ab3bb2c8cdcaba361466779f2eeb264553e0f5c0f57f0d54ff2bc8272789ac0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a5988ed62d5b572c363691c15faa55991feffe819f72b63f6532ab0ccf6bbc5f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1149 SHA256 173b39d9d5bcb8512e75c6edf5cfb7267390a7f665f1658767cdb56a8741e191
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/06672f431f792bdec66f6ac3c5715aa010fce6496b6fca6ea16ee0215ab7f050.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1168 SHA256 0122b16a72b990c7cdca35bc6ce807b679e1d5f1a89801cfabad82b499915ac1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/974c6b74c0a368cacf1c1224d47a0f9f16c36f4150d8efd01706729f44c32123.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1172 SHA256 1f31f2e18991f00b70f9b24b9ec922c57835cecf48982b6c8d8cc25082f87262
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dbf29668f58adcd2766afe1273dca01c4e0e2105cc2fca2b9b0a827e1319f398.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1174 SHA256 9509ed2c04bb362310dc155914ee53b56ea0684a143b734ac10a751d772b6be4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/65dca3b7fbe7d279ef58772a50967390c3e2b70020aeb5ed2c92e87d4a22e01c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1177 SHA256 6f5881a68fc1f237c55fa8d567696f9737bbc1d0a84bc72a9bf6294599f7d19a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0fec18d225f7364b588fb729d49329f87f649957d315e12999a2e98d35164a1c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1183 SHA256 48c186c091f35c88618c19df44187adfa07ad4c323881b606b510c2ebe687b9d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0d6164916003c191543f21fe856ecf0fe7c703ff1c6fd13bd3b5b0da3d9a098c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1188 SHA256 fb222d5b209fa2f704897b41d1c6977a248f98d8c81d64b8e4fd494f92856d99
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ded5072ef4a4ebc19bdf16de435c9c8fdaa21d5ac1e484e72942188b84f031e2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1191 SHA256 d757d0da49aac8fe90d6ef6f1cb9d51fa8ce692633900973376683473fa4812b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f28bfd8c189a9714aa2d5b2d8035f3b9d771d7f26b71f81e38f2b32c363b41d1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1193 SHA256 9c573c7c601ba8048e8bf594dcebe6a7fa1d78cd73345637a1766bd32d54e245
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bac13a82b86d7ca035a5c8c06598117838c48c6cfb9ad650ea640cebfe3b75c7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1196 SHA256 de8d04522d6603ab99ac39400d917ba4ba27f96e1ae0fcd288c250e46661101b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0ba065c4d32b14f7c9edf745844ee22d0beac3ebd1fad81ea8f41feaefbc766f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1199 SHA256 9c0a34e6d52d7d3ca55082d8937bb73d65832c88d574c2baf22db625732e6f14
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/abd92f629ead1a9880e7df48783ac5d761f4a0cf9a19294315561e774f90319b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1201 SHA256 9d6ab5f52f3d50b68d6fa89f999e6fc9d39c2e955eebe361c340c7612d06b6a2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/79339ab6877571c07b83586915514c712ae82fe6f2848ebd7966ac3cbe2d22f4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1205 SHA256 5ee10cb4c10eacabc286c971d8cbee3f40ccb506d8536631ad227e6c5d6636af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1bb2c7fba5748d536ea9cac040075f4641f873ddceb46a89f3b4152a73fcb10e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1214 SHA256 afb9e4db132edcfea885482496de7918dd36d6b9eee972c08ca2a81e5be303fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4ab1211ba4f730ebc22187d4b2c8cc37136752a14a74bb41e40a5c32ee1b5008.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1217 SHA256 027289137fd34cbed444961d623e25654e93ab4c61a6333a804971a2a6948d35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/21d3c066ac986179b54a366e683355d9e45ceed5c8bec53e6622e3bebb9bb906.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1218 SHA256 db1a5faea2b494c5619904977196266f3400ce8392d2dd1bf0f06de720a3735d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bd92b7f8ee03c0f2e17da5a4859be05765c0e8be9b5ce8ee393e28e6209d05dc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1221 SHA256 3eda2a0a948b4ea4f6a4da0249bc2a3fdc6cdc007a12ea4f90b68bc95281d135
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6757233ccd631a8b471c0dabbfafacbf30907aabeafa6b4b95a6b1cd5eb158d1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1223 SHA256 dcd43b2a751865feea8fe14a3bf649e58716dc98e205d4b950a717ba8e23b6dc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3efba199227ba4061a84e06c99cff510d4e132c6a103bfb39ba77c55b00c270a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1234 SHA256 aa41165868a9f12b4e6ce075ef4aaed0a8d439b00bdf05ee0bcedc3ae83e5f05
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d7c8fb7e1a4701cfb43c154d9d187a66f473bd09faedd694dad940af93690e1d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1237 SHA256 cdaad4694fa7cd871dd3ae350c05d466f896276516e2cc08e060685b2dcc614d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0062334e91ad82795873847007c35fe412511cf210bf38330cfc5ab6ef1c66c6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1245 SHA256 b9f4cecaced3b255a93e5f35fbd08a3debca661c5b69035de0a2c3e2c8f99b36
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4923426455b81fc2876e0e17faab3ee3dfdfd7291e0030c60042ac3eaa3df4cf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1264 SHA256 13ee43327478f316cb30bf31856b5494677d81726f3741d9fc7c841b9dcfd018
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d8b4071967394e3417c7bd9bbc0ba6ae5d84dc71a422f982b57570112478e645.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1268 SHA256 ed5c74a4c3dd5e4dda0b73818b7f6e5679a6c6ffc41d124dcae3b03ee8886f0e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/856679788ceaf6dca81dd0fbec98698424e383bab9fdfaa177dee9f397f30bbe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1270 SHA256 4ff2d2344d2db305d4e4cd45def57caecd1925fcba32d9bcc126c9a6252bf701
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1ebb934d1437e1361c993b31abd4af122294d1136e11141b31bc80e15aeafae4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1273 SHA256 5efd6920db43962bcae30852e3a3a24ec807d682c9a49e6997e12d889605ec26
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0972a4ea0968831274929c4ae19190256d26057f911d0ab6ebf76b63fdccee38.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1279 SHA256 9df2fd87d840b763dafadca4ae8f07614cb79516d199f8798bd8bad8d3f9e938
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5f315237187d3d5e581965833af71e251d55985d02ca24bc17e452f463cdeca7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1284 SHA256 8004b3d90e19f4f145755e82329b708d05f5e3b17b0dad720003971df74ac15a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/260ed8ce861b556d00b23c2742c9fb0487f0095416827d5b2a07eae7786dde3c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1287 SHA256 7c4435bb16d5f436db8855f0c07f36dc852c5f9958f7ec94aba780c228d5388e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7577eb92535601f68e97b7a901ae3dd0ce1e931c12a73a0d2e6ce97ad6c12258.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1289 SHA256 b19c335e724bcbde57df4ec13cb40c2b171f0a0ce5e90414b322b399f5ad9e35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c09dbbef33b6e0a962a7431251e5a26591fc603f4c3a83fdae6585b6a62377fa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1292 SHA256 4c747c5e133a2c0c73c0634136ad1fd05dfd685d2be9e4796e2cb6d804feb81e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/72139b13f9a939ce21805a77203a3b0b82168a83b78b5f7c5c8fb84513170005.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1295 SHA256 ca4fca67c6273a0de583313a427af3bd31490635af7a83e6f352a02cf1f28d03
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/be3eb1d4ff11b8ab2fe6357b657cec12f84112874584ca1e192d00f64fafa71e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1297 SHA256 d587245627c2e8740f3bd33eafb3499449789a40b069e32e48b28aad6ef62ab6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a0bb279c510a809f2210cc4d42205c681c34e615c5f17913697f368b899bb9b3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1301 SHA256 a6cb0ffc626483864fdb3492a1962607467111931596638ea067222ea3bd3df7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9643578e4be66231138076ad1f1a17c9a518dfdf3940b429740e9b269d50b9dd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1310 SHA256 977467322143e241f6161c59d39caa31325a15b108f88ba1a5b3e476e7ef35fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4cf4256c0243b62e6a6c4fb6a59132259c185daf92f8ef3c5602d4380e32f41e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1313 SHA256 05b1857d734a92ac31af0116dddc6a3387ac6ea1ba5cb983a2fedbdf74f9018e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/70022ac24b71a12dc84b7e369ccd95e0d3805058c7bf4d50ef325cdcfb2cfd9d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1314 SHA256 004f64e85b4e2eadd74c30e09223012b5d1fed23e5f08ef152b3aa9ae5c2b6a8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bf7eeb03d449cae89b9dcdbe7d8cebe12cc0736d033d38734755cb22ca5d2e77.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1317 SHA256 9c7bff2b37a04a72a7151f1e2d3724884b0a615d0828499399820c741068f698
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e4e7d53fed20e5603f23f241fb8e956d936ff3878701f6f408c03cb0eed01cda.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1319 SHA256 39c2e9f2b5d77678a160c60ae083acaeef1448c155887ff919a999e2d2b05aa3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c5a7f7271a5fc9c636c3cf61093c92cc56b7e2c91c8fa1d715172424f90c356a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1330 SHA256 9d65711c42025a7c64880c90b80d7bfb2ffb1979dd84ad5f8a910f8e23d7b582
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c8807703da10178cd813ad0a5482060a8cdaef1715570e4ea6676fd18d339898.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1333 SHA256 11e190d4a137a9bbd707b71be426841fbecd4cfb1c2c73c9e62b95577ca4cf05
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9083e150c2bafa11853a64993df0f5d31a24027bb1566fe625f298e0ccbfaf91.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1341 SHA256 9ebc8bcb00b97f7a1247e5ae13754dad0616e5aeb145f54aa81fa2819905663d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/81f7a204303bfe37edec7566b581cc36acfba07de034ee2bed3307b29fcc4afd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1358 SHA256 7805f82efcdbf45b18666ad0e1e66bac1310b74814a95f7d2ccca1c041bfd2f6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a53cdebfe27364c74bd04dcfc4b69de6e9cf0f3a0c199e67786768aee746cce9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1361 SHA256 c6ae75c59a2a35275eaf00527a563fc56afaba72f8ce3bff943f5d5e26ee4c30
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/41a8bf03f05201edcf277312ca4184ba0086ef157edf62e957ade08694eea69c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1362 SHA256 7cd564858bfeafa67e71c8e527864b09c3b6d061f4ef1a04f6ed2e1aa1747d29
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/12b010337647d2909e0cead129eaa1939a7ddb2527540d892ca1b4224c996c38.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1365 SHA256 b5d2867a65df08b50ec9ff4b21135bfd55f34ea76bb1cd4526207d1197ab2cf3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a4de857bc3897e8f2bf3a0a61e8daeb32a4332812f35d03d4ef63c9a9ff88cef.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1367 SHA256 62b374ba73bcff8b8a57db51e242cb7e27e2e645362886b388f4a3afcccf6040
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9a08240a680b3e59fe847216da68b1e90486ca97ff3bbe6816f0a7b9a6cff382.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1378 SHA256 10a68a5557740a2ea0b9e1494258c0ee6e95133bab7fdd987a05b4ec8975effa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4279831a8633e8abf7e236498cbd4ab6d8d4a859981e624058ecc7819b5b4d9b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1381 SHA256 8370c1d7c2232ee2783c0f97c9172e47abf8dbac2bd89f1e9a4e2b73d79de9d3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/28a9e51ed771d606a9e7e7b5e13c7e34415ac1a8e5feca883e7c61ce4dc60bf1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1389 SHA256 2f49cd4f5c50d4aeba7a930aa2a833b30aa3c041b99809063c2b0e3bdcb4919e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5e434b857e0962c632682952fc71a21aa6c4a4a930c56e36816eafc50dca7e22.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1407 SHA256 ff1c3c3e1007a235a4615e881bf084e0161117378357674f4eb14aab2488ffc0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/75014d91ce67dd9143c3c8f182bd7a40a80f82d30b355773379c62020c314ece.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1411 SHA256 aa87a7fd5f7f7b7d3c7e93e94254c2366bf61fdab39c99a556de9350b26fb7b5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e1fb994e9bec9537039b9ce7000349fefa61dd2ffc76e9b24cbf8c32859a75e6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1427 SHA256 98aa19300c491b3970f1f98adee585d403d33d69bac5e5c04dca70138d62e8a9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e6fc6b04c9b8bbf39654b6e139f1ffcececa695c8aa5427fa801ccff77ab8283.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1452 SHA256 4b76ebaed5cd05d988507b322ea570a02ce8b4b836a8c161a73472ed401d248c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ddd709a26fd52b8e6ecf1faf24aeda27707ccb4de578df4785f87add9e2b5c78.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1454 SHA256 793df8e6e6e16e6242dc20974414d224cf5eb1a268c0785f90ca2b2a8b96231c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ed7b45de352bd383c18720505e5d251c6be154d74b026cde47bfb875d6ac8c62.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1457 SHA256 8355191d2159cd29d05d466211025933b718ae12f299f3c81d4b3c671beb40a0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/77a2f2c4b0da1dda8ec3e9a49d35bbaeb1a96c187169d92811ef13a36da49d3e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1458 SHA256 1559f1fb39d2030228c569c69f0a4f2520478b0459f208ee391d75be560bd499
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/83aec0f479bae921baf464ed305855297b1732df9d0964dba0880e18d3504bdc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1461 SHA256 9f2ee5c04515e2653c56f2c7b6b55530ff7eaad7b376abd5e0bc8e6bec1208a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7ed078e866240064b78e22842d4309d97ab891e9666669d48420d7723cb9e0b9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1463 SHA256 fa1ccae7ce4b8471619ad3bfed608ad88773bc6ce63f11b95b2ea9b539943578
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/195dc7fd879cf73bce549cf144994f1d7f8c0d3a6fd07b2bf16547d633494266.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1474 SHA256 2b59fc20e4cd2b10fdd405afb4c96d9d92ca2162aaae1f13ebf685ed5042ebe9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/461fe6097aee3d5b1c4927262f840e9df7451054f5545f3a7d6eb3f6ab41a0d1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1477 SHA256 0a47a2cff78cc91c19957d8a4e3eecd09839a16af680d1e25fa83658e089289c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/07e149a1bdfbe70df8277728c2cef83324368b03914e8f6e21d8b631fb11a44d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1485 SHA256 664c206174486e2bfcb1c02501c39f613a6a3952579a175ef1b7858a3cfa3000
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ad3e83fc57aacec647477d418767bcfecc37ba6aa1d032c1f1a00bfe1c7739e6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1503 SHA256 6f441f29214aec13f62129b350748b6aa6e2ef7273180cae5e44ada599e8c1cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/316ada11a6b9477e6cbb1b86e120d918855fa1fce1791cabbff15df05319172a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1507 SHA256 58de5b9a1def477a6366644c627cee5a3a306b739b88c94cbb7b1154a436b6e8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c306b5247751a69bac49cc9a4e3743d238c3bcf075fe2445533a33a915e1ccff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1523 SHA256 0ecabffc6c0110c9eb2de7a19c26988cff0e55ebb56849c4762e93c42a848f01
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1f50dabd38b0e142164c5de58b7c1e85c08812c12e14abd5a6240ed560aa6ef7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1548 SHA256 2a7932a761426e3ce6b6f8c5d525d5fb5540198725eb6c61622e24e29f83bd34
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/61f49b97866284b1b412f0bf28551f1b918a6c1ecc3bf5e1e1bd4d87ebf3a8a6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 976 SHA256 7d8122802d754cf2eb2115d6c072b529c4e46754e44d816b0ee5b8092e03efd9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8a32ae6578b1fe31a9d2140ea72f24ebdca7dbe6230642e3916528e22450d760.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 980 SHA256 b3975ca2b7d4eaf70ca7ef31ef5acdc5610b4c4af1668f42d3b20190cf3b9bf2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/200d8ee449dcb10ddbc09f2d25ffd2efa204ca6a5d2204a5fcecf4d31dde5b21.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 982 SHA256 d9b22660c9dd56983627e7204938a6082e71ccb6f629f05827b451e11f24c10e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/18e7d5ae317d8ef88e0d2228c433083d74f49478e6c726317b301cd38f69ec56.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 985 SHA256 4fd6dab2e013cb8fccec49e624fe8d52e455d3af1d3048d0e4f3c4da359450c7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8056b7461a072960731a39f18c12048cb5679d5d1cdd7304275425c1c138833d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 991 SHA256 b28532f07bd53b4410bd1008e0161753bf5d42b4badf927c97087d2c65b12f31
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4f9b9444c9dd37e24dc8c514bf7c7f0403e596961b6c77dda8b6848626f786ee.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 996 SHA256 4bdc4ad9b9090e25582b2872efba6720f60f3866028d3f1fcb92afd3887e1da9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b51f0b1db2c1b1f36e0a491b84bc9e8b07e8c7f0590373daeb6edc4f2fff8b2a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 999 SHA256 7b39942c8f8175a56341e7a475f8c7c6cce21728ec895c817034741d701c0333
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/657fc1dcf1bef119b6715414317009371d1dd404b50c5dc16e1bd8ed895344f2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1001 SHA256 f5021fa9354b8c7b49293662b380df6d62e8aff3407087e8fc8b102874688980
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8beaa35f14883da9a0c4917293e2357aec30c09843d320b5447f473a37feccab.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1004 SHA256 fecc85bd37bc7868257fa6d73fa4ca716a750aeb039d44027fafa1c152d2fe56
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/59e8e3a3627f2a003bd799944f22979f3f21035506371a1aa7a3e1a43d911cad.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1007 SHA256 278fa55a254ef1db8bdead48cbd8b7d7f0b67e4b80dfe7361b4111fbd00f3cbc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/591d2b96e573d5e86fc0136cf3e88bea1405aab1bc31a33096b3029694c3c0a7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1009 SHA256 51f74c7b357f62a3d3bc724b35df34782178025053c60abcd2e75b16818c53bb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/28a24646a405dc1780c2c8c4613d2cc9c33c41e89b66a69d84c6fb44307ac2e4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1013 SHA256 c73e1c407750662e77d15f1859c182222e1b5910c87cfe7da6bc1391f62b992c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c53cd9e68ad10a48732fa5245dfd26c7a1bb0fffe57dc9981d8f909f21605713.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1022 SHA256 72f5159edea7005bbc4d2e6f45041c5d9022a7c6263ee2da6f9e75b1f1566894
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3f71de14878f1726ceaa6a5c4a0f0dc5c2445628717484e994d47c91480a538a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1025 SHA256 d2c6a2a07bbb8f2ebba558f523aa9035132abae887e3f5aef63235581784eaf4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7c6a9024b640037c6bf31c7327f37d9711cd32631de1e68e07255650ffbbe6a6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1026 SHA256 574f1958ae81ee9f2561ab3b2f1baac1d4b13d6b038c14b4a90297877f898681
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5b2bd950443365e15491870e1d2ddb344279e907cfa529f698056a799e523d74.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1029 SHA256 09be1a04308b2346951a82fd0d7333945480f7c8af0759bad3bb7001bc0cf729
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7c59952ce4f9c8f8b18585bcf2179a26f4e1b1109eeb2b50f063e50fd332b88f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1031 SHA256 ed2456c5c692e4a821411b440812c75b1c540ed1d882cbe0364ddd5b83a424fc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/998b374609351147e352572fe2f23dde72492daf5c2bf3c54e9b3325a8d9eb70.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1042 SHA256 db957d24682e90388c04b656d1338e8a3168b1e5831bb19aee6af54c982ca543
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3547a09d357b1f54fa4579ea30f75641d814570147341fd18789bc577b9f5307.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1045 SHA256 9eb30950d9a6979a1cfea11b215b622b8683e7678db3493674448855f3ef851c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/74fe91a367c5e02fa514e3dc52e118bf0e76a9527ecf6986bdf2936370e73197.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1053 SHA256 cd865d5a8f7aa56f80ce625056155059f297da544b39523d610dcc368b7577c6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9632b7da6851f584b8fda91da49a302b6488879f296ea89dcda07b2d640e202a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1070 SHA256 51f8c4d0711043d27fbf33ab94f4ba49f41a95f91b097d8b229c51617944f72d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/545a48684d502226fc397a6ec24ae66b3b6c281960b7d8aea1e10ee101e9bd8a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1073 SHA256 2ed24796c2ee8e79c87de38632ce91a03f82f8bd5c330ce995e02b9c9a5b1310
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/19a04fa745229f8609ee9571857d0a7908a011d1611eee0b388db26abef54f18.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1074 SHA256 c4325c94c8485c8bd815fba8ddc8172e1481f66c84b75cfc1eeb084572c0b3e7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ccfe10a988e9c709e722dbe2f20e9c8fd326ce412e8373dbf34f75426e3e14c8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1077 SHA256 ed69ee581940e19495026774db9936565411da1dcfc4a617f3bd8defc8b7c38a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4abe296c8d9eb6af9804b6ffc34a3580b43d995beec93d584969fd48a016416d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1079 SHA256 ea457aeb20297c2ea6ccfb4c1e7e7aac9f90a6362ca37d66f6461a25f83ca424
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ea1b902713049afcc69ae0d07b5763cacbbbf2a298cedb5053618b9a6d0135ef.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1090 SHA256 8a5c572aa76250f01e3797689f86a080fdfa9a4b052533136d1fa092be47e8c3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a462bfd7a2ee006fa348eb8e7d5459cc892a2326d52a782a253605d8ac2014e6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1093 SHA256 76655a4d60c44826933d0645222ca4bba6b07cd4f5171abde4c84bb27be43343
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8757f991bbc464a94b719c5501971e3a5d84a1a098b66f297f7499e8b4709cdb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1101 SHA256 11d91f214f426a37460aa64f7269da0d7621d69fd816ff463e8a3365b0212016
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a7c75c90fdfe534b763c3ddcf1f2bb9cbdb6bf1457f25b4ce4df91bb53bb4df8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1119 SHA256 208702fab21a438a5f1cefbd8e91f6fea9a20ab028ceeebea1665f381b146c31
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/42bc0d17607c1c28f037a73ba163a898b36fed8024c6e356f6fa4f28838fa8d2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1123 SHA256 18f5829be2a540ea13d1d3198cd1d38230f57e7c51358a6f8ca47aea7ea0ca7d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/08102bb3e19f90d4779f691de4d001f57a6b3f9818eabc8fc214a8f240fcedbc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1139 SHA256 c8a28007d05fbe26bc4daa7c43280f35de57c0a359b0a7e84a09649d414d2b69
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3abb5d812b9b54b4c9356bc7cf36028e66492aa3cbba656542549f44543af585.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1164 SHA256 fa40299a286af39f896bf60a0442dd63b5bd0d509002f3cb201978884825c06d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4de3c387196e69c28d9d86a374ca444c2c0994d33c161f50482f1b6b82179441.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1166 SHA256 7c0ecc9cfa72fc7199d47a46792b3ed615db8ce1058df6628852b4fa66a81545
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/468559e3212b0a94d6848abaa95b1fd9b487906c0d54488d6f834b033595d90a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1169 SHA256 39b99161a2a195ff0e02fbb73c02f5f248f4b767fb06f80b14f6feb9bc8c00d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5150ba5529db486a5ca96016343cc51c7cb1d1d1452b7106f75820940a773af2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1170 SHA256 a281639cf44961d3c90d2b6b697bc5d4be3ba21788adad476509cbdafb2e17fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fbefd0a47ba58c344432887ed2c00402d18ab40f129b406aa8a68a6db9fd00cb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1173 SHA256 e31570414d85d1f09a23855f54cf254a97198f71398982d7e87e68a014cd2e64
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c37706723e351bff00713eda7501f1b9a5a45d8b5918e4d35efe5f81c3c85b1f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1175 SHA256 0dce7a946197f6a980799c1a708c07ac3e6c875bbbe65773617f42ad3e99a794
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6b570f2914bf7cd2df770a21f5017a89183cd74e28560bdf7c992777e5525b91.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1186 SHA256 1fc27ac2de8c751e70257306cb512500563b4a9ae2706e8f10343b24b64a24bc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/73be8799a65f9acb08801357ccc8a993835b211507e537410e29c415c0b0e05b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1189 SHA256 61cfc316c83d14c4325f473dc4cb84564598d4ad390d28c66f35e5d721ec3859
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dc14b4febd7afcb4f4de4c749eac4d8440807116062bbb0594ca6ef85c84315f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1197 SHA256 874bd6f06942ba66bf91b9f5f5f1f7016c411621cb92ce2407e05aedf6ad4f1d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4ee796e0008e630db150e8d754ea5dc71ee4d1ace0d6172bb3836a0411619512.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1215 SHA256 6b6adc1bbd44df9a322f7c904ac9cc702fd5167132ef4366f3386df20c65b0ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/436e2a00c038ae1762a3e4d64f0bacdb8544e00951538c806209dea24b29c8cd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1219 SHA256 e5702671f92be949916f7da8d6d9439b43058a9c68b496ca4ff3d82f115cd0bc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9c5d25c23f10f44f7841886224522fe22b3eb067dae0a573f0d74ed83a7fe0a2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1235 SHA256 d44ffd20a579a9d4c3ae45732b1d393d684402ad1bdfb4f243e19105eb786756
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8cd9d3bca9cebabf0530e729a17ac943436c8c7d0be379709be711cfb24f106b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1260 SHA256 2fabbb95926b184b36a1994ce159fb71ff9bcbd603de3f7f547fe9994ba10faf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/263da3560c99793110de1dc5eddfbe0e2f1e75174395b4773e9ac11c7912a95c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1262 SHA256 b7786bf9d9afe54b2284425d0b381ffe69c8d76ab0c1dd51f1061f45112a08a3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c17a4e98e4498b96ce25f8895146ab56500c0288b2136e147020e73b01761f5a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1265 SHA256 e3666005f0b9ac65ae0846ab8b88151ca811d27e8f7e51fe0ed2a56166b81316
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3bae746e5a71963d0275f9c97b058e10103c85bf908bd94e3abf18ed665efb7f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1266 SHA256 066d940cafd48e97b037beaae7e922011b22291fe4aee70568449ff20897264f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0f384194db5b12490716f4bae3ae6cfa1b9d622a7de1a023c558afaa580618f9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1269 SHA256 013b421a9d30c6e0b57d95910ffc8d022ffe13fb6ab747d6e51595dd62bdef4a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/41fc919693a4bdd85a804dbc8385365dfc1484c7062d09337c7bc12c70db1f1c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1271 SHA256 970be3b80e4bf9ea65aca3322051856e3251202c03868178f941f69530f78820
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/749491adb8ce4b1d057256ddce86e5c60308b875101bfb6e986ad43c16bedc3e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1282 SHA256 2b4d12387421cbbf91f743a8271f8d3d47d2e8b33f86d15d59093569dde75808
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0c3002e27c3e97fa5aac4002259a0f851cdcd9db173137e8ed41e3143a7d7487.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1285 SHA256 932ac364f17d18fbd13475bc91e8b7c1dbd6e537ded5c0e09e1b2aaf13b001f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/57afdea488a88cf10e84182f4fa7a34aa48a399a88aadf2b17954ab1ee6f27ca.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1293 SHA256 9d62b6080f46f92f989256e9c8fb0b3105a02c5365011f0f94245ec32438d8fd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/490a3b158726b1fec7b0fbc39ac1dc357d3cb5fb43d2c99882adb696b7d63129.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1311 SHA256 1d695a50dbcfd052096846bf1af5e1297b1f1043452da16fa343e77b7a04f7eb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/aa303caa3e8b61823a927323a12ea60b90b6f37b36d20770d8132e36ef8704ef.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1315 SHA256 07a4fb5de86c9d80fc0b93b4183b29fb4a7659590ac7ac9e0e4e113f15af8d9e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e1b7b4654c88867e4c3195c5bf7ea397f8c2601ab1064e98102ab2e91ddcc6f8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1331 SHA256 d32dd6918760a786416124798aa004a26442aa46a37f6d6456dbebaaa93aa9d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2f74759522c766937af84a82d235888938e0b5c8e187216b0e0160fc9baa80e4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1356 SHA256 c44e4e48f7d658e24605f2033788b122c4a7aa06d9cef3abf8eea83ba5747b3e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a268e74d9c39bfd5909989d61e3cb9a3a65f0e753319c1e849f9e58c82a77259.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1359 SHA256 3b38f9fb79fbfa2897b5ee4fb90081a056357e2dd2b78ea128deb43b7151b56d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b816b69e9b9cb81320d7a8876e1ac9570944eca01ff1056ba26c211120852a6f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1363 SHA256 ce17d443131088fdb0b125ff859b5a796672b2eab6509085e3ab1673fb336daf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8d068cfcf4bb9eed5f963a08dc602fc2f3251b55ab96c144b9569bfe478dd33e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1379 SHA256 61f2e8490e4c266964d761d21eca7be0a634a6648dbc583d3703bb99ac001258
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bcf9c6ea8a81532daaa1edf3cfec4ab5ea585a550cca6ea9a2c42846f22d4004.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1404 SHA256 9255b76be7192ccc645663331be88524f97c8ea683d0788211fd24f764c76fae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b4d35163a397a5d33e1ac92d6a9ce9027c05de8d8076023b5842e7c6bcb837d7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1405 SHA256 7f775991ad086c3f9e901953845356dc08364172f28ba66487e0815691c8e9fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c95242f317394d42e129a8dc92ff351ea80f776a233ae8088f9770b4a3f64ed8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1455 SHA256 6a373b2f2aec49b2e861a1d317bec283c08dc7d0fdd3b5383fb1eb4059a2c90a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/07fe2aef4bb4a8049ebb7900c827eebe490a9f4c077e40f5a38b07216047cb82.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1459 SHA256 fbd0806b97bb2a62f5ac43f743b650a2157c487665ea5b8a7ea489417b2ad478
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d64fbf6953a307a767ad2003f42c93b3634bb59d53e07d7627c89170aeadf21e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1475 SHA256 7a876e84db10699491b2ea31e01cfe715cdee67bbe231c574fb9bc31463339db
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e0ec1b7036f28b7b8458f60ac6b72d4ba8ec30d77c5051a06e84746691002910.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1500 SHA256 25873ed94d8cf8d21aeea3cab484ed0922564429dba1a2aea7a4488fbd09f70f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/19f845a30db3f84187850fb26655e998ab9cead759a8c7c7fba92fc08892fc01.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1501 SHA256 c1c22063ba0ba55969f8867129c2e2e4e0646e2cb7557546d9b8f30a9893ef41
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a9b0ddf56debc58e654336c30ce8fa15100ebf85fe5c6a751e6f6630e8e54ca3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 974 SHA256 3275f98001accdd0f9dadc39cc46b93761da923da5eb86c64c9866cf35844983
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/01f6f1ee89c88615951ae41b4dff5e65221d3fa9654873153fc93c720325b927.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 977 SHA256 35fe71efe34005b62bf158cdb1914b81cd606ac2b4958d48844161889e40f250
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/28150392c1f97ece6a03de6e553cc7b1a0f6728bbbfe71d2a1b38a9d86acf5c4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 978 SHA256 f780a22f33209ca7d49be1b8fcb9c9f5934bf85f48ee5cb143f68f85b18efde6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/33e02136b9006b04fc367efc0446737cc38a3cd43c23444e51b5b6430c95f7c3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 981 SHA256 f3ebef17e89f4a60e9c5330d32a86dc6a4f031a8066c0a5707f4da186253bb49
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d0b366512e15c81250e7bde49b374372bfe88515440a571fb87f5224de6cbf8e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 983 SHA256 1d0ba7fa36d5e5624a633b9aab11317208dbe29e5b97404100d9c91829fac9b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a6d0915329bce615a2d683ab19308bd9f8b0c2c9cd8b89cb64555dec607fc6a0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 994 SHA256 a2698ce3d4b27b31b0ee185de464f16df122ed4e561d3d437e668a910cf35cb0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a37348163f3e8c925e333ec156e9f0f375a0c48ebd7370ddb00d5b303d36f0fb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 997 SHA256 ea7f3329384c3ca0f90806b71744970f9b5f24db7c5bd6b734b526d2982242bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8b766454cc64bdecab5fc5405d75fd9ff06be4e1b0d119ceacbfeab5a879d02b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1005 SHA256 11963c0d5b6a891094c2008b25fd214d948b148a22c1d1b236823927a7daed70
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/773b96c8b9fa399be32c54b058318e6ec668aeebafc4afd9f213295b468547ba.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1023 SHA256 b67acf80b0c8bfa605aed43f6ee148719db1d70edc2ff38931b2e4539cebdcba
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/37d63dacea2226a8e575692fa86128f57a02daed434dde982fe41e9e3e46769e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1027 SHA256 05f4941226db9ace9221c6d91a09c85f880a9d4468832ad6e106a09a3ac52ea4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f67a73459d0400f8ad9e2e641d55af0711fba734fb81d27b7f694b3f54da272e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1043 SHA256 bb2c12be7876eaa6a626882f259b2a6832224e33b1486a2c0f36bfe2671438a1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/756d9701a161fdb8debc0f1ba4c82e4d3069bbdd24f1c772487f5c6b748d38bc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1068 SHA256 21cd9dde9e24fca955d36986c6d46658bad07991b6166bc8f0976a29700232a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ac3a88a59ea48239082d4e494a9bea974520e6d4e51146c9e01739dafbdd52d0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1071 SHA256 3f39b2add3388aece46fca8ca4e8ff3c1ad5507c0c4c272077824b62f87da555
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/75dba5455c00e33eabf5482792f4c815c314c927106f31851dd808df2f595474.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1075 SHA256 cd41d969f8f6749d303ba195b9135abbb22992e8cc766456d8eedc2e0ba18c28
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/22bdf0a04e98d8160078b23d631d06f51c71ae285671cb72496129f937f49a42.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1091 SHA256 134313c78a1e7f65f68bf4580f21ac6c6b6d6b3b8adde9b1f55a80904fe18034
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bde67a5925e26525b7829c43c92f0fc502f22fe275da480eb7e01a204500d63c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1116 SHA256 c70e21d8af8e9abaf26c09d25466fad86d2a8e84792957e623822cea77558e69
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e5a088316d0414fe5513f0b14d6d4e3ddfb6865d7f6fe3343c06fcd9ebea57f8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1117 SHA256 11561d0bde4981fbdbbce07482dbd9cf1f91ef95157adf7ebfc3743ea6d710ab
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5aace8c8c54f3abc276b1ca180c4a2c218446b56b62f8b60e688aed0f34d41e7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1167 SHA256 22cae703426fe59c36139f36c7992782fe3fc2a99947b18469882188a767aaf0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7b75e113be4d50e5f1b55855ddd38fe99a1678d9eb5da285000c625656bef54a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1171 SHA256 503a14d6c2f0d2854c3366af1bb711ea13aefad42b38dc21b34b8b4eea43d5a8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ad453d72c43a588ab6df8945c1db0b1e02a77b38ccab6c9bb2a826eeee7d517d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1187 SHA256 f3de1a43f8ac59ce51011da8a6998c6fc22a14869fde85902fc670eab848889d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/12c8b150b139b86ad2420087e0bcb6f35d5d61f719176fae59596b56b5b878d8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1212 SHA256 d895f586bca8f671c74c763b71e8336fc6986f75a9c4efd362d9d3722706a41e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cc3ea0c92a57ed56e5c4fe39e995d46d59211ea3afc89cc8ed1b59f8dd6a6a91.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1213 SHA256 d96b902ab3612c31514944be704fed09d6fb5948fa9b19917cc8a8d9520c11ef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8cebfaaea88bc343e4b84e798232fe4e812f81cccda927985a89fb7b1df3b71b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1263 SHA256 c13f3bf021c2c28269d39b1557cdf4b2ae002d2c6cce698c4eae0123619dadb1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a1e83d3f5edce05270cdca5fb44e320faeba34d6e91fd42d69c1cc6fa378479a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1267 SHA256 6bf956b6a409d264eb6e4feaecbe7761537854ebb72bdfbd1cf1dc89561132dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d077a041093732ad8ca7bc2cffc538f477d1574a1f803f2482929ac21754e125.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1283 SHA256 5569abfacfc3cb85dcd4b5642704ed52128ff28e19d144bba0f51b552f52016f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/915fd3393f96ab1fa61065cde640fe5de484d4d0d9242734017a8c147c5a3e68.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1308 SHA256 3901f1212d591e838d75a0752287e44ad524237aae741f892b60af1bdc3d4f34
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a99af5946115bc9fd1b3609ea136502f795272b12121c9cb81de852ac9d7abf6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1309 SHA256 6ffb3f689e0930720db482135202ecf0b2ed3c66af1e21c99dd6ea04b7ac28ee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/601b18650837811c61df05834a3b3ab93da33cf3174dc2ea39427aef49045aa8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1357 SHA256 f048f18692603ae5f2836323b2ab88c224e3594cbcc27680bb9ed46ac0b2cc79
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fc8897a6c6183744a060119bd59c2ba70da8eabcd9f0771bab607bf21ca16ecc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1453 SHA256 92299779c33f0f05654b6d048ed1403ad1771a403f93ab6b6b76af9a2b79edc0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b4f1738e650a46c03dc0fd8fea1ded60eba8a2ab14d51406aa0cbb473f964cf6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 975 SHA256 ca56fe0f4e76d9d90bee29021f1ff33a85a08d0c13e076d388ec4db562b9a03d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9363a521da126bbf757350dac52f11e31b136add74bdbd0b79374234326f1139.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 979 SHA256 c6bbb0afc48835f0308285ad6830dfef0c978d23ccd78f7e5dbaed77e1d3638a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/773c21e6d715cfc6fc8a3bf2d4f385fe2fbfca47cd0463c237739d002ea1bbc5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 995 SHA256 14eddf371a11ad9a128d86384f7e193856f9d95d9a494bdeed6dd32a57067ae6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f9584433875b0ddcf8965c283ba6060bab0ddb4d33989e0f7a4a88e4297e9ffb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1020 SHA256 1ffe429562d73cb31f9f0e738a30d2bfe093447331aada72b44bbb059f9a2faf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/60294ee471387a1a4464abf43e85c8cfe0bc08c480f4cd146c176dd3b5fa1dcc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1021 SHA256 180759c375f4d12bb90ebe3ea36671117c0f1475b30bffb523626ec6ce0781af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/945d8c7973937ae874467e2daf3970dfcd836057154e6cd4e78e1240cadb2408.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1069 SHA256 8c099a5343c640acccbb44f06c527023878472fbaf1eca497d4d7b770c73b8b5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/157eb094360e3aad43bb737a2a8e6f63b28cb359f13d1b199979294bafc70c6b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1165 SHA256 47e3af42bc18f2ab3e7064db2716c30b54e13bfeb2739ee262c93f34cf37fe8a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/06e73d9fc334100ca0f04af921f75a6598db16417e110876417bc18782b46c8a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1261 SHA256 936cdfce594b08512d78e9a3e7da46af1e954e245b490a1bb92bbacd8ac68f93
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ce2b1224268e1ece41f4da18bea3b62163bf0b815eb8f1098feb52648e0e2930.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 973 SHA256 2ec273a9324187f195ae5f989945b0ce00d9b131417147c610a4c5fa3c20a5f2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9232d4103d45ee466b39c4b15e934655b38e11faba45166152142e0508f45471.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9232d4103d45ee466b39c4b15e934655b38e11faba45166152142e0508f45471.hlsl"

#endif
#endif // Stage-specific original program
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardAdd" "Queue"="Transparent+0" "RenderType"="Custom" }
Cull [_CullModeOff0Front1Back2]
ZWrite Off
ZTest LEqual
Blend One One
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset 0, 0
ZClip On
Stencil { Ref 0 ReadMask 255 WriteMask 255
CompFront Always PassFront Keep FailFront Keep ZFailFront Keep
CompBack Always PassBack Keep FailBack Keep ZFailBack Keep
}
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredVS
#pragma fragment RecoveredPS
#pragma multi_compile __ DIRECTIONAL
#pragma multi_compile __ DIRECTIONAL_COOKIE
#pragma multi_compile __ FOG_EXP
#pragma multi_compile __ FOG_EXP2
#pragma multi_compile __ POINT
#pragma multi_compile __ POINT_COOKIE
#pragma multi_compile __ SPOT
#pragma multi_compile __ _USE_CAUSTIC
#pragma multi_compile __ _UVVDIRECTION1UDIRECTION0_ON
#pragma skip_optimizations d3d11
#pragma enable_d3d11_debug_symbols


#if defined(SHADER_STAGE_VERTEX)
#if (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1582 SHA256 3f7b998c46c292e6665150aeb4cd8286295953136a7a43e643c126b742e9a917
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4c3b0753729a3ca8cdb1c8bbf0134a3901d942507de9b942a2f143a545b4fbdf.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1584 SHA256 979c4dcb9a9e8171f620519311c162701cb439d91376b362a83a043ea04e5588
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3b58a1899a9fd9b399dd7fed8e98bc97760e2959ed9ba15c320f63b73e19e5ed.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1586 SHA256 47d6e26f95e5228939648efbbb7d3867b832b0de69423f6edd8bcfe6759a8603
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8f674a22bf0b2d628c103888db0115564dd0b9152ddb16ce96e634e4b5459230.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1588 SHA256 fd5e87599f2f0b88a1b6ac07dd3aa44483897c242ece6e52a2dbc8fefe7090d9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8c29a4e9bd6485bcf0508d041992c1997c9a7e6b4ea5887f9097ebbed8b7e3b9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1562 SHA256 7f998ddf9ce7fa4e68ef5b4030d0fcee31050efa8565c7d979f1b8a9960d61a6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a888a8d67aea539f64f7a567efba17c19389070d531f98c5badf992e243cfb8e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1564 SHA256 8294f5dec26a65d3fd218a2eece77c4476fc80f3bb5f9cae35d928a0b9888a80
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2f4184e55d38bdd7e93bed2e88ed4e6581e553d8a3d5d5d75a6226c7c6bb5b93.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1566 SHA256 9fd9d52e4ef313c2d539d42802a3c0fd802af638ceac3952777aace661a30940
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e2d846e2065a5703e4c7e20157389a1d29d803273aeca5c1c8ae407127f627f9.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1568 SHA256 5a3ae3dadaeddc7c782d73e971eb4aad00666117a335f9da127bec54f4c734c0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0076b501e33384700e1c7cf768183b93036e068e170d80fffcd9d81cf52560f6.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1581 SHA256 4b16cb1fd80bcfaf38982ec63c0a00203f690ff2c2f9018f1c6e1e752be3825f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5e4db74c385215d2c0557cde731f9188083640a199554b31b2b9c15fca01a228.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1583 SHA256 5cbdb820a23b861782d0b4e4d62f55c85fb3829798bc58561d8941e14ea19b8a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/81e0987d9a48cf5de86346c16da41a5dff6a554a955fa04a5a8423c4807a52fc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1585 SHA256 469e44ee53e388f0e2dc90160f00c8969ac65aa3412143ba6a3ccc58036eb398
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/56de16bbb880882f9615e4ce5b8f314a70ae1bf1911b7d15ee7f677c5ab2c354.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1589 SHA256 8db06cb379dc911d23263737e3235540843781316e35d25e9a52c1a78200f627
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5db470f9692c524b1657017b5ac0fb434a72326af43711c6c3d4702592f23bd2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1554 SHA256 771c261d3b6d51b32b25ce1123cb6c2ad71813e7fa37ef7ec2dcea2f1bf8cf2c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5c75dc665a31a1ad3d079eed9dfdae10b84191ba838f3f39fa031951bd7f3725.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1561 SHA256 344b74fb39c0fad671e0103a6b0eefe0915b4840d012b51d1c96cb71fe4bacda
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cbf640f49da4af8927b97140cdbacae38482b81a4f9728f2090538032da859ed.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1563 SHA256 45b3a1d3f85ca21488bab5e9cfe31e062044be0df1e9ea82a7c5dcda97e9ea13
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a8e3ff75128951dd40805ca6b9191f6c2e5de0cdd6883209c1e1963b8f8db275.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1565 SHA256 8bdab3c5582bcae4b6521f3970a80dbe47dacb8ec696d9525186d1ac029c6490
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/948cd690b2fed279873844df5b6ae9c61fad3409b346ca992de834196d894e43.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1569 SHA256 3d167326566eeb7a6bd2ec7bed6898462bcfac89850f0791387dbea144e12d3d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a91fd251382d7c08eb2ebac1374873192e6c0be4af4beb66bb497bf1d2cde8c2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1555 SHA256 201e7ec8f16f673532679156f96a45e3ca4917d723c4a46a3349f8e13fa937bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5d03d97dda07d998f3cd74d5ad0a80f6b17a93e1c1bdb178b00bed279a1ff693.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/cbf640f49da4af8927b97140cdbacae38482b81a4f9728f2090538032da859ed.hlsl"

#endif
#endif // Stage-specific original program
#if defined(SHADER_STAGE_FRAGMENT)
#if (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1658 SHA256 22eef0cf78e80a01dba687ccced8161de54c20f7622f0d4ffa777a77de2cb8ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/78c425ee06338625d58cdc3f82c6fd54487d67140da15b788602eff008200522.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1660 SHA256 88df40682cccf978af8889b450f425247330538a0013f2ccfefa3245b67995d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/caf690330476a1da8ebe9f3760ef80c82413496eda6b006f8c152fbcde6d4c22.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1662 SHA256 4708dfc0b7a2867c2048de72c7793aa229f2093edd54a4d90f170ceceabc9143
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/40f859a998a53f96a30c54a9c2ccaad549878c1324a5949b01bfbe6c1087e2f5.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1664 SHA256 c241d6c9aaff54ea045fac1149d5c9f0d34dcb306422f55e4ac816dc6900cdd4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c5a195470ef776274ffe3cea8a55f6539759fa2c0be26f0ce4a080559b1858bd.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1666 SHA256 ba846ddcd392f748500e665e85f2ebe9599112818fb9e102725d0d48cf6b9d0e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0006c74a0b1a81ce0035e2714c2259897b0c8e42005cf74e4ace1979fa9e2347.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1678 SHA256 5d333ca629baea886c235192a67412e761d3ef4ff4f75e7dff9925419599d2aa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0e9ca8c59dea1eb7f44912c3f4d814374cc764281a290572b2758978e1d7d0aa.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1680 SHA256 46863561b4c56e958bce96cfac6d399c962562de0041cc1c763bb317c2d9a029
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d671e6b4be63bb76d4d0362dbbe39348b5ac12b0f1a288ed49321ae1c25f4f6e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1682 SHA256 99baef07597f40b917fad5edcdbcb9f968ab1c61340e9dfbc435f4ae4d93627c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2c9482cc6ee88688e3c2e49d99758bb0342057a411a2cd071885c5c9f9330768.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1684 SHA256 d19bd9c56f8a5172232387bfe1b2f015d181848b14f64d856ca0dea565ed8a8b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d0bcc275af06f1714c1e21355425e403ba908b27a54d38d303e18fa31be139df.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1686 SHA256 68bb80157a9f0f44f25e38a92c1109c84451feec30d1bbe19f12961389c5c41b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4950aa911da0d05022e6829f3b199163e1cdd0e887bf6a26cf950189141dbeff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1638 SHA256 f65ca0107a4c3d3086302f0952698db93df0ca4f16831113ddac0bdadecba3f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/50bf360c6149436d9a86c94e43161e55845797dc346b4baed796d07a6e10e11f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1640 SHA256 8051ad1643788ceefc4a8850adecc54243c4c1aaacb548aef6ff42ddcc8b2f3e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ced1ab3df03eff57352d8dfa7fc9cfade12ffb5037279276b5226a8fd5b074d4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1642 SHA256 fd141fb7b215c297dceedaa18ccdbca1c3bd0eb7766d20414844b3e315dd778e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f2ef5f95cc46049072f98cb064a01e94db7a9c2539f78584cccd58d46b9bc8a3.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1644 SHA256 6c128679100942127cf426d07c3a626f5c0022911cf2fbb7e83b6fd8095aa9b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/de6bccf4d0c6efe6c696f7d5cccc1f61547fa7ee809ba789e8569917e562b4ec.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1646 SHA256 225ae7ed909b720d5c18dcc3b305372d01dab00b62a80a9292c41376eb8d03da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f32df7a2f5221ebb26621cf34e0fc4f5feda335eadbd9b7bd92f818bfa75d292.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1648 SHA256 ff43387209ca0a9863c6ab62fe6d2955eb52d8cbde1e918797aea1c3cbae154f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9a062c1bc7d1874f474fe3e3ea9494bde445c014ec45b92d402c19af875604a3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1650 SHA256 b51025a0014156c80e2cbce5732444b22964d1daa856fb67ec7d800c2a45c7c2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eb858458a15c366f2b80eb36462853faf410fcf4beb30ceecf43b5bff73f0ba2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1652 SHA256 c8a79e92edb6013687c31fcd5e5c8b90e3d70ffe174e995e43b1b542152f3fa0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/df13ae722d95eeb9421ea29c4d47441ecfd90631531293805307c0deef04de2d.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1654 SHA256 c3f8aac60663f6612a69209c2e0bf112d8237d012e7d71a4ecbab9226af18d8a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fe7c907dc14dcffa37251b8b0f93fa01b2c920696e5addfe0aa8f99b4ef09659.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1656 SHA256 93bc4e4b4a51befc55539cbaf3aaf116fae26ca66167f34044a63cf677ecf622
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/11cd45efffd82ab397831f8b41289f3f19b7e94168c3bec1117bbb58756e199f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1657 SHA256 cb4d24df6008fa7aebb3200c6f3065f1f008818557e9a2b0cb7fe8517119cb60
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/df72a1cc317373c005d299f2f7e090fc6e6ac73230194ed536f259a346c6c164.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1659 SHA256 c808bcc1c6e7bfbb9773657c3c99ee5cd01f852858000ef6437072d48fe4fbd7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/881e504057e8e14b0df45410d9e7b632ac065f68f768aca028274d3ba6dbcd3b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1661 SHA256 2c00ea12952c96ab599ef9396cc4d4ff3ae4187fcf38ebfc5882dfd12b423347
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bf992f030358fb6c08fdf7cdff5ebf3d9e65abc1f807f0fef364d5d9b063d0fa.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1663 SHA256 81625de09cdd6475e148eed105643fb46c813e2bd6f3d355c1ae720f106c2916
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6ebea52a59bf24139bfbecfb64fbcee95f19de523058f2ac22a39134fb0de40c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1665 SHA256 9bc681e74e45988ad30ba7059f5db0db607842f17824cba0bb1dd6bf5f2833fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/248f04fb0bfd79179620a4692aaafac0181f4d4ba7ff7229fe18019ddd87432a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1668 SHA256 5fe825913e184dad0defa1c338f494a9b7c89da0261aaaea20231d3a64b33e4f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/11e6b4b2bae2df9a92cdcffb592de52bbc34c4032ae57c3ff2c60cceb8590a78.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1670 SHA256 ad7c93c26140940e983b5b3025303c412febf7b08c284297c362ef41de337840
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2e0ceffff7f5975444b262aab0847af6540fc4471e35903474121b081c06d0a1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1672 SHA256 7418182efe3b4f2c94a2e454cf5b4bf5456acc7eeebfa59c3cf5050d6bc12e46
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8a9db403d17c73779e268bf01f19e51d797f3a5d084ca7e0af319b248dbfebc8.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1674 SHA256 58d890b2ed8a75dd42dd499ce62277468c4046c65a4ef06289613f7a06f21397
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e2df91134a72b62521ce7b156f4c67b0e6d1d68c83bcfaf4f56870277ccf9579.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1676 SHA256 4f67e4fa1819e977286f3eb62e7472f3403ad19ba33271b5e6b7f9fc583b2062
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/00d58e5f9704c2fa88168c82dc67cca12b18818c63137c9144f22f3730cceb1d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1677 SHA256 94d012d7a78c1a546d8f8dee36b8b13581cf29d56df7433551b0a60b938fd37e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5ac50ae7f7a223e65e64bfa22d18aa11647a9bff5a690b24723f11fa5774ff0c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1679 SHA256 d8a0d930ec0d8b8bf3f18673ee5efdf0d00564b886c84479efefad53c47e16dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3c4ed9c076d5ac4b01299debf031e7b18fb065097fc475db336adf7865db4bfb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1681 SHA256 2074e95bab809581a8598cddbb1e96e5bf4adde0bc65dbdae1c2a41e55237d76
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ffb4313c50a3481e398af183adf5b386386b77181b77e1528406cf033d1f0c3e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1683 SHA256 c8447b7a548ad8c68a3bb37fe2861009df84a1575bdff0419f3f92d4d931a489
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1a2a7a55acfff910b14e81fc69c92529062fb6ae0eb4e3fb22ded4d615733c9d.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1685 SHA256 fe9fc15209592a9ab4b92d7d0c9cd668afafeff5c3ede3b476539185daf6707b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a410893f9655697daecc7fb707f3ad122afbad302edcdf5b836ca6f1ef7d1f26.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1628 SHA256 04551e77b457587918a2932ff7a3ded6285e78032ebb69c4d5803cfc293ce832
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/08669e664d4943053350a93b50bdf57201bb43fe3073a0ad50a6db92fdcd286e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1630 SHA256 d71d1372ef22f56d2d87aaabd95224ab0e8ad8587d3f6242de45f7c370a90e6a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3b1b7828b994754013e7ae0577f2517fb1efd7010ef913d02ae9c4d28c66a8cc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1632 SHA256 7d13b71c2acba15bedcbceb4397136281f5ffec1fdbe241806aa3946c4e713bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/31ea3d8b3deb8862819d5af13652e5d820da097725f988560bfe45751987c0d6.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1634 SHA256 6e91621cdb1dc46a4cdcbbbbd2ae60042ec704cf430608ad3ee48e45e8e8262e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/34ee0a380897c2735b313c7d1c79982f8c8f14a4268642e041f4008f31b8454d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1636 SHA256 45e13fd73c52c71d972b90d1ee8e29af0e432ff1b80b6f95632e5d357466299e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8c740f58851ae571b30f586619beaca31ae598d469b74444b61b62814f914f25.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1637 SHA256 13c077105dd7a8cbccbf76d276e14ffc150db4b2db6737c17db8b97ddc680e35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7ab38cf6ba7c67cca0962999857ec9e354eb647761a2e4ef0ef8e437eae2971d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1639 SHA256 0c7cec612f44f9889b3e88b6016a1b34ec75079ccfab31c3cf90492ee485350f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/67d5b9c5d41e6db410f52aea5acb1530a35a3a155b89df9b3514c071cbc4bbe9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1641 SHA256 5d6c9cf5da476975e079a6dcd18589d765a9fe15b9b34113f6afdde9907f6dde
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a21f66c974780afda7197eedb4d6879fa22009ff1a9f40c400d848daabea77cb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1643 SHA256 1aca5529a0e9153cf2ab73ca2e7d95bffd2cb537adc11a20cbe85257e782843b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/defa650475a314fb1b6e222fa0be23bb62d0234d98a83b4d60b6c8aebda339e5.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1645 SHA256 1d4dea623bc965e81901674d1103177a9a1bffdac064d6e57287e5dee197ce8c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8b6073aa5c6bc47b4214910db90678a9591cf344a46d27093e3c50264c313bf2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1647 SHA256 35abb04fc57c1dc0c5bdf6b80b6e783ba38ea201358f2f67e9d112b057c4c4d2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6bff6b74202ad1989465d70f9fdd035f6ac46ecc93c90e9ea7da8036c12733d6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1649 SHA256 60ef55d9b922f33d748244be4d356ef09b9772ffc84d549cc966fc2727fc3b20
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a9ead98cadb19d8279edcf9efc85dd1b6f28131a0f2a25d74814242c1aa48183.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1651 SHA256 8a8c505260f5cd8154f5b5e623dda00a3e05c3ff7403712e4a3fa6578d9ebf66
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3da961cdfbc6f494682e0512e8436721c34546f3958b1c2358e9949032875dd4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1653 SHA256 48306be828bf77b906d87cc046b233b77e954e5a561cea2a59f07a7d01ca6440
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1830d6ae027345e746fe4f25b2df6615bd2aca9b0321e483b115f743e3533962.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1655 SHA256 3de201cced8c85144ac30f04943e9a130bf5947b1be9d40a3c5a447b1cd40943
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/789003b3d0e2ba6bc09a280557b9fa343f025afdcc4c17b3f1825e77205ebb85.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1667 SHA256 2a97cb7e0198c20de00eb89cad3f5c4e74f3cf30ac5265398ca86284067ddf27
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c70a520001c185d132c7051c076c0dea03270ebfa7add5da646e9198fbdb8ef5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1669 SHA256 733a39550e4920a16f8e172008db2717a3dc00e70e3d353a8eb6857255fad6bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fa328366fb41ef26ec3ffec3113f66ece2a69f90d04563c8a824cc53996bf67d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1671 SHA256 cea6a17bbe3e10333a8933b41793a67b87fc8bae0b7fc7e6e8d0a76a81aa1910
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e491ea280993dc781d1f5a8c055b510d8a1fd90ecde574c1f794bc32100a5825.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1673 SHA256 8432e559f853e9bd0fa4c4ad551cf83f83eb3fa3e789cc59787d0ff8feb4e0c7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dcc76ca3a48373b1e79832353cca2948ebe64a79c5485e1ffd58cf3b7c87fae4.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1675 SHA256 9df9b317c3fb5f0ea2aad8ea56005de98b3e0a40f469fa159c1336face271f68
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8872d87425b413c4179c1024de2e3971b4d7621c576a4b9f9aebc05b3e93abef.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1627 SHA256 145b7dcd015b727dfea5a31d9772847160da6c2d52d2ca085c6834724f873917
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b1fb1de482d50868cf60dedb207e01a61b343303d57e26f9bdc8e3818e6747c4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1629 SHA256 61ad1b50cfa7eb9036f34a2b5868fdcdd0eeb862bfdc0923bcaba3cd66b0f1ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/54ebcfa19eb533f5fd6cd98b1b6c7830dcf51ea769caf09b3fd62789bca40b78.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1631 SHA256 87adf4ff6421e07e548746167319c8d17cf1ebae29243dbbcd9f6a5f3a116628
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dc4d48160520b364330a1be647f6af740488f04180c692da23370e5a54cdf99e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1633 SHA256 67c191bf79b22367dc0ca4638d9970e194bd018ab60fd7f746ad1ac64f5a98cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/95ab6f6a42ff694b21c033fb9b2d9f67b9219bd75588a762180c1eeb510d56c6.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1635 SHA256 7dd59ff621395bbba8688cb3c76df54d399ad43c43c002aeae79c096a6f91a11
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fb6e64a20913e51711f5107fa9d682caafbd1c027daf2032b63dce7e276e4db4.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b1fb1de482d50868cf60dedb207e01a61b343303d57e26f9bdc8e3818e6747c4.hlsl"

#endif
#endif // Stage-specific original program
ENDHLSL
}
Pass {
Name "DEFERRED"
Tags { "IgnoreProjector"="true" "LightMode"="Deferred" "Queue"="Transparent+0" "RenderType"="Custom" }
Cull [_CullModeOff0Front1Back2]
ZWrite On
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGBA
AlphaToMask Off
Offset 0, 0
ZClip On
Stencil { Ref 0 ReadMask 255 WriteMask 255
CompFront Always PassFront Keep FailFront Keep ZFailFront Keep
CompBack Always PassBack Keep FailBack Keep ZFailBack Keep
}
HLSLPROGRAM
#pragma target 5.0
#pragma only_renderers d3d11
#pragma vertex RecoveredVS
#pragma fragment RecoveredPS
#pragma multi_compile_instancing
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ UNITY_HDR_ON
#pragma multi_compile __ _USE_CAUSTIC
#pragma multi_compile __ _UVVDIRECTION1UDIRECTION0_ON
#pragma skip_optimizations d3d11
#pragma enable_d3d11_debug_symbols


#if defined(SHADER_STAGE_VERTEX)
#if (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 1811 SHA256 dae09153e55025de9c230d265f6d7ab48429b4a424dcc98c6568beeca11fc833
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f0e139751c2cfbe220cc51f0fd63a39b0a83243a56a81e57564d4009eb09eb2b.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 1751 SHA256 b6d8053382b74aa4040f75083056421e382e3b7e33ba1a379ad3fb54ad21d3f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/770324f5524678e2fd76c625b907e66cc5c209d7b2ad45287ad68232ba66ec44.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1803 SHA256 c73c6d012f69e4bbef74f5ccbd439240ebe60c6e3151520c60881db8ca4baa79
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1386367dcc2cc2949239410ceb4a081d4b2275b48c61c5af4d3d1cdc106a3575.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 1812 SHA256 9e0f8e99337d63fabc628e4ef827a05b38f090b7389c213fea40599a5b12de9d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e045abeb3b4b303e4f5b68cb00d92e3a456f9b9293303ccf093a37fb842fbdf7.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 10 original keyword mappings.
// Original program 1721 SHA256 63b72d4317d0620a2583016b985e196232598480a736fb8ba5c48eb8190cd7f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/514769fc7eb7278e663fff20cba8d18a2a687c1c728308c845c2a6a905932c93.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1743 SHA256 5b7157b588022c6897fd25754d31611f08474e29202b5ed882aa77b82d770cb6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6136c383cc86519b6311989c88c7cdd5fc4064c37d24fe107bb6bd379652321f.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 5 original keyword mappings.
// Original program 1752 SHA256 ab4f2a68c3d8ed03dee86edcb0552c8725fc86271eee17073af1f9de1ab80ac2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/15b3b4ac059b48009051062be534bb44225f3aa179dea8d8282a5d33d5069052.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1799 SHA256 2b399093258e39adf89f687d0bb48168cdb16ff4047520efdb5debf0324c9621
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f56c44e735e64b5aaee1a0fca88539a2c10285f6f88bf6d9f01d201e91e16bd2.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1801 SHA256 cc486510517a9e8afa27e9cef7529158551302ec37ebfc17bf0147611f0bd061
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/bf4e648c76a8cf4ccb70b87b479136b7f0d5857c4844fc100dd4eadb26438dd7.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1804 SHA256 67477260b9fb65d2f1b5c17fda754d575c15170368c204f56e724b493c51a3f6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f869014f1dad607e292ae49791b9be400d4fc56bbda1595b88dc1a74bfce873c.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 1741 SHA256 2d8cd7f35808709cfb52177682295f5e72a47762585a4a3351d77274e079ae2b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7b54ad4f512a49d64592a7ff804d1f3e809e6c3bd799ba03f9b6a021c52f9931.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1744 SHA256 0358a0b44ff1eaf7435736f51314df72595a4bcb61e92620e202b1ecb47eda32
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/44288740fdc93c02d3a5577b7fc83bee0c6dc9958086c9f228294197e5d8cd41.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1771 SHA256 0613f72cd9293e4a0a1f5891d04bfdfe646e1a232bb596591a40c14d87f13e5a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2e27609da9e920a1055c54c3f9bc09b2203cc2b5e209b96962f5651433fb2623.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1800 SHA256 a0db53511f826f6b31e4b98f401a3d53e789a8282e3ae5793e4b012f4b4ab5bb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5126271a683a70effda0d4fc521c56595dba338e2e6a06f927a2ecaa175bc70a.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1802 SHA256 4bf332d5392070d1b900ac2f7901234127fbfc0b1467fa8d4d77e4a991ed002b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/41c7f967acfd367970ae9fef08ee591e6a004d857aeec0da5f6cd55bd8a98b77.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 11 original keyword mappings.
// Original program 1706 SHA256 60d9d70340a3013f2bb5b29059411a3e6594798c81a05a692c80b1967d31b195
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a1623b8753383db3d6dad164f7f22e0efc2581d88728f21e7ce74634f2389a36.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 1742 SHA256 3df896962dcdf9d0ee77e9e54f4f2568d095eed8f3867b993f332d4b926556c9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fc5ed582f299ab8d43b42d82821d2c2b27d3bd4a0321f9ac6689dcc0f88f6372.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON)) || (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 5 original keyword mappings.
// Original program 1772 SHA256 61824cf0190d7623b3452d15b568b354a7c3c3c5f6696751976d8d7523d9009b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c1b74f7f690f6ef6ea9b70d2322e596c2d524d4e22452f1a103e6dcc0458ae11.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fc5ed582f299ab8d43b42d82821d2c2b27d3bd4a0321f9ac6689dcc0f88f6372.hlsl"

#endif
#endif // Stage-specific original program
#if defined(SHADER_STAGE_FRAGMENT)
#if (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1963 SHA256 ce403eeec486f355cb53819b8eda7a55a850962468f75b2bd09a423aa5b2b372
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/683ca3e866466e171a99355c331a6d31d3680407d33977f875e9e826f3746945.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1903 SHA256 af83535c4eca1a1b9fe6074a5515926669eb64d42c822af997fd8587e20d4077
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/78bfcd4844ea0aa3c3178e7b9936471ae57d2b0e89529ab32b1dd43596dd9036.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1933 SHA256 5a3d7460864c086c2512ce03e567518bf7f615d30f1e05ee4bd027ba0a049d81
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6dbbf4a8315a7fbecb5cbe21fcc18d5cf4954af68e79b8b434e977b0acd9e420.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1947 SHA256 156715dc494b70df23a871210012ad08993b19b2654c299dab08bab153e19525
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/edd442959ac15e5c089444b86424eb8b9e6a9da3612d4b6b0f074b4882a05d7f.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1955 SHA256 2edf0b417677dea2ff9c98c56d28717035f8cdd4824407982b2339148d38451c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0fa8d52785db414dee61302a7b63fd4c2cae1bc8de52aa12a8376d02e8d2ef33.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1959 SHA256 9d5eeed9c4fa8f1c50237d903a44dc056c1255138166954a78a7a2391ec58e1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0bdb19fda6ecd550d2d4c077b4e479b770e7d4a9dd7c835cb1d05553a67ee5e6.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1961 SHA256 eba4ef06b6fa4623def5007b7cea92dbdc373e74f6a1b94c755c1c148b1efd66
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/01b818e1bbaad6e2f94bdaa50f21070833e36f505fb7fb06a1fc155caea0d49e.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1964 SHA256 964eeb36b7b187eea28618d0fd718b9ce7813121c2f6092f32065b7ca2876768
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3a12a7d9a127a43fe3befbd6df23474bd9163fcb84fd7d7ca1ba2e24572a0e92.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1873 SHA256 45c3ac1f03a892a7327b010793fdadf0ec3381556f771255aa298f2c7583aaeb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fde381d983a48ca9fe31f48be14b3c39dfb0e12c28b6df6be144142d873666ed.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1887 SHA256 7f74ed03183af20796d963776ced6b275de1a3f83e87c86a0f3c8bfc39130bd1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2d44316b5050326a625d7198143cfddcd711156519c58c23bc3749dbff42d747.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1895 SHA256 7f691a0e4047c6a6ade35c18f8eabc8146293d7010dd7635c9bfd037c0af016e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3c300552a7bb22760b866bf9d1fc489741366330051f1a92d7d6d7f668ed78ab.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1899 SHA256 5c5941d1b30d983513108bbac02912947ae715a4e117c0a0b74601d41e9ce0bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/389454ed48fc9e5f792e71b9a066fdc425a331fa3435c932bd943b2e2d6d6259.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1901 SHA256 d7556a90c4f55b610bf87d3be32b40d42eb20a907a8a539ce6314659302eefcf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9800e7cc98aeeadaf43605199e4ee4181301cfbfa52ef9d21881e76a0a67405a.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1904 SHA256 8207666192e2e5540d8510178e424cf8035cfe1a8e8f99d02a620331adfe780a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1fccb20bf20c00114f324c41b19ffa3c78f675ae77e45e23d609ba2c35f1d11c.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1917 SHA256 6c24f0b29b35bbaf857d4c40447ae2855499c3f597d22dbc888e8816c35fcfd1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7c1ba24ee7aeb0e8b8fa6b2e1238d02088ca9337cbbeb61ac23bf85702a85409.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1925 SHA256 782ffdbe13c8b4e59c8996a1707766f921a8a0301a54d32a529ea38895684cc0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c0937e2ffae9413f4b76d220c25b5bb00f1a193acaa8edfb8f4208f8ca506e60.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1929 SHA256 cbfd078799ff964b11014a0d6053102650e53c971f3efa1e720a87140e37c48d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/addee027ec5bd371748dbe4122bfad3283320302fa597f4548c4617af675e317.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1931 SHA256 c02a83a312d73d67a7f851f824ac471cf45e0678c66e44d391fa8116c094d74c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6351994f2dd7e073abcab5e210ba2417947339fb00ae8b9f9cb760ae7beb093c.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1934 SHA256 301be0bcbf060abee171d94724394b4111425a7d40414b38af3a5fe542a1efbe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a2299585ae558313731b4e68dc80d1e355c27d7dba142fe1d85a8bc4f35db24d.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1939 SHA256 9d5ec6c4a26470abf943c453268fc3d7c14695038b61f307458b2b322915cad8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/afcf4284193ac8243d0af9f11372f85ac20cfef1520d34a4568547aa27a4b7ab.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1943 SHA256 6447a320bc08de24b1ac193e729fdbde4671fc61c7ac8e7a414aed8fa045eca6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ceae568076de53ef9209cfca30cbeb066a148e1f530a4103621ef2b96c08e160.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1945 SHA256 6756fde1272f44480d9212539a534b02627246a872364cb05be47fcd39f23acd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/9c7db8d3317a9e9590cfb9a87a1c9ccc3f5029aab9fc123237274fab3f4ee7d8.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1948 SHA256 853ca7e4d2d1034a35b1d91db000e335cefef96198637c39a15cb7192b67cbf5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4c7e6022247155fad508ee460ae82f75254af840d91c8615087818efeb883bf6.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1951 SHA256 e6da0864446a110e32412aaf890cecc5170ce28214c0afdc04c06be73d0712ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6c7911d5778275593965631d2e2f4c14bf5b006685ce525f63a849fd3b4d0c38.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1953 SHA256 d589b64a1f766cc89b1a88a95e6c10428922a65d39bd534bf5ec536a8141b19f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/87c9b2d24e75a64d8a134e88821a08e7027300bb370d7fd7759ac4eeb6e0e4cb.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1956 SHA256 f494c2dfe25e0046463cad8e7154ab0658e0c5ba3989e17687545af6c8baa79c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f9e367f347ae8f305abf82435660c09bec01f5ece704b77c8be1a5eba0944290.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1957 SHA256 ef4783374d67a9da4f8568d53ba946455ee9180505241ad6b1e97fdf0326f2f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/56742fb5cf660edc4eebd4a42c239a553cddc64907fe6d220fd451d0e34f078c.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1960 SHA256 ee09f425d67ede25258c8f730c1db4c7279bc130d5150bbb87bf5e1f27018e94
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/927b2cbdb8774b9cee853e852cf86293fd8135ded44b4753c3f7bc90005ca92f.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1962 SHA256 c6ace31fb0c46897b14661e6af2aefe3ee743f02daffc6ecd0afd873bec72021
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6b22a876ebc6aaa17b43bcd14b1a131f425d5f5317358524b32cd308cc0bf60b.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1857 SHA256 5ee11f5a325e718e562d3ef0c6949ef07041f33f65557b5347bfc9088d5bf87b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c1749717527ff7f723e7c992141ae742124be8cdbfa3e173c26755fbd71e724a.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1865 SHA256 6a80e40a2b33d33934e9eab1d6ef0b2114c02aa9dba46947895f793262ece5cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/332d72363f03970f3a077e96686f341d6d2215efea1141548c3c96d49b4de803.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1869 SHA256 3b62bbe7bc51bc5bf1244bc7403ff21801f9dcca35e03342615afec2de8afd3e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/abb8e728ba99065a5fb5472ea14d71c29b89afce17c1d137655c464804f748d7.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1871 SHA256 b04e89d3468abf158dfb67e32872c06108ecad2ff2b3a9e95d056223f1d04d38
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fb85f28fdbfa14f6578d857125201ab7a9f78208a06a0679f9ebd8ec00beca22.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1874 SHA256 eeb8a828b8b3d13bfbeea746ee8acf944dde2dfa10658ee9654f3eababe5e0f4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d53fcdf892bc3b3aa68326f6dfb03a6361753e287a73068c64cee057ac5613ff.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1879 SHA256 3774fc5d5f4dc4d13db6ed72de54d9a7bf0772f93f02f6594bf5e9435ce619e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/73b3c50e803aec3c8d85c48db5ea67918c84a90a0d76d44230421d3cc04b1510.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1883 SHA256 8adf39340c548ac0fa46d756dcc6ebc247d7beaf4546fe993b422e4e2d1a014c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/317f8ccda9bad13b24833b3e6f75b94810f7b55ee5964861b20fc8d7f0ebf86a.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1885 SHA256 b53a4e28a04c0525171388c15c7b93f0a6c07f2cd41e6df3dd3425a3618ecade
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e3b8a2bf1a332c028e86a21c5db7be73dd0d7ac1796172df5de03ad27b60ab97.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1888 SHA256 0a09b1ac25172892c8b1ac3397358d286cf28cca7744885ab0f422af01d84751
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d6b3eab14fdb1ca8959f7f3114b6c997a553aa865a2031aa283af116fcf9f607.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1891 SHA256 7b0aa3da07123b8fdf321a7ae8d072ccc55bb1f786ceda41f764e7030640efbf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5f58a364a555625a76c7766305e4304d7b674d88985feac982450f1e3e7c35e3.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1893 SHA256 90a0e77558255faf5893ca476e4c7629fc9b619a0406ee5c7d4855e7dc4aa8db
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/126562753a9c5b403e709e10fe3c9f34881638ae5ec14218a3a913c65b7724ed.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1896 SHA256 bafe69793dfb1c529cb9a04fe231ecbcf9df77cb6365286c8e1eba0c0647443c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/88a03dcc837be4f67585ec44624a28d5ff5bf52e5b83c57eaa3cedf5a545202b.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1897 SHA256 4bcb6446c7c3aca093301040b5001764ff62ce247d86cc50d6ddb1070bfce1a3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/599f733174a6a082c19774dcf1059fd124d7b6861517063e720df28b7e7c3658.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1900 SHA256 975ee9a3638a7ffa75acfbb192684032963592086a1bdb4034574eb8f35d3799
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d364297ca37dab622daaa7466901ec667a2497c8a2a41d68d346a09860f5ea76.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1902 SHA256 5547585a153981d39139303a5813ea8909c2fbf130245e450cc182257720ddec
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/dafb114f3b2e9d44698f369c06cddb98f7496add698160b9a7f49686d80a126f.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1909 SHA256 8e641c31bbaf0ce9f9666d4c17c01265576610cbbc980f226ab4349a028d3ed7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ca268dd13248520b3b5effbfb362d8062f742feccd8cc969ce8b249d36f9d7e0.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1913 SHA256 246ccac1d2ebac991b0012b150683eeaceff5d6dc2bcfa43325d72dc606c10f8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6af821e57888181503ff7360ad3f5b31ece9f9d10f5554ee02e7a1769558f7e3.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1915 SHA256 c5f6335a44f49c3f300716edcf022087fce9253139874af6dab0d93a4b5901fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a6e3aa06de9dbe94cb5e8459f25f811d2846266a5ae80ff3b43335f7eefa4bde.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1918 SHA256 d23accc76e695d4619b2cacffc4f23067522084a0baade6b880fb382a50fb529
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0572ef4d7b8d061f1b80d4272bf826b84260fe8329bba60a6a1bf0f6cc50cdd5.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1921 SHA256 e5655cd39e86ac403e433849d6afe1df1a9d656395ba5cab503d3e9ae7230b8d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/38604511ab8793bfdf03c5181adaf5af11b018ad30c07201416361d681c3eb0e.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1923 SHA256 13c4a0e0e4f48a9ca2699be73f2dd2af207659859256a8da69ad5ebf72f10c2e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ac9ddaf9bbe1b950ade051ec5e0f26e9a027d167c7bea1f84af44d1c74489afa.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1926 SHA256 5022eed004dd67ec27f57dfd33fb9846132c462506e111792f3c6d9f87b9cbc9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/18701bb5fa9875b960a1d36a1d4b5cd99a629952435e9e2b297a16824e75aab6.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1927 SHA256 65ef6bc696eb349e5fc5f84901f263b0d78b9b8c9066a90bb9a358b337834537
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/01858d8d61972dca686df0218e9fdd965947b4cf3e0693ffe3f251af59e5f031.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1930 SHA256 498f2ff42e591de84f2e896e3ed0c355a5a30f824c4fa5cd7c2fcd6835570aa9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f9fadddcf866c4a9f0647a0d71e23c5f4d360a5cfb3d988a3811c180c799a67e.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1932 SHA256 8980a961123076200f830e7a78878944b5ff80297ec6bb2d70645a0affeed7ba
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5b38379d24c06556a0849c673aeac72b93d8821403702d5b3c743e0089a4de33.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1937 SHA256 338db9d3ea220d3229681aacb2f897a88c3de0a107a818841d74a15f036649ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/313952f787d23c5ceec605d27297373c6c92d0d792f01dbd5dec9b78b363dcdb.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1940 SHA256 fa8fce9f1b61114f470a3da65e4648676b05d7c572929781229ce1eff781b6d4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1245c28578e12e845fbbbdb0adecb96a02b45731558bf504b755cdf7e1e4d54d.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1941 SHA256 a405b086e79e82a59098f63395bf83546d9d51a9d88c82aa0de3b519fb24c643
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0786aa7e6f9acf1a980e91ea954dd18b2bda754addaf938dfb4d461d6b08766c.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1944 SHA256 12bda01cd8f6472d1dece6f602b01e8a515283ef43bb4fecd478134883792afb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6acacce29cfce8db44288e3d19489f9cb5e52c18ec6a937ba68eda1a57490641.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1946 SHA256 e6f44b4e10652fba2096676ffcde3d4c76bdf153a1d2c7754488825befdc57a2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/777985b0ffaebd3e66a81cdcdbfbeb40ae2abf5da8cf183f894134ac6c81eae2.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1949 SHA256 b3aba406e8bff7e4b39b7b2938ff71f34dcc5b8cebb33fc821fdafccba3cf62f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/fd47a532e22eafdc770d5c5172ddc854129b0f20aaff096a321cc32d23a3c94a.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1952 SHA256 54e511f8252d139bb463cd1ce6d29bf9a693b460d467e20e9ea95b059ef9fcbf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/78d25cee211e1f7549c1e538619ef421ee8c398c7b792ab2e490db77e71c08ea.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1954 SHA256 5efc6b8666fd9fc5b43bb15f2ff9f8339c17e38bcb2e6e483f5edd02596c7c28
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d07388163fde07639c40c92fb2b14bf1f8f1ce62cb564195c4998bbcba420952.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1958 SHA256 cc6cd015196b2c5bf9f5651be2a9e7fe5a20c5e5053af5aa470a0d52b56b5ed3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/12d6bb0d1e79b1c291270263e4883a58faa9c7c54c61495c509d6e941fbdd920.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1849 SHA256 3da94276d020961d205b3acb0505c88f367dfd2ae350638f1a6b67d52d8a2156
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b3989cafe7ed3c5f73ce8007d97e0818faa1e52d776cce0d6eb2987dd2739207.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1853 SHA256 c7f72cc3c5b9181948a97d14cca1ff47f7879cc414baba2320b4206d4557cffa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d876c9e7b2267f55913c245f6cb313c87e4114abb6d84d936dcfb23bf76bdc71.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1855 SHA256 480b7101c13c4c8184744ccfe5413d92405a44e234bc4026986d679e92908a62
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6f709d2278dceff99bfc492ea5485b8b9b588d8e23d76ed45d78a305d18fca8e.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1858 SHA256 e872164ff6e44ad61206273ce42a02b2cb791fb17bf6f20f72923b28c976ac6b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5d81bbb6f4cbdb2f22e9165442cfbf6e5e026a09a6e5f8497748934d3e09aafd.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1861 SHA256 a9ae9474d39bd5d3a95b08e23af438fa713aafec33394dfc6a4bf3b2c384d52b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/6f8981d106ea087d90d51b6d014f59be7a5ac2591adfc6a61162882dfa61d4eb.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1863 SHA256 b4df477abeb2b8bea1d446be074c7f52b8d910781a701d0f5a1bfec20fbd57d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/f83fbc29a34134e26f1b530b25782898d75bfd45ba781725e6ef4928dd045609.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1866 SHA256 35d837534b841a15bb13e3317878b3d4e0a29909f7f4853dae782dee904a5666
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/76fc42b0ff0ba93c565db773bd3962c108782959a505e4bc08180bc4efc85f78.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1867 SHA256 05079d4f7016d770145595c9917ad2fa9178252953104574043cc3d9f8005c1c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/961ebff6cc56544281cbb5c0f2a4e550fe54532774de5a13eb526f7973928af8.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1870 SHA256 fefb73f5e37aca38736315a14e6d37816f7f8e6489b47c0bb227dc2d1410910c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/21c34cfcd2ca27878c8494bea91a466e2fa2929eee63e87d10a3aa3d54f0b9f7.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1872 SHA256 7b10a7c592658d826c3d2d8fea51c07c4d43863254abb848e1f0b3af0ed21845
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8b08912a188ebf131f15ee179b7b79836cf84db77dbfb8ded7990ab0bcfdf6ae.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1877 SHA256 cc1978a3f2c2f1704752930eac580d379678301f4ba40fc2b396357a17a4cdb3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1663c8b545f327a33de4ffb2e44c2b24542b15db1fba5ec8fb293b0be4cca4ee.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1880 SHA256 43f8eeeec270cfdab4bd39882f20917cb745851fa968cc180d8442686bd78902
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8a5446ee31b09226191a3664682c8cbd897979f0c5921a50f981dca027944c09.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1881 SHA256 ab53d3f6857683eaf4e9c1bc36756a28c03ec0f4ad59955c571d47e83b03966e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b83fd15d5627cb62e5812f7535b8684dbe100afd08fe59858b660a136f0cd6aa.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1884 SHA256 d2661cd6ac80bfed77bb549d8c1a9740309b0f0660d6807d657c45d422fa24be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a27ca032bfb2cbba49ea688883d5a7d1102dc2877a9cb443790a7bd67c856aa0.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1886 SHA256 fe7edddfcc9807d1ab28439b6c44bbd45aec26a4cdc40f5c3a59b025a34e6902
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e3154eaf83cd3e006475fea039c79b5f459c821e1c936df53ac7fe46c245a3c6.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1889 SHA256 a8ce17c156fc1f26396bcc5466bcf63bb5f830835a0795e4f82cb0cc4c560801
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/e59880eb5659ef7479636bc50aec755821ea714d41a7cb406355eb0af2066252.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1892 SHA256 5b64bad19e0a1a9a1bfdc286c315596520514c61d4ebfbd1f32dd1b71162f5af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/3d317ea155d19b462e407e5f544c9eece4157cd288e2bf94fb9d2899ab4ffb88.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1894 SHA256 735453a74a997c94a75c669ebe078496708f0c6bd106d66f8d1dfc9a0fb701d2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5e9635bb3069bfb47a38e10167e23b40c2db1eb6ad57b01a8dd11fa747bdf8cb.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1898 SHA256 61530d50db50b80fd6f986c49598ffee2a19126381f911219dcb69e03385b171
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/b2d692a93878d72d10afbf0dfc359f6f2f2d955ef5160a7b58654b5a66546a0c.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1907 SHA256 b3c0ba70fcd2de7eb4ee2f7c722d76a2c1b7ad86fcceb529cdebda17e8e5853c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c747daa4c47ac1435b403eded2c6141d718218bbd248641d68bd4bb779a9f14e.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1910 SHA256 412059efea6d1e7b4a0c75f2f236283121d56114acd203b3366839bfb2b1fc4f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/017507f894d9513472a9d9cd2dae5558cbcaf9ff9fd834697fb7aebde765c474.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1911 SHA256 d21dbae41d824caeefc524d16dfb1b592aa54265aeb77bf7d3618118b052c50b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/094c028785e20fe12a587eff95d713794c49114cd298d0404a4f87978fcb4cca.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1914 SHA256 1a4cbc1d7d141bdb007b1483a5eefac2cc5c51304209cab85dec4e51a96e6134
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/54982762346a3c96b1f4753d8a1b1d13b88a3ccdd65758e0f0251809da2f7a5a.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1916 SHA256 2806d058db261f3804c2f3403599d2253aa7efaac7b08c1f0a45a45e95d1e6a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/45543754d56184e86a824b350893b777be4354542a1d76db087f084dc9c72e86.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1919 SHA256 26102563f694c05480a42d720092ba6cdff4ec7092c66e79955ffb874cde6a05
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c8249039d80ad5fa85a265be1e03606e4e7d066a7828dc550dd4093c7b080aff.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1922 SHA256 bdbaf611a2cd23465e697a283ab7a8ac6db7d73e233766dae8a5001ad045dd00
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/92ae0442a25977b65a692b97091d8439b5f268bdb43750a1dacd766f5eb2dc10.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1924 SHA256 e7c633f4d9cd4019539cf61f6a16f4ca8726f446c46acb049ce7ddce9f2064d6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8228f118f81265cf28c58ac2809247e5bd5439eaf24e0fe4b025278e7dac5632.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1928 SHA256 92e959a6058b3c12ae092b7533bf9bc2a332481aa1191805bf381f0b129dcdf4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/48fae32f08ec971f04382df07272d8cb2debe24d14e4e7a89f977fecf1c83d77.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1938 SHA256 e6647d8059e9a44f35d29b6fba9127f30f4f9590a1c5d089e7e84491ea1831c6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/8564af6b91109630722ee8766c748599bacb7de93a16fcd07d3b79408d510b56.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1942 SHA256 84fe3cb8f8b49c9956b50fc71240075e4876edd3beb6eace7bef19fd450ce17b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2fad0f57a9c458d861534dd26ffd1ee4bddc1cccf3ac0567ec88dee8f36b229f.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1950 SHA256 c96447f08fb2df5c1a8f036eea4aed8b040251d19e935e80456584ca76a18a1d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2ee5c10fdcac7337d156ea7c2df23ef888ee75f0b8fa6415ee9bc3f3effdcb22.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1965 SHA256 d49b9a5eeb92bc64d2af800737108a33bd76c03fcde83dbd30d08984c6127e79
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/41821d350151c54f6172f44eedf929df298bafd4ff423765701e9d9240bb6c38.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1847 SHA256 8c0a95f882eb2c466951420851772c3bdfd3fab6f8f43548205d6c249c80bab5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/1e28e78ecb2cc4a93641f85da257bf043a6045b590688f1a34b5ff656e301526.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1850 SHA256 b6c58087ebd4f62fc15ccfb40d36d68e9c5185e28a81758a1e5366d134ce8ff7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/75d070e4770d247f200a2ce70200da51c1c71b25dad74805d44890103e0f2115.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1851 SHA256 8f08d21e6bb51272cb1e6bff964732de5e947d4bbaad8d46c5abb9ac2ddaf3a0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2884bc9322c8a4eabec1adeb26a896ffe5518b5a795083b7adc52ccfe15544ba.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1854 SHA256 18ccffdfc46189f9671641be22476a851c66df0c42acfc51104751e3870b962b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/73293113422cdbb8ea79f46e04ec657d8b29d1b09eba99f32e75dc5e2ab1cde4.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1856 SHA256 345ec52ccbb6330b0e29d1bd2bda824705134d0bebe91481f8dd309ae85a8676
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2a9081d59028e289ad1ee66c4e14129ce51f7793c7cddfaaf05e85ad8a8f89aa.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1859 SHA256 c7a7e02726146f639002f857fa34bce9f6f220b4ff34d3f755dbf81ffe3c2010
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/46e4089caa70a220522ccb7e6228fd6c7589afe9f7725fd98d43ba0aae21a626.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1862 SHA256 b9cb389027a0ed707369d69624599b44141e8778423fa1114762d14133c6b645
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/2c39ca3512b9b76a8f68ed37b332e2fb707f0aff26eb63117c1bbf1b09eca636.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1864 SHA256 28289a6012c043ee14af16ce1cd1eff0c92c0ad23b4e93ef9bf7b4078afd50fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/930f13be91feb40199dd62b4bde49fc78da3bfb76cf05b3ea22bf5da1d64681c.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1868 SHA256 f0e16f451ea964b91bbb8711a758d89dfff5daf63ef760347e8fcbebaf39b373
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c00521352b8c74dbcb00d292e51d2b444ef8acc8dcf0e54f13dfeced870fcf0a.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1878 SHA256 4400f99e455cc15c59238d50594b774afe09179aeb149132561078567f4fea6f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/74eafc4b9f960913b52576d76f0763c344f6b65907e67dbd355b78f0fd3ef5ee.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1882 SHA256 522917ce2c46f1dbe1dbac8522d17f5db2f613d26e92e764a01b79243c27564a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/c5310080e278101910ec977f01290aca7e4665e8d5cdd83ad4518992bf87b997.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1890 SHA256 188684464c29541bd221f59014177baf554cacc43885c29d8cf7b220688bc339
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/079c8610f59c92ff09c4a46e4b3bc439d1c7a4d5a96682a129e105ef79d23899.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1905 SHA256 b6a17ba6eb04d5fe3382032744e81cc0ee5af4766fb71d3ff901fe2eca3e5288
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/ac0d9a11decddf413452472c5f3e8b2acccf6716700967b533c38acca5fa95c5.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1908 SHA256 54446695e4d8210ca92d8b150c08f3d0bd5d08ee7fc6c7e4595ef88293538bc5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/4c3619cc2fdc17cdad7cd4e36c53c0f4e3c364654b98aea10f1670a972284189.hlsl"

#elif (defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1912 SHA256 791e724460489461b712c76c058b74b85b81af583a7dff0db6a8a3fa37957727
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a3215e0dd39fcf787955d38f65bf232fb19f73d7c09f7d92aa68c01ded930bb0.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1920 SHA256 d20b80558262366674d2df00d3bb1a2f90c51ccef9b82f4b58d40f3f251d8dfe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/0972568ce4d9d291d22a8290e612e5f55251734fd869eeaad477ce0d0ca6d980.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1935 SHA256 8d3e24a36f6d443ebc494b4905e3f0e72dc1e2ccbfe5edd278129a4029d8ca42
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/36f74225ecb8c15fc910dfd7e14bfe5f390c3ee87e590ebcd81cffcde4f18191.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1936 SHA256 fa276b109bd98d973f78c72c1150040ed6c1e85ae37ce2369b31439c34b55890
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/92a9ea8f54f43c582ecf3ee0da62599517a192d14cb3c93e2e1202ac7dff90b8.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1848 SHA256 48b995efb3cf39afcc0ba98dd6b75fe09159b561fb58fe1f313521183a0a4581
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/7bea1c57168d4ebba24b09b7fd6e33a5caea5a049547e2b7f8823e1135e992fd.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1852 SHA256 188f1369311f31fe7ea50d16024b8d5ae898bf0ed4fae31aa61d3e832c82c07c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/d3300c62f4f04c99b492eb517604f81eae6a7b83bc14eb700a93d11b73a2624d.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1860 SHA256 b9aabf56f5edb1f3c51e5ed2e7d6a9f221d1ebf85c98dd4ccb4ccef268d377b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/301e2401b8396501fbf6ee0891f8d5692c154887452d8af6d0f4f2e29500d316.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1875 SHA256 00329d8492087f27d36116a9a86e681ab3c6476e435c957ea6da2fd34d3e5c76
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/a315601e443c753c3203a7b79986b59e807a7646f1c4b3580afcfd4bf48d0d2f.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1876 SHA256 7904f1b3733cf0dc1e680af79b6d67e5db94bcaf7c1961fec4bf5fbb9177103e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/389fc782324b017bcfbb58182e50a1cf82debbe3919b1ceffa2fa227d59abf81.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1906 SHA256 2ff29186c3a6383061222e0c07b1692c97018175f739545af49b67d62030dab6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/eb5eba0dc8ed7c45566763ae7c851646e55f952765742990ea419884cb5e2eaa.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON) && !defined(_USE_CAUSTIC) && !defined(_UVVDIRECTION1UDIRECTION0_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1846 SHA256 c1dec8adfdb68c19e23613e0f867bc837c739b8df0344eb085f25f607eefacfe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5566ff3a32be6c01e77f5340e87d52ebadfd471e881c35460ff2de3f2dc4cc1c.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NatureManufacture_Water_River_Offset/5566ff3a32be6c01e77f5340e87d52ebadfd471e881c35460ff2de3f2dc4cc1c.hlsl"

#endif
#endif // Stage-specific original program
ENDHLSL
}
}
Fallback Off
}
