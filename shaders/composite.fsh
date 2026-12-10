#version 330 compatibility

uniform sampler2D colortex0;
uniform float BLOOM_STRENGTH;
uniform float SATURATION;

void main() {
    vec2 uv = gl_TexCoord[0].st;
    vec2 px = 1.0 / vec2(textureSize(colortex0, 0));
    vec3 color = texture2D(colortex0, uv).rgb;

    vec3 glow = vec3(0.0);
    float weight = 0.0;
    for (int x = -2; x <= 2; x++) {
        for (int y = -2; y <= 2; y++) {
            vec3 tap = texture2D(colortex0, uv + vec2(float(x), float(y)) * px * 2.0).rgb;
            float lum = dot(tap, vec3(0.2126, 0.7152, 0.0722));
            float w = smoothstep(0.62, 1.25, lum);
            glow += tap * w;
            weight += w;
        }
    }
    glow /= max(weight, 0.001);
    color += glow * BLOOM_STRENGTH;

    // Filmic shoulder with preserved dark detail.
    color = max(color, vec3(0.0));
    color = color * (2.51 * color + 0.03) / (color * (2.43 * color + 0.59) + 0.14);
    color = clamp(color, 0.0, 1.0);
    float luma = dot(color, vec3(0.2126, 0.7152, 0.0722));
    color = mix(vec3(luma), color, SATURATION);
    color = pow(color, vec3(1.0 / 1.04));

    gl_FragColor = vec4(color, 1.0);
}
