#version 120
#define SATURATION 1.15 // [0.8 1.0 1.15 1.3 1.5]
#define VIGNETTE 0.25 // [0.0 0.15 0.25 0.4]
uniform sampler2D colortex0;
varying vec2 uv;
void main() {
    vec3 c = texture2D(colortex0, uv).rgb;
    c = mix(vec3(dot(c, vec3(0.299, 0.587, 0.114))), c, SATURATION);
    c = mix(c, c * c * (3.0 - 2.0 * c), 0.25);
    vec2 d = uv - 0.5;
    c *= 1.0 - dot(d, d) * VIGNETTE * 2.0;
    gl_FragColor = vec4(c, 1.0);
}
