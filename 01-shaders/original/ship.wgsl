// Ship system (WGSL) — the human-built lab-disk hulls + hull-mounted laser
// turrets that track the cursor. Included by post.wgsl AFTER shared.wgsl (relies
// on PI/TAU/center and other shared helpers). Do NOT include shared.wgsl here —
// the include expander has no include-once guard, so it would double-define it.

// Giant human deep-sea research station disk. Painted gunmetal panels, machined
// plate seams and rivets, clean electric-blue accent lighting with ice-cyan
// running/warning beacons (aviation convention), a steady mechanical reactor
// hub, and a crisp blue rim trim. One pass. Reads as engineered, not organic.
const LAB_R: f32 = 700.0;
// Whole-hull rotation rate. The entire disk turns as one slow unit, so this is a
// RIGID transform — which is what lets the /Ship pass bake the hull face once at
// t=0 and re-apply the spin as a UV rotation when sampling (post.wgsl ship_hull).
// File scope, not a local, precisely so the plate and the sampler cannot drift.
const SHIP_SPEED: f32 = 0.003;  // ~1.1°/sec, very slow drift
// Turret emplacements sit inset from the rim, but still in the OUTER band that
// is actually on screen — the ship enters from the right and only its rim arc is
// ever visible, so anything much further in is off-screen toward the centre.
const TURRET_R: f32 = LAB_R * 0.82;
// How many big blue cannons ring the hull (evenly spaced, all aim + fire on the
// snare). Kept in sync between the turret draw (compute_lab) and the beams.
const TURRET_COUNT: u32 = 3u;
// Primary gameplay ship — enters from the RIGHT and reveals identically for ANY
// window size. The view spans center() ± (aspect*zoom, zoom). Two-part x-offset:
//   - aspect*LAB_X_SLOPE places the ENTRY point (where the hull's left edge first
//     crosses the right edge) at the same zoom for every aspect; and
//   - +LAB_R is a fixed world push so the hull's right half sits the same world
//     distance past the edge — i.e. the on-screen SLICE of the ship, and how it
//     grows as the player zooms out, are identical across window sizes.
// (Screen coverage works out to (1 - zoom_entry/zoom), independent of aspect.)
// 16:9 reference (960x540) reproduces the original world x of 2500: 1.7778*292.5
// + 700 + center(1280) = 2500. Replaces the old fixed x, which drifted toward
// centre and "showed too much" on narrow windows.
const LAB_X_SLOPE: f32 = 292.5;
fn lab_center(aspect: f32) -> vec2f { return center() + vec2f(aspect * LAB_X_SLOPE + LAB_R, 0.0); }
// Sibling ships scattered across (and beyond) the world. As the player zooms
// out toward the end game, more of them come into view, populating the vista.
// Same hull/radius as the primary, rotated to different phases. Only revealed
// ships fire lasers (see the composite). Positions/phases derive from the
// index so the count scales freely without per-ship constants.
const SIBLING_SHIP_COUNT: u32 = 9u;
// Siblings sit on a regular GRID (cell = 1700 units) around the world centre —
// a fleet formation. The (0,0) cell is the play area and (1,0) would crowd the
// primary hull parked off the right edge, so both stay empty. Cells are
// ordered nearest-first by the reveal metric below so ships enter the vista
// progressively as the player zooms out.
const SIBLING_GRID: f32 = 1700.0;
const SIBLING_CELLS: array<vec2f, 9> = array<vec2f, 9>(
    vec2f(-1.0, 0.0),
    vec2f(0.0, 1.0), vec2f(0.0, -1.0),
    vec2f(1.0, 1.0), vec2f(1.0, -1.0), vec2f(-1.0, 1.0), vec2f(-1.0, -1.0),
    vec2f(2.0, 0.0), vec2f(-2.0, 0.0),
);
fn sibling_ship_pos(i: u32) -> vec2f {
    return center() + SIBLING_CELLS[i] * SIBLING_GRID;
}
fn sibling_ship_phase(i: u32) -> f32 { return f32(i) * 1.7 + fract(f32(i) * 0.911) * TAU; }
// Per-sibling reveal — a pure function of ZOOM against a FIXED 16:9 reference
// view (no live aspect, no pan): how many ships are visible, and so how many
// beams converge on the cursor, depends only on how far the player zoomed
// out — never on the window shape. Window size must not affect gameplay.
fn sibling_reveal(i: u32, zoom: f32) -> f32 {
    // NOTE: the caller (post.wgsl fs_ship) additionally gates the fleet to
    // m4.0+ via pu.milestone — this file is included in pipelines without pu,
    // so the gate can't live here. Reveal itself stays a pure zoom function.
    let p = sibling_ship_pos(i) - center();
    let edge = max(abs(p.x) / max((16.0 / 9.0) * zoom, 1.0), abs(p.y) / max(zoom, 1.0));
    return smoothstep(1.35, 1.0, edge);   // 1.0 = at the edge; fade in just before
}
// Primary lab reveal threshold — pu.zoom = 160 * game_vars["zoom_out"]. Gates the
// right-hand gameplay ship in first; it then slides into view from the right.
const LAB_REVEAL_LO: f32 = 320.0;  // ≈ zoom_out 2.0
// HI = the m2.6 zoom floor (techtree.odin, 2.4×160): the moment the main-game
// ship gate opens the hull draws at FULL alpha — the creep-in is carried by
// POSITION + SCALE (the sliding zoom floor grows the dome each round), not by
// a half-alpha ghost. At 440 the whole m2.6 sub sat in the 0.55–1.0 fade zone
// and the dark hull over dark water was simply invisible.
const LAB_REVEAL_HI: f32 = 384.0;

// (palette — clean electric BLUE + ice-cyan accent — is set in compute_lab)

// ── Small point-defense turrets ──────────────────────────────────────────────
// A second, SMALLER turret type interspersed with the main blue cannons. They
// auto-acquire targets over the play area and fire a thin beam ON the snare (with
// the main cannons), in three rotating colours so the types read as distinct.
const SMALL_TURRET_COUNT: u32 = 6u;
const SMALL_TURRET_R: f32 = LAB_R * 0.82;
// The world point a small turret is currently locked onto — re-acquired roughly
// every ~1.3s, scattered over the play area (world centre). Shared by the turret
// draw (compute_lab) and its beam (laser_render_ship) so they aim the same way.
fn small_turret_target(idx: u32, t: f32, ship_center: vec2f) -> vec2f {
    let fi = f32(idx);
    let slot = floor(t * 0.75 + fi * 0.41);          // a new lock ~ every 1.3s
    let h1 = fract(sin(slot * 12.9898 + fi * 7.13) * 43758.5453);
    let h2 = fract(sin(slot * 78.233  + fi * 3.37) * 43758.5453);
    // Anchored to the SHIP (so the target pans/zooms with it and the beams don't
    // swing when the camera moves), scattered toward the play area — the side of
    // the world centre the ship is NOT on (Helm stations park the hull on either
    // screen edge, so the fish are always toward the middle).
    let side = select(-1.0, 1.0, ship_center.x < center().x);
    let ox = side * (750.0 + h2 * 850.0);
    let oy = (h1 - 0.5) * 1500.0;
    return ship_center + vec2f(ox, oy);
}
// Per-turret muzzle colour — cycles ice-cyan / green / teal so the small turrets
// are visibly a different type from the blue main cannons (no warm amber/red).
fn small_turret_color(idx: u32) -> vec3f {
    let k = idx % 3u;
    var c = vec3f(0.12, 0.50, 0.60);                 // darker teal
    if k == 1u { c = vec3f(0.20, 0.62, 0.45); }      // muted green
    if k == 2u { c = vec3f(0.16, 0.42, 0.78); }      // deep blue
    return c;
}

