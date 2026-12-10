#version 330 compatibility

uniform mat4 shadowModelView;
uniform mat4 shadowProjection;

out vec2 auroraTexCoord;
out vec4 auroraColor;
out vec3 auroraNormal;
out vec3 auroraViewPos;
out vec4 auroraShadowPos;

void main() {
    vec4 viewPos = gl_ModelViewMatrix * gl_Vertex;
    gl_Position = ftransform();
    auroraTexCoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    auroraColor = gl_Color;
    auroraNormal = normalize(gl_NormalMatrix * gl_Normal);
    auroraViewPos = viewPos.xyz;

    vec4 shadowClip = shadowProjection * shadowModelView * viewPos;
    auroraShadowPos = shadowClip;
}
