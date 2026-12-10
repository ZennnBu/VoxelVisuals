#version 330 compatibility

uniform sampler2D texture;

void main() {
    vec4 base = texture2D(texture, gl_TexCoord[0].st) * gl_Color;
    if (base.a < 0.1) discard;
}
