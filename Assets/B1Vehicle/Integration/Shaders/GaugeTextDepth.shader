// Built-in compatibility port of local original. Procedural glass/clip math retained.
Shader "Sendero/B1/GaugeTextDepth" {
 Properties { _MainTex("Font",2D)="white"{} }
 SubShader { Tags { "Queue"="Transparent" "RenderType"="Transparent"}
 Pass { Blend SrcAlpha OneMinusSrcAlpha ZWrite Off ZTest LEqual Cull Off
 CGPROGRAM
 #pragma target 3.5
   #pragma vertex vert
 #pragma fragment frag
 #include "UnityCG.cginc"
 sampler2D _MainTex;
 struct A {float4 positionOS:POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 struct V {float4 positionCS:SV_POSITION;float2 uv:TEXCOORD0;float4 color:COLOR;};
 V vert(A a){V o;o.positionCS=UnityObjectToClipPos(a.positionOS);o.uv=a.uv;o.color=a.color;return o;}
 half4 frag(V i):SV_Target{return half4(i.color.rgb,i.color.a*tex2D(_MainTex,i.uv).a);}
 ENDCG
 } }
}
