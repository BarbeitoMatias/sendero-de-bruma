Shader "ScratchCabin/Self-Illumin/WallLamp" {
	Properties {
		_Color ("Main Color", Color) = (1,1,1,1)
		_EmisColor ("Emission Color", Color) = (0,0,0,1)
		_Shininess ("Shininess", Range(0.01, 1)) = 0.078125
		_Emission ("Emission", Range(0, 10)) = 1
		_MainTex ("Base (RGB) Gloss (A)", 2D) = "white" {}
		_Illum ("Illumin (A)", 2D) = "white" {}
		_BumpMap ("Normalmap", 2D) = "bump" {}
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 400
Tags { "RenderType"="Opaque" }
Pass {
Name "FORWARD"
Tags { "LightMode"="ForwardBase" "RenderType"="Opaque" "ShadowSupport"="true" }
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
// Original program 73 SHA256 cf95db237e5be33c3e5fe53a4c984e2422ecdc0572335f0a095922bab8394382
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/6d13d33a7dc6dc734a396e6910d1ec17b606c83bb06e33596ae197dd7ee609cc.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 83 SHA256 9afb08e6f1ea31744cb3135e512229941f8d50ce119e62099d6116f601edf533
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/ae5c85d52a09ddb6cb78d7fc9b9d8fe7a9ead4fada37e166051609c95c674357.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 8 original keyword mappings.
// Original program 39 SHA256 4db60f5408f1b4dab10677ee99659f7dcff590620f301a5a39d6fcbd5f4ebda9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a995f6464a2fa86884c8b4eac4834c9c0df1945597ab7445090f58f8abc4d851.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 49 SHA256 4f816fcba07a2c515d601b3ef3dc5051b877c6de332c9d0fd83ea97c16e5ce17
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e1516be3babb2911610315fab3c3de5c752b06a3a57b2c2369d1b179024477ae.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 60 SHA256 ad3af88f0cb3ac0c63738e494015828f92d493582cc8f9e520f07b2ed7cfb3e9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a23bfc0cf11c70d29c30502387240108f0a0a830ece49d921480b8eabe42dfa8.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 65 SHA256 fcee0944e49f7f381482af0868045c13b34366bf7cfae9b1ce998c5f613d0d69
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/88d9470d9182b0fb9f527c6da335144c35fd34c2125432877fc6840af84b4b67.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 79 SHA256 a9efa64a96e3d2c4637aafe770d97d729f0436a97ffb3790df845383e3b60bbb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a9b12b0373e7ca7c87f1d3f90f8c05473c1cfe4799eefc4fa6e9bdeddb5ecb7c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 82 SHA256 1531a06623a1418b7a9940934f50887d6e6a6a0ace8bd4a6e06a1438e8e1add2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/6cbeef2cd3328b67b2228930534c3da1ee44346d575c799e71fbe065310f34e4.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 94 SHA256 f9d7c382bf05310e3d799a44b40c4de9d17d5703aa0b0ffbb4e0d9816de8d90a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b7b43d9a02b4c51e3f6e8c9f8e01c5932dc5aefb87c1ad6a130f776e3e92d7d5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 26 SHA256 f519a2f7a80a4fd08d37c88da7bbf0f2ae307ad85621dc8c4f48865e6fc967b7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b5852693230380f3b03868d40d52eab2ef6923dea3355bf5558ef6441bce8086.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 31 SHA256 a2604e5d572a5ee5844168fe9b021e7407f6d4a84dfd0e2b13aedf55fb219340
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/91d678f58316566cba607622527f76e3fdc2aad9d0716bd1e7933d6cc32986a2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 45 SHA256 7e4027a3487dc13157ed2fac60100b6703ee51a401c597a6dd86496beaeb6429
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/15b19296724e5a41037b91c3456cf0e164893bb6674e1cbaefd4fbbce0539cc0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 48 SHA256 e45547b6adfd2be79c503272af59010209e52e51c68a618eaa576f18b98d0a29
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/dd9749532ff2e0ae5c49c26f0626426d78c92fc31056fc38cc4ba09746cf971d.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 56 SHA256 58c33b16bac24b38338059c0c11df49908d0f50665aed3303c4f87cbfbf3a956
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/747875a30d72b75276a9dbd3f77cae1cac9c3c1eeb7bb49383988144b45ed7a5.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 63 SHA256 32bdfeeed0cd0777bb3b09f2e983a814e5a7e650c7f0a334609964104776eaed
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/7c374061a20d5181032b1afd2b4616161f4131cd6526950d41a6c53855573d93.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 6 original keyword mappings.
// Original program 78 SHA256 8c5ef04e397d9035cda25b315191e0d556261f4617f5e29ed03c2706c708166e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/ac4c3f4bba126a30da36d3c92a8f525dbb54fafce2b3cb5780c49bdfe44a94a5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 90 SHA256 3c9e349f9740c6c61c366bd72237369421a34103edf43d6d74da8f02737ddc48
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b88276c51cbf090fa9c0168dd7ccfe00ea0c08e172f21d05ef117ba2e9540d14.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 22 SHA256 c266ec233beaa4a76f9c5e620f699f025eb2afe925b60ab5c51ed6e6806ff174
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/173ff59928b4d475f18e0196c67fb9b5fa0f0bf4d1479493df54ed63b4b7e0f3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 29 SHA256 de9d4964a62a168f1528dd05ece30c6bba7bf581137ed6beb3f552e433717649
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/fec3e6da4982f3a41e3d002c65a96123bfa81600781470c1bc53477b71bc82dc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 44 SHA256 9a3cc3edaca15f50ee0db88a933796763f740ef87f26387b3105c880661a81f8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/4d121b3b76b2c90e94e7809231a29981a58f3e96069fcc4c37d46f77b78b4d51.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 52 SHA256 25dd6d3bdc59cab8d40edc354164d63e4a29a25ef853056f0282b67b75a86313
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f76671ed83837e32959593b5b9e7fc6dd58fbb7b100eb47fcfd97b831bbadc6a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 75 SHA256 f2ef3171aba48517e89d81e2ea1cdf17c28ab9c3ed0d975cb63176d244e11bc6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/749eb9d4326d24e31769e9e621083b775e10ed4a224ed99dbbfe0f70fb56ae50.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 86 SHA256 1c5c240257b560a751a936589cb2d650bcd744c7f9a99b3643739b8ef715edc4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/3881e9ccf60e5e43d0ac0cc4f8cfe3f3e937a7fc9243e634c64c1a3ec875597e.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 109 SHA256 13ceca5c7b7bb726309a1a506a7a8fb5cd52731935425e6252aba60e54df4791
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/1061e322901ed9f55bad7b1e882b4a7d893e5bd52f7857f1ae52ee8a1d2bacb5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 18 SHA256 d79f08e760653f07fc73bd4a356ae3134936c786cb35bbae76b509d13a3f2505
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b4ea3ff4a9748e4cfed2d05d9f3ca1c30839dd409dcf18e652da7ad3f1aa002c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 41 SHA256 57a8aee7632bd45499e6ccdec36961c7438ac664dead1fb67dee6ac456388e15
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/73e31178f4bc5834a17d3242676c7663de5b69ab73f7297b40189292e5811f60.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 51 SHA256 54009d3372d8bc1c900f89b1393fc3efb6e30858dab5ffeabf21671e92bc3d40
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f7c87961424d9f877df3278058ed48f673438970ac7ef2fcffe9d3fdef785c87.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 74 SHA256 f2c1d819df015ce885ca3389cd55d400c69e71e55321bee933ac27e66f6ba1f3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b82eff4da01bbeefde7606c74f8c44bf86c54453dd672df70d233118c1a839d5.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 85 SHA256 6731ea61de61a08ce8a74c333b411f31cf7cc16f00f0c1833edb7622f40b839a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f7210a0f4bd91b8395fffaaa565982448858c4b49aff8c6fce3068a678319033.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 108 SHA256 66b07a842f1deb4436c0ea40789e5899282a9bc354a6a5b0382ffabbdd09ef92
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/d6f0ecc7eff0bd054633e2ce9b03b0d90026a96e9fb531ed08237f5ff8581699.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 17 SHA256 25fe4e27eb7fe429a7eaa82c1750cbd7150dab79b0cb7063b73f9250d7130981
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/32c1c96b6c9893ab27cbfd1570cba16d9656ff2055939a28265504169242f514.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && defined(VERTEXLIGHT_ON)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK) && !defined(VERTEXLIGHT_ON))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 40 SHA256 fcc89ffc66d5f1237bcfd9fda052ffe5537fa67372a2b892a44068afccf1ee81
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/8f8b3741501a580931135bb4cebb0f44b12cf2afe43b0ee02b6abab37460fb4e.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/8f8b3741501a580931135bb4cebb0f44b12cf2afe43b0ee02b6abab37460fb4e.hlsl"

#endif
#if (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 199 SHA256 9fa27c5b77614bf91f107ddc0c0ce51ed5d1f2b0925557d58ece8bed3c25fddf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/fd555327c691a79706b97c0214fb2a6df24af4fcb63cc776d04235af455e5514.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 223 SHA256 0b8abd980dab617ec477b0733b295f44146b5ef11402258ed36fe86664765077
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/50a3de9085cea9210c338d7f3c5ba653eb3ee3dc70f320955d2e61ea3a7dfb24.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 175 SHA256 49037ee4afe99035ccf002c588f6ef82db5ad24e6ba40afb3dfbd9d1d2faf0b0
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/2648f13b86cd9550204131d0362194340f19ba148fbfa5e5f77ed1d478060cf0.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 186 SHA256 74d2d5cce10648d82498800b130d38bdd947888ca7a03569d4359a5b20ce576e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a7be645a0949eb9b830515f32dec60c2eaba8fe73ca96d4ca902c256bbef00b6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 191 SHA256 4359736f6367dac6b26bf14897fe8f0d233fb27ebab034be915ab56499b40367
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/8eb153f72f7ee5d9724a38f2919cdc85b11965e3c6289e8585339f98a07db825.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 195 SHA256 e855d96283824eae0c5b1cc40e591bd9a08e54e0227bfb9df5f5d396249d1f38
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/8990848b32798dd402f17d8da0c5fba41e846b9cf1d89f9760e00cfb22d05561.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 197 SHA256 c45f035f2ba56d5bc4d6528c24d6432482c42e76c8b722538188c0739984b7a4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/37ce97969f073603dbb7f825ba7c89785c030989e55b04c078f04ce30a8444c7.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 198 SHA256 0e9d8598b999f4131e830e02f37b3e243e8e3acc79c8b5a3a4a48cc7e2f22c66
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/d93d4c9febf86c917729f1e2d0462806a33e76854152814b480a6a850940b17c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 215 SHA256 8b71f1dabc9e1c161c3eeabaa54d7c14942b3083d227374fa43229292bdeba7c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/ce20d8e28ab6eed5a1d0c03486185ccb50ca4f37f7a6869e09fc7e6cf4667346.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 219 SHA256 5076c0ea1e3d0f3aac21e0ad9c29301957eb95c0d3350ce3948b328d86a29d34
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/fb1b66878a147eefc9614c91fcef5f0309001dceb781574d137e7cea45c3a9dd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 221 SHA256 7af155d983a2065ab80bce0e21b51616c7c8da61abaabe51bdb5134c2a9149fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/02a8989554970e6967e95b2b52f98b250a01161278b7781ef77ab7d9004a21f8.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 222 SHA256 ba67a281ae2f15a5056e8a557a05cdae6eb3c1f983984ddd2e295843d064032b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/ab860a7127dac8a8251f99472a5574937dfb2c0e5ae3bb062036a173622f1c87.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 162 SHA256 5f2c9960f56f0be713d6fa6f989b200673ad954f487bd3aade25c2d6c87064d6
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/3d17bce11983f082f26dadeaa3520517fa137f66554d6724f1a39a5dc680fcd2.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 167 SHA256 84ed6ce56f782060611735fcc271707b7ccecbf9237121cf0f2067790b148f14
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/1448c0fc39a9229ad20c91c78e2fb6b6b8d06b9e60b24e5dc4d6f6135ba8c5cf.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 171 SHA256 523d54e5a0a5c5bea10e0f5a409e7fd05450c02f5917d49a243687167362173c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/afab0182539309934a8dac01f5a84ad72b1ede2fb1874dd1fed786dde1e7e524.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 173 SHA256 11745ac278ce9d7fa0e192a121cbd63521d109f2c8ebe5ca9d7e7143a5e273fa
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/5d0aeb23ae67c6547cce1dd83d8e00d7cd57a5a0783a26bcdd015624519384a3.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 174 SHA256 14b2ca07eb681eb5fbedc44a996931383f7c5db424556951aec2dc80415df019
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/276219c70f46960e75baa1024a06f68efbeebbb9c909b162afebf61db02a28a6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 182 SHA256 fc213188810a64d939529ef189322c0c5b03e068aad7bcb53a6f2c47f4fca47b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b2ce9172bc84db418ea98f5f6e08303c3e2b4bb6f37de4813b20ac75973cb35c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 185 SHA256 88698ad81937805efeac0f7dc27cea463164ee63f6ba2dcb02449752234cd187
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/3e5ef44ef59174ae1fac8b625fa87be135251b74b3dcd705457f26504c3b1cb9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 189 SHA256 f985b7134c13eff7d7b8eb2b09cbfc33033317763b3cb10a4dbe546f9b829d64
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/99286ae8ebf75cf32334f182c4c81be831f3ddee8e5af1814a6df0684b22089c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 190 SHA256 7e6f9f0391e8c95aa499ca92daca5c628ec32b2a3050cf66b9586c0824529c3e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/78c9c8f8091b14a7d456a7a6524e668cc2227f8e24b58ec76753f2632769f81e.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 193 SHA256 1208ccf1ac1085175bbae04168984ca45fc11f8cd510387ef479ce939593794a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f79c0c13846d800b217a39fdf889c49032fb1669e1d7b0e0d2be0760312c23e3.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 194 SHA256 de31a2d1f9d1375950adfc29f139d27e62f4f6d0e1f03b577458aa1e25f54268
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/54af8067b0bdb0750ef21b513e03f80551f2293f643d14d1b54bad50a0191ff9.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 196 SHA256 c5a12fe7a3290b0679a7f93c90854f8f11b2510f60542af904b79e1c7c04f566
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/2ade37dd0ca74915f8353e9709db3a7072067b372c0f1b2204b7584f643da872.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 213 SHA256 979145e11ea56a8d282eb21452f86b9d2d43cbe585d3415f8783c77087ae1c1b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/96194648e580f96c99c6d468f0936b82a2db298af5e4ffd45afd378d9cd23885.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 214 SHA256 bac431854f5f413e243a917964cf06c1360c3e31dc56856543619b4c67e7115c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/61a5fe1576e7ca0660091c2fa3508334e6358430ae1e086070cce669a8e05312.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 217 SHA256 a97f6eee1d1de00d76dc5353fbd36cf8137daf310b30dd5696ccd59cdd669112
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f24b2da7cb50238e9feec6df538da401211c634a481464d90233e3126f028605.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 218 SHA256 150d306f5118e4b163e41a7dbca382ad7a10876b86d8556fd2a058a5f5c0f8ff
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/9f7fa718e5ca463c05245d5d451a8cfd4fd9f508aade6ec9560ab878e56bc508.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 220 SHA256 a1a4e369483a133673adb05a69e737e48c76d49c9998b8e5aef8fecd49530278
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/14f2d79fa39c3e988250771cc3ffaa7e663c01d17dc869f8f207a5e651632052.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 158 SHA256 5bc77220326278c218c159d798634a8657be73d72e208df8ae7d98b2905d1bb3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/dcf818c9086bacad95bdad56161421a507694a77681545bc4b652c23c14aa466.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 161 SHA256 bc0555b2c824cb1b69c4235c42ee73fade009c8b12d5174da6750df3e98dd4e2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b0cc0885aee27de6b0aaa9eda3918e3aba9048708240de95bf7f45d3d1aa9210.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 165 SHA256 8f8a262969305c5f1113c958f3c4bb5c7fe02b7045c230ee7f19eacf641026b1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e71bfe20f0331a4ebf6a7b155cec104d4e849792d473e1ed01374d61eb54bd34.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 166 SHA256 975b4d1beed1f8be56b4b82eef53f524fcc5a7c9f2056a45649e37ed3ff49370
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e5afac71fd73dde6e3118d6ae30ed6c554ad23080f360d33525b74afdda668d1.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 169 SHA256 93843eff6bbb42f17fb11cc8fbb65de502c68055336f09dada07d94855d7943c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/68d15a80071bd75bafcad462551f993eed17ecb20c5bd3afd898967b83e058f0.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 170 SHA256 0abb31ffe654d8b6ea33318d8946fa4911307683873cef77168d40dcae42b648
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/31e9718cc99a0c23df74289539933a4b1bda28a09646d011b76d399446692f35.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 172 SHA256 43ef4e376c2069d2747c8aab87612899fbb2c894dc4c807acaf893ee40160f40
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/d3822803e2e552e3f06dbfbbd6d3b07d5d211f5abe4d3200cc16d496992bb9d6.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 178 SHA256 9e8f95187a6da71066d9583e24b0f301a49be1f4f3e32893162d3262e0028b82
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/ab701c8fb02543e31572492477db22b64248a993a30fa804f2b2217486a5b44a.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 180 SHA256 1bf968a0c885be00ee5a0ef58b975083215d9b0bffddddffdf5028086c04a1dd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/4909e1984fb51e1e207ab1870e7a91a45eef5f095446363c584b144720b66db4.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 181 SHA256 040e1afca2e64476922cc519acced0504d4c38921364c412a7a423132895aed9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/12a4a8a446c6e7f6c5220cb6755ab0dad87bd6a3e031bf951419555b4118a143.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 188 SHA256 1f76a6bbfc5b17e00414916ec40d0b1bbd32f635fec6b8bf38b4a717f64d48e4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e6c73a7c315adf23cfe493fadd69227ca81566992f3eb68fd5ad42fe4ff32c74.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 192 SHA256 d711710fd1453621603090f17d5f3d71669a3ed4b493cc6bdc05c31506808d4a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/7b1273737ea7c014770a6a75d83ceef93f99bcfaaddfa4778c60bb55ce80af18.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 212 SHA256 f5af04da4322af05bad61b03fd933582902cd0f93175d5163e9ef80a3d602b10
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/0608403072f3301d77bab8b28ed631b01843ae0ca1ae80a244b584d485bf7fdd.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 216 SHA256 e9d36ebb52a5c9d2ca3e3f72722f7f34a76812d7462549b0024845a735573eeb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b7b67bd637031d5301d9db16b2bf5ff26de05042bda823b108d151e4245b1c43.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 154 SHA256 e37b7af092a5806d2a8d5742994c7eeb2f94981776067cdd0232a3104423cbce
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f83450da6164750a3da0b88338ee20cb03f4d39e75fbccb55ee475428aae3a83.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 156 SHA256 dc324f521bda003da2ae9f9ded9379940ca47d69cdddec3eb54063fb967a3ba1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/4b3f6c31a2abbcbc6ba1023a845780d6439a3eba701d58ce656977d6118e31e6.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 157 SHA256 8e47418e8d74bc02d87dd4fe281fdf0740e496cd06054fba247feaf2d8e71723
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/7dcd04c399a42090cb0ec5a2ef4dccf6a60dd7f8bb3f11ded2da7226a9326285.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 164 SHA256 46ccc9fb74957cbccb65a341dcd347ae85a0eacc2eef0e1f37965cf8d8f2803e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a8e1797b4905c949ca96d4cf18306cecbc84ec9307dbad2c692a024f4cab2f63.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 168 SHA256 3e79fc39fde87ee5987f8295c05e7b5d64f096383cf79429c9fc44c5e3a02400
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/73fbf31b0c862db55a0599d1b70ef1cbc531b511e9e3389a8c74c517eca0340f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 177 SHA256 c3c7fc0c11a3c6e07ee86594a6e30fba8fd91552f9a96ab92406af4b36501bcd
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f0c36352456a76f2287a50b47c9578779146125fcf7ac0994435ceef127f0adf.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 179 SHA256 ceb3b62e862ada1a320a7e02a9cd61e3bf13ad5da65d08b40f4442fa310a3181
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/da88a7b42d214ff7848db06898ed68b9aca86b13227c3c34012d24d0ef2ac41c.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 187 SHA256 209105f684301578ee9bb2580c4d249d5e88d7611770631abd8d1eb7fcc2cf5e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b75c5e2ec8e71dd4a64a14e2e5fcef3b05a433280821339fff0dcf8649b4e405.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 211 SHA256 add7f21820a124d7b320411548e3c25b6705d29d7bc366923b673fed59263d57
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/805359f705c33a732401e5a389e6ee70467e9322b131c9192bf56c2ea1aeb4c7.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 153 SHA256 c0d4b22602e2249f73d6e62205c7defcb086ff33e25a45dfdde6235ee821039d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f0338b75214cedb1810c90a479c570853a59abcfdb9e039b2357cf9a76d12329.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 155 SHA256 133597f4798444454f3199aa5e983ab28da376bd1ebd622f1c4cb762710d68a7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b79396fab81684c4bde9fd10d5f7e84dc42753d08c0f87ac71f33da07300010b.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 163 SHA256 2d977e5c58d0695bed09aff47f72d508482be4f9e92289c93ec862559412ac06
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a8d74d8c9505fd1ad1bf930444fe3ce8451c3027e369825d5f927d63f95f546f.hlsl"

#elif (defined(DIRECTIONAL) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK)) || (defined(DIRECTIONAL) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 176 SHA256 a3116f9ef538e73ae9a861931271ecefee68515b1cc5243dbecc58af86857442
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/35fb3e22c20dc77f06d04f9f1b80e9a587a8d02304967fa1a11b71ba757055af.hlsl"

#elif (defined(DIRECTIONAL) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(LIGHTMAP_ON) && !defined(LIGHTMAP_SHADOW_MIXING) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SCREEN) && !defined(SHADOWS_SHADOWMASK))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 152 SHA256 74d5246cd1ab31bffc39f754f6ecd6fea72655b1be4504e9d0a2353006163015
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/374399e967f09f18a9a29acc141b878b42aed05976897ac9847f22cefb816799.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/374399e967f09f18a9a29acc141b878b42aed05976897ac9847f22cefb816799.hlsl"

#endif
ENDHLSL
}
Pass {
Name "FORWARD"
Tags { "LightMode"="ForwardAdd" "RenderType"="Opaque" }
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
#pragma multi_compile __ POINT
#pragma multi_compile __ POINT_COOKIE
#pragma multi_compile __ SPOT


#if (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 233 SHA256 0695b476f67383c6849d948bac2413f644407de6185440a9c01a3ecb758c2283
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/2d962f1d55630e94935e3519775449e2a789bd5ab875767b86e9cf2a38f53442.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 234 SHA256 d7c0fd56306bd63b2178c2031bdfbb3c21d9945019d456cf888d3cd662a6112e
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/6dba550ae35c46fa8bde4b9cb60c10bc0b8db7107362cba6a3beb96bb667b1b2.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 235 SHA256 4f626a238eab821efa757efa5b01bab3e9bbd7dd0e96f2571add3fdd1d842a6a
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/40f1da443bf3f4f55704714345d7f07719ba0e213579b2d6a14f7f9a99ec25f3.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 237 SHA256 aa4d5298437b4814a0261ca91362df018e928cc257bcb6b8280a39414f3abd91
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a6f54566af96c94b3c3d2dedd56ab1d35d904eb85854a1781d0cc365809ea345.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 238 SHA256 c2c8ab426179d0bf8e4efeae02ecd16b02fb9e29b7223f2e655bde276566de37
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/49ade3b663f5bc2557cac049cd5039007d761af2041230e7b5f102e649cb745d.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 239 SHA256 7fc9ad82df93fa56a1dd8e3bf1cc22519f5e1869cc7453b51b25a02dba7847be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/bc4cda16c61443309c7c1362b51dbdf84b29fd49de60caea992fc6f8ce49ab86.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 240 SHA256 9f6434eb9c3ad5f1ac18e3666854eb88aca37ba7e313d76f159896ee958a9c03
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/c193de89893101c8d8717b8e78c65e784709544ad88657553dfb30fd6d71113b.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 242 SHA256 04cce7940535fed96eefcba60d94b7088ae473ed017ab264e7902a4f08563fcf
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/deedb826d385498e5976f9cfb32c4967ba92e85e6410d82ddec514ca87167ecd.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 228 SHA256 a1e812ef9974e8e461b85219d469720ca5605e854fe5f0d857425606bfcbbeb7
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e725b84566986c95d9e6aad8236a8ae37fcd8b5c2ea97e5825c28f6c97b97222.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 229 SHA256 53c9905659c2bd7fd836368e17884d82935ccab88b56863a6109b042965af870
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b8218d8bf2f49178fbd1db6e09965c7382a1752709491a7c03eae2837dd72193.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 230 SHA256 1eb4f4e9b636deb7ce0dfb1e18272455011f54db5d17563ab0f57b77d73a09d2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/397bb5122ad528184b2e1e717c4836811ef4e8eaf053eec7dee077a66ec335b0.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 232 SHA256 8c46c90b33ded5af47cd870f5916eebde9a1ab5ca4d3f4dc8bfd48907ad84fc4
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/63239810036a6c3809533b4e6133812855cdd2b8027eae2769b18b84f1739585.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e725b84566986c95d9e6aad8236a8ae37fcd8b5c2ea97e5825c28f6c97b97222.hlsl"

#endif
#if (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 252 SHA256 211a383916e407a2d97616f50ecc10d1c7c7f2a90747d00929d395aed01472dc
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b474640a74fd1146a4316fc5d72c68e72ae716dc6fb6e16db3f18f87515e59fc.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)) || (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 253 SHA256 d0b355b78ba0abc62b5e771a7f8e6d7d2dbb2c07aee53804dc1bf169a6bea23c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/b547c4e6f19a52e26b2b159d754a6864fd0ab0345bf2e7141a914dd8e16bd6e9.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 254 SHA256 60ab7147e1218064824e4fee20a233824e36de42cca00dcb81927cf7c2fbaa00
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e776c2341f8b31610c6ec73a7a16258d2449d3b4e049cc1574ee3a9350fd576e.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT)) || (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 255 SHA256 787352b1512205c36b759c54da57a270be946daf31d379993c9f1213e7f01f8d
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/0c9af81f160c94a162fb0f340b576d0e562ab50bd2d4a1850ac21c0d750f28fd.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT)) || (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 2 original keyword mappings.
// Original program 256 SHA256 e6d711b7d0cefaf6ca9574c6c3657652ed058da46cd47eb552ed1db0d9548581
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/c5a52fc8ad2bf9c42753588252750e4d06ce61af9fb98064d7a53509375798f6.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 247 SHA256 77d2248ae2e004cab5cbe3ffb6a5e29e67fa604f1a9d23ed98c36758b6b4138b
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/1ea13905639085668d0d17797198b34d87a1a29457173cd5cf699de35a7e583c.hlsl"

#elif (defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 248 SHA256 64eb7d6a1b03b4ca747f2a61485cb173df6a1b0d61a66d5e468859ff70c607b3
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f8b65470286ee30610d97e898ca2f51b9f4c33eef888c22642b747964038b895.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 249 SHA256 3d5db502484d67ee4cc5225b0d96a7006f7062608868bbec24a13fd95103ab99
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/85e32a941011282b66125118f8a08345cbce041547070038561ce8f9a946d3a8.hlsl"

#elif (!defined(DIRECTIONAL) && !defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 250 SHA256 e39567d857b7fb4d9575d90d1f2f36d3b20eb22c04f0454c6f60ffffd714018c
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/157b6d00815d96bcac286c3ee94f34a4dd6ac670584d57656d6e537d5abbd804.hlsl"

#elif (!defined(DIRECTIONAL) && defined(DIRECTIONAL_COOKIE) && !defined(FOG_EXP) && !defined(FOG_EXP2) && !defined(POINT) && !defined(POINT_COOKIE) && !defined(SPOT))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 251 SHA256 f42a7e76fde33ef574a280498532f5533c05088ccba4336982413cefaea9dd85
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/da5a969a12f0ab4eaf976a1113384559a921b33f4c90d65f8eff6d50e1f38708.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/1ea13905639085668d0d17797198b34d87a1a29457173cd5cf699de35a7e583c.hlsl"

#endif
ENDHLSL
}
Pass {
Name "DEFERRED"
Tags { "LightMode"="Deferred" "RenderType"="Opaque" }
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
// Original program 279 SHA256 1f91899fbdcac1cea910637a64d81f5df12b3df9c4856024593ab861898040b2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/0de704a27c582ecc04c38dce334ff404191443f389fc3aa3a9cc4d823ba20ee9.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 4 original keyword mappings.
// Original program 275 SHA256 f1bcc4888ebf98548ed42161fbd48c8f32a7bb14a6a7f7c24a4c8ce78210425f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/bf23ba63d8242a8d60898af63f510b768165ac7bccd18e0072a1d3d5d96591f3.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON)) || (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 3 original keyword mappings.
// Original program 274 SHA256 3b14f289bcb367e193c25963190611f685e95a35dd11a3cb95e0f8e0ee9aa525
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a6952f7bd8dd993665e006538d416b1124db24c1eb186c9cb77b2e7df8c55d27.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a6952f7bd8dd993665e006538d416b1124db24c1eb186c9cb77b2e7df8c55d27.hlsl"

#endif
#if (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 300 SHA256 c6c821656c68435722b3a9d893c5a16fc7c455c09f12b644462997c6f9bf4c29
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/29639d0b516c546e5a2e7f3e8e7295369b29b65ab410c13ab266e16e1363a5fc.hlsl"

#elif (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 292 SHA256 ee0e280bd3013641c4a5b844312d80bc67161a9eb05c07ab503e156ecfee2187
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/4b21185f13798f521a0d90e09562d93ef6385dbd0d151ee230f739a26d63bd8e.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 296 SHA256 50665673879ce2329a453588e000b4ad58cd7f2ece55f5749c5c5ac15fbbff65
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/bc8a0d7ce864afe580e0ee5070cd91fbf8c0c87693387cd27e511b09c6c7298c.hlsl"

#elif (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 298 SHA256 62c35abad7f1b3d41928122f885e789fe716f3a24214099d808c5ec0cc940407
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a3e61a0e0a9cfd30cdc9ad7ad6acaf32bda45ea9ebbb01e2b21c86e373a09267.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 299 SHA256 25e5a9a4c7f3b37bd1b141b4691778fb18056239787a1ea758552a88eb493993
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/d9e0fbf1608a7ca494d5d6de6e6d56f5f556a19979dc4241b13f9a57fa244845.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 288 SHA256 37aeb0735908e799ac67d38e5f93dcec547adec05f5c72de3f4945ead6b57d34
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/47c9284ffa34a117edb685e085ef54df0095f0c2ff7df3de83a76efa88bcb9f0.hlsl"

#elif (defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 290 SHA256 c2ebb8da45087c4d2bdd48a4d281cad8b413a4d71a577dd9eea4de23354a78d9
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e010ba5ab7fcfbd2a45faf097a7ca98596a2da2a59825f4f71c94e584f8f9d36.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 291 SHA256 5acd2a9522d9acc298686d4bbdd50780e967321996bc8537d1b840db70c1d2de
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/243f91c54d1d999c23e8ad68277e9e54f31817dae03ac9df869aa130c651d411.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 294 SHA256 f99f38c52178c7343016211155de4ccd44bfb14a836d4a15e343497a40d24c9f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/490855eeeab4054f2f5103e2cb550547470b6fb901c9a5b21fc48534a8e340c8.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 295 SHA256 ea58d56107d2f17b2a8321277cfd1e7ffe6ec9d58d6f5f08113bbe26e5f02ed2
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/f9991654c1f5230a40bdca5aad7e9c6057f1f8d68de4cd1f4211ccafd53a60cb.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 297 SHA256 e597dd4eb3d7e8f065956ab9ffe6bc7fa488351bebec3fc4835857abd3adb7fb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/89662b8bd9c011d38052dc20c5d329e263f470f5e04e9ffedb6386f056a901b0.hlsl"

#elif (!defined(LIGHTMAP_ON) && defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 287 SHA256 366630a5427701676563271331ac2d373970ee10894dce524dd3949567ac5dcb
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/a1a9cd7022a4599726d4e74a84e2a6014edc5d393b5ed70ff5a55f8b1443eea9.hlsl"

#elif (defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 289 SHA256 1ddf7cc56975115bf82ac0a0f505c6e4544f151b03947cba4babdf88e648f8be
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/45bd857ad2424afef2ef51bc854fe36943e3894b0df3b416a2d5038e35369a27.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 293 SHA256 81695e3c99e88065b163749d95701043b8919b2ac2cdc9b8094e7516c8b34642
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/59994c0c28fc7ce82f2dcbb7991e4b02f46b9a1c02c39adad596e5751ce6d4be.hlsl"

#elif (!defined(LIGHTMAP_ON) && !defined(LIGHTPROBE_SH) && !defined(SHADOWS_SHADOWMASK) && !defined(UNITY_HDR_ON))
// Identical recovered source shared by 1 original keyword mappings.
// Original program 286 SHA256 effe7a81e4e0c7d112b6a5e9e23f8422e46f2a5e514bd6f0bb741443e32dadf1
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e94357b6e129af601cbae16842da8934a19050af9247d0785d2ae90075f66ebd.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Self-Illumin_WallLamp/e94357b6e129af601cbae16842da8934a19050af9247d0785d2ae90075f66ebd.hlsl"

#endif
ENDHLSL
}
}
Fallback Off
}
