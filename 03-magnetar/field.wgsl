// Magnetar. All distances are measured in a fixed 32:18 simulation domain.
// Every simulated grain owns exactly xy + velocity. Identity is the buffer index.
struct Settings {
    screen: vec2f, time: f32, dt: f32,
    count: u32, copies: u32, mode: u32, contacts: u32,
    cursor: vec2f, brush: f32, zoom: f32,
    camera: vec2f, exposure: f32, srgb: u32,
    hud: u32, solo: u32, flock: u32, seed: u32,
}
@group(0) @binding(0) var<uniform> cfg: Settings;

fn noise(x: u32) -> f32 {
    var m = x * 747796405u + 2891336453u;
    m = ((m >> ((m >> 28u) + 4u)) ^ m) * 277803737u;
    return f32((m >> 22u) ^ m) * (1.0 / 4294967296.0);
}
fn dir(theta: f32) -> vec2f { return vec2f(cos(theta), sin(theta)); }
fn ortho(v: vec2f) -> vec2f { return vec2f(-v.y, v.x); }
fn unit(v: vec2f) -> vec2f { return v * inverseSqrt(dot(v,v)+0.0000001); }
fn aspect() -> vec2f { return vec2f(cfg.screen.x/cfg.screen.y, 1.0); }
fn pole(s: f32, t: f32) -> vec2f {
    let a = 0.23*t + 0.31;
    var c = vec2f(0.625,0.39)*dir(a)*s;
    if cfg.mode == 1u { c = vec2f(0.0); }
    if cfg.mode == 2u { c = vec2f(0.74*cos(t*0.38), 0.36*sin(t*0.76))*s; }
    return c;
}
fn size_scale(s:f32) -> f32 {
    if cfg.mode == 1u { return 1.37; }
    return select(1.0, 0.79, s>0.0);
}
fn side(id:u32) -> f32 { return select(-1.0,1.0, noise(id^cfg.seed^917u)>0.56); }

