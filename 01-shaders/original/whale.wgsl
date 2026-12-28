// Whale system (WGSL) — constants, per-instance sweep paths, collision-circle
// layout, and the ray-marched body SDF. Whales are real physics objects: fish
// collide off the 16 circles (physics.wgsl) and the player collects them
// (whale.odin); the same circles are what the SDF below renders (bots.wgsl).
//
// Included by physics.wgsl and bots.wgsl AFTER shared.wgsl (relies on BOUNDS,
// TAU, center from shared). Do not include shared.wgsl here — that would
// double-define it (the include expander has no include-once guard).

// --- WHALE ---
const WHALE_RADIUS: f32 = 450.0;
const WHALE_MOVE_SPEED: f32 = 0.026;  // slow, calm drift (was 0.06 — too fast with many whales)
// Rendered by the .Bots pipeline at instance ids >= BOT_COUNT (the vs
// synthesizes pos/dir per index); they sweep the world at varied depths so they
// populate the late-game vista. Revealed by deep zoom-out (end levels) rather
// than a single upgrade flag, so they show up alongside the outer ships.
const WHALE_COUNT: u32 = 8u;
// Whales fade in as the player zooms out into the end-game vista. `zoom` here is
// game_vars["zoom_out"] (the GPU_Push zoom, NOT the 160x post zoom).
fn whale_reveal(zoom: f32) -> f32 { return smoothstep(4.0, 6.0, zoom); }
// 16 collision circles along the spine — their union matches the SDF silhouette.
const WHALE_OFFSETS = array<f32, 16>(
    0.7, 0.0, -0.37, -0.74, -1.11,
    -1.48, -1.85, -2.22, -2.59, -2.96,
    -3.33, -3.70, -4.07, -4.44, -4.81, -4.81);
const WHALE_RADII = array<f32, 16>(
    0.6, 0.7, 0.7, 0.8, 0.8, 0.8,
    0.55, 0.55, 0.55, 0.55, 0.48,
    0.42, 0.36, 0.20, 0.15, 0.10);
const WHALE_OFFSET_BIAS: f32 = 0.0;
const WHALE_CENTER_SHIFT: f32 = 1.0;

// Per-instance radius — whales vary in size for visual variety.
fn whale_inst_radius(i: u32) -> f32 { return WHALE_RADIUS * (0.65 + fract(f32(i) * 0.317) * 0.55); }

// Whale position/facing/tail-phase now come from the CPU physics sim
// (whale.odin), pushed to the GPU in whale_data. Each consumer reads its OWN
// uniform — render/physics use push.whale_data, the shadow uses pu.whale_data —
// so there is no shared position accessor here (whale.wgsl is included by both
// the push-side shaders and post.wgsl which only has pu). Layout per whale:
//   .xy = world position   .z = facing (±1)   .w = swim phase (tail beat)

// Collision sphere position along the whale spine, with swim sway. (Ported to
// Odin in whale.odin for CPU-side capture — keep the two in sync.)
fn whale_sphere_pos(si: u32, w_pos: vec2f, w_dir: vec2f, scale: f32, swim_time: f32) -> vec2f {
    let sdf_x = WHALE_OFFSETS[si] + WHALE_OFFSET_BIAS + WHALE_CENTER_SHIFT;
    var sp = w_pos + w_dir * (sdf_x * scale);
    let v = sdf_x * 0.7 - 0.6;
    let amp = (v * v) * 0.09;
    if amp > 0.001 {
        let sway = sin(sdf_x * 1.3 + swim_time) * amp * scale;
        let perp = vec2f(-w_dir.y, w_dir.x);
        var ep = perp;
        if w_dir.x >= 0.0 { ep.x = -ep.x; } else { ep.y = -ep.y; }
        sp += ep * sway;
    }
    return sp;
}

// --- Whale body SDF (ray-marched: head, body, wings, tail) ---
fn W_smin(a: f32, b: f32, k: f32) -> f32 {
    let h = clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);
    return mix(b, a, h) - k * h * (1.0 - h);
}
// SDF sphere primitive
fn W_Ball(p: vec3f, r: f32) -> f32 { return length(p) - r; }
// SDF capsule with tapered radius between two endpoints
fn W_Capsule(p: vec3f, a: vec3f, b: vec3f, radius: vec2f) -> f32 {
    let ab = b - a;
    let ap = p - a;
    var t = dot(ab, ap) / dot(ab, ab);
    t = clamp(t, 0.0, 1.0);
    let c = a + t * ab;
    let r = mix(radius.x, radius.y, t);
    return length(p - c) - r;
}
// Compose whale body SDF from head, body, wings, and tail primitives
fn W_GetDist(p_in: vec3f, time: f32) -> f32 {
    var swim = p_in - vec3f(1.0, 0.0, 0.0);
    let v = swim.x * 0.7 - 0.6;
    swim.y -= sin(swim.x * 1.3 + time) * (v * v) * 0.09;
    var ph = swim;
    var pb = swim - vec3f(-1.0, 0.0, 0.0);
    let a = sin(0.94);
    let s = sin(a);
    let c = cos(a);
    ph = vec3f(ph.x * c - ph.y * s, ph.x * s + ph.y * c, ph.z);
    ph.y = ph.y - ph.x * sqrt(max(25.0 - ph.x, 0.0)) / 5.0;
    ph.x += sin(ph.z);
    let head = W_Ball(ph, 1.2);
    let scale = mix(0.8, 1.0, smoothstep(1.0, -1.0, pb.x));
    pb = vec3f(pb.xy * (scale * 0.7), pb.z);
    let body = W_Capsule(pb, vec3f(-1.7, 0.0, 0.0), vec3f(0.0, 0.0, 0.0), vec2f(0.13, 0.4));
    let p_wing = swim - vec3f(0.0, 0.0, -1.0);
    let pw = p_wing;
    let wur = W_Capsule(pw, vec3f(0.6, -0.7, -0.5), vec3f(0.9, -0.3, 0.0), vec2f(0.15, 0.07));
    var wr = W_Capsule(pw, vec3f(0.0, -1.2, -0.5), vec3f(0.5, -0.8, -0.5), vec2f(0.03, 0.15));
    wr = W_smin(wur, wr, 0.12);
    let wl = W_Capsule(p_wing, vec3f(0.0, -1.2, 2.5), vec3f(0.5, -0.8, 2.0), vec2f(0.01, 0.15));
    let wings = min(wr, wl) / 2.0;
    let pt = swim - vec3f(-0.3, 0.0, 0.0);
    var p_tail = pt - vec3f(-2.0, 0.0, 0.0);
    p_tail.y /= 0.2;
    let b1 = W_Ball(p_tail - vec3f(-2.0, 0.0, 0.0), 0.8);
    p_tail.y *= 0.2;
    let b2 = W_Ball(p_tail - vec3f(-2.8, 0.0, 0.0), 1.1);
    let tail = max(b1, -b2) / 5.0;
    var d = W_smin(head, body, 0.9);
    d = W_smin(d, wings, 0.1);
    d = W_smin(d, tail, 0.1);
    return d;
}
