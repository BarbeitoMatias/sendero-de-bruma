Shader "CPH/CustomPolarizedGlass"
{
 Properties
 {
  _Tint("Tint", Color) = (.004,.006,.008,1)
  _ExteriorOpacity("Exterior darkness", Range(0,1)) = .93
  _InteriorOpacity("Interior darkness", Range(0,1)) = .22
  _ExteriorFacingSign("Outward normal sign", Float) = 1
  _CrackEnabled("Rock impact", Float) = 0
  _CrackBounds("Front glass local XZ bounds", Vector) = (-.006,-.000247,.012,.00443)
 }
 SubShader
 {
  Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Transparent" "RenderType"="Transparent" }
  Pass
  {
   Tags { "LightMode"="UniversalForward" }
   Blend SrcAlpha OneMinusSrcAlpha
   ZWrite Off
   Cull Off
   HLSLPROGRAM
   #pragma vertex vert
   #pragma fragment frag
   #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
   struct Attributes { float4 positionOS:POSITION; float3 normalOS:NORMAL; };
   struct Varyings { float4 positionHCS:SV_POSITION; float3 positionWS:TEXCOORD0; float3 normalWS:TEXCOORD1; float2 crackUV:TEXCOORD2; };
   CBUFFER_START(UnityPerMaterial)
    float4 _Tint, _CrackBounds;
    float _ExteriorOpacity, _InteriorOpacity, _ExteriorFacingSign, _CrackEnabled;
   CBUFFER_END
   float4x4 _VehicleWorldToLocal;
   Varyings vert(Attributes a)
   {
    Varyings o;
    o.positionWS=TransformObjectToWorld(a.positionOS.xyz);
    o.positionHCS=TransformWorldToHClip(o.positionWS);
    o.normalWS=TransformObjectToWorldNormal(a.normalOS);
    o.crackUV=(a.positionOS.xz-_CrackBounds.xy)/_CrackBounds.zw;
    return o;
   }
   float segment(float2 p,float2 a,float2 b)
   {
    float2 v=b-a;
    return length(p-a-v*saturate(dot(p-a,v)/max(dot(v,v),.000001)));
   }
   float hash(float n) { return frac(sin(n*127.1)*43758.5453); }
   float cracks(float2 p)
   {
    p.x*=2.05;
    float2 center=float2(1.025,.53);
    float d=10;
    [unroll] for(int i=0;i<15;i++)
    {
     float angle=(i+hash(i+9)*.46)*6.2831853/15;
     float2 direction=float2(cos(angle),sin(angle));
     float len=lerp(.16,.55,hash(i+23));
     float2 tangent=float2(-direction.y,direction.x);
     float2 a=center+direction*lerp(.018,.038,hash(i+81));
     float2 b=center+direction*len*.43+tangent*.035*(hash(i+44)-.5);
     float2 c=center+direction*len+tangent*.085*(hash(i+65)-.5);
     d=min(d,min(segment(p,center,a),min(segment(p,a,b),segment(p,b,c))));
     float2 branch=b+(direction+tangent*lerp(-.85,.85,hash(i+91)))*len*.29;
     d=min(d,segment(p,b,branch));
     float2 ringA=center+direction*.035;
     float next=angle+6.2831853/15;
     d=min(d,segment(p,ringA,center+float2(cos(next),sin(next))*.035));
    }
    float aa=max(fwidth(d),.00025);
    float fractureLine=1-smoothstep(.00034,.00034+aa,d);
    float radial=length(p-center);
    float chip=(1-smoothstep(.008,.018,radial))*.62;
    chip=max(chip,(1-smoothstep(.003,.006,abs(radial-.026)))*.36);
    return max(fractureLine,chip);
   }
   half4 frag(Varyings i):SV_Target
   {
    float facing=dot(normalize(i.normalWS),normalize(_WorldSpaceCameraPos-i.positionWS))*_ExteriorFacingSign;
    float3 cameraLocal=mul(_VehicleWorldToLocal,float4(_WorldSpaceCameraPos,1)).xyz;
    float interior=step(abs(cameraLocal.x),.71)*step(.35,cameraLocal.y)*step(cameraLocal.y,1.6)
        *step(-1.35,cameraLocal.z)*step(cameraLocal.z,1.05);
    float exterior=1-interior;
    float fresnel=pow(1-abs(facing),4);
    float alpha=lerp(_InteriorOpacity,_ExteriorOpacity,exterior)+fresnel*.025;
    float3 color=_Tint.rgb+float3(.015,.018,.022)*fresnel;
    float fracture=0,fractureShadow=0;
    if(_CrackEnabled>.5)
    {
     fracture=cracks(i.crackUV);
     fractureShadow=cracks(i.crackUV+float2(.0017,-.0024));
    }
    // Offset dark fracture edges beneath narrow bright glass edges give the impact
    // depth from either side, rather than looking like a flat white decal.
    color=lerp(color,float3(.025,.028,.03),fractureShadow*.50);
    color=lerp(color,float3(.72,.76,.79),fracture*.74);
    alpha=lerp(alpha,max(alpha,.72),max(fracture,fractureShadow*.55));
    return half4(color,saturate(alpha));
   }
   ENDHLSL
  }
 }
}
