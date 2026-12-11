# カスタムシェーダーの作り方（AI に頼むときの指示書つき）

[English](custom-shader.en.md)

> ver 1.0.2 より新しい版で使えます。

Law Hierarchy では、ヘッダー・背景・Unity に重ねる画像・フォルダの画像に、カスタムシェーダー（「効果を付与 → カスタム」）を重ねられます。
このページは、そのシェーダーを AI（ChatGPT・Claude・Gemini など）に作ってもらうための手引きです。
下の「AI に渡す指示書」をそのままコピーして、最後に作りたい見た目を書き足して渡してください。

## 使い方の流れ

1. 下の「AI に渡す指示書」をコピーして AI に貼り、最後の行に作りたい見た目を書く
2. 返ってきたコードを、`Assets` の中の **`Editor` という名前のフォルダ** に `.shader` として保存する（例：`Assets/MyShaders/Editor/MyGlow.shader`）
   - `Editor` フォルダに置くと、アバターやワールドのアップロードに含まれません
3. Law Hierarchy の設定で、画像の欄で「効果を付与 → カスタム」を選び、シェーダー（またはそのシェーダーで作ったマテリアル）を入れる
4. 色や強さを変えたいときは、マテリアルを作ってインスペクターで調整する。マテリアルの値はそのまま反映されます（「効果を付与」の行の鉛筆ボタンで、そのマテリアルを開けます）

## ツールとつなぐ変数

Law Hierarchy は、シェーダーに次の名前の値があれば、自動で値を入れます。
名前は一字一句同じにして、**`Properties` と `CGPROGRAM` の中の両方に書いてください**。`Properties` に書いていない値には入りません。

| 名前 | Properties に書く行 | CGPROGRAM に書く行 | 入る値 |
|---|---|---|---|
| `_MainTex` | `_MainTex ("Base", 2D) = "black" {}` | `sampler2D _MainTex;` | 下地の画像（GIF なら今のコマ）。下地がないときは透明 |
| `_LawTime` | `_LawTime ("Time", Float) = 0` | `float _LawTime;` | 経過秒数。動かすときに使う |
| `_LawSize` | `_LawSize ("Size", Vector) = (256, 256, 0.0039, 0.0039)` | `float4 _LawSize;` | (幅px, 高さpx, 1/幅, 1/高さ) |
| `_LawStrength` | `_LawStrength ("Strength", Range(0, 1)) = 1` | `float _LawStrength;` | 「効果を付与」の行の ％（0〜1） |

### ％で強さを変える（`_LawStrength`）

`_LawStrength` を書くと、「効果を付与」の行に ％ が出て、左右にドラッグして強さを変えられます。効果の量に掛けて使います。

```hlsl
float4 baseCol = tex2D(_MainTex, i.uv);   // 下地
float3 fx = /* 効果をかけた色 */;
float3 col = lerp(baseCol.rgb, fx, _LawStrength);   // 0% で下地のまま、100% で効果いっぱい
```

光を足すタイプの効果なら、足す量に掛けても同じです：`col += glow * _LawStrength;`

- マテリアルのインスペクターで `_LawStrength` を変えても、％ の値が使われます

### `_LawStrength` がないとき

`_LawStrength` がないシェーダーでも、％ に**マテリアルの値を 1 つ割り当てられます**。

1. ％（薄く「－ %」と出ています）をクリックする
2. 出てきた一覧から、％ で動かしたい値（Range か Float）を選ぶ
3. 割り当てたあとは、％ を右クリックすると選び直せます。「割り当てをやめる」で外せます

- Range の値は、その範囲（最小〜最大）に合わせて動きます。Float の値は 0〜1 で動きます
- 割り当てた値は、マテリアルのインスペクターの値より ％ が優先されます。シェーダー欄の下に「％ → 値の名前」と出ます
- 割り当ては、ヘッダー・背景・フォルダなど、場所ごとに保存されます。Ctrl+Z で戻せます
- 自分で足した値（色・速さなど）は、マテリアルのインスペクターで変えた値がそのまま使われます

## AI に渡す指示書

````text
Unity 2022.3（ビルトインレンダーパイプライン）用の、エディタの画面に描く 2D シェーダーを 1 つ書いてください。
これは Unity エディタ拡張「Law Hierarchy」の画像に重ねる「効果」用で、ゲームの中では使いません。

【描かれ方】
- ツールが RenderTexture に、枠いっぱいの四角を 1 枚だけ描きます（Graphics.Blit で Pass 0 を 1 回）
- UV は 0〜1 で、上下の向きは下地の画像と同じです（自分で反転しない）。カメラ・ライト・深度・メッシュの法線は使えません
- 描く前に RenderTexture は透明（0,0,0,0）でクリアされます
- 1 秒に最大 24 回描き直されます。エディタの画面なので、重い処理（多いループ・何十回ものテクスチャ読み）は避けてください

