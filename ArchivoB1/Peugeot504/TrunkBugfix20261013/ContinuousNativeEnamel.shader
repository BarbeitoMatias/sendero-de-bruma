Shader "Peugeot504/ContinuousNativeEnamel"
{
 Properties
 {
  _BaseMap("Approved worn enamel",2D)="white"{}
  _BaseColor("Color",Color)=(.72,.72,.70,1)
  _Smoothness("Smoothness",Range(0,1))=.08
  _MetersPerRepeat("Meters per repeat",Float)=1
  [Enum(UnityEngine.Rendering.CullMode)] _Cull("Visible face",Float)=2
 }
 SubShader
 {
  Tags {"RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" "Queue"="Geometry+10"}
  Pass
  {
   Name "ForwardLit"
   Tags {"LightMode"="UniversalForward"}
   Cull [_Cull]
   ZWrite On
   HLSLPROGRAM
   #pragma vertex vert
   #pragma fragment frag
   #pragma target 3.5
   #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
   #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
   #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
   #pragma multi_compile_fragment _ _SHADOWS_SOFT
   #pragma multi_compile_fog
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
   TEXTURE2D(_BaseMap);SAMPLER(sampler_BaseMap);
   CBUFFER_START(UnityPerMaterial)
   half4 _BaseColor;float _Smoothness;float _MetersPerRepeat;float4 _BaseMap_ST;float _Cull;
   CBUFFER_END
   struct Attributes{float4 positionOS:POSITION;float3 normalOS:NORMAL;float3 enamelPosition:TEXCOORD1;float3 enamelNormal:TEXCOORD2;};
   struct Varyings{float4 positionCS:SV_POSITION;float3 positionWS:TEXCOORD0;half3 normalWS:TEXCOORD1;float3 enamelPosition:TEXCOORD2;half3 enamelNormal:TEXCOORD3;half fog:TEXCOORD4;};
   Varyings vert(Attributes input)
   {
    Varyings output;VertexPositionInputs p=GetVertexPositionInputs(input.positionOS.xyz);
    output.positionCS=p.positionCS;output.positionWS=p.positionWS;output.normalWS=TransformObjectToWorldNormal(input.normalOS);output.enamelPosition=input.enamelPosition;output.enamelNormal=input.enamelNormal;output.fog=ComputeFogFactor(p.positionCS.z);return output;
   }
   half4 frag(Varyings input,FRONT_FACE_TYPE facing:FRONT_FACE_SEMANTIC):SV_Target
   {
    float3 p=input.enamelPosition/max(_MetersPerRepeat,.001);half3 weights=pow(abs(normalize(input.enamelNormal)),4);weights/=max(dot(weights,half3(1,1,1)),.0001);
    half3 color=SAMPLE_TEXTURE2D(_BaseMap,sampler_BaseMap,p.zy).rgb*weights.x+SAMPLE_TEXTURE2D(_BaseMap,sampler_BaseMap,p.xz).rgb*weights.y+SAMPLE_TEXTURE2D(_BaseMap,sampler_BaseMap,p.xy).rgb*weights.z;
    half3 normalWS=normalize(input.normalWS)*IS_FRONT_VFACE(facing,1,-1);
    InputData data=(InputData)0;data.positionWS=input.positionWS;data.normalWS=normalWS;data.viewDirectionWS=GetWorldSpaceNormalizeViewDir(input.positionWS);data.shadowCoord=TransformWorldToShadowCoord(input.positionWS);data.fogCoord=input.fog;data.vertexLighting=VertexLighting(input.positionWS,normalWS);data.bakedGI=SampleSH(normalWS);data.normalizedScreenSpaceUV=GetNormalizedScreenSpaceUV(input.positionCS);data.shadowMask=half4(1,1,1,1);
    SurfaceData surface=(SurfaceData)0;surface.albedo=color*_BaseColor.rgb;surface.metallic=0;surface.specular=half3(.04,.04,.04);surface.smoothness=_Smoothness;surface.normalTS=half3(0,0,1);surface.occlusion=1;surface.alpha=1;
    half4 result=UniversalFragmentPBR(data,surface);result.rgb=MixFog(result.rgb,input.fog);return result;
   }
   ENDHLSL
  }
 }
}
