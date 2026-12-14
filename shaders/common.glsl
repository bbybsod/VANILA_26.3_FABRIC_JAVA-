#define WAVE_STRENGTH 1.0 // [0.0 0.5 1.0 1.5 2.0]

vec3 wave(vec3 p, vec3 world, float id, bool topVertex, float t) {
    bool leaves = abs(id - 10001.0) < 0.5;
    bool plant  = abs(id - 10002.0) < 0.5 && topVertex;
    if (leaves || plant) {
        float amp = (leaves ? 0.03 : 0.08) * WAVE_STRENGTH;
        p.x += sin(t * 1.8 + world.x + world.z * 0.5 + world.y) * amp;
        p.z += cos(t * 1.4 + world.z + world.x * 0.5) * amp;
    }
    return p;
}

vec3 distort(vec3 s) {
    s.xy /= length(s.xy) * 0.85 + 0.15;
    s.z *= 0.2;
    return s;
}
