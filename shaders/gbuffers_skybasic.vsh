#version 330 compatibility

out vec4 auroraSkyColor;
out vec3 auroraSkyDirection;

void main() {
    gl_Position = ftransform();
    auroraSkyColor = gl_Color;
    auroraSkyDirection = normalize(gl_Vertex.xyz);
}
