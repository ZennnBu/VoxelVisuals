#version 330 compatibility

out vec2 auroraCloudUV;
out vec4 auroraCloudColor;

void main() {
    gl_Position = ftransform();
    auroraCloudUV = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    auroraCloudColor = gl_Color;
}