// Coverage of the three twin-barrel MAIN CANNON beams at a world-space target.
// This is shared with physics.wgsl so the blue beam that visibly crosses a fish
// or creature is the beam that damages it. Returns the strongest beam overlap
// (0..1); using max rather than sum avoids six overlapping barrels multiplying
// damage at their common cursor impact point.
fn main_cannon_coverage(target_pos: vec2f, target_radius: f32, ship_center: vec2f,
                        cursor_world: vec2f, phase: f32, t: f32, scale: f32) -> f32 {
    let ship_rot = -phase * TAU + t * 0.003 * TAU;
    var coverage = 0.0;
    for (var i: u32 = 0u; i < TURRET_COUNT; i = i + 1u) {
        let mount_ang = f32(i) * TAU / f32(TURRET_COUNT) + TAU / 24.0 + ship_rot;
        let mount_dir = vec2f(cos(mount_ang), sin(mount_ang));
        let center_pos = ship_center + mount_dir * TURRET_R * scale;
        let to_cursor_c = cursor_world - center_pos;
        let beam_len_c = length(to_cursor_c);
        if beam_len_c < 1.0 { continue; }
        let beam_dir = to_cursor_c / beam_len_c;
        let perp_dir = vec2f(-beam_dir.y, beam_dir.x);
        for (var barrel: u32 = 0u; barrel < 2u; barrel = barrel + 1u) {
            let barrel_off = select(-5.5, 5.5, barrel == 1u) * scale;
            let mount_pos = center_pos + perp_dir * barrel_off;
			let to_target = target_pos - mount_pos;
            let along = dot(to_target, beam_dir);
            let beam_len = length(cursor_world - mount_pos);
            let beam_start = 44.0 * scale;
            if along <= beam_start || along >= beam_len { continue; }
            let across = abs(dot(to_target, perp_dir));
            let hit_width = 10.0 * scale + target_radius;
            if across < hit_width {
                coverage = max(coverage, 1.0 - across / max(hit_width, 1.0));
            }
        }
    }
    return coverage;
}

