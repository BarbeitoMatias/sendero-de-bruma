Shader "CPH/AgedTrunk"
{
 Properties { _BaseColor("Aged white",Color)=(.72,.68,.59,1) _Cull("Cull",Float)=2 }
 SubShader
 {
  Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="Opaque" }
  Pass
  {
   Tags { "LightMode"="UniversalForward" }
   Cull [_Cull]
   HLSLPROGRAM
   #pragma vertex vert
   #pragma fragment frag
   #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
   #pragma multi_compile_fragment _ _SHADOWS_SOFT
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
   struct Attributes { float4 positionOS:POSITION; float3 normalOS:NORMAL; };
   struct Varyings { float4 positionHCS:SV_POSITION; float3 positionWS:TEXCOORD0; float3 normalWS:TEXCOORD1; float3 dirt:TEXCOORD2; };
   CBUFFER_START(UnityPerMaterial)
    float4 _BaseColor;
    float _Cull;
   CBUFFER_END
   float4x4 _VehicleWorldToLocal;
   float hash(float3 p) { return frac(sin(dot(p,float3(127.1,311.7,74.7)))*43758.5453); }
   float noise(float3 p)
   {
    float3 a=floor(p),t=frac(p);t=t*t*(3-2*t);
    return lerp(lerp(lerp(hash(a),hash(a+float3(1,0,0)),t.x),lerp(hash(a+float3(0,1,0)),hash(a+float3(1,1,0)),t.x),t.y),lerp(lerp(hash(a+float3(0,0,1)),hash(a+float3(1,0,1)),t.x),lerp(hash(a+float3(0,1,1)),hash(a+float3(1,1,1)),t.x),t.y),t.z);
   }
   Varyings vert(Attributes a)
   {
    Varyings o;o.positionWS=TransformObjectToWorld(a.positionOS.xyz);
    o.positionHCS=TransformWorldToHClip(o.positionWS);
    o.normalWS=TransformObjectToWorldNormal(a.normalOS);
    o.dirt=mul(_VehicleWorldToLocal,float4(o.positionWS,1)).xyz;
    return o;
   }
   half4 frag(Varyings i, FRONT_FACE_TYPE face:FRONT_FACE_SEMANTIC):SV_Target
   {
    float n=noise(i.dirt*12)+noise(i.dirt*35)*.3;
    float grime=smoothstep(.53,.93,n)*.36;
    float rust=smoothstep(.8,1.03,n)*.12;
    float3 albedo=lerp(_BaseColor.rgb,float3(.22,.18,.125),grime);
    albedo=lerp(albedo,float3(.3,.12,.045),rust);
    float3 normal=normalize(i.normalWS)*IS_FRONT_VFACE(face,1,-1);
    Light main=GetMainLight(TransformWorldToShadowCoord(i.positionWS));
    float3 light=SampleSH(normal)+main.color*saturate(dot(normal,main.direction))*main.shadowAttenuation;
    return half4(albedo*light,1);
   }
   ENDHLSL
  }
  UsePass "Universal Render Pipeline/Lit/ShadowCaster"
  UsePass "Universal Render Pipeline/Lit/DepthOnly"
 }
}
