Shader "Unlit/WaterColor"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _BaseColor ("BaseColor", Color) = (1,1,1,1)
        _Roughness ("Roughness", Range(0,1)) = 0.07
        _PreIntegratedGFTexture ("EnvBRDFTexture", 2D) = "white" {}
        _TestColor ("TestColor", Color) = (1,1,1,1)
        
        [Space(10)]
        [Header(Distance)]
        _DistanceX ("DistanceX", Float) = 0
        _DistanceY ("DistanceY", Float) = 0
        _Theta ("Theta", Range(0,90)) = 0
        _DistanceScale ("DistanceScale", Float) = 1
        
        [Space(10)]
        [Header(Shoreline)]
        _CoastlineScattringDistance ("CoastlineScattringDistance", Float) = 2000
        _CoastlineScattringHeight ("CoastlineScattringHeight", Float) = 200
        
        [Space(10)]
        [Header(ScatteringColor)]
        _SurfaceScattering0 ("SurfaceScattering0", Color) = (0.1, 0.22, 0.3, 0.0001)
        _SurfaceScatteringShoreline ("SurfaceScatteringShoreline", Color) = (0.7, 0.8, 0.3, 0.0002)
        _FoamScatteringScale ("FoamScatteringScale", Float) = 4.0
        _SurfaceAbsorption0 ("SurfaceAbsorption0", Vector) = (60, 130, 350, 12)
        _SurfaceAbsorptionShoreline ("SurfaceAbsorptionShoreline", Vector) = (333, 270, 200, 16)
        _PhaseGDeepSunHigh ("PhaseGDeepSunHigh", Float) = 0.4
        _PhaseGDeepSunLow ("PhaseGDeepSunLow", FLoat) = 0.6
        _ScatteringScale ("ScatteringScale", Range(0.001,10)) = 1
        _WaterBehindScale ("WaterBehindScale", Range(1, 10)) = 1
        
        [Space(10)]
        [Header(WatetVolumeLighting)]
        _DistancePixelToWaterTopStrength ("DistancePixelToWaterTopStrength(水下画面第一次散射衰减深度控制)", Range(0.001,2000)) = 1
        _BehindWaterDepthStrength ("BehindWaterDepthStrength(ShoreLine深度控制)", Range(0.001,20)) = 1
        _VolumeDepthStrength ("VolumeDepthStrength(统一散射衰减深度控制)", Range(0.001, 2000)) = 1
        
        [Space(10)]
        [Header(Depth)]
        _DepthScale ("DepthScale(Opacity)", Range(0.001,1)) = 0.1
        
        [Spaece(10)]
        [Header(Specular)]
        _WaterDepthUpwardBlend ("WaterDepthUpwardBlend", Range(0.01,5)) = 1
        _WaterShallowBlend ("WaterShallowBlend", Range(0.01,5)) = 1
        _WaterSpecularHorizonOffset ("WaterSpecularHorizonOffset", Float) = 10
        _WaterSpecularHorizonDistance ("WaterSpecularHorizonDistance", Float) = 100000
        _WaterSpecular ("Bias,Scale,Power,Horizon", Vector) = (0.07,1,5,0)
        _SurfaceOverlayAlpha ("SurfaceOverlayAlpha", Range(0.001, 1)) = 0.2
        
        [Space(10)]
        [Header(Refraction)]
        _WaterRefractionDistanceScale ("WaterRefractionDistanceScale", Float) = 4000
        _WaterRefractionDistanceOffset ("WaterRefractionDistanceOffset", Float) = 0
        _WaterRefractionNear ("WaterRefractionNear", Range(1,1.3)) = 1.1
        _WaterRefractionFar ("WaterRefractionFar", Range(1,1.2)) = 1.04
        _WaterRefractionDepthBias ("WaterRefractionDepthBias", Range(0,20)) = 0
        _WaterRefractionUVStrength ("WaterRefractionUVStrength", Range(0,1)) = 1
        
        [Space(10)]
        [Header(ScatteredLuminance)]
        _ScatteredLuminanceStrength ("ScatteredLuminanceStrength(散射系数强度)", Range(1,1000)) = 1
        _AbsorptionLuminanceStrength ("AbsorptionLuminanceStrength(吸收系数强度)", Range(1,1000)) = 1
        
        [Space(10)]
        [Header(SSR)]
        _EnvSSRBlend ("EnvSSRBlend", Range(0,1)) = 0.5
        _EnvSSRStrength ("EnvSSRStrength", Range(0,1)) = 1
        _EnvRefractionStrength ("EnvRefractionStrength", Range(0,2)) = 0.35
        _EnvSSRDepthScale ("EnvSSRDepthScale", Range(0.01,10)) = 1
        _SSRTexture ("SSRTexture", 2D) = "black" {}
        
        [Space(10)]
        [Header(Wave)]
        _WaveMainTex ("WaveTexture", 3D) = "white" {}
        _TimeSpeed ("TimeSpeed", Range(0,2)) = 1
        _WaveTextureHeight ("WaveTextureHeight", Float) = 300
        _WaveTextureChoppiness ("WaveTextureChoppiness", Range(-1,1)) = 0.5
        _WaveTextureOffsetZ ("WaveTextureZ", Float) = 0
        _WaveTextureDecodeHeight ("WaveTextureDecodeHeight", Float) = 26.6666
        _WaveTextureDecodeNormal ("WaveTextureDecodeNormal", Float) = 1.0
        _WaveTextureScaleX ("WaveTextureScaleX", Float) = 0.000125
        _WaveTextureScaleY ("WaveTextureScaleY", FLoat) = 0.000125
        [Space(10)]
        _OffsetStrength ("OffsetStrength", Range(0,10)) = 1
        _WaveNormalStrength ("WaveNormalStrength", Range(0,1)) = 1
        _WaveTextureFoamOffset ("WaveTextureFoamOffset", Range(-3,3)) = -0.5
        _WaveTextureFoamScale ("WaveTextureFoamScale", Range(1,5)) = 2.79
        
        [Space(10)]
        [Header(Coastline)]
        [Toggle] _IsNeedCoastlineWave ("IsNeedCoastlineWave", Float) = 0
        _WaveProfileOffsetStrength ("WaveProfileOffsetStrength", Range(0.01,2)) = 1
        _WaveProfileWidth ("WaveProfileWidth", FLoat) = 500
        _WaveProfileDistance ("WaveProfileDistance", Float) = 2.25
        _WaveProfileSpeed ("WaveProfileSpeed", Range(0.1, 3)) = 0.9
        _WaveProfileAnimationSpeed ("WaveProfileAnimationSpeed", Range(0.1, 3)) = 0.75
        
        _NoiseTexture ("NoiseTexture", 2D) = "white" {}
        _NoiseTime ("NoiseTIme", Range(0,1)) = 0.7
        _NoiseScale ("NoiseScale", Range(0,5)) = 0.2419
        _NoiseMapSampleScale ("NoiseMapSampleScale", Range(1, 1000)) = 1
        
        _TimeOffset ("TimeOffset", Float) = 0
        _WorldOffset ("worldOffset", Vector) = (0,0,0,0)
        [Toggle] _IsNeedNoise ("NoiseSwitch", FLoat) = 0
        [Toggle] _IsNeedTime ("Time offset", Float) = 1
        
        _WaveProfileMap ("WaveProfileMap", 2D) = "white" {}
        _WaveTimeStrength ("WaveTimeStrength", Range(0,2)) = 0.1
        _IsNeedDetail ("UseWaveDetail_V" , Range(0,2)) = 0
        _WaveGroundPrediction ("WaveGroundPrediction", Float) = 200
        _WaveOffsetStrength ("WaveOffsetStrength", Range(0,1)) = 0.1
        
        [Space(10)]
        _WaveSinStrength ("WaveSinStrength", Range(0,50)) = 1
        _WaveCosStrength ("WaveCosStrength", Range(0,50)) = 1
        _WaveSinFrequency ("WaveSinFrequency", Range(0.1,5)) = 1
        _WaveCosFrequency ("WaveCosFrequency", Range(0.1,5)) = 1
        
        [Space(10)]
        _WaveDetailSinStrength ("WaveDetailSinStrength", Range(0.1,30)) = 1
        _WaveDetailCosStrength ("WaveDetailCosStrength", Range(0.1,30)) = 1
        _WaveDetailSinFrequency ("WaveDetailSinFrequency", Range(0.1,5)) = 1
        _WaveDetailCosFrequency ("WaveDetailCosFrequency", Range(0.1,5)) = 1
        
        [Space(10)]
        _CoastlineNormalRange ("CoastlineNormalRange", Float) = 8
        _OffsetDxStrengthTWeak ("TWeakNormalDx", Range(0.1,5)) = 1
        _OffsetDyStrengthTWeak ("TWeakNormalDy", Range(0.1,5)) = 1
        _CoastlineNormalStrength ("CoastlineNormalStrength", Range(0,1)) = 1
        
        [Space(10)]
        _WaveForwardTweak ("TweakForwardLength", Range(1,2)) = 1
        
        [Space(20)]
        [Header(Blend)]
        _ShoreWaveWidth ("ShoreWaveWidth", Float) = 0
        _ShoreWaveScale ("ShoreWaveScale", Range(1,1000)) = 1
        
        [Space(20)]
        [Header(DetailWave)]
        [Toggle] _IsNeedDetailWave ("IsNeedDetailWave", Float) = 0
        _DetailWaveTimeSpeed ("DetailWaveTimeSpeed", Range(0,1)) = 0.05
        _DetailWaveTexture ("DetailWaveTexture", 2D) = "white" {}
        _DetailWaveTextureSampleScale ("DetailWaveTextureSampleScale", Range(1,1000)) = 1
        _DetailWaveTextureUVScale ("DetailWaveTextureUVScale", Range(0.01,300)) = 1
        _DetailWaveTextureOffsetStrength ("DetailWaveTextureOffsetStrength", Range(0.01,10)) = 1
        _DetailWaveNormalScale ("DetailWaveNormalScale", Range(0.01,1)) = 1
        _DetailWaveDerivateScale ("DetailWaveDerivateScale", Range(0.01,20)) = 1
        
        [Space(20)]
        [Header(FoamWave)]
        [Toggle] _IsNeedWaveFoam ("IsNeedWaveFoam", Float) = 0
        _WaveFoamColor ("WaveFoamColor", Color) = (0.5,0.5,0.5,1)
        _WaveFoamTexture ("WaveFoamTexture", 2D) = "white" {}
        _WaveFoamTimeSpeed ("WaveFoamTimeSpeed", Range(0,1)) = 0.05
        _WaveFoamTextureUVScale ("WaveFoamUVSampleScale", Range(0.01, 100)) = 5
        _WaveFoamTextureOffsetStrength ("WaveFoamTextureOffsetStrength", Range(0.01,10)) = 1
        _WaveFoamShallowOffset ("WaveFoamShallowOffset", Range(-1,1)) = 0.05
        _WaveFoamShallowScale ("WaveFoamShallowScale", Range(0.1,8)) = 1
        _WaveFoamShallowIntensity ("WaveFoamShallowIntensity", Range(0,10)) = 1
        _WaveFoamPow ("WaveFoampow", Range(0,5)) = 1
        _WaveFoamInstensity ("WaveFoamInstensity", Range(0,5)) = 1
        
        
        
    }
    SubShader
    {
        Tags { "RenderType"="Transparent" "Queue"="Transparent" }

        Pass
        {
            Cull Off
            HLSLPROGRAM

            #pragma vertex vert
            #pragma fragment frag
            #pragma target 5.0
            // #pragma multi_compile_instancing
            
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
            #include "MyOceanColorUtils.hlsl"
            #include "MyOceanWaveUtils.hlsl"
            #include "MyOceanFluxWaveUtils.hlsl"

            struct VertexInput
            {
                float4 vertex : POSITION;
                float3 normal : NORMAL;
                float4 tangent : TANGENT;
                float2 texcoord0 : TEXCOORD0;
                float2 staticLightmapUV : TEXCOORD1;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct VertexOutput
            {
                float4 pos : SV_POSITION;
                float2 uv0 : TEXCOORD0;
                float4 posWS : TEXCOORD1;
                float4 posCS : TEXCOORD2;
                float3 normalWS : TEXCOORD3;
                float3 normalWave : TEXCOORD4;
                float3 tangenWS : TEXCOORD5;
                float3 bitangenWS : TEXCOORD6;
                DECLARE_LIGHTMAP_OR_SH(staticLightmapUV, vertexSH, 7);
                float4 screenPos : TEXCOORD8;
                float3 posVS : TEXCOORD9;
                float3 posVSnoOffset : TEXCOORD10;
                float waveFoam : TEXCOORD11;
                float3 posWSnoOffset : TEXCOORD12;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            float3 _BaseColor;
            float _Roughness;
            float _DepthScale;
            float _SurfaceOverlayAlpha;
            float _WaterRefractionUVStrength;
            float _DistanceOffset;
            float3 _TestColor;

            // Scattering
            float4 _SurfaceScattering0;
            float4 _SurfaceScatteringShoreline;
            float _FoamScatteringScale;
            float _ScatteringScale;

            float _ScatteredLuminanceStrength;
            float _AbsorptionLuminanceStrength;

            // Absorption
            float4 _SurfaceAbsorption0;
            float4 _SurfaceAbsorptionShoreline;

            // PhaseG
            float _PhaseGDeepSunHigh;
            float _PhaseGDeepSunLow;

            // WaterBehind
            float _WaterBehindScale;
            
            // WaterVolumeLighting
            float _DistancePixelToWaterTopStrength;
            float _BehindWaterDepthStrength;
            float _VolumeDepthStrength;

            // EnvSSR
            float _EnvSSRBlend;
            float _EnvSSRStrength;
            float _EnvSSRDepthScale;
            float _EnvRefractionStrength;

            // SST
            TEXTURE2D(_SSRTexture);

            // Distance
            float _DistanceX;
            float _DistanceY;
            float _Theta;
            float _DistanceScale;

            // switch
            float _IsNeedCoastlineWave;
            float _DetailWaveTextureSampleScale;
            
            
            VertexOutput vert (VertexInput v)
            {
                // 实例化相关
                // UNITY_SETUP_INSTANCE_ID(v);
                VertexOutput o = (VertexOutput)0;
                // UNITY_TRANSFER_INSTANCE_ID(v, o);
                
                
                o.uv0 = v.texcoord0;
                o.pos = TransformObjectToHClip( v.vertex.xyz );
                o.posWS = mul(GetObjectToWorldMatrix(), v.vertex);
                o.posCS = TransformWorldToHClip(o.posWS.xyz);
                o.normalWS = TransformObjectToWorldNormal(v.normal);
                o.tangenWS = normalize( mul( GetObjectToWorldMatrix(), float4( v.tangent.xyz, 0.0 ) ).xyz );
                o.bitangenWS = normalize(cross(o.normalWS, o.tangenWS)*v.tangent.w * unity_WorldTransformParams.w);
                o.posVSnoOffset = TransformWorldToView(o.posWS);
                o.posWSnoOffset = o.posWS;

                // gi 部分
                // 环境光部分
                OUTPUT_LIGHTMAP_UV(v.staticLightmapUV, unity_LightmapST, o.staticLightmapUV); // light map没开启的时候，这是个空执行 没有调用变量，则不会出错
                OUTPUT_SH(o.normalWS.xyz, o.vertexSH);
                
                // 动画效果 wave
                float3 UVs = float3(o.posWS.x * _WaveTextureScaleX, o.posWS.z * _WaveTextureScaleY, _Time.y * _TimeSpeed); // 世界坐标采样 + 缩放影响
                float4 mainTex_var = tex3Dlod(_WaveMainTex, float4(UVs,0));

                float3 normal, offset;
                float waveFoam;
                WaveSampleDecode(mainTex_var, normal, offset, waveFoam);
                o.waveFoam = waveFoam;

                offset = float3(offset.x, offset.z, offset.y);
                
                // 动画效果 coastline
                // distance
                float origin_x = o.posWSnoOffset.z - _DistanceY;
                float origin_y = o.posWSnoOffset.x - _DistanceX;
                float2 origin = float2(_DistanceX, _DistanceY);
                float theta = _Theta/180 * PI;
                float2 originNormalDir = float2(cos(theta), sin(theta)) ;

                float distanceToOri = dot(originNormalDir, o.posWSnoOffset.xz)  - dot(origin, originNormalDir);
                float sdf_distance = distanceToOri * _DistanceScale;

                // 获取海岸和内海blend
                float blendMask = saturate((sdf_distance + _ShoreWaveWidth) / _ShoreWaveScale);
                
                float2 sdf_dir = -originNormalDir;
                Coastline coastline;
                coastline.distance = sdf_distance;
                coastline.direction = sdf_dir;
                
                // 得到profileUV
                float2 profileUV = GetProfileUV(o.posWSnoOffset, coastline);
                // 得到偏移 + foam
                float coastlineFoam;
                float2 forwardUpward = SampleProfileMap(profileUV, coastlineFoam);
                float3 profile_offset = GetFluxOffset(forwardUpward, coastline);
                
                // 计算偏移
                o.posWS.xyz += lerp(lerp( offset * _OffsetStrength, profile_offset * _WaveProfileOffsetStrength, _IsNeedCoastlineWave), offset * _OffsetStrength, blendMask);
                o.waveFoam = lerp(lerp(waveFoam, coastlineFoam, _IsNeedCoastlineWave), waveFoam, blendMask);
            
                
                o.pos = TransformWorldToHClip(o.posWS);
                o.posCS = TransformWorldToHClip(o.posWS.xyz);
                o.posVS = TransformWorldToView(o.posWS);
                o.normalWave = normal;

                // 屏幕空间
                o.screenPos = ComputeScreenPos(o.pos);
                
                return o;
            }

            void frag(VertexOutput i , out float4 finalColor : SV_Target0)
            {
                
                float3 color = 0;

                // distance
                float sdf_distance = 0;
                float origin_x = i.posWSnoOffset.z - _DistanceY;
                float origin_y = i.posWSnoOffset.x - _DistanceX;
                float2 origin = float2(_DistanceX, _DistanceY);
                float theta = _Theta/180 * PI;
                float2 originNormalDir = float2(cos(theta), sin(theta)) ;

                float distanceToOri = dot(originNormalDir, i.posWSnoOffset.xz)  - dot(origin, originNormalDir);
                sdf_distance = distanceToOri * _DistanceScale;

                float2 sdf_dir = -originNormalDir;

                // 获取海岸和内海blend
                float blendMask = saturate((sdf_distance + _ShoreWaveWidth) / _ShoreWaveScale);

                // coastline wave Normal START
                Coastline coastline;
                coastline.distance = sdf_distance;
                coastline.direction = sdf_dir;

                // 得到profileUV
                float2 profileUV = GetProfileUV(i.posWSnoOffset, coastline);
                // 采样profile map
                float t;
                float2 forwardUpward = SampleProfileMap(profileUV,t);
                float3 offset = GetFluxOffset(forwardUpward, coastline);

                // 得到两次偏移后法向
                float2 normalOffset_dx = float2(_CoastlineNormalRange, 0);
                float2 normalOffset_dy = float2(0, _CoastlineNormalRange);
                Coastline coastline_dx = GetOffsetCoastline(normalOffset_dx, coastline);
                Coastline coastline_dy = GetOffsetCoastline(normalOffset_dy, coastline);

                float2 profileUV_dx = GetProfileUV(i.posWSnoOffset + float3(_CoastlineNormalRange,0,0), coastline_dx);
                float2 profileUV_dy = GetProfileUV(i.posWSnoOffset + float3(0,0,_CoastlineNormalRange), coastline_dy);
                
                float2 forwardUpward_dx = SampleProfileMap(profileUV_dx,t);
                float2 forwardUpward_dy = SampleProfileMap(profileUV_dy,t);

                float3 offset_dx = GetFluxOffset(forwardUpward_dx, coastline_dx) + float3(_CoastlineNormalRange,0,0);
                float3 offset_dy = GetFluxOffset(forwardUpward_dy, coastline_dy) + float3(0,0,_CoastlineNormalRange);
                float3 coastlineNormal = -TriangleNormal( offset 
                    , offset_dx 
                    , offset_dy ) ;

                
                // 获取光照部分
                float3 mainLightColor = _MainLightColor;
                float mainLightIntensity = max(0.001, (0.299 * mainLightColor.r + 0.587 * mainLightColor.g + 0.114 * mainLightColor.b));
                mainLightColor = mainLightColor / mainLightIntensity;
                float3 mainLightDir = _MainLightPosition;

                // 更新法向
                // Detail Wave 法向
                float3 detailWaveWeight;
                float2 uv1, uv2, uv3;
                AdvectUV3_DetailWave(i.posWSnoOffset.xz, detailWaveWeight, uv1, uv2, uv3);
                
                float3 detailWaveColor1 = SAMPLE_TEXTURE2D(_DetailWaveTexture, sampler_LinearRepeat, uv1);
                float3 detailWaveColor2 = SAMPLE_TEXTURE2D(_DetailWaveTexture, sampler_LinearRepeat, uv2);
                float3 detailWaveColor3 = SAMPLE_TEXTURE2D(_DetailWaveTexture, sampler_LinearRepeat, uv3);

                float2 derivate_1 = CalculateDerivate(detailWaveColor1);
                float2 derivate_2 = CalculateDerivate(detailWaveColor2);
                float2 derivate_3 = CalculateDerivate(detailWaveColor3);
                float2 detailDerivate = derivate_1 * detailWaveWeight.x + derivate_2 * detailWaveWeight.y + derivate_3 * detailWaveWeight.z;
                
                float3 derivateNormal = DerivateConvertNormal(i.normalWave, detailDerivate);
                float3 normalMapVar = lerp(i.normalWave, derivateNormal, _IsNeedDetailWave);
                
                // Normal
                float3x3 tangentTransform = float3x3( i.tangenWS, i.bitangenWS, i.normalWS); // TBN矩阵
                float3 normalWS = normalize(mul(normalMapVar, tangentTransform));
                float3 normalWSCoastline = lerp(normalWS ,coastlineNormal, _CoastlineNormalStrength);
                normalWS = lerp( lerp( normalWS, normalWSCoastline, _IsNeedCoastlineWave), normalWS, blendMask);

                // 深度获取
                float screenDepth = SAMPLE_TEXTURE2D(_CameraDepthTexture, sampler_CameraDepthTexture, i.screenPos.xy / i.screenPos.w); 
                float screenDepthView = LinearEyeDepth(screenDepth, _ZBufferParams);
                float viewDepth = -i.posVS.z;

                float depthDiff = screenDepthView - viewDepth;
                float depthDistance = depthDiff;
                depthDiff *= _DepthScale;

                // 角度
                float3 viewDir = normalize(_WorldSpaceCameraPos.xyz-i.posWS.xyz);
                float3 halfDir = normalize(viewDir + mainLightDir);
                BxDFContext brdfContext;
                brdfContext.NoL = max(0, dot(normalWS, mainLightDir));
                brdfContext.NoH = max(0, dot(normalWS, halfDir));
                brdfContext.NoV = max(0, dot(normalWS, viewDir));
                brdfContext.VoH = max(0, dot(halfDir, viewDir));
                
                // Specular
                float translucent = saturate(GetSpecularTranslucent(depthDiff, viewDir));
                float specularHorAndFre = SpecularHorizonAndFresnel(_WorldSpaceCameraPos, brdfContext.NoV);
                float specular = min(normalWS.y, translucent * specularHorAndFre);

                // Opacity
                float opacity = translucent * _SurfaceOverlayAlpha;
                float WaterVisibility = 1 - opacity;
                
                // Foam
                float waveFoam = (i.waveFoam + _WaveTextureFoamOffset) * _WaveTextureFoamScale;
                waveFoam = saturate(waveFoam);
                
                // Detail Wave BaseColor
                float3 waveFoamWeight;
                float2 uv1Foam, uv2Foam, uv3Foam;
                AdvectUV3_WaveFoam(i.posWSnoOffset.xz, waveFoamWeight, uv1Foam, uv2Foam, uv3Foam);
                float4 waveFoamColor1 = SAMPLE_TEXTURE2D(_WaveFoamTexture, sampler_LinearRepeat, uv1Foam);
                float4 waveFoamColor2 = SAMPLE_TEXTURE2D(_WaveFoamTexture, sampler_LinearRepeat, uv2Foam);
                float4 waveFoamColor3 = SAMPLE_TEXTURE2D(_WaveFoamTexture, sampler_LinearRepeat, uv3Foam);
                float4 waveFoamColor = waveFoamColor1 * waveFoamWeight.x + waveFoamColor2 * waveFoamWeight.y + waveFoamColor3 * waveFoamWeight.z;
                float waveFoamSoft = waveFoamColor.b;
                float waveFoamHeight = waveFoamColor.a;
                
                float foamHeightAffect = waveFoamHeight * saturate( + waveFoam) * 1.6;
                float foamSoftAffect = waveFoamSoft * saturate( + waveFoam);

                float foamOpacity = saturate(max(saturate(foamHeightAffect), saturate(foamSoftAffect)));
                foamOpacity = saturate(pow(foamOpacity, _WaveFoamPow) * _WaveFoamInstensity );
                float3 foamBaseColor = _WaveFoamColor;

                float3 baseColor;
                float newOpacity;
                FluidFoamCombineTraslucent(foamBaseColor, foamOpacity, _BaseColor, opacity, baseColor, newOpacity);
                float4 waveFoamShallow = SAMPLE_TEXTURE2D(_WaveFoamTexture, sampler_LinearRepeat, i.posWSnoOffset.xz /_WaveFoamTextureUVScale + normalWS.xz * 0.3 );
                float foamShallow = FluidFoamShallow(waveFoamShallow.a, depthDistance);
                float foamShallowMask = saturate((1-foamShallow) * _WaveFoamShallowIntensity);
                
                // 泡沫
                color += lerp(0, foamBaseColor * foamOpacity * 0.5, _IsNeedWaveFoam); // 正常泡沫
                color += lerp(0, pow(waveFoamShallow.a, _WaveFoamPow) * foamShallowMask * foamBaseColor, _IsNeedWaveFoam); // 岸边泡沫
                
                _BaseColor = lerp(_BaseColor, baseColor, _IsNeedWaveFoam);
                opacity = lerp(opacity, newOpacity, _IsNeedWaveFoam);
                _Roughness = lerp(_Roughness, 0.2, foamOpacity);
                specular = lerp(specular, 0.13, foamOpacity);
                
                // F0
                float3 F0 = _BaseColor; // 金属度恒1 不要漫反射

                // 粗糙度
                float roughness = _Roughness;

                // GI + envBRDF
                float3 bakedGI = GetEnvSH(i.vertexSH, i.normalWS);
                float3 envBRDF = EnvBRDF(F0, roughness, brdfContext.NoV);

                
                
                // 第一个大板块 主光源ggx高光 START
                float3 mainLightSpecularColor = mainLightColor * brdfContext.NoL * SpecularGGX(roughness, F0, brdfContext, brdfContext.NoL);
                color += mainLightSpecularColor;

                float3 ggxColor = SpecularGGX(roughness, F0, brdfContext, brdfContext.NoL); 
                float NoL = saturate(dot(normalWS, mainLightDir));

                // 第一大板块结束
                
                // 第二个大板块 水下折射散射 START

                // Detail Wave Opacity
                
                // Refraction
                float distance = length(i.posWS - _WorldSpaceCameraPos);
                float refraction = GetRefraction(length(distance), normalWS);

                // Shoreline
                float shoreline = GetShoreline(sdf_distance, (screenDepthView + i.posVSnoOffset.z) * _BehindWaterDepthStrength);
                shoreline = 1 - shoreline;
                
                // 四个前置参数获取
                // Scattering
                float3 scatteringColor = lerp( _SurfaceScattering0.xyz * 0.02 * _ScatteredLuminanceStrength, _SurfaceScatteringShoreline.xyz * 0.01 * _ScatteredLuminanceStrength, saturate(shoreline * shoreline));
                float3 foamScattering = scatteringColor * _FoamScatteringScale;
                float3 scattering = scatteringColor + foamScattering * waveFoam * min((shoreline+1/depthDiff) * 5, 1);
                scattering *= _ScatteringScale;
                scattering = -log(scattering);

                // Absorption
                float3 absorptionColor = lerp(10 * _AbsorptionLuminanceStrength  / (_SurfaceAbsorption0.xyz * _SurfaceAbsorption0.w), 10 * _AbsorptionLuminanceStrength/ (_SurfaceAbsorptionShoreline.xyz * _SurfaceAbsorptionShoreline.w) , shoreline);

                
                // PhaseG
                float phaseG = lerp(_PhaseGDeepSunLow, _PhaseGDeepSunHigh, saturate(mainLightDir.y));
                phaseG = clamp(phaseG, -1, 1);

                // waterBehind
                float3 waterBehind = float3(0.7,0.6,0.5) * 0.9;
                waterBehind = lerp(1, max(0, waterBehind), saturate(depthDistance * 0.02f));
                waterBehind *= _WaterBehindScale;
                
                // IOR
                float iorWater = DielectricF0ToIor(DielectricSpecularToF0(specular)); 
                     
                // DistortionUV
                float2 UVDistortion = GetViewportUVDistortion(normalWS, i.normalWS, refraction);
                // PostProcessUVDistortion(depthDistance, UVDistortion);
                UVDistortion *= saturate((depthDistance) * 1.0 / 70.0f);
                float2 DistortedUV = i.screenPos.xy / i.screenPos.w + UVDistortion * _WaterRefractionUVStrength;

                float4 SceneDeviceZ4 = GATHER_TEXTURE2D(_CameraDepthTexture, sampler_CameraDepthTexture, DistortedUV);
                float4 SceneDepth4 = float4(LinearEyeDepth(SceneDeviceZ4.x, _ZBufferParams), LinearEyeDepth(SceneDeviceZ4.y, _ZBufferParams), LinearEyeDepth(SceneDeviceZ4.z, _ZBufferParams), LinearEyeDepth(SceneDeviceZ4.w, _ZBufferParams));

                if(any(SceneDepth4 < viewDepth))
                {
                    DistortedUV = i.screenPos.xy / i.screenPos.w;
                }

                // 水下volume颜色计算
                // absorptionColor = 0;
                float3 ExtinctionCoeff = scattering + absorptionColor;
                float IorFrom = 1.0f; 
                float relativeIOR = IorFrom / iorWater;
                float3 UnderWaterRayDir = 0;
                float DirLightPhaseValue = 0.0f; 
                if (WaterRefract(viewDir, normalWS, relativeIOR, UnderWaterRayDir))
                {
                    DirLightPhaseValue = SchlickPhase(phaseG, dot(-mainLightDir, UnderWaterRayDir));
                }

                // 获取 三个光源能量 + 各自对应应该有的衰减
                float3 BehindWaterSceneWorldPos = ComputeWorldSpacePosition(i.screenPos.xy / i.screenPos.w, screenDepth, UNITY_MATRIX_I_VP);
                float DistanceFromScenePixelToWaterTop = max(0.0, i.posWS.y - BehindWaterSceneWorldPos.y);
                float3 MeanTransmittanceToLightSources = exp(-DistanceFromScenePixelToWaterTop * ExtinctionCoeff / _DistancePixelToWaterTopStrength);
                float3 BehindWaterSceneLuminance = SAMPLE_TEXTURE2D(_CameraOpaqueTexture, sampler_CameraOpaqueTexture, DistortedUV).rgb;
                BehindWaterSceneLuminance = MeanTransmittanceToLightSources * BehindWaterSceneLuminance;
                float3 SunScattLuminance = DirLightPhaseValue * mainLightColor * mainLightIntensity;
                float3 AmbScattLuminance = IsotropicPhase() * bakedGI;

                // 水下统一散射衰减
                float3 OpticalDepth = ExtinctionCoeff * depthDistance / _VolumeDepthStrength;
                float3 Transmittance = exp(-OpticalDepth); // 核心衰减函数，物理意义：穿过多少距离后，还剩下多少能量
                float3 IncomingLuminance = (AmbScattLuminance + SunScattLuminance );
                float3 SafeScatteringAmount = saturate(scattering * (1.0f - Transmittance) / max(ExtinctionCoeff, 1e-5)); // 太阳光 环境光的衰减
                // SafeScatteringAmount = (1.0f - Transmittance) ;
                float3 ScatteredLuminance = IncomingLuminance * SafeScatteringAmount; // 太阳光 环境光的散射能量计算结果
                ScatteredLuminance *= (1 - envBRDF); // 作用反射能量分配

                BehindWaterSceneLuminance = Transmittance * BehindWaterSceneLuminance * waterBehind ; // 水下画面部分光源 作用散射衰减 + 水下色度影响
                
                float3 waterVolumeColor = WaterVisibility * (ScatteredLuminance + BehindWaterSceneLuminance);
                color += waterVolumeColor;

                // 第三弹板块 环境光 SSR高光反射部分 START
                float mip_level = ComputeReflectionCaptureMipFromRoughness(roughness, 4);
                float3 R = reflect(-viewDir, normalWS);
                float3 reflectNormalWS = lerp( i.normalWS, normalWS, step(0, R.y));
                R = reflect(-viewDir, reflectNormalWS);
                // R.y = max(0.01,R.y);
                
                float3 skyLight = SAMPLE_TEXTURECUBE_LOD(unity_SpecCube0,samplerunity_SpecCube0,R,mip_level);
                float3 SSRColor = SAMPLE_TEXTURE2D(_SSRTexture, sampler_LinearClamp, DistortedUV);
                float3 envSSRColor = lerp(skyLight, SSRColor, _EnvSSRBlend) * envBRDF * saturate(depthDistance * _EnvSSRDepthScale * 0.02);

                color = envSSRColor * _EnvSSRStrength + color * _EnvRefractionStrength;
                
                finalColor = float4(color ,1);
                
                // 三大板块测试
                // finalColor = float4(mainLightSpecularColor,1);
                // finalColor = float4(waterVolumeColor,1);
                // finalColor = float4(envSSRColor,1);

                finalColor = float4(sdf_distance.xxx,1);
            }
            
            
            ENDHLSL
        }
    }
}
