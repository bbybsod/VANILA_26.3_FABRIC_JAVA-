#version 120
attribute vec4 mc_Entity;
attribute vec2 mc_midTexCoord;
uniform mat4 shadowModelView, shadowModelViewInverse;
uniform vec3 cameraPosition;
uniform float frameTimeCounter;
varying vec2 uv;
varying vec4 color;
#include "/common.glsl"

void main() {
    uv = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    color = gl_Color;
    vec4 p = shadowModelViewInverse * (gl_ModelViewMatrix * gl_Vertex);
    p.xyz = wave(p.xyz, p.xyz + cameraPosition, mc_Entity.x,
                 gl_MultiTexCoord0.t < mc_midTexCoord.t, frameTimeCounter);
    gl_Position = gl_ProjectionMatrix * (shadowModelView * p);
    gl_Position.xyz = distort(gl_Position.xyz);
}
