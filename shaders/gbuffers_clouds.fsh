#version 330 compatibility

uniform sampler2D texture;
uniform float rainStrength;
in vec2 auroraCloudUV;
in vec4 auroraCloudColor;

void main() {
    vec4 cloud = texture2D(texture, auroraCloudUV) * auroraCloudColor;
    if (cloud.a < 0.015) discard;

    float luminance = dot(cloud.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 silverLining = vec3(0.92, 0.95, 1.0);
    vec3 shadedCloud = mix(vec3(luminance) * 0.82, silverLining, 0.48);
    shadedCloud = mix(shadedCloud, shadedCloud * vec3(0.72, 0.80, 0.92), rainStrength * 0.58);

    gl_FragData[0] = vec4(shadedCloud, cloud.a);
}
