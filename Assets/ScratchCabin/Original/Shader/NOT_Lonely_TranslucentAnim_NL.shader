Shader "ScratchCabin/NOT_Lonely/TranslucentAnim_NL" {
	Properties {
		_Color ("Color", Color) = (1,1,1,1)
		_MainTex ("BaseColor", 2D) = "white" {}
		_Cutoff ("Mask Clip Value", Float) = 0.5
		_Normal ("Normal", 2D) = "bump" {}
		_Metallic ("Metallic(R) Smoothness(A)", 2D) = "black" {}
		_Occlusion ("Occlusion", 2D) = "white" {}
		_Smoothness ("Smoothness", Range(0, 1)) = 1
		_Noise ("Noise", 2D) = "white" {}
		_NoiseTiling ("Noise Tiling", Float) = 0.25
		_Speed ("Speed", Float) = 1
		_Amplitude ("Amplitude", Float) = 1
		_NoiseSpeed ("Noise Speed", Range(0, 1)) = 0.1
		_TurbulenceAmplitude ("Turbulence Amplitude", Range(0.001, 10)) = 1
		[Header(Translucency)] _Translucency ("Strength", Range(0, 50)) = 1
		_TransNormalDistortion ("Normal Distortion", Range(0, 1)) = 0.1
		_TransScattering ("Scaterring Falloff", Range(1, 50)) = 2
		_TransDirect ("Direct", Range(0, 1)) = 1
		_TransAmbient ("Ambient", Range(0, 1)) = 0.2
		_TransShadow ("Shadow", Range(0, 1)) = 0.9
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 0
Tags { "Queue"="AlphaTest+0" "RenderType"="TransparentCutout" }
Pass {
Name "FORWARD"
Tags { "LightMode"="ForwardBase" "Queue"="AlphaTest+0" "RenderType"="TransparentCutout" "ShadowSupport"="true" }
Cull Off
ZWrite On
ZTest LEqual
Blend One Zero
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
#pragma multi_compile __ LOD_FADE_CROSSFADE
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ VERTEXLIGHT_ON


#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 398 SHA256 0ce3cdc03bd0b2d7640156cc666ae723f39f659e4d920ff78229ded804245d6e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/145415dadedb1be20ae0989f3c0390253600ec6111b46e9f23077bf735e5faa1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 408 SHA256 83104f4833c494f8133d177f7e270ee22789826a57cd22e5ec4645904d9521a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5a0227cce69656114bcb250a829d1bb016f71ea3478fd7448b8fee56c36fe1fa.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 194 SHA256 bdb5d0410c95fff5473878c8f7e9feec3c9b4002ae74eeab30cfb8bacd63ef8b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5058110bb59e6e663bbf07c9c6e013cd2708489c8e180b8ab281e7150d0ef5b2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 204 SHA256 314086813c4c9777649e49da7f3e237f8175e4c0602396a1335fffc28bf249ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8e8da9b09a927d15f6fe8233e4f1ca4569f56b12d10133cb67bdde1590c383c3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 32 original keyword mappings.
// Original program 296 SHA256 d940db03aff0f75b7f10abc019218b5b63ad189bef3ed8fc979be3bf388e2a91
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/db4d70416ae2e1e1305ab151510bffe726042a1849b27f105e1e52cd7293d7d1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 306 SHA256 b586db6d5a738e44270ac16bc08e77cd1aeeb879b2d2db64c1385ab56c70f241
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a92c9017a91f788bd1e40c4f16223ba00ce617f4c17e9a5a4141e7e2e70b0382.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 364 SHA256 e8b36a2a20273afbb0ea4d93b08697c2def9ecba51f9426b774879062d5a435e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e52fa69d26773dccd8e17325c3371398d055da7dc18ce8c63444ec98424b8807.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 374 SHA256 8563de992020a8730cf3ebe4234acbd05d9fe55aec856408600d41ea8b5de1ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/55c937584a15114038359aa4bdb10b9b8feb5dd9db71d14419d47a22d1306519.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 385 SHA256 3a8521a6829051eb204b32b9c40e685939b6b5132594266a4913bb093142d269
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fe340e46016f1a77a376d83635a3d2c4a22d9908af9497770928a945a611f571.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 390 SHA256 147b7adc2cd16061679c5d6cbe2ec14f3b3668aba4516b8dce6a9505ea4fda8f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9340e96c26500ed0094be598e9a85621d5d33f7893bca15e2c412d99917c1a4a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 404 SHA256 6ba8c4dcae177e5c6e0343146a22016232cc3571fa0ba994e01a0835ba5c45ce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/805a7798f1edee696623d191267c47663fe2b4390c2c6c0d9abc9c97f0e06d48.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 407 SHA256 b36be7b4d9ae43848d9a8b0677fbc950ad6fe50b454a4e1964d2b9683270af29
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/78824a5f81a6d3e64a6eebe9dfc26d31d49d29bb284dcd6fd596e9fb75a9acbe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 160 SHA256 028369829862b5cfacb0a9bbbddd4dc309a6bed9cf08c4cad9738bb57cc4e535
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ad4fb2d805272ac8fd3310e8ea810db618482997b99bb2593618c67de481876c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 170 SHA256 29d027139e3af1d87836e7f1401d73b6ee9473c62ac2859a927f2aac116f1b26
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d34bb5e5e00c32f932ecca87168bef59cbb9f3d33a33554fc372652cbc654fce.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 181 SHA256 23c316d84d1b218f9103deeac1a7bbc793953e8ca46d630fde5e4314e4bf4ad3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/235446005a56678d902ea5a6af300409f1043ce124c828fc5c814cdf2beff62e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 186 SHA256 8d13b740397c48b796b2efed0c03578d5afd70620246690148391bdcde8a43dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5443958519e8fe58cb2fb25d9891f411dbd9577df2466d14b569803777360aba.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 200 SHA256 30982e17393a089fdc3c51d286115eaf2d804fba290e6bd2cb20b3de92d65852
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/16c6859116854ca73d05542540330b301b7b822c4a772009715ebd133993f0c9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 203 SHA256 90ee0acea121e4d3b1a095f13b771bdd2b6641e511ec1d51fbd8c36768e13126
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/80bdb26f54addd9bde7a213f84cd0107c1ee7d19625fdb978b063c488dba5175.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 262 SHA256 f5c89d6552f5fd0fa51d3b0df91d8654a9e613312be0ae3df6b5ed8e0098bae6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9ab40711341b07dffafff48e725862edb2dccee810dfbbaf4878111c7395a7d2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 272 SHA256 07fb050d5a9be05234ec220520b20f521ff6768e8ffba2256f5e5c134676ad00
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/18cccb000d6bf57b0cef5f3a0fece670d824b3d403400331e75cfaa3d6991eb1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 283 SHA256 f1e295151772032c97428a8625a1d08afddec1307a1e94e5d63cbee573ce4c85
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d368854eacaafe889293345cfff13e7c0459efd466a089aff3b3eab8a94bf27d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 288 SHA256 e6ae598fa05ad8d4d7571e0e0e3ec963c6645e86c26dcc7eee0588b9e47aa6b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cf111a1926140423f277840c6fa7a52c5f689b113441bb651108ddcafe0f5c33.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 302 SHA256 bc53563b6ce8bc2243e0cff9eb23ee2adb51dd8ed4631bf2b560ee4d0146e464
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f5b4c21db25302eb71aada4efcab13965c41d206e20d52dac9c38d6e610f06f2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 305 SHA256 df73f830fb8452f2ba3c4414267507acd3cc7d34c182913104be21fa708b61ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/39893be14b9b6ff4cfba5c6c82f7cad1c0d6f6007ce12c549f455df59f39d49d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 351 SHA256 59c77723c46b6f9c44846127a434b376701c0e6cf525be534e1585193863baa5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b5a77c52a8efb86f94c6617df03bf0627f2cd783bb2dca20247e63d9631b62a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 356 SHA256 fff1db8b04b0265925c93c7231178de7691fcc0f20e5e97912b869b6a04ab895
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/58e8b4f8d34e95f20c63de31ec6374bbae234332b26ff92dc941bb2e644e0111.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 370 SHA256 bcdaedaf8cbe3ad3e221b2104c28501df2c2d92ec800b3917a02cadfe24c6bb0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/39dbd43e1c9a28a6e2dedf79dc24a2cd5ad5b7c63f4839656bd29d3dc110384d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 373 SHA256 263a12a863e180b0beb480b5273663e2b22bbaf536def0a76c040457ae0aff6d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/db4a346345b08efdef509866f3f77d5aaa892a91bdac7f55071c0572b4f3091a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 381 SHA256 cbccf313d50331d5906c20ff201bb723b22beeb811b0d87e893b1543ca3b1edd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2af27966d23b5c91afc2df58a72bb4662441108d13447aa28f79803768c2ee68.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 388 SHA256 0bea328907b6bdc4c0f2372150ec42de34c14d787c30b82ccfd2cfcf0de5477f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7e12cd8b5847e818381c24ade55edc62e70fa0df6325ca61efd895525008df10.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 403 SHA256 2499c2fa5ae60bca7f362d4d4f05d4fd024cb53ab55d1a8f34175df408d5d562
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0368681e1a62cf8cb7d5a2738894c8672fad7ac1905b057c484e3859ccc35066.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 147 SHA256 9c39db69b941b8495b240a8d9f3de207cea36737385a7b3bf8e42b326056c151
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/25011319547ba53970bffc6577b7db08fa80a90a90044f9c9608a97f35b853e5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 152 SHA256 44333db415a2e6e5298a793cf029ceb70f96de95f7a168ad3c7fcde637d5d1ee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3239d5e5ff51515d6a011386efb19cbd33e6522877f384515dff05805a3d2a7f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 166 SHA256 545510e83c9f137abd0cdadc6cbf88ab7701633d89e4303345cb045e1b87320d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9c73c1c029bf7ed5d25166ace35484f30c2ae3e1ec54f78ce88f34efae912ccb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 169 SHA256 ac39ef70d05d0b5fc881dcc813a84d423722f038de14b84c7ceaa2bfd28657f3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/08a6f3c516eb96d70380c67349767e5b263ca9bd42b793efd912de491390e5c5.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 177 SHA256 fcfca1ddd61295985688e37383b663c8a2244d337b0f3ec392ddeda4a7537619
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4a66954f8d488d18da3840a5736e17672e404765bc0de010c2500788e1e4bd0a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 184 SHA256 3b46edb7e0b6c912dce723708e0e6ecc7c91548b3dc9af212698297a0b2ecb8c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bd7b7190c56bd5c0556d228c236d9a57f4d7fa2e69eb14849576027746ee1b28.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 199 SHA256 7adb8b5c793b0e307ddf31274c9d1be62ee90a0a929c05f85ab4d52f633b765b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d69e8a47af5cdf196dc9dda0cbb33ddd6646f509d8e9a38ef4def3cb27a32583.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 249 SHA256 d558f547bc8cd7fa7aa673bdc6279c0c70175b6d154c01addad0646ec9146f3b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d77675f31f653d7183c5ced0cfa2579323304e279491780f667718b60af6d86b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 254 SHA256 d51610784a30d74f6b99a1c956854bb7ee553dfa92d4b3e0f6d0dcd04f66d0c0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0a2663c7fc02d0540a30a1e4b8f311a5a98470160177c86f61563af0dc25be05.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 268 SHA256 86280a424e2d0fd2487d0c0600432d8ce0581890e242f8729927bef7a85930b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/20ff5c2d165f8a504633c4dc301ef16d551d7b257367328e68747275ce08c78b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 271 SHA256 41685dc6141f7541fe9d981bf865cc8291685ea85dc5806ab5584648fe886e5c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/42392d57a61b5d08b4c02bfc0457e0c70cde0a48b36c3aa2efd87ed300298c3e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 279 SHA256 9a63a132168640a80ae42cf54946e0f683e5231ed4ec79faa60a7528f154b2af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/31412351d9188c0268207e17d5fa6025fb3a74fa7b305862f858486194f6f566.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 286 SHA256 095a3cf85bd3845cdd86ec0c5ea488a6d1dd31046663f84cf49579e221fd099b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8c478b77798981c7ffb74c51ebf97e57c04392b3a8fc0367172d087a9288ed81.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 301 SHA256 27b5572dfd6afff60f48b7f47c8df3ab3774aed2bafec9db76ae597d8d981fc5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f17ae1ed3c4476fbf97f7f6d03046b97a502fe44089765ae73205f296ebcbfbf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 347 SHA256 818ce6972b8591b80d6c52694d18facc9ee962cc1e059383003862dbe3714c38
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a5d7765096ba8cb6552c9e83e08c53176cd7510620882dc49a953bb081c7225e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 354 SHA256 9c7b5506baf6a492cae41cdbefdf7a0d9ee9edb44c788a61c96b4985d207db01
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/00ed6115c2178f3b6a5ff5e6340bd9ebf98a827ba9ce81676848e5d7fba3ecdc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 369 SHA256 3a4bafa0f3e81932b99dd99b6380d14e95dab7bcbe0ae6f771f2c0166f84e3fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/68d53c2444f1aa503cea19c5cd64c73fd22b8e17f6e3a5a70a0af964f073555c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 377 SHA256 cca1fd5f596a9916dc6e8bfb1f08ba6463f56785e725c43f283fbd1139564e93
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/19497baa7525f50cfbfc851c31430204cdafdb19d1ff8d38260fc6d2d471abf0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 400 SHA256 a9bcd212e9e97a8fcb7ce9d3be686760e69ec5e657f2995fe25d3348f1752d45
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fa4362d3eb3908121f547622417947993cb2a10f4760e15088cb832579a6bc56.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 143 SHA256 876569296f520e9fdf6a427ab86093a1956ccb3fecfa441455a3ba224b748166
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cdac0a41c3c8a3694538d69e9a07c77301347a90361328c1515fed41a32cae86.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 150 SHA256 0278eabcc84c9d8ef71953c55ec68a44ba48f15c8bb89306eb86b752cd3794e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c077d8524747276af302121d4acb9588eb5a1a8bf628b11f50b82ec1805c24b9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 165 SHA256 f9f9b7a3b9b23cae1b45f02566692c11aa155229008d562a2c1b54d178d8430a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6b3d108d37fbb119762516c3c9d224a6a9fea0c1860dbb428d4d196c9e5934a1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 173 SHA256 7de5d5437676746538097f29fcd131e32cf4e04f4b09471bad7a3a6718abefc1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/67bd6b484116f77def9a04c4e7a9d97163aa5cfb560f6bf72910069a5c73b139.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 196 SHA256 efc70c2ecc1ccbfb61a6da74bf742289f31f77039871df96c1cd3f3c486f1935
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6d1494485ad3a1ce1e3b48c977fda09559a9cddf305f2d88dfa55f907e2615f0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 245 SHA256 34f8d8d162fb4cbf53d137488d7607ae890fb10ef5ade0813cfde8af7f2e3cef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b528f69e7bc4f575c27051d0bb93651433258f14f941db86e3be361e2dace03d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 252 SHA256 48d040d9e88b1f1d5eb3c419f0fe14d9ff4894ef72e4b4bd8f19de5a363658a4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4c5b47cf695c0076d96c2c0b35beb9fdba844deb2f622bd220570429262f2644.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 267 SHA256 62c947728caf92d1e0c9991eaeac85d31d55680b1eccc5a011959608b4311c9e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a6ee3e5f80fb1719169efcacf1823568b6393bad8bc53eaf08c3a80f82907cbe.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 275 SHA256 1bb733ea9483ce6a271193b956341b26d59d93b7d0cd18c17847cd554fe1adc9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6231f521a931a52af03fd44be62ff762c5bfb2e9b2365019b9893a178602e464.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 298 SHA256 83b3effe5dd652b0f90ba92cdff023ed5ffe8033e44082bee56e7de9fd623b7f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e8861ffb1f8ec0c43a8eabd0e13bcf6c164c0a00ebf5edbe1bcebefa456e4044.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 343 SHA256 b4dade9215ed8dc0daf7cecb790c5acca435c9756b16f07f9f3d1de023ecc8e0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0f605e12cee0294a87fc410f5167877add29b329cee36550fd1f1bb5d5fdb300.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 366 SHA256 923be6c89745cc6d74ef3d5136c77d54179683312bf7fd9f23defd915619a9da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e8a3a098ddf26d68e9979b62a14aea33c168725dae8c84f585c607e76a209648.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 376 SHA256 d1722e3299e0a731a7f3aeb88f4873e26881117f6d653fb71389403e49e922bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fa88206d94678ac9b3a0f432fba3c208e1d3d011facec5d2d870a8765560fbdf.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 399 SHA256 dca77189ea3b093752769d6d04a1f8ee04b9f58a58b34a3850c6060d42aa37ef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cf8e30cde1009bea01d4be57bb6bbe97e2ae4c290388c82e139fba84c4ad8749.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 139 SHA256 2af03556b39ed33198d26afb78f9ffd5add78c6f0e778db93cbd223965103e77
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fdccdfca883eec4d569d0a37d9a1e6a57689a6321a33567aa8bd96f8597771ae.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 162 SHA256 153988f269aa3539bb011325177c97ea3c60773a4a1655796c27354ce420ca4b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/29227c3159126d0ed620ce886856938cd08264418ad62ad743eafd4abd0a2493.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 172 SHA256 0325e1a3f14ce2c584a98abd9467252f3cd5a1c18a7b3ca9651405355d0b2637
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/36d61bacacef0f40e2ae70025c277e3725c746637ea01bf90286d4375574dffa.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 195 SHA256 873e20d9aab1361f5c2d3d498751b8948a1e78d8b37b539424fd5b2425d318be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/712659e44f9fa34c55161019c7f5b2642b1286a2847bdd8bf60d166ab0641ea8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 241 SHA256 f63cfb060ffa65ecbcf14d2b305f0c05bf8e5ec7de6fbae264704dac500a3d08
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4c1769d4907de83a518661550c9b09b84cc84e8e66589d81cfd7b98d0124059c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 264 SHA256 3d463f07d58b79b860126bbc5371c238ce97857850afa44307bbfb3be58c1290
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/604bb99807a79764d24d95b57b5ef2157c0adca90a7d0357e01f971edc47225b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 274 SHA256 b3ee17c4763a08c87b460a06c1d11fe318ac742bfbf9bf534f58690de5156418
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/61032ff58354af636aa5eeacab72e154444cc9720349d7b3cc945b493cea384b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 297 SHA256 f0c7dfbe7d06df82101055f8fd1fbb50e5e4c5603759fd8433743852a155b414
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f7ba93a7e54b9174fee1dcfc7aca05a062f252471942510334727cc0e3d2a399.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 342 SHA256 86aaeb0866033286393209f89377d2c441fad5f4ed8dd815d17b48328d5fbc4f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c22023a746789ee331c5bbcdb031fb905cd41246d8853e4979f6c9d83a4592a4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 365 SHA256 1d165362d21e99a5dcc9bb63f7560260aa89db67f05313daa723704f1bc94a8f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3fee16f0cd01a4ab93166273b8cf1745fc08ac2c5fa303dea4f0194893344135.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 138 SHA256 780c431b22f62270c3ffdb49d7f01db82c5dbe8015635e0f16f8ea2399ae1af6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d278b129080b02caadb531ef0ad30e4ac60f93dce7b9a3931f852b76d8a9cf4b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 161 SHA256 fde6760ff6861653e1e9dc9e1cafe3ae385f8a0323cc52a10db19022e56fd3bb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6d22433f7da14d3312fe8e99960e1e8d1c44bb1c2a76783201425a57d641465d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 240 SHA256 1649b52dfb3fe82fdfdc39935377ad8447d842c3a5121fc14e7bcc8f68d091b3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/883d60e616c8833ed754b02d05ac2dab078fda45ec771f8b14458fa2bac4be64.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 263 SHA256 d8c5d73fd53d18c40b41bd524870b0c81a6ce067ef6a11fa8ea84d8f9d1c6ff1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/da71e4ab7b7aa12f87df094fd9321739cc5373b010ef691bb7816697a53f569c.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/da71e4ab7b7aa12f87df094fd9321739cc5373b010ef691bb7816697a53f569c.hlsl"

#endif
#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 822 SHA256 95e694defa4c8ab22fbdd893e3d7c89be8ed27d0dd9505cde3c65aa65d389f36
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8a8f13a9dae93147a8d7227cd462e1d150b9f6b5ddc1177dbd29084e3133c4ee.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 846 SHA256 8f43e6fc13fecf63ea3043b49609ffedf204e81b279c6296ba91701ec47235c8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/35f024dd3fcb7b5034e3b3dfc836a923f85c01be72d5e635b79c88660b672182.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 678 SHA256 97a91d55189df8d8b1234e494587b06923e889bdbb1f90353db9c5fa0a6326ab
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/89d830749f59131454d42418f09ba424659b122f965cf590ca695ff7d1005b4a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 702 SHA256 5973d66063d085f0e422052de1e3df45c42e53d7efbb8259711b0b79a529868e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2a16d4e7c2afd874ac637e9564a81fa6803f7f69f760d52a186532fd509ae043.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 750 SHA256 cb86a06489b59c1cd087ba208559eb3fbbef57dece4a5c7254a59caeb7e6cc16
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c1c9add86371b409b672ded180b8f8897885be5466c6af79001d9980f1bd6590.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 774 SHA256 427f28c93d212b4385514405b124b4303212df9aaaf64f4721d425f40eb09ad3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fa2d4830a0dada5d1125154c6bb17da115a1433c9c7f8cb19b70a7b50937eb24.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 798 SHA256 06447f0c4e671035b330a9e40fd67bc09e0923459a88cc309f2ddb498d75fb57
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/068c76d255295d61edd18f41f30e93438080096cbc4c7177fd697a7737ac5767.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 809 SHA256 8cffb0a0aad9eae8bcd89eb0a7d113c9f4c1f8443a13982c4563f1f7382b66b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/40fc187b1322ce95acd40aaaf38b54f4c8093b6e8daef03c7c3cf1829211a3e7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 814 SHA256 7e1b040c0acad96a167a9a55c98446c3d383f85aef3e42f4d5c3b9aa6ecee438
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3a8127d14a54b488a9855c99db7245b30b163b6fc15541b2df074268765ee7cd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 818 SHA256 9dd1c9fe94e5b360949a16c2b11fe23712fcb0936035b38f4eb31e768e1e1954
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a24039d8e1524cdaca7cfddcb441893732c543bfec3e87ccf34edcf0f51e821d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 820 SHA256 f4956a712b4fe6ec1597cdf82938315cf1b52c412022fe0925b96954fd9099a4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3ed5450c7427938055ada862e89ac20e2df2501b1a35d0f41b03f5b8e026aa29.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 821 SHA256 47fae3932193277824c550ab2a036c74d3b31d77dbcd690a3dc76a0c8242cd84
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2a07ff5a3ab961885652878a0345dcf22c8fc2379a2c01b52cf7147965e401ba.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 833 SHA256 56a36a58408ed5d552af5d494cb74fd54f83356dd491bbf9a66896d25cd3702f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0cfac3542ac84bda7e01146920a4da821a2a65f31ac6bd3b201e82ebe7493275.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 838 SHA256 8bfbd42554996d2d3b4da48f9a8d120fa03b4715c91982ba61cd4161cbb6ea7d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b041ebc61068f7ad77d31e0060ec3997459f4e2ccba819e0f13ea32118d5ca7d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 842 SHA256 3cf1aa0d6797fa31a285e39461ed316ce4351ec719ddcbf7ca38b9c68682497b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c147305b019d831b6b1200ee3a053d446e68306048cef1a8c8df5ead0e4cffa4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 844 SHA256 ca095cfc81840ab57d776b78e25a98c24c36d66897a445048e0ae348781264c2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/98ef4ad044b802143e332b0dceaf0208f21439df2f2abee2162c9901e209df5b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 845 SHA256 532808d7633c3bfc1cfbac1bf2cf86eb7c13433df99a7b2ad1a4925c5d81921d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0d65f26a72b3598ad74d4d4c0cbf3044d7acce0b5e9db2ddaa4970ce859456fb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 606 SHA256 d17b52aa292e874f89db598750a73cecbab3c0c0374a9842b66d094b6f22db12
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2c3c97e9349f80c1368290e5c8ad7c3c681d14ce34aab67da70836ae45349342.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 630 SHA256 6ef02ff66139ff22db2f6aa3b0a30d285ecf4c3f068a3a6c759d8c2d111a9bdd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/03b7856e2c5742a56990f693d2e7a9092b71e2ba60fde0013c2587835f83df0a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 654 SHA256 8bdf7d62f7b928591ed9676bf9a75a02348ed2298a393ca5dcf56583298795b2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b8b051c59c71050be1bca7052e9d3d6f8c30ec85fa22ba08ee3544f492e75e20.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 665 SHA256 49bdb606e86ac8deb8f7a1a06f63233b393eca0a5b249db6a2646b64bf6fc835
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/16849c16b1ee719beabc1c20e2be62b4e108e41ad07b73bbd0252439fc03c173.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 670 SHA256 3090418b6ce2f3be7a8cb987635052e982adaa89575e110af7e5aad9283241c2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fafa790c04efc7fc3b0ad7f97eed726784f42c8ee3703e94d7d0dc32c8eddf20.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 674 SHA256 1c0cac42bbb5133c14b766c1178b4f9db0bf342575deaa35e9cccef132fa0dd0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c49729b82c42c52c35c74e8d9a95ce8439a306fdb775ca8cd22a22fc76632b0b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 676 SHA256 9ad1e6f7748d25da2ec0c8254a25fb4e4ac855d607025422e32f1cca700bdb4c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2f24cc797db3d43d71c17990729a9bebbc44f9c166b6fe2518f2f9c844069f85.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 677 SHA256 695ab9053e66e80c9c1729c250dcf574f3f2e8deec892a36f35c595cd7784bc3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bef096a52239d3cec784a2a3cb154d5c13c013ee49fd8fc32b698cd50d75f035.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 689 SHA256 13141d6e71b1ed4d8347146213e731d81363651dc00e81fbb42d1c33a55e3c56
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/516620eaa16a53886f98623cc0c5b150ee5954e8acbfa28ef6a54b326ffee490.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 694 SHA256 8dbfd5e79dd3660ec4c0716abfc16be342beb50bbe6fc193c1a033c239184ceb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b986c463b10e4074b32b80ef4503e3e3e01de9293c0603001495d584680a3106.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 698 SHA256 f72dbf857dc6e9c47c6bc10319aee89c58d22343e50b273de861ede11129f996
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0ade4318d71325b4679677747e0a8b02f70bcd38304ba818956b0a98b0061659.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 700 SHA256 28ce0b17d80d66d6dbf9c521295870cd243ef5e37ffb6b9e62786ecfabfc712d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/06494ade07ff76f816bcdefc4711b54fcd363a53c7f66fe6f9ce6a03cf1c5998.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 701 SHA256 6525494d0f8cff257f1eff7526ccdad486035926c0406cea68ebedbc6fb398b7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/43bccc1f54b173bea62840da8b9bbe2a91a1c70cffbbab51ae67f00f534cea99.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 726 SHA256 2ff8a3d3cf1cfe37880600a7dddae7e4258816e4108823e517108813960a8316
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9023d7e2431c86f0dd61145696ca905f91f36959c6a31f46cf60b4dedd7adebd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 737 SHA256 222fe1834527ae6b2b5bca93756e35abc7f5a3f184a939c3c7f0583597a6853a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7c1c13748235447b0f367105464b5a1db255010e07e2c56b4add1fe0a92a7b78.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 742 SHA256 108f152ecafa9bc172038fed0f20b85934020600b559d0e033460d8f21e4dafa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fe9126103a8774b8d395e36a4e1b1391bae24b80c10ceef2d67e4c3307b775a5.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 746 SHA256 2f60ce9eba899b343f3dc70db3250c734b9395c4a18cf05028d8383d2510dd99
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/96782337080882b890caf0aff18eab46c0a23aaf2caccf4c9436287d362796e2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 748 SHA256 c2989735cd3e595fe507a8a09f2a7c26080aa716bf9759d3734a385c2c383819
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/443995421bd3d67c7699d0d781c9961846a2efa2c0bc1c88751f07bef2b69929.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 749 SHA256 afb813d73977d88ca9bc4df8334f3cfaa0ac070af3db6f68eb5b7af9b94997ef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/51946cdb8611b0715441a38af7a878bfa45dc240fcf51e1ebf368e8aee4f377d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 761 SHA256 a4d0fabd26c317028747ad121717340597b240320929d833e7fb6e89512e61be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1a9b9def8ec1011c356a15fd88c47c90c4221a1dd90a2881a36eb3b818af4bff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 766 SHA256 ae993c81c75e3e46bf6b224e914dfbe99fb86c930da16cb6e20ff15bdaaba03d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0b984b6a2b75019b586bf31f3bab387cace4d616593db7f22bcd3fed7d218466.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 770 SHA256 4c55a418c770befd12d0733c64c84a623612a6895238bc8b58f17af792f16a53
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e5fb64ebe2de99d5cbb68b3936bb9babb9b0cc0af1c4c42c107a4821ad453755.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 772 SHA256 590b7076bfb14ec04f11ad55a84f821d757120575143f404dd58413d1b8132c7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/18fbbab1fa6d657ae56e20293e2a81bcce264da830310f44f0894540211dc6c9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 773 SHA256 e9e75570193400dab8a15fedf2248c4f2c5edb3290c52f30d767e6733431d4e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/067f870f8003ba3248dad7a25c2817bec928412f7d856fadeae6d5aca6dc23df.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 785 SHA256 891ac9426517b730f3e8ce4b1914cc301198f70f3ad0f347222f122e4575b75f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e6bc8a7f1d8f4f4f5f57f98c8c7ac3ed0c3c0ede451c6e5749e0759d503b7ec6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 790 SHA256 e38beac9320738cce4ef82ef5cfa3e6c7b2709335b9c83b53bde46e89898e4ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bc8a79e12476519976e5f94f3edaaaaf477cc1f9cb0535b13e38a712f90b8c2b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 794 SHA256 29bae4675322a743b9f10c151245008927968bf3f8c525dc92cdcbc412480d12
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0a41bfa256a80fe621098daa39cca301c61042e9141672eea49a47e1c752f8de.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 796 SHA256 13a88c5ce379cfd076949a0ef7aa49d9f1511389eefd48f7271873c733b83c24
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4454914a0b89a7e947e50496089e13d60a38f889b191db2eb4228df6032343cc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 797 SHA256 660f4045fdfd3fa2f2ab65d0cc5dc5b61599c5f9be6525522fe31737e2cea1e6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0f8face8321b901b45624bcd258b22272358b024ef9b13b220832e2c3ac9edbc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 805 SHA256 d44c1cfd20ac2f3c1e2eecfd43eb95c7652b4032908abd79d22358c4ec75fecb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9dba84f03af1add66eedc190da54989dc0e40e72d9904552115fef6d0272915f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 808 SHA256 af5642cc37c71ef7a6feb4cffc17cb1754730d6f52428dc95ff168e57172b42a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/81e7cba11fc5bbb96af8bc2e133960f6931bf84bcbf25998cf030218b7d8bf30.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 812 SHA256 1e5ff9b3105714efb208ce58211ade531be6ca02cb356d23df7d15f36aedd63a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/578a71145a279d9a776feb1cffba8461ef37ad922ddfda5b7ee7b9cc9550783e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 813 SHA256 55b9a69a181d9eafe960a65840e1be9a28a1de9f23ae8aeb71638e52e9d80751
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/88561ff25b35e1c98a650f7faf490e8b1c2a21bed8923bf94b9d05fe631afc30.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 816 SHA256 ffd1a62dc69abc121af68a055bd505374545707cc6f8a4144b47c4a569bf6dda
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/64b1325a3d0acdaf820db0845274e4bc189fe23403eada05a5bf6d018e4fb2b1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 817 SHA256 f97bc1d4c35c72c85ed34fb91981512d7e941ee772c80d4d0a0886373e06f558
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/57053d5dede27f28d69ba8e6e9912b71b0d352a62c5ddacab3a31974376d23aa.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 819 SHA256 16cba5e8fc33b315934a2b54de27ab674b48aaeb4cca005d2834cf29d2b242a1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7fec4c7fd3245d002abc7666c3a75911f01fdbd9bf28094f567ef53590209c62.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 829 SHA256 e0a67ee054b11d202ed4fe645247df954c6cdc143b48e00e24e4dc59a1a1eea7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e20b369aeb76544b769a27b4eaee47327dc57b84189677c8e0240f5b8612cb97.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 832 SHA256 e30bf5cf9d912c6255b1d4108a2985f8cdb4e67bd768d9e3da1b7921ce4d602f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2054b50f57de21e2300281e736ff702795f86c3fe71c09a21f1692866810d364.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 836 SHA256 78862d6136a42e7971d0a159a4ddb820078ec3b63adfebe97c9868d72f2ba236
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/85f5153eb202ae129f730d835669d1c3ea0329ffef5725d0b9fd5b2a95986aca.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 837 SHA256 b0b45d1588e551921bc5a7b2067a4725d4408edaa8a08aa88a27709e5135724f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9ea3116179183e2804cc18c04f137cca83c93c80e5558bd6f47b08bb17858c3e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 840 SHA256 dbc0ee7e61d14c8c580992087463b8528065ba678ace07f360b5f67e3de531ce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/62a35feff9d57128800587936bb1e128c9bf6860d74d1108112a4fb717ba92be.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 841 SHA256 eb9c56c33435ebacf505b9b63840c455fa05e69249252a8680a5ba7d8a2a4a57
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2c207457a17602382c8ab2594ec71d49ebff09ad0d2f27e50516ac4f4560b8d3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 843 SHA256 9f58b36d0cc5fdbdc420a7748d831efd82b6dcbf3df99113552edd70f7622f30
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f9720a5d13d7ee4c0a06819d3a43f567d833c2457cb8033c78d41c2a77978356.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 582 SHA256 d9a0969d92249b067214231a63c3232415ffc91fdd7e1e7094bda48f2f023c6c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6f2cb5f0a373d4348d90d35bd2d8166c49d224fc3db72e1afe0f97ddfb36dede.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 593 SHA256 fad2366bbd60b3487b3126b72caaeab6710dca4952ce883a6026a9ee70c8b28d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3ce7f7ecfc0c458121890e707d4d30255ebc340e6eed84cbca05a5647c08dc1e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 598 SHA256 d9a9a4228d6d23d71db540339238022865430c94a459c0903997d3dd36133a38
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/755e88fd50de4234ed8ac11fda6fd1cb20b82d3a1e0f44c409298c0a7addde72.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 602 SHA256 9834a49b7f20b51b239a34d2cb22f98bc707f66e1097e29fd4825eeb443c1a4b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7b8144a47f86c43253dee7a9b92168636d705bdc52d73c7c2611b4ab38dd8e3b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 604 SHA256 6d84fe65601f87c6b882a99115d45e437425c3f858b2a6e607f5bd4828d478bb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9b13af983f41d970706a8438490b0f685f3a5d6373e22fb023f3336094652c61.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 605 SHA256 d756b545acc314f26276d4b043f7f4dcbcfcb0e4412d90daa154c9d36d9b5f79
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/07d6b9d2c7ef342fc93de68f7200af620a6bd071d831b014dea9d4c55ae26b45.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 617 SHA256 eb8d9286fbe0d29e1497241747080f1eab463077d6bc397d1d1eecbf9ef9bfdb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a27b4cb6d2d0ea69640c9381de38988a5af090fe4e95c288322e6a20c817a9df.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 622 SHA256 54d646c7be7c60c63f9251371c243c5d6095b125dd2a58cf770c7ecd8840d8a0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0849c05f4e0cbf2dbda4ce1719a5ddfd52ddf5cf1ffa9b2ddd1d815844a01ce1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 626 SHA256 f8ed702fcdf33f83abed33852e6745855de820c19c53662007ff948b56233fa2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b11a6b6f2d96016dd85e09e5af2ec4fcec9fabb0898e1b93abbf5fd0f1450181.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 628 SHA256 cc5c42dcfd971a65d07e46fb126d76a1a76d98775a47c077929c5f066da0882c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/25cf7cd9de27982faa21feca5ce2f20d5a7ef8969dedfe2f03e8f26afd788c9a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 629 SHA256 39d47afdf27759fa5d303bb50c7abacedbfe04fac7bcb78ad3c8835c55217690
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/75a34b9394762b2b19c1311f4f20deadbd1c3920dbc4c95447a10a16dd83a0c0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 641 SHA256 2290cd5f825db53722cb85fb617f559440386f7c6af5036da0e033a084b54b30
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4161237b729ab5eca8355f8305803f031108ebd232df94b4da48d228ba055788.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 646 SHA256 84d872f262fac9516eb6cdd10bd90c3c41e5e10b3c9fc2c67175253d857aa8e5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bfb800cef6c028277b2aea351075524bad53b84b48bb08b1dc03b629edacc2f3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 650 SHA256 86265373af44a538e98281df0e24c442e51992851f3b153be22383fdfb94c003
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/46247364ee205e4890f2a9f519131045e6189df0f2e67a4c4ce1de231bf06f8a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 652 SHA256 52f1c7665627b4f821028ed5009767ef3a3a7ad35e32151e6ae358da0b5dfdb6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/161430e59e2301a0e26118fdbe7437b4d4d07f78134173035ffeba2417a3b857.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 653 SHA256 8562e9ece467294497cf37e6322ea9c74640495a88efc64d15fc1a8a0d7c5f9f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ac8860c9d7fe6fc30be1c98bebd5bceaf804bf1de4b35822f806322bc6b3efae.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 661 SHA256 5946d9eca026af0a3cc018b3b9d8353ec46cf8a1e24cff9734a62006bf053623
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d7569175887371ed42719be5fb0d018427672909017359f8ba6a3069aa265fe0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 664 SHA256 b7be988ca0f2a611ccd5abadf572a4e22ee6fa457be16d4cd6ff21f9e38fb356
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/aea0f946d94f2bf3139122db6512fbe5ca4a79131c1193f09692c1c028da26e9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 668 SHA256 66fa891115762b14d11dbaee60afbe4dee0274383e695b54f81fdc34fd0e1064
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c82c9383f82a5a992fbad91fc347194305fd341adb154722f548d2e5918b056e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 669 SHA256 3388c5439f1b1adf23bfbe1b4269350760ae73630803faee6e4ddfed9def8869
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8901b6b33b5b875bbe1cb0e8df3523b6f3c30e8267714483074ffab54e5194a2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 672 SHA256 374782bea24fa977dbef6062ae19953b5d7f2063c28c0e3f456614504a8dc633
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cb0c5486c538bcf00127097df622414e42c3c10f887f1f2b87a7207c4d7a2482.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 673 SHA256 cb22553e756ec28c6a4302d2085f29e491da88cb18863421049bf8c1761a72e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/adbcceb943e5529d8fcf961a7bf91c77ebd5d66652a47417d7c3c0a330c9e87a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 675 SHA256 635ddb1662f9883cfa54977569a46461a713a6be1bde5f68106aeae242db39f3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/12c7e23ab9bda7a1c2cc1a9033e0f09ff6bbb2ea671f9a51c6feaaad9afdfd48.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 685 SHA256 703a48d4bbd4284d68c54a1bbb1489d41b972997606cf2adb8dd7a3224deb7d9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/980b5cf5ba56ff83a0cc2517170f75d2f0ffc8d98274613db8dd2fbdded56a41.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 688 SHA256 efe7c48395ba1a136f8358c8b7a5fda6761a8abbf9bb32bbdf11dd9e3f16a621
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6f80558e60e179fdf6a79d1e2911211f95428152f097992f0f291d5a139ff8a2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 692 SHA256 5db76682e960a8a9609e85b48c88a752b97ff19ace7ca682cfeff961eb306ba4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2d53020fd9ef0ef40ef8bfd134ed75e03da463855dd6f4508639b1229079d07b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 693 SHA256 6e4d9bc050e49b02f2728100f6526d4a81c0e581fef2f54bf811c9915dd8c2dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/52378a5c39d1aa449ea3fcdaea5fa272978ca61adc8718ab90f380a4b9c152fa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 696 SHA256 8611d32b612508f715a0813797b53236e70023e7df630932ad8d5361dd17462a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2fbd24e2958dbe2314a8ac91d969266bd27873a8933fe2a0957ed8b263090b77.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 697 SHA256 dc2176db4adb22431108e19cc7a784e2c28d9a2018ed58be27894aae005322d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4317ed0f63360484c50edc715bd0f464fc2fec2ba2f1d6e692e24a8d568ed0f2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 699 SHA256 f11649a08add843028252b21099901e6dbd25ec7f04af1acd35068ee35ead608
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/29673e374d5bbe4a7ee14bb1fe2d7a8fd936ddf026b2ab99a539867575b30526.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 713 SHA256 908a80e0881fa4ec4d58e909f5a91def96d6a98b07fece7f3a8f756fed0ea1c2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/de2f27b6e3e462c43ea7dc6f4c44c0873087abe68957a70933734d40cc66feb7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 718 SHA256 a71268fc9d3ab84c7a39e9f60e5a7d9275de59b167d21b577d49c6707568adf1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fd951975666b95792fdb37cbf498f401d254c81bf8ce252eb697458af8b318a3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 722 SHA256 c0a74a3afa0fac3bd95134dc113fba15f47ad1342ca28131ac6c106fda51418d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1919385c6de6bc844b1f9d37f00ebee5c68478e0317e23c569dbe3b350de9358.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 724 SHA256 e2cfd9bc6981fc2ecf898fe2f7614d7fca26b13fd0de7eb9280ada08caa4a718
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9e4e49e38ac64b20efeb266702527eb1df285f809de9d346282371e884e371b2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 725 SHA256 8432e1bcfb4c7fd61d6b89c5e467b1d39174682d044adf34cc4b5defaebda977
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e096766a9b43081c563f599926044d9e20301c952f8ee32a4e15fceb1c706cc1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 733 SHA256 0125b93e91a5be8ecb6d52d2fc4bb5be6145bf45711dba2a1fca3f1fa8f7f717
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/33300423b38f08914d9c8812611614243e5c192c983649956774c09c2e207631.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 736 SHA256 c2b49df7bd402f4f9def92e46c20320f71cdb8153fe8eedd40eade15b41e4844
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/724a78a91ced24e08f3aa7d8618f18e51c38dcebc8390e00d66a8d65da98673a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 740 SHA256 7fafcdf74f9172bac4724bd74b99d8e69db2b6cda338d2b031862c1341e0c02f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/299b37e6cc4e6d2e5297dc1220541aebd57ca22ab0fa566ee8212e77afa18d6b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 741 SHA256 0167b3c2bafa5508359682bcd0dd20e2f3306e11fcec22b17711ab8ae6f3829c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f1a9f1f692057688b457df4903badb7c1518f5d05449ef837029022b51a53f5d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 744 SHA256 a71be0709b55a2f3af47af6cb7dbc9f1ffb3f6c7045eec22795a991201f0746d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/336e95e67b195d125dc7030535271f32ba9b72dc2858087e585caa53bac101fc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 745 SHA256 2ac6369411568bef6fae5b685dfefa68d84f1506323dc420b9f0732c22679811
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5d7fabf76525be2c29b0a4ef81dc24033dc928e30e9acdf6295c8cdd037ebb90.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 747 SHA256 6ac6dfb9a08a27f1ea1091348a090b7678c61b0d4a21dd2b89f8e70abea61eff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2ccaff8f0cc8a1895907d88e7dc109b3171c8790f2eac9236743ef887f2ab277.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 757 SHA256 8800e73c4e944699cf9499676e7f2263265d39cebc2c981672eec3a1104b9f46
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/49e19aeccfc4222d0f487377e69f353261efd3967bf4f04ea7bc59a23098a45f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 760 SHA256 6db5bdc4cdb24d11ae93684552acfa5a51187e39ea59c9bae7d0abe784df7a54
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/34a6bccece1afc5f7664ff2b1517dd63d0f9b217186078b3f60fd50401d21c0c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 764 SHA256 36e716d725afb6d3e1348823c8ee24778c10fb91b93bf42ee1e28c3a006257a6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c70a1e67c58ab9b76ad787cb724d981af2cc708b2566e23d4c22cf727133a2c3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 765 SHA256 139378efc63b8cb4627f0b8cf9ea30e62815def343521bdd8131753d53dcf5ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1af14362dcc0c85645eac162a4634a2aafafa487a5d3caaadf8f48a5875becd9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 768 SHA256 8663cf18648b44c56c2726cb54914a06ff44204c08ad04ed6c2fe9c6754e7501
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/80bc206da4fb6c0b5c419b75e9530b50d476c217d5b7f8ff3d99f1cf106e9fdc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 769 SHA256 2427fdb3bdf3d7aace164bcbdcd4aa04d68312f853dc2d23a0bb48a7589bb7b8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ddfeeddc2ebce016edf729cdc6417dda96ae43077c439c51333cc51f9136938a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 771 SHA256 50029cf084eb3b2ccf772cf0e0cc0dd834ce27e3b94be4a41471afa48a765068
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/aff873f059532ca45d2d6fe9ed5121cb21dd4bdaf8b95cf7c679f33cb6cd104f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 781 SHA256 71ca90c2a13ebba6cc76268e4564dc9ec0751b1bca677cb2f1baee83310f86e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3a20fcb05edf9a242d33228338b411bdcf313f7408fa4c92155195b2c509e7b7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 783 SHA256 5ea7a4d2259a278f7e93371a0d7f8d9df122232fe1b5ff3b6c3c83b46168417b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/90fab03a823ba9abae909585df229576cb696ec1af5770536b19796aa43d5a43.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 784 SHA256 d09a926bf10670704dfcfcf77fc0d304d7fd086167cbc3105c5573857851ebc1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b803eab7ef71d501e0251080fe10c45fa837053a96d94da3480d55f36ee7274c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 788 SHA256 effe8c52392c40b53dd7e6c824d8f3a36e71fe19bc465ce8f6fb9ece6d02dbf0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/717e8bcb69c279a572ab512e20e46ecfbf1c3c444cca5cbc3d2b3526272f28ea.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 789 SHA256 1e95b985f84f43f9c52bf0b86d9b97dd39d3e82f8d599c63d472e38b0b4cb4ee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6976dea7ea14951f83dd52c2371c4a9779de6761e322b03a3f8d524d1eb50e76.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 792 SHA256 ce492db7078b46cae3a2af6440c84a6bb570430c431d60312ef102b64c5a177c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f21d0861f4f5e0ec6c8aefcdc8a73a8df351d1ea62844dc90b2699072429afbe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 793 SHA256 bd66f4f92f1add681573f088c276d3aa933b3a98338021759b53d28ea2b25ab7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d6b55a3b5fa71edcb9840319cc604661194c98eba1935db21ab44ab6a184606f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 795 SHA256 d81e46ac7628a07891d02a01c07b688bd8a73b4eb26abd1448e8f40e3a62db80
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7193b97e437fb8322e74a34470358de12d76d41abca1d2d8a694fa8b280fbf65.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 801 SHA256 a468401d5ca6497ad84680411d6e64bd985dd23a2b3d30bd66ad4e21725685eb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3f176430e8b5b24eae1e405c41229e7195d3438d2f6092463b1414753162c544.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 803 SHA256 984470c88abd5fffec680da0f7740177327f4bd735542bc6f3c48aedaeb42931
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a137123a4074a0a1cb11cb908f852c44bc16605fdbc8fcf1f2e2c971eb63700a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 804 SHA256 db7757047dca05fa1965327d7c521e7d90cdce4103a61c53b60c057c6ad1a055
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1f2900c366655b1f961cf56114d6e3399716f46ec9cea5efb2ea9bb4958b8dde.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 811 SHA256 64e1a50e0482292bcfff3531866a81f89bd49ce53c171901aaf57011f9da1f59
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7cce76e25277fb111e9fb3d7646acd423ad0b1defa4d8c13b7edb6eb1c9c5d2c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 815 SHA256 5502b21a389773a413e1c81eceb42a1dfe61c59edf0fd171010bf30936a0f08f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e83485a97d31989c1d6a2344cdf9eb65ecee04ddd860718d37ce4a6dcf997ef5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 825 SHA256 4f4054dd8b081b1403b53d1100d8825578226d1d29e5d67789a695b37c956977
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f09e42acbc821105458c98c9d3500e69984c408cf9119fa5dddb00ec80fb3761.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 827 SHA256 7888f98e56ed8424baf789fcdcf224ce0f53c96eb106b7e70a3ea43aa8c3ccf0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8c79af346b86c05edfeee037f45849391ab608830516a17ed32112eed65bb3bc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 828 SHA256 402698183f13e9dc132ec3aea77663f3ac14c3f6f200597dd450d1011a1c741b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a6f3536523a0d7a98d002c1613e479fc3f319ecf0857b3b1933151aeba43f19c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 835 SHA256 7c1eb190bd01b606c0d1b8d25169adc1d5999517c2f6d6a2291feb3e9856f378
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f45a980086eef35cb87ec3564d0ff5e9e5850c9c1156a4e97303f8add760a590.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 839 SHA256 f02e86fddf3df37c86e7c6b82dcdc3d85f89607c47d218156779b1cf8b9261da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f8022791e0beb45f418e0825e11569bc036d883cfb8823c7b1b39c7d803d4d7c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 569 SHA256 f428904dd8cc1fdd74db73e3dd3ffedd44cef193d2187fce8c4ef262dd5e2a66
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8154edb62386aa90466998587d33d8ca1ffda60c46e15f18164d9c46c1adb858.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 574 SHA256 4728bdaeb97adc14a685a51ca3358b0e14b2276df628d3b7dae9f93cd9389fd1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/dc30b422c05a9b0db53b9469f88fc721eb36b3aa3d1faf6f03a2ff89fa55e99e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 578 SHA256 9f5c911eb47c26000eaf07e7f304c552001c575a0e46bb8eb9e6b7ff2e4c0a68
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/318ced761cde1325485bf91998ecbc6e4614cc5b2e9604b125fad5b759cb220f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 580 SHA256 3ec4abe6999718cd7b70687175e140a2789a0d50cb8cc094fa00bbe1e16d08ea
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/14b2788d16dbd742e4c03572959bb4590930090143ec9657688c142f9c3d5839.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 581 SHA256 f57555d8a0b34be383b261707a08e165abe3e35c1e5310b281fa97d3e77bc228
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/898434f61bac807ddae7e52651aab14280f64057ff5ac73d9aef3039dbb95835.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 589 SHA256 8fa575f2af211e82d4e3469811b6310731e34f5230e3779bda6d1b41b0a0e06a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4d176f71c11378a3e21e17a5a8148e40261f9b59e0d89691c4b9f190065e64ff.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 592 SHA256 d8292cefc42a8acbe8d42b7e0a729be2207fa3002206acc16ea240f34f7ef15a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f5b617dca1a1204a2e67e313a8f25977c1e89d9c61fffc524eb76158aff5089b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 596 SHA256 6ede935bf5ff5f888d570918b72fccab3dabee1cdf3a9a7eb444c285ee776bfb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5a60d17edbfa507b28906d5cf915b6b8daa4096bf6a169ef08808da90bfe70e3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 597 SHA256 237e12170925bd211bb4c8c7c81b5213a4dd3420571f202e16aa4a1839de01c7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/863bd068eaf755787740e7db26b34203955addf7acf608b9aaee6505841eddb0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 600 SHA256 a8d22b742047befb5aa2a56e24809f75a75432f3daab5b6c5b4c16f1311232cd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5acdcd35c15018589489bc7676e774a4efce965329cae5d5bff3d21a71be0631.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 601 SHA256 5e88167d470c8874a8e0657c8d708915baace9737b434b824b0b9d180ff241e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4de209f0079e748033f4423aa593d274ffe381cbc0e9597e268049c6afdfd924.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 603 SHA256 f6240627bc22759d59c2f083af50b6bc2e7d29b8b30a948f5b1065b03ccc75de
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9db6c0c0f6c11956263d4f2b363ef360bd94cfcb3789432774e01778e3359f7c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 613 SHA256 c56fa13507cd6c148407709f5eadc80abd8e3d4742913eb9f974ab0fa10bad95
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/534736dc90b0fecfe9ebed0b30a6903d1f8d840a07a1523af9f91d82d6bc5fce.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 616 SHA256 43692b3e0fa281572f8b9ae7744e4cdf7ce21bc551e0660006e8e749b7596733
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f9ae0629f2fbd210fd8b106c2daeec18ab9141b5ce434a7479dc853ca290fc32.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 620 SHA256 5bc794a685199cf50e2051321f556b1ced4dda56ff55dd93ae663322ec14a62c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/884cf84960b16bcb4c929013be063f1eb79c1b705da1043e2c6ecadd7a06bd37.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 621 SHA256 b2b5d00c43c9e8acfa5d13f31fc1579d2ab5ce0c7b1c90a23f9e8703e06c2921
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/014e76baa25f2eb617b9d54038f6552f0a480bba27431b0102f73bc4e6ff31dd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 624 SHA256 ff40708d353cc198efa81dbd43cbbe0d0ea7756b7e199b2b5fdd57e4b473e3b7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/924e2ee82a885267cbb7eb47ad35ca64832dd441cd679c981ed69dbdb49ee089.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 625 SHA256 5da48bce66fd0347e7a459af5f6cca2f08fc90ec325e6163f8c00b3fd4b4ad43
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/384cd8a53fa58b667a3a37ee76e8b845f72161962002ccd5ccf2b75721fa3818.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 627 SHA256 6afe6814cf6720c6a6be35dee8de11b92e7ec09c73395152935cb34b4f402ec6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/15fc6247c2188942f5c284982ff96d5bd96ddec89c47335ab4cb4508555070bc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 637 SHA256 76e00c53ae963208a9a6deefcfadb7d1ee8e500e3afc35e7046f8daf61c45a65
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/febaabf8c546f5b6ea5c42b166dc892e296ff7457a735b0f79843bc2850fb50d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 640 SHA256 3a9f4c7a290f660acec340745c3afae894fbde1427fe75f84fe0b9d2878f42de
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e0c28e0f7f7cf779aae4ce036d23ab6c16702168196acc95a5fa37b7119579c9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 644 SHA256 cbc780d7da2247c3e18eb13848ae8373005fd0a6a84b16e5cdce95a8dc014ffb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f452399ee58df86a0e91ee32af3da7cec99dbcac247516d59dc8d34a00f2dca6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 645 SHA256 fcb15dd519a0f33b7079ad354a4cd4e940c8f3045e0ee43e2a19208db174f509
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0cd31ed789e5630429d90db1bf4c8735a42add6aac3a497c8df704e4a39aac08.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 648 SHA256 77900dde8e9797bf170c1fd271da5d9973aa81930b25293fc48020e7572e8257
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0c0db7f58bb6ca81fda226fd707b0f7f6c81b243b793f546a9354af96e746c9e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 649 SHA256 0d17f40535b29609cd8e8becf735e124079d1028c7ae84ae69439205cd085fee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a589f0f90d81f4d5e996e020cfb67463f24285aef92e7aef470bfe58cf530ecf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 651 SHA256 c798373fcde252b6530f33b39d85b9bbff1f6544b68335de7a6371998adc9856
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b1ae49147f815fd3faba0b822afec961264cb3e0237cafbaa716e22797df50e0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 657 SHA256 b1bccba715d1c206d50abd1f44d5da0265a02d7f2812e52ded0747f77217e456
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/868a1c38ecf04d048e249ee10b7e50c98b4b5d19077c8526f5e6837659c0351f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 659 SHA256 e6d3681c6740367f2b10e030605a50f46eb4ee6af10dd119f2836ac8fc807f17
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3ec99fb8fabff56f4110e974b67b1be7edb645de135034feb09ff45aee8f07cd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 660 SHA256 31048d6c19639d5c8b38b58b1757db4d18024cd3029cb7cf4fde331583599a48
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8e5c298c8b8aa995ce894529c5a6b324c249944ab88722443bb8f3a46ba1807a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 667 SHA256 8c19754f2ad74ccb122cfcaa470388c8825adc0f181742158ea4d062a7506f77
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/725c8e4f8331bb10751d5fb4488ead3e51ab4685939ed5c9a311741c54edf759.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 671 SHA256 a0cddc4fd7b0f2be593cde3a9c33b549db0c5106deefe24d028c7129057b3f68
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/02861e4ded5eca53cf3c9f9ad4c5998dd0dcc3130a96a989023dba9dbd128761.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 681 SHA256 64efafb52af3f6b38806621e48969f967580ee72f13616e7359c3828c7c3537a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e306d097b00780941b61ad15f5676881cb0106e487973e660b7fe5240d6a3363.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 683 SHA256 5afff8eef12cba8ac4227b52011e5286a9e6b39096d34c6a65f1c4c58ae935b3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f1f80137bf7a9275a7f501ca16a156a58719c96e4e968ec4490ed07794e9bc63.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 684 SHA256 43d5a02f32ec788762ca186b002f1b402e6a81c52cf6b4f9de43dd30efb3e3a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fb675c9ceb06b0d20de6c2803304813dfc29736d8281c1aae6f61a4542aa3d2f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 691 SHA256 e3dc1a92f9746d1fe31cf883d235e4dc093c4dd651a07dd93e7d73f19f4e3d87
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/dabc239031c1ae9a7bd87153088717aa7089992acc9c73fdb9a66be25f572d86.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 695 SHA256 305e57f313a14900bc41502c5ebf4b354025f501b5dee43f04fed8481f38a79a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b69c5d8399cbac22caa4290631c01f5cfbcfd85a8ff2e12fb1966c673893d0e5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 709 SHA256 f164ca7327fa53e8a454dade9cbfb1f08fed70b8d94ca651834d1613fc051327
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/02f3715340bae53f6923db7fc690e69b11b87cd068a9aeb652237119e9ce09fe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 712 SHA256 45b5c2ca313acf7b46f2aba8c1bdf20d47507991caf46c66c3cfe7e4d07bacc1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f2172cfb5dfda4f33e9d079725ffe0e4426e49867b9855aa378e5c773fdca04f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 716 SHA256 4a58872480e48bed23ca3137873b45bcd3cc3cdd70fde92734261bf6fea3b2cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4ca07ea357e2a1140b5bcc759cf1638f9de6db519a8848d145b14754a5903acd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 717 SHA256 7de0eea0e223472c107790208d9fdf12b4ca40c6ace182b14258992fedefca35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/313c52bf1abfeb8ae039258e5a23c6bb66f79ca0bf911945c74439bfb267489f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 720 SHA256 c2968f8fef40522bcc0e8670cfde24bd0dec5b5e3dbdcd592c081f4e1f46109f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5aa077f2a1d7e12eaaf6c5c2d8b9039e0537bed9b2ff92be1f703cb128a955ae.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 721 SHA256 b6964629a230e7907ed549afb266d152c00790c22dbf9d97230a0e404676b3a8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0489bddce587f7b50ae6b6a58f4485dd69bb37beb94a5864c1bac2625952b40e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 723 SHA256 94a810a0d61b38dbebe0b27d978a094ce2350dd4c5610d979ee4add3115025ce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1cbae403b518a3b79f86984fa93ffafedd1aa254a4b12d5fd242c73836cf6c83.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 729 SHA256 1ad4b9fa16fd9553d9c0a1c7bb3d4ad49c4df562702360ebecf054675d71cd53
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/92bfbbf465d27c7e9e209e2e8148f9f5338dfeb208123283132ea7dcc0e66411.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 731 SHA256 b98bd370038e041e8eae9349efb762f769cdaa789684a5fde49a8286cab5f8cd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a075f71b9b1242607c730be74a8c08b5767aaa94e807df6c7c9994b7ce24a297.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 732 SHA256 af85a03a92faa40928f14fc2003f4c14d6a2d08adfaeb2b7828285741261381f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d53fc46c10e3ee164211cfd7ab70d37f8b6f1bcc5e8d194f6c286eb4b8344971.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 739 SHA256 a159aced08d6f8032b5c82eaab14eef08f2a14b049c3b6dafb7c2217c2662adc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/aae540cd1a33e86d744828a0b5ed6b2619fc9a19c5e405f5b0c9524c6a867f2e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 743 SHA256 523cc0a1bbb857b130766b380c29889833342c993315c3003470b6702ce7e3e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1cfe9138999cd87816dac14c8db6dfdcc24aa3abc54b653b8d7a3fd7a9fa42cd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 753 SHA256 34449893e9a6966d53e09cfee8d14b2a66657b4fe672622710c4a04aa6b858b9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c6adbe34757a34d4eaf3751dc977eb77a3c2e63893dea060313de493657cae7f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 755 SHA256 2320fde2bf0f44fdaadbd6dd83f916c33cfcb3b4b95631c27797cf769ceacb0d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/69924884d965e96805f13eb4bb95d4d0c402eb234a6aec02f0c737dcc05bb84d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 756 SHA256 22c4505675be071fdcf8c6e6d52d3ca080155bad8f216f709227a3f835ed2ddf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/28099fbe25049d413c1b598944704409700064780377b2ce64bc75eb4913845d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 763 SHA256 9806bceb0e2814710d993a0e6ac5f85185b10c76f3c929f4f827664bd39d017a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/741c62b2765778d680b8ea96fcc521f7c93ec680de9bb90861de6919045cfcaf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 767 SHA256 8a834457d89339d7b93d491493b9e89b01921c3250dd7c26ac659a3bbe30a1b3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a90194986f1184567f0e9081f0e3418aa5eb684332acb8e540395e978ed5fb52.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 777 SHA256 bb5bde47f23d9c858f49b1f46289462a599484c88b32e9a2bc94ac5d17ee91e8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/faea38406b20dec8cb154fcdaacaa4a88070462850628c833e4ba90bf963a390.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 779 SHA256 958d55c3e94b9078328535cb48409d1da0bcc8ca494a3f3597bd780daccb273d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/45c205e23f32092868c4fd168c787233a99e587f0b4c420f93697822f51e47fe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 780 SHA256 5d455e8100233dbb53b8cf1728c7c8352bb4915a16a5ab3d4cac0682b95b987e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ab3fa5f0d93b8b0e1c9c1e91a2e14cda0664e52cb54d822f2079f971b393b0a7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 787 SHA256 dc56278c1eac3c7d20d1e5ae7e9e4ce3182041e36819d4ca7e5fa3fc4cba6657
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/99eb49b31502d94c93fc700d06813bc250545b9111ed454be1b6afc1683f1e6e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 791 SHA256 f52902e4dfcc82c22b1b43aed784e6001ff7254b2f59a4e77a34ea48a7bb0f85
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/38ac89f7fc41ac52b975dec20133c99ac0c9620376dbb97bd91d4c0f09f2bb3a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 800 SHA256 cec346cf057c24670781834d1f979dc3f1253781f0313578726a1986c507e3ab
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/84f2ecc7c0c3d306c7956f430fdbf09e5ebd93e8e1da8083765d07f0dff05cb3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 802 SHA256 332b916ac79017bbd6c4e9aed97ff1597ac667b5aad9aec7c2877c29b3c537e8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/29e35dcb43a21425c09b4d83257db2fc79e3d89b469a54e1fc776601124e6810.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 810 SHA256 7f3df0620bfb0b66838fe4905ff0df4a9241db472e70dd69d838e4bb4e84ad82
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8d2223572cccfec1ea5eb5b93341eeb229fef94746d67c781632c7967d05638b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 824 SHA256 d3aac3190e8f0ed2e12ed02a19785dbf14d8b7dcfb601176f198208683c77e5b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1eb8390204589290aef972c14b844a97d76bf80cb0fd9acb3f29def04ca59087.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 826 SHA256 3138bb7aa8a6ee4b65544939b2f047269f328f84cc557936b5505d3d4d3a388e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2bb375130d89690e39da0f1772a32be4d174ba3cad26345103564a2a2f23c912.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 834 SHA256 2ba023370b5489c5f7bbc54b82ac0e567c2ffd466676efd62739fb21fe0bf478
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5b3366dcfdfa1d24a6835267aada7bb39e28e836ead35b5ee02025a659b95b7d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 565 SHA256 a2e7f5ea7ed6e7778b4de7e737cf2922c25665fb486b18b56b8f15c270c67fa1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0ed3b6c11fa1b6636646ae912212f27a081cb190cc74b6c405e21ba0c90ea669.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 568 SHA256 7fd820b9a6bea7c7fcfa238dddd3be33413fb6e07f50eb02466a0be9b102f9f6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3c02693e675bcc6f24874dd907e7f313e4482ef260bd7cf6021de020fd5dd212.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 572 SHA256 f67aff97209a11181b3cb0152557ee21973f13bf7e6e139b8a85bb2c7cf9e22f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5165025ecd7e8860a1cad7d2f99c4f29e9e205321386e6cc6c26d13ba49e2d68.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 573 SHA256 fa44a353b0866b01638ffe7252e66d897a0b553ffc75f438f2a220efd93eae7d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b89f404a0bdd02f2eaed86c8e678cac26a7f1a941c85d6b96590da907998885f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 576 SHA256 e1c5c3ebfd4f75281a6c3c97d0a85fd7dbaf1c23dc130e0037af11f173359b15
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/97192a1c6a1dad65adc53ab621c0caead8ee8ef4d65a45260198cdf7039738d7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 577 SHA256 02f0adf8ad125025f982fe8fe7ce922351da4397daaebd38dcac2b35e981974a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/633085932f39d46c01bc10a0bed20ef5f8a38b51d0ae837a639a38a6d1f71c7d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 579 SHA256 859209900b0571f4edce6569ae35974a91d1fd830f365d298ec0b45ffacb3cd0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2cc980575b0bccc858ca9570760088f9b1785d10122a676177637486e057ca5f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 585 SHA256 b6edb238b18d14544345d874f574f5ddb2d76acadc4ae4fa711c15c5a4a9bf5f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/df628125d6c63b44c5675dae56122ad0e5cfcd5449c2660d2b67d616752721ff.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 587 SHA256 419d3943068ff3c3131d7236e5c798208f2db5aa55d9897722966b1be6bf9938
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/adee229ca45b758e6ac2e93760985b644aa7d687de6785443e4c156b679a4aee.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 588 SHA256 ab35339e10f5b4334a93a1c2cdcf39a742661ae86c39c00d8ba70a3f2e7ac772
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6fc39c396d300f5a76c06391454f8fbd1a1c5490bd2813f1a919ed6b1d353155.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 595 SHA256 be2635f83f40fdcca86ccf02bb03bac6d3d0531268c8197b8be3a9277381d43a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b49c36cb33b1176470abeb53ec3a89125c52eff61eec87c12d39bb72ab1a0005.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 599 SHA256 f0bbde2d1f4ac59bc5a83bee70cfcd2d9b3f4a73ce7a73a4f77eb75831f30ae7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e907c7beda91a6887d623cf00cc1c6b0ba7c809a7dffb55a6838e3dfa1aac8b9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 609 SHA256 08ee004fc85db3ea6df3262afcfc869d151cbedf2c30730e0c2b94ad12b7c72c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cccaa643a5449169584ef3ea6700f3608ca80a3c998ce3c0625336c350e0fafb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 611 SHA256 0641253fbc65699742438689eac31b44b8edf67a5f67037f756f826764f9a0be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/55fafe0abe66ce6791b86b4109e8d4791204e0a42dfd12aac6849e90f78a63c1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 612 SHA256 b0546e4cfaaeb3c006ecfb9576a883ab035324781c449e5d05afa374427b24bc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c12e7fa27895bbdcb0fbf572f57a8fa116c58e66d0e9ff3c7ba56c04e2a24e49.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 619 SHA256 dad6ef4b3683c078dab9459338b010de2b7711d9bdf173d110f3a625e55156f2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a4b1fab2a3326cd798c067769e4d46bd2291c5b692c21e32f4a877cd894fc2f4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 623 SHA256 06cd48b7abddef128175eaed795fb91b951a0c5dc3f9014c3ca4f14db3124b75
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a7253c431008b2545ac420c9b60ebf475481886c78a1de5840538f0cdb40e063.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 633 SHA256 e29a8c20f3a76dea333be444d2764be871c03b9cf26072f8519588fbff9dec98
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/76c9779ac8c06c858c6bcd0ba423f7515526d2b6a7787092a13972449b213366.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 635 SHA256 8a5c1f416563050d2c6207bffb8bf40a84e80abc998e37e3cabd900267e7a1c8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/decaf324f85acfb247bb369e1ef1117ba97a879d8351eeecbd19a7be49031d32.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 636 SHA256 1726cf968c80193781469f88c889fb1712a3f1303bbc870a79b0f1425222507d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3d6e218759b02244e7df509193ab2e72e1d46f33677239094ef623872eb9eb9c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 643 SHA256 a9bbf802f2dc8b389f93b972f91712bcf88e48177f19499b62582337de317298
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e958cbee0d5b7927f6945e2cf2a14450af2f42da1726fc0a4db59eceaa5edd8e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 647 SHA256 368a94e4a5703caa162f9b7f91d89f38dbf08cfcca4e9e6fd3d50b7a4862ed46
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ba9c8ccf4f8c23aa1ec2be859246d1308c38b5cf0b2663fa103023b759a7d8ea.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 656 SHA256 b938e785776d97e65b0722cf3734b75c97a0f88d87738845c5b6f78c4c36e9f0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fd7bec1423c9f236b1e2028974fdf4210d1ce5d57c6aa82a1d84f5ef0076fb20.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 658 SHA256 6633e1f06153ce19782a0b34843e90f193840ca15bdd4468b0c09e825ddebe74
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/284aa610dd190f0b853bc744cffe0f097a1e731afe3cb2fe1508c9e93cbafc30.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 666 SHA256 58bb6db061e883b624a89cf813ac341ba04e0300e030d0548abb8ea7f11284ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b6daa6fc1b17028cfc6ed4fd3d841dd77d89a49603b69d3734cbfb1414c41cb2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 680 SHA256 924ed2eeceaa45777f3a3a6c2e4a8b2692bad2615764cb84df456c2505dbc42a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/81c3dd2ac5a6756b609684cde5e66a79e876abe0ec6cceb61e9f979a961bbadd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 682 SHA256 0ba281db66035c1cb8252e620f9ffc44305a34223e8eb778d21ac7779f8d0db3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4bb8ef626f2170ad4b9a4974ad9320162f2a143352e57fa3ce0739817ff2a8ff.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 690 SHA256 11366bf74e9dea677b9e5fbf14f2acf7d3ac4433a7896b5ea9c425b035508c68
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/93d9a134a6e1453ebd7067300cc7ad44e9aa40e2e24e748257b4829ff2758fd2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 705 SHA256 e3a9b1d7389b89ee3aebd27801d15dc7d4e325698bddb1a2d88a8dfcafa1135f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2e698f0459fb15d5a20830ca1416ff9380d2fd70b445e2cb45e765fd36f6a4b3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 707 SHA256 fe5cc5a736bac8f4a3ba0b41910b847ded16afb5e6af0ece7d1623db86bda406
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b3d99d85fcef99fe7c314ac2c313affc0d4fcfb6184d76dcbd1f8a9d92232afa.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 708 SHA256 38a0f5c8e7fd49ea83402cbcd5843eb50a604f1ca7c18127b06f2b35a3d0357e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d522c12f81f9213adac51ea38d9e072204d4a62a75ec9f936fc6f3dc2ab932c8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 715 SHA256 2db49d4f9d11e62178ff71741d6cac0f46004bbf0066a13a5fbe80b10b877776
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2315abe7dad6926e06b337a11be2ece9a485655edfc3f156e4d7002b0107be58.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 719 SHA256 6154157b4a63886be1344623f013e4320bb3e81b0a7e0500fea0d02f5639017d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/40f75f42a654a284d29826b10e7e34aa64fd6f365b09860497d8e4a8351e77df.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 728 SHA256 f8a7afc6fa2e5ba016b05cb6f4dbe84cccf6c39a052bbacc5df4fb6d21d6d8ce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5993a6d96b73139fd8f838b824dfcdba04da7af2b0df16657697e0f5f01237fd.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 730 SHA256 ace890004d3876d93925fe208d6cd77fd5d312bb1a9509a46fa86db9e7ddec1b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7b40bfc4701058eb1c08b24ae00897952abb67a293882a7c4a736cd9f10e2628.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 738 SHA256 ffee9457e780bed4c7396d48939ec6831319202d125e52a2c16cd592c4e5e89c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cb2bab2e7acb91596c27ef9a046d33d7f7f8c83dcaceaac30576ce6682f03187.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 752 SHA256 d79b54a43f6621151b3f95ec3d76c3f2f654615319bf180737d6660245aa4747
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ff5a6193ce7509eb4317d7f17c1848f9862a899d6734bc35a32ebc0733b67030.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 754 SHA256 6ef96bd0d93a484283006f6cfd9319fac7cb62db7defeb63d4d0a2867f55c612
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/222110a114067ae00e69abe5940ed7d413caf3d2d600063edd690a5e60be7f1e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 762 SHA256 f4a7e61d8a856bc07756a6518302f275bbc7c2e18b7779d4269a2547082b1010
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/07e880fafad34f0e53aadf81f918add821905624dcc6e372fea3b7e2aa757549.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 776 SHA256 68625d16c082dc5199fb8069dbe3919092fb5285cde784e66c239d4390ff3131
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8f9b7e420fb225e5d83fc6b8485009a7a299455af77ea23b282efca9713b2eac.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 778 SHA256 523dddbf715bfc422f67c6859d21870bcfab0e7d822346cb881d497e7954c061
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/929d4dfeded75ee8719494c874ee3ac9e7b4725059f43d1507ca3a1418eed198.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 786 SHA256 db66d86089476a0d1d8e863eb200429a8ce3e61351f34e89565373ca6d7ec14a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/47f191e5ba75ec5806cdbf586c215010ab1873a5a662ee737e96edb8831b8308.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 799 SHA256 857ed0e87a6ee4130004e380bdf4f5cf8a00b53c8dc0376b5c5af486e7e93ad2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/eca126c06e6e233eaaf79553996eca9c6a5b4818fa8bfc5e5d77bd365ca05ae9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 823 SHA256 d58c5974bc53a8cfa48de57df630afee8af4a6a3bd9df096851f12f0f4774d07
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/126b577555a6c659c87e031319748bdea153645241499e5543d329d992ddfb28.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 561 SHA256 7403149089e7f4af87f8cadb777935ce949b1c621971ffc212ea6774fa680fbe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d3cdc2073d16f5c775749944f3cb678d786b6ed8df2dee8aabb217cff5d6eb0b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 563 SHA256 c3fb7db34bb247de8461dada91530405946820b3e73c1dfb1572cac983ef2d1a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b11bdb95d70f7cb2a76d180ad3d74b108b06a91d66e9144902df91b034ad9105.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 564 SHA256 26387aa1bdcc5e6c33f212f8b1b669969150d3bf13b797ec37f390b7919f072d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0f867cb77225227242dea827d6fc9e3658a2a20c9c0ea98dc03ce05335d2f6fc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 571 SHA256 acec47542625e0e0dc94ac214d1f04a647356fffdab5ac7d5e0f6ff5fb64a120
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e38fc68fa6a80a703c757dee713f36958757c41d1d43612309ffcd71d4eecaee.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 575 SHA256 ad876ff1ba690df7dc3edbc2194cdcdce478cebca07d96b7ce6f6cd9ed61dba1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3a7896c6bb097cb9e4b9b653cccc798201b19ccb2a3c0849dc288048b64ff54b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 584 SHA256 cae913b6c487250145b56a68d8344571d62c2554b9a86bc4a3833a048ba1a579
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/044d1d30975d3df1eeeec7b6ddaa4343874651454d52e6d58225a110c6d33461.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 586 SHA256 da4e9c3e2fd399b2d0b3cca920436d489c9be1492469e8867bc9b1f99790c16e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f931b07014283887ea7885c65860bb20bc653177c37480e4bb743aec80715a23.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 594 SHA256 532ca788850540e4296b96619b6d3d16921a43c147dd819e7b5a6059eeb90753
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f6ec86fb3f2ce3a034546143cdfb6e2006b06b98470fe117421967da48bf3c21.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 608 SHA256 29e36e8ce40a333f990a307e798eb776314f35340b42c021ac0ea30f3b079d09
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3fee7ec731ed96586e9521224f6a4f66c670a3416c6846f72c2c7f9c97c9a863.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 610 SHA256 f861e4db9c5b4e3907e3544083c72b4ecd0281e37960c165b817adbd0567264e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/820b5fc8363713712c06091cd1e3cfef7eab4de8996f8ba847ed1203f0516151.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 618 SHA256 925b4e6ee410d81fea0d46a6b6821f4a9ed3f555c347107006494a234bd8580a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4802691815a9cc5e5d29c15da38f132ecc33ccf40d72e2b4e0e25757c75d94f5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 632 SHA256 a421ff30e8648cc6d767255f5634e6272aebd5170b28a09a73340363c2d32b62
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3cb32917cfd5d3afaa5accadae46b17b1ead5afe305cd71718770370fb69ee13.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 634 SHA256 e0e7d35e15a3610afa1a9553ba795e33f4ef9cd373c21f55f0c35badea354f98
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/42e35fe192bb69381bf316b5b5bc8b7390eb4bd1987094933a41bcdbe9813b14.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 642 SHA256 5d404e8bc7a8d97f97a3050a80d98c8bc6f85d464c33ec5cf5e328f492e71d50
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4854e258a59318c23d0f7f511fbbfd29b2678380010ea6bd5ddadde471608f01.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 655 SHA256 63de86719e178e6c861c839638aae1bb66c363c5678a37817c572ec15f91a4e5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b98d12b551dfc6e80a5a82a2573bc178ac46c55119d30e428fbf29dd4125d628.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 679 SHA256 db97105783a7051951ab367db660fe445d72317b0353dfdbae7ab83663c95aa0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/563d398633a1256572797895044684c541cf84f31f1d184b6e72b040c501c77c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 704 SHA256 27527f6a266d886ec7c4a7f09bf65fcfabcd134c6cd49f77a0c1acad6de318f8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0312538fa817001609aec9a6c27a2a3c62a5ad4c88d8b84d33f187956691fdb5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 706 SHA256 b86af71a8f46a40306b578c68a94f445acc3d1528bb71370f5e0ff728cf51142
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2f32a97d2e654017cdaf0db576b181fd3a1601977068c965a9e496301cfd2d14.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 714 SHA256 24079a83c5aa57e2ced254677bfbd12226866cad12f785f6bcad40e7098e281c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3bf9039b63e33d32d896cae9672fd4b9c8b6ecf01e675c6083920039a24f25fc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 727 SHA256 4fc24a0ba479db6d4a66614632d7c4a549de53e1b3075f422706bc9d90c0adc6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6f92feefa1a0b0109dc264c533fa5752f9c704f7a8b9e145b2d55a4bed64262b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 751 SHA256 926d0c38574311e69e6bbd5b27611fa18fdc72846bdfbb3abb89892577f7dd23
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7025c4f6f7b52be0a6d2ead91b1989c0b97b0683b53cb9d760f9d1de01945824.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 775 SHA256 37a2520f4d40e791722498bb6f10ebf213dd37d5ab5ca21e79641050b95e975b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6ea2dd217322996e52bc158a8b6e1e465c2245ca96bfc22b4c81250e96b4c07a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 560 SHA256 8d11c825b6a9f8b6e147d7ade1a24632ca32b2bc2e284a5464132dfd2a781b3d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2d2d38d512da3edc3a6fbf633bbd8438591b06cf2275ca6bc12b9db5b1aced6e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 562 SHA256 3e6c4710043bd79f67a6fd461bca9ad08470dd7e3ee22b15ba266f2e2585ee0c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/df7da62f87a1a95ac5c3e69be629391d2146de571a6346871b9df90023eb5f25.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 570 SHA256 0557c482a83fbef7bb7cb2bb47150599c11f4c482fb86a2c49ef4f2f37160c0c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4c4131c9bc3d511671704cf912f6a32d3acb1cfeb00bde7d6abbabac92f2c5ae.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 583 SHA256 a34babb10864deafec586a8eaf12d14891701346e8a61296716670b415cca974
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ccbd56e2e83b81dc7f0a3c2e2de3f8d5e48e069e7d62a632af65f3fce0d12e87.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 607 SHA256 58e062aa81885e9ad8cc1901c8a8fed35ff07b3fdfb2dfb00f5a2114fd758fad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1f5fb33e421b874052b7a5877d5f6d335fc7acbe73adb9395c1779c397526e32.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 631 SHA256 23d616556210a6f41d178105ed76f7023d02f343bb5b423160f47a2d63f02705
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1a3186b82cd8d78b2887a362c0d5f4dbd5e2b0d2714a0fec0d5bd8e12b76bfb2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 703 SHA256 8ae1dcc2626c8a28ea82b985755e8a7da383bd334a505542720edc70787f0298
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f7513dc9f1210a691485688c7869265faf55957a1e39c2e06907231c2aa595c0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 559 SHA256 1b9cf8f20d92d058621eee9b894c070d2ecb4e7a4e695b3c7c1dadc31e3ef39f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b4a047894a6afe1c61772cf7b6f29a716b53fd70b66daceeb0ea3c10704213a0.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b4a047894a6afe1c61772cf7b6f29a716b53fd70b66daceeb0ea3c10704213a0.hlsl"

#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "LightMode"="ForwardAdd" "Queue"="AlphaTest+0" "RenderType"="TransparentCutout" "ShadowSupport"="true" }
Cull Off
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
#pragma multi_compile __ LIGHTMAP_SHADOW_MIXING
#pragma multi_compile __ LOD_FADE_CROSSFADE
#pragma multi_compile __ POINT
#pragma multi_compile __ POINT_COOKIE
#pragma multi_compile __ SHADOWS_CUBE
#pragma multi_compile __ SHADOWS_DEPTH
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ SHADOWS_SOFT
#pragma multi_compile __ SPOT


#if (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 24 original keyword mappings.
// Original program 1067 SHA256 02caa92e2cf39073b59213fd8cae927ccc531cf6fa3bb02fbe52ac14b6f5849b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/01ea96c911f65e5ac7b36f74dd1bb183db9c30b3d148eafabfea82e2157d476c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 48 original keyword mappings.
// Original program 1083 SHA256 4e49e71e6aac1c5e443d13fd47a0620a436b779f870c2c86db495aa0af68c2f2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/55e50ea3cdb60f3b65f1fefdd23e594f2a390b5bc8256aa9262d6fd47e083247.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 1020 SHA256 a62ada98f05dca59a75a82244f9c3eea112b614157f686f177f77a0abb07c268
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a267c4ea2456e12afe684e48b87c49662f855303f635b2fc11a417032fdabdcd.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 24 original keyword mappings.
// Original program 1036 SHA256 37de69182978345a92fa9c9e64c56550b42b743d7df1b8172f4da20decafff90
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e58c09a94b1e11e6602491697eaf93c6b36828de12f1546473e0ef2273ef5946.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 20 original keyword mappings.
// Original program 1063 SHA256 2f3aaaf952b642b22e12a62aef5926eaf8bdac7fb7f8e07526439bb101bba364
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7086dc4da6ee0d5e7d288e45c42fa3eb806e5713b7833acd81bf2b352132cfb3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1074 SHA256 a0896fcc4772772336a9b8464649e15fc4b8020eeebb95388ffc9b57d34fc5ea
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e0171850fe8f5014ca2a409820ee4a96a3e0c8d1a7d30f79869a63dfb77812e5.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1075 SHA256 59dcc29f5a56ad4dbaf8b7d02d973505db6090808e41aa58c73b1141db54184e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/faffb8ebe98451fa053aafd1dbb5f132c5d27cc5c0999e2116d7e1a0e70b64ed.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 40 original keyword mappings.
// Original program 1079 SHA256 414f9454a390958fe9193915c18a4b5b498d98b5c07783567dd4ba7752ca94ad
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9e1874c8d4afa49375fda8d20e3c9bc61007451de2d197a53952961c0d75b15f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 10 original keyword mappings.
// Original program 1016 SHA256 d99a53113ca1d0f0ac8bf8d52e6726ede84e60a9503f9c76d2a53f254a47357e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6c88bacd21b63ee5802e38c16a15e40867c4e8c3e0ad672bb38025f6ba475d68.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1027 SHA256 d60294633248b147e222f852994ab25555bde7e1190f99e05892c9846d452e83
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fe7fb7a0f6c05af30ee1b6b22de04ba516676a9c5846cdb3f00f36c83decca1d.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1028 SHA256 265a2a9a2be61c2ccb8c30b70219d07aa9091b80506496f9b28a424988caa569
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ea68f99442cf15efe39e67a343588f10244cbfcbb200a4612f0f5f8a833df20d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 20 original keyword mappings.
// Original program 1032 SHA256 bb187e12b47901a1ffd99ce5edd5482ea529516ba7ad55b4f57df99be13c0437
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/618d126e7bb418d1c9a76594f29b8d635c7cec0303dca7ad7d4769fc4026d5f4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1056 SHA256 1a5b4111d8b75dba771462dc54c602782a052e3760d0a22d28dce2d7bb84d3f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6f714e36f553c5af2b4c366648e5204185b5578b2d3ddef93ae58b1b53986713.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1059 SHA256 c89d154d3592d4a7ca90c3029bca957281a47ae291e74dafdf6b40df3561a6e7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/360ac23f26ec29163b9fea5fb9af1fbb343ab3b34f7707e3309634b03498cc35.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1070 SHA256 0955f4b6a1f01ba0bbc5d129fb2995dfbde3ab485b9c4b5e65dd5390f997a9ec
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/00916bef63badd8ff40ba9fb8e0e1b38413dd385f79eedf49d73ab5461a1f4c1.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 1071 SHA256 0093aa8345520b7e42153b4864c1e1f7fc051fe78c42248dc4ab506b8e0e0d24
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e2791ce9507442e6f9f8929d164acdb38f9ecef82b34198af38fd5283ab6bebf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1009 SHA256 50bc1f5de0eb446c2010adc7d8ed597ab1368d38c3f1a298227fcfee3eda696c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/08cef56e63fb7f7f88f315bcb45e271f6c01d4135192845b44d7ab3e4f0753b9.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1012 SHA256 22fe83e44efee5560a0403d96d2f2cbf8dc900da18411ee88cca68725b8580a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c152bd3beb918e7c1b1333475a5466cb6407ff748b174c9b5be62a2642817c12.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1023 SHA256 05a74bf3ea007a791d2560af0ffad51801ea3f25b52a65ef42a2fa79d732e49d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b0e59ec9e406b2d9589433cd8ea7e2ae950858663a401dc431759f6760ddf400.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1024 SHA256 e33abde67781a4cb07a04dcb6e2125a2e5da65b6960e41d3d8c7703222c3e719
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/da0e1f096028d07bf80089e1d3c8184a6400a9240ec760a9f6df78fd10fca81c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1046 SHA256 25f17e624b6a6a586b14a293e864766cadb9e56939e2a13ddd2e27c3dcdb7994
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/60d5d17997445a3649b60a9f1cb6f1808a3e65677ca0e69b42586251c6ad229c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 1049 SHA256 6cc8383551d62f8515bcc5a1c739c715dc9bf994ae1c41cf40e978e1e03e14eb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fda0e2730b161a1021f65b8d36dfd417fc0a838f0c5b43aed635185494516758.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 999 SHA256 b14c03a98ad3431a623553bc9d2162e0b0dd1622f0772e8cc8ff30656d20d7cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c2aadd4cabbf6079f79f4ad2a359c9c904aef1bdb494e886c44ef3b44f527aa5.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1002 SHA256 8376962ec18f0bda25466c528b30b7e075df03bfab007746c7dd073ddaf561ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4c8dedae0274b6dfbe5cc408a35235c99b4fff94b762fb65bdea9cfcd66d9b44.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/618d126e7bb418d1c9a76594f29b8d635c7cec0303dca7ad7d4769fc4026d5f4.hlsl"

#endif
#if (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1429 SHA256 50549bacf44abafa649d1aa58d81e83b9ff49a3bfe3e06ed1f5f7caff4888683
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/56fa8661db81c8ad1041e638af7fda3022569439bec80bbb75594caa59f0e93d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1445 SHA256 3990a6f428679dbc0f63c032f59ce4f87898edf3936ae8a8dfda9e7009c52776
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/01aba9190aeaea37e26637bc865720bc76b03480bc22ecad7302aebd865c17ce.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1453 SHA256 d43144b38c4eecd7a68270f54ba089b0ab958611375f5c6d3e130dc315a82fe3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b225bc6e9f3e09fa08c037b9b6660520411f81a4d8ed467546098d10e349659e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1476 SHA256 414f21a05c74ce49de1b9da5563fe2f17f5f46f65f9f7b62a579f75a82d39ea8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0d1038bc4d8d45b07d9956dab2b7c90df7acb788548c507145646299655722e1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1492 SHA256 571e57bdebf6a0418d595332e28006e52a2ecb1839feb26febfe03c176f73438
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6bb288bf7e37bca5c898103d80796c229ca2da5c09334661d92e45b83a5035ce.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1500 SHA256 bc51a4ff5be2044be226947a260b7e286a587dadea12c0e6b62fc283a7fc4157
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/df367bcee611a791735db31d670e996e094938f8df7902c66d37cb368bc4e14f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1288 SHA256 29a409f4110519f04b77d64ca82392ee67bbc1ade4fbc7191977d4f94aa5ff49
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bbb785cc83e7fcc7151669ec0a0f3002973f2e643e81aaa3c539680fabfcbe9d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1304 SHA256 d67b5e121d477e387816a4f5dd9508cfbce78e174509dbe46597649fe838f523
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3ffe584c538fefb39514922faad2cd936ca274d0660505928693406725563336.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1312 SHA256 6d9994b7b5cfbac806a448e65fc292bae1c1242e009994f77fdc6b56514167b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/115dfdd86db1ac35ca8ae3bc55f49641a9af1a1f2dd3442f1524a9690b5628ce.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1335 SHA256 4f843379d2af0993b608149975a70ebed20b2b7fbfb6290ff9ecd0d1912f03b1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7e74ecb23f60be62329eebb27089ea1c1bc7e985f8e4ff7a12aaceeffc575023.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1351 SHA256 1ab879090f59d4030159a31d2f527500e77f731732ae3713c8ff6e7331e55704
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/345991d4794266abea364b08c520a35bcd8a095b75135a1f7dada74c09ec98a0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1359 SHA256 ce8471fc9ba295faddd61d96160cc3196c642f16f8dcd11ec3e144940c699558
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ae034c62e128784fa544864d329fc2a319d150be8f7576cca4ae81bc019eada5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1382 SHA256 d891cd0c001f7a7506539df74b4e5405b66b04f2a2b7f46222cf4fbb7a09606f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/dde16a5e3c16a24540fc4a9e043a1c657a9a782eef284beca455378d0d730c6d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1398 SHA256 cda2ba497d4ea7caefff6be2bb6fc8264a1a4514397089a97bf6c46a3072b286
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7076f7a328607e342427c4fdb602c2d4a4784c152ecbff57ab17112212201259.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1406 SHA256 93f8ef763b71c418711d44fd67603ddac40dd67ade74610bd8341cb51a436e01
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/539c1b4b96176e969b79241175fbe5ab6438586d1602fb4797f50a466ae3976b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1425 SHA256 967d2348ff1c73fdf33eda4a5c4009d04025cdbd684ade8ee04400da154333c7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8f26a1d75d8f23501ee13c77759a5440186b21650bad0032cebb66190c78b9ca.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1427 SHA256 c6618e0f7167936ba3da2b68c0113d15e2ffb31450f99f9fb5de9411e2513136
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b2ede91d1d50001649b045722255e0a9a21abffb33fcbf905f1c5181bda5e288.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1428 SHA256 6676f2bfe77164ddcd07239827ad4e5426ef9465912593af77beccd1cf30be28
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d16fff37238ca13474fee624d0d5aab1fc08f9c4fb329cbc9bb57424cbb8932b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1436 SHA256 79949a11b6fd1ec15300a5447252017508f795b80c18ef04798cfbc09d350d91
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9fde1f6b34c40231b138c93ce13fc92e6540ec80b71d5374e056c2cddee711e7.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1437 SHA256 e6da99ba9238937374766c5cffa82d2c90ca1cf6874e7646a982fdb215b6ca1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/31575f2f13b7ed6249a1bc548ca54409194cada24120c82a6ec78db8f51905b8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1441 SHA256 5d69962d506f06e7a21b56e3ba1fb9ebccb53b2c838b8cda03fbdfc0d3e074da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/37a7fed8cd46787dfed0aafb2635bc162c5a2de98b3865cabfaf1be62190cf61.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1443 SHA256 e2420a81e4c68b5f451ef44f08de251d314ca78b54c893fa1bff988d458551b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b81372388a939326756f43344198047ad545a5262488c24001e094fb842dfa21.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1444 SHA256 7147a5e1b60e866aca03a1d3e3a1f924ffec5dfbed1af5ffd94260b43304b657
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4c30a992fc3e0b7c692114ee93dbacf1b391cbe05f1eef994154f14925c20d77.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1449 SHA256 4127ebedbd4e8ee4587247b01b1ef4ff1bad47561b6b7a7b2c57f47525f7826f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/89e92622d9d479bae3796ec4f9ba52a6179f50a2226ad34b8e0c66cf02a305de.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1451 SHA256 356edd91cdde1ae71969473f7c0e99474c7b9819ae18b869fe02d313a9b364be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7e792f055a53a0ec4939d883291f88945e9a6bac7d753d7d61208ee7013edf4c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1452 SHA256 a3d5079691a6d25857ba21db283ee99c8a09d9cde1692f09915b21d842c9bf2d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6cd02028a6140b07f9a7f2c611a7fdd142385891dea29def1bfaf2072b848632.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1472 SHA256 67ed2705d29464c0167adb4f304923e9d1f9c377a46568ecd035fc0124ae1b77
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bf9ae774df45dcb1b55093029b5e96b8b26171cd68784c9e14af826b92665ffb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1474 SHA256 77e9a004d4d07f405066923e0922a9491113157ee888e2dd4e9590ce125219d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1444a98756705c0fff53209cded3b518efa47f86679abed8c4baac09e3ffbaf4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1475 SHA256 7c5b7bdb6f58a08e084b42ea7dfb71d8927915fc00b707f0178f0e8f446e82f0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/390eae295faa32a3602b4f403d3dc446ed6c12bb9a40c2b13afcee47ed8a8d50.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1483 SHA256 3ec72a38ac4fc59f362964c9451ed92e282f35427d0f71b7a8c3f9342233c6b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0cc8017f52ec67866ae0d265747c71bcf042ed02c85d2e235e6db9e24b964d68.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1484 SHA256 d88ff6132f6d6dea983f85c1f9f3b93ead194b6635a369554af05fa6952eda56
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7b726d9b43341bc5f15dc3fd9a1a9dc3f67e75d93c4f6077205fdc9f03e1ed5b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1488 SHA256 f8252420064423e1af388c72a81739157b5f60ee4c951432d1db8c6946393fdc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7b6f260f2526293cdd5371d8baf9a58aa6bb3d77c31b94ee8a3aebf3ca3a6083.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1490 SHA256 b498cfec3245eb86af0df7591f36057e7d4f97f4c9e6cb5178d3d07b81fe2f4b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/573b4658c8e2df1f43783217ed8e569bac9ea2701d7b9fa71b30a1819bb56d15.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1491 SHA256 5a39c41d300e3cff30b7377a69c9b5c8e601452426aac026618e0a79743059c4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c219734fe4eda3c775a02c996480b76f4b5ddd021f570047d6060c79f7622064.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1496 SHA256 252fe44d8a0b9b97edefcf04d20d1ade69cda5c7b34f8e162489e01a1dd6ecae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c054739d018a09813116af0c8ad7e43c2eec79ed69f52d095679cf84745c3ba6.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1498 SHA256 40658d346152e97461c20d6174805fa9a7a3aad05859af4f09e9a657c6b6efc6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/501d08dfb19f04466b3ff05ad7e060e23610e34c1a47f15465d43226f519cd22.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1499 SHA256 5fb46092a18cfc10d92f4e91d0b053915fb855ba991b6bdf12c721d1e3fd7db2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ff1ef8db25d92095db6f65f23d43a01bd0aa6f510db68ac3dbfc08e63c4bf410.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1241 SHA256 84138f4c60044a2128e70ff03f1d9dfc1c7c431cebb2d8cac5793d8c12f26c92
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e0ddfa51eeb49dfaff5938627b91a91922846b58747770b9468e9496bb302166.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1257 SHA256 dbdb7fa1dd1db8782b404630271de1e7d607fa73ad7e58999254d760f8aed0a3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ff0bcc89c94ae46c5afe833520514aaa4c64cc26fb79a81b28965c5c2aaa2044.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1265 SHA256 f9b45d87879e64903ede7a2c964f94b1df982fc527ba9ffda107c04e409de935
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2ba0199739bdd4aedf6868c6847db9e4374967e5e3875013cb833abdb8d18e7f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1284 SHA256 161bf5889ca77d0f6f2fd3673f8ba29f829d28e706fad297a4ac08aa30b802d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/676bd663bc28f505c0f9172efca964a00d61f9b20df92d02ff412e0a1de50e88.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1286 SHA256 242607646e7befcf15ad545d2320427116b5f0cd627bbef3bcf34b3e5f881787
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/28fc45f5f0c2217f3310e8d42f341fc00a9c9525599b6d1ffcaa7d38da25020b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1287 SHA256 6a4966e21222165fd6734ce741ffcb628a1dbacbd21cfe7a62352be3a3f13a7c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/39b09df0a3457f6e030edc1fde02be910c6f992dc62eafa1ffac16319bf06b78.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1295 SHA256 a4f094e88c41b6bcc611e87b3ec32221e41c31e3456cdd3e4d554e2af8939ab7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/52ebecb3062683ca5933397d252eb137edddfc022f1f3b9cfb9ff60712ed08a5.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1296 SHA256 582393e88281dd0021272606c608fbf49d96967a834a9d6c67965dc17bdfdd7c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8b362a81a77e7cf7776065490fa75da439baf7a4426f9248843b2e978092125f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1300 SHA256 54849495fe3d0674708956fa0c65b623389d4bdbaef0487f6e2ef2eb37af752a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b6a0a05278adfffcfc278d1064dee5103327cb8880b5a82f8eab62b149b25266.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1302 SHA256 9e3e262c6e7eed09a5e41a08fe805f410bc44cc0af334df151fed2f5cd2d6f26
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0345557ab46b687ce3411109978661e2414fc6528f3977dcadfc8b4c7c8a586f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1303 SHA256 2d5af629303c9ba71a2e558abbdc745954e20a48757a997ce60d3624eb53dee7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1072d07fdc76a43ed58ea22ac117ad5b4fa749c44b4d714b1c763e7c34a0fb3e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1308 SHA256 315bdfe8a5c5a979ebf86cb99776ba01bc7a6e79764b907277e953da926962d5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2d35cf4613baa0113fb5aea66ca39c2ef1fb24ef612e1515f85c9aa37acd5d5b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1310 SHA256 d18a9b436232cd76947688680cbd48fccc4329007c2f76af794bf423b51a0553
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e99755a9f5d592bdb7a7eaab6b12e447b6659c5e1c051c5805ddb9b7bf10e5fc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1311 SHA256 36d5ab310d3896b134ae4fb7890029dd04dce1879941238161af08ae614424ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/09f902d22716959593f342488b6f56bc4878c2786c0c4fe13d271c972792b313.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1331 SHA256 0780d5ad2dbc4c80ac6a0a67f95a9a309ca43b3e4231c6bc751347c407e6f444
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4d6ee8c7995b9e54e25bc7b317e676580f1b3074def3eb5272531b024f9f3157.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1333 SHA256 8293a6b7d70292c39ef35fd4d8f05ba04e2a875b0adf5609af3fbc98853eeff7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8bd2cd1cb039fa05db9bce7d84047f3685029b75d412a103d904a06903772da0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1334 SHA256 37bb32179887d4740111fd0b92701b8b0134ce3cf7ac2e52b07ca8510b985558
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/006b1bf6caea182de9c90b86866aa23e52d110f2e948594826ece611fdb94fa4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1342 SHA256 b27a787f563e9e32078eff1a7c2c502fb1e6cc59de8321f5b220c38855a73497
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d613ee28e6569f1b90473e12d259bd95c2e38efb65d97653c55357443eafe4d4.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1343 SHA256 f53df7361a3c82c09d46d9c1c90797c09597b0e809d6f51d3bc78e28c432100b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8263c1206f2249072da76dc7673e9cd456c2a6c97ae3a5f3085302c219afd163.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1347 SHA256 bcb924553c588d5d45ded5d7c8517a44ece314d22fe95b79dec4c2376273ef82
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b2d4179595516474c93745fa8dd988262e6e35e64e4d6655647485b0800f0c0f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1349 SHA256 37b82a5d874909415c57101f0718867c131deb276dddebc6654ce36a32675368
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f4497bdcea1b4e2f0b541d386f6b5805ba5582e8a095b47a0be064c76c13e530.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1350 SHA256 bee1977ac27620709fc1917eb57a053a5fee871840097638e211d76568c55ea9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/afbe80cb87f6ae48da6aac145d7fd1088839f70e5410188b4de212e1133f9efa.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1355 SHA256 713d97a10b4a9b224f98990621b1ee404e17a543d4aaa07a3ebf87f39a51748f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8aa1069fd7b115cc244524909e26b35087193ef5c8a50343fbe038aee92b7862.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1357 SHA256 20555bc79bd8947ab184ea50a62b3e03a99072e4deb784f3f737584a86dfc09e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4309c660989f8857ac369399275fb588c17522bbbb3e49848a2dcbbf64c5907a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1358 SHA256 8a92aeedf128a3220e10603a1d43a66f4f4b3a57bbd60f6d7c51af33c57a1c6d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c245840acbf66fe7c08f69410f72b4e8ce7aea6a3383c1cd7fa8da3fcc3fdf38.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1378 SHA256 96f0c415b20a02e7051cd5ce0f4a519fb5d071b7eeb203edee8af870cee88a0a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ef69cdb20bacf74dc0a7677ceb259a3d1388bc89753311d8142350701f4786b3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1380 SHA256 df9f1af93a99f58c152984ec5d1692ecd8176c1dac09f7df1ecd6dad1fa10e73
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9e918e5184018de15e636a1b16d1c18a62eb55642d99c24b35dc8c35b4b3020c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1381 SHA256 d94d0c5fc4608cc8180c4e3074c70ce962ad736fd4bae3f588161532e851176e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/59482c893d205bceb48d2fa9fcd12e4e5a3e9421b5e094ef3db6c5f99a0f68e7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1389 SHA256 1445a3111dc9fb16e436ff84c4df1e1a649c1f7c89ce357332e1cfc2ba7808fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ab4412a42e6ef24d766294ec64256b636b19cb56127bc79396c6ee9958de7af3.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1390 SHA256 fc625f1e7c438bf326215f9bc96a036987f55ff0eee11e31daf385fa2c2a1b4e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/df66c29f1a1f176f773fb58f78de1727bc6b4836af61e2765de50b163f76b1e8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1394 SHA256 2ffbb57ff0fd6d9a6b1cd87dad923b0ec3dcca117a8f15d61f2edcdd82a757d7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/98ef185ec08364afb608645affa7318cecf1661ad24fef5331f2cc63c3f00e7e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1396 SHA256 1612f44ef64a08ed797c0000ada18e4102f66c0f8dcc257f72d519ecfe5422d0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3082faca935326119c6cb435afc28104d66931d98662dfbb9bb92d53881a97bf.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1397 SHA256 05f93757457f6fcfdb373d155633b4bfafdbd46790cea5b6e4065eb1abda1534
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7f3fcc2e5dd45cc5e0f334352c8b2af8126b8645fb24bc52cfce2ca5a4cc859f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1402 SHA256 a9cea7cfe8ddad0fe7ca5e8ee2fd9e74a9f5449244b598f26c8163fbcfeae3a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3fdcb9e1ee45babe16e4ee07ae63ea532ce45e9d1151ea1647d20dae3ac6823f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1404 SHA256 4a5cc569a8d08fa0687eca179ceed595875ec1d930384f3e38148e579a5fa1ae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/83f07fb92d8dbd957cd5a2c2b34431bebed44d5598569d53b05c4f73006f2c86.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1405 SHA256 be7ce787f808e8c7f04282bd00811c7e9f2db41867791f30cfec3e12b9c15a4e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f86229e3100c07263e6276ba6186f72a19fd225b78758ab4f55ab6a1a0f85f27.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1417 SHA256 bce47daf4b777145b072694adc682401b533cc9bd5ff7105d28742f015e15c43
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5e4997151918e5318a59f7df0f8ab5bb58a9a4333e7ed91b8c0ff32ccd28a2d6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1418 SHA256 a6ec61bfe8a04aa08732d6dab302e6537348bcffcb7a36642034944b9e8cf5f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3b0f7ed24089967c80fd9a37d5995bef5d9913e99c4b3f26550c8a1e43d22ec7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1419 SHA256 378b9f701edde61ca881971db4f33143363deea2bacd9f4c454db24bd8ecb884
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/700c0e2908f19388007c582abd48306aa5afc867459eb60fe7014f55affdb932.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1420 SHA256 f68795ff1f7b3283549251d41818ebea4f5fb306c6d757a7526e999d7b5cff5e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/329f327e00d55b104e27bb9be98ca35dfb88e9a7a2048e193f22ea1c02c1d2db.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1421 SHA256 10c2682273d9759bd19d18aaa62b00df334488db621a75dc1c0c1c21590b3dd2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a7857754015ce286e95733030eaf239e17482d9496a24d2eeb5d953495524ab2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1423 SHA256 9c41916c2a6c0509ff32092ed7a282a9e8257baaf83e28a0f797148a3745cad0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2b180b5c33c253539f4e0ba131567f95436a11c0b7404bdb2897c1f957c1ac8c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1424 SHA256 329a3e28ec772f3d958284c728d543bdf10d83dc48e8ba8ae806dd37a233fe72
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/308cdc6a5136401303cf38462f757514ed54ce74d48a30a123eba38d621caf95.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1426 SHA256 82a7c706c28069e716d3b078b58b4a5a4fc40a27113c446b7c09b914b7f15fb2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b43e0b1c3c1b78d99fd9691511be565e3aed06fd532f8078bc7eed0a401cfe99.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1432 SHA256 f24615c3b5fe005c4611156f08a18426af6930f2b0c1e2169c9610b49d662ed2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ad67515ca6884bbfa8d63ffe5a18fe9204b256183e5976a03f140ab994f2ce9c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1433 SHA256 adb79c518a45355fa91b2dd4ae872d1f770d643fff97580890ca06eb1e105edd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fba9c1533a7e224c4aa878638c937a7ccfd554e5141bc5b9d903b82102f8e44c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1434 SHA256 d417001c32f9560cb77d5f0038dfe7e1b183a6f49e900865718ca418755c9bd0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bd228b526e1f7619e75f1ce65920198b17a56c3042b411f1db62ab78ecd9dd55.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1435 SHA256 8e99eea7477f9c54c9e8ad29c002ed93ab2948a5fe866a5ff549e33a65e0524b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3e4fff524fa12d2349b23ef7faf387b9bcd3a651d272cf3befc5c9d4a57d0239.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1439 SHA256 2bf5f1baf8dd12aadbe5f746c7f3c01856ba110fa392bc1ac5b4fe107f3f7845
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e8ad49ea5f59dca5d68fd2ecbfacab39fe5a75a439de46a7b3aa42a825e3e223.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1440 SHA256 a1e44041a76f79ce5916b5244eb4c4605aaea2af74dd542792861ad18ebcf284
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d6824be34f557b55de29cd910c170d865e5bbc8a81e28bdbb9d96d8f2f8461dc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1442 SHA256 58ea649d775e5e7ad229c598dcf54d84132016f2125af9abb9acee1988b8c521
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b19ec5f2d64800ed451f17d35ec97a111fa646067589b45586b75c6725a29d14.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1447 SHA256 3a296fae44ce72f612dda9c36091aea0a8a98e19d3e1d7606604480f650f3f7f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f1bdaaf32918ecd7f5cf159d1e49455bd970033be07c96353c0804c5be0129d3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1448 SHA256 02a0e4c189e531828bc68ede2a40aa8bcdaad174bf40e7324a90a6829a75db35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c818534cf9b3b20ae915f8e3c2304c7f416847333cc71855383c7e1ffd42e84d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1450 SHA256 1d0048a8a0c510bcb1f388fe2ad84fc872fe82606b192a78098f58bb9e5b6cc4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/584dc7763548f4d2ac2f3cbb5af12a48ddb1fa333d4deaa3a9361c4b50246e0f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1464 SHA256 4bf7d82ac0c238da8c8e844f8f9c023805cbfbb62b89b0e812ea9831a0530023
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/eb6285027582762e2622c69133d3849586ac9cbc14541e890f88b828a486892b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1465 SHA256 7ce581e682404d9e9609a37e01647fe1348558e9e937bad41b9c014e5732320d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/dd5d1662927c5404e8c2aaf526d68a3c88bdbf4a87f27d81113c8aaccce3dc40.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1466 SHA256 6e06a1c50d04941f3a38ff50a755c00d049d191f2c8d6be7f2086f6bad13a09d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/48d1f8d5ba9f85078988a9b25b39e1afe21a21047ee2b871277f97062bde9b08.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1467 SHA256 b8cb3869df0bd6b0af7cadf921239498aa16307b1bc400b16bfa8f018bbaba1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f3791bb8dacd5a5664f195b63ebdee74178abe32d732eea6e7836214d499301c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1468 SHA256 35302c05c7d3f02944b473cdd014ba678dbcd1a0b449b921cc8e84b60f816964
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/90b941da0d653866029588a0fb0ed50cfda09f75db734f68c04476b567cc3547.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1470 SHA256 e0582709d9605f8f8d348e614370f8b4e8995a6fb59b1b698828b3760271f6d7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/33a50e1e72c5f3104408eeb22825101b76ce1df84c990bb3937247b7f98c843b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1471 SHA256 0c6934b342d9d33ce6df227225843c4f4049cffc5838ec104746d70b65eec977
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a6c9da736d1907aca0b534d1246bc2c7c3dad17a8a468a04aa4cda2836601c85.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1473 SHA256 2f6d2924a9deb438d22daaffa24d640cba87361d33092a9f9acce9588db30fff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/95ae52fe9eb01e2b8e6b7f341eb83ecbc149ae3e95203aaddb59cfb15e8205c4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1479 SHA256 9dccdfe65ca4749cf786610673cba8a27c4dd029c02b07b512c1743169232eb5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/07efa467a32832ce3843c9a5eb48f67c5e7bf67d9d8e137d8ddc613a585b594c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1480 SHA256 a928e8784e4c205420ce552a0427feae7d8baad305ad6c0fb7b5287d47148410
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7d069501603ebeb3b319428ddf2810d5b329126ede812e43bc5d51f077a04a16.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1481 SHA256 344528f5abda0d69b8ebf07df6b3c455971d186a0b5eb453e16cabf01e74f32e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/71c666f3d97a43a6c304b7850b618cfd5cf9923ddee27f39e36c4cb6831e8a64.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1482 SHA256 ca3298f3f17c82cd12599e6baf1cadb6ed63d982bf4736deba5b999c3b145ccf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0887383f2ead929d505a8ac886187fe2184bd3bcf5f2a670a83d7293b05048d9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1486 SHA256 784f36e2c36c9c05d8ef65489b315f70e1be97f0344fc3377ed601869c4e8ca1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ea3d7c84bad83d02de4db6bafcea04d04269ab0db6a3085d6db9e3789ab5582b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1487 SHA256 21a6cce2e538c75e61e23fbc27791e8a5a7d210bc989e2ba4327469ee3f6a6b3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d56bce414dc4c35b240a2fb76cb0682f3417e8a9a02ddd52e04194b8685de4b7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1489 SHA256 cdffb10af886a89a8a7ebbfcd5efc8dac9b55c73f347bfa97a493c23871a85d5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0d16ef82f949a2ef1a59772831d2e076d19a0fe153aefbe1a70cd14ea544bdbc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1494 SHA256 842f8353e9bde3f4795b6b598cd842fa5102b68c89cdaf9256eb6e87e1b55d80
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/cf9c85dee366bf453d406f46b1265e3e8efcf16aa550d58d018d94e604bf1b17.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1495 SHA256 19ce8c872526a1e5981ad7ba77caa7d37fa5af1e3c6a2d72083a909b029be485
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e91755f06a6b89168970b0f67e7f7498ac9751afba57eeadeee2889f20ec8f7c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1497 SHA256 729f15e0b3ab002b151d5e60ccd563d8ebb7493dfab4be051526eb828dcdcdc4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1177d43e3513febb53d1352c2d605164e37f0bc0254d70f7454bb0460ab65fd7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1237 SHA256 e23daf66155e5421ab17b680dfd160b66baf363d25a30a051276c9c0019992db
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/289955a74e619bd272292c493354f7567c825d29e00c3c86b8c2903978d2de9f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1239 SHA256 32dc9b90702234d152a5afe8dddb18bf6236236e820297a76d252f5768ae95f7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3bf5704dac1b960335afd70d2c9198151ab0229af65a43243fa856c342f21291.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1240 SHA256 a583fae187913a199a8b8b78a8d5a118e138c2ddbd2707639c93c79bd45086be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/395e0123c09889b4b456744a6b8d9cff0bf335e9c78a58d3aa34586c8e86c75a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1248 SHA256 a10a7e1ba36b17ce8ae3e4c5a675f80586ad6a7936e2af4e9748f419d767768a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f2c4f4d72360ce266ad7297abe03e0e8307313bc765033e6cdfd3860b7c0143f.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1249 SHA256 9a639b4e991a0f55f4b288f9c7f22be55fcd75e4f2533feffc1db2f4aa96e67d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2bc5287693f8bcfee91c952bb5d3949b5d4754e4eee69288d912246f8fc0d429.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1253 SHA256 a52558b9c8b20ca2b82afc420ad43937d475b95307923badf53739819c0da218
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/64ff1a1d349322c5a499e1c53ba4abfbe5ecf8d765aa53b60efb90893ddfcc18.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1255 SHA256 3dc21f4fe155743be123a8ef3dbd94711258a54617944395908aa6017330f6e5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/40d1fadf5a4ad1b600935c24b9afd9a03856331486d170b159d316f492dd3f0b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1256 SHA256 f1491c69ecab87e7e9a4e7896f79092bcb7084f9b3c9d2412e9e1287b575eaa8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a29f0de3f044384ac64307af2fffbf7eaf139b1169f8dfce5f245b4d80efc25f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1261 SHA256 5c33a18168d47e34f5d701731817ce48edbaca331dcefa9f531eae72f64e5cba
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e7d7606166fae926496b4d2ac7abdda7da37965f5b3fc909a8fe26fb55e289d9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1263 SHA256 124da5880bec20a1c3a94e0c620014701076a8bdd46c0975b0baea1eac27e467
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d59c190ebc5c1f330ee027fc3e3bd659330c1a5bda3259ad13dc28212e576ea4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1264 SHA256 bd9caab5fc1bfe239dba083259f3cfda7d8bc9a84651d0cb58004c50ea692b40
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/52d527c69e4c010be33e26b1194bef624a907391c0fc50e23d0f7bed1bab3a73.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1276 SHA256 b4319813875a26420a87a7063c9097fcc48ce27e268c034e2af41f06a38b8cd9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/72182fccccf3d4e8c490424b291f2052d7fa303af8689babb18d3ffd00feb852.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1277 SHA256 085b2558c3f47bb5d34eed20e473d944adc4ed92d1e2c13498025a81deb10643
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/291a089807d705ad35c469839b2f24f736e8de4ef37a096476e9928e2b84f7b0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1278 SHA256 29aa27db5f97dfa44bd00bbd3ebb67c1c9953c00152a37472acfc4e65eeac24a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0b21299cbc976f0f5e4d15e9dc828b8f1db0960852becf2e2069ae3930404ebc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1279 SHA256 074d6ac91aa449724d9edb6d40f3baf59e9c843f0e54c33bd5c5fff48c86c399
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d90cabf21e509ca97d547cc84565e74b9c21210596aff1c62fb86b4a4bbcb11d.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1280 SHA256 ae9609d346e7541472bf3e4c522093a048a9b1fdaf2ed7b9c5d9ac9fa233f78c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/823e9da420caef62906e4009c74b2b07a6230275512bf513205ad67a49c00e9c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1282 SHA256 66a1499e8323b42654223b43b9d27126393bcb9151629247a650f27efc7640a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3a3646959d7cf23fc163a10504f4a39e0fa0b7f409b03ffadceef69625dbaced.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1283 SHA256 4e0d5e893a8b6936ebbc77c9729e1bc458d2506bbf874f57f6a0409aa3ed7a18
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bd7b977f85a5f47a84222fd8215be1606ccd441e031dde2e8c6feac26e2778a4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1285 SHA256 c59652b33ce43a628572f0007d91235c109f4483850f3b76d3724165d7fe012b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5e1cc296f66a2b604140c11d342dacdafd44b860b028b8ae0d7b43b7655be731.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1291 SHA256 0bfaf0fd0fd6a1542fc19cb08dda00a38f091c22bbfa14de5ebe66a6d4caa944
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/1d5aecd7037188b3e08afa4026e0f275b273fedaed1e9a64fae56e72a5885187.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1292 SHA256 db284cf910e869349179e46c89c9c063a01461d30802c2318cf1521b550b82c8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c6d68d66efd84da5e16dbcbb6f9b8fe6da3e2310713515583408528210770662.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1293 SHA256 dcd926efc2e8d5da121c3d1eb3dbc882b711059732cd4738fd036121de1077d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/684f4785a9a7b5c08b54567efc2ce789d6314f54f10e8b616ff1fd86051a57a2.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1294 SHA256 f4f8215988b9714724945ba0a1485a2c6ecc20f7940cd06e2df6484be70ba6b7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/534267ef5cf790b7398a527782e7aa92542e9b6fa5206ed2c0aef99858edca5a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1298 SHA256 783b23e0afd5b589010ee05feba1bf45eb564681d468edd683c0669372a7682d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b528960fee56d69e0359a5bce564d38a6b7fbdc05da21100484bfc78ac23dfe4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1299 SHA256 0c3e59ad5ed55f3d541c03889d86134aeb96e8c510cfc9d262daefa86ebcc013
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4046907e8f3464da45de2e2a5f345d5577d9725f1846afe086c070c7f5367514.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1301 SHA256 2fa7e0ad0798050332293490cd0423a24b7328bc10136196f74a6db10c52d5e9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fe998fdfa469a8c0ee729bfed96bc1f0a5ead0016f3d146555c9a3c53b3062a4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1306 SHA256 6f731c7c4722f5998a45d5909bc7106a647bc1fcf5e27291bbcc4e031b43caea
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e89706fcc0f1e3afd32042e612d1cc9eb84c386190b003503031d468bb21d0a0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1307 SHA256 d8cdcf32103553ff475bdd7280dc849f05c3aeb996551421026c863357a1cf22
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e3e70e7cc31d401977919984633906b0b6618e9a25c7c19664442f17f4c4b91d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1309 SHA256 5b4e3a105b789f7bcf600ffa556f9de68dccdb67fee2a1938a80a0122af96c67
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a22ec5627f8b132e3c35b835aeba3d669323fa7dd03435a7fb93feec429c1163.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1323 SHA256 c80ec7886bce674813c048a03483b7935281249278d81aa7ead50ea71b0b67b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4be8ec65fa7db72a36cc284a50efdc47e3e1492c35a4a69355f4c099b277a88e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1324 SHA256 41cbdaeff81059bfa828d0fe2e9d03808e204fb74334655db8858289a5b285f0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c02f40cab915819242325458158463bbe475796d88611c41ddcaf6e70017dbf7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1325 SHA256 747b7addf948dee9d9c0cd1c5d48aabef91ef4dd91c9fa90fa79a2b6b0314adb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c32d1b00c62c1cbcff275b26ef3adf99be3d9118763a11b479192ac025cf29df.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1326 SHA256 84bf425512dfa81a35a07048cf57edd6bbb3dd1389ae468c6c24b0ac6770108c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c6d3e6a4750cfec6a71fb6889c2e224713cdb4aba1c429a53f5a110f7e2b0d36.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1327 SHA256 7fe80cf3b248f307ca5265e02f1f450b5187d1c47464c6d6bc231a67b28b9afa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ad6397d31b9f3fda1a69f19974a8e545633da30eaa8e99529f171ed06e39dc7c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1329 SHA256 7ce4047487d5e380f8a7b07a80019c4d4e409e3de05c45580992661512b227b4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/743aced6d0e3456f5231fb76b9dbf3374b26ce290e8b59bb930937a734b17124.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1330 SHA256 358fcf00365554eecffd0fc0e5be2df18bf09e2e04175aa7759f09976783be5e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/213fbabb7be738aacf7218a825e4f99d9a56663ade5b1e378f8d9acff8c52e2f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1332 SHA256 2d30de10ce621820983aa9ed585bbfe60e20b2c4d86374929e270690f66de690
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3d272e2d8fac1779e584fcf7036d90894f5263dab58a340edeb0d6f7cd757ab1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1338 SHA256 b8665c617c59889b60776bf6d397e20b208305826e3c71b58c5ad924763810ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/61cd58ccc06a58ecb7e2145c23e967045cbbd446e288ddf907306eabd5256739.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1339 SHA256 752871ba28fa95095a5ff11e99d4ba0b68bad05840145a0f7d680de76344252e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/998e2056d47d7ea428e8468282e6b64aa5ce239eb3fa755b5466eb2b6933c48c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1340 SHA256 22307c97e16379cb7ca53743be7d9126bc4f48402069711fb7aa7ea61735c8d4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d3a04faaf512734ebbe905a9488112060db4916a015734e2ce75b9783867b66c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1341 SHA256 16892ae2ae9ae8150a6affbc95ffa8538a03d1ae09d7df151203ca9e79be9684
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b26365737a718087cf91b2ac0a4708ec2de27738640a0b69f85972635afda07b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1345 SHA256 052d199a9ba01ce24c5da13201bf4c62d866dcd6a0c7c69bfae2f86372f58829
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/db004be129f014b5d5d3d11d35692fa5541971926617b63f74aa7dd66a0189ee.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1346 SHA256 56c14b35f342245af43128eb6fb6546eb7af905c49cdba8a7148c6abec3cbe88
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/795f9a38886a79ed410f6e027c9b4e42102814c1e64c36f5a78c922c43cc354c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1348 SHA256 8aaf2883c728873430d69b2cfe7e4d90b365f3256691d28fec13eecbe9afcb6e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0d08703da471b9ea01ff00355d50f7dfce8ae5a1519356264f71bae855742d08.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1353 SHA256 abb6e6338935bd0d12d87bd39c360a137c7287854f5ec34dca3696bbfe98ebfb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/542d96b95af5f9443e79fc374eaf40b097a12af073796171a8b0a2670dfea861.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1354 SHA256 531fa3258d93dea650c982dbc0b2d5c3dba7bfc948a6b1333c905db034b2b470
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0421c2edb02af039ac6cfeac8a6b671e2daa36fa72fc22dd3699f534654a243c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1356 SHA256 a7461ae19638f26abef898512bd3087c4a53d730ba3811fe32efae1ddb733014
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b316782386cece8305a21cbb4b11f5d3b44c2565a06c655678c1d8586adeb1d2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1370 SHA256 0ec76543248341077a86e1cf8e314f6a8bdc4956f12f1be68e9ef3dd70c8cf91
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/233eb71895442028eabe56e3ca0438ec4a013e32f59ba5e22ee86db9c731ee5d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1371 SHA256 dd03dcec4090582d584de7fcea3ecb28a3ed98164ad5e507ab93fa98e2eeae4a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/10161bcba88c286e3d5bb6a87027d9ef720cb1e3638f35f5dc3915c59d540b99.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1372 SHA256 0e692a5ca641c512ad7d93102b1293f7a565e5186f3cc2493b78809d912bc706
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7ff1147a873d81755940a743e9845cbdd9d9ea1934367ceecd8c6198c6fffe1c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1373 SHA256 95850a7f2c6297fb9a94f30113f35ad82e0cd308f1681199bff0d95306a3f56c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/47b2579ec9f14a13c1671656280bc623dab383b29cdb8acb09be4a583595cbef.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1374 SHA256 b8bbfdf9e7896895b95f49f0c07e44e55b06ddf5f9dc97f1e5f2cef359d76294
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/af3aa2850440da991230da167b027c79f450f1e00d9a6c62eff44416d2bbbe72.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1376 SHA256 87b517dcbb6c01016316c56f8d8faa882e28bcbd86ad1d52d268a893c2fa7c20
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/921a1c14ad68f41006228e40b9fef3c4e9218e46056a92a460ffc71f07ef8e63.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1377 SHA256 e03250dffb4993a081788d2c0ad84901eb58c281608b6e5026a104372624de05
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4866809ec232d905c157cc7c5cc003be471e72a53b68cd42f25d3590f8252614.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1379 SHA256 dd22c8c98cf2349c8354121de9e2fbbc835b1bb8c5e88450ce411c2a6fae0a9b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/41fa16bf88cf790de3ec959fb324b9262337571bc918c22c1fdfca9bcd1d7cf3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1385 SHA256 e4c84b340d819a531278ea7e3c45df49953d3a8c0de10fc8c5c9bbcbc675da67
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/edf19c345ab62b2de3093d6c9e7e4ad6706ccb027659b61f73e6c0f51ad52750.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1386 SHA256 2b7420b227259f6f767f396bf52b201136ff10dc2b8c8e0de5dba6a74fba777a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/786508f9fd02eb95984b813df055bca2859d4898a3fc7cf9b746339518efb842.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1387 SHA256 becf2ba3495ac5e331f0bb1b45b2dfc6157439322bf8999b76ae56238dcc92ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/de0fc5a358e37e2dc1d7eaec0193ec1ad3debc31cc149de5bad15d0e5b7e07de.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1388 SHA256 8b5a2db29732497b839def33c9fbe47d7d7fee765a102a8c01b198c69589c7b9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5816f9d6222db7c878cf533186f6b28fa5cd8beafcb1a30478fcc1445c38dfdc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1392 SHA256 fda7961b3b92d34632a3298cee2ade80f05e0a802464e076dda47c2b26d0ffd7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d680581e30c7929e1fd6d2d2b4658a5526c357b8c68a7371f4b6489804dac546.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1393 SHA256 f75b83028d02376dbaa34ef66597bfe8238e44ee28ad9e2cc292762c3006a9c6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/89b03d1929941617c90fcf3d4297195e2eafdeb665559bb8d133cb89b7eae3da.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1395 SHA256 b17e3a3b837feb943f5d53f15afdbbdd59053ba64b621a34be53753c98e0d100
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/81c013096d19ebe5330d030055faed0654a50a2b02084a16d7a9276844e4b225.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1400 SHA256 5eca55a45d8e4c84e6458d00a9e95a1933e874ba5b74779f82ea850cdf66d584
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2816160244313b631361d4c0ce2a75309c34bf32c838efbd93e01e4f17edef5d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1401 SHA256 fcafb19f4dad5437533217a22cccc56ff3baeeab566d46f8f25b7e684588244e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f5efd9ee341bc1fd785c0952383310740152e328f061d6bd11578a02e9ee0b0b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1403 SHA256 67fd06e8b61793b62de41f6eea6a4b78f6ff60e6030b6053a626a41f9010e0fe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0751b721006aae06b2da9d68f5b6e2b7b8de644cbba6f3bf2d32f05b180d3624.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1422 SHA256 520afed4f1e2c36ad1a542f5400d55aa025943a67d18a3bd9ebc1cb4b49d4464
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/10772766a82a74c75853f053ac016cc724f8f358c11b05982cfdcf15620bd637.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1430 SHA256 9ff6d3820d29008eda6610b8e424d9f96bdc23f8f77608c1c1674a820995870a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/825d777df2f2f14cad537b0152bd4daaa3dd12f49c39c49031a45fe2a09c4b7c.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1431 SHA256 0127d7afa82d55ffb0a9fefffc1f780e55d40e6076081ef9d25b2bf139430459
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/22afd71ab8a4948f446f4e696ffae7a3978b3749dee80bd004157e7ce8256699.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1438 SHA256 47e0c157ec9c01daa9c066164c6371f6770813d9c8d5dc18ea140799063a427b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/304df7c68c094a257ea53c57839bb3445bcbb0c06eff9dfd6328601052370ab9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1446 SHA256 8245dc23797e89d69932f8cb05837a8aed6918b918ad32dc7e84f30cf1ac4b58
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c3c0b8da0e6805d385cb2a3c0207ec05d99a0533a3fc469d5cd2e6adab1715aa.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1469 SHA256 e9813c8e2be43b576731889043526c1a9455c7be9d93bf66819f9d0284dd4bab
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f5ac9b840b81fd69b62bd79d4fe9193fbbb3fb26ac11d2e50b4a280dcca1371f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1477 SHA256 4f3b321eee005e65bc7689929e7be92c8d616fc5534bcf7858a758139bc9f830
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/542dc31b12e7391b14afb20f0947cfa96b9cb3725661f87f65014a8e5a254ae2.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1478 SHA256 e72db21d1a745c39274b206b20bfed559d48e23b377ff51a9add0d95e74df405
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/f6b7ed395bde1163df78231605b0a8f68052c26221ba999183bef97aa6ad2d5e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1485 SHA256 d546df46d1d1026d750e45688fedfde47c9a15588fa51d66c00b85538338bfa0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/304539426487f9825d627bc341b2827463b97ca79fc1477f90ebf50df54e8635.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1493 SHA256 f5b854e871d3f455fce0318b5013f0359fb1f92c036332dcb1b518fbd3bda0ab
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/400a1c5c083dbf6fdfd54a4eefd9ec9093a602aa9cf88bbc35b94b0bfbe475bb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1229 SHA256 4d8d7c53c6d030ecbf74fd6ad5288f95a98c3cd4033a13baf10c3a0bd6c3a404
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/29a735072974cf673ed9148e62c9390ad9985e5d8dc6a1a9e8a2a7c68defc546.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1230 SHA256 e63784bea86eff75f688fe9a1b6b83789980f3c5eaeed6a0c0b16df3bf3b7044
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3dbc6a34bda0376061eb690ac81d2339a1552f6a2c26206acd67abad4dbffb98.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1231 SHA256 0e1a90e69572a82fe56f66c5cbee34c872d774b2f94ba9aa5cf87fd0a00f99d2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a439482ae246bcafea107d155fb1cfbe3bd2b6998ea7d137654911498c3dabce.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1232 SHA256 cb3740bb9570fcbc09959b2d4eb2f554dd4821e8457f347b54ccbad555cdf461
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3b0771b6d6d172bef14a9d2481a7b78100cf7456b832db1dfaab1b7e544f5b74.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1233 SHA256 af0c511ae65e4a206fcce9441ab7e8e8b764456297c4e962e92eb83ce6b504cf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d20036ba146c036fe496b20619c201ad715e4c8757e1e8adb9fc328f8417aed4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1235 SHA256 907aa281df968aa5bf6976fb0aa387a3670c29df9c47c2eb22c69d69a3b426b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c983a91a6be8730a23735422fa3658585a1fb0d35ba9bec5a532942cba9f3991.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1236 SHA256 df002cc666af57ce006b07fbea71994e29a96e8af3d5e33c5607620f69102e4d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7246aef399d5e011d52db1deacab718ed7fe5f7e96f7a70f6d51da73105d6721.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1238 SHA256 52f32d8282476d86d0f376715a737508ba53adbdf537fe9c5afb7707a8ec4027
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6937fb7b373c36a782c76c46dc0a0286d84828722646f1cb96d65f72507b7da9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1244 SHA256 1226c53fb3185e375eaad1d4ba8a3fb3e5fa7d0a83dfbedf8d5f22f2690cfca7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/61d8c9d141d10e05d783cd97b480d9300658c7e3b440d3504f6d9172ca3bc4ca.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1245 SHA256 05a7cd2cbc3a3461c5eff57a40d7b442e373a96c87f2f7659936a9755011d0fe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5a49d1f846a8c333fa5f6f7228f1e39ee5187e7021acfcea907f94c82950a146.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1246 SHA256 3f123a83ac24b8ab04b4c212f65a26b81b632228d2dbf1808cfb8f4a05589328
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c2fce995fdd821f1f0ebb6a37754fb59f00de81bf80f78f9de9127972a0ae498.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1247 SHA256 4e5d040625ada822b7680908d76bddd04d2dccc0fe228be56c8a7888e0e0791a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9bc2b5f6ecb8dc74774138d209d9e09d63a38efbcea3b4ca67f75363326829ee.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1251 SHA256 68f9e54d86e3b0a666991c621d5114eaf05a4f4e5716c78e3b43a017ca963e65
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b9f8aa845a9fdb259793ca86774e597f2b800a0c96589d8668c0a91b6e9a3459.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1252 SHA256 9be9f2e9dd0134bcb26a22c65be87929ab6420cd1049406c171e089cbe7da387
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0e4a1e5e47a4c0abce978a3e86cd99f24b2abd148a090ef9856800a72b915a05.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1254 SHA256 a71925631e211b0e9813ba76d300ed9ccf1adacdde4f79a791d4c03867443e70
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7895b49384f10c9f73e06692b71c4a6d494fc20ec2561dede372ca882d4e4a1a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1259 SHA256 5955aeb6ab30dac4da78ce31e4da7146be9d1536023d4b5828c7246a6d5cf3be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/186d6a35a1dda5a6dd55091092e390453ad36da76797396ad787b18dbbec2941.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1260 SHA256 e50106c21f7d743dc12a787868ce50814e167aa71cc69068987610e5f378c87f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/98252df578159407ba08f8bb7929ac550a6a6c105b6d5276e8ebe2963a44e1cc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1262 SHA256 9759bce363008ab6d6423277dc409e3835d0bdf524b3039c16f1104eeab30be2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4738377d626d58a5746e424c3e5e76d559866c8bb3443c0b4f6d5ab5341634d4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1281 SHA256 ffb844fda421b4895948e99b4f8d93f7cf22be3f0c66725ee7a6cdeca0a82136
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ac2e357e880a4bab3113b3c33642d9da584f9e981189e7c21836a9ced1f177b6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1289 SHA256 ba2f79f05c3c510d4e2c6cdf0fac7dc4076f97f980d1c0af2fbccacdf1e87299
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2414606e9f70a1fc1b818a0c0ca99d9002419d57361d6a195b86bede0e9f9bbb.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1290 SHA256 6bbd42e3f232b961eaffdcfbf8cf272180977c1117cdfd0adf4c137f6fe9426f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a9814fbe1509fffe1f0f15a42e331aa85e76bb939a4a07abae2df21727702fd5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1297 SHA256 52f1c2ef12d15c1aec8cf6f6e4ae0982c09cd84e3e09e9c1be9f0c818ac3ad82
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/093c8f50166b1502226d10796f39ba25a3af28106c49f7e1cfecb40bfa1de999.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1305 SHA256 ffa6dd109d2aed9f81be009936c6ccc905fdd65cafd93f52b8208bdd0fe3eb9d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/99ce449f087bb8d3c8f546b990561e896a50ea62c3665a43fc731a08eb4f487e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1328 SHA256 6215f1bcef182da149d74f09efdb0b790fe3fb1374b86cc784839f47ccd68f4b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/147fa375a03d46e8cff4df4735d5f9b6fe0a80861d44a497e5d381316911d4d9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1336 SHA256 10cc6d1b31748e6a2e99dbbc3265fa095f98c838dd193839cc690f04a50ae3e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/435ecd17d708ae31cb792132f352609c5390ce866c1d5d775506fc900e97ba10.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1337 SHA256 1058c749f45410643d00d17ceface0e4c1de0623e44bd5cdd8e452b780c3e5f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/425b4a1c6b91f8ff2ff1df21b4297107207c0676393ed38e6543daea7e087eeb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1344 SHA256 1933111e57563c220a7eb477120e9c23d5b4e28cf2d35349632c087b76a777b6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/acc7ff07750a11f70d12678434b0186d925ae97a931cc4fb9e879d6fd2c3b5db.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1352 SHA256 0beb6d5c0adbd5cefe122eda248dedea59865eea0123fcab04c14cf0cf3b1c12
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b3b27fa3fbea9435ee3151edb1b4651d610548478447b704965d5a979960ceda.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1375 SHA256 cd0315ab2b0ffc37ae07a9ab07a5a290a466c5e30bc88e31d252d6067eece773
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ae54bcb63850e350e928f158585cee23e43484cbb8c0c78f5ff468734b164f4d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1383 SHA256 9d413e96f395d89db775b2ae96f2aa73a65e3e317f551ba1105b73bfbd9aadf5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b1d5de2df07ae46e152d79f5f9bd05381faecfba215167a1bee6d526f598fe42.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1384 SHA256 d5152d47eb4d616a5a0fd87b77b8f70f6ed630b360b51c1f307915d86dde0667
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bc90bd76247ed5852a6b4001533c9a14357ed7c88972bf591306e6006b1f3c4b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1391 SHA256 4264bc89db9d2fa6540ddb79955f0cf23ae31e1fe4d5cbc146d2ce9c5ee73e5d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b4ca5ef725e0577455a19c1597543eec188f16017ce7a339b0a2a6c008fcd4b9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1399 SHA256 486ad7bed3449335b72b5746e137ceb694ece0d225c17e25b93360edab4f3ce9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9fa35cc4a17afb192d31b5fd66e0479e25992c50cda70f531f680d99561272ad.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1407 SHA256 9445da0a07269f6e7de26546de00e4ba4f5d8446b7108aada90623e42801114d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/381da72aa8308c2c0612f497f05d7ec70485c31f88d6b91f268af8a1d5434469.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1408 SHA256 9a5ffd83b963661e6029f93e79ebf6f175d1bd90d1a43cabc63c095057ddadcb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7e19fa71dc906b85f4d07c534c430ec5b4bf7c8a24638193b849bea7254829ed.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1409 SHA256 8216be4cece025e92310829a880c37117506bbb078b3d1c147f578423c22e521
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/75969e76108649ba947086340e911fa644548de45a9a9565937dafae1ea96b93.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1410 SHA256 6cab0e657f1dda5c4997fd5b50fe012217150bd6a85272af9b5ab005c24cfaff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ae7d5871bd0b7bd233c9d4266a908cc0d5f4344ec6b871f747abf6d773df47b1.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1411 SHA256 a7f458fa9c3819b719594fedf3569fb345422f196c5406148643b7bdb3fe54b1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/01492ef11e609a0d83f1bb2c40c9eb086bb4ba91e0394748bb817ee230f98b7c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1454 SHA256 e6b2ab4a458eac46787fa07390b7d270f6f6425c138e92c64beb8193088a40e7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7c1d025a1713d782aae0c6bf893d0d5866a191a9335abacd5d708d14d992a648.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1455 SHA256 1890eab86a3b20665490d51b507b759c22fce421200b17e5d01ec1018618453d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5e40ed5cc4597cd22557ef96dc1d0f7123845a2fbcb6eec988bae57cc3295e6a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1456 SHA256 63c3bd1b956f272795127dd614108157b3cf7799e8382a28cc3152393e060791
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8328c5213d8c8157b4ac18115b69561687493e318e2ce565a9f2959480fe4849.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1457 SHA256 04454b6bb7ce585d59b31e68e9ac8da31f22bd56b52fd36e2a6b10f85dbf21bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6518c6082e08cc684929c99191c4e516aeb1e0372f7a83c3c24750ee349ad7a3.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1458 SHA256 fa5be6df3a6d988ef12a6be6eb3b449783daccab096b937f0d7a23e5b5f4929b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/88b19c80a2f9b9f89e94be90d6a4b5110daa6157c40b023d5189346ca505d9f9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1234 SHA256 f60581569a8f24902f1e77a479d10bface2649b9d977824208eee8f6d7958ca0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/efb5cc1be25841090f3fdfa45527046bca2829adff3beb64f49cb661ddcc7a63.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1242 SHA256 757d0a072867dd6bacc0be6c367250df4fc888ad1678c464986a581a991090d0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d67c28cf713ac93837b905a7d6af057e1b894e6928d6e978f69f80444873b4ef.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1243 SHA256 c1eb53cb6c7245fb005939a27448f16f0955c59c83890f33d09de06da05e3b35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bdde5a886cf0712927573739ee93ff3182bb1d57969f93387cfedb0ec14eb6f2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1250 SHA256 c3b1ff4f4fe8ed181317314f65cdea15351d57ed0743bdfdb17b04ac59db9476
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bd7fd6fec3b8e7866904580392319b0991a490b249484acbe99624b03538a31f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1258 SHA256 fb4d4bff1c106b8cea7184461e400c90a381204146759df491a30a723d0c7fd9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c4f328658afe87126d65bda494c1de037bd51bc584426681f126361358abcff3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1266 SHA256 5e6d6db87673f0a4ddb2351ad4b1167015dfd241f5096598d81ccdb1deef9b5c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b77916745c95fe0186178228f71e3c25933dd8f1fcd58c324215a69771d7dd13.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1267 SHA256 37539233d1aec403d7dbdf34a3e0fd268a40411fdfc5dd373cdf67f27c905191
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/7820d49776677ef4cad90fa19f36ef85af886f4ba1e049d807cf035e45a2e850.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1268 SHA256 3f4cc4ea077f517e6a9986881cb57cefd680ea824249c3c32129f4a50077418e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/dfbe39f2a153f07a010883ce46aae71c6380a2db7026be0190bfbf75381108c0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1269 SHA256 62b806bc606b1dafb4a2697a8736cad0553d4e1a6a5d31db10d2cd89fc8d0456
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e819e358e9374343c2f6d2447764684b9f5a368635243a2d7810bfb351824565.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1270 SHA256 6cbd54f63c89087f26de8d1a19870367390423e9ba10f67f52184e36a58eff30
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/5c97fa3ef6fd30763a949294ae9bb24ff061cbd8e742dc219b0b19b0ad97b01a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1313 SHA256 990dfabe2168804d594efdb92a50b797ba2ea1f72c73233f957201e0a39027bc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6f0c7c1f424097a41b3c88174cf49db8e815426f8b0136cd6f3ba3cdbe36e16d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1314 SHA256 978d68b40bdabcaaff8d423be8daec778e3d16ba14bb75a7869db5d581036c45
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bff4c35657d88e1276809eefa335c466042298c5567fa8f81b374a540108eca4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1315 SHA256 3d63411f3a03d1f3bcfaec57e8b878fccf42b4a8350469e40183c9f81236c835
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e6e740a38d5e86ab4e3f2015f5c72efaee3347b4cbb852f74e502d5e5e0b5774.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1316 SHA256 b54500073606240f45b8a3286b6e7ef1b27161a9c95b4eb99f3af7c13104bb8f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3d89e21bd2a55a2c3d0b91ddcc34dbee83d3bc61c7e32349706112a0f04480c6.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1317 SHA256 a071b93768aebdd2dcc2d9b80686bf07a13885ff048eaea18ec56c5d860104cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/95172fd11a873244c94da0ff6101e31abf700ecf50719b523aa3c464d723e8f2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1360 SHA256 d0ae9e1f1ef5245976c83422eeed2f8fdb71e2dd2cc1e2e708a5253e376eb87b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c9c8b525eee8c28a7db094eba92ab524d5dbc97b22477417f38322770de3e0ba.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1361 SHA256 c59b8b5b5f8e9ed8c80fddc380523cfa3f268945e03a31c8bc85cbbdd1749044
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/ed53db89d084720bb4e4d41d8d94081462bc07fcd9d3c0bbf5fbbb9fb187cfd8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1362 SHA256 7ad442acf4f0e7191e24bff9fbb17f15d6183ee1767e7a96d999ce1ac3e3b118
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/8a7383d7b8dc195294c1f9af57827d624c4e95e6a03a9dce552e2810b15ed910.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1363 SHA256 08f2fedbc7f5f0fffa3465d5a8b8aedfcaa354acef7785bbdf87b17697360e2f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/4f1c4159b309edc11865795c610de442808129ed06c06e2a44812bda35c53d78.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1364 SHA256 6786dd618d5ecc0cf72e0923b7277ac6af62f92a08b3229369b8cf49dc508b12
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/903bbbee94ea179cde702e1bfe913c09f04f2351268d2ff23d9eb8f533c8c238.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1219 SHA256 d68b17ab6457fd9ced96850f75d74461a37678f4079b7c00473225dccd56320f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9e4fea0455f1af54dad8f80b9ad75ef167e7c481c7969385e9b23848300fc171.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1220 SHA256 2661eb0b2531a83cceff6cc91dde9492938f700ff2c4aa66c4da1622940b74e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/b711439642c13b3d504768294534555fba4f0219c16dc6df13744820f8a7e283.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1221 SHA256 2ce1ea9df3bc20923b9f12ffaf27e1402fd5291cdeac06c32a5a1071eaa83bc0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/51e1c88fcb3b0a3c5908f6f52eff409167ac21ecc182d289463b4fd8e0f60ff1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1222 SHA256 0017cf3c2a673dccc0b49c6bc22bec7613169b0696ca76d2a2edb64643e8b5eb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/3bd438025d0881bd85e3dd6eb07db75e151bd0227a0c48d033719e20e284efc2.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LOD_FADE_CROSSFADE) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1223 SHA256 87d575d05a74714ec3f5cd89fb996b675dfd02af11e66d3833388331181e56c9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/d239ef4e3c8f1f3b15117f582663036b62ad6770578977c93493b3385f896d2a.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/9e4fea0455f1af54dad8f80b9ad75ef167e7c481c7969385e9b23848300fc171.hlsl"

#endif
ENDHLSL
}
Pass {
Name "ShadowCaster"
Tags { "LightMode"="ShadowCaster" "Queue"="AlphaTest+0" "RenderType"="TransparentCutout" "ShadowSupport"="true" }
Cull Off
ZWrite On
ZTest LEqual
Blend One Zero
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
#pragma multi_compile __ LOD_FADE_CROSSFADE
#pragma multi_compile __ SHADOWS_CUBE
#pragma multi_compile __ SHADOWS_DEPTH


#if (defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1510 SHA256 914521976f35bffa7de3e06063d0f6580f67a19d974f515c75882cd3699d37a9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/fd898efdb5e16ed01fe31787340f48499ad367021690445a5985af333889b898.hlsl"

#elif (defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1511 SHA256 fde0fd832a35883c48d3f178aee9c433b9b1301db438f73a8d55a0bb88fd1f25
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/c2de85477309059a790fe0e0969f6bf5678abc0a0b0294b6c33a7a125c41d386.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1506 SHA256 652af547ee654b96829873a23bcecadbe9799f16150d0b8d7c7a29850cc109e7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/70fdc2a49cc17c94ce58c54d7dec6f65011694a1c9733124756f5bfa9d801cfb.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1507 SHA256 19119970f3aa6f0f683fdd932c5fb75e13520659131a5195968683f752743a67
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/a427eb1af119d06c72d52af25a907e69aafdaa2900b68b2317afdfce0bf257eb.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH)) || (!defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1508 SHA256 f7479bff44ef166e1e485ea7f925931a28cbda5f17f81a0617c49ef93706df40
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/93b29daddd6c9fbca67caa4bdfd034289dc85c24baf51abef0d3e364b34caf2b.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH)) || (!defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1509 SHA256 74ce1645bf64fe2265458239c525b023edd954905fc26629800e162bfc0a1125
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/0eaa9cb5d552bf5765ecfceacd43e2b4dfd94c07a01e0a77f376f1344887398c.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/93b29daddd6c9fbca67caa4bdfd034289dc85c24baf51abef0d3e364b34caf2b.hlsl"

#endif
#if (defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH)) || (defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1521 SHA256 1115bca07cadd46ff968fa031555c1fb3c1e4c03578f05c82075c1e36e8b7f15
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/bb35cb580d51ad786169be9622696a54ffb341179e214d1a3339b91b44281169.hlsl"

#elif (defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH)) || (defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1517 SHA256 f03165ced6e1c40507d99786bc6346d8c95ee17f436d06d73b06f0d1a196f6ba
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/2bb540ffe9d705bbd213311b488c3d343895adda753ef7d7411a24e2f883c15c.hlsl"

#elif (!defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH)) || (!defined(INSTANCING_ON) && defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1519 SHA256 d4d23663ddf73b4436007b62eb75cc575530a214ef29912023ca2141f367364a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/e6a147c4097d13ecbb5b95739716b0d65391db8fcce5d6021bad56a65bf1aad4.hlsl"

#elif (!defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH)) || (!defined(INSTANCING_ON) && !defined(LOD_FADE_CROSSFADE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 1515 SHA256 8ef226d6f225b5132e1471a007c0f8e7492443e07df514656d2c4ae822338829
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6ea466a146a819eeb5bbfe14a14018f43a3e5b4d95b232403677b67c560c7f9f.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/NOT_Lonely_TranslucentAnim_NL/6ea466a146a819eeb5bbfe14a14018f43a3e5b4d95b232403677b67c560c7f9f.hlsl"

#endif
ENDHLSL
}
}
Fallback Off
}
