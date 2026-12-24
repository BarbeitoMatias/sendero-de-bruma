Shader "CPH/InteriorWindshieldGlass"
{
    Properties
    {
        _Tint ("Glass Tint", Color) = (0.48, 0.58, 0.64, 1)
        _BaseAlpha ("Base Visibility", Range(0, 0.3)) = 0.11
        _FresnelAlpha ("Edge Reflection", Range(0, 0.5)) = 0.20
        _FresnelPower ("Edge Power", Range(0.5, 8)) = 3
        _DirtTint ("Dirt Tint", Color) = (0.22, 0.18, 0.12, 1)
        _DirtAmount ("Dirt Amount", Range(0, 0.2)) = 0.045
        _DirtAlpha ("Dirt Visibility", Range(0, 0.3)) = 0.10
        _Cull ("Cull Mode", Float) = 2
        _UseRegion ("Use Side Window Region", Float) = 0
        _YMin ("Region Y Min", Float) = 0
        _YMax ("Region Y Max", Float) = 1
        _ZMin ("Region Z Min", Float) = -1
        _ZMax ("Region Z Max", Float) = 1
    }

    SubShader
    {
        Tags
        {
            "RenderType"="Transparent"
            "Queue"="Transparent"
            "RenderPipeline"="UniversalPipeline"
        }

        Pass
        {
            Name "Forward"
            Tags { "LightMode"="UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull [_Cull]

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                float3 normalWS : TEXCOORD1;
                float3 positionOS : TEXCOORD2;
                float2 uv : TEXCOORD3;
            };

            CBUFFER_START(UnityPerMaterial)
                float4 _Tint;
                float4 _DirtTint;
                float _BaseAlpha;
                float _FresnelAlpha;
                float _FresnelPower;
                float _DirtAmount;
                float _DirtAlpha;
                float _UseRegion;
                float _YMin;
                float _YMax;
                float _ZMin;
                float _ZMax;
            CBUFFER_END

            float Hash21(float2 p)
            {
                p = frac(p * float2(123.34, 345.45));
                p += dot(p, p + 34.345);
                return frac(p.x * p.y);
            }

            Varyings vert(Attributes input)
            {
                Varyings output;
                output.positionOS = input.positionOS.xyz;
                output.positionWS = TransformObjectToWorld(input.positionOS.xyz);
                output.positionHCS = TransformWorldToHClip(output.positionWS);
                output.normalWS = TransformObjectToWorldNormal(input.normalOS);
                output.uv = input.uv;
                return output;
            }

            half4 frag(Varyings input) : SV_Target
            {
                if (_UseRegion > 0.5)
                {
                    clip(input.positionOS.y - _YMin);
                    clip(_YMax - input.positionOS.y);
                    clip(input.positionOS.z - _ZMin);
                    clip(_ZMax - input.positionOS.z);
                }

                float3 n = normalize(input.normalWS);
                float3 v = normalize(_WorldSpaceCameraPos - input.positionWS);
                float facing = abs(dot(n, v));
                float fresnel = pow(saturate(1.0 - facing), _FresnelPower);

                float2 grid = input.uv * 95.0;
                float2 cell = floor(grid);
                float2 fp = frac(grid) - 0.5;
                float rnd = Hash21(cell);
                float radius = lerp(0.055, 0.16, Hash21(cell + 13.7));
                float speck = step(1.0 - _DirtAmount, rnd);
                speck *= 1.0 - smoothstep(radius * 0.55, radius, length(fp));

                float alpha = saturate(_BaseAlpha + fresnel * _FresnelAlpha + speck * _DirtAlpha);
                float3 col = lerp(_Tint.rgb, _DirtTint.rgb, speck * 0.72);
                return half4(col, alpha);
            }
            ENDHLSL
        }
    }

    FallBack Off
}
