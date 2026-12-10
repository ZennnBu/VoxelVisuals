#version 330 compatibility

uniform sampler2D colortex0;
uniform float BLOOM_STRENGTH;
uniform float SATURATION;
varying vec2 texcoord;

void main() {
    vec2 uv = gl_TexCoord[0].st;
    vec3 color = texture2D(colortex0, uv).rgb;

    vec2 px = 1.0 / vec2(textureSize(colortex0, 0));
    vec3 glow = vec3(0.0);
    glow += texture2D(colortex0, uv + vec2(px.x, 0.0)).rgb;
    glow += texture2D(colortex0, uv - vec2(px.x, 0.0)).rgb;
    glow += texture2D(colortex0, uv + vec2(0.0, px.y)).rgb;
    glow += texture2D(colortex0, uv - vec2(0.0, px.y)).rgb;
    glow *= 0.25;
    float brightness = max(max(glow.r, glow.g), glow.b);
    color += glow * smoothstep(0.72, 1.35, brightness) * BLOOM_STRENGTH;

    color = color / (color + vec3(0.18));
    color = pow(max(color, vec3(0.0)), vec3(1.0 / 1.04));
    gl_FragColor = vec4(color, 1.0);
}
