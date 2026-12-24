// Built-in port: original grime/rust, vehicle-local coordinates and face control retained.
Shader "Sendero/B1/AgedTrunk" {
 Properties { _BaseColor("Aged white",Color)=(.72,.68,.59,1) _Cull("Cull",Float)=2 }
 SubShader { Tags {"RenderType"="Opaque"} Cull [_Cull]
 CGPROGRAM
 #pragma target 3.0
 #pragma surface surf Lambert fullforwardshadows vertex:vert addshadow nofog
 #include "UnityCG.cginc"
 float4 _BaseColor; float4x4 _VehicleWorldToLocal;
 struct Input { float3 dirt; float facing : VFACE; };
 void vert(inout appdata_full v, out Input o) { UNITY_INITIALIZE_OUTPUT(Input,o); o.dirt=mul(_VehicleWorldToLocal,mul(unity_ObjectToWorld,v.vertex)).xyz; }
   float hash(float3 p) { return frac(sin(dot(p,float3(127.1,311.7,74.7)))*43758.5453); }
   float B1Noise(float3 p)
   {
    float3 a=floor(p),t=frac(p);t=t*t*(3-2*t);
    return lerp(lerp(lerp(hash(a),hash(a+float3(1,0,0)),t.x),lerp(hash(a+float3(0,1,0)),hash(a+float3(1,1,0)),t.x),t.y),lerp(lerp(hash(a+float3(0,0,1)),hash(a+float3(1,0,1)),t.x),lerp(hash(a+float3(0,1,1)),hash(a+float3(1,1,1)),t.x),t.y),t.z);
   }

 void surf(Input i,inout SurfaceOutput o) {
  float n=B1Noise(i.dirt*12)+B1Noise(i.dirt*35)*.3;
  float grime=smoothstep(.53,.93,n)*.36;
  float rust=smoothstep(.8,1.03,n)*.12;
  float3 albedo=lerp(_BaseColor.rgb,float3(.22,.18,.125),grime);
  albedo=lerp(albedo,float3(.3,.12,.045),rust);
  o.Albedo=albedo;o.Alpha=1;o.Normal=float3(0,0,i.facing>=0?1:-1);
 }
 ENDCG
 } FallBack "Diffuse"
}