// `fire` drives the ship's ambient lights (every snare); `fire_big` gates the
// big blue cannons on odd snares while the multi-colour point-defense turrets
// fire on even snares.
// ── The HULL PLATE — everything that draws onto the disk face, returned as RAW
// pre-fog HDR colour. Split out of compute_lab so the /Ship pass can BAKE it:
// this is the expensive part (brushed grain, dome shading, 12-wedge seams, the
// circuit etch, clockwork, pistons, sweeps, the lit feature rings, the rim and
// the turrets), and it is a pure function of HULL-LOCAL position — no camera, no
// resolution — so one baked plate serves every hull at every zoom.
//
// TWO PROPERTIES MAKE THE BAKE EXACT, and both must survive future edits here:
//   1. This returns col BEFORE the fog/alpha tail (ship_fog_tail). That tail runs
//      smoothsteps on lum, so it is NOT linear in col — baking the finished RGBA
//      and lerping it would smear the silhouette. Bake raw, tail live.
//   2. Every `fire` term in here is ADDITIVE (`col += ... * fire * K`), so col is
//      exactly LINEAR in fire. That is what lets the pass store two plates
//      (fire=0, fire=1) and rebuild any snare brightness with a live mix() —
//      the beat glow stays pixel-exact and still feeds bloom. If you ever make a
//      light MULTIPLY by fire, or gate one with a step(fire, ..), the mix stops
//      being exact and the plates have to grow a third sample.
// (The turret recoil `along + fire*6.0` is the one non-linear use; it shifts
// barrel geometry, so between the two plates the barrels crossfade rather than
// kick. Deliberate — invisible at murk alpha on a background hull.)
fn ship_plate(world_pos: vec2f, ship_center: vec2f, phase: f32, cursor_world: vec2f, t: f32, fire: f32, fire_big: f32, load_phase: f32) -> vec3f {
    let to_lab = world_pos - ship_center;
    let dist = length(to_lab);
    // Allow the halo to reach far behind the ship (huge soft back glow).
    if dist > LAB_R + 500.0 { return vec3f(0.0); }
    let angle = atan2(to_lab.y, to_lab.x);
    let r = dist / LAB_R;
    let aN = (angle + PI) / TAU;  // 0..1 around the disk
    // All-blue palette: a clean electric blue for primary tech lighting and a
    // brighter ice-cyan for running/warning beacons. Two cool tones (no warm
    // amber) so the whole hull reads deep blue against the ocean.
    let BLUE = vec3f(0.22, 0.52, 0.92);
    let AMBER = vec3f(0.10, 0.40, 0.52);   // darker teal secondary (was warm amber)
    // All ship lights are driven directly by `fire` (the snare): dark between
    // hits, flashing bright on each snare so they bloom through the post chain.

    // No outer halo — a back-glow at the rim would draw a faint CIRCLE around the
    // hull. There is no silhouette: only the interior lights show (their bloom in
    // the post chain gives them all the glow they need).
    if dist > LAB_R { return vec3f(0.0); }

    // ── Whole-ship rotation ──────────────────────────────────────────────────
    // The entire hull rotates as one slow unit. All four section aliases below
    // point at the same angle so existing per-feature references stay valid.
    let aN_rot = fract(aN - t * SHIP_SPEED + phase + 1.0);
    let aN_rot_s0 = aN_rot;
    let aN_rot_s1 = aN_rot;
    let aN_rot_s2 = aN_rot;
    let aN_rot_s3 = aN_rot;

    // ── Brushed-metal hull ────────────────────────────────────────────────────
    // Finished exactly like the lab tanks: a dark, cool gunmetal base with a
    // directional brushed grain (sin streaks) plus a fine hash speckle, and a
    // per-wedge albedo step so adjacent plates read as separately-fabricated.
    // No broad sheen or sub-pixel concentric grain — those washed the surface
    // out and aliased into blur; this keeps the finish dark, sharp, and crisp.
    let brush = (sin(to_lab.y * 0.06) * 0.5 + 0.5) * 0.07
              + fract(sin(to_lab.y * 12.9898 + to_lab.x * 0.1) * 43758.5) * 0.16
              + fract(sin(to_lab.x * 7.31 + to_lab.y * 3.17) * 23984.21) * 0.06;
    let plate_tint = (fract(sin(floor(aN_rot * 12.0) * 17.3 + 3.1) * 43758.5) - 0.5) * 0.05;
    let radial_fade = 1.0 - smoothstep(0.4, 1.0, r) * 0.12;
    var col = vec3f(0.100, 0.115, 0.140) * (0.90 + brush + plate_tint) * radial_fade;

    // ── Domed depth shading ───────────────────────────────────────────────────
    // Treat the disc as a shallow dome lit from the upper-left so the hull reads
    // as a solid 3D volume instead of a flat decal. `depth_shade` multiplies all
    // METAL (this base, plus the rim ring and turret steel below); the emissive
    // accent lights are added afterward and stay full-bright.
    let dome_h = sqrt(max(0.0, 1.0 - r * r));
    let surf_n = normalize(vec3f(to_lab / LAB_R, dome_h * 1.3 + 0.001));
    let light_dir = normalize(vec3f(-0.45, -0.55, 0.95));
    let ndl = clamp(dot(surf_n, light_dir), 0.0, 1.0);
    let depth_shade = 0.42 + 0.85 * ndl;
    // A soft inner ambient-occlusion ring + a brighter outer shoulder make the
    // dome feel rounded (darker just inside the rim, catching light on the rim).
    let depth_ao = 1.0 - smoothstep(0.55, 0.86, r) * 0.22 + smoothstep(0.88, 0.97, r) * 0.10;
    col *= depth_shade * depth_ao;

    // Heavy 12-wedge plate seams — recessed dark lines splitting the hull into
    // major architectural sectors (rotate with their section).
    let seg = 12.0;
    let plate_a = fract(aN_rot * seg) - 0.5;
    let plate_seam = smoothstep(0.035, 0.0, abs(plate_a)) * smoothstep(1.0, 0.10, r);
    col *= 1.0 - plate_seam * 0.55;

    // Secondary sub-plate divisions — 24 finer radial lines for surface detail.
    let sub_seg = 24.0;
    let sub_a = fract(aN_rot * sub_seg) - 0.5;
    let sub_seam = smoothstep(0.025, 0.0, abs(sub_a)) * smoothstep(0.86, 0.40, r);
    col *= 1.0 - sub_seam * 0.22;

    // Subtle radial-fade armor plate shading (each plate gets a smooth gradient
    // from inner-bright to outer-dim so the surface reads as bevelled metal).
    let plate_grad = 0.85 + 0.15 * cos(plate_a * PI);
    col *= plate_grad;

    // Crisp concentric panel grooves on the partition borders — they bracket the
    // etch panels (0.27–0.41, 0.525–0.595) and separate each lit feature ring, so
    // no groove ever crosses a lit detail (windows 0.46/0.50, beacon 0.62, data
    // plates 0.70/0.74).
    let pg1 = smoothstep(0.003, 0.0, abs(r - 0.26));
    let pg2 = smoothstep(0.003, 0.0, abs(r - 0.42));
    let pg3 = smoothstep(0.003, 0.0, abs(r - 0.52));
    let pg4 = smoothstep(0.003, 0.0, abs(r - 0.60));
    let pg5 = smoothstep(0.003, 0.0, abs(r - 0.82));
    col *= 1.0 - (pg1 + pg2 + pg3 + pg4 + pg5) * 0.35;

    // Bolt / rivet markers at the corners of each major plate (where seams meet
    // rings). The three ring radii live in different sections, so each bolt set
    // travels with its own section.
    {
        let plate_a_s1 = fract(aN_rot_s1 * seg) - 0.5;
        let plate_a_s2 = fract(aN_rot_s2 * seg) - 0.5;
        let plate_a_s3 = fract(aN_rot_s3 * seg) - 0.5;
        // Bolts sit ON the groove radii (where plate seams meet rings).
        let near_r1 = smoothstep(0.020, 0.0, abs(r - 0.42)) * smoothstep(0.04, 0.0, abs(plate_a_s1));
        let near_r2 = smoothstep(0.020, 0.0, abs(r - 0.60)) * smoothstep(0.04, 0.0, abs(plate_a_s2));
        let near_r3 = smoothstep(0.020, 0.0, abs(r - 0.82)) * smoothstep(0.04, 0.0, abs(plate_a_s3));
        let bolt_a = near_r1 + near_r2 + near_r3;
        col *= 1.0 - bolt_a * 0.30;
    }

    // ── Etched circuit/wire texture ────────────────────────────────────────
    // Spans most of the hull (r 0.22–0.84) as a VERY FAINT static texture worked
    // into the metal — fine tiny wires/traces, no colour and no lights, just a
    // busy machined finish. Each cell hashes to a N/S/E/W mask producing H/V
    // passes, L-corners, T-junctions, and + crosses (composited subtly below).
    var trench = 0.0;     // mask for "inside a trace" (darkens metal)
    var trim_mask = 0.0;  // mask for "on the edge of a trace" (bright trim)

    let R_START = 0.22;
    let R_END = 0.84;
    let r_norm = (r - R_START) / (R_END - R_START);

    if r_norm > 0.0 && r_norm < 1.0 {
        let A_BINS = 80.0;
        let R_BINS = 24.0;
        // aN_rot is the per-section rotated angle hoisted at the top of this
        // function — every cell in a section shares the same rotation, so the
        // whole section turns as a solid ring.
        let r_idx = floor(r_norm * R_BINS);
        let a_idx = floor(aN_rot * A_BINS);
        let a_local = fract(aN_rot * A_BINS) - 0.5;
        let r_local = fract(r_norm * R_BINS) - 0.5;
        let h = fract(sin(a_idx * 12.9898 + r_idx * 78.233) * 43758.5453);
        let h2 = fract(sin(a_idx * 91.345 + r_idx * 47.711 + 5.3) * 43758.5453);
        // Panel-scale variation: some hull regions are dense, others sparse
        let p_seed = fract(sin(floor(a_idx / 8.0) * 17.7 + floor(r_idx / 4.0) * 31.1) * 43758.5453);
        let density = 0.30 + p_seed * 0.30;  // 30–60% per panel region
        let on = step(h, density);
        let m = u32(h2 * 16.0) % 16u;
        let mask4 = select(0u, max(m, 1u), on > 0.5);

        let TH = 0.030;   // fine etched traces — visible, not bold
        let AA = 0.007;   // tight anti-alias band → crisp, sharp traces
        let bar_a_in = smoothstep(TH + AA, TH - AA, abs(a_local));  // inside horizontal bar
        let bar_r_in = smoothstep(TH + AA, TH - AA, abs(r_local));
        // Edges of the bars: smoothstep band on the outside
        let bar_a_edge = smoothstep(TH - AA, TH, abs(a_local)) * smoothstep(TH + AA, TH, abs(a_local));
        let bar_r_edge = smoothstep(TH - AA, TH, abs(r_local)) * smoothstep(TH + AA, TH, abs(r_local));

        let bit_n = f32(mask4 & 1u);
        let bit_s = f32((mask4 >> 1u) & 1u);
        let bit_e = f32((mask4 >> 2u) & 1u);
        let bit_w = f32((mask4 >> 3u) & 1u);

        let stub_n_in = bit_n * smoothstep(-AA, AA, r_local) * bar_a_in;
        let stub_s_in = bit_s * smoothstep(AA, -AA, r_local) * bar_a_in;
        let stub_e_in = bit_e * smoothstep(-AA, AA, a_local) * bar_r_in;
        let stub_w_in = bit_w * smoothstep(AA, -AA, a_local) * bar_r_in;
        let trace_in = clamp(stub_n_in + stub_s_in + stub_e_in + stub_w_in, 0.0, 1.0);
        let pad_in = bar_a_in * bar_r_in * step(0.5, f32(mask4));
        trench = max(trace_in, pad_in);

        // Edge trim: bright thin line along the bar edges, masked by the stub presence
        let stub_n_edge = bit_n * smoothstep(-AA, AA, r_local) * bar_a_edge;
        let stub_s_edge = bit_s * smoothstep(AA, -AA, r_local) * bar_a_edge;
        let stub_e_edge = bit_e * smoothstep(-AA, AA, a_local) * bar_r_edge;
        let stub_w_edge = bit_w * smoothstep(AA, -AA, a_local) * bar_r_edge;
        trim_mask = clamp(stub_n_edge + stub_s_edge + stub_e_edge + stub_w_edge, 0.0, 1.0);
        // (No travelling pulses — the conduit is a static etched texture only.)
    }

    // Faint etched wire/circuit texture across the WHOLE hull face — purely
    // surface detail worked into the metal: a gentle recess plus a barely-there
    // grey edge. No colour, no glow, no pulse, no lights — it just gives the
    // plating a busy machined finish under the (snare-driven) accent lights.
    // Engraved look = a recessed channel (darker) with a lit lip (brighter) so
    // it reads as etched INTO the metal, visible but not bold.
    let hull_shadow = col * 0.74;
    col = mix(col, hull_shadow, trench * 0.30);
    let rim_hilite = mix(vec3f(0.26, 0.28, 0.32), col, 0.40);
    col = mix(col, rim_hilite, trim_mask * 0.26);

    // ── Clockwork rings — thin rings of clean rotating dashes that SPIN
    // (alternating directions, faster than the hull) inside a recessed guide
    // channel, so the hull reads as moving clockwork. Mechanical steel highlights
    // (no lights), in clean plating bands clear of every lit feature ring.
    {
        // Recessed guide channels the rings ride in.
        let chan = smoothstep(0.006, 0.003, abs(r - 0.34))
                 + smoothstep(0.006, 0.003, abs(r - 0.545))
                 + smoothstep(0.006, 0.003, abs(r - 0.565))
                 + smoothstep(0.005, 0.003, abs(r - 0.72))
                 + smoothstep(0.006, 0.003, abs(r - 0.80));
        col *= 1.0 - chan * 0.30;
        // Crisp 50%-duty rotating dashes. The middle two are a MESHED PAIR —
        // counter-rotating with interleaved teeth, so they read as interlocking.
        // g4 sits at 0.72, between the two long blue data-plate strips (0.70/0.74).
        let g1  = smoothstep(0.004, 0.0, abs(r - 0.34))  * step(0.5, fract((aN_rot + t * 0.05) * 36.0));
        let g2a = smoothstep(0.004, 0.0, abs(r - 0.545)) * step(0.5, fract((aN_rot + t * 0.05) * 30.0));
        let g2b = smoothstep(0.004, 0.0, abs(r - 0.565)) * step(0.5, fract((aN_rot - t * 0.05) * 30.0 + 0.5));
        let g4  = smoothstep(0.0035, 0.0, abs(r - 0.72)) * step(0.5, fract((aN_rot - t * 0.04) * 68.0));
        let g3  = smoothstep(0.004, 0.0, abs(r - 0.80))  * step(0.5, fract((aN_rot + t * 0.035) * 44.0));
        col = mix(col, col * 1.8 + vec3f(0.02, 0.024, 0.03), (g1 + g2a + g2b + g4 + g3) * 0.6);
    }

    // ── Reciprocating pistons — a ring of cylinders whose bright heads slide in
    // and out radially (sin), in a clean plating band. Mechanical, not lights.
    {
        let pn = 18.0;
        let p_in = step(abs(fract(aN_rot * pn) - 0.5), 0.07);   // narrow piston columns
        let ph = floor(aN_rot * pn);
        let head_r = 0.365 + 0.032 * (0.5 + 0.5 * sin(t * 2.6 + ph * 1.9));
        // Recessed cylinder housing (0.35–0.41) + the sliding bright head.
        let cyl = step(0.35, r) * step(r, 0.41) * p_in;
        col = mix(col, col * 0.62, cyl * 0.4);
        let head = smoothstep(0.009, 0.0, abs(r - head_r)) * p_in;
        col = mix(col, col * 1.8 + vec3f(0.022, 0.026, 0.032), head * 0.7);
    }

    // ── Rotating scanner sweeps — two faint bright wedges slowly sweeping the
    // whole hull face (radar/sonar) in OPPOSITE directions at different speeds,
    // a big slow motion layered over the fine clockwork.
    {
        let sweep_ang = fract(aN_rot - t * 0.035);                 // rotates rel. to the hull
        let sweep = exp(-sweep_ang * 4.0) * step(0.22, r) * step(r, 0.85);
        col = mix(col, col * 1.22 + vec3f(0.006, 0.008, 0.012), sweep * 0.5);
        let sweep2_ang = fract(aN_rot + t * 0.055 + 0.5);          // opposite way, faster, offset
        let sweep2 = exp(-sweep2_ang * 5.0) * step(0.22, r) * step(r, 0.85);
        col = mix(col, col * 1.16 + vec3f(0.004, 0.006, 0.009), sweep2 * 0.4);
    }

    // ── Inner micro power cells (cyan LEDs at r=0.24) — used as a LOADING ring:
    // they light up one-by-one around the circle as `load_phase` (the beat
    // progress, 0→1) sweeps, so the ship reads as charging toward each beat (all
    // lit just as the beat lands, then resets). Replaces the all-at-once flash.
    {
        let cells = 18.0;
        let ca = fract(aN_rot_s0 * cells) - 0.5;
        let cell_dot = smoothstep(0.12, 0.0, abs(ca));
        let cell_band = smoothstep(0.005, 0.0, abs(r - 0.24));
        let lit  = step(aN_rot_s0, load_phase);                          // LEDs already filled
        let head = smoothstep(0.05, 0.0, abs(aN_rot_s0 - load_phase));   // the one lighting up now
        col += BLUE * cell_dot * cell_band * (lit * 1.0 + head * 1.6);
    }

    // ── Porthole window cluster — lives at r=0.46/0.50 (section 1).
    {
        let plate_idx = floor(aN_rot_s1 * seg);
        let inhab = step(0.5, fract(plate_idx * 0.5));
        let win_band_a = smoothstep(0.005, 0.0, abs(r - 0.46));
        let win_band_b = smoothstep(0.005, 0.0, abs(r - 0.50));
        let win_a_idx = fract(aN_rot_s1 * seg * 5.0) - 0.5;
        let win_dot = smoothstep(0.18, 0.0, abs(win_a_idx));
        let row_a = win_band_a * win_dot * inhab;
        let row_b = win_band_b * win_dot * inhab;
        // Warm cabin light — flashes on with the snare like every other light.
        col += AMBER * (row_a + row_b) * fire * 6.5;
    }

    // ── Data plate readouts — at r=0.70/0.74 (section 2).
    {
        let pa = fract(aN_rot_s2 * seg + 0.5) - 0.5;
        let in_radial = step(0.66, r) * step(r, 0.78);
        let bar1 = smoothstep(0.005, 0.0, abs(r - 0.70)) * step(abs(pa), 0.25);
        let bar2 = smoothstep(0.005, 0.0, abs(r - 0.74)) * step(abs(pa), 0.18);
        col += BLUE * (bar1 + bar2) * in_radial * fire * 6.0;
    }

    // ── Beacon ring at r=0.62 — all beacons flash together on the snare (no
    // chase/strobe), in sync with every other light.
    {
        let beacons = 36.0;
        let ba = fract(aN_rot_s2 * beacons) - 0.5;
        let beacon_dot = smoothstep(0.16, 0.0, abs(ba));
        let beacon_band = smoothstep(0.007, 0.0, abs(r - 0.62));
        col += AMBER * beacon_dot * beacon_band * fire * 6.5;
    }

    // ── Central reactor core — the ship's power plant fills the hub (r<0.20).
    // A machined well ringed by a collar, straight structural ribs, concentric
    // containment grooves, a mechanical aperture iris that opens/closes, and a
    // blue core that holds a faint constant ember and flashes on the snare in
    // sync with every other light on the ship.
    {
        let core_rot = aN_rot_s0;   // turns with the rest of the hull

        // Recessed machined well floor inside the collar.
        let well = smoothstep(0.18, 0.16, r);
        col = mix(col, vec3f(0.085, 0.095, 0.110), well);
        // Machined collar lip around the well mouth.
        let collar = smoothstep(0.165, 0.178, r) * (1.0 - smoothstep(0.185, 0.20, r));
        col = mix(col, vec3f(0.22, 0.24, 0.27), collar);
        // Blue trim on the inner lip of the collar — flashes with the snare.
        let lip = smoothstep(0.176, 0.18, r) * (1.0 - smoothstep(0.18, 0.187, r));
        col += BLUE * lip * fire * 8.0;

        // Eight straight structural ribs bracing the reactor across the well.
        let spokes = 8.0;
        let sa = fract(core_rot * spokes) - 0.5;
        let spoke = smoothstep(0.05, 0.0, abs(sa)) * well * (1.0 - smoothstep(0.16, 0.05, r));
        col = mix(col, vec3f(0.18, 0.20, 0.23), spoke * 0.8);

        // Flat concentric containment rings — precision-machined grooves, no spin.
        let ring1 = smoothstep(0.006, 0.0, abs(r - 0.060)) * step(r, 0.16);
        let ring2 = smoothstep(0.006, 0.0, abs(r - 0.100)) * step(r, 0.16);
        let ring3 = smoothstep(0.006, 0.0, abs(r - 0.140)) * step(r, 0.16);
        let rings = ring1 + ring2 + ring3;
        col = mix(col, vec3f(0.14, 0.16, 0.19), rings * 0.7);
        col += BLUE * rings * fire * 3.0;

        // Mechanical aperture iris — 6 blades whose inner edge slides in and out,
        // OPENING and CLOSING the core well like a camera shutter.
        let iris_in = 0.075 + 0.035 * (0.5 + 0.5 * sin(t * 1.4));   // inner edge 0.075..0.11
        let va = fract(core_rot * 6.0) - 0.5;
        let blade = smoothstep(0.085, 0.02, abs(va)) * step(iris_in, r)
                  * (1.0 - smoothstep(0.150, 0.158, r)) * step(r, 0.158);
        col = mix(col, vec3f(0.17, 0.19, 0.22) * depth_shade, blade * 0.75);
        // Blue-lit leading edge on each blade tip as it moves — flashes on snare.
        col += BLUE * smoothstep(0.010, 0.0, abs(r - iris_in)) * smoothstep(0.085, 0.0, abs(va)) * fire * 4.0;

        // Blue core — a faint constant ember so the hub is never pitch black,
        // then a strong surge on the snare with the rest of the lights.
        let core_glow = smoothstep(0.055, 0.0, r);
        col += BLUE * core_glow * (0.25 + fire * 14.0);
        // Tight white-hot pip at dead centre.
        col += vec3f(0.7, 0.85, 1.0) * smoothstep(0.018, 0.0, r) * (0.2 + fire * 8.0);
    }

    // ── Machined hull rim ─────────────────────────────────────────────────
    // The rim is what players see most: the gameplay ship slides in from the
    // right and usually only its edge is on screen. So it carries a clean,
    // layered, engineered edge — a recessed panel-line gap, a raised armored
    // ring with its own brushing and a bevelled crown, regular bolted segment
    // blocks divided by thin seams, a graduation scale on its own band, and
    // ice-cyan nav beacons at intervals. No blue outline (cohesive dark steel).

    // Recessed panel-line gap where the hull field meets the rim ring.
    let gap = smoothstep(0.855, 0.872, r) * (1.0 - smoothstep(0.884, 0.900, r));
    col *= 1.0 - gap * 0.65;
    // Subtle machined highlight on the outer wall of the gap (steel, not grey).
    col += vec3f(0.16, 0.18, 0.21) * smoothstep(0.900, 0.892, r) * smoothstep(0.884, 0.900, r) * 0.4;

    // Raised armored ring (0.90–1.0) with a bevelled cross-section: a darker
    // chamfer on the inner edge rising to a modest machined crown near r≈0.96,
    // then a short roll-off to the lip. Same dark blue-steel as the hull (just
    // bevel-shaded) so the rim reads as one cohesive metal — only the BLUE/AMBER
    // lights pop, not the bare metal.
    let ring_band = smoothstep(0.895, 0.905, r) * (1.0 - smoothstep(0.993, 1.0, r));
    let bevel = smoothstep(0.90, 0.962, r) * (1.0 - smoothstep(0.962, 0.998, r) * 0.55);
    // Brushed finish on the ring itself — same directional grain + hash speckle
    // as the hull (crisp, no sub-pixel concentric lines that alias to mush).
    let ring_grain = (sin(to_lab.y * 0.06) * 0.5 + 0.5) * 0.05
                   + fract(sin(to_lab.y * 12.9898 + to_lab.x * 0.1) * 43758.5) * 0.06;
    let ring_col = vec3f(0.100, 0.115, 0.140) * (mix(0.75, 1.65, bevel) + ring_grain) * depth_shade;
    col = mix(col, ring_col, ring_band);

    // Regular segment blocks: 28 raised plates split by thin recessed seams.
    let seam_seg = 28.0;
    let ra = fract(aN_rot_s3 * seam_seg) - 0.5;
    let in_seam = smoothstep(0.045, 0.02, abs(ra));   // 1 at the seam, 0 across the block
    col *= 1.0 - in_seam * ring_band * 0.45;
    // Blue seam-edge light along each segment divider — flashes with the snare.
    col += BLUE * smoothstep(0.05, 0.0, abs(ra)) * ring_band * bevel * fire * 2.0;

    // Graduation ticks that FIT INSIDE each segment plate — 4 per plate, evenly
    // spaced and clear of both the seam (sector mid, 0.5) and the bolt (plate
    // centre, 0/1), so the small rim lights sit neatly between the bigger lines.
    let bf = fract(aN_rot_s3 * seam_seg);
    let rtick = smoothstep(0.035, 0.0, abs(bf - 0.15))
              + smoothstep(0.035, 0.0, abs(bf - 0.35))
              + smoothstep(0.035, 0.0, abs(bf - 0.65))
              + smoothstep(0.035, 0.0, abs(bf - 0.85));
    let rtick_band = smoothstep(0.903, 0.907, r) * (1.0 - smoothstep(0.911, 0.915, r));
    col += BLUE * rtick * rtick_band * fire * 3.0;

    // Recessed bolt heads, one per segment block, on their OWN band (0.919–0.933,
    // clear of the ticks above and the nav beacons below).
    let bolt_band = smoothstep(0.919, 0.923, r) * (1.0 - smoothstep(0.929, 0.933, r));
    col *= 1.0 - step(abs(fract(aN_rot_s3 * seam_seg + 0.5) - 0.5), 0.10) * bolt_band * 0.5;

    // ── Rim clockwork — a moving part right at the visible outer edge (the
    // player mostly sees only the rim arc): a spinning fine gear ring in the moat.
    let moat_gear = smoothstep(0.006, 0.0, abs(r - 0.876))
                  * step(0.5, fract((aN_rot + t * 0.04) * 96.0));
    col = mix(col, col * 1.7 + vec3f(0.02, 0.024, 0.03), moat_gear * 0.6);


    // ── Hull turrets ──────────────────────────────────────────────────────────
    // Three gun turrets on the hull face at TURRET_R. Each reads clearly as a
    // turret: seated in a recessed socket, a bolted rotating base ring, a raised
    // domed body with a mantlet, and TWIN barrels that swing to aim their glowing
    // muzzles at the cursor (blue energy core between them). Ship language
    // throughout (dark blue-steel + brushed grain). Drawn LAST so it OWNS its disc.
    for (var i: u32 = 0u; i < TURRET_COUNT; i = i + 1u) {
        // TURRET_COUNT turrets evenly spaced around the hull, rotating slowly with
        // it. The `+ TAU/24` (half a plate) snaps each turret onto a hull radial
        // seam line so it sits on the ship's structure. The `- phase*TAU + t*…`
        // terms keep them attached to the hull as it spins.
        let mount_ang = f32(i) * TAU / f32(TURRET_COUNT) + TAU / 24.0 - phase * TAU + t * 0.003 * TAU;
        let mount_dir = vec2f(cos(mount_ang), sin(mount_ang));
        let mount_pos_local = mount_dir * TURRET_R;
        let p = to_lab - mount_pos_local;
        let dist_mount = length(p);
        if dist_mount > 50.0 { continue; }

        // Aim at the cursor world position.
        let mount_world = ship_center + mount_pos_local;
        let to_cursor = cursor_world - mount_world;
        let cur_len = length(to_cursor);
        if cur_len < 1.0 { continue; }
        let beam_dir = to_cursor / cur_len;
        let perp = vec2f(-beam_dir.y, beam_dir.x);
        let along = dot(p, beam_dir);
        let across = dot(p, perp);

        // Ship-matching dark blue-steel + brushed grain, dome-shaded for depth.
        let steel = vec3f(0.100, 0.115, 0.140) * depth_shade;
        let bgrain = (sin(to_lab.y * 0.06) * 0.5 + 0.5) * 0.05
                   + fract(sin(to_lab.y * 12.9898 + to_lab.x * 0.1) * 43758.5) * 0.06;

        // (1) Recessed socket — the turret is SEATED into the hull: a shaded
        // RECESSED METAL well (darker than the hull but still brushed steel, not
        // a black hole). No bright outer lip ring — the well just blends into the
        // hull at its edge.
        let socket = smoothstep(23.0, 26.0, dist_mount) * (1.0 - smoothstep(33.0, 36.0, dist_mount));
        let socket_floor = steel * (0.62 + bgrain);
        // Inner-wall shadow: a touch darker right where the well meets the body.
        let socket_sh = smoothstep(30.0, 26.0, dist_mount) * 0.18;
        col = mix(col, socket_floor * (1.0 - socket_sh), socket);

        // (2) Rotating base ring (bevelled) with bolt studs, plus a faster
        // counter-spinning gear-tooth ring on the inner shoulder — MOVEMENT.
        let ring = smoothstep(18.0, 21.0, dist_mount) * (1.0 - smoothstep(23.0, 25.0, dist_mount));
        let ring_bev = smoothstep(18.0, 22.0, dist_mount) * (1.0 - smoothstep(22.0, 25.0, dist_mount) * 0.6);
        col = mix(col, steel * (mix(0.80, 1.60, ring_bev) + bgrain), ring);
        let turret_ang = atan2(p.y, p.x) - mount_ang;   // angle in the turret's own frame
        let studs = step(abs(fract(turret_ang / TAU * 8.0 + 0.5) - 0.5), 0.10)
                  * step(18.5, dist_mount) * step(dist_mount, 21.5);
        col = mix(col, steel * 2.0, studs);
        let gear_ang = turret_ang - t * 1.7;            // spins faster than the hull
        let teeth = step(abs(fract(gear_ang / TAU * 22.0) - 0.5), 0.32)
                  * smoothstep(16.0, 17.0, dist_mount) * (1.0 - smoothstep(18.0, 19.0, dist_mount));
        col = mix(col, steel * 1.45, teeth * 0.7);

        // (3) Turret body — a raised steel dome with panel seams + a rotating
        // sensor sweep (a bright radar line with a fading trail) — MOVEMENT.
        let body = 1.0 - smoothstep(16.0, 18.0, dist_mount);
        let body_dome = 1.0 - smoothstep(0.0, 16.0, dist_mount) * 0.40;
        col = mix(col, steel * (1.35 * body_dome + bgrain), body);
        let seams = step(abs(fract(turret_ang / TAU * 4.0) - 0.5), 0.025)
                  * body * (1.0 - smoothstep(13.0, 16.0, dist_mount));
        col = mix(col, steel * 0.70, seams * 0.6);
        let sweep_ang = turret_ang - t * 2.4;
        let sw = fract(sweep_ang / TAU);
        let sweep = exp(-sw * 6.0) * body * smoothstep(3.0, 13.0, dist_mount);
        col = mix(col, steel * 1.9, sweep * 0.5);
        // Counter-rotating inner cog on the body — spins the OPPOSITE way to the
        // base gear ring, so the two mesh and the turret reads as clockwork.
        let cog_ang = turret_ang + t * 2.6;             // opposite sign to the gear teeth
        let cog_teeth = step(abs(fract(cog_ang / TAU * 12.0) - 0.5), 0.26);
        let cog = cog_teeth * smoothstep(6.5, 7.5, dist_mount) * (1.0 - smoothstep(11.0, 12.0, dist_mount));
        col = mix(col, steel * 1.5, cog * body * 0.7);
        // Tiny dark hub pin at dead centre that the cog turns around.
        col = mix(col, steel * 0.7, (1.0 - smoothstep(2.0, 3.0, dist_mount)) * body);

        // Recoil: the barrels kick back along the mount when firing.
        let recoil = fire * 6.0;
        let ar = along + recoil;

        // (4) Mantlet — raised block where the barrels emerge, with cooling vents.
        let mantlet = step(abs(across), 9.0) * step(5.0, along) * step(along, 18.0);
        col = mix(col, steel * (1.55 + bgrain), mantlet);
        let vents = mantlet * step(abs(fract(along * 0.6) - 0.5), 0.22) * step(9.0, along);
        col = mix(col, steel * 0.68, vents * 0.7);

        // (5) Twin barrels along beam_dir (recoil via `ar`), with dark bores.
        let b_off: f32 = 5.5;
        let b_half: f32 = 2.8;
        let in_len = step(0.0, ar) * step(ar, 46.0);
        let barrels = (step(abs(across - b_off), b_half) + step(abs(across + b_off), b_half)) * in_len;
        col = mix(col, steel * (1.25 + bgrain), barrels);
        let bore = (step(abs(across - b_off), 1.0) + step(abs(across + b_off), 1.0))
                 * step(12.0, ar) * step(ar, 42.0);
        col = mix(col, vec3f(0.060, 0.070, 0.086), bore * barrels);

        // (6) Blue energy core between the barrels — faint flickering ember,
        // surges when the cannons fire (odd snares).
        let ecore = step(abs(across), 3.2) * smoothstep(18.0, 11.0, along) * step(7.0, along);
        col += BLUE * ecore * (0.18 + 0.07 * sin(t * 7.0) + fire_big * 12.0);

        // (7) Blue muzzle glow at each recoiling barrel tip — surges when firing.
        let muzzle = (step(abs(across - b_off), b_half) + step(abs(across + b_off), b_half))
                   * smoothstep(40.0, 46.0, ar) * step(ar, 47.0);
        col += BLUE * muzzle * fire_big * 12.0;
    }

    // (The small point-defense MOUNTS aren't drawn on the hull face; their beams +
    // muzzle glows live in laser_render_ship. The cyan power-cell LED ring near
    // the hub serves as the loading indicator — see the cells section above.)

    return col;
}

