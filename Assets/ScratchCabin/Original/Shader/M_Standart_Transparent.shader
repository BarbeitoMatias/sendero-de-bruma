Shader "ScratchCabin/M_Standart_Transparent" {
	Properties {
		Material_Texture2D_5 ("ARM", 2D) = "white" {}
		_MainTex ("Albedo", 2D) = "white" {}
		Material_Texture2D_0 ("Normal", 2D) = "bump" {}
		Material_Texture2D_3 ("Roughness", 2D) = "white" {}
		Material_Texture2D_4 ("Mask", 2D) = "white" {}
		Material_Texture2D_2 ("Metallic", 2D) = "white" {}
		_Brightness ("Brightness", Range(0, 5)) = 1
		_Contrast ("Contrast", Range(0, 5)) = 1
		[Toggle(_METALLIC_CONSTANT_ON)] _Metallic_Constant ("Metallic_Constant", Float) = 0
		_Metallic ("Metallic", Range(0, 1)) = 1
		[Toggle(_ROUGHNESS_CONSTANT_ON)] _Roughness_Constant ("Roughness_Constant", Float) = 0
		_Roughness ("Roughness", Range(0, 5)) = 1
		[Toggle(_MASK_IN_ARM_ON)] _Mask_In_ARM ("Mask_In_ARM", Float) = 0
		[Toggle(_USE_ARM_ON)] _Use_ARM ("Use_ARM", Float) = 0
		[Toggle(_USEALPHA_ON)] _UseAlpha ("Use Alpha", Float) = 0
		[Toggle(_ALBEDO_ALPHA_ON)] _Albedo_Alpha ("Albedo_Alpha", Float) = 0
		[Toggle(_COLORMASK_ON)] _ColorMask ("ColorMask", Float) = 0
		_Color ("Color", Color) = (0,0,0,0)
		_Desaturation ("Desaturation", Range(0, 1)) = 0
		_UV ("UV", Float) = 1
		_Opacity ("Opacity", Range(0, 3)) = 1
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 0
Tags { "IgnoreProjector"="true" "Queue"="Transparent+0" "RenderType"="Transparent" }
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardBase" "Queue"="Transparent+0" "RenderType"="Transparent" }
Cull Off
ZWrite Off
ZTest LEqual
Blend SrcAlpha OneMinusSrcAlpha
BlendOp Add, Add
ColorMask RGB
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
#pragma multi_compile __ VERTEXLIGHT_ON
#pragma multi_compile __ _METALLIC_CONSTANT_ON
#pragma multi_compile __ _ROUGHNESS_CONSTANT_ON


#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 73 SHA256 2d32f81b499e085d496a55025e9103993d61ec0671fc72886ea3010bef5e7476
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/955623968174c2948c5b55640887a87ace0645818a1532cf2135a684ce989ccf.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 31 SHA256 144c983938b815e346cc61cf2c2e6266dfcbaae792fe1976d0fcb6d9a0518656
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/0feec8f1e13dbea2d22d912ab2822971683df0583d29303455478868b0e5515a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 59 SHA256 a391335bd72c4f181b9540232a6df6b72f6092c8ae7def260541a0e3069ec1b1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/791812aa69813bef94f55bd9e8584942dd4f77974937303b662bfdc60e468f31.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 75 SHA256 9296f2b3393fa1b992081b4f9b628b943d11ef505489ed05faf51b003b691a53
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/2da6f406743783e33bafd69c571b65b0c7a200a8caaaa6b6613f8381175b5445.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 17 SHA256 01dff00f3e9fdb6de02c84d35a94710e8873fc65f7a7f83c63684f5218cf2afa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/ff66dd32c9e1c34d4b7d5a0bdb9acb3dcb8a33b589900a73c0038fe9f13a5047.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 33 SHA256 148687047f9e3f06f52f39396d70602aaf6ec16d39c3268ab9b1e6bcf51d9ecc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e6ca4865330ef6b6d483dbfefb93dd2ce14856d966b68c425ea890d52038c932.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 61 SHA256 5c19e7c775bd1c7953e444b2300cbc9a79ea0a275c8090aafd7ce2f6fb5de769
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/6183ec006bbbbda181b2b95086ff15b890299ea07245b454ce6df6d506765b43.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 65 SHA256 3d75bdd0c26dd10cffaa1dbe5be09581f349e535cd92943e2cd48d0a5440ebb9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/ac64fef835f046b3d6ed37e8336e98cb9cb82c7dc8a05d3981953a58fbc632ec.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 19 SHA256 5f4305e3bb91630d20c63f32584e7ea4a2e6e2f3c6930aa644a7f9f889e61217
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/94015ef50f89ca5da136a875f884a99311071c0fbde7c83f48147dc1e9a91fd9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 23 SHA256 1cdbfc73ca4a468eb1003d788c8e138cc493c3898c170da94ff2139162064f47
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/53756bfb1b39352c045ab1ebd93d5901c840c8967d8463dbcb9a0e624d02485d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 51 SHA256 dd895b2fc16c3e497832dd8cc23cb41721670b40deae4e4c180f1bcb65b88038
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c455dc8970815e417c02169f9bcf9b134315c2c045db7391e31d32597b4da4d1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 77 SHA256 51a42c394622cfa1a6fa6435cd416cb253fd22395deb61cf13bc38445aaf3934
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/55a563a8ad0ff20d06d2808847d3bf3fcf9dab7a3be30feb6f408bd67719f52f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 9 SHA256 206fe3ae2aad443989948f6b95083d5a1b19ffaedfd937bc6223623af8d89f08
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/fa21db9ce440a4e7243ba45fc996a6f8f1d97d4186fea8c50cc786307cf15b43.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 35 SHA256 59446f9caff0cb3f532c7a729766de573d2014a150f6863e9b3b4f69f3244c90
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e22cc7861213d2af90c68aa076ca61ac4934c12986d03b2ebe56f661a93defe9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 63 SHA256 49f4913ee01b3da5137f4c0156a62e2cccdd6845553ca3c752e4f07828c35543
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/3d309c907f4cb593e702c9cb6abfe61811f8ae803e6d7bc8775e245a7ebdeb09.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(VERTEXLIGHT_ON) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 21 SHA256 e4d0180e5617064cdc1d7e95d904835e6e5fd6f19044984dd89b334dc1688ffd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5b5185fa0b651373ec7e53125da36d6005e39ed873d070591440f39869758ae8.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5b5185fa0b651373ec7e53125da36d6005e39ed873d070591440f39869758ae8.hlsl"

#endif
#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 177 SHA256 7bc706898671468a818f49ee86f947a432d4a066f3253ec3f252e2762d64c477
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e8c538eaf16e20294faaf3202b70fbcf26f655b438e20c5dabd3079de1f98d40.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 189 SHA256 9c9c1093cec768b4fe800d8c5f27df3039e61c2c44fc725291ce81b46def1819
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/3a07e8c3069e0e005914ace9a505ee379bcf043f0951156d229d475dced18692.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 141 SHA256 b77c20c7434fac885aa66510060e9bdb395091d36734b302233bc6446b4c9c1f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5f3d3ed77b73343195f8a643cdc3a3ebbf2e800c6c3ba9f180e3ffd8aaafb4b3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 153 SHA256 b0980734086daab09078ebfa201280efa5b8b91aa436ac39cf892dd5a8ba776c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/ef39ae4ea6ff7f176e059c432182d64abb079d945dc1f4fd8fe08f05d8668b36.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 165 SHA256 d0e0d61fcc8af90e962278c948b3a2c8bba06f3b02ba429b094ed2d10f143c0f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c85129fd2349ea788145f52bce1436b1977163f590065d57c87b29dcc9e57f2c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 173 SHA256 09bed5af1e2915618aaa3ce9babaf3094209e312ea658dfe2a89fe2b3c8501ce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1fb55944caa4c50fa2eea834952021fe6b0e55300444ce9a256d3205de588728.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 175 SHA256 7fe3f9a52436022a414a7860ddc37f7a554b77d7f735921f9463a1b811f7a682
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/42d84a5ce27820f27422307f463978691ba1a74a3f9b224510c6b84c3d2aaf12.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 185 SHA256 b8413e2d6f51c4b766de1e36d365af229230d9758bbbf0bbd2add7c07572b193
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/4d65a6715b16d03fca306c06ca9fada86db6e255f8b72743d586ddd17483fdcb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 187 SHA256 36f241262c80625be6d62ac95de5d261c5f2f243356bd379ef4892b36daa1307
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/960c3cea2e6a9913a12cfc0cc090f58027d5450eb3f750bf3ccc5ec5cac124c8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 129 SHA256 9b0a040af1eaa391b7c322095b71a2fdd447e8a37277ff9aef5a7c07c96752fc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/41ade342cb1aae02b2930b873662c0ab5bc3bb609483768e9511dbb97fd75544.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 137 SHA256 1799ddf568b0119bd4b7842789f6a2a86d9670f8a3e3f237db25bd2575d2b6d4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1b77c1b6403b529ce89efe80ca25e3516c01ec6052b3185c3a90618f99387a38.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 139 SHA256 78ca0a5b21474d0be65d5965c951a2a856149075517ebedf5a2855a5fcc0d4fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5bcf5df52ed8325ea232e9cb30a7949d5994166a51d540c41bff46155ab898a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 149 SHA256 83549697c6172c01abfd8efd76d6a5eefaef6f086a9e8dec7313332a23ffd413
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/bf9b85f6d0a6a6ac2aec971f1ff1a0e8ea7bcc28ce29e83b5f09540b3252509f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 151 SHA256 0fba74192348d6da305b94fb51003de992178052683f23ec6a2c67b35c576495
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c15cc6a4289bb45ceeceea2f42e73c4673940adbdde0462e732f77da327e2e3a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 161 SHA256 816749c3e163cd03e1e238a68d31ea77741d8b9e72d2869a706bf89406269932
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d2e52907b215425a4a52852b61dc41fdda4e989c00b5bc390070cbe2850f24d0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 163 SHA256 b7fb6502b8fe05d372eb60af87cf088282b5421938ae3a61e51969e3dd051c79
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/b23243020dd5decf70386f6ffe5816e4d89ff1291398e5ca67b8aee0e4f26fa9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 169 SHA256 b97807542b51101ac4e8dfa8a8891bca9ebbd12026e827ff4ba3350d98b05402
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e406c565672101196ff4e2aa447540a8eddbc607044d7013fe798218af4b0cb9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 171 SHA256 8c3f6bc177762a5a64f3d66879480cacf70b894a912d6b37df4fe65c17b74edb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/4b9622bfa19a8eae76814945ee2de589effaae5469452c5b262231101bb44f3e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 178 SHA256 77ddbd33450cdee7c247067469d6b1af303ff1a9e64a2a73f43d1da9594cb8e4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/82ec7abf7cb260546554e1ed656c8c194c30bcbb182f2b3196c42a5cb8b4f212.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 181 SHA256 4144f2dbf158945068b9c7fcc494e97d3dc46c6bc1ab62b99dc82eba3054c363
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/f12e0ddf150587392889905f3d8f406aaa2d87c52ff652a79c07aeedc3f23a5d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 183 SHA256 fec805794a732242124c81c411cee889450d1a8807eb5c8b8e1b67ff1f09950e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/cd59b2721bbfea54b4edd462a67c9398918e460f0d840b5707a29dd882180087.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 190 SHA256 27a0c0c2cc0f07a29fc6d7c8c16cd9521216360e6ed3c6074b10a40b653f0350
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c55fdf72e149d345488c8ca734831667fdeea9e59c34fe23ec2a7ec17167484e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 125 SHA256 e5aaa463fb0cf5069a899a31f0307ec0b8dd08645065c26fb80afa4a37a9275e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/3fb7c243418c08ad591fae758ace65ff34b4cd7ee677c9ad8aa82dd13920b82a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 127 SHA256 07e011c0a3e5296bdb29f191c6895dee4c83352db62231ac8a77cf3a8b385a84
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d5550b65d790555e54bc01bb3024b0eb73d013bf7125058a757c59dcc4a514cf.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 133 SHA256 b856d6adbe8e532165574c135edbdc132cdde952e7a429a59d2a6cbff960e7a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/8a71b36bd3c6765be9786b6a2317c2f6119253010852199e9d891fcc8b06f43f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 135 SHA256 cf90c33efe212c86fb5185f9b37c9155f99849f4e7b427d47748f3f435bcb1ec
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/0d8cb6e399d9bf277a1299f19bc79f1ee2ea16745bf69144873e9e9e26ddbe44.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 142 SHA256 802e6ce94c1f6c655013202148a40ed952fa7d3979d64ae556c39a6fabf60573
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/68c24f505463711cd26c24d7103827da0cdca2762564232d66fb9417bb545e2e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 145 SHA256 fe18bde69ab8fe97ed47dcce7b2e7406b9230d18502ad7b5fe2c2fa862aee427
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/9173d46229e56b1b0ae6ab9a15e75a9c6b4a8e946f943b4112c86b1bf5ac6db5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 147 SHA256 c7949c450ccf6f0f701ce850f505e6ddf5aa6076a35465285321a796cd6d7f42
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/587e7b66e3b8b2b3b64940d3e15101e06a8345d18f67ca77500d947ee015ad85.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 154 SHA256 e143c8c15b3196d18d7b8d419fd9bed7c4fabb7bc5e1d48592eeb4719eb3963b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/485b7c29e9fd49ecc58f873774287dff5d429347dc431debfb68be96ca06152f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 157 SHA256 86af27c8774b53b36a22f6a6c25f97b0a9d7a2155b4b3ed44dcac3530d4918fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/813307e569942b001d8f46f5c801031686089a010ee78533be1c21bbb1210fe4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 159 SHA256 39b8b93ded475e61cf3a67a2b7bb40b21bafd3d04a5cf60be82a03bfca652a99
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e09ebdd0b4565457171f52babe9e2f7988f863367b27929c318c7e4528cdc972.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 166 SHA256 ebdedee8729955613ad20355124f3d7e6862388c65ee1b5009f8b6ec3763987b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/59613e2174dff68984e94e3130f81e177d1955c4e73febd138029183713f30f0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 174 SHA256 c826df4a5bf78479146aba111fb97f431add4dd7bd4636ae08d0d5da3e3a34bb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/86a560e7842852f3f5bde398efb7dc3efc30948e9b0486ecfc63e8c0b995ef76.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 176 SHA256 d52dc303839d810f2ee9f508179cc101b872b2f40b137a9f378b01b9da488f83
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1d25cb37fdbd5fe2b27ee48e16612017bcd20f01d26b7afe9d5da41fc2e80024.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 179 SHA256 645f0b1427f9fcd01d8f6d804162599d9d6de0dcfb8f330e7ac5413c5462170a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/6edc40c26ed6184d63f8aad16307524777f8f04fb59556ce5bebd3b9e63fb2c9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 186 SHA256 649af737dd719961e3d8e7cd4281ae20e56377379580faf326a79f980d92d4e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/37167568d033c1b0f124202c728ae8a03463d440075ae0d666b9fae014a5b726.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 188 SHA256 4b89c3a917a3f9196efd71a629c1f25900c9186a3cacc00a1eb308c3513ef30c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/efefe1a52d63c259c7541fa1391e98ee08ffccdd5843a186b6cc26c55dd90b44.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 191 SHA256 b00ac90af866bfc9b08da06f37596b23fe39d7204eec491ba90e903c370d3c96
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c7dcaf7f508056f92c5c9eea10b035bdf59ae418743e3a3f6c0697f7d92a0573.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 121 SHA256 1833644c93cc61c97c2899384ab9b111eef6533b983881ff8b8918d7636b05da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5caefe9db0a6282ce2895dff41f3bfb4ea096585d2a26b5d28217d3e8460c705.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 123 SHA256 6d32afb419c4fe44558bb2c5e3b97dab511d890bf841f6c2e200338e41aef3d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c70003bebdd2c6c7af72050b5305dc073de8e29794cd9c1b443aba434872a4b3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 130 SHA256 2041e48a88b20f414df2d2c87a61486eae5749fcb1632147be279564d696363e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/dd07bc8d8cbec724198734bbe9d5572513693bef34423b44666517e9fc5fb179.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 138 SHA256 b45659a0733e57de97f30f6cbada05a64b4b01978daffda5cbdc3c7b5dd03838
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/0466f8a78fe7985f95ec02e60a0db556b1789c591d7a15d3b0803f69c83bd861.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 140 SHA256 9c60773a392903508922b03ad551f837b2bb83ac48c340e4e2045c97c777b2d3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/696e465679174605ba36ab0bf70c10807ae3b128921d4499ca5e4f49acddad37.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 143 SHA256 01ff63177b7fcb87fe0a89d5fe3f16f50ecc3f2ebb19c81e33b394abeb026330
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/9926fc0ea221b2ee7116adbc28272e94adf61cb33783a97487f6e0dfb7a5cc46.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 150 SHA256 b4c2eb81edd25f9fba0522931616ed9ffeea0090e4dfba08be521c50a7ff5520
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/0c7d420f7443f52e56ca1ad8ffbb197b117dbff70d91fbc75aaa740bb0295d08.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 152 SHA256 ddd435da6a6923704a4d86ca06245a262fc6299f8b9e9848dba4f64cb2815711
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1bad1255074cb950e66a4f063752080fdaaedf6274108ec47f117799770c8522.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 155 SHA256 d4076aa68c424343b8313653ff4e2d8ef6972f6247f0c2fc5c5ae2fb49fc89e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/64dc06ca7f194d59783838c17bea6d8620a09985a9f013a32822a00f53690387.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 162 SHA256 1741c8cb4a86dd44793d184d69e7582b5410870827cac6e02ee860e8f2fc3f15
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/27414d1e1cc5d904613e3d2f0de60ba6d912c29d05b8a7258e05ad08afe3b355.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 164 SHA256 980ffb4808aa7230c75ba79d4114dc9787a938fca491b3a0f575bc01ac1dae2e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/2de85ff60803aa7a73f27a5564202499409869602e9ddcd6f9009289bf682c7d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 167 SHA256 83b911528b46f0f8533d3b7e2a4e2797e7f2ba4fbdd7f732b2f48cc176d7120d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/4c67defeddf88308ef1166bf3bbd7352c689305c3543112fd477a1483f06dad8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 170 SHA256 9bd62834b140b3ff930b631168061a30f84f57f85825f45311155cdbe4d656e8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/a32eb03bb32d0305b5916fa53b047a357c94dc54948dd20446cc50639a571474.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 172 SHA256 8f1363bc50ccdb305962e9fff044fa433b9a471ec7ec5bbc728bfd3d5acf16cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e85bf71f8ece100557543285ca66a1af0088f2d013c271db1bd353d43be6719d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 182 SHA256 2d9e12365422588f1e215fd3a1f011cf0131dbccd0d11f6316e9eeb76f28bf1c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/87cc4cade41ea2638f6482cf3f06c8d5cf56659262663767f8bb362f022c4ab5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 184 SHA256 02e0b3e3417c0ccd0a0d2529dc6ebe3774cf91dabd0ab5039a8da78b9e540ea6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1b46a240f46f4985acbf4439155724ef6c91fec3aebc7a56a151e85306c64e24.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 126 SHA256 7fe981bcea78c7f55551988953828e6b3d6a4f2eb1e436c31d22b10e834780b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/2597393109052b4c8f02c7fad035e8dd84b0cb470740f4f9188e4eb6acdaba68.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 128 SHA256 3cc7cea6d70e34951cdf22fb4cb9c895d44f32b1da778ea490b1c31034d0e43f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1742475689500981b25cf29f6b4a488f54d874bb26f2516001b63fdfde7fb859.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 131 SHA256 b90efe06b9b019833fae8c19ce0bc76a1bb180f01f84f5027c0edbccae0c32b1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/aa30946c45e8c4460f7b0f6aab3cb6123225e742dc251eb7b6842b02676feab3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 134 SHA256 c48418d5243115a48a3e11da255f46ff453af2749a58af44dcd12f184585aa02
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d3b338efd481a022a887560458ebb2034b8dae57703fdfb34c920e5da23d9061.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 136 SHA256 af8a8fa6d297e8425f37a7612613c84e93ea318d473a64012c8c5f4942b5771e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/ec3aa8e187d5a5c83d600c6910738d369b681c5edce4cdf30ce93e820dd8ad55.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 146 SHA256 4b7b8f98fcb2993c9c9c53733f56293a2385befb2854337edb7201a8f8431dd9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/3ae193ee609ac4a5c1dc164bc6152ebd6eb03fbfcda3a5139721e2270fd0f0a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 148 SHA256 766e602dbefd30ec049f6a5eff9ba1f88a3689befdfb3320c1292acbc64ba174
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/f6c6621a24a8093c21d872dcb752a18a0504ad3217d82fe87e242106dde9218a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 158 SHA256 e75b7d5f538519bd33f11df3b94cb01e4d2fe490f82423d4fe6948511c9447cf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/3dd76f127bb49fa9d216d7ceb67919fa4cd483d70cf3a4ce8d2f3abe37f7fa6e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 160 SHA256 570b49416eb13a9252f4f8f68bb718175d069b3cba60e31c4553555c22aebd10
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5f397badc2c9a244d7787b023a2dcff477f8b2e1dc0bcea954479881ec078f86.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 168 SHA256 24a42fac5cb2247171ab4f7b65ce0659c566ce028ad3897acf7dc6f95455a838
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d757ad0c1e53c5b4bbe0af499c46baadf3c77d9570a49fb75dd567c0dfbe4605.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 180 SHA256 ecebbfe78b6ac0dadbef3abe64e4589f7ba1f9d35d55797229b3d991a71e555e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/309e729b98823b74b99c28290282d49b75637e6a6311fc012fb61a1280f235d9.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 122 SHA256 d387df32d9c75336e7fa1b9b65152f5e17b68e404b6497b740bbc02c4e116d25
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e8975e207e7dfe1840e9fc2745dcc6040cd53b82d9e784be2cd2e5ae0e96e274.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 124 SHA256 8cc00a76ef2de2702b3fc291b6257b8915055cd51581c90d98a40a2336196d93
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/9a0d6efc28a98ba92af91e99ba04ba55d51c0746bd5f9fa78fc2a1cf127fa44b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 132 SHA256 7e4d267bce33f2de026390c6231c8892918752f28c592587a27f688689c52c3f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/a219e062eaecb599e26aa7bde4008d048dc3d706973eca1951422255dde33d84.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 144 SHA256 dd9f8b0ec42ecad285a20a8a845f62fbafa82fa78721a62969feb4252cd3361b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/6d77d73070c35591f9552fa0de08fdd19d30950282844879ca3316b2ce910b4b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 156 SHA256 cab87d84a84254c6e87981f6a4aebe8eecbbb665fc54f6c13c60b36b5043facc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/0d4b7925f531f05299eb945473dd555d54df2924aeefdcdb5d669661784872a4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(INSTANCING_ON) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 120 SHA256 1fb4105acb35bbc2574a96da96741254ef8d2ba72b67076c48e0ff21eedebe36
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/fffa4022c316e590c692c86845a4f7eece5628b8616f7a9da2a441531af310b5.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/fffa4022c316e590c692c86845a4f7eece5628b8616f7a9da2a441531af310b5.hlsl"

#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "IgnoreProjector"="true" "LightMode"="ForwardAdd" "Queue"="Transparent+0" "RenderType"="Transparent" }
Cull Off
ZWrite Off
ZTest LEqual
Blend SrcAlpha One
BlendOp Add, Add
ColorMask RGB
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
#pragma multi_compile __ _METALLIC_CONSTANT_ON
#pragma multi_compile __ _ROUGHNESS_CONSTANT_ON


#if (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 205 SHA256 cd057e54028e734b980cb322bfdf95e542ccdecc89c5cbea7228f03babd81ab2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/deaaeec38c98ec725a255d7ffeb6385b3c1fa3b51bab1a23ca6a47b2f7d2e458.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 207 SHA256 ce12c13fd2b37c27aa1b8f1f9ca534ac236a1190143a75c907fbbb6b18c3d8b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/90f502f9af0968ec7bbfeaebf85a9ce28b3a645ad5e289a15c9e388bc2b7991e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 209 SHA256 4c7ac59b2d7eb7197462e164366c88ed49624c7d5be7c972052802b8a688d540
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/8abcce968f4dc510effae5b145148ef5c74c32d86c8f2ff77a6880144194cc82.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 211 SHA256 8fe05cbd400863150d4d029fcee13486c677921ef2ffb9da4147414505d7390d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/87329ed70fe9d882a3bb03beac0c9cd643229617e836719e31405d3d5e9ce397.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 195 SHA256 58e59c8b6da2817441715182bdffa29ffc8d09d4ae6315092065104b88e48276
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d2b4a7754415440849367a13d13c6a908450746e44fbeedafa967c4c3b59f953.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 197 SHA256 ecee9103cede56c2058fc808b721d8c49714b3188731c69e96f017b520ce8f53
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/628f109e622115e03bcd449ed4239ecf2c22086217cb8630047eaaf1dde90021.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 199 SHA256 81247fc7ac5de9215d0434ea3136c31116def261dd2a919c4fe80fb92734e6da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/28252e3b4e981df29c0136d116611079e9284d56cfa054c20838ef8289c3cd7b.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 201 SHA256 23c493ec39d86f78ec103c3994004bce8a77419c5b96eba04455b14905bbde9f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d6804a644f70e36a2595966e24d5107504b9006f445974fcd65e486eb7212249.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/28252e3b4e981df29c0136d116611079e9284d56cfa054c20838ef8289c3cd7b.hlsl"

#endif
#if (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 251 SHA256 588621a9bb4817b2144062b03e7d788ab279b5d4a65f7874ddc4d2a63f0a0f73
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d54b0e1e2f6c48c0c3d9d9c7b125270d006df3386269b9fdc8b9c42089841fa0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 253 SHA256 e03dc972b352f37e44d55ec2c3718d44c373c4f424c29e0843ea6b182cc019f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/24adf58cd74384877c14336a5dbb8d39374cc5c58e40a086ee220425015804b1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 255 SHA256 d37884c401ef5ec0d7afb61f489a3f7d587191eab8b2cef2612968171449662f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/abe77aa40e9b601d5140cc312ae37fd8057982abf2af5b51c997b8a323a562d3.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 257 SHA256 68b7f241c682b911eaf244ae1673ec3dd3d12bfc9ed2bd582a4e9ebaf89f675c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c03db49e4ddb8cbd71cac3e246ee7ca8ab2a2f1e0c9df716eefa00f731efa0a7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 259 SHA256 3061c1c671d76b23950a04cca9aa20d2a35652afb559317c5c43ed7a8464dadc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/6d03d1f421823ff5f0404271e7767f7b6f2862944d5f019af1502f118eca14a8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 261 SHA256 9cfde90a3eae11ea7f5904f918eab3d204bea718b96b002708f019e711c50410
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/d5fc5a2929d0c363094a3c2f54a1067f5a5960b9e9d81f6292d02ade6e3f2424.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 263 SHA256 90fb8109d1c9b9750807b3cea94a076d54685763aa86062e81324190e04f25cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/27912fd4457425c0dace51b8f9d06bc27397c44568084e927d5fe80264102c6b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 265 SHA256 8618080e93664bda3b9753613e7866a555493072320abec6e230a085ecc090d7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/0d9acf57c01381a6c6df4d1a35faad7e12b7fa4ce757b91d4135a3e41cf0167a.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 267 SHA256 95ceb9ca194f709a1f0d90ec0e1aacc6cfd2affc80779384feabf94405389e7a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/71a094fe16ffd680a889a572bb71314e6fc1d1c22109de0e736bfc29e1c8a898.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 269 SHA256 3a331ee22d18883341df1e4fae676d967ca631fb58fcb7de5aaca4074578c203
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c9e9376a4feb0b5c7744f61ef8d5f04ac660503652e62ddfc6ef34b26b357b52.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 241 SHA256 3c42497b1e3dde2bfd7f89eb597e567a3ab89209a71b7a44c8543425b4f2375b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1ba11b49bb9b9ac1b70edd771bab35e5a70511d89d81c4c5baf87827db19ebc4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 243 SHA256 266c22e3797db0757dc1c4b7a72d0e812067e9d9364b900a7bd7a3cdb705b1da
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/53ac0f07dccf6410c17fc286ec97c936fe22156de2cf66d3fb24c8e85a654bc4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 245 SHA256 f019f5d57d55abde1d21b561aa6ab0acd5043480cee69e3b12e9aa950f03346b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/8b26ebf48369f396e483a45e7dde5abf8882a60d721fae4cce3c64ca22ef1f96.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 247 SHA256 816972fc83249c2b52b1ac4cdc9841a0253131d5d895ebfe3f546e152ffd583a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c05c5bd31eeb63d72235d8dca745d170325f3846210afdda3a3f7cae71aa84c8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && defined(_METALLIC_CONSTANT_ON) && defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 249 SHA256 d31e3e33c5892004da07da94a6f64735137a6ba46c693bda589831d9f394361e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/2fe273c7f49c8bcb1130d1a2e3e9ddb6759eb388fece2a6093d34e685c8e36cc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 250 SHA256 855f84733f5920491cafbcd7644151f38719f5c86d81569001f71d3c4b9e9662
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/435c61186876ec9521958bf74121f0a345ea06d72fbbfc86c888cbf97ec838f6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 252 SHA256 1e2f8aa6289613bfb13a2317c172d4a0a480706c32967d14f0ae49202791d161
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1df18edb24e6800774d1faf7cc1fc2dfa33ce84b37a762e175a45cde7a418f02.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 254 SHA256 a087a8ff1ca9ac281e82e19a548946a31e2c142b9b0d2716235710fa553b7440
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/79863ad1525f8421cea05338265045310bd699e9c1410e8da8642d060ed6ffb1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 256 SHA256 9bdbb06385ee517392f5a618dfa9820500cf3637087d3edd7ae06891bf702bee
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/1cf0b2d918e6e0ebb1824482593d2bc0caa16abbaa2ca4986aafab52f89182f3.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 258 SHA256 325e4b3ae51e600faea672176c156a83a959650ce48ebca722ffddce4bc8106d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/e2e125665bdb7aba8f2d760f1d356babffe43c87d74b23b8a3b4ff89152e3bcf.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 260 SHA256 4a529b01e589aab484883e580760fce23ea25a46d541470f0216ded6b7b411ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5f201c99ae0a8fda2e3462418d31be55c83cbf353b80236c47e332813daebeab.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 262 SHA256 5b06d8205346fca5545a7198d104ce42a032a0da504637451113d5fd7d0ae47f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/8071dcfecf87ebd9b66f9fc8190cfb89e20e88df663d262b59faacf406574d91.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 264 SHA256 f39db1487d36e8751156ab22c13f7c599b38fe6ec52171f7151961ec02c36ee4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/3d182f984ea254d2ca91b4601c23ae0cc118e0038c0f11ef2e7fc04039430099.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 266 SHA256 20e78b5e5e3b8d3ca42fa02936f6c272070ba09c00dbc1e2c73d2a760b69a600
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/a413297ceec1fec9759e29d4fdc1014ffd6d01d6310742fe3989e273a7ebf3c5.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 268 SHA256 8bd20625ba2034f779ee16701d09f18ab9df9b651d198db237142f2ed4d71154
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/9cd560d0341ad1a1d86b1f93bc627bfbe8a550d60111c68a035209fd4957dc2a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 240 SHA256 317962b6f85b38c00ade666b4c0b9e461ad5bf0efd8be242278edf73af78cadc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5321224413b8568da3d87664e76b0293d9a7c345ca7f408f02d754a9959c4520.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 242 SHA256 03195686ff80e9abce8199499e333b7b1ef99e02c39f3d486dd6e7e0c25b9327
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/c52154361245a4dfc066ad76575e6ce6f717725c6035b56a130ff454c8b91098.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 244 SHA256 b8709cdcc3c23a6e8696b59b7059120f4aba0584aed3cc386d252adcba3c19af
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/2b6531f5543ce8c8b47145fac27fa390c6fd4cf73a728e1bdede470e6d315642.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 246 SHA256 5d190631a8a41d4b9c33cbf8c5292d6bd409a1c2dd7f72e5cb4f4c4d70dec313
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5913d89f1a780e3bff1bee161f0e34f6fa4c025e0450750285d9bf1823eab651.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT) && !defined(_METALLIC_CONSTANT_ON) && !defined(_ROUGHNESS_CONSTANT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 248 SHA256 ffe8b5803994a6e0e2ed697ee61e9907c6eef073898e8b3f4dec2491f4fa9788
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/151231df67501de56d653f623acdb41124fbeca20a702d0d3d52e9ab4bb674a1.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/M_Standart_Transparent/5321224413b8568da3d87664e76b0293d9a7c345ca7f408f02d754a9959c4520.hlsl"

#endif
ENDHLSL
}
}
Fallback Off
}
