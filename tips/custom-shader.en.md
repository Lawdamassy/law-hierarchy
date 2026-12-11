# Making a custom shader (with a ready-made prompt for AI)

[日本語](custom-shader.md)

> Available in versions newer than 1.0.2.

In Law Hierarchy, you can put a custom shader over the images of the header, the background, the image over Unity and folders, using **Effect → Custom**.
This page explains how to have an AI (ChatGPT, Claude, Gemini, etc.) write that shader for you.
Copy the "Prompt for the AI" below as it is, add the look you want at the end, and give it to the AI.

## Steps

1. Copy the "Prompt for the AI" below, paste it into the AI, and write the look you want on the last line
2. Save the code you get as a `.shader` file in **a folder named `Editor`** inside `Assets` (for example `Assets/MyShaders/Editor/MyGlow.shader`)
   - Files in an `Editor` folder are not included when you upload an avatar or a world
3. In the Law Hierarchy settings, choose **Effect → Custom** for an image, and drop in the shader (or a material made with it)
4. To change colors or other values, make a material and adjust it in the Inspector. The material's values are used as they are (the pencil button on the Effect row opens that material)

## Values the tool fills in

If your shader has values with the names below, Law Hierarchy fills them in automatically.
Use the names exactly as written, and **declare them both in `Properties` and inside `CGPROGRAM`**. A value that is not in `Properties` gets nothing.

| Name | Line in Properties | Line in CGPROGRAM | What it gets |
|---|---|---|---|
| `_MainTex` | `_MainTex ("Base", 2D) = "black" {}` | `sampler2D _MainTex;` | The image under the effect (the current frame for a GIF). Transparent when there is no image |
| `_LawTime` | `_LawTime ("Time", Float) = 0` | `float _LawTime;` | Time in seconds. Use it for animation |
| `_LawSize` | `_LawSize ("Size", Vector) = (256, 256, 0.0039, 0.0039)` | `float4 _LawSize;` | (width px, height px, 1/width, 1/height) |
| `_LawStrength` | `_LawStrength ("Strength", Range(0, 1)) = 1` | `float _LawStrength;` | The % on the Effect row (0–1) |

### Changing the strength with % (`_LawStrength`)

With `_LawStrength`, a % appears on the Effect row, and you drag it left or right to change the strength. Multiply the amount of your effect by it.

```hlsl
float4 baseCol = tex2D(_MainTex, i.uv);   // the image under the effect
float3 fx = /* the color with your effect */;
float3 col = lerp(baseCol.rgb, fx, _LawStrength);   // 0% = the image as it is, 100% = full effect
```

For an effect that adds light, you can multiply the added amount instead: `col += glow * _LawStrength;`

- Changing `_LawStrength` in the material's Inspector does nothing: the % value is used

### Without `_LawStrength`

Even without `_LawStrength`, you can **assign one of the material's values to the %**.

1. Click the % (it shows faintly as "– %")
2. From the list, choose the value (Range or Float) to drive with %
3. After that, right-click the % to choose again. **Stop driving it** removes the assignment

- A Range value moves within its range (min to max). A Float value moves from 0 to 1
- The % overrides the material's Inspector value for the assigned value. "% → value name" shows under the shader field
- The assignment is saved per place (header, background, folders, etc.) and can be undone with Ctrl+Z
- Values you add yourself (colors, speed, etc.) use what you set in the material's Inspector

## Prompt for the AI

````text
Please write one 2D shader for Unity 2022.3 (Built-in Render Pipeline) that is drawn in the editor UI.
It is an "effect" laid over images in the Unity editor extension "Law Hierarchy". It is not used in the game.

[How it is drawn]
- The tool draws one quad that fills a RenderTexture (Graphics.Blit, Pass 0, once)
- UVs go from 0 to 1, with the same up/down direction as the base image (do not flip them). No camera, lights, depth or mesh normals are available
- The RenderTexture is cleared to transparent (0,0,0,0) before drawing
- It is redrawn up to 24 times per second. Because it runs in the editor UI, avoid heavy work (long loops, dozens of texture reads)

[Values the tool fills in (declare them in Properties to receive them)]
- _MainTex (2D): the base image. For a GIF, the current frame. Transparent (0,0,0,0) when there is no base image. Use "black" as its default in Properties
- _LawTime (Float): time in seconds. Always use this for animation, not Unity's _Time (in the editor UI _Time does not advance smoothly). It stops and keeps the same value in Lightweight mode or while Unity is in the background
- _LawSize (Vector): (width px, height px, 1/width, 1/height). Use it to size blurs or offsets in pixels
- _LawStrength (Float): the % value on the Effect row (0–1). Always multiply the amount of the effect by it (for example lerp(base color, effect color, _LawStrength)). At 0 the result must be the base image unchanged
- Keep these names as they are, and declare them both in Properties and in CGPROGRAM (values not in Properties are not filled in)

[Rules]
- Name it Shader "Law Hierarchy Effect/<name>"
- Only one Pass inside the SubShader. No GrabPass, no multiple passes, no Surface Shader, no Shader Graph
- Write Cull Off / ZWrite Off / ZTest Always / Blend Off in the Pass
  (it draws onto a transparent target, so Blend SrcAlpha OneMinusSrcAlpha breaks the transparency)
- Write a vertex / fragment shader using CGPROGRAM and UnityCG.cginc
- Return the color with alpha (straight alpha). When you use the base image, build the effect on top of its color and alpha
- Expose adjustable values (color, speed, size, etc.) in Properties, and make them clear with [Header] and Range
- Make the default values already show the look clearly
- At the top of the code, describe in one line what the shader does

[The look I want]
(write it here. Example: make the edges of the base image glow softly in purple, with the brightness slowly pulsing)
````

## Template (a minimal shader)

If you write a shader yourself instead of asking an AI, start from this. It only shows the base image and makes its brightness pulse slowly.

```shaderlab
Shader "Law Hierarchy Effect/Pulse Sample"
{
    Properties
    {
        _MainTex ("Base", 2D) = "black" {}
        _LawTime ("Time", Float) = 0
        _LawSize ("Size", Vector) = (256, 256, 0.0039, 0.0039)
        _LawStrength ("Strength", Range(0, 1)) = 1
        [Header(Look)]
        _Color ("Color", Color) = (1, 1, 1, 1)
        _Speed ("Speed", Range(0, 5)) = 1
        _Amount ("Amount", Range(0, 1)) = 0.3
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
            float4 _Color;
            float _Speed;
            float _Amount;

            struct appdata { float4 vertex : POSITION; float2 uv : TEXCOORD0; };
            struct v2f { float4 pos : SV_POSITION; float2 uv : TEXCOORD0; };

            v2f vert (appdata v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            float4 frag (v2f i) : SV_Target
            {
                float4 c = tex2D(_MainTex, i.uv) * _Color;
                float wave = 1.0 + sin(_LawTime * _Speed * 6.2832) * _Amount * _LawStrength;
                c.rgb *= wave;
                return c;
            }
            ENDCG
        }
    }
}
```

## Sample: Gaming Rainbow

A more detailed example. Use it as a hint when you make your own.
File: [samples/GamingRainbow.shader](samples/GamingRainbow.shader)

- A rainbow flows diagonally and recolors the base image
- A white band of light sweeps across every few seconds
- The edges of the base image glow in rainbow colors
- Raising **Fill Empty** fills the transparent parts with the rainbow too (so it also works as a background without an image)

How it is done:

| What it does | Where to look |
|---|---|
| Keeps stripes from stretching by matching the aspect ratio | `_LawSize.x * _LawSize.w` (width ÷ height) |
| Moves the colors over time | `Hue(along * _Scale - _LawTime * _Speed)` |
| Sends the band of light at a fixed interval | `frac(_LawTime / _ShineEvery)` |
| Finds the edges | Samples `_MainTex` alpha up, down, left and right, offset by `_LawSize.zw * _EdgeWidth` (pixels), and compares them |
| Follows the % | Multiplies the recolor, edge and band amounts by `_LawStrength` |
| Keeps the base image's alpha | Returns `max(base alpha, edge glow)` as alpha. Transparent parts of the base stay transparent |

## Troubleshooting

| Problem | What to check |
|---|---|
| It turns pink | The shader has an error. Select the shader in the Project window and paste the error from the Inspector to the AI to fix it |
| Nothing shows | Only one Pass? `Blend Off`? Is the returned alpha 0? |
| Dark edges or wrong transparency | Is it `Blend SrcAlpha OneMinusSrcAlpha`? Change it to `Blend Off` |
| It does not move | Is it using `_Time`? Change it to `_LawTime`. Is `_LawTime` in Properties? |
| The editor gets slow | Fewer loops and texture reads. Keep blurs to a few samples |
| Upside down | Use the UV as it is (the tool already matches the base image's direction). Did you write `1 - i.uv.y`? |
| The % does nothing | Is `_LawStrength` in both Properties and CGPROGRAM, and multiplied into the effect amount? Without it, click the % and assign a value |
| A red warning shows and the effect is not applied | The shader has an error or cannot run in this setup. While the warning shows, only the base image is drawn |

## Example requests to the AI

- "Make the edges of the base image glow like a cyan neon sign, slowly breathing brighter and dimmer"
- "Make a white band of light slowly sweep diagonally across the base image"
- "Keep the base image as it is, and make small stars twinkle at random places"
- "Don't use the base image. Make a background of purple and blue aurora slowly flowing"