【ツールが自動で入れる値（Properties に書いておくと値が入ります）】
- _MainTex（2D）：下地の画像。GIF のときは今のコマ。下地がないときは透明（0,0,0,0）。Properties の既定は "black" にする
- _LawTime（Float）：経過秒数。動かすときは Unity の _Time ではなく必ずこれを使う（エディタの画面では _Time がなめらかに進まないため）。軽量モードや Unity が裏にあるときは止まり、同じ値のままになる
- _LawSize（Vector）：(幅px, 高さpx, 1/幅, 1/高さ)。にじみやずらしの幅をピクセルで決めるときに使う
- _LawStrength（Float）：「効果を付与」の行の ％ の値（0〜1）。効果の量に必ず掛ける（例：lerp(下地の色, 効果の色, _LawStrength)）。0 のときは下地の画像そのままになるようにする
- これらの値は名前を変えず、Properties と CGPROGRAM の両方に書く（Properties にないと値が入らない）

【守ること】
- Shader "Law Hierarchy Effect/<名前>" という名前にする
- SubShader の中は Pass 1 つだけ。GrabPass・複数パス・Surface Shader・Shader Graph は使わない
- Pass には Cull Off / ZWrite Off / ZTest Always / Blend Off を書く
  （透明なところへ描くので、Blend SrcAlpha OneMinusSrcAlpha にすると透明度がおかしくなります）
- CGPROGRAM と UnityCG.cginc を使った vertex / fragment シェーダーにする
- 返す色はアルファ付き（straight alpha）。下地の画像を使うときは、下地の色とアルファを元にして効果を足す
- 調整できる値（色・速さ・大きさなど）は Properties に出し、[Header] や Range で分かりやすくする
- 既定値のままでも見た目が分かるようにする
- コードの先頭に、何をするシェーダーかを 1 行で書く

【作ってほしい見た目】
（ここに書く。例：下地の画像のふちを紫色にぼんやり光らせて、ゆっくり明るさを波打たせる）
````

## 雛形（最小のシェーダー）

AI に頼まずに自分で書くときは、これを元にしてください。下地の画像を表示して、明るさをゆっくり波打たせるだけのものです。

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

## サンプル：Gaming Rainbow

もう少し作り込んだ例です。作るときの手がかりにしてください。
ファイル：[samples/GamingRainbow.shader](samples/GamingRainbow.shader)

- 虹色が斜めに流れて、下地の画像の色を塗り替えます
- 白い光の帯が、数秒ごとに横切ります
- 下地の画像のふちが、虹色に光ります
- 「Fill Empty」を上げると、下地の透明なところも虹で埋まります（下地なしの背景にも使えます）

中で使っている工夫：

| やっていること | どこを見るか |
|---|---|
| 縦横比をそろえて、縞が伸びないようにする | `_LawSize.x * _LawSize.w`（幅 ÷ 高さ） |
| 時間で色を流す | `Hue(along * _Scale - _LawTime * _Speed)` |
| 光の帯を一定の間隔で通す | `frac(_LawTime / _ShineEvery)` |
| ふちを見つける | 上下左右に `_LawSize.zw * _EdgeWidth`（ピクセル幅）ずらして、`_MainTex` のアルファを比べる |
| ％ に合わせる | 塗り替え・ふち・帯の量に、それぞれ `_LawStrength` を掛ける |
| 下地のアルファを生かす | 返すアルファは `max(下地のアルファ, ふちの光)`。下地の透明なところは透明のまま |

## うまくいかないとき

| 症状 | 見るところ |
|---|---|
| ピンク色になる | シェーダーにエラーがある。Project でシェーダーを選んで、インスペクターのエラーを AI に貼って直してもらう |
| 何も出ない | Pass が 1 つか、`Blend Off` になっているか、返すアルファが 0 になっていないか |
| ふちが黒っぽい・透明度がおかしい | `Blend SrcAlpha OneMinusSrcAlpha` になっていないか（`Blend Off` にする） |
| 動かない | `_Time` を使っていないか（`_LawTime` にする）。Properties に `_LawTime` があるか |
| 画面が重い | ループやテクスチャを読む回数を減らす。ぼかしは少ない回数で |
| 上下が逆 | uv はそのまま使う（ツール側で下地と同じ向きにそろえています）。`1 - i.uv.y` にしていないか |
| ％ が効かない | Properties と CGPROGRAM の両方に `_LawStrength` があり、効果の量に掛けているか。ないときは ％ をクリックして値を割り当てる |
| 赤い注意が出て効果がかからない | シェーダーにエラーがあるか、この環境で使えない。注意が出ている間は下地の画像だけが表示されます |

## AI への頼み方の例

- 「下地の画像のふちを、水色でネオンのように光らせて。光は呼吸するようにゆっくり強弱をつけて」
- 「下地の画像の上を、斜めに白い光の帯がゆっくり横切るようにして」
- 「下地はそのままで、小さな星がランダムな場所でまたたくようにして」
- 「下地の画像は使わずに、紫と青のオーロラがゆっくり流れる背景にして」
