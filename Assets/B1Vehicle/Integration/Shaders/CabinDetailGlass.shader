// Built-in compatibility port of local original. Procedural glass/clip math retained.
Shader "Sendero/B1/CabinDetailGlass"
{
 Properties
 {
  _Tint("Tint", Color) = (.004,.006,.008,1)
  _ExteriorOpacity("Exterior darkness", Range(0,1)) = .93
  _InteriorOpacity("Interior darkness", Range(0,1)) = .22
  _ExteriorFacingSign("Outward normal sign", Float) = 1
  _CrackEnabled("Rock impact", Float) = 0
  _InteriorCrackContrast("Interior fracture contrast", Range(1,3)) = 1.7
  _CrackBounds("Front glass local XZ bounds", Vector) = (-.006,-.000247,.012,.00443)
 }
 SubShader
 {
  Tags {  "Queue"="Transparent" "RenderType"="Transparent" }
  Pass
  {
   Tags { "LightMode"="Always" }
   Blend SrcAlpha OneMinusSrcAlpha
   ZWrite Off
   Cull Off
   CGPROGRAM
   #pragma target 3.5
   #pragma vertex vert
   #pragma fragment frag
   #include "UnityCG.cginc"
   struct Attributes { float4 positionOS:POSITION; float3 normalOS:NORMAL; };
   struct Varyings { float4 positionHCS:SV_POSITION; float3 positionWS:TEXCOORD0; float3 normalWS:TEXCOORD1; float2 crackUV:TEXCOORD2; };
   
    float4 _Tint, _CrackBounds;
    float _ExteriorOpacity, _InteriorOpacity, _ExteriorFacingSign, _CrackEnabled, _InteriorCrackContrast;
   
   float4x4 _VehicleWorldToLocal;
   Varyings vert(Attributes a)
   {
    Varyings o;
    o.positionWS=mul(unity_ObjectToWorld,a.positionOS).xyz;
    o.positionHCS=mul(UNITY_MATRIX_VP,float4(o.positionWS,1));
    o.normalWS=UnityObjectToWorldNormal(a.normalOS);
    o.crackUV=(a.positionOS.xz-_CrackBounds.xy)/_CrackBounds.zw;
    return o;
   }
   float segment(float2 p,float2 a,float2 b)
   {
    float2 v=b-a;
    return length(p-a-v*saturate(dot(p-a,v)/max(dot(v,v),.000001)));
   }
   // Uneven stress paths: only a few travel far across the laminated pane.
   // xy is the direction; z the reach; w the relative edge brightness.
   static const float4 fracturePaths[12] = {
    float4(.996,.087,.39,.82), float4(.854,.521,.22,.54),
    float4(.615,.788,.13,.40), float4(-.035,.999,.31,.69),
    float4(-.520,.854,.18,.52), float4(-.891,.454,.45,.76),
    float4(-.992,-.122,.12,.43), float4(-.766,-.643,.29,.64),
    float4(-.438,-.899,.20,.49), float4(.087,-.996,.46,.80),
    float4(.656,-.755,.15,.45), float4(.927,-.375,.27,.61)
   };
   float hash(float n)
   {
    n=frac(n*.1031);
    n*=n+33.33;
    return frac(n*(n+n));
   }
   void fractureSegment(float2 p,float2 a,float2 b,float width,float strength,float aa,inout float2 edges)
   {
    // Both edges share one geometry pass. The slight displaced dark edge adds
    // depth without doubling the whole procedural network or using a texture.
    float lightDistance=segment(p,a,b);
    float darkDistance=segment(p+float2(.00075,-.00095),a,b);
    float subpixel=saturate(1.8*width/aa);
    float2 coverage=min(saturate((width-float2(lightDistance,darkDistance))/aa+.5),subpixel);
    edges=max(edges,coverage*strength);
   }
   float2 cracks(float2 p)
   {
    p.x*=2.05;
    float2 center=float2(1.025,.53);
    float aa=max(max(length(ddx(p)),length(ddy(p))),.00018);
    float2 edges=0;
    [unroll] for(int k=0;k<12;k++)
    {
     float4 path=fracturePaths[k];
     float2 direction=path.xy;
     float2 tangent=float2(-direction.y,direction.x);
     float reach=path.z;
     float bend=(hash(k+17)-.5)*.042;
     float2 start=center+direction*lerp(.010,.023,hash(k+43));
     float2 elbow=center+direction*reach*lerp(.37,.63,hash(k+65))+tangent*bend;
     float2 tip=center+direction*reach+tangent*(bend+lerp(-.029,.029,hash(k+91)));
     float width=lerp(.00030,.00058,hash(k+101));
     fractureSegment(p,start,elbow,width,path.w,aa,edges);
     // Small interruptions and a tapered, dimmer tip prevent white spokes.
     float2 afterElbow=lerp(elbow,tip,lerp(.008,.047,hash(k+137)));
     fractureSegment(p,afterElbow,tip,width*.66,path.w*.64,aa,edges);
     if(hash(k+173)>.39)
     {
      float side=hash(k+197)>.5 ? 1 : -1;
      float2 fork=lerp(elbow,tip,lerp(.05,.38,hash(k+211)));
      float2 branch=fork+direction*reach*.15+tangent*side*lerp(.015,.060,hash(k+227));
      fractureSegment(p,fork,branch,width*.55,path.w*.47,aa,edges);
     }
     // Partial, non-concentric polygonal webs. Each endpoint is shared with
     // its neighbour, but radius jitter, skipped links and reach vary by band.
     int next=(k+1)%12;
     float2 nextDirection=fracturePaths[next].xy;
     [unroll] for(int ring=0;ring<3;ring++)
     {
      float seed=ring*31;
      float radius=ring==0 ? .032 : (ring==1 ? .071 : .121);
      float ra=radius*lerp(.76,1.27,hash(k+seed+263));
      float rb=radius*lerp(.76,1.27,hash(next+seed+263));
      if(hash(k+seed+307)>(ring==0 ? .20 : .43) && ra<reach*.87 && rb<fracturePaths[next].z*.87)
      {
       float2 a=center+direction*ra;
       float2 b=center+nextDirection*rb;
       float2 brokenEnd=lerp(a,b,lerp(.76,.98,hash(k+seed+347)));
       fractureSegment(p,a,brokenEnd,width*.68,lerp(.31,.52,hash(k+seed+383)),aa,edges);
      }
     }
    }
    // A small crushed impact pit, with discontinuous facets rather than a
    // filled white disc or circular halo. Most of the pane remains readable.
    float2 q=p-center;
    float radial=length(q*float2(1.12,.86));
    float cells=hash(dot(floor(q*1450),float2(7.13,19.71))+419);
    float pit=1-smoothstep(.006,.015,radial);
    edges.x=max(edges.x,pit*lerp(.07,.36,step(.69,cells)));
    edges.y=max(edges.y,pit*.24);
    return edges;
   }
   half4 frag(Varyings i):SV_Target
   {
    float facing=dot(normalize(i.normalWS),normalize(_WorldSpaceCameraPos-i.positionWS))*_ExteriorFacingSign;
    float3 cameraLocal=mul(_VehicleWorldToLocal,float4(_WorldSpaceCameraPos,1)).xyz;
    float interior=step(abs(cameraLocal.x),.71)*step(.35,cameraLocal.y)*step(cameraLocal.y,1.6)
        *step(-1.35,cameraLocal.z)*step(cameraLocal.z,1.05);
    float exterior=1-interior;
    float fresnel=pow(1-abs(facing),4);
    float alpha=lerp(_InteriorOpacity,_ExteriorOpacity,exterior)+fresnel*lerp(.075,.025,exterior);
    float3 color=_Tint.rgb+float3(.015,.018,.022)*fresnel;
    float fracture=0,fractureShadow=0;
    if(_CrackEnabled>.5)
    {
     float2 edges=cracks(i.crackUV);
     fracture=saturate(edges.x*lerp(_InteriorCrackContrast,1,exterior));
     fractureShadow=saturate(edges.y*lerp(1.15,1,exterior));
    }
    // Offset dark fracture edges beneath narrow bright glass edges give the impact
    // depth from either side, rather than looking like a flat white decal.
    color=lerp(color,float3(.018,.021,.024),fractureShadow*.55);
    color=lerp(color,float3(.72,.76,.79),fracture*.82);
    alpha=lerp(alpha,max(alpha,.68),max(fracture,fractureShadow*.45));
    return half4(color,saturate(alpha));
   }
   ENDCG
  }
 }
}

