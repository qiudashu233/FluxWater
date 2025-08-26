sampler2D _WaveProfileMap;
float _WaveProfileWidth;
float _WaveProfileDistance;
float _WaveProfileSpeed;
float _WaveProfileAnimationSpeed;

sampler2D _NoiseTexture;
float _NoiseTime;
float _NoiseScale;
float _NoiseMapSampleScale;

float _TimeOffset;
float2 _WorldOffset;

float _IsNeedNoise;

float _WaveTimeStrength;
float _IsNeedDetail;
float _WaveGroundPrediction;
float _WaveOffsetStrength;
float _WaveProfileMapScale;

float _WaveSinStrength;
float _WaveCosStrength;
float _WaveSinFrequency;
float _WaveCosFrequency;

float _WaveDetailSinStrength;
float _WaveDetailCosStrength;
float _WaveDetailSinFrequency;
float _WaveDetailCosFrequency;

float _IsNeedTime;
float _WaveForwardTweak;

float _WaveProfileOffsetStrength;

// CoastlineNormal
float _CoastlineNormalRange;
float _OffsetDxStrengthTWeak;
float _OffsetDyStrengthTWeak;
float _CoastlineNormalStrength;

// Blend
float _ShoreWaveWidth;
float _ShoreWaveScale;


struct Coastline
{
    float distance;
    float2 direction;
};

void CoastlineOffsets(float distance, float2 direction, float2 posWS, inout float time, inout float detailes)
{

    // P.y获取
    // float Py = posWS.y + direction.y * distance ;
    float Py = posWS.y  * 1 + direction.y * distance * 1;
    float3 Py_Offset = Py * float3(0.121, 0.242 * _WaveSinFrequency, 0.7517 * _WaveCosFrequency);
                
    // time
    time = Py_Offset.r + sin(Py_Offset.g) * -0.135 * _WaveSinStrength + cos(Py_Offset.b) * -0.0375 * _WaveCosStrength;
    float timeNoise = tex2Dlod(_NoiseTexture, float4(posWS * 0.5 * _NoiseMapSampleScale,0,0)).r - 0.5; // time处理
    timeNoise = timeNoise * saturate(distance*0.35-0.05) * _NoiseTime;
    time += lerp( 0, timeNoise, _IsNeedNoise); // 添加噪声

    // Detail
    Py_Offset = Py * float3(0.121, 0.242 * _WaveDetailSinFrequency * 0.2, 0.7517 * _WaveDetailCosFrequency * 0.2);
    detailes = sin(Py_Offset.g) * -0.25 * _WaveDetailSinStrength + cos(Py_Offset.b) * 0.15 * _WaveDetailCosStrength;
    float detailNoise = tex2Dlod(_NoiseTexture, float4(posWS * 1.5 / _NoiseMapSampleScale,0,0));
    detailNoise = (detailNoise * 0.5 - 0.5) * _NoiseScale ;
    detailes += lerp(0, detailNoise, _IsNeedNoise);
}

float2 GetProfileUV(float3 posWS, Coastline coastline)
{
    // 获取time + detail
    float time;
    float detail;

    float distance = coastline.distance;
    float2 direction = coastline.direction;

    CoastlineOffsets(distance, direction, posWS.xz, time, detail);

    // U
    float profileU = _WaveProfileDistance - distance / _WaveProfileWidth;
    float profileU_Time = _Time.y * _WaveProfileSpeed  * _IsNeedTime+ _TimeOffset + _WaveTimeStrength * time;
    float final_profileU = profileU - profileU_Time;

    // V
    float profileV = profileU + lerp(0, detail, _IsNeedDetail);
    float final_profileV = profileV - frac(final_profileU);
    final_profileV *= _WaveProfileAnimationSpeed;

    float2 profileUV = float2(final_profileU, final_profileV);

    return profileUV;
}

float2 SampleProfileMap(float2 profileUV , inout float foam)
{
    profileUV.y *= 1;
    float4 profileMap_var = tex2Dlod(_WaveProfileMap, float4(profileUV,0,0));
    float2 offset = float2(-0.5, 0);
    float2 scale = float2(0.5, 0.5);

    float2 result = profileMap_var.rg + offset;
    result = result * scale * _WaveProfileWidth * 1;
    foam = profileMap_var.b;
    return result;
    
}

float3 GetFluxOffset(float2 ForwardUpward, Coastline coastline)
{
    float3 dir = float3(coastline.direction, 0);
    float3 offset = dir * ForwardUpward.r  * _WaveForwardTweak + float3(0,0,1) * ForwardUpward.g;
    
    float3 finalOffset = float3(offset.x, offset.z, offset.y);
    return finalOffset;
    
}

Coastline GetOffsetCoastline(float2 offset, Coastline coastline)
{
    coastline.distance = coastline.distance - dot(offset, coastline.direction);
    return coastline;
}

float3 TriangleNormal(float3 offset1, float3 offset2, float3 offset3)
{
    float3 dir1 = offset2 - offset1;
    float3 dir2 = offset3 - offset1;
    return normalize(cross(dir1, dir2));
}