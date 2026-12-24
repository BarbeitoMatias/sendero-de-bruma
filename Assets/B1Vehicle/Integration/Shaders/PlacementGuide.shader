// Built-in renderer binding for the original B1 translucent gray placement material.
Shader "Sendero/B1/PlacementGuide" {Properties{_BaseColor("Original color",Color)=(.5,.5,.5,.3)}SubShader{Tags{"Queue"="Transparent" "RenderType"="Transparent"}Blend SrcAlpha OneMinusSrcAlpha ZWrite Off Cull Off Pass{CGPROGRAM
#pragma vertex vert
#pragma fragment frag
#pragma multi_compile_fog
#include "UnityCG.cginc"
float4 _BaseColor;struct v2f{float4 pos:SV_POSITION;UNITY_FOG_COORDS(0)};
v2f vert(float4 vertex:POSITION){v2f o;o.pos=UnityObjectToClipPos(vertex);UNITY_TRANSFER_FOG(o,o.pos);return o;}
fixed4 frag(v2f i):SV_Target{fixed4 color=_BaseColor;UNITY_APPLY_FOG(i.fogCoord,color);return color;}
ENDCG}}}
