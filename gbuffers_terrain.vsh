#version 120
attribute vec4 mc_Entity;
attribute vec2 mc_midTexCoord;
uniform mat4 gbufferModelView, gbufferModelViewInverse;
uniform mat4 shadowModelView, shadowProjection;
uniform vec3 cameraPosition, shadowLightPosition;
uniform float frameTimeCounter;
varying vec2 uv, lm;
varying vec4 color;
varying vec3 shadowPos;
varying float ndl, dist;
#include "/common.glsl"

void main() {
    uv = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    lm = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    color = gl_Color;

    vec4 p = gbufferModelViewInverse * (gl_ModelViewMatrix * gl_Vertex);
    p.xyz = wave(p.xyz, p.xyz + cameraPosition, mc_Entity.x,
                 gl_MultiTexCoord0.t < mc_midTexCoord.t, frameTimeCounter);
    vec4 viewPos = gbufferModelView * p;
    gl_Position = gl_ProjectionMatrix * viewPos;
    dist = length(viewPos.xyz);

    vec3 n = normalize(gl_NormalMatrix * gl_Normal);
    ndl = dot(n, normalize(shadowLightPosition));
    if (abs(mc_Entity.x - 10002.0) < 0.5) ndl = 0.7;

    vec4 s = shadowProjection * (shadowModelView * p);
    shadowPos = distort(s.xyz) * 0.5 + 0.5;
}
