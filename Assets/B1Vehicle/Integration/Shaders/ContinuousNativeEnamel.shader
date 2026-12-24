// Built-in port: exact source enamel UV1/UV2 triplanar sampling and properties retained.
Shader "Sendero/B1/ContinuousNativeEnamel" {
 Properties {
  _BaseMap("Approved worn enamel",2D)="white"{}
  _BaseColor("Color",Color)=(.72,.72,.70,1)
  _Smoothness("Smoothness",Range(0,1))=.08
  _MetersPerRepeat("Meters per repeat",Float)=1
  [Enum(UnityEngine.Rendering.CullMode)] _Cull("Visible face",Float)=2
 }
 SubShader { Tags {"RenderType"="Opaque" "Queue"="Geometry+10"} Cull [_Cull] ZWrite On
 CGPROGRAM
 #pragma target 3.5
 #pragma surface surf Standard fullforwardshadows vertex:vert addshadow
 #include "UnityCG.cginc"
 sampler2D _BaseMap; half4 _BaseColor;float _Smoothness,_MetersPerRepeat;
 struct Input {float3 enamelPosition;float3 enamelNormal;float facing:VFACE;};
 void vert(inout appdata_full v,out Input o) {UNITY_INITIALIZE_OUTPUT(Input,o);o.enamelPosition=v.texcoord1.xyz;o.enamelNormal=v.texcoord2.xyz;}
 void surf(Input input,inout SurfaceOutputStandard o) {
  float3 p=input.enamelPosition/max(_MetersPerRepeat,.001);
  half3 weights=pow(abs(normalize(input.enamelNormal)),4);weights/=max(dot(weights,half3(1,1,1)),.0001);
  half3 color=tex2D(_BaseMap,p.zy).rgb*weights.x+tex2D(_BaseMap,p.xz).rgb*weights.y+tex2D(_BaseMap,p.xy).rgb*weights.z;
  o.Albedo=color*_BaseColor.rgb;o.Metallic=0;o.Smoothness=_Smoothness;o.Occlusion=1;o.Alpha=1;o.Normal=float3(0,0,input.facing>=0?1:-1);
 }
 ENDCG
 } FallBack "Standard"
}
