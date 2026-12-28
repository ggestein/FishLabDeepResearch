// Soft stripe mask centered at mid with width w
fn stripe(c: f32, mid: f32, w: f32) -> f32 { return clamp(1.0 - smoothstep(w, w * 1.8, abs(c - mid)), 0.0, 1.0); }

// Based on Morgan McGuire @morgan3d
// https://www.shadertoy.com/view/4dS3Wd
fn noise(p: vec2f) -> f32 {
    let i = floor(p);
    let f = fract(p);
    let u = f * f * (3.0 - 2.0 * f);
    let a = hash11(dot(i, vec2(127.1, 311.7)));
    let b = hash11(dot(i + vec2(1.0, 0.0), vec2(127.1, 311.7)));
    let c = hash11(dot(i + vec2(0.0, 1.0), vec2(127.1, 311.7)));
    let d = hash11(dot(i + vec2(1.0, 1.0), vec2(127.1, 311.7)));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

// Fractal brownian motion using 5 octaves of noise
fn fbm(p: vec2f) -> f32 {
    var v = 0.0;
    var a = 0.5;
    var shift = vec2f(100.0);
    var mat = mat2x2f(cos(0.5), sin(0.5), -sin(0.5), cos(0.5));
    var pp = p;
    for (var i = 0; i < 5; i++) {
        v += a * noise(pp);
        pp = mat * pp * 2.0 + shift;
        a *= 0.5;
    }
    return v;
}

// Generate randomized spot pattern with given frequency and radius
fn spots(uv: vec2f, freq: f32, rad: f32, seed: f32) -> f32 {
    let s = uv * freq; let b = floor(s); var cov = 0.0;
    for (var x = -1; x <= 1; x++) { for (var y = -1; y <= 1; y++) {
        let c = b + vec2(f32(x), f32(y));
        let local = s - c - 0.5 - (hash21(c + vec2(seed, seed * 0.37)) - 0.5) * 0.6;
        let r = rad * (0.6 + hash11(dot(c, vec2(127.1, 311.7)) + seed) * 0.8);
        cov = max(cov, 1.0 - smoothstep(r * 0.4, r, length(local)));
    }}
    return cov;
}

// Select and compute one of 48 procedural fish skin patterns
fn pattern(typ: u32, uv: vec2f, loc: vec2f, seed: f32, p: vec2f, vr: f32) -> vec2f {
    let uu = uv.x; let vv = uv.y;
    switch typ {
        case 0u: { let w = max(p.x, 0.01); let j = (hash11(seed + uu*29.0) - 0.5) * 0.03;
            return vec2(max(max(stripe(uu+j, 0.18+p.y, w), stripe(uu-j, 0.5, w*1.05)), stripe(uu+j*0.5, 0.82-p.y, w*1.1)), smoothstep(0.55, 0.98, abs(loc.y/max(p.x, 0.001)))); }
        case 1u: { return vec2(smoothstep(p.y + (hash11(seed+uu*57.0)-0.5)*0.05, 1.0, vv), smoothstep(p.x + (hash11(seed+vv*23.0)-0.5)*0.04, 1.0, uu)); }
        case 2u: { return vec2(clamp(1.0 - pow(abs(sin((uu + (hash11(seed+uu*41.0)-0.5)*0.1) * p.x)), 5.0)*4.0, 0.0, 1.0), smoothstep(p.y, 1.0, vv)); }
        case 3u: { let z = sin((loc.x*cos(vr*TAU) + loc.y*sin(vr*TAU)) * p.x + (hash11(seed)-0.5)); return vec2(1.0 - smoothstep(0.2, p.y, abs(z)), smoothstep(0.6, 1.0, vv)); }
        case 4u: { let n = fbm(uv * max(p.x, 0.1) + vr*10.0); return vec2(smoothstep(0.55-p.y*0.4, 0.9, n), smoothstep(0.8, 1.0, n + (hash11(seed*1.3)-0.5)*0.2)); }
        case 5u: { return vec2(max(stripe(uu, 0.12, p.x), max(stripe(uu, 0.48, p.x*1.2), stripe(uu, 0.78, p.x*1.1))), smoothstep(0.6-p.y*0.5, 1.0, vv) * smoothstep(0.0, 0.4, 1.0-uu)); }
        case 6u: { return vec2(pow(abs(sin(p.x*uu - vv*12.0 + p.y)), 3.0), pow(abs(sin(p.x*0.6*uu + vv*22.0 + vr*TAU)), 4.0)); }
        case 7u: { let m = fbm(uv * (4.0 + p.y*3.0) + vr*14.0); return vec2(smoothstep(0.0, p.x, uu), smoothstep(0.55, 1.0, vv)*0.6 + m*0.2); }
        case 8u: { return vec2(spots(uv, p.x, p.y, seed), smoothstep(0.65, 1.0, uu)); }
        case 9u: { return vec2(spots(uv, p.x, p.y, seed*1.3)*0.5, 1.0 - smoothstep(0.0, 0.4, vv)); }
        case 10u: { return vec2(spots(uv, p.x, p.y, seed*1.7), smoothstep(0.55, 0.95, abs(loc.y))); }
        case 11u: { let z = sin((loc.x*cos(vr*TAU) + loc.y*sin(vr*TAU)) * p.x + p.y*TAU); return vec2(clamp(1.0 - smoothstep(0.2, 0.55, abs(z)), 0.0, 1.0), smoothstep(0.35, 0.9, uu)); }
        case 12u: { return vec2(smoothstep(p.y-p.x, p.y, vv) * (1.0 - smoothstep(p.y, p.y+p.x, vv)), smoothstep(p.y-0.35, p.y-0.1, vv) * (1.0 - smoothstep(p.y-0.1, p.y+0.05, vv))); }
        case 13u: { return vec2(smoothstep(0.0, p.x, vv), smoothstep(p.y, 1.0, vv) + smoothstep(0.0, 0.35, uu)*0.4); }
        case 14u: { let tent = clamp(1.0 - smoothstep(0.15, 0.65, abs(sin(uu*p.x + vr*TAU + hash11(seed*1.3)*TAU))), 0.0, 1.0); return vec2(smoothstep(clamp(0.45+vr*0.35, 0.0, 1.0)-0.1, 1.0, vv), tent * smoothstep(0.0, p.y, 1.0-vv)); }
        case 15u: { let s = clamp(1.0 - smoothstep(0.25, 0.65, abs(sin(uu*(4.5+vr*4.0) - vv*2.0))), 0.0, 1.0) * smoothstep(0.35, 0.95, uu); let l = stripe(vv, 0.48, 0.08); return vec2(smoothstep(p.y, 1.0, vv) + s*0.4 + l*0.3, smoothstep(p.x, 1.0, uu) + (1.0-smoothstep(0.25, 0.6, vv))*0.2 + l*0.2); }
        case 16u: { let r = clamp(length(loc-0.5)*2.0, 0.0, 1.0); let a = atan2(vv-0.5, uu-0.5+1e-4); let arm = clamp(1.0 - smoothstep(0.35, 0.35+p.y, abs(cos(a*p.x + vr*TAU))), 0.0, 1.0) * clamp(1.0 - smoothstep(0.25+p.y*0.2, 0.95, r), 0.0, 1.0); return vec2(arm, clamp(1.0 - smoothstep(0.0, 0.35+p.y*0.3, r), 0.0, 1.0) + spots(uv, 10.0, 0.2+p.y*0.5, seed*2.3)*0.4); }
        case 17u: { return vec2(1.0 - smoothstep(0.1, 0.55, abs(sin((uu+p.y)*p.x*PI))), smoothstep(0.6, 0.95, abs(loc.y))); }
        case 18u: { return vec2(clamp(1.0 - smoothstep(0.2, 0.8, abs(sin(vv*p.x*PI))), 0.0, 1.0), smoothstep(p.y-0.1, p.y+0.05, uu)); }
        case 19u: { return vec2(clamp(1.0 - smoothstep(0.2, 0.7, abs(sin(uu*p.x*PI))), 0.0, 1.0), smoothstep(p.y-0.05, p.y+0.05, vv)*(1.0-smoothstep(p.y+0.05, p.y+0.2, vv))); }
        case 20u: { return vec2(smoothstep(p.x-0.08, p.x+0.02, vv)*(1.0-smoothstep(p.x+0.02, p.x+0.1, vv)), smoothstep(p.y-0.08, 1.0, uu)); }
        case 21u: { return vec2(spots(uv, p.x, 0.35, seed+p.y*17.0), smoothstep(0.3, 0.9, vv)); }
        case 22u: { return vec2(clamp(1.0 - smoothstep(0.25, 0.85, abs(sin(uu*p.x*PI + vv*3.0))), 0.0, 1.0), smoothstep(p.y-0.15, p.y+0.1, vv)); }
        case 23u: { // Chevron zigzag
            let zz = abs(fract(uu * p.x + abs(vv - 0.5) * 4.0 + (hash11(seed) - 0.5) * 0.5) - 0.5) * 2.0;
            return vec2(1.0 - smoothstep(0.15, 0.65, zz), smoothstep(0.6, 0.95, vv)); }
        case 24u: { // Scales
            let su = uu * p.x; let sv = vv * p.x * 0.866;
            let row = floor(sv); let off = f32(u32(row) % 2u) * 0.5;
            let cx = floor(su + off) + 0.5 - off; let cy = row + 0.5;
            let d = length(vec2(su + off - cx, sv - cy));
            return vec2(1.0 - smoothstep(0.25, 0.55, d), smoothstep(0.4, 0.9, abs(loc.y))); }
        case 25u: { // Dappled blobs
            let n = fbm(uv * max(p.x, 0.5) + vec2(seed * 3.7, seed * 1.3));
            return vec2(smoothstep(0.35, 0.65, n), smoothstep(0.6, 0.85, n) * smoothstep(0.2, 0.8, uu)); }
        case 26u: { // Half-split bicolor
            let split = p.y + (hash11(seed + uu * 13.0) - 0.5) * 0.06;
            return vec2(smoothstep(split - 0.04, split + 0.04, vv), smoothstep(0.7, 0.95, uu)); }
        case 27u: { // Leopard rosettes
            let sp = spots(uv, p.x, p.y, seed);
            let ring = spots(uv, p.x, p.y * 1.4, seed) - spots(uv, p.x, p.y * 0.6, seed * 1.7);
            return vec2(max(sp * 0.3, clamp(ring, 0.0, 1.0)), smoothstep(0.5, 0.95, vv)); }
        case 28u: { // Fine pinstripes
            let st = abs(sin(uu * p.x * PI + (hash11(seed + vv * 7.0) - 0.5) * 0.3));
            return vec2(1.0 - smoothstep(0.1, 0.45, st), smoothstep(0.5, 0.9, abs(loc.y))); }
        case 29u: { // Marble veining
            let n1 = fbm(uv * 3.0 + vec2(seed, 0.0));
            let vein = abs(sin((uu * 4.0 + n1 * p.x) * PI));
            return vec2(1.0 - smoothstep(0.1, 0.5, vein), smoothstep(0.4, 0.7, n1)); }
        case 30u: { // Ocelli eye spots
            let sp = spots(uv, p.x, p.y, seed);
            let inner = spots(uv, p.x, p.y * 0.4, seed + 7.0);
            return vec2(clamp(sp - inner * 0.7, 0.0, 1.0), inner * 0.8); }
        case 31u: { // Horizontal bands
            let band = abs(sin(vv * p.x * PI));
            return vec2(1.0 - smoothstep(0.2, 0.7, band), smoothstep(p.y, 1.0, uu) * 0.6); }
        case 32u: { // Tiger stripes
            let diag = abs(sin((uu * 2.0 + vv * p.x + (hash11(seed + uu * 11.0) - 0.5) * 0.4) * PI));
            return vec2(1.0 - smoothstep(0.15, 0.55, diag), smoothstep(0.55, 0.95, vv)); }
        case 33u: { // Speckled
            let sp = spots(uv, p.x, 0.15, seed) + spots(uv, p.x * 1.7, 0.1, seed * 2.3) * 0.5;
            return vec2(clamp(sp, 0.0, 1.0), smoothstep(0.3, 0.9, abs(loc.y)) * 0.5); }
        case 34u: { // Soft mottled bands (replaces old grid/net look)
            let n = fbm(uv * (3.0 + p.x * 0.15) + vec2(seed * 0.9, seed * 2.1));
            let wave = abs(sin((uu * (p.x * 0.6 + 2.0) + n * 1.5 + p.y) * PI));
            let a1 = (1.0 - smoothstep(0.2, 0.75, wave)) * 0.65 + smoothstep(0.45, 0.7, n) * 0.35;
            let a2 = smoothstep(0.35, 0.9, vv) * 0.35;
            return vec2(a1, a2); }
        case 35u: { // Cloud patches
            let n = fbm(uv * max(p.x, 0.3) + vec2(seed * 5.1, seed * 2.7));
            let blob = smoothstep(0.4, 0.65, n);
            return vec2(blob * (1.0 - smoothstep(0.8, 0.95, uu)), smoothstep(0.3, 0.7, 1.0 - n) * smoothstep(0.0, 0.6, vv)); }
        case 36u: { // Photophore dot rows
            let fq = max(p.x, 3.0);
            let d1 = length(vec2(fract(uu * fq) - 0.5, (vv - 0.38) * fq * 0.55));
            let d2 = length(vec2(fract(uu * fq + 0.5) - 0.5, (vv - 0.38 - p.y) * fq * 0.55));
            return vec2(1.0 - smoothstep(0.16, 0.34, min(d1, d2)), 1.0 - smoothstep(0.1, 0.5, vv)); }
        case 37u: { // Reticulated net (pale grout between big cells)
            let cell = spots(uv, max(p.x, 1.5), 0.95, seed);
            return vec2(1.0 - smoothstep(0.25, 0.25 + max(p.y, 0.1), cell), smoothstep(0.7, 0.98, abs(loc.y))); }
        case 38u: { // Dorsal saddle blotches
            let sd = abs(fract(uu * p.x + 0.5 + (hash11(seed) - 0.5) * 0.2) - 0.5) * 2.0;
            let saddle = (1.0 - smoothstep(0.35, 0.8, sd)) * smoothstep(p.y - 0.15, p.y + 0.2, vv);
            return vec2(saddle, (1.0 - smoothstep(0.05, 0.4, vv)) * 0.7); }
        case 39u: { // Tail ocellus + caudal band
            let d = length(vec2((uu - 0.8) * 1.5, (vv - 0.5) * 1.2));
            let disk = 1.0 - smoothstep(p.x * 0.75, p.x, d);
            let halo = clamp((1.0 - smoothstep(p.x, p.x * 1.4, d)) - disk, 0.0, 1.0);
            return vec2(disk, halo + smoothstep(p.y, 1.0, uu) * 0.5); }
        case 40u: { // Mackerel back squiggles
            let wob = fbm(uv * 3.0 + seed * 4.2);
            let sq = abs(sin((uu * p.x + wob * p.y) * PI));
            return vec2((1.0 - smoothstep(0.15, 0.5, sq)) * smoothstep(0.42, 0.6, vv), (1.0 - smoothstep(0.3, 0.55, vv)) * 0.7); }
        case 41u: { // Constellation dots
            let s1 = spots(uv, p.x, 0.22, seed);
            let s2 = spots(uv, p.x * 1.9, 0.13, seed * 3.1) * 0.7;
            return vec2(smoothstep(0.5, 0.8, fbm(uv * 2.0 + seed * 1.7)) * p.y, clamp(s1 + s2, 0.0, 1.0)); }
        case 42u: { // Staggered broken bars
            let top = vv > 0.5;
            let bar = abs(fract(uu * p.x + select(0.0, 0.5, top)) - 0.5) * 2.0;
            return vec2((1.0 - smoothstep(p.y, p.y * 2.0, bar)) * smoothstep(0.02, 0.09, abs(vv - 0.5)), stripe(vv, 0.5, 0.05)); }
        case 43u: { // Oblique bicolor split
            let d = vv - p.y - (uu - 0.5) * p.x + (hash11(seed + uu * 17.0) - 0.5) * 0.05;
            return vec2(smoothstep(-0.04, 0.04, d), stripe(d, 0.0, 0.035)); }
        case 44u: { // Labyrinth contours
            let n = fbm(uv * max(p.x, 1.0) + seed * 3.3);
            let vein = abs(fract(n * p.y) - 0.5) * 2.0;
            return vec2(1.0 - smoothstep(0.45, 0.8, vein), smoothstep(0.6, 0.95, vv) * 0.4); }
        case 45u: { // Checkerboard
            let s = sin(uu * p.x * PI) * sin(vv * p.x * 0.7 * PI);
            let e = max(p.y, 0.05);
            return vec2(smoothstep(-e, e, s), smoothstep(0.8, 1.0, uu) * 0.6); }
        case 46u: { // Bullseye rings
            let r = length(vec2((uu - 0.45) * 1.4, vv - 0.5));
            return vec2(1.0 - smoothstep(0.25, 0.7, abs(sin((r * p.x + vr) * PI))), (1.0 - smoothstep(0.0, max(p.y, 0.05), r)) * 0.8); }
        default: { // 47: Zigzag lateral line on countershade
            let zig = abs(fract(uu * p.x + hash11(seed) * 0.5) - 0.5) * 2.0;
            return vec2(stripe(vv, 0.5 + (zig - 0.5) * p.y, 0.05), smoothstep(0.55, 0.95, vv)); }
    }
}
