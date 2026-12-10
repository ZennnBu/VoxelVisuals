#version 330 compatibility

uniform sampler2D texture;
uniform float SATURATION;
in vec2 auroraTexCoord;
in vec4 auroraColor;
in vec3 auroraNormal;
in vec3 auroraViewPos;

void main() {
    vec4 texel = texture2D(texture, auroraTexCoord) * auroraColor;
    if (texel.a < 0.02) discard;

    vec3 n = normalize(auroraNormal);
    vec3 viewDir = normalize(-auroraViewPos);
    vec3 lightDir = normalize(vec3(-0.35, 0.82, 0.28));
    float diffuse = max(dot(n, lightDir), 0.0);
    float fresnel = pow(1.0 - max(dot(n, viewDir), 0.0), 3.0);

    vec3 deepWater = vec3(0.018, 0.105, 0.16);
    vec3 waterColor = mix(texel.rgb, deepWater, 0.28);
    waterColor += vec3(0.10, 0.19, 0.22) * fresnel;
    waterColor *= 0.72 + diffuse * 0.28;
    float luma = dot(waterColor, vec3(0.2126, 0.7152, 0.0722));
    waterColor = mix(vec3(luma), waterColor, SATURATION);

    gl_FragData[0] = vec4(waterColor, texel.a);
}
