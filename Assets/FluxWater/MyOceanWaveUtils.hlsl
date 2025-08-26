float _WaveTextureHeight;
float _WaveTextureChoppiness;
float _WaveTextureOffsetZ;
float _WaveTextureDecodeHeight;
float _WaveTextureDecodeNormal;

float _WaveTextureScaleX;
float _WaveTextureScaleY;

float _WaveNormalStrength;

sampler3D _WaveMainTex;
float _TimeSpeed;
float _OffsetStrength;

float _WaveTextureFoamOffset;
float _WaveTextureFoamScale;


float2 DecodeNormalDerivate(float normalScale, float2 normalXY)
{
    float2 normal_xy = (normalXY - 128/255) * 1/normalScale;
    float normal_z =  sqrt(1 - saturate(dot(normal_xy, normal_xy)));

    return normal_xy;
}


void WaveSampleDecode(float4 sample_var, inout float3 normal, inout float3 offset, inout float waveFoam)
{
    float2 _WaveLength = float2(_WaveTextureScaleX, _WaveTextureScaleY);
    
    float2 derivateXY = DecodeNormalDerivate(_WaveTextureDecodeNormal, sample_var.rg);
    float waveNormalScale = _WaveLength * _WaveTextureDecodeHeight * _WaveTextureHeight * _WaveNormalStrength;

    // normal
    normal = normalize(float3(derivateXY * waveNormalScale, 1));

    // offset
    float sampleHeight = sample_var.b;
    float sampleFoam = sample_var.a;

    float waveOffsetZ = (sampleHeight - 0.5) * _WaveTextureHeight + _WaveTextureOffsetZ;
    offset = float3(derivateXY * (1-sampleHeight) * -_WaveTextureChoppiness , waveOffsetZ);
    waveFoam = sampleFoam;
}

