#version 330 compatibility

in vec4 auroraSkyColor;
in vec3 auroraSkyDirection;
uniform float rainStrength;

void main() {
    vec3 direction = normalize(auroraSkyDirection);
    float height = clamp(direction.y * 0.5 + 0.5, 0.0, 1.0);
    vec3 horizon = vec3(0.72, 0.82, 0.96);
    vec3 zenith = vec3(0.12, 0.34, 0.68);
    vec3 sky = mix(horizon, zenith, pow(height, 0.72));

    float horizonGlow = exp(-abs(direction.y) * 8.0);
    sky += vec3(0.16, 0.12, 0.08) * horizonGlow * 0.22;
    sky = mix(sky, sky * vec3(0.72, 0.82, 0.96), clamp(rainStrength, 0.0, 1.0) * 0.62);

    vec3 base = auroraSkyColor.rgb;
    vec3 result = mix(base, sky, 0.34);
    gl_FragData[0] = vec4(result, auroraSkyColor.a);
}
