#version 330 compatibility

uniform sampler2D texture;
uniform sampler2DShadow shadowtex0;
uniform float SATURATION;
uniform float rainStrength;
uniform float far;
uniform vec3 fogColor;
uniform int SHADOW_QUALITY;
in vec2 auroraTexCoord;
in vec4 auroraColor;
in vec3 auroraNormal;
in vec3 auroraViewPos;
in vec4 auroraShadowPos;

float getAuroraShadow(vec3 normal, vec3 lightDir) {
    if (SHADOW_QUALITY <= 0) return 1.0;
    vec3 shadowCoord = auroraShadowPos.xyz / max(auroraShadowPos.w, 0.0001);
    shadowCoord = shadowCoord * 0.5 + 0.5;
    if (shadowCoord.z > 1.0 || shadowCoord.z < 0.0 ||
        shadowCoord.x < 0.0 || shadowCoord.x > 1.0 ||
        shadowCoord.y < 0.0 || shadowCoord.y > 1.0) return 1.0;

    float slopeBias = max(0.00035 * (1.0 - dot(normal, lightDir)), 0.00012);
    vec2 texel = 1.0 / vec2(textureSize(shadowtex0, 0));
    float visibility = 0.0;
    int radius = SHADOW_QUALITY >= 4 ? 2 : (SHADOW_QUALITY >= 2 ? 1 : 0);
    float samples = 0.0;
    for (int x = -2; x <= 2; x++) {
        for (int y = -2; y <= 2; y++) {
            if (abs(x) > radius || abs(y) > radius) continue;
            visibility += texture(shadowtex0, vec3(
                shadowCoord.xy + vec2(float(x), float(y)) * texel,
                shadowCoord.z - slopeBias
            ));
            samples += 1.0;
        }
    }
    return mix(0.48, 1.0, visibility / max(samples, 1.0));
}

void main() {
    vec4 albedo = texture2D(texture, auroraTexCoord) * auroraColor;
    if (albedo.a < 0.1) discard;

    vec3 n = normalize(auroraNormal);
    vec3 lightDir = normalize(vec3(-0.35, 0.82, 0.28));
    float ndl = max(dot(n, lightDir), 0.0);
    float shadow = getAuroraShadow(n, lightDir);
    float skyAmbient = 0.34 + 0.12 * clamp(n.y, 0.0, 1.0);
    float directLight = ndl * shadow * 0.72;
    float contactShade = mix(0.82, 1.0, clamp(n.y * 0.5 + 0.5, 0.0, 1.0));

    vec3 color = albedo.rgb * (skyAmbient + directLight) * contactShade;
    // Rain slightly cools the scene and softens direct sunlight.
    color *= mix(1.0, 0.88, clamp(rainStrength, 0.0, 1.0));
    color = mix(color, color * vec3(0.82, 0.90, 1.0), rainStrength * 0.18);

    float luma = dot(color, vec3(0.2126, 0.7152, 0.0722));
    color = mix(vec3(luma), color, SATURATION);
    color = pow(max(color, vec3(0.0)), vec3(0.96));

    float fogStart = far * 0.48;
    float fogEnd = far * mix(0.92, 0.70, rainStrength);
    float fogFactor = smoothstep(fogStart, max(fogEnd, fogStart + 1.0), length(auroraViewPos));
    color = mix(color, fogColor, fogFactor);

    gl_FragData[0] = vec4(color, albedo.a);
}