// ── Lights in the fog ─────────────────────────────────────────────────────────
// The fog/alpha treatment, split off ship_plate so it can run LIVE over a baked
// plate (see ship_plate's header). Cheap — ~10 ops — and deliberately NOT baked:
// it smoothsteps on lum, so it is non-linear in col and would not survive the
// two-plate mix that reconstructs the snare glow.
fn ship_fog_tail(col: vec3f, r: f32, fire: f32) -> vec4f {
    // There is NO solid hull and NO disk silhouette: the alpha is driven purely by
    // BRIGHTNESS, so the dark structural body fades to nothing and only the
    // emissive LIGHTS (beacons, reactor, rim, turret cores) — plus a hint of the
    // very brightest moving-part highlights — punch through. Far back in the ocean
    // behind the fish you just see scattered station lights glimmering in the
    // murk, maybe a trace of detail. The post fog hazes them further.
    let lum = dot(col, vec3f(0.299, 0.587, 0.114));
    // Soft foggy SHAPE in deep water — you can tell something's THERE, a hazy
    // ghost sunk in a lot of murk, not a crisp disk and NOT a transparent hole.
    //  • out_col  — the dark body reads as a column of MURKY deep water (a hazy
    //               blue mass) rather than clear glass; the brighter detail and
    //               lamps keep their own colour on top.
    //  • body_a   — a soft, fairly present water-haze over the whole silhouette
    //               (so even lights-off it looks like a big shape behind lots of
    //               water), with a SOFT feathered edge → no hard-cut circle.
    //  • detail_a — the brighter structural detail (clockwork, pistons, rim,
    //               turrets): a trace always, much stronger when the snare lights
    //               blaze so the flash lights up the hull.
    //  • light_a  — the lamps themselves, solid.
    // The post fog then sinks the whole thing into the background depths.
    let murk = vec3f(0.06, 0.13, 0.19);                             // hazy deep-water tint
    let lit  = smoothstep(0.16, 0.42, lum);                         // 0 = dark body, 1 = lit
    let out_col = mix(murk + (col - vec3f(lum)) * 0.40, col, lit);  // murk when dark, true colour when lit
    let edge_soft = 1.0 - smoothstep(0.84, 1.02, r);               // soft rim → no hard circle
    let body_a   = (0.30 + 0.18 * lum) * edge_soft;
    let detail_a = smoothstep(0.15, 0.34, lum) * (0.30 + fire * 0.5);
    let light_a  = smoothstep(0.20, 0.60, lum);
    let alpha = saturate(max(max(body_a, detail_a), light_a));
    return vec4f(out_col, alpha);
}

