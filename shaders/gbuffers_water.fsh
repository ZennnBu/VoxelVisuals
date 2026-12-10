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
    float fresnel = pow(1.0 - max(dot(n, viewDir), 0.0), 4.0);

    vec3 shallow = vec3(0.055, 0.30, 0.36);
    vec3 deep = vec3(0.008, 0.055, 0.12);
    float depthTint = clamp(length(auroraViewPos) / 70.0, 0.0, 1.0);
    vec3 waterColor = mix(texel.rgb * shallow, deep, depthTint * 0.72);
    vec3 skyReflection = vec3(0.30, 0.48, 0.62);
    waterColor = mix(waterColor, skyReflection, fresnel * 0.62);
    waterColor *= 0.66 + diffuse * 0.34;

    float luma = dot(waterColor, vec3(0.2126, 0.7152, 0.0722));
    waterColor = mix(vec3(luma), waterColor, SATURATION);
    gl_FragData[0] = vec4(waterColor, texel.a);
}
