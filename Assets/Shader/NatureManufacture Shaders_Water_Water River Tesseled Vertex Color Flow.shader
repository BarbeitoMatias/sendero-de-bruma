Shader "NatureManufacture Shaders/Water/Water River Tesseled Vertex Color Flow" {
    Properties {
		_GlobalTiling ("Global Tiling", Range(0.001, 100)) = 1
		_UVVDirection1UDirection0 ("UV - V Direction (1) U Direction (0)", Float) = 0
		_BackfaceAlpha ("Backface Alpha", Range(0, 1)) = 0.85
		_SlowWaterSpeed ("Slow Water Speed", Vector) = (0.3,0.3,0,0)
		_SlowWaterMixSpeed ("Slow Water Mix Speed", Vector) = (0.002,0.002,0,0)
		_SmallCascadeMainSpeed ("Small Cascade Main Speed", Vector) = (0.6,0.6,0,0)
		_SmallCascadeMixSpeed ("Small Cascade Mix Speed", Vector) = (0.04,0.08,0,0)
		_BigCascadeMainSpeed ("Big Cascade Main Speed", Vector) = (1.4,1.4,0,0)
		_BigCascadeMixSpeed ("Big Cascade Mix Speed", Vector) = (0.02,0.28,0,0)
		_CleanFalloffMultiply ("Clean Falloff Multiply", Range(0.1, 4)) = 0.64
		_CleanFalloffPower ("Clean Falloff Power", Range(0.4, 10)) = 1.68
		_ShalowColor ("Shalow Color", Vector) = (1,1,1,0)
		_ShalowFalloffMultiply ("Shalow Falloff Multiply", Range(0.1, 4)) = 0.47
		_ShalowFalloffPower ("Shalow Falloff Power", Range(0, 10)) = 3.49
		_DeepColor ("Deep Color", Vector) = (0,0,0,0)
		_WaveTranslucencyPower ("Wave Translucency Power", Range(0, 10)) = 3.44
		_WaveTranslucencyHardness ("Wave Translucency Hardness", Range(0, 10)) = 7.78
		_WaveTranslucencyMultiply ("Wave Translucency Multiply", Range(0, 10)) = 1
		_WaveTranslucencyFallOffDistance ("Wave Translucency FallOff Distance", Range(0, 100)) = 30
		_WaterSpecularClose ("Water Specular Close", Range(0, 1)) = 0
		_WaterSpecularFar ("Water Specular Far", Range(0, 1)) = 0
		_WaterSpecularThreshold ("Water Specular Threshold", Range(0, 10)) = 1
		_WaterSmoothness ("Water Smoothness", Float) = 0
		_Distortion ("Distortion", Float) = 0.5
		_FarNormalPower ("Far Normal Power", Range(0, 1)) = 0.5
		_FarNormalBlendStartDistance ("Far Normal Blend Start Distance", Float) = 200
		_FarNormalBlendThreshold ("Far Normal Blend Threshold", Range(0, 10)) = 10
		_MicroWaveTiling ("Micro Wave Tiling", Vector) = (20,20,0,0)
		[NoScaleOffset] _MicroWaveNormal ("Micro Wave Normal", 2D) = "bump" {}
		_MicroWaveNormalScale ("Micro Wave Normal Scale", Range(0, 2)) = 0.25
		_MacroWaveNormalScale ("Macro Wave Normal Scale", Range(0, 2)) = 0.33
		_SlowWaterTiling ("Slow Water Tiling", Vector) = (3,3,0,0)
		[NoScaleOffset] _SlowWaterNormal ("Slow Water Normal", 2D) = "bump" {}
		_SlowNormalScale ("Slow Normal Scale", Float) = 0.3
		[NoScaleOffset] _SlowWaterTesselation ("Slow Water Tesselation", 2D) = "black" {}
		_SlowWaterTessScale ("Slow Water Tess Scale", Float) = 0.1
		_SmallCascadeTiling ("Small Cascade Tiling", Vector) = (1,1,0,0)
		[NoScaleOffset] _SmallCascadeNormal ("Small Cascade Normal", 2D) = "bump" {}
		_SmallCascadeNormalScale ("Small Cascade Normal Scale", Float) = 0.3
		_SmallCascadeAngle ("Small Cascade Angle", Range(0.001, 90)) = 90
		_SmallCascadeAngleFalloff ("Small Cascade Angle Falloff", Range(0, 80)) = 5
		[NoScaleOffset] _SmallCascadeWaterTess ("Small Cascade Water Tess", 2D) = "white" {}
		_SmallCascadeWaterTessScale ("Small Cascade Water Tess Scale", Float) = 0.8
		[NoScaleOffset] _SmallCascade ("Small Cascade", 2D) = "white" {}
		_SmallCascadeColor ("Small Cascade Color", Vector) = (1,1,1,0)
		_SmallCascadeFoamFalloff ("Small Cascade Foam Falloff", Range(0, 10)) = 0
		_SmallCascadeSmoothness ("Small Cascade Smoothness", Float) = 0
		_SmallCascadeSpecular ("Small Cascade Specular", Range(0, 1)) = 0
		_BigCascadeTiling ("Big Cascade Tiling", Vector) = (1,1,0,0)
		[NoScaleOffset] _BigCascadeNormal ("Big Cascade Normal", 2D) = "bump" {}
		_BigCascadeNormalScale ("Big Cascade Normal Scale", Float) = 0.3
		_BigCascadeAngle ("Big Cascade Angle", Range(0.001, 90)) = 90
		_BigCascadeAngleFalloff ("Big Cascade Angle Falloff", Range(0, 80)) = 15
		[NoScaleOffset] _BigCascadeWaterTess ("Big Cascade Water Tess", 2D) = "black" {}
		_BigCascadeWaterTessScale ("Big Cascade Water Tess Scale", Float) = 0.5
		[NoScaleOffset] _BigCascade ("Big Cascade", 2D) = "white" {}
		_BigCascadeColor ("Big Cascade Color", Vector) = (1,1,1,0)
		_BigCascadeFoamFalloff ("Big Cascade Foam Falloff", Range(0, 10)) = 0
		_BigCascadeTransparency ("Big Cascade Transparency", Range(0, 1)) = 0
		_BigCascadeSmoothness ("Big Cascade Smoothness", Float) = 0
		_BigCascadeSpecular ("Big Cascade Specular", Range(0, 1)) = 0
		[NoScaleOffset] _Noise ("Noise", 2D) = "white" {}
		_NoiseTiling ("Noise Tiling", Vector) = (4,4,0,0)
		_NoiseSpeed ("Noise Speed", Vector) = (1,1,0,0)
		_SmallCascadeNoisePower ("Small Cascade Noise Power", Range(0, 10)) = 2.71
		_SmallCascadeNoiseMultiply ("Small Cascade Noise Multiply", Range(0, 40)) = 20
		_BigCascadeNoisePower ("Big Cascade Noise Power", Range(0, 10)) = 2.71
		_BigCascadeNoiseMultiply ("Big Cascade Noise Multiply", Range(0, 40)) = 20
		[NoScaleOffset] _Foam ("Foam", 2D) = "white" {}
		_FoamSpeed ("Foam Speed", Vector) = (0.3,0.3,0,0)
		_FoamTiling ("Foam Tiling", Vector) = (1,1,0,0)
		_FoamColor ("Foam Color", Vector) = (1,1,1,0)
		_FoamDepth ("Foam Depth", Range(0, 10)) = 0
		_FoamFalloff ("Foam Falloff", Range(-100, 0)) = -100
		_FoamWaveHardness ("Foam Wave Hardness", Range(0, 10)) = 0.9
		_FoamWavePower ("Foam Wave Power", Range(0, 10)) = 2
		_FoamWaveMultiply ("Foam Wave Multiply", Range(0, 10)) = 7
		_FoamSpecular ("Foam Specular", Range(0, 1)) = 0
		_FoamSmoothness ("Foam Smoothness", Float) = 0
		_AOPower ("AO Power", Range(0, 1)) = 1
		_EdgeLength ("Edge length", Range(2, 50)) = 25
		_TessMaxDisp ("Max Displacement", Float) = 11
		_TessPhongStrength ("Phong Tess Strength", Range(0, 1)) = 0.5
		[HideInInspector] _texcoord4 ("", 2D) = "white" {}
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
	
    // RECREATED FOR LOCAL STUDY: approximate lit surface, not original shader source.
    SubShader {
      Tags { "RenderType"="Transparent" "Queue"="Transparent" }
      LOD 300
      Cull Off
      CGPROGRAM
      #pragma target 3.0
      #pragma surface surf Standard fullforwardshadows addshadow vertex:vert  alpha:fade
      #include "UnityStandardUtils.cginc"
      struct Input { float2 meshUV; float4 vertexColor:COLOR; };
      void vert(inout appdata_full v,out Input o){ UNITY_INITIALIZE_OUTPUT(Input,o);o.meshUV=v.texcoord.xy;o.vertexColor=v.color; }
      sampler2D _SlowWaterTesselation;
      float4 _SlowWaterTesselation_ST;
      sampler2D _MicroWaveNormal;
      void surf(Input IN,inout SurfaceOutputStandard o){
        float2 uv=IN.meshUV;
        fixed4 c=tex2D(_SlowWaterTesselation,uv*_SlowWaterTesselation_ST.xy+_SlowWaterTesselation_ST.zw);
        
        
        o.Albedo=c.rgb; o.Alpha=c.a*0.35;
        o.Metallic=0; o.Smoothness=0.25;
        o.Normal=UnpackNormal(tex2D(_MicroWaveNormal,uv));
        
      }
      ENDCG
    }
    Fallback "Diffuse"
}
