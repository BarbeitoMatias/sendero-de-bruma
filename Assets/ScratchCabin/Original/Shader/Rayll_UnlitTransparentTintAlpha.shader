Shader "ScratchCabin/Rayll/UnlitTransparentTintAlpha" {
	Properties {
		_MainTex ("Texture", 2D) = "white" {}
		_Color ("Tint Color", Color) = (1,1,1,1)
		_Transparency ("Transparency", Range(0, 1)) = 1
	}
// RECOVERED ORIGINAL DXBC instructions and parameters. New ShaderLab glue.
SubShader { LOD 100
Tags { "Queue"="Transparent" "RenderType"="Transparent" }
Pass {
Name ""
Tags { "Queue"="Transparent" "RenderType"="Transparent" }
Cull Off
ZWrite Off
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


#if (1)
// Identical recovered source shared by 1 original keyword mappings.
// Original program 1 SHA256 b4d31df5bf287644baa484a93248dfec353f15830cbfb3bf33ffcf13f264d5d8
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Rayll_UnlitTransparentTintAlpha/6c3b90ae7cf258976b0c788eb7c988c59c652382a02492e5df088a70a5a469e3.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Rayll_UnlitTransparentTintAlpha/6c3b90ae7cf258976b0c788eb7c988c59c652382a02492e5df088a70a5a469e3.hlsl"

#endif
#if (1)
// Identical recovered source shared by 1 original keyword mappings.
// Original program 3 SHA256 74a5671177409bd5fa5bf618a5ac8e4d7409fcf647fa26b31750eff20e05d48f
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Rayll_UnlitTransparentTintAlpha/b84372465747dab8b690041e6bc17119f9bcc783914c2c38158769aea0c14f5c.hlsl"

#else
// Stripped original keyword combination: original baseline fallback.
#include "Assets/ScratchCabin/Original/Recovery/ShaderPrograms/Rayll_UnlitTransparentTintAlpha/b84372465747dab8b690041e6bc17119f9bcc783914c2c38158769aea0c14f5c.hlsl"

#endif
ENDHLSL
}
}
Fallback Off
}
