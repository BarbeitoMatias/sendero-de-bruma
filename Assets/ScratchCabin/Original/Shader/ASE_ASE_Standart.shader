Shader "ScratchCabin/ASE/ASE_Standart" {
	Properties {
		_Albedo ("Albedo", 2D) = "white" {}
		_CubemapColor ("CubemapColor", Color) = (0,0,0,1)
		_AlbedoColor ("AlbedoColor", Color) = (1,1,1,1)
		_Cubmap ("Cubmap", Cube) = "white" {}
		_CubemapBlured ("CubemapBlured", Cube) = "white" {}
		_EmissionMap ("EmissionMap", 2D) = "white" {}
		_EmissionColor ("EmissionColor", Color) = (0,0,0,0)
		_EmissionMultiplayer ("EmissionMultiplayer", Float) = 0
		_NormalMap ("NormalMap", 2D) = "bump" {}
		[Toggle] _SmoothFromMapSwitch ("SmoothFromMapSwitch", Float) = 1
		[Toggle] _EmissionSwitch ("EmissionSwitch", Float) = 0
		[Toggle] _SmoothRough ("Smooth/Rough", Float) = 0
		_SmoothnessMap ("SmoothnessMap", 2D) = "white" {}
		_MetallicMap ("MetallicMap", 2D) = "white" {}
		_ParalaxOffset ("ParalaxOffset", Float) = 0.001
		_Snoothness ("Snoothness", Float) = 1
		_Metallic ("Metallic", Float) = 1
		_NormalMapDepth ("NormalMapDepth", Float) = 1
		_TilingX ("TilingX", Float) = 1
		_TilingY ("TilingY", Float) = 1
		_MetalicBrightnes ("MetalicBrightnes", Range(0, 1)) = 0
		_HeightMap ("HeightMap", 2D) = "white" {}
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 0
Tags { "IsEmissive"="true" "Queue"="Geometry+0" "RenderType"="Opaque" }
Pass {
Name "FORWARD"
Tags { "IsEmissive"="true" "LightMode"="ForwardBase" "Queue"="Geometry+0" "RenderType"="Opaque" "ShadowSupport"="true" }
Cull Back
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
#pragma multi_compile __ DIRECTIONAL
#pragma multi_compile __ FOG_EXP
#pragma multi_compile __ FOG_EXP2
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTMAP_SHADOW_MIXING
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ VERTEXLIGHT_ON


#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 16 original keyword mappings.
// Original program 68 SHA256 f3aa23bfe8b45696ceaa0e5a0fe89edf0832970af5f8469aa33fddacb7705a0b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/effbba5e09596700d977562d8eaf9e26f63d197af9c9d01feafef96d9e70d26b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 78 SHA256 9bcbebd91769660fc39898da9d4d823e2d427b1bf15e5c254d508760ba69feac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f616f4cf3c9e21363c421f1173534567af3e480434ef939e996a42c59b812e19.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 34 SHA256 32f2a75ff7edc99ff7a5c2181af9e8ab4a35e304d0a943aa958f5d727886a775
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0d8b5a34261a96bd526b3c5f8af555219c9ac94b032fddeb5e880758ef60d188.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 44 SHA256 6b4a5a9ac86c37aa8ef6f54d4d63e78cc5b72ecb6ef204325b7806baa8690d68
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/950a6dee0fac040a2f6f3b3f6b9c7b799e7b96eb7bf90bc428c1bc7e58572931.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 55 SHA256 9b5174adbe599e609ec89bd56e85e3d11275789bde3b4d16dbfdb71fd9a84013
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e7a6ccd189bfcdd66fc318d67607b1685bd6bd8c08aaf46cd290bb2286227dd7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 60 SHA256 88fdf693fe203ca8fe873dc8581c625eb450a643de12784de873abe3c14d8365
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/fb387c56389e0d043d85d3e4daed497e32d4b9f7047093f3c7680d4e2015aba5.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 74 SHA256 965c069d0fad57632e913ea2e0ac582cce1a8a70cfd59a1713f7bf049f7132a8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/17b82e04f9afdaf3e79ca932fe9c0c5bf26c6aa6231edf192c62bfda74f767c7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 77 SHA256 cada3762489b420f40746feefec6425a846a2dddf633d481511e594995334919
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/843a461c0c5709c8ef9251f4e80e951a4a6e14a2e082d016637065dabfd29b4c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 21 SHA256 27aef0407c438ebb63010f58f66cac4093d4aed237210a9c797c701cf4191ef5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/259ef0f652d77f921e7b7f630997d136ec5c541eb1fdb8062f027249e35ccc0f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 26 SHA256 0a7146836ccdbcf27b290dc6b9df632196a2cd9564ea12dd09566fc32ccf555d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f9759618d442946bf8348049fa674b49dfa324c3729e0c95e88afa73250a229a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 40 SHA256 32784e14c132bb04acb92be034b4544de43695995923d99c7ccecc9f9e6abe34
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/77a6c5315831534f93828264a0d1569d853ff9db672be6ab345d99507db98025.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 43 SHA256 77423f68dc9884f866ea25fac42949931653be9d2eda95ebbe5463d2799d69cf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/135750bd348e60b2739bc8992eb0593931794659467198e97e394c4371b41a4a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 51 SHA256 1f152f01726eb596aba5f91dd1b12d1cd704dcefe9d6692d2852ab08c5d144ca
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/53048a5c503c9ce0817304ecc9dc054414112f6d67fcf9540545efc3edcb52c9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 58 SHA256 44336585340e17b95ef6a03191ab6a94d1fef152142e252ef517ae8de5f0333f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a3ed069ebe04437817fb2cfe7edcc5d466aed740f02bd255aeb167f74cca3c6a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 73 SHA256 8308562225787da0fd0dff6589233af56fb18c17fc6cf5328c491473b80e2870
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/726fb3923f545550dbb3313f7eea7a37440f88972c96ab6cbd9a9d6c990a5f74.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 17 SHA256 7a9889aa6855564e7039b7450ae7bd96c40d51a3c18c0505790fdac4a7a78556
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2c3b92c61b5037bd5c7ff0a2a4d7d991aea9f1fd5561fb5336ac71575fe7e7e1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 24 SHA256 d6e68f641d43dcde0f8262e4347039a6ae1b93ccf2cc97f055e9d6b734686638
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/49c0c490e4075f7f95cb5097d167e2a9c913c37bcbd1cfd32dfbedff0f5f7e7e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 39 SHA256 f872c34b8e69dc44a1f7c850717639e6b4f65b5ad47f6e02df7d308682eb2bdc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9731b1dc69138825cdfd04d82aba7df8f60b749a7b5d11e68d5954af799d4994.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 47 SHA256 0617890bd5417ab406f398be18516c132a389fcf9468e769d991b4e9cf2f968f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0a026d8842e25fe71c080c0e51e54cc1d3529e8125d1cd805776117f50f87d3d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 70 SHA256 a4ab60949e632a818501688a83dc4ef8a83698488a48861ccbf9f406b3392673
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/cc2733eda5397e807f0d92de2e3710c99bed26e955c5b80963cad4f80f888e2a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 13 SHA256 12f87f743c2882a7ce14ee8bbcc95200a0ed45dfc47cd9650f8fd80f5d535cde
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a28ca0618f5abb89b18261fe4e378971fa591a75e96684236a761fffbd5d8944.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 36 SHA256 a26cb7af1d1b049438d41ced52520df440c34e17a54e1171dc93f136e649fc04
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0a8ab249370f4efec33480342e35e61d75c0d7573c73dc8d04b4c0169782653b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 46 SHA256 05f536f319e492980323262c317a888d24b59ab9a3850822039494ba58f8f0bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/83d5844ca67bc65a2d5ea318a48eaea4a78304129b7319916023363e8ef6f81d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 69 SHA256 1f2be3b9b7202a4e3f91d61bfbe07f61e969c673049b9b65d0dc56a1e3a6949a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1d6f7b58ed27c5cb750e3fc6cb88f911b93cc72c57293f531badb99adff0bca3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 12 SHA256 f609ba70d8dac5219718684cfb2c7b25880330f048c2dcdc745f9aa48ae9383f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4badebd81491e379b1199c3a222e4ca5d0f739a60232e81f3bdd35689db2389f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 35 SHA256 089d1f93d71555c9aee7a99b4079a57cef2797297fc93425d7b3648aba6854e7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/00b45b63e3cee31772443723f578ffed3a58620bd0c2f9ad1707f07f9675703f.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/00b45b63e3cee31772443723f578ffed3a58620bd0c2f9ad1707f07f9675703f.hlsl"

#endif
#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 196 SHA256 c3de04006fdd1960783d7e0c6b4dc3882b46999c91b40263f549ef07e332bee1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b4c00804d4231441f29850cb9d5adad968fa88fbfcb0d775fddcf0f667ba4164.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 220 SHA256 97a611a74816a6f14ef582f4a91d248be11fc2b317a98673eb89a6f71620c791
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/ec9c73ab16348cb332099570890a0e6cd0a3c65410bacfd0b648f648f4fa3560.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 172 SHA256 1274f38f4613c0d35b67b5868d90a2819f9f4f2f5ca3b5231bcaecb693530f68
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0aed53cd962e9d6b771ac08229d89789930bf12d690026282c7e2ed7ba60a78a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 183 SHA256 91a1cd90ea2ba69cba8df80ab01247b1f2b48e118c401687aca6436bfb3e2fa8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4becfc92d3620f7ec8cee1ea3ae3b77d073d609b6791b6ac4b983dc53264aa15.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 188 SHA256 b4a19d720f9f7eeb482fb4b7c18fad496bf159b10ab04dd5ae2c8eafd5aa8e6e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e1808f7ed356c4a73c3aa7d6314f9967a7a2d3723adb3fe857277d2da95437ee.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 192 SHA256 bec749030b5480cb04b6349462e160ce25011ab515e23dec8cb01e978fb3f95b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1a085d42f5e01413e5b2bb5b1aa3d9e7a6b0fcd14909daeff2f817a2bbfa700b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 194 SHA256 baa7e38f0b61e1823c1cd9e70c7f2a0ea99ea90ab90cb11245159b710b6f8c70
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9f96b2189b51a39e156d6eb4a221d57c19a5279aac5d4edecd6e11ca51461345.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 195 SHA256 9b69ce507b75a21f3edc20db82a2322451de0b8baba4b220e0bae8e9a36f0285
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e8f0d9079fd35cd2f780a0a5dd9e4a47371019b6f40aef65b49181d87fbf9628.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 207 SHA256 8e9f58213b73048798597d590a686909a55ba4eb9f65d64cd2e6d5f6d2bac4b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/81792d3191d9c2b72342b139c3feb2127ba140998e7739e036860c71e4c1db28.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 212 SHA256 eae2f82e995539d4b4ac35ec0e0e6251239c9d288cfa8570d0e4033a0cccb71c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/27160efa92d6abb0078ca6bbff400aa2a873eb5b0d5c50d0420f91d7833e1b26.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 216 SHA256 f642ead6754d385aa66fab00de53077b843c7bc8a6f58cce3503eb4005e2c371
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/830f61ca538a189cc7b9e4401519e037d5b98da464cfcc4d57d6dedc3794a1e3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 218 SHA256 0021f3b5250f0790dd8a50ec71913f686e35a228a4624afe7cfd0e3e01fc84d0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d86c8dd07569ee996b997af4c748be85ebaaa07686d80a1153a7792c9f09f6e1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 219 SHA256 1c95d0fca2840a77662951728826209e4f98ee27df476d351df1adf89c65d6bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/999ec05c23d4890f570142cb8e075fd384c53d61e789038b3254b00eab3d034d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 159 SHA256 ce26ad672663ead270fa75657d69bb8040375de121417e61849ffdf2f14a09f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0c995e3acc03c7b4ed0e2146438938f4ec500f5af558f7d9bdf06fd95179388e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 164 SHA256 0cf9e161c36239995fb4f9f4c3d21a1a2bf0f9cd0fc23f12f5c41090e1699219
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5029a782f9b2cd33ec00e77c9fc14edcc07682fa1a7afbdf626dc6605888b17d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 168 SHA256 f47caa06b1f9f21ee0815f61c59fcb18343c860d993dee78efd36aadf912b2ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4cd570b91120cc264d379a2dd645e6bbaa8b164abd732df18a1efd5fa37e92f3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 170 SHA256 6fcbed219be7e267eac46ee12a55e7736fb8e1371ea50e9bfd3b1ad0db5239d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d539cc9cc327df85259757a4e612f430a062dcbe9fbc58f6b8ec54634bd74edb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 171 SHA256 7d2b2d6fdb96115cd9718534b652f1eeaaf419e44f78fd1515229c5af44b5ca7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5864b1e484b24abfeb1c6d0cd673b9074243f7974257cbe838ae9cfdec95dd71.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 179 SHA256 44759b9caf09a3308a4d0962ed35b577ed3e9faaac44f7199c8642c22f7c7811
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4cac0e8345ac2396b6abf248b8911c451f5c2dfa78dc2dc597a1fac770732132.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 182 SHA256 36c43602b2d2a78f4c6188f5e8d55a2f0c26db257dcded22710afddc4061b4b7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bfc8dbb77dd42ce550686493b340abbf4191bdd5c55cdb1da64faadaa7c93cca.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 186 SHA256 b355d8751e65e785d3c5ddce2ddd96fa4741ea52768fdde2c7436b267b04508c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7abe1134e9b6735fc5515b1fe5a6cacf36f28f503a640f927e9f181729de9f44.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 187 SHA256 aeca6ad13fb395199d54eb7ac02e638e35f849ca8ac174a788e1d80ceab169b3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/40e180080108173dac97169d5ccdf3553d15807a681b5cf4de609c19c2631aa2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 190 SHA256 534a6ddaa62f80bc01247a55135221246fc001be21c6e9e69c9f69e22a622898
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0caa38c897acc0868fd6b479c7d2bb0db9f30648c06297d3e079918b46a7e6c9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 191 SHA256 6ffcd99bdf84e9135892300fcc74903b53414e443d58a27fa7c145f4674166e8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/089c71aaaa827a4a120844c3260811d939f161f279b8cf492ae499e5949e97a1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 193 SHA256 2c235ef5557a126cd1b40396f518829164c0ce464aa6312d8d3017e4843f17cd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a79cdd814567506d5f4bb768cf543f7eeda511c6800bfa4dc4d3689a8dff9406.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 203 SHA256 a603811857906a7e57c334461e8f8f4dc0500888eb0155c5387ce25a8e51c36f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8085864d7182c9970796a7ff745bbd63bdc3ff5ca3c7f0ef0920a22d2765d79c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 206 SHA256 1c89b00e51d7c245a72b42d15e3362f6eae2f836aa7e2554a5ebaee17352b653
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/029aec12a4809f6e3b2fb59bf15d2b6f375f3404a18ab5efb54ab62fec088683.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 210 SHA256 9288f4fcc48343deabbb0dde3ecbe8879576fe73c8931947d26458bf13e7eeaf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8dabfd92f96fd75f0141714ef28aef06c452b438f54c5924287ade24801f1964.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 211 SHA256 b7f993f5d4479473f2f45d69d548da4c4c94f4e4e8a3bc067b93ee98cea6f03a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0b328cd4a7f868b4be81e67e9e5225975608db8771962db278368d9f03b0df19.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 214 SHA256 ef1e026a783913abf276333a036872551b0d96f00b35ca0b298abed3d9595be5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/722dff4ca600a6e43272992d13640a5d9fa5c182a0c0b3aaf7952662bf11538f.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 215 SHA256 110914adc1f774e8e443f3b50ca6a8847daacf87cc5168dae5c8d71ad8782c85
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/71a7a9e9c143077e4c9eb7fd128f32fca4ad514b8b7ce8739c24ae7bc50e31a7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 217 SHA256 347019e10b16c9f2a5e892147ebe15c10472813f26b52c2f2eb78ee487498784
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/cbebda6c41e9e8e634d8b465d8fff8d1eb6b5d945d8cb6dc17e74a275eed2ca1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 155 SHA256 17c49e7bcc66df79242a11cb54611a8d0dce17b4f62b885f7078cadbc1577a6c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/55436dcdaf4850208a5df1bc6b4779f6af05e9232637d443b06290bcabab284d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 158 SHA256 744ad9a4b14b4873c8bb22c0c9ca327ab3bd06692b724f82914d74b6e8b8501b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d9daeae32317a8bf4d1254ecc65631e509012c4cc19eb2859adeb6a51497bb05.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 162 SHA256 1610423c5d2d4f2b73e3afb4a656fc3e49d4c230391c0439ea8e0da722e2dadb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f7bc1b9ce02d85a5bda85c0c8c1cd67498d164399ed96e28f9d98fe115bcc09c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 163 SHA256 0b04178b74adef095dc05b46d70041a1920496f7d5860e056c64af0a0636a50e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/17d91e26c7df7e50658439192fad7c038988928051e54bc85f9b09cb0af4e712.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 166 SHA256 811232172b273bd7d1f3a3890bdb2cdf9ffb1eaf14b6ea90e4fd63405df3c633
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8bb1fee9fe84086fe272e6107af62de18da7e499f323552a5b2b5a71963bf643.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 167 SHA256 b840a07f82ac7ad744fbc64af2e8d64187a2ead8932faec66ad0165fe8619219
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4b30b1d62fa8de51c1b519359205da59f01019c605fc2555208de9a8c96162d7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 169 SHA256 2a62bc877b4ce19821c196d69e035022dce01ba7c02e0ceed0e2d6c7e8dc7f33
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4402e75ac05199042a399b89505167180a75316108ed846f9189fcbc5bc458e2.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 175 SHA256 ccce4276fcb19df9d0a414447929ac6dc7c6a8c2b8dfc2f24079ef647afb1d1d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6866dc985ff1ea7fb61233bbe639a1a176a92c9a79635ccfc058b6ce6d3c88d9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 177 SHA256 6d35d47ef1baf347231617ad9fdf2d83cd2d3d09168858dfb107ff7b550477bc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/512e86ea9c63a3e35197fc0214a0f639a36711b19824dd6bdfbe1be7849ba84b.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 178 SHA256 388495ea34fec412139ccb7bfc08bfbfd21e863d5431fbb5ae60fbbe67a70e88
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8d5ee0ab1fc16236f2ef930f6ee7489a2973bbedb05cb8516baa4ad255fbb6b0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 185 SHA256 ba3f8ff4eefd6609840c40e15628db73305edc9b62975f2e4d7b25135d945469
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/81da4e8b48cb8e5be9759f1649d00f0298bbb7b7c9f8ef67e91e0d60d78592eb.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 189 SHA256 6bfb6cbb753730f01df7f71158ca3273751b059907490f03415d1a03105debf7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/46595e66c620d935cfd0c247aecbf34194b23b6763de1b3ae922200a4c0cff1d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 199 SHA256 564d7b46e85848eb1e821d46c26986bf24862f5f1b44d9d1bfc5fcb30d63c995
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/426ac3bf065f1f6a2e2337f8d6c9360ba08c50a59d5b7d93680c5e98edc98feb.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 201 SHA256 2f3b17f5f8d9b5922cb16af3afd82ec26ab7b2931b049cca489bb10e9e61a19d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3ce6b866a50c0d2c2447cf3733ee1db1fc9366aada26d20b1cfc337630ebc22c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 202 SHA256 65edbc231c7f1c664fd752f22ab1a0aac9ce729fe2fcd5f010b496e2d89ff5e1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/78e24a3b034acb57c7b9c32abb54c67dfc713ac766e753bd903b08e555408e22.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 209 SHA256 5fc9e2eff5429c943e8d730809c4a18a82990bb485047b3c9d167aaae83a4eae
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7b09d76199076256b9413c13e201cce65ef751d904ca1eec5202efb32d2fca92.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 213 SHA256 a1a5ddb53457a75c4689bcbf653f43c0a2aec0be14d765934a6de7d154711a1a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/13e319f675b42551422ca3601ce4afda5f2dfb62a272fb7ba6d24fdfbddf5934.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 151 SHA256 fb0d7b88a450299a9e3e6f6c97580d9a90ab69a0da7ec6e43b8938c1b400ab40
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/182a2f01702ef5a5a22887af511773c6319616b4932e0fd200c69047d1f8b4de.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 153 SHA256 a4b4bbbcdfa71e6ef1710800242f637bb874c01d9a487af094e0a34de0222412
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/56e73c052d32a52e4a5d59dc1f73ea4d51e9306b7fc741375bcb454feddcca34.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 154 SHA256 35545f6cbc8e1b5eaa3b1bf93afd85dadf3293187631384b2e34ad6ef5e8eb49
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e46a2f5f5979e8ae03566a95db9451f5fa0e49d1d12afc2f825fb454d74d8a89.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 161 SHA256 51ef31eaab09f44a4da0f74a506a5bb0431f4d2ad2f9aff6a2ea47a5603b2daf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8d35f16fabd1af97fca41a775f410b994978d78f62caaf29d44ed5f838039ac4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 165 SHA256 f365d12c2e265490cbaae2b18d37cb0847196dfa2a975c0649bcc187a365a537
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a0244aa3066d45333cfcc77f1ce8fc67a01c4a274c187cb8fac553fb62af2b61.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 174 SHA256 7bb6d3e42529160e4006d94b06232676ac124c3be85ca662684fb78a2baf84a2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/933fa3fac6be4dbf5dde068a19ff3ef8df94492a2c2e33a402ad913b2aa71f78.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 176 SHA256 6a98732ad62d69d865a1d581b9328bae44eaa9023aaf08e68a003641f2228bfc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/91493cb774841810b915dea23620a9794cc4812dabd082d9765b8a0fbd8710c0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 184 SHA256 4f8a89a1296bcb68aa61245a99d68da1f27dad45f72984ba74e2321867d68b5e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/15b5a3df94fba922e8333ac8d9cffef56cf5b2ccf6b574fbaede88ba63c051b6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 198 SHA256 6bfe1f6c8fff607f72d03e6bdd94c01167c967f6787d22918d4433683e66fc7b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bea1a47a6d19c9d2a9cc33095c765cee61ac9357890324d7a8ef26f1ae2df57c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 200 SHA256 de422412c6ddaf6dd8c77d2357e6958ad773e461c18ac8fa96c9b1966c03f892
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/98b98f84e8dea3ba556be4c90236d571a92f2229338b298b454d89539059cccf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 208 SHA256 a575ac7420cde51ae9bbb0832ba32b3d36f50df4c1fdd4693518540acad1e084
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/780534c42094ae47fdf07e58da7fa94dfdc1829515fca2b163417fa743ef5666.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 150 SHA256 25275ef97d4359647456aba07c041af12b0b58750bd71ebd3d366f83b213cccc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/ba9a927845408cc54f6e047726bd9f55573bdf6a285443a62ca240ee27dcca79.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 152 SHA256 82956016df230b0ed3c5993c2921f692e1580a6ac0882c1552cb403c91951865
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/662e6a67baa099dafba5a9f0ebb3da4db1e83c3f514a4ce0e43bda89c3950226.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 160 SHA256 2912b523276f968c5ed7da8a822852141e57e9bf9800362b63c40a75fd07655f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/914fbb40620ab9d19764c4ff915599f1dbd4436378ff00875fde9fc606dbf3e1.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 173 SHA256 9698ca99fd7d4b0db207f2f5da5e0160612cfa6420b2145ce0e42eb2dcf6adcf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2e40f1396f7eaa34a9ad1e90adfbd9b7ad21bc94681a8a8d9fe530c0a338d1a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 197 SHA256 c897259bb651bd398c6d5071070db297217ef1790ee78b5f00aec4b17d6103e4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/fdb2878048bc5962987ef7a0e39613070323439075a58f53c24b8a22d230976d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 149 SHA256 4cd7f2ec9b81c425ab4f8c497954cf7d21a7c4e267ecf017a90155547b4ab3dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6cad82464e5e0fe48cefe89d01ae14cb99d0180b1bc1c2aae0430b42b75fc39b.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6cad82464e5e0fe48cefe89d01ae14cb99d0180b1bc1c2aae0430b42b75fc39b.hlsl"

#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "IsEmissive"="true" "LightMode"="ForwardAdd" "Queue"="Geometry+0" "RenderType"="Opaque" "ShadowSupport"="true" }
Cull Back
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
#pragma multi_compile __ POINT
#pragma multi_compile __ POINT_COOKIE
#pragma multi_compile __ SHADOWS_CUBE
#pragma multi_compile __ SHADOWS_DEPTH
#pragma multi_compile __ SHADOWS_SCREEN
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ SHADOWS_SOFT
#pragma multi_compile __ SPOT


#if (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 300 SHA256 93e8257402d5361c2f2f31974d706046a1399c2d4293af7bc4583a1a57ecf2f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5e38b6cff417034796cddeb7fc7a29deb00334dba9d8d072268560aafada5ca9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 24 original keyword mappings.
// Original program 316 SHA256 af574f6687fb67bb904dbcbf85a9ad256fd8cd53ea73e537f4b7d9ef017b4c30
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/27d12671873d8d75a2d1891f1caf1cca30532265aa3edcd4472b5dc861d8aeac.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 253 SHA256 00faa8aa6abae64bf3dea8d2e482184f0efec171a2168b4712f7a5f253820f2a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f5d12eed79a198ab1bbab3520214c14d5d0b5e44702483c16afeb3916947ce70.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 12 original keyword mappings.
// Original program 269 SHA256 6a2ba0c2c7cb464d0c48e404e353f68529f5509b35ed74bea520145a78e39f41
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/224ce8852921460e68064ca44fab5faabf6361752e41f7b08374ead150f7e076.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 10 original keyword mappings.
// Original program 296 SHA256 f59436ef48ce217668bf678da44484146dc38c9f0644e6ad77fb5cfd36dfda01
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/54d13e962522c2b8e7908727d40c0a8fae395ca7abcc751ba159ab88695be984.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 307 SHA256 f72668d6f2dbbda3e946862426813c8d2b7990cf3588e98fd6b57f398a6b1059
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1f09c02fdde1aef6b3b066f25c42fb22b294ae684cf949b02c9c63ba9a2373f4.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 308 SHA256 90538095c0bc5dc4a9811df848e41768caf50b0d3cf94f46fd4602d535594d0c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b669c8813d6bb298a7fa59f7c14328d42a646378a89dfe3f9da88b7b03d49894.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 20 original keyword mappings.
// Original program 312 SHA256 2f0b48fcddfb9699c3b18fbea87595182b1bdcb3d1321463fa2124a5ff7f76f2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/dde9d48fc02556a702dec103c30d46c418a8456fb871cfba66ceb8d2195e277e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 5 original keyword mappings.
// Original program 249 SHA256 7e400c708d86b1f68f4bbf1db88fbf51d62455b612a0a17124b5d6409937d533
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/fba87984801b3f4067e3a0a18903d3c34229a6d4205a427ab12d99e4168025db.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 260 SHA256 2f05acad3ae47b46a0233f70c1472ad467eaee058a26a09c70e3ad1cdc935b31
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f5368e5b4294252c5a779b9ae32c979b0281379f01881968c1552e3a34383eec.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 261 SHA256 bc003c52d0e7bd25238082187a72111b331a92649d3bd96213af7fcd3a0c4d00
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e41cb822386d19277f84997ebc085d20911f5ddf991be16ab1bfcbe8b9c53d0e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 10 original keyword mappings.
// Original program 265 SHA256 99b65e2d22954e5f2028e398543efb08d26069ea4cbf6e8007d6f97f1cd3a5e4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3945073ef5f58a7af183309872940c1bc2093b4852fb332db5cafa671b0a4b54.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 289 SHA256 af5cc30bb34b1ee9bc01a66cb36d13ae03ae58f4c8d9cc3a5cb6fc073a866175
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d6469f21b28765082ec9053c128286a69d158bd1a5babf2fcc408a5d3d6298a6.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 292 SHA256 4ddcd4c007fee625449f3c280d5ee9ad2c5ee6afa0caa2875b8f179b219f312d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9e4a2c01eb030768f8a3093ca52bcc9143d8f08b9fac7e1c5c1c38dd7ed48ef0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 303 SHA256 ccd9274585daa3459df1ad0b44db30ed0248e73ab211467904e9d532f6cab4f1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8b0a62671a6c723b7de880c5e0d3ba0d19cca57b87b31a4ee0d1dd5b46ce5b65.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 304 SHA256 5229ad7a037318908ee461cfa233c55731d68ac57a88b736fa026ec1fc1f28bf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/cdaf8c6c2951f362179170307c52beebc733ed0c0d422ce588db9516e1a074d5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 242 SHA256 f13b3c977091341cdaebaa0c446e8d2959a2cb760bd35408315ed07d37b88a2d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8be3ccc371ef3d7b1efd692bb6ea437b6bb1a5440e5ef616348437c495f049e4.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 245 SHA256 3e6f05034d1fc335c4367e344f4e954e5613d84cc842e39509bf1cd0bf04da0f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/dbd6a94b7628871644f68200065ea6a09e9b8ff416d3da4b14d083ed2a038210.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 256 SHA256 fe22d0ef50dbf18ccfad548af9b2bbedac578943f2538116bc79d3b11de8f40c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5da54670a77c86c582c18813891c1ee0f33c2bbd91926c0d8baeb69281e94c7e.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 257 SHA256 16abf75c55f160591308a83bb8677386a352d61e7e007c4b23635d1690491f79
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/df87b42a3c27b4da8359ca380d124661ac3069a83dd62b0e6f4f4446ae6266ec.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 279 SHA256 77b563642789e412d00591a2b34b9b3e7acf713d5f82252ba8b50bb69cfc3992
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b571edfd2c8587509d45d6e11ddb1f9de104d619f6c7e3c9670a6e5deba785d8.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 282 SHA256 ce93267b0b982070a1e1927a37b14e13112c47cdbcdd1a955c5064bc3f0e59d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a417dab6022386dbf48aea45ce73473826c7b98d97e0848384722ff4394d48bc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 232 SHA256 3465e0e8c67f68f6d05a626b851f0b77435c7374296eaa616700a7ed9e16640f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7d6f3abac71d5ac580b8097e6910c5c914b85e6663fb7716830f2718d9e216b0.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 235 SHA256 c3bac8fc7d827ecf667bf779033940c7f1f8a38dd52ffe8be133071479241c0d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d13de2f36ab5c4569d1f7ac9f1c6bbc905db718f6a17343becab9dfebcfd162d.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3945073ef5f58a7af183309872940c1bc2093b4852fb332db5cafa671b0a4b54.hlsl"

#endif
#if (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 481 SHA256 a014086b060e61c9240de75edd2c10e58c6f8ecb949fe5f7587bdb424e8f313e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7e56dbaf60ea8a8dece7f29ebaef69899685db3f257325397f15354bd30a943f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 497 SHA256 50cea0c9843d5566e1288f225fa548ae8eb3b3e7e2b0913e994878a8a70b1faa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9be090b2dfd649200539250274d401a329b46929b85a7b9e905702222ab742b5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 505 SHA256 1caa47cd2d5e97d36cbff0beb212a5ea051de5161b4199c63fc8b68883f2d719
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/daa5faae7de193042898045321b04d1866b7a4d3c3b9fb063ce0b6ac3cfe6562.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 528 SHA256 7f1f98b83ba82d9a36f2226d2959633f72ebb796ff7776b65fc5e16f6288d7c0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/260fe9104f2d94d24685f1af4262228d8e8aa4458d268d8b2ee7d1bc280760f7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 544 SHA256 75d1de641bd04b9e0bae644259ceb8a0f149ba22c668cc9e751d14f0a29aa861
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a50c074193081c29a0c7707f6ab4c98bdee63c697baa8478b9a851b2eb0879ae.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 552 SHA256 07e79742d2408f035d367b32da0ae3843ab3a029ce4c9eac7d465361ba9f6eb0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2509c2f179f4f3185d2c11395d98c2a54faa03199b7439fa3dc62064ecf4e9b3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 434 SHA256 3514752638dba8140664ede8490d6b1dcb4e663d943e7809d9f294189cf79221
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4592f6062c9739ae29685f0a5c6422bf091ff77fcae8ef6fba4ac05e4820dcbd.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 450 SHA256 fefa6d4c7ea7139f0ba5361b08d1f9c5ffac453e8dbdf2f5a2fb464f43edd81c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5f761ee4ec4238b51ced125f875eb564de7e0c2666b80056e8c6dde99cc6330e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 458 SHA256 5fe995f6235e74b7cc9721b20835535aed5c1621bdb021f49af644f39607a893
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/49c732eb73323f62164f5feaa87878d2b319a7859c59bfbda31e7c3d1e3271fd.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 477 SHA256 14559ad8b738a8175d640fc7e2b14e96ff513a42584088dfd682cf92dc09c9cd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/28c891851f2726ad51ecbc7fdf30a497e8c20e1528db0ca8252a75cb85c66415.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 479 SHA256 7279884be0f91c2ae00aa156596dacbe54562dcf7f7617cd1627ab0e1ad5e516
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8e47068cd1697598e9f1ba956df3f384774f295646c5be7e58af4730871c4178.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 480 SHA256 3d12c73601173700d01bf2352c25fb55aed704619f8dee89532a217fea60ad80
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d5c5b4c2d54c891f86cdf9aac7cdb9d828852454f17c47d32f15d2ae2588d4a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 488 SHA256 9b0fa521df6596962171305827a2eaa0e7f64b56ccf8b68310f95ea1c56347f3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/19a34e9719f7b61369339e2b7ac72daad4d6c113c5b1f2b5d1190dd1c088f661.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 489 SHA256 1a5b7e242aae1a7a08837d74a9ed263ba7187f04e2c7c9c14aebdb1b786871a3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e702246cf54156e383dbc5022d46ed74e1da2fe81c6c06c82cd46f3f58e4d5c6.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 493 SHA256 f57b7f010400fa151a947ec17837c600dfb276fa71d955458c67dd6953077e4c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5911ae07434535bc6ee69d2226938343d241b466d44fe29facaa3fdcc2a35677.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 495 SHA256 108af311db48762f463a64122792210a0dccd81130b4221f80ecf92e0fd0436e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0f1b3551ed2119fd9f03e17d952ddfa220148a3292c4d024f79ed812b6f6e3fc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 496 SHA256 9c0452a845f4808d1d8a1f2d918694d151987285e0bd4b3c5892b4a0db0453c0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/98f334766ff0e3898992fe83e7aa6a86b72f7577cf7c0858bafc4af1e03ab661.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 501 SHA256 1a29dcc0ac1011993a2ff259d939dda9aa76f2035ceb61b0fc128ae96683c970
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2e11dfb0781855a52c49a92d40a1f389fc3488608e138f681abae49edc3099ff.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 503 SHA256 5eab41e867fb29cd08401698f79ecbb602f4e4273e51941cb66e78f766d371e6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/64b1b0fd9786f828a1e414a80aa9f934a04b74d43b03176b9ff82a6795e97c3c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 504 SHA256 d30f4067a54550694c1b11e98c324bef29d3f47c9e0f08d1efc273f4ee39983b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a0e4cd6efa91cc776ee07ee98e8aa5e400a62faf40bf52fae90b79a341a08152.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 524 SHA256 abbe06f53b431729a5be06aa3ac2edbe5793b65e2e3a6546c4477a2eff69b673
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/71814ba22992ee5dcb3fc6b4863e94e329b07baa624c6e4633d5edccf59bdfb3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 526 SHA256 a2a71800c99c90a4cdf7079aa78c1b9a540fd5d11d6358386af0de8294581826
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/53d43d830c554fcd1a86a7812f606bc9c80ce8ed31f39cf328c6b446461dd9a9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 527 SHA256 4919883c48875d4293976234abc0c6534aa1df0581faa35be376065e5181325a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bbea48c8c391ca448f10bf07134cf7389b4bf12dbb4e8c75a15743bf9345856a.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 535 SHA256 3d9139c64054df096e7b36842938d5343068a404d59f74cb21f7ee312adff192
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/11dcd8302cba0ff38853c99314c47dae9ae6ee44d12f83d7b6456af100a1de94.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 536 SHA256 35fb34ce69305465b3ea57a55ae91b7f8aa99aa445fde349b0433fbcffee039c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/dbcbf4146996450858b62d61e5f605d9683f1f9ead547e48fa9aab6a6a42e2ac.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 540 SHA256 e4c4b0c319549b02a8852fafd4706a90bccac1005c90a3340ad87fef00820c3f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1922fced158041632af6ab0c30bc045b8917ca29478a04b84099faea423b18ce.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 542 SHA256 2e4aa65c4330fa548a6694ffc180bc90a5971a0631cad7406f18ad00a04d6cfc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/75cf121fe8d568fc1e60bba48fc305db865ea6b65c0daf776464a300f65fadcd.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 543 SHA256 68309d3504279a901ce5f416117c8ee200d6a64c5dda40f77f182433d5978e8b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3c263485f090cd08b6a347a5bb92bcfb45ecdd94c4719ec19fafdc4382c3874e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 548 SHA256 5db812d4e767a42045257151e01343553f81dfbf4b20d392ff1d8897ec59bc43
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6f0461c57717702d2f49dd12c7061261edb7bdc5d544e33e11c54240f5f6750e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 550 SHA256 96bf45c5309836e33c163246d2ad6fa175bdfa33141acf5a66170c4a3f1719cc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/054a782fc594640713be133bfb58b1e4437e353761ed9ccc8754712df28542eb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 551 SHA256 240c87b9113bac7c5a24e65bec34b7bbd1f7cd337c34b27b441b1a40079539d2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/c7af89b0f5adcc12cbad274f828ae96a1807c85eed1599a9927002bf04618397.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 430 SHA256 7703293b27b86e82d4d65e1dfd1ae4e8df1af22d397217807376173d3616e061
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6cce2eb0b7639d54675d2cfcfc46716a10658a490ba9bf5ce3c24e437880f3c1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 432 SHA256 eb24ddaf780ac5cef6f21e18938102b65d24c5292f93c1f18d44c295ad9d7d81
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/937f58f797cc3ce9c3392e733008208d398eac84b7eaa090c8e1973d4ad344ed.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 433 SHA256 d360f9b0935af6f85d8c7d42854ef18e39c31959bdb9756c88bc44500ea1aa0f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/760553210048df77542c51547c0df36232418e15115c6f817c740517f684bfe0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 441 SHA256 8e5f2ef37a23554d535d81c809357c92922fbcb6c380da763ab972b3f6420f73
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/471ac1245633ebb9dcbcc595648f21943fd26c722e22c19bf3f2624edba8e681.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 442 SHA256 593a6ecdccdfdd9438efe1f5ea2e242c24f5f532045d1d4090d5194b6b76cd9b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7b1cf1f45ae52d6dc96567416beb27e731b8c00afe5944801bef8683039cac1f.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 446 SHA256 fefebeffd68953e4cea20dd6150bbf61de7616379100081692c0578ee68b3c5a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/deef06a505e2268242fe74fa8e98bf5722e893a168df585fabbc89ed1d5340f1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 448 SHA256 5f188aecc38e18a82d2f356183178bc94b9f083e78fc41e33bf157d914d0e299
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/938229eeac45a4d913e05ebbb1dc589a6f45bf0dfe21fc1864bc5b3b2473553d.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 449 SHA256 922b05a7c14cf4fffe20355547118239c8ed01f1d07f234be42b20a633fb4d7e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9b9b4407900b40e53d914d9c736e440435f1c1c7fb99c4dfe1223f8a20120a19.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 454 SHA256 530a0d549bcadd0075b508cef10f50878f607db0a9959e05ccc53a46ebe6f698
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5ce0f5968d5b6fe568d5e9082b2dd02a43b201be7df6795b00648bbecb032fa5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 456 SHA256 b92d8dde1e3b9123ebead18f5c062462b7b4ecc8eefff9897a15dcf5cb1c0458
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/dcd4e477a7ee0b415822915908901e71ad98582675283f17cb75790cf0833556.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 457 SHA256 fb9fd78944b919f15ad605cdcf82dcf26509ad3770f9ce1be09725a1c18384f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bcc2dddf011081550632bb4e7e9c704b4b416582b12785228a3701f5c69c4804.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 469 SHA256 b25443c070f62cf1ddb92fc1c67d44f29d6937dc2b78ada07b94c078c6c4b2dc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7db87888ea48c82a47a8ed463ddb4ee970a9d9764d7ac7eb5c2176b99a38d0d1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 470 SHA256 f7741c00fad3ef9dfde0c4eacbaaf6c09e66dcffe98a7e8c01979f8de8ec6225
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/60caab2ebf4624e13f84bea5971b37070b607138b42b66b7aea58844ea6636e9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 471 SHA256 e19ceda4fcace9310bfa4904350cd245cc16e6ab4e926acd5a857f2300cfcc9d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5d967206cb5dff17618f1c3007b96106ea074c884a132698002b860e3248ac09.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 472 SHA256 33b8cf3858e22fbec7f1318f72ce5e4864cc6eb5c7e6cca734d74a6202f27f1a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5b6d769d84cfe033957b994e9f8048e2ec199e1462a37c5082c0d230ea2a6835.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 473 SHA256 4df22e48429e58f6497026f76094fe29e9a4a7b474b62f9896f9f65e8c8402d0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/847de9546a876e0d8f0301b552f10ca6cc78437946ae436bdb05c0de5042ebcc.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 475 SHA256 37ac260d0e04f573eff722c4b2ca38e6de80351e7256ffae6a0d1c176ec8226e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e6e7acb5b871ffede7ad6552b81c888e401d5e2040643e1592cd5b516405451e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 476 SHA256 29c2d24070d038ba469fbdf8d75fff0d864fd597579e370def1bac0d2556eca4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3012880c796c003bd4535b4169534d114c6865bf72ba3beb3a5bf6b1e7fb8cf5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 478 SHA256 df143307ec146b832d50a26473077dde1f9914f0f5b53fee04d8c44a48bd9d9c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b6a9bbb5b1cd8c15c4c6a037469a5d3d2d1826ee09068d96bafdae1db68412c8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 484 SHA256 f2f3097a8ad02e612d5d59c3af2df9a5f6b4666d6c7ed5473de132fe311e5cd5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7a6922ba3d6d56ef2d45218cba76bc1c2571bede178b83df12fc05f7458cf75e.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 485 SHA256 a144b0b77c35c9cf95846085ce64ec4653846edc856aa95978e031e5de12b2d5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/514603fc1efb1bd97889dea55ed63e1a1ed99c112865ab8558d7f2c551426a63.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 486 SHA256 1758531f134a014d13ff3860989df9de2f628cc75d5ed5c305d5998f5c95d411
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7c2b2606815fdd0c2229012d780f066d336a32dfd2aa91eafe71f9b4d14333ac.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 487 SHA256 a8af4786e0eb727872c1fdb03c81d0286d91589a30107a766e25fc884cfd3ee7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9a68a9acc611b95c89e567a3facab42ab5fa49754663203c5fcc91126254a082.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 491 SHA256 8bbca9569d6db28ab3b0dcd7f138eb1d4ba103dfcfea5722118fbd0ce3655121
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/ca0b423c80ea79c624250973f626e4c51938030276f367fff6a3f5ef341fc345.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 492 SHA256 4bb1bd65c5540f65e14b123757038e37274688f75c1cfc64a561d336d5b0eb32
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b133349277b7e6d731a7a7c795780b36e6106a63f45b976a191d0d0349cc1ae9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 494 SHA256 87ce4a6ce078195a7b6807d196eb0a6b79668f2405c71652b021afad6e7ee2ec
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/fa09c82158fb44768539a8cc798f3de31520526075d0217903ba1452cbd82dc7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 499 SHA256 58a2e56a5b04ff96ff43b9ca203f6cddf9a9b0e9a8685c82675ce690e8b14951
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8297d6714de930b50963ac99753c7753785961c7442ca310c55ccc578c2f116c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 500 SHA256 6ed17b683a46027bb2033758805faac76cad91bceaeac2e132dc6132dc2e79a0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b8ddc020fd0ac8a6000f9ad9610a05f11329b391540127db9d114bec055c1ac4.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 502 SHA256 e97279048173cb6d529a68ac119b42f870dbbd37b7af18f6e2490ca4302c087e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/72a8038cb0782ba426b877569c7a0ae48bce9adbd77d3962b58a0a38a67decb5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 516 SHA256 424c346d6174afed25e02c0bfb6cc5aab6561798a6697f66ed4b9a9ff51abd87
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9fc2772b2449180a2f873ff0c649975cc4bb9bc9b59daef09a0d9790838fe1ba.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 517 SHA256 8cc27ccda9556767e05ff95e5dfd05535f47349acc587e103542636b76c674a4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5784f8ce3921ddf72109713ad2bbd73481798250407564a197772daaae1299e1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 518 SHA256 fbc05cbd94bc12b5deda004a47101e3cca8c6cabf920b011c580fdae7a61f63d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8686704b07e7ced5b4ec5dd8fccbc3b50a3d68d4d63b7136c0f4cdcab5d15d47.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 519 SHA256 129560c8361e24421fdbd56055cbc4284aa3663cc2cf50be36439528f590c77d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8787ebaaf216647edddc99b7ad94e779ce73c63eb7ed07fd83f470f255597d51.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 520 SHA256 8db057c10a1c821808ffa117347b99b9634ef0425ddeea2eb7b22c313ea7513d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d2ffd71e5e5607f95ec35978597f029deff56461585ae08adf93ac8943f48307.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 522 SHA256 2cf35c3d545d4f78c9d9756a0562640e30d8b7e8fd5eba2d709f6b4e3050bf8f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/db51d6f7a615c4f7ce4309be2ac5b7d6c64b8e03d15acee41bfa7b6701737bcb.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 523 SHA256 8320d8d32e4416ec7ddfd81d1899916ec041aeb0992f6028db0ddc8f436e1840
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bcdac762f01a47bcb3ee03c8256d61cf750ab7a047787d16593e1a2da4a579f0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 525 SHA256 7514f4ddeae76f85bdb7548422bfe8854b7a645ecf18a11f452656cef7c11f61
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/ad832ca38091bdb06672c0cb9134a6115a2273afd873315340d8cae9e4cc4c88.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 531 SHA256 ab4cb12065b9b81ea7fa1f29b862a023ed636b8e4590f44e74ef6f741ffb802f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2c1bb1f79b80e8ddda796050fd977630e40c386252cb3864283536208795c65b.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 532 SHA256 0963e71ee2a2be2fa9c71257e37e167302d24aed1345a3945fe2d992eb7aec85
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b06c8ebd22460d42c4be26d99f5c96407d46675db0fbe14ad76aeff3b96b2e20.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 533 SHA256 409408569fd9a6c826f1b54c56fc72584a0f8017d2100cad22a322f5779a18b2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/66f0f46f1493d2634aa9ec3995fcdfdee008d3986eca0b56cfdbe08a6a0e904f.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 534 SHA256 9426ee3b3d37311b27c3468d20226b1f7dba811b6e32d2ff6734657f11e2cdf4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/c01e21d8d85645d10ed7e449d60d0858fb6a5519b0817e8b534621937ef14e55.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 538 SHA256 2cc37413bccccd4ba000e9827b4c02c72d2c069239c692c8afe521bebb74931f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/c6419032e761fa307c51829483afb1402160eb78a3d1b4c6259177c842714ff3.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 539 SHA256 1d5e86e961edc20cb79b177590e0e0abc62426e7d959c0d9cf056561d2362009
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/765b74292e053340f22fdcdc4567ab403dfe0b42b10177e287323b5f43742b42.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 541 SHA256 073aeeaf9babff1a9afd3d08578f99c52560306c74727e8d0cba35f831b114bd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1ef67cf949e02513556b7f0858879dd1553c621fa1c0e5e7aa2f4ffe65b5e854.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 546 SHA256 52cc2637af5028f1b818739346d32065fbbb4d8d77891d91acf91411a068ee7d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bca51168e47c22a6e7fe7c0e7c9325e91b440b57ba3c1fe987455ae7bb39baa5.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 547 SHA256 028fe348b2a7ae6093dd91dd1ce9e7fcc12451f20595561aead93f230bc35ccd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0a4d1dc6e81485dade15a0247cc97020bd500a02873bb877b6f1645a3e90ec6b.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 549 SHA256 79f3a2bd1fd0c674717ed11ec16688d8c9e83fd673439454c2bd9e0708966793
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0ae8ae5a8ccc611632a145e623190be4689a08e4c9bffd3e45010274c0a52461.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 422 SHA256 b48228a30fe4dd9abfd9f6afb51692d590793c46695918632a00c6ba35e8426c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0849cdc357f49d3c4e5c61b2bdf9c0553b1eb68c622c11e23bf2760b7699c61d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 423 SHA256 0dddcdbe57794db595579679a575f7db5916ab86ddb8661810b5272a24b1fb8d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/137fde8bd5c4b2adc51b3ca6d18d63a4c8e09ba09197814ba4206085ad53405c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 424 SHA256 d54d6f6572fedabd3c85cb5d53f0c78466dd9c532db21c5a6c2940c554d0912d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/587d5722ce09addfee2a6e27b38524ca071cd44250e63fe62f2b80d94a1280ab.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 425 SHA256 16b51c08628888ea5a2b52eef429fe48d3c29082097ee12a6e0b82b0a86b40a5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/156d6e568c84948e9d4cbd284dde170ce9a646a4506f4c3acf6274be69ef59ec.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 426 SHA256 ea4b6be60a00555dba5412ffc820184525c272b480d62385c298bfe6444f51d1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1fd8248a09796c97b695ed4918a4507a2cbb8efc568a1328179f6da00cd77a60.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 428 SHA256 da312e546b34b7be1b44968f519fab5dc6aabfd69c370d82df59017689ad165f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6c0282d0302fc05a86e4567a39437177d994048254681f696806731b4d4c1ebf.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 429 SHA256 90fa7d61b0f4f5505e1b250d8cbab8a7e2e5e383c1420557ffe1111b34b4d2fd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/22e1146862e274f9e00d7b72321fdca364d54d264f129099efa9a82c7af813e2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 431 SHA256 8c79c29db978d5486bf8788e97336883be88cbacd85ae2fe23e505d4002c98a2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/101b0000c8b0343cedaa9678db5b8e3d78345668d28ba7428fc65c5600ba66dd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 437 SHA256 aabb75119537caa0718e3bffcfd96d34b7f9b09ce5b5759563257683f6454731
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2274ce9b5ce21dc5e965b420a6dd901738beeeb297a0396e04c0c92cb51ee73b.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 438 SHA256 bd7b04041ed1661dd295406dcec4b81ff25e21d0a8e308800db2492cff0b2ea3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/7016e66d91a7319a0f2584c466c02c74c8f9a7133e0323a56e66c31147a8dcd5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 439 SHA256 db3ed2cecf435012e47d241b7dbf1564ab1cb73f0afba1bd47e94111fb474a13
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e010262ebd4732e7def5443691be16fc13dc9e8b8b9aa63c14d63f817cebeab4.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 440 SHA256 89af68e7ce48049e9cc0b8fb2dc38561c399d562d3721511b151cb7780d95ed7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/230ef09f170d9813113842371c633c2d9b9aa921344881e07ca3631c2cb486c8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 444 SHA256 5a171bcd561cbfd9929c8af50dd3a12a62e93aecf75c09443af94fea9fe09e37
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0536ed3c5802df7219bd19b8bf3794fd77f0d955f73f0b7f58df1091d0b3b0cf.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 445 SHA256 b7ce2b5c4affb79896db2075502edd2df8428e1ad88308d7a51b62bf7d219b4d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b2627324fbf9749f6bc781efdca2966a97b68f9e015d46dbc4794e5bfa1d8720.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 447 SHA256 185275db6bebb9f7dd18d5110ef7874c8e161ca495eb34cbb97b65f0108b877f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/4a293c7257923a64ca6e7cdff63f177f8f39d7e80fe68e26fb64fbe053dcb9da.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 452 SHA256 14ec57c19122995de4b1af08faec27387e6b2e1931c10f3bba9a2c6f0d55daed
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d541aa2ce2be29131ec618575d117c71dbeb87ca012724bf333edccaf7a3cb38.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 453 SHA256 cd755e7d0d3a14f43b3198c59ed14fc4d5e6edd2fc8f5b38dabf16d343b4b37b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f92e20dc2b66e92aa42728d311e8e5171b5c9d40b62492551d32079226c6f0e8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 455 SHA256 0f8adbcda1f0f16af800cdfdb165c9cca70326e1f1626c62728a5e8d4179a52b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/63668159f89f0bc45b1a5974e7dd79f1afe8c5923f44ae1e25793551d4a35463.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 474 SHA256 407635bfa57406f896d4ad85d11fc793fbceac465432437eda6d70c01fa25198
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f7bb7d255555c3da063579d80e5d66cb18ed98ae18bb0af1e7b22815c9b153fe.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 482 SHA256 cb62c6c48fe7fa1b7546ac8e50947c5c6d5ef208cc3d83438db6b26fd264fbfd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/dae5a09f9bfd3bec5a8c00e091cb2eef70da6584c1029bc95610516163c147df.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 483 SHA256 bf30451761f682801ef54cfe9dc3810bf1d9e7e60addb527b483014c1b281e72
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/cfba121df2269ce1da06d34399f301a3c0bbfc6775dea8e86037aef76d256205.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 490 SHA256 a1ba721e3f668fb1001f6255442a8af8b8d5eb76d780e7e660be932f0c56392f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/246083857704fef8f75bb8146ef745eb880c00155536fc84c53d6da35922ea1e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 498 SHA256 e2da2650ee7b661dc405fec460f468f9f2c49a7b930f6ec1238b381223a7da1c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3351911cc4eb53c06dddbea0d8dcd5fa1592373cb5817ab93d6375744971ac95.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 521 SHA256 88175d80474938d948424a2023a31fc330c31aa0dab77c09a74ce769c03a9d69
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/736eca34c19b049cb31256c126752083fa5057bb7c904c82155f2fda71550e25.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 529 SHA256 10f34c8e8bdc42525fc324127c4cabd132d72629c629831606d226e752a60b31
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5ec57c9da3f40bbb37eda7a25bb863718e5e5fb4270e80b283c8ddb3145d927d.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 530 SHA256 4045adf05c9118f21642c81ca29f96af71f3ccf1faa5e38e3f89855dc63e3e9c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/1651715e31d473d187e4e484c67753c970480d60f3cfe4695fe558efbe7f211a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 537 SHA256 6fd6065d7d85eccd7c1a2b36f8efde73689b4d380f063b0a45866a27470019d0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e8e69ac6e4c362e3308ef926c2bead460a12a70009931c7b6038300808adbc72.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 545 SHA256 a2918f375491f2ff4f021fc3690f543a1d407342c20659933a4998db7406b0e5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/52827510e39fd31c597fb2aa3bb20dafca7da809e8cf5c6a04f1cb768705f1d9.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 421 SHA256 3849fefc209a6ea6e63101f429d2c306a85c02768001a73dcce150e537bfc31b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bc7835c8d80d004eec7bc8da2fcf686b437125c5059044a1a79ae2899d5689c0.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 427 SHA256 eadcf710583d76f6851bb2831fb851fdfaeb0a3776d17d849623f7433783e906
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/86eeabffa8e8be3ed3a35536d40e5901a0169555d817bcb4d7f48429922517e8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 435 SHA256 25f536d28a35e1e3025fdadb4dfe37f5c5c083dccc6740b1bfdec6c7f3cbd375
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a312d30554cb9528d50aca5a0c601064a38949e169df1b9093ce7d4878569ef6.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 436 SHA256 d6271f787827164885a078f90c84222e46dd15cb9e33afc0b1b4a0cd8124b6be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f9c9b452df1f6d565fdbfe52826e488443c1e023820ebb78485e91dda979f003.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 443 SHA256 1877e60d4629a6e2438aa35e6530c8b8de631cb602873870540f403d50de624f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/87ebdc3228ec5adcda1312e7e547e9485b105093586b6b717a56b4d465c0e7b7.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 451 SHA256 e45eb8da405fd84d5a18e66bee33193a25fd041ca815dcd0aded41c2ce1d7c51
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/0bd11a4b14b1ded5d9499f05180b9d2ed76c452300fd1e7e8d7771194670b345.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 459 SHA256 b8db90199ee594540c022eff63855cddeeb20e95c46280b159e57f580e2aeb73
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/da36a672a40412fd3c37d9fa52d1280d451eaa1a7b55c4a3aab8646d9110ddce.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 460 SHA256 0e0ea7fae941badde03137cfd2a9e7c5df8e6b59f8e9a333acbc6323a408e3ac
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/14a80138e88f54b66bd0c6b29ee9232ec2b644864a5e7b342f2d8c1bfe0f662c.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 461 SHA256 fb4e9b53b20389f205659a4e1f8ed51be63b15e1622e93f4fe820c3b911c9529
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/522bec81231e2213f3775e2ac178c00836cc1049ca93471274b983c88be49b02.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 462 SHA256 c4269600fad13bf7ade0987fd8a0e10d8e0c6fca4b511c8859426918bf11e163
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/47b8e4fa0c45a9fa9c99d73c16e957e92381f2541e1ef913791eadeafed5993f.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 463 SHA256 1f521b29e6d9a4dc125ce0a0718703295dd91f544aea589e1e68ef058bfc8c39
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/9c8f872b5f71b58dcd873849a03aa31b8d19d6584814d71367e20f21ab913963.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 506 SHA256 c7105984da3577fa406da07c896415b90f2ad8726c9335eed8848679d967f7fe
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/75e0e77ebd8914082a451918edf6c080dff7bff6da4fc54f5ebbbe2fd8ccbdcd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 507 SHA256 888d592116ca124c1fa7da5f5d7621c472ace56a51ea220ae4c06f143e64a022
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/81975609c0271c478a8544a56635f5cf4a01ddfb1e8663da6965fda66d5be886.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 508 SHA256 c3c73dec6127cebb262eabacb9e7e34d09d7061e83d9961654d01fc6124c482a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/5173b1c065ea528c112313731e93248804529c0a7422e3fc28244eb92b2c5a3a.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 509 SHA256 019db26fc4b4b7d9e3628d6e9b3ed3e5c16c419e7ddf46de172344c49f07f2b7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/e9cae3c3e2813eb6f070eb81e1ee3f3bbdac2750f95867d50b13110faa03069f.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 510 SHA256 ea4e1ed35e7aee246ab5ab603e672a5f953659d87648c08141d060d9b74bcbef
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/219a9dc6d996d02f1397f5cdc43e833f120bc872673e115e68713feb50258577.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 412 SHA256 b59f330144b4ceae3534db0ba71016cf8d7393f6152635c63172be67802afb7b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b6bc51f0ffd2a26ebd59d0bfbd521f4392cc4f7692907db8981390fc7adf35c2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 413 SHA256 2a2ee4bbe0781f93ff99fd01e060b5900557a73264bf75ce696725a3efcab7d7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2a2e61d7d59c9e308ef02b4f80416234f3f9a2ab10e917d40a5f9a8fdff0f062.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 414 SHA256 f250d5871460fa813c6fd838b44f1a65f56411f772ceda0989858c32bb0d01c1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/909e1bee2ac0d070d2de8ea097aa8c449b5df874f0f01ae3a10a35acb32ff4f1.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 415 SHA256 0928c6e39c00da7fbee5621c953390ebba6c8d9fc49a1d2541b62abfce87f4f9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/91d4659f865874d3b0421547f2fefa15616b0f5fbd20061e718f2a746467e3fa.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(SHADOWS_SOFT) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 416 SHA256 54b50c773878a08a5628018039fca6c1cb69d9d05f3bef4c8e5cb7e90a810c6d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2c92c6ed6aef3deb9a3f7ca0635df8d6411bee944a4be1750d5869b292981b56.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/b6bc51f0ffd2a26ebd59d0bfbd521f4392cc4f7692907db8981390fc7adf35c2.hlsl"

#endif
ENDHLSL
}
Pass {
Name "DEFERRED"
Tags { "IsEmissive"="true" "LightMode"="Deferred" "Queue"="Geometry+0" "RenderType"="Opaque" }
Cull Back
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
#pragma multi_compile __ LIGHTMAP_ON
#pragma multi_compile __ LIGHTPROBE_SH
#pragma multi_compile __ SHADOWS_SHADOWMASK
#pragma multi_compile __ UNITY_HDR_ON


#if (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 570 SHA256 ab392745b80fc8e6c89d82c8c1d2779b8222acac50a9227bd1f748c5681b229f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/37884f94f7782338ca7dd7afc999ffccede77c55e502355f05eeee9fc9ddd711.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 566 SHA256 dc77e67eb1e02d05f15fde18b6c0a9476811cbb0f422d0da203cd7af7050c296
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bdcd1a7bda950b8099baeecb92c8c0d298604cbe84e1686c05ca73f1ea8a0491.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 565 SHA256 43598d8a390ef7b483384bfa668762872e0f95e134d8755ff77e8097b139c086
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3c2554057d87fdd29c939f8d8be1ece7c5a0aae4365af6e90cb7026efd214f41.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/3c2554057d87fdd29c939f8d8be1ece7c5a0aae4365af6e90cb7026efd214f41.hlsl"

#endif
#if (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 593 SHA256 8b6dbf0075cbcfefc2b9c2aba86e76dea3eb9f8ddf74aa3a0b323465c0e25397
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f63dbcaa6ffe53b4dc9823e6c9572c2e8c5a6862ebf7396c5c96368dcf43de90.hlsl"

#elif (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 585 SHA256 850f9aaf2fd727932df8e62225d9b2f0abc78f8cf60cf1e028b1abb728848512
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/02cb992f8b5b38e29c0d685361b0463d04f04ecf45efda3ce4eb7796d101637b.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 589 SHA256 34bdfa1c5a4114f8aa543e4fa11184b60675ea03e289618376ac8af638fd7d3c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/ab2aa31d8fbdcad1c96d9c8c25ff216ea9a05db0d7602b66d6f44a3853b42cfb.hlsl"

#elif (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 591 SHA256 685d87d735858b1320b0c20d323b31ff3d3c9ea5ecc26b09faade7e1ee25ac5b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/6f0bd3f6aee2dc90e7576280a9e74fdec01a47a5888a997df4cb9bd3a1bd608b.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 592 SHA256 3a3241ae250480a7edde97fb910f51d8a2d4a8de35ba312a97b2d48a30ddfb01
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/fd8f802ada977e1469efb3c43676bbe83d7cbc117de21a9aac7f304a619dfef7.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 581 SHA256 902ad5b075cd56df96cfa005c5d5fb9839a99e19668c6238984ebdee3741cc9a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/042fe3568c72e2565fa8d376b1182bdf7c5f2d6b4641c3d46e23a292687ccac6.hlsl"

#elif (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 583 SHA256 dcc4a8a0bd8678e83375a604adb85ab582582e9c08306b23a04abedb8a1adc35
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2f68e4728e0954a6cbf7d3c0f5c43a3e3a32015a7cbdbf7346d41d52d3cf08ed.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 584 SHA256 29cc60b7da78b1ae0ad7f7705a9b5f7d9f6398e051b033008117836082bcaae5
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/969ac3d917face8da680f5c0cabbf1348304317db33c0d0e52aedc485699a2af.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 587 SHA256 e38086f8873ea9d0ed98b13ee71d885ddd408640d9cf4d0ff0dfab504c85ab37
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/ff6064ff8f1ce8e7cfbd0d2fef7dc0d59112615c6c8c16d5ddf74f70f85a3661.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 588 SHA256 5d404450e00cd75d7b401f5c46dfe033d641aeedae58bdb18dad3c2560ac3b55
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/2aab91c9c4dd31fd457e7eb9ba987aa5465784d8c8b6da48a3f0ad47c46c13d1.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 590 SHA256 2a94ec43f519fe063b3103429debe06ae275984de9ed4a458384d93ed6f1525f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/f2b23c6b1eb778415fc378ad98a57f9675fc62dc5c31837d76df2c0300c18974.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 580 SHA256 9dcd8f8308cbfb0c2f018f349d1cc6f98c693c26d31316d710d1ad116b29290a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/bac6eac8e81cdcb4528cf661577bc42cced7645aa1ec0dd061e576e600f038cc.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 582 SHA256 2b4a7944e1cfe93edaf6562ee3e6b5c820722ab33257b876c594b297ad68bab7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/40eff8796cce29031cce31e063b6cc797b82d315e6721432a8d234010af2bf60.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 586 SHA256 b73b04c32562f464e8b07199e8f1ad3164127461b6c46b6da053e5c48b140ea6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/61f0eefade0d9d92eebcd4c1d1732cc581095d23b2a47f779517e37c28470d23.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 579 SHA256 9bf52376a16589447539a628e007c6cb7fbe4a9cb4bcf0323978fe9c3cc59487
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a1355df24c78eedb566b2d2673cf4cbe85af4f697240a71ffea6df60252f5eae.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/a1355df24c78eedb566b2d2673cf4cbe85af4f697240a71ffea6df60252f5eae.hlsl"

#endif
ENDHLSL
}
Pass {
Name "ShadowCaster"
Tags { "IsEmissive"="true" "LightMode"="ShadowCaster" "Queue"="Geometry+0" "RenderType"="Opaque" "ShadowSupport"="true" }
Cull Back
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
#pragma multi_compile __ SHADOWS_CUBE
#pragma multi_compile __ SHADOWS_DEPTH


#if (!defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 595 SHA256 7058e4bdd82f288d3d789ed80a40fcd76538dcb3352ced54607aa375055b8e3c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8831924d0d2947cdce8634b72a1f89b169e61667217cad26122d067efcc5f1e1.hlsl"

#elif (defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 596 SHA256 f20e60ffd48cdf1e66224d11958cbb7b8cb133d50d7dda383a08639c622ee030
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/780071c69c82b8f42e41818260b918e7dd8cef26ada1b5e077763202c2e9306c.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/8831924d0d2947cdce8634b72a1f89b169e61667217cad26122d067efcc5f1e1.hlsl"

#endif
#if (!defined(SHADOWS_CUBE) && defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER)) || (defined(SHADOWS_CUBE) && !defined(SHADOWS_DEPTH) && defined(UNITY_PASS_SHADOWCASTER))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 598 SHA256 582b0b06686748c63b0747221461c0822655a5f29f0d84d3d40a2453dcc61250
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d4d5c7a946dfb31683322b9ebba1aaeb811984a885f269e2af8893294a824722.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/ASE_ASE_Standart/d4d5c7a946dfb31683322b9ebba1aaeb811984a885f269e2af8893294a824722.hlsl"

#endif
ENDHLSL
}
}
Fallback Off
}
