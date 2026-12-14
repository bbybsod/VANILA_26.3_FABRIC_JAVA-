#version 120
#define SUN_STRENGTH 0.75 // [0.25 0.5 0.75 1.0 1.25]
#define TORCH_STRENGTH 1.0 // [0.5 0.75 1.0 1.25 1.5]
uniform sampler2D texture, lightmap, shadowtex0;
uniform vec3 fogColor;
uniform float far, sunAngle, rainStrength;
varying vec2 uv, lm;
varying vec4 color;
varying vec3 shadowPos;
varying float ndl, dist;

const int shadowMapResolution = 2048;
const float shadowDistance = 96.0;

void main() {
    vec4 c = texture2D(texture, uv) * color;
    if (c.a < 0.1) discard;

    float shadow = 1.0;
    if (all(greaterThan(shadowPos, vec3(0.0))) && all(lessThan(shadowPos, vec3(1.0))))
        shadow = step(shadowPos.z - 0.0006, texture2D(shadowtex0, shadowPos.xy).r);

    float h = sin(sunAngle * 6.2831853);
    vec3 sun = sunAngle < 0.5
        ? mix(vec3(1.0, 0.5, 0.2), vec3(1.0, 0.93, 0.8), smoothstep(0.0, 0.45, h)) * smoothstep(0.0, 0.1, h)
        : vec3(0.08, 0.12, 0.22) * smoothstep(0.0, 0.1, -h);

    vec3 ambient = texture2D(lightmap, vec2(1.0 / 32.0, lm.y)).rgb * 0.6;
    vec3 direct = sun * max(ndl, 0.0) * shadow * smoothstep(0.7, 0.95, lm.y)
                  * (1.0 - rainStrength) * SUN_STRENGTH;
    float b = clamp(lm.x, 0.0, 1.0);
    vec3 torch = vec3(1.0, 0.6, 0.3) * b * b * b * 1.1 * TORCH_STRENGTH;

    c.rgb *= ambient + direct + torch;
    c.rgb = mix(c.rgb, fogColor, smoothstep(far * 0.65, far, dist));

    /* DRAWBUFFERS:0 */
    gl_FragData[0] = c;
}