// (The live end-to-end hull `compute_lab` — ship_plate + ship_fog_tail with no
// bake dependency — died with the Sandbox place-icon card it was the only caller
// of. The /Ship pass samples the baked ship_plate and runs ship_fog_tail itself.)

// Beam + muzzle + impact for the hull-integrated turrets. The turret bays
// and barrel breech are drawn inside compute_lab so they read as part of
// the ship; this function only handles the parts that extend past the rim.
// Mount positions must stay in sync with compute_lab's turret loop.
// `ship_center`+`phase` so every ship (primary + siblings) can fire, not just
// the primary. ship_rot matches compute_lab's turret loop (mount_ang uses
// `- phase * TAU`) so the beams stay attached to their barrels.
// THREE weapons — exactly ONE armed at a time (the ship's Helm station):
//   fire_center — CORE CANNON: one colossal beam from the reactor hub to the cursor
//   fire_big    — MAIN CANNONS: the giant blue turret lasers tracking the cursor
//   fire_small  — POINT DEFENSE: tiny multi-colour beams picking off individual
//                 fish at ship-anchored target points away from the cursor
//                 (collection happens in physics.wgsl at the same points)
// `scale` = hull draw scale (far Helm stations draw smaller): mount geometry
// shrinks with the hull, beam glow widths stay — the lasers read giant anyway.
fn laser_render_ship(world_pos: vec2f, ship_center: vec2f, phase: f32, cursor_world: vec2f, t: f32, reveal: f32, fire_big: f32, fire_small: f32, fire_center: f32, scale: f32, giant: f32, zoom: f32) -> vec3f {
    if reveal <= 0.0 { return vec3f(0.0); }
    var out = vec3f(0.0);
    let ship_rot = t * 0.003 * TAU - phase * TAU;

    // ── CORE BEAM: a colossal lance out of the reactor hub (ship centre) ──────
    // `giant` = the reactor throttle's core strength (pu.ship_w_core, steady —
    // no snare envelope): the lance's WIDTH grows with it, so the top of the
    // slider is unmistakably a different weapon from the blue cannons instead
    // of one more beam among them (Mike 2026-08-21 "middle the same one").
    if fire_center > 0.001 {
        let gw = 1.0 + 1.8 * clamp(giant, 0.0, 1.0);
        let to_cur = cursor_world - ship_center;
        let blen = length(to_cur);
        if blen > 1.0 {
            let bdir = to_cur / blen;
            let p = world_pos - ship_center;
            let along = dot(p, bdir);
            let across = dot(p, vec2f(-bdir.y, bdir.x));
            // Every clip bound needs its falloff at ~zero BEFORE the cut, or the
            // wide halo shows a hard square edge: |across| clipped well past the
            // halo sigma, and start/end fades reaching 0 exactly at the along cuts.
            if along > 0.0 && along < blen && abs(across) < 720.0 * gw {
                let crawl = sin(along * 0.05 - t * 26.0);
                let pulse = 0.75 + 0.25 * crawl;
                let sig_c = 14.0 * gw;
                let sig_g = 70.0 * gw;
                let sig_h = 240.0 * gw;
                let core = exp(-(across * across) / (sig_c * sig_c)) * 6.0;
                let glow = exp(-(across * across) / (sig_g * sig_g)) * 1.4;
                let halo = exp(-(across * across) / (sig_h * sig_h)) * 0.35;
                let start_fade = smoothstep(0.0, 90.0, along);    // hub muzzle blast covers the ramp
                let end_fade = 1.0 - smoothstep(blen - 60.0, blen, along);
                out += vec3f(0.85, 1.80, 2.60) * (core + glow + halo) * pulse * start_fade * end_fade * fire_center * reveal;
            }
            // Reactor muzzle blast — the whole hub erupts, harder at full throttle.
            let hub_d = length(p);
            let sig_m = 110.0 * gw;
            out += vec3f(1.30, 2.10, 2.90) * exp(-(hub_d * hub_d) / (sig_m * sig_m)) * fire_center * reveal;
            // Oversized impact at the cursor, growing with the throttle.
            let imp_d = length(world_pos - cursor_world);
            let sig_i1 = 52.0 * gw;
            let sig_i2 = 170.0 * gw;
            out += (vec3f(3.0, 3.3, 3.6) * exp(-(imp_d * imp_d) / (sig_i1 * sig_i1))
                  + vec3f(0.55, 1.45, 2.20) * exp(-(imp_d * imp_d) / (sig_i2 * sig_i2))) * fire_center * reveal;
        }
    }

    // ── POINT DEFENSE: tiny beams snapping to individual fish off-cursor ──────
    // Mounts interleave the main cannons on the same ring; each beam aims at its
    // small_turret_target point — the SAME point physics.wgsl collects fish at,
    // so the little lasers visibly bag whatever swims there.
    if fire_small > 0.001 {
        for (var j: u32 = 0u; j < SMALL_TURRET_COUNT; j = j + 1u) {
            let mount_ang = (f32(j) + 0.5) * TAU / f32(SMALL_TURRET_COUNT) + ship_rot;
            let mount_pos = ship_center + vec2f(cos(mount_ang), sin(mount_ang)) * SMALL_TURRET_R * scale;
            let tp = small_turret_target(j, t, ship_center);
            let to_tp = tp - mount_pos;
            let blen = length(to_tp);
            if blen < 1.0 { continue; }
            let bdir = to_tp / blen;
            let p = world_pos - mount_pos;
            let along = dot(p, bdir);
            let across = dot(p, vec2f(-bdir.y, bdir.x));
            let col = small_turret_color(j);
            if along > 0.0 && along < blen && abs(across) < 30.0 {
                let core = exp(-(across * across) / (2.2 * 2.2)) * 3.5;
                let glow = exp(-(across * across) / (10.0 * 10.0)) * 0.7;
                let end_fade = 1.0 - smoothstep(blen - 20.0, blen, along);
                out += col * (core + glow) * end_fade * fire_small * reveal;
            }
            // Muzzle dot + a bright zap pop at the locked target point.
            let mz_d = length(p);
            out += col * exp(-(mz_d * mz_d) / (9.0 * 9.0)) * fire_small * reveal * 2.0;
            let tp_d = length(world_pos - tp);
            out += (col * 2.2 + vec3f(0.6)) * exp(-(tp_d * tp_d) / (26.0 * 26.0)) * fire_small * reveal;
        }
    }

    // Main blue cannons — only fire on the snare.
    if fire_big > 0.001 {
    for (var i: u32 = 0u; i < TURRET_COUNT; i = i + 1u) {
        let mount_ang = f32(i) * TAU / f32(TURRET_COUNT) + TAU / 24.0 + ship_rot;
        let mount_dir = vec2f(cos(mount_ang), sin(mount_ang));
        let center_pos = ship_center + mount_dir * TURRET_R * scale;

        let to_cursor_c = cursor_world - center_pos;
        let beam_len_c = length(to_cursor_c);
        if beam_len_c < 1.0 { continue; }
        let beam_dir = to_cursor_c / beam_len_c;
        let perp = vec2f(-beam_dir.y, beam_dir.x);

        // TWO beams — one from each of the twin barrels (offset ±5.5 along perp),
        // so the beams + muzzle flares line up with the barrels, not the centre.
        for (var b: u32 = 0u; b < 2u; b = b + 1u) {
            let bo = select(-5.5, 5.5, b == 1u) * scale;
            let mount_pos = center_pos + perp * bo;
            let to_cursor = cursor_world - mount_pos;
            let beam_len = length(to_cursor);
            if beam_len < 1.0 { continue; }
            let p = world_pos - mount_pos;
            let along = dot(p, beam_dir);
            let across = dot(p, perp);

            // Beam from the muzzle (~44 along, hull-scaled) to the cursor. The
            // |across| clip sits well past the halo sigma and the end fade hits
            // 0 at the along cut, so no square edge shows around the glow.
            let beam_start: f32 = 44.0 * scale;
            if along > beam_start && along < beam_len && abs(across) < 260.0 {
                let crawl = sin(along * 0.09 - t * 32.0 + f32(i) * 1.7 + f32(b) * 0.9);
                let pulse = 0.65 + 0.35 * crawl;
                let core_w: f32 = 4.0;
                let glow_w: f32 = 24.0;
                let halo_w: f32 = 80.0;
                let core = exp(-(across * across) / (core_w * core_w)) * 5.0;
                let glow = exp(-(across * across) / (glow_w * glow_w)) * 1.0;
                let halo = exp(-(across * across) / (halo_w * halo_w)) * 0.24;
                let start_fade = smoothstep(beam_start, beam_start + 12.0, along);
                let end_fade = 1.0 - smoothstep(beam_len - 30.0, beam_len, along);
                let beam = (core + glow + halo) * pulse * start_fade * end_fade * fire_big;
                out += vec3f(0.40, 1.55, 2.40) * beam * reveal;
            }
            // Muzzle flare at the barrel mouth.
            let muzzle_p = mount_pos + beam_dir * beam_start;
            let muzzle_d = length(world_pos - muzzle_p);
            out += vec3f(1.10, 1.90, 2.70) * exp(-(muzzle_d * muzzle_d) / (22.0 * 22.0)) * fire_big * reveal;
        }
    }
    }

    // Convergent impact at the cursor — the blue cannons' answer to the core
    // beam's oversized hit, at a saner radius (Mike 2026-08-25 "ship laser needs
    // to obviously do something when it hits ... less crazy radius"). The old
    // fixed 32/110 sigmas were a few PIXELS at the m4 zoom-out (view half-height
    // ~ pu.zoom world units), so the hit read as nothing: floor the sigmas on a
    // fraction of the zoom so the blast keeps its on-screen size at every
    // milestone, and crackle it at beam-crawl speed so it reads as energy
    // LANDING, not a static halo. Stays well under the core beam's 52-146/170-476.
    let impact_d = length(world_pos - cursor_world);
    let sig_b1 = max(36.0, zoom * 0.09);
    let sig_b2 = max(120.0, zoom * 0.30);
    let crackle = 0.8 + 0.2 * sin(t * 34.0) * sin(t * 9.7 + 1.3);
    let impact_core = exp(-(impact_d * impact_d) / (sig_b1 * sig_b1));
    let impact_glow = exp(-(impact_d * impact_d) / (sig_b2 * sig_b2));
    out += (vec3f(2.6, 3.0, 3.4) * impact_core + vec3f(0.40, 1.35, 2.10) * impact_glow) * crackle * fire_big * reveal;

    return out;
}
