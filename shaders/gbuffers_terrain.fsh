#version 330 compatibility

uniform sampler2D texture;
uniform float SATURATION;
in vec2 auroraTexCoord;
in vec4 auroraColor;
in vec3 auroraNormal;
in vec3 auroraViewPos;

void main() {
    vec4 albedo = texture2D(texture, auroraTexCoord) * auroraColor;
    if (albedo.a < 0.1) discard;

    vec3 n = normalize(auroraNormal);
    vec3 lightDir = normalize(vec3(-0.35, 0.82, 0.28));
    float diffuse = max(dot(n, lightDir), 0.0);
    float skyFill = 0.38;
    float lighting = skyFill + diffuse * 0.62;

    vec3 color = albedo.rgb * lighting;
    float luma = dot(color, vec3(0.2126, 0.7152, 0.0722));
    color = mix(vec3(luma), color, SATURATION);
    color = pow(max(color, vec3(0.0)), vec3(0.96));

    gl_FragData[0] = vec4(color, albedo.a);
}
