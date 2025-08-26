
// #include <UnityStandardBRDF.cginc>

// const static float PI = 3.1415926535897932f;

TEXTURE2D(_PreIntegratedGFTexture);

TEXTURE2D(_CameraOpaqueTexture);  
SAMPLER(sampler_CameraOpaqueTexture);

TEXTURE2D(_DetailWaveTexture);

// specular
float _WaterDepthUpwardBlend;
float _WaterShallowBlend;
float _WaterSpecularHorizonOffset;
float _WaterSpecularHorizonDistance;
float4 _WaterSpecular;

// refraction
float _WaterRefractionDistanceScale;
float _WaterRefractionDistanceOffset;
float _WaterRefractionNear;
float _WaterRefractionFar;
float _WaterRefractionDepthBias;

// shoreline
float _CoastlineScattringDistance;
float _CoastlineScattringHeight;

// Detail Wave
float _DetailWaveTextureUVScale;
float _DetailWaveTextureOffsetStrength;
float _DetailWaveNormalScale;
float _DerivateScale;
float _IsNeedDetailWave;
float _DetailWaveDerivateScale;
float _DetailWaveTimeSpeed;

// Foam
float4 _WaveFoamColor;
TEXTURE2D(_WaveFoamTexture);
float _IsNeedWaveFoam;
float _WaveFoamTimeSpeed;
float _WaveFoamTextureUVScale;
float _WaveFoamTextureOffsetStrength;
float _WaveFoamShallowOffset;
float _WaveFoamShallowScale;
float _WaveFoamInstensity;
float _WaveFoamShallowIntensity;
float _WaveFoamPow;


struct BxDFContext
{
    float NoV;
    float NoL;
    float VoL;
    float NoH;
    float VoH;
};


float My_D_GGX( float a2, float NoH )
{
    float d = ( NoH * a2 - NoH ) * NoH + 1;	
    return a2 / ( PI*d*d );					
}

float Vis_SmithJointApprox( float a2, float NoV, float NoL )
{
    float a = sqrt(a2);
    float Vis_SmithV = NoL * ( NoV * ( 1 - a ) + a );
    float Vis_SmithL = NoV * ( NoL * ( 1 - a ) + a );
    return 0.5 * rcp( Vis_SmithV + Vis_SmithL );
}

float3 My_F_Schlick( float3 SpecularColor, float VoH )
{
    float Fc = Pow4( 1 - VoH ) * ( 1 - VoH );					
    return saturate( 50.0 * SpecularColor.g ) * Fc + (1 - Fc) * SpecularColor;
}

float3 SpecularGGX( float Roughness, float3 SpecularColor, BxDFContext Context, float NoL)
{
    float a2 = Pow4( Roughness );
    float Energy = 1;
    float D = My_D_GGX( a2, Context.NoH ) * Energy;
    float Vis = Vis_SmithJointApprox( a2, Context.NoV, NoL );
    float3 F = My_F_Schlick( SpecularColor, Context.VoH );
    
    return (D * Vis) * F;
}

float3 EnvBRDF( float3 SpecularColor, float Roughness, float NoV )
{
    float2 AB = SAMPLE_TEXTURE2D( _PreIntegratedGFTexture, sampler_LinearClamp, float2( NoV, Roughness )).rg;
    float3 GF = SpecularColor * AB.x + saturate( 50.0 * SpecularColor.g ) * AB.y;
    return GF;
}

float3 GetEnvSH(float3 vertexSH, float3  normalWS)
{
    float3 GI = 0;
    GI = SAMPLE_GI(staticLightmapUV, vertexSH, normalWS);
    return GI;
}

float DielectricSpecularToF0(float Specular)
{
    return float(0.08f * Specular);
}

float DielectricF0ToIor(float F0)
{
    return 2.0f / (1.0f - sqrt(min(F0,0.99))) - 1.0f;
}

float GetSpecularTranslucent(float dpethDiff, float3 viewDir)
{
    float viewDir_y = abs(viewDir.y) * _WaterDepthUpwardBlend + 1;
    return viewDir_y * dpethDiff * _WaterShallowBlend;
}

float SpecualrFresnel(float NoV)
{
    float res = -NoV + 1;
    res = pow(res, _WaterSpecular.z);
    res = res * _WaterSpecular.y + _WaterSpecular.x;
    return saturate(res);
}

float SpecularHorizonAndFresnel(float3 cameraPos, float NoV)
{
    float cameraLength = length(cameraPos);
    float cameraHorizionDis = _WaterSpecularHorizonDistance - _WaterSpecularHorizonOffset*cameraPos.y;

    float horizonAffect = (cameraHorizionDis - cameraLength) / (cameraHorizionDis * 0.9);
    horizonAffect = saturate(horizonAffect);
    horizonAffect = horizonAffect * horizonAffect;

    float specularFresnel = SpecualrFresnel(NoV);
    
    return saturate(horizonAffect + _WaterSpecular.w) * specularFresnel;
    
}

float GetRefraction(float distance, float3 normalWS)
{
    distance = distance / _WaterRefractionDistanceScale + _WaterRefractionDistanceOffset;
    float refraction = lerp( _WaterRefractionNear, _WaterRefractionFar, saturate(distance));
    
    return lerp(1, refraction, saturate(normalWS.y + 0.1));
}

float2 GetViewportUVDistortion(float3 normalWS, float3 normalVertex, float refraction)
{
    float3 viewNormal = TransformWorldToView(normalWS);
    float3 viewVertexNormal = TransformWorldToView(normalVertex);

    float2 distortion = (viewVertexNormal.xz - viewNormal.xz) * (refraction-1);
    return distortion;
}

void PostProcessUVDistortion( float DepthDistance, inout float2 BufferUVDistortion)
{
    float Bias = -_WaterRefractionDepthBias;
    float Range = clamp(abs(Bias * 0.5f), 0, 50);
    float InvWidth = 1.0f / max(1.0f, Range);
    BufferUVDistortion *= saturate((DepthDistance) * InvWidth + Bias);
    static const float DistortionScaleBias = 4.0f;
    BufferUVDistortion *= DistortionScaleBias;
}

float GetShoreline(float distance, float depthDiff)
{
    float shorelineDistance = saturate(distance/_CoastlineScattringDistance);
    float shorelineDepth = saturate(depthDiff/_CoastlineScattringHeight);
    
    return max(shorelineDistance, shorelineDepth);
}

bool WaterRefract(float3 V, float3 N, float Eta, out float3 R)
{
    const float CosThetaI = dot(V, N);
    const float CosThetaT2 = 1.f - Eta * Eta * (1.0f - CosThetaI * CosThetaI);
    if (CosThetaT2 < 0.0f)
    {
        R = reflect(-V, N);
        return false;
    }
    const float CosThetaT = -(CosThetaI >= 0.0f ? 1.0f : -1.0f) * sqrt(CosThetaT2);
    R = (Eta * CosThetaI + CosThetaT) * N - Eta * V;
    return true;
}

float SchlickPhaseFromK(float K, float CosTheta)
{
    const float SchlickPhaseFactor = 1.0f + K * CosTheta;
    const float PhaseValue = (1.0f - K * K) / (4.0f * PI * SchlickPhaseFactor * SchlickPhaseFactor);
    return PhaseValue;
}

float SchlickPhase(float G, float CosTheta)
{
    const float K = 1.55f * G - 0.55f * G * G * G;
    return SchlickPhaseFromK(K, CosTheta);
}

float IsotropicPhase()  
{  
    return 1.0f / (4.0f * PI);  
}

float ComputeReflectionCaptureMipFromRoughness(float Roughness, float CubemapMaxMip)
{
    float LevelFrom1x1 = 1 - 1.2 * log2(max(Roughness, 0.001));
    return CubemapMaxMip - 1 - LevelFrom1x1;
}

void AdvectUV3_DetailWave(float2 uv , inout float3 weight, inout float2 uv1, inout float2 uv2, inout float2 uv3)
{
    float3 outOffset = _Time.y * _DetailWaveTimeSpeed + float3(0,1,2)/3;
    float3 fracTime = frac(outOffset);
    weight = (cos(2*PI*fracTime) * 0.5 + 0.5 )* 2/3;

    uv1 = uv / _DetailWaveTextureUVScale + outOffset.x * _DetailWaveTextureOffsetStrength * float2(1,1);
    uv2 = uv / _DetailWaveTextureUVScale + outOffset.y * _DetailWaveTextureOffsetStrength * float2(0.5,1);
    uv3 = uv / _DetailWaveTextureUVScale + outOffset.z * _DetailWaveTextureOffsetStrength * float2(1,0.5); 
}

float2 CalculateDerivate(float3 color)
{
    float2 normalXY = (color.xy - 0.5) * 2 * _DetailWaveNormalScale;
    float normalZ = sqrt(1 - normalXY.x * normalXY.x - normalXY.y * normalXY.y);
    float2 derivate = normalXY / normalZ / _DetailWaveDerivateScale;
    
    return derivate;
}

float3 DerivateConvertNormal(float3 normal, float2 derivate)
{
    float3 newNormal = float3(normal.xy + derivate*normal.z, normal.z);
    float lerpWeight = saturate(normal.z * 8);
    return lerp(normal, newNormal, lerpWeight);
}

void AdvectUV3_WaveFoam(float2 uv , inout float3 weight, inout float2 uv1, inout float2 uv2, inout float2 uv3)
{
    float3 outOffset = _Time.y * _DetailWaveTimeSpeed + float3(0,1,2)/3;
    float3 fracTime = frac(outOffset);
    weight = (cos(2*PI*fracTime) * 0.5 + 0.5 )* 2/3;

    uv1 = uv / _WaveFoamTextureUVScale + outOffset.x * _WaveFoamTextureOffsetStrength * float2(1,1);
    uv2 = uv / _WaveFoamTextureUVScale + outOffset.y * _WaveFoamTextureOffsetStrength * float2(1,0);
    uv3 = uv / _WaveFoamTextureUVScale + outOffset.z * _WaveFoamTextureOffsetStrength * float2(0,1); 
}

float FluidFoamShallow(float Height, float Depth)
{
    float foamHeight = Height + _WaveFoamShallowOffset;
    float foamDepth = Depth * _WaveFoamShallowScale;
    return saturate(foamHeight * foamDepth);
}

void FluidFoamCombineTraslucent(float3 topRGB, float topA, float3 bottomRGB, float bottomA, inout float3 outRGB, inout float outA)
{
    outA = topA + bottomA - topA * bottomA;
    float3 outColor = lerp(bottomA * bottomRGB, topRGB, topA);
    outRGB = outColor / max(0.0001, outA);
}