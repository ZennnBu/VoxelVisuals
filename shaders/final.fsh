#version 330 compatibility
uniform sampler2D colortex0;
void main() {
    vec2 uv = gl_TexCoord[0].st;
    vec3 color = texture2D(colortex0, uv).rgb;
    vec2 centered = uv * 2.0 - 1.0;
    float vignette = 1.0 - 0.12 * dot(centered, centered);
    color *= clamp(vignette, 0.78, 1.0);
    gl_FragColor = vec4(color, 1.0);
}
