Shader "Hidden/Sendero/CameraBorders" {
 Properties { _MainTex("Image",2D)="white"{} }
 SubShader { Cull Off ZWrite Off ZTest Always
  Pass { CGPROGRAM
   #pragma vertex vert_img
   #pragma fragment frag
   #include "UnityCG.cginc"
   sampler2D _MainTex;float _Strength,_Start,_End,_Exposure;
   fixed4 frag(v2f_img input):SV_Target {fixed4 colour=tex2D(_MainTex,input.uv);float2 p=abs(input.uv*2-1);float radius=pow(pow(p.x,4)+pow(p.y,4),.25);float shade=1-_Strength*smoothstep(_Start,_End,radius);return fixed4(colour.rgb*shade*_Exposure,colour.a);}
   ENDCG
  }
 }
 Fallback Off
}
