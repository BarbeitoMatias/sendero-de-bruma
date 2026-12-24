// Built-in compatibility port of local Mirza Beig GPU Fog source with B1 dust adapter.
// Exact value/simplex/voronoi noise functions and remap/mask formulas retained.
// Lighting is native Built-in forward passes, not a URP renderer feature.
Shader "Sendero/B1/WheelDust" {
	Properties
	{
		[HideInInspector] _EmissionColor("Emission Color", Color) = (1,1,1,1)
		[HideInInspector] _AlphaCutoff("Alpha Cutoff ", Range(0, 1)) = 0.5
		[HDR]_Albedo("Albedo", Color) = (1,1,1,1)
		_SimpleNoiseScale("Simple Noise Scale", Float) = 20
		_SimplexNoiseScale("Simplex Noise Scale", Float) = 4
		_VoronoiScale("Voronoi Scale", Float) = 5
		_SimpleNoiseAnimation("Simple Noise Animation", Vector) = (0,0,0,0)
		_SimplexNoiseAnimation("Simplex Noise Animation", Vector) = (0,0,0.02,0)
		_VoronoiNoiseAnimation("Voronoi Noise Animation", Vector) = (0,0,0,0)
		_SimpleNoiseAmount("Simple Noise Amount", Range( 0 , 1)) = 0.25
		_SimplexNoiseAmount("Simplex Noise Amount", Range( 0 , 1)) = 0.25
		_VoronoiNoiseAmount("Voronoi Noise Amount", Range( 0 , 1)) = 0.5
		_SimpleNoiseRemap("Simple Noise Remap", Range( 0 , 1)) = 0
		_SimplexNoiseRemap("Simplex Noise Remap", Range( 0 , 1)) = 0
		_VoronoiNoiseRemap("Voronoi Noise Remap", Range( 0 , 1)) = 0
		_CombinedNoiseRemap("Combined Noise Remap", Range( 0 , 1)) = 0
		_SurfaceDepthFade("Surface Depth Fade", Float) = 0
		_CameraDepthFadeRange("Camera Depth Fade Range", Float) = 0
		_CameraDepthFadeOffset("Camera Depth Fade Offset", Float) = 0

		//_TessPhongStrength( "Tess Phong Strength", Range( 0, 1 ) ) = 0.5
		//_TessValue( "Tess Max Tessellation", Range( 1, 32 ) ) = 16
		//_TessMin( "Tess Min Distance", Float ) = 10
		//_TessMax( "Tess Max Distance", Float ) = 25
		//_TessEdgeLength ( "Tess Edge length", Range( 2, 50 ) ) = 16
		//_TessMaxDisp( "Tess Max Displacement", Float ) = 25
	}

 SubShader { Tags {"RenderType"="Transparent" "Queue"="Transparent"} Cull Back ZWrite Off
 CGPROGRAM
 #pragma target 3.5
 #pragma surface surf Dust alpha:fade vertex:vert nometa
 #include "UnityCG.cginc"
 UNITY_DECLARE_DEPTH_TEXTURE(_CameraDepthTexture);
 float4 _Albedo;
 float2 _SimpleNoiseAnimation;float3 _SimplexNoiseAnimation,_VoronoiNoiseAnimation;
 float _SimpleNoiseScale,_SimplexNoiseScale,_VoronoiScale;
 float _SimpleNoiseAmount,_SimplexNoiseAmount,_VoronoiNoiseAmount;
 float _SimpleNoiseRemap,_SimplexNoiseRemap,_VoronoiNoiseRemap,_CombinedNoiseRemap;
 float _SurfaceDepthFade,_CameraDepthFadeRange,_CameraDepthFadeOffset;
 struct Input {float4 particleUv;float4 color:COLOR;float4 screenPos;float eyeDepth;};
 void vert(inout appdata_full v,out Input o) {UNITY_INITIALIZE_OUTPUT(Input,o);o.particleUv=v.texcoord;o.eyeDepth=-UnityObjectToViewPos(v.vertex).z;}
inline float noise_randomValue (float2 uv) { return frac(sin(dot(uv, float2(12.9898, 78.233)))*43758.5453); }
			inline float noise_interpolate (float a, float b, float t) { return (1.0-t)*a + (t*b); }
			inline float valueNoise (float2 uv)
			{
				float2 i = floor(uv);
				float2 f = frac( uv );
				f = f* f * (3.0 - 2.0 * f);
				uv = abs( frac(uv) - 0.5);
				float2 c0 = i + float2( 0.0, 0.0 );
				float2 c1 = i + float2( 1.0, 0.0 );
				float2 c2 = i + float2( 0.0, 1.0 );
				float2 c3 = i + float2( 1.0, 1.0 );
				float r0 = noise_randomValue( c0 );
				float r1 = noise_randomValue( c1 );
				float r2 = noise_randomValue( c2 );
				float r3 = noise_randomValue( c3 );
				float bottomOfGrid = noise_interpolate( r0, r1, f.x );
				float topOfGrid = noise_interpolate( r2, r3, f.x );
				float t = noise_interpolate( bottomOfGrid, topOfGrid, f.y );
				return t;
			}
			
			float SimpleNoise(float2 UV)
			{
				float t = 0.0;
				float freq = pow( 2.0, float( 0 ) );
				float amp = pow( 0.5, float( 3 - 0 ) );
				t += valueNoise( UV/freq )*amp;
				freq = pow(2.0, float(1));
				amp = pow(0.5, float(3-1));
				t += valueNoise( UV/freq )*amp;
				freq = pow(2.0, float(2));
				amp = pow(0.5, float(3-2));
				t += valueNoise( UV/freq )*amp;
				return t;
			}
			
			float3 mod3D289( float3 x ) { return x - floor( x / 289.0 ) * 289.0; }
			float4 mod3D289( float4 x ) { return x - floor( x / 289.0 ) * 289.0; }
			float4 permute( float4 x ) { return mod3D289( ( x * 34.0 + 1.0 ) * x ); }
			float4 taylorInvSqrt( float4 r ) { return 1.79284291400159 - r * 0.85373472095314; }
			float snoise( float3 v )
			{
				const float2 C = float2( 1.0 / 6.0, 1.0 / 3.0 );
				float3 i = floor( v + dot( v, C.yyy ) );
				float3 x0 = v - i + dot( i, C.xxx );
				float3 g = step( x0.yzx, x0.xyz );
				float3 l = 1.0 - g;
				float3 i1 = min( g.xyz, l.zxy );
				float3 i2 = max( g.xyz, l.zxy );
				float3 x1 = x0 - i1 + C.xxx;
				float3 x2 = x0 - i2 + C.yyy;
				float3 x3 = x0 - 0.5;
				i = mod3D289( i);
				float4 p = permute( permute( permute( i.z + float4( 0.0, i1.z, i2.z, 1.0 ) ) + i.y + float4( 0.0, i1.y, i2.y, 1.0 ) ) + i.x + float4( 0.0, i1.x, i2.x, 1.0 ) );
				float4 j = p - 49.0 * floor( p / 49.0 );  // mod(p,7*7)
				float4 x_ = floor( j / 7.0 );
				float4 y_ = floor( j - 7.0 * x_ );  // mod(j,N)
				float4 x = ( x_ * 2.0 + 0.5 ) / 7.0 - 1.0;
				float4 y = ( y_ * 2.0 + 0.5 ) / 7.0 - 1.0;
				float4 h = 1.0 - abs( x ) - abs( y );
				float4 b0 = float4( x.xy, y.xy );
				float4 b1 = float4( x.zw, y.zw );
				float4 s0 = floor( b0 ) * 2.0 + 1.0;
				float4 s1 = floor( b1 ) * 2.0 + 1.0;
				float4 sh = -step( h, 0.0 );
				float4 a0 = b0.xzyw + s0.xzyw * sh.xxyy;
				float4 a1 = b1.xzyw + s1.xzyw * sh.zzww;
				float3 g0 = float3( a0.xy, h.x );
				float3 g1 = float3( a0.zw, h.y );
				float3 g2 = float3( a1.xy, h.z );
				float3 g3 = float3( a1.zw, h.w );
				float4 norm = taylorInvSqrt( float4( dot( g0, g0 ), dot( g1, g1 ), dot( g2, g2 ), dot( g3, g3 ) ) );
				g0 *= norm.x;
				g1 *= norm.y;
				g2 *= norm.z;
				g3 *= norm.w;
				float4 m = max( 0.6 - float4( dot( x0, x0 ), dot( x1, x1 ), dot( x2, x2 ), dot( x3, x3 ) ), 0.0 );
				m = m* m;
				m = m* m;
				float4 px = float4( dot( x0, g0 ), dot( x1, g1 ), dot( x2, g2 ), dot( x3, g3 ) );
				return 42.0 * dot( m, px);
			}
			
					float2 voronoihash2( float2 p )
					{
						
						p = float2( dot( p, float2( 127.1, 311.7 ) ), dot( p, float2( 269.5, 183.3 ) ) );
						return frac( sin( p ) *43758.5453);
					}
			
					float voronoi2( float2 v, float time, inout float2 id, inout float2 mr, float smoothness, inout float2 smoothId )
					{
						float2 n = floor( v );
						float2 f = frac( v );
						float F1 = 8.0;
						float F2 = 8.0; float2 mg = 0;
						for ( int j = -1; j <= 1; j++ )
						{
							for ( int i = -1; i <= 1; i++ )
						 	{
						 		float2 g = float2( i, j );
						 		float2 o = voronoihash2( n + g );
								o = ( sin( time + o * 6.2831 ) * 0.5 + 0.5 ); float2 r = f - g - o;
								float d = 0.5 * dot( r, r );
						 		if( d<F1 ) {
						 			F2 = F1;
						 			F1 = d; mg = g; mr = r; id = o;
						 		} else if( d<F2 ) {
						 			F2 = d;
						
						 		}
						 	}
						}
						return (F2 + F1) * 0.5;
					}
			
			
			
 half4 LightingDust(SurfaceOutput s,half3 lightDir,half atten) {return half4(s.Albedo*_LightColor0.rgb*(atten*.45),s.Alpha);}
 void surf(Input i,inout SurfaceOutput o) {
  float4 Albedo81=_Albedo*i.color;
  float seed=i.particleUv.z;
  float2 valueUv=i.particleUv.xy+_SimpleNoiseAnimation*_Time.y+seed*10.0;
  float simple=saturate((SimpleNoise(valueUv*_SimpleNoiseScale)-_SimpleNoiseRemap)/max(1-_SimpleNoiseRemap,.00001));
  float simplex=snoise((float3(i.particleUv.xy,0)+_SimplexNoiseAnimation*_Time.y+seed*20.0)*_SimplexNoiseScale)*.5+.5;
  simplex=saturate((simplex-_SimplexNoiseRemap)/max(1-_SimplexNoiseRemap,.00001));
  float2 id=0,mr=0,smoothId=0;
  float voronoi=voronoi2((i.particleUv.xy+_VoronoiNoiseAnimation.xy*_Time.y)*_VoronoiScale,_Time.y*_VoronoiNoiseAnimation.z,id,mr,0,smoothId);
  voronoi=saturate((voronoi-_VoronoiNoiseRemap)/max(1-_VoronoiNoiseRemap,.00001));
  float combined=lerp(1,simple,_SimpleNoiseAmount)*lerp(1,simplex,_SimplexNoiseAmount)*lerp(1,voronoi,_VoronoiNoiseAmount);
  float remapped=saturate((combined-_CombinedNoiseRemap)/max(1-_CombinedNoiseRemap,.00001));
  float sceneDepth=LinearEyeDepth(SAMPLE_DEPTH_TEXTURE_PROJ(_CameraDepthTexture,UNITY_PROJ_COORD(i.screenPos)));
  float depthFade=_SurfaceDepthFade>.00001?saturate(abs(sceneDepth-i.eyeDepth)/_SurfaceDepthFade):1;
  float cameraFade=_CameraDepthFadeRange>.00001?saturate((i.eyeDepth-_ProjectionParams.y-_CameraDepthFadeOffset)/_CameraDepthFadeRange):1;
  float radial=saturate(1-length(i.particleUv.xy*2-1));
  o.Albedo=Albedo81.rgb;
  o.Emission=Albedo81.rgb*max(half3(.012,.012,.012),ShadeSH9(half4(0,1,0,1))*.85);
  o.Alpha=saturate(remapped*depthFade*cameraFade*radial*Albedo81.a);
 }
 ENDCG
 } FallBack Off
}
