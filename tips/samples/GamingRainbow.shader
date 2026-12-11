Shader "Law Hierarchy Effect/Gaming Rainbow"
{
    Properties
    {
        _MainTex ("Base", 2D) = "black" {}
        _LawTime ("Time", Float) = 0
        _LawSize ("Size", Vector) = (256, 256, 0.0039, 0.0039)
        _LawStrength ("Strength", Range(0, 1)) = 1
        [Header(Rainbow)]
        _Speed ("Speed", Range(0, 3)) = 0.6
        _Scale ("Stripes", Range(0.2, 6)) = 1.2
        _Angle ("Angle", Range(0, 360)) = 30
        _Saturation ("Saturation", Range(0, 1)) = 1
        _Mix ("Mix", Range(0, 1)) = 0.75
        [Header(Shine)]
        _Shine ("Shine", Range(0, 2)) = 0.8
        _ShineWidth ("Shine Width", Range(0.01, 0.5)) = 0.12
        _ShineEvery ("Shine Every (sec)", Range(0.5, 10)) = 2.5
        [Header(Edge)]
        _Edge ("Edge Glow", Range(0, 3)) = 1.2
        _EdgeWidth ("Edge Width (px)", Range(0.5, 8)) = 2.5
        [Header(Empty Area)]
        _Fill ("Fill Empty", Range(0, 1)) = 0
    }
    SubShader
    {
        Pass
        {
            Cull Off ZWrite Off ZTest Always Blend Off

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float _LawTime;
            float4 _LawSize;
            float _LawStrength;
            float _Speed;
            float _Scale;
            float _Angle;
            float _Saturation;
            float _Mix;
            float _Shine;
            float _ShineWidth;
            float _ShineEvery;
            float _Edge;
            float _EdgeWidth;
            float _Fill;

            struct appdata { float4 vertex : POSITION; float2 uv : TEXCOORD0; };
            struct v2f { float4 pos : SV_POSITION; float2 uv : TEXCOORD0; };

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            float3 Hue (float h)
            {
                float3 c = saturate(abs(frac(h + float3(0.0, 2.0 / 3.0, 1.0 / 3.0)) * 6.0 - 3.0) - 1.0);
                return c * c * (3.0 - 2.0 * c);
            }

            float4 frag (v2f i) : SV_Target
            {
                float4 baseCol = tex2D(_MainTex, i.uv);
                float k = saturate(_LawStrength);

                float aspect = _LawSize.x * _LawSize.w;
                float2 p = float2(i.uv.x * aspect, i.uv.y);
                float a = radians(_Angle);
                float2 dir = float2(cos(a), sin(a));
                float along = dot(p, dir) / max(aspect, 1.0);

                float3 rainbow = Hue(along * _Scale - _LawTime * _Speed);
                float gray = dot(rainbow, float3(0.299, 0.587, 0.114));
                rainbow = lerp(gray.xxx, rainbow, _Saturation);

                float cycle = frac(_LawTime / _ShineEvery);
                float band = 1.0 - saturate(abs(along - (cycle * 1.6 - 0.3)) / _ShineWidth);
                band = band * band;

                float2 px = _LawSize.zw * _EdgeWidth;
                float n = tex2D(_MainTex, i.uv + float2(px.x, 0)).a
                        + tex2D(_MainTex, i.uv - float2(px.x, 0)).a
                        + tex2D(_MainTex, i.uv + float2(0, px.y)).a
                        + tex2D(_MainTex, i.uv - float2(0, px.y)).a;
                float edge = saturate(n * 0.25 - baseCol.a * 0.6) + saturate(baseCol.a - n * 0.25);
                edge = saturate(edge * 2.0);

                float luma = dot(baseCol.rgb, float3(0.299, 0.587, 0.114));
                float3 tinted = rainbow * (0.35 + 0.9 * luma);
                float3 col = lerp(baseCol.rgb, tinted, _Mix * k);
                col += rainbow * edge * _Edge * k;
                col += band * _Shine * k;

                float alpha = max(baseCol.a, saturate(edge * _Edge) * k);
                alpha = max(alpha, _Fill * k);
                float3 empty = rainbow * (0.6 + band * _Shine * 0.4);
                col = lerp(empty, col, baseCol.a / max(alpha, 1e-4));

                return float4(saturate(col), saturate(alpha));
            }
            ENDCG
        }
    }
}
