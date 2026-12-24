Shader "CalmWater/Calm Water [Single Sided]" {
	Properties {
		_Color ("Shallow Color", Vector) = (1,1,1,1)
		_DepthColor ("Depth Color", Vector) = (0,0.5,0.5,1)
		_DepthStart ("Depth Start", Float) = 0
		_DepthEnd ("Depth End", Float) = 10
		[Toggle(_DEPTHFOG_ON)] _EnableFog ("Enable Depth Fog", Float) = 0
		_EdgeFade ("Edge Fade", Float) = 1
		[Toggle(_SCATTER_ON)] _Scatter ("Enable Scatter", Float) = 0
		_ScatterColor ("Scatter Color", Vector) = (0,1,1,1)
		_ScatterParams ("Scatter Parameters", Vector) = (1,1,1,1)
		_SpecColor ("SpecularColor", Vector) = (1,1,1,1)
		_Smoothness ("Smoothness", Range(0.1, 2)) = 1
		_specFresnel ("Fresnel", Range(0.1, 4)) = 2
		_specIntensity ("Intensity", Float) = 1
		[KeywordEnum(Single,Dual,FlowMap)] _BumpMode ("Bump Mode", Float) = 0
		_BumpMap ("Micro Detail", 2D) = "bump" {}
		_BumpStrength ("Bump Strength", Range(0, 1)) = 1
		_BumpMapLarge ("Large Detail", 2D) = "bump" {}
		_BumpLargeStrength ("Bump Large Strength", Range(0, 1)) = 1
		_FlowMap ("FlowMap", 2D) = "grey" {}
		_FlowSpeed ("Flow Speed", Float) = 1
		_FlowIntensity ("FlowIntensity", Float) = 1
		[Toggle(_WORLDSPACE_ON)] _WorldSpace ("World UV", Float) = 0
		_Speeds ("Speeds", Vector) = (0.5,0.5,0.5,0.5)
		_SpeedsLarge ("Speeds Large", Vector) = (0.5,0.5,0,0)
		_Distortion ("Distortion", Range(0, 100)) = 50
		[KeywordEnum(High,Low)] _DistortionQuality ("Distortion Quality", Float) = 0
		[KeywordEnum(None,Mixed,RealTime,CubeMap)] _ReflectionType ("ReflectionType", Float) = 0
		_CubeColor ("CubeMap Color [RGB] Intensity [A]", Vector) = (1,1,1,1)
		[NoScaleOffset] _Cube ("CubeMap", Cube) = "black" {}
		[NoScaleOffset] _ReflectionTex ("Internal reflection", 2D) = "white" {}
		_CubeDist ("Cube Distortion", Range(0, 1)) = 0.05
		_Reflection ("Reflection", Range(0, 1)) = 1
		_RimPower ("Fresnel Angle", Range(0, 1)) = 0.5
		_ReflectionNormals ("Normals", Range(0, 1)) = 1
		[Toggle(_FOAM_ON)] _FOAM ("Enable Foam", Float) = 0
		_FoamColor ("FoamColor", Vector) = (1,1,1,1)
		_FoamTex ("Foam Texture", 2D) = "white" {}
		_FoamSize ("Fade Size", Float) = 0.5
		[Toggle(_WHITECAPS_ON)] _WhiteCaps ("Enable White Caps", Float) = 0
		_CapsIntensity ("Intensity", Range(0, 4)) = 1
		_CapsMask ("Mask", 2D) = "white" {}
		_CapsSpeed ("Speed", Float) = 1
		_CapsSize ("Size", Float) = 1
		[Toggle(_CAUSTICS_ON)] _Caustics ("Enable Caustics", Float) = 0
		_CausticsTex ("Caustics Texture", 2D) = "black" {}
		_CausticsIntensity ("Intensity", Float) = 4
		_CausticsStart ("Start", Float) = 0
		_CausticsEnd ("End", Float) = 10
		_CausticsSpeed ("Speed", Float) = 1
		[KeywordEnum(Off,Wave,Gerstner,Texture)] _DisplacementMode ("Mode", Float) = 0
		_Amplitude ("Amplitude", Float) = 0.05
		_Frequency ("Frequency", Float) = 1
		_Speed ("Wave Speed", Float) = 1
		_Steepness ("Wave Steepness", Float) = 1
		_WSpeed ("Wave Speed", Vector) = (1.2,1.375,1.1,1.5)
		_WDirectionAB ("Wave1 Direction", Vector) = (0.3,0.85,0.85,0.25)
		_WDirectionCD ("Wave2 Direction", Vector) = (0.1,0.9,0.5,0.5)
		_DisplacementTex ("Displacement Texture", 2D) = "black" {}
		_DisplacementSpeed ("Speed Params", Vector) = (1,1,1,1)
		_Smoothing ("Smoothing", Range(0, 1)) = 1
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200

		Pass
		{
			HLSLPROGRAM
			#pragma vertex vert
			#pragma fragment frag

			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			struct Vertex_Stage_Input
			{
				float4 pos : POSITION;
			};

			struct Vertex_Stage_Output
			{
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.pos = mul(unity_MatrixVP, mul(unity_ObjectToWorld, input.pos));
				return output;
			}

			float4 _Color;

			float4 frag(Vertex_Stage_Output input) : SV_TARGET
			{
				return _Color; // RGBA
			}

			ENDHLSL
		}
	}
	//CustomEditor "CalmWaterInspector"
}