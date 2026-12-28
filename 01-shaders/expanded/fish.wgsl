// Analysis expansion, not the shipped file.
const PAL_CYAN = vec3f(0.300000012, 0.850000024, 0.949999988);
const PAL_RED = vec3f(0.949999988, 0.300000012, 0.25);
const PAL_GRAY = vec3f(0.5, 0.5, 0.550000012);
const PAL_WHITE = vec3f(0.949999988, 0.949999988, 0.949999988);
// Inferred from Odin type metadata. Stride 72 B.
struct Body {
    pos: vec2f, // +0
    vel: vec2f, // +8
    pos_prev: vec2f, // +16
    school_center: vec2f, // +24
    radius: f32, // +32
    inv_mass: f32, // +36
    damage: f32, // +40
    pop_time: f32, // +44
    hit_time: f32, // +48
    pattern: f32, // +52
    tier: f32, // +56
    school: f32, // +60
    flags: u32, // +64
    spawn_time: f32, // +68
}
// Inferred from Odin type metadata. Stride 848 B.
struct Push {
    whale_data: array<vec4f, 8>, // +0
    ink_data: array<vec4f, 4>, // +128
    bot_ability_mask: vec4u, // +192
    roster_packed: array<vec4u, 3>, // +208
    roster_split: vec4u, // +256
    species_looks: f32, // +272
    species_look_seed: f32, // +276
    screen: vec2f, // +280
    count: u32, // +288
    time: f32, // +292
    delta: f32, // +296
    mode: u32, // +300
    lab_cols: f32, // +304
    lab_rows: f32, // +308
    lab_scroll_x: f32, // +312
    lab_scroll_y: f32, // +316
    lab_zoom: f32, // +320
    scanner_on: f32, // +324
    cursor_x: f32, // +328
    cursor_y: f32, // +332
    damage_radius: f32, // +336
    scene: f32, // +340
    suck: f32, // +344
    shockwave_time: f32, // +348
    shockwave_x: f32, // +352
    shockwave_y: f32, // +356
    fish_damage: f32, // +360
    zoom: f32, // +364
    lod_fan: f32, // +368
    suck_radius: f32, // +372
    suck_strength: f32, // +376
    shockwave_radius: f32, // +380
    shockwave_strength: f32, // +384
    shockwave_duration: f32, // +388
    fish_speed_mult: f32, // +392
    beat_interval: f32, // +396
    scan_damage_mult: f32, // +400
    ring_damage_mult: f32, // +404
    level: f32, // +408
    milestone: f32, // +412
    fish_no_regen: f32, // +416
    fish_m4_legacy: f32, // +420
    fish_armor: f32, // +424
    bot_count: f32, // +428
    bot_lightning_on: f32, // +432
    bot_lasers_on: f32, // +436
    bot_event_on: f32, // +440
    obstacle_n: f32, // +444
    bot_shock_radius: f32, // +448
    bot_pull_power: f32, // +452
    laser_range: f32, // +456
    laser_width: f32, // +460
    laser_count: f32, // +464
    laser_duration: f32, // +468
    laser_spin_speed: f32, // +472
    laser_giant: f32, // +476
    laser_fan_step: f32, // +480
    turret_power: f32, // +484
    crit_chance: f32, // +488
    crit_mult: f32, // +492
    init_seed: f32, // +496
    init_max_tier: f32, // +500
    init_max_pattern: f32, // +504
    blackhole_on: f32, // +508
    whale_on: f32, // +512
    whale_time: f32, // +516
    cursor_style: f32, // +520
    jelly_count: f32, // +524
    init_fixed_pattern: f32, // +528
    init_fixed_tier: f32, // +532
    init_center_x: f32, // +536
    init_center_y: f32, // +540
    init_id_offset: f32, // +544
    sandbox_on: f32, // +548
    clip_left: f32, // +552
    clip_top: f32, // +556
    clip_right: f32, // +560
    clip_bottom: f32, // +564
    overlay_pattern: f32, // +568
    fish_name_seed: f32, // +572
    ship_off: f32, // +576
    ship_w_core: f32, // +580
    ship_w_blue: f32, // +584
    ship_w_small: f32, // +588
    ship_pan_x: f32, // +592
    ship_pan_y: f32, // +596
    ship_scale: f32, // +600
    bot_pulse: f32, // +604
    laser_power: f32, // +608
    school_density: f32, // +612
    blackhole_power: f32, // +616
    blackhole_radius: f32, // +620
    blackhole_collect: f32, // +624
    blackhole_chance: f32, // +628
    vortex_glow: f32, // +632
    bot_shock_chance: f32, // +636
    crit_blast_radius: f32, // +640
    chain_jumps: f32, // +644
    tesla_bolt: f32, // +648
    lure_runner: f32, // +652
    grip_hold: f32, // +656
    constrict_coil: f32, // +660
    grip_spent_mask: u32, // +664
    eel_wire: f32, // +668
    manta_wake: f32, // +672
    hammer_beam: f32, // +676
    hammer_t: f32, // +680
    hammer_spin: f32, // +684
    shark_refire_mask: u32, // +688
    maelstrom_burst: f32, // +692
    maelstrom_t: f32, // +696
    sonar_ping_t: f32, // +700
    sonar_power: f32, // +704
    sonar_resp_t: f32, // +708
    sonar_call_bot: f32, // +712
    spine_pulse_t: f32, // +716
    tesla_pulse_t: f32, // +720
    tesla_arc_bot: f32, // +724
    tesla_charge_t: f32, // +728
    tesla_live_t: f32, // +732
    cursor_prev_x: f32, // +736
    cursor_prev_y: f32, // +740
    manta_sweep_af: f32, // +744
    manta_sweep_headx: f32, // +748
    manta_sweep_y: f32, // +752
    manta_sweep_dir: f32, // +756
    bot_shell_mask: u32, // +760
    spin_time: f32, // +764
    creature_catch_mask: u32, // +768
    creature_easy_mask: u32, // +772
    creature_hard_mask: u32, // +776
    snake_tough: f32, // +780
    hard_tough: f32, // +784
    cursor_flee: f32, // +788
    sorter_wall_x: f32, // +792
    sorter_right_x: f32, // +796
    sorter_top_y: f32, // +800
    sorter_bot_y: f32, // +804
    sorter_pipe_x0: f32, // +808
    sorter_pipe_x1: f32, // +812
    sorter_feed_y0: f32, // +816
    sorter_feed_y1: f32, // +820
    undiscovered_mask0: u32, // +824
    undiscovered_mask1: u32, // +828
    dbg_rings: f32, // +832
    beam_lens_off: f32, // +836
    creature_regen: f32, // +840
    fish_min_radius: f32, // +844
}

// BEGIN shared.wgsl
// Shared constants and functions for fish simulation

// --- CANONICAL CONSTANTS ---
const GRID_SIZE: u32 = 512u;
const CELL_SIZE: f32 = 5.0;
// CONTACT grid resolution — the fish-vs-fish linked list only (physics.wgsl `grid`),
// NOT the coarse school grid, which stays at GRID_SIZE. Bigger for one reason: the
// contact walk reads at most 16 fish per cell, so a cell must never hold much more
// than that or fish silently stop colliding with each other.
// GRID_SIZE stretches with the camera (grid_ws) to cover the spread field, which makes
// a cell 5*grid_ws world units wide while the fish stay world-sized — at m4 (grid_ws
// ~2.3) that is ~5.3x the fish per cell the 16 cap was tuned for, so past ~zoom 4 each
// fish saw a RANDOM SUBSET of its neighbours, reshuffled every frame by the
// atomicExchange list order. At 1536 the contact grid holds a fixed 5-unit cell all the
// way out to a 3840-unit view half-extent (m4.4 at 16:9 needs 2958), so the solver at
// the abyss camera sees exactly what it sees at m1. See fgrid_ws() in physics.wgsl —
// past that extent it degrades gracefully back to stretching instead of clamping.
// 1536^2 cells x 4B = 9.4 MB (GridBuf in render.odin; MUST match FGRID_SIZE there).
const FGRID_SIZE: u32 = 1536u;
const BOUNDS: f32 = 2560.0;
// Whale exhibit tank size in cells (one per whale, top band of the lab). MUST
// match WHALE_TANK_W/H in lab.odin (whale_render.wgsl recomputes each tank rect).
const WHALE_TANK_W: f32 = 12.0;
const WHALE_TANK_H: f32 = 7.0;
const BODY_CAP: u32 = 192000u;  // must match FISH_COUNT in fish.odin (allocation only now — the fan owns density)
// Zoomed-out LOD threshold (zoom_out / push.zoom units): at/above this a fish keeps
// its exact silhouette but drops the per-fragment work that is invisible at its
// on-screen size (pattern texture fetch, eye, tail-flap animation), and the ocean
// skips the superlinear fish-fish Collide pass, which pays for the doubled count.
// MUST match FISH_LOD_ZOOM in fish.odin. 6.5 puts the ABYSS (m4.1/m4.2/m4.3, zoom
// 8.4+) on the cheap path and leaves m3.3/m3.4/m4.0 on full detail. (m4.0 sits at
// zoom 6.4, within 1% of m3.4, so the two cannot be split.)
// COST ONLY: one body draws one fish at every zoom. How many fish exist is the ONE
// DENSITY LAW in init_ocean_fish, and nothing here may scale it — the 9-fish school
// that used to live past this threshold did exactly that and buried m4 in a 9x
// over-dense mist (see the LOD comment in fish.wgsl).
const FISH_LOD_ZOOM: f32 = 6.5;
// LOD FAN-OUT spread: how far a drawn-only schoolmate sits from its simulated body,
// as a multiple of that fish's own radius (fish.wgsl `vs`). This is the "how loose is
// a school" dial — too small and each body reads as one fat blob, too large and the
// cloud stops looking like a school and starts looking like even noise. The COUNT of
// satellites is FISH_LOD_FANOUT in fish.odin (pushed as push.lod_fan); it is not a
// constant here because the density law has to divide the body count by the same
// number, and that division lives on the CPU.
// 5 was TRIED on 2026-08-01 to make the cursor's bite coherent and it read as blobs
// ("now teh fant out looks weird and didnt really fix") — back to 16. Tightening the
// cloud was treating the symptom: the cursor's bite is vague because the fan is BIG, not
// because the spread is wide, and the fan is now small enough that it does not need this.
const FAN_SPREAD: f32 = 16.0;
// ── FAN DISC SCALE — the one radius both the DRAW and the CLEARANCE must use ──
// A body's `fan` drawn fish sit on a disc of radius b.radius * FAN_SPREAD * this.
// The disc used NOT to grow with the fan, which fish.odin's governor note already
// flags as the reason the fan ceilings out at 20: "past ~20 they pile into the
// same disc instead of covering more water". It does not take 20 to show — the
// fan is 1 at m3.2, 6 at m3.4, 7 at m4.0 and 19 at m4.2, so the number of fish
// crammed into one unchanged disc goes up 19x across exactly the stretch Mike
// calls "a weird static bubbles texture". Every body becomes a KNOT with water
// between knots, and a field of knots is a foam, not an ocean.
// A sqrt(fan) widening (the density-preserving answer: F fish want F times the
// area) was tried here 2026-08-27 and REVERTED 2026-08-28: the square/circle
// collectors kill BODIES (physics.wgsl sweep), so the moment a body's ghosts
// stop hugging it, the stamp pops fish drawn well outside the shape and spares
// fish drawn inside it — Mike: "random fish being sampled in a weird way", at
// every fanned sub (m3.3+). The ghosts must stay a tight cloud around their
// body; if the foam-of-knots look needs re-solving, it has to be stamp-aware
// (e.g. the kill front widened by the same disc scale), not a wider disc.
// It also never reached m4.2 anyway — vs_sat (the split satellite pass that
// draws past FISH_LOD_ZOOM) kept the tight orbit while physics measured
// clearance against the wide span, which over-tucked clouds near every drone
// and creature (Mike: "all the fish feel clumpy and weird").
// FAR_ZOOM is the pre-existing camera term (Mike 2026-08-18 "when its zoomed out
// it seems clumpy" — the same complaint, answered then with the only handle that
// existed). Anchored ABOVE the ocean's deepest camera so it stays a sandbox-only
// widening; the fan term below is what covers the ocean.
// BOTH READERS MUST CALL THIS. fish.wgsl `vs` places the satellite with it and
// physics.wgsl measures the SATELLITE CLEARANCE span against it — if the two
// disagree, ghosts get drawn inside sharks and drones, which is the failure that
// killed the fan-out on 2026-07-31.
const FAN_SPREAD_FAR_ZOOM: f32 = 8.0;
// (An m3-window widening term lived here for a few hours on 2026-08-30 and was
// removed the same day with the m3 special-casing purge — m3 no longer fans at
// all (FISH_BODY_FAN_FROM 400), so there is nothing for it to widen.)
fn fan_disc_scale(fan: f32, zoom: f32) -> f32 {
    return max(zoom / FAN_SPREAD_FAR_ZOOM, 1.0);
}
// How much of a creature's true body radius counts as SOLID to a fish (physics.wgsl).
// 1.0 = the exact drawn silhouette. Slightly under 1 so the exclusion bites just inside
// the visible edge and a fish resting on the surface is not drawn hovering off it.
// A CONSTRAINT, not a force: it holds against ANY vortex pull and cannot oscillate the
// way an opposing force does. 0 = the old behaviour, fish swim straight through a shark.
const CREATURE_SOLID: f32 = 0.92;
// Drone hull radius as a fraction of Body.radius. bots.wgsl draws the body at exactly
// this (`visual_rad`), and the m4 solid-bot exclusion in physics.wgsl has to use the same
// number or fish either hover off the hull or sink into it. Body.radius itself is the
// bigger GAMEPLAY circle (scan/fill reach), not the thing you see.
const BOT_SOLID: f32 = 0.7;
// How much of the inward velocity the solid-body exclusion bleeds off. NOT 1.0: fully
// cancelling it overrode the vortex — the pull vanished the moment a fish touched a
// shark. At 0.5 the fish is still visibly dragged holeward along the body's flank.
const CREATURE_SOLID_DAMP: f32 = 0.5;
// The creature wake's share of the local vortex pull, ADDED to its own world force
// (physics.wgsl). Must stay BELOW 1: the net has to remain inward or fish stall on the
// crossover and buzz there, which is what max() did. This is a "both at once" dial —
// raise it for a harder bend around the body, never to out-pull the hole.
const CREATURE_VORTEX_SHARE: f32 = 0.5;
// Respawn scatter/cluster boxes reach this multiple of the visible frame. MUST be
// > 1: bound a respawn box to the window and the fish population stops exactly at
// the window rectangle, so the frame edge reads as a hard SQUARE (worst while the
// whirlpool has cleared the middle). Past 1 the fish continue off-frame and swim in.
const SPAWN_OFF_FRAME: f32 = 1.3;
// ── DEEP-ABYSS RESPAWN PLACEMENT (physics.wgsl, the m4.0+ scatter) ───────────
// A respawning fish is forbidden to land within RESPAWN_CLEAR_FRAC * min(half_w,
// half_h) of where it DIED, so an area a big effect just swept actually reads as
// cleared instead of refilling under the flash.
// 0.85 -> 0.28 on 2026-08-27. 0.85 is not "a big effect's footprint", it is most of
// the frame: at 16:9 the excluded disc has radius 0.85 * half_HEIGHT, and every
// death in the middle of the screen bans that fish from a disc covering the whole
// vertical extent and half the width. Deaths are CENTRE-BIASED by construction —
// the drones, the cursor and the whirlpools all live near the view centre — so the
// union of those discs is one hole in the middle of the frame, and the rule is a
// one-way outward pump: fish killed in the centre must reappear at the rim, fish
// killed at the rim may reappear anywhere. Run a dive with sustained volleys and
// the population migrates to the edges and stays there.
// MEASURED at 4K, m4.1, frozen round, volleys every 6 frames — speckle coverage
// (see the report) by radius in half-heights, after ~4s of fire:
//   0.85: centre(r<0.5) 0.080  rim(r>0.85) 0.154   ratio 0.52
// and Mike's own 4K capture of a live m4 dive reads the same shape, 0.06 in the
// middle against 0.40 at the rim — the dark hole he screenshotted IS this disc:
// its measured radius in that image is ~480 px against a predicted 0.85 * 1080.
// 0.28 keeps the "the swath READS as swept" job (it is still ~300 world units at
// m4.2, wider than a blast ring or a laser swath) without banning the playfield.
const RESPAWN_CLEAR_FRAC: f32 = 0.28;
// ...and the m4.0+ MAIN GAME keeps 0.85 (push.fish_m4_legacy — see fish_m4_legacy() in
// fish.odin for why that field and not push.milestone). The reasoning above is sound
// about the SHAPE and still governs every sub below m4.0 and every non-main mode, but
// the abyss was measured over full 4K dives after the change and came out worse on the
// two things this was meant to help: frame time 9.0 -> 12.8 ms at m4.0 round start, and
// tile CoV at 128px about double the baseline at every point in a dive. The narrow
// clear radius is not what fixed the dark hole in Mike's capture — the WHIRLPOOL
// exemption below it (from_hole -> clear_r 0.0) is, and that is kept on both branches.
// Cutting the radius on top of the exemption just let the abyss refill into water it
// had already emptied, which is a clumping source, not a cure.
const RESPAWN_CLEAR_FRAC_M4: f32 = 0.85;
// (fish_m4_legacy is m4.0+ only again — FISH_M4_LEGACY_FROM went 400 → 304 → 400
// within 2026-08-30. While m3.4 briefly rode the legacy dials, this 0.85 gave it
// a half-view dead disc Mike caught within the hour: "feels sparse ... something
// w respawning". If a below-m4 sub ever takes the legacy respawn again, it needs
// its own middle clear radius (~0.5), not this one — there is no fog down there.)
// Share of deep-abyss respawns allowed to SEEK occupied water (best-of-N taps by
// live_density) instead of taking the first legal uniform tap.
// A pure best-of-N — what this was — is rich-get-richer: the densest water wins
// every roll, so whatever the clear-radius pump moved to the rim then keeps
// winning, and an emptied centre can never be picked because it is empty. That is
// the amplifier on the pump above; the two together are why the middle of the
// frame, once cleared, stays cleared for the rest of the dive.
// Below 1.0 a fixed share of refills is pure-uniform, so emptied water refills at a
// rate that does not depend on how empty it is. Above 0 the rest still thicken the
// schools back up rather than materialising alone (the reading best-of-N bought).
// 0.5 = half and half. This is the dial for "do refills join schools" vs "does a
// swept area come back"; do NOT take it to 1.0 again.
const RESPAWN_DENSITY_BIAS: f32 = 0.5;
// ...and 1.0 in the m4.0+ main game (push.fish_m4_legacy), which is the UNCONDITIONAL
// best-of-4 argmax d6833e5d ran: the taps come from init_rand01_u32, which is [0,1), so
// `rand < 1.0` is always true and the `!seek_dense` early-out in physics.wgsl is dead on
// that branch — same code path, no extra predicate in the loop. The "rich get richer"
// note above is real, but at the abyss's kill rate the argmax is also the only thing
// keeping refills IN the schools; half-uniform refills materialise loners in swept water
// and that is what the CoV measurement caught getting worse. Below m4.0 the kill rate is
// low enough that 0.5 is the better trade, which is why this is a pair and not a
// replacement. Do NOT collapse the two back into one value in either direction.
const RESPAWN_DENSITY_BIAS_M4: f32 = 1.0;
// Body.flags bit 4 — "this removal STILL RESPAWNS". The m4.0+ no-regen rule
// (push.fish_no_regen) keeps a CAUGHT fish gone for the dive; this bit is how the two
// removals that are not the player landing a fish opt back in:
//   • the STRAY CLEANUP in phys_finalize — a fish that wandered outside both the world
//     box and the viewport is popped purely so it can re-enter from an edge. Without
//     the exemption, zooming in after a spread-out state would silently delete
//     everything that had drifted off.
//   • the WHIRLPOOL / BLACKHOLE INTAKE (Mike 2026-08-27: "your respawning logic
//     shouldn't apply to black hole / whirlpool"). A vortex eats thousands of fish a
//     second; folding its intake into no-regen empties the ocean within seconds of one
//     going active, which is the opposite of the ask. The hole stays a RECIRCULATOR.
// Inverted on purpose — "caught" is the default and the exceptions opt out — so a new
// weapon or prize cannot go stale by forgetting to tag itself. Cleared on every
// respawn; phys_init never sets it.
const FISH_FLAG_RESPAWNS: u32 = 16u;
// How unevenly the fish budget splits across schools (phys_init). 1.0 = every school
// the same size, which reads as a field of identical blobs; higher = a few big
// schools, most middling, a tail of near-loners. Each school is packed at its own
// size, so the big ones are physically bigger, not denser.
const SCHOOL_SIZE_SKEW: f32 = 1.6;
// How hard fish SWIM SPEED follows the camera (see fish_zoom_k in physics.wgsl).
// 0.0 = the old world-fixed speed, which reads as a crawl the moment the camera
// outruns it; 1.0 = full screen-space (identical on-screen pace at every zoom, the
// push.suck law) — TRIED 2026-07-28 and Mike: "you scaled it way way too far";
// 0.5 = the softened sqrt form, exactly what bot_zk uses for the drone suction after
// full zoom-linear was rejected there too (x2.3 at m3.4 instead of x5.3).
// This is the ONE dial for how alive the pulled-back ocean looks.
const FISH_SPEED_ZOOM: f32 = 0.5;
// Zoom at which fish start spawning as MANY schools instead of the packed
// game's few fat ones (phys_init). Sits between m3.2 (zoom 3.24, packed) and
// m3.3 (4.87, spread) — the sub where the pulled-back camera first outruns the
// fish budget and the water starts reading empty.
const FISH_SPREAD_ZOOM: f32 = 4.0;
// Coarse CREATURE grid — mirrors the fish grid but for the few large creatures, so a
// fish reads only its cell's short creature list instead of looping all MAX_BIGBODY.
// Each creature registers itself into every coarse cell within its wake reach (built
// in phys_bigbody, cleared in phys_integrate). Cell record = [count, idx0..idx_{STRIDE-1}].
// Must match CG_* in render.odin.
// CAPACITY IS NOT A PERF DIAL — IT IS CORRECTNESS. A cell that overflows silently drops
// creatures, and a fish only ever avoids what its cell lists. At m4.1 the abyss wake reach
// (see clear_mult) makes one shark cover a large share of the grid, so ~20 creatures claim
// any given cell: at the old 12x12 / 16 the list was full of whichever creatures registered
// first and every other shark was INVISIBLE to the school — the fish swam straight through
// them (Mike 2026-08-01, "m4.1 is bad now"). Sized for the m4.1 worst case with headroom;
// the fish-side loop broad-phases each entry with one dot product, so a longer list is
// mostly cheap rejects. 576 cells x 97 u32 = 223 KB.
// MEASURED, not guessed (m41_cells CPU replay of this registration over the creature
// readback, 2026-08-01): m4.1 runs 113-141 creatures and peaks at 83 in one cell; m4.3/m4.4
// peak ~57. 48 still dropped creatures in 50-90 cells at m4.1 — which is exactly the frame
// Mike sent with one shark parting the school and the next one buried in it.
const CG_SIZE:   u32 = 24u;   // 24x24 coarse cells over the world
const CG_STRIDE: u32 = 96u;   // max creatures listed per cell (fish read <= this)
const CG_COUNT:  u32 = 576u;  // CG_SIZE * CG_SIZE
const CG_REC:    u32 = 97u;   // 1 count + CG_STRIDE indices per cell
const END: u32 = 0xFFFFFFFFu;
const PI: f32 = 3.141593;
const TAU: f32 = 6.283185;
// Three SEPARATE jobs, deliberately not one dial (they were conflated on 2026-07-29 and
// every combination traded one against another):
//   BAUMGARTE          — how HARD a contact resolves. This is a SMOOTHNESS budget, not a
//                        spacing one. Above ~0.05 the corrections saturate the 1.5 clamp
//                        in phys_collide almost every frame, and a permanent 1.5/frame
//                        shove is ~90 u/s of injected velocity — visible jitter. 0.20 was
//                        tried and rejected on exactly that ("still really jittery").
//                        It is also the only lever of the three the eye could pick out
//                        on 2026-07-29: capping the collision velocity feedback in
//                        phys_finalize read as no change at all, and 1.30 vs 1.60
//                        contact scale likewise. But it needs ZOOM SCALING, not one
//                        value — 0.005 was better zoomed in and worse zoomed out on the
//                        same afternoon, because the crowd a contact sits in grows with
//                        the camera (SCHOOL_POP_ZOOM) while the resolve rate did not.
//   FISH_CONTACT_SCALE — how FAR APART fish rest, as a multiple of touching. Spacing
//                        belongs here: it widens the contact distance instead of shoving
//                        harder, so schools open up with no extra per-frame motion.
//   PENETRATION_SLOP   — overlap ignored entirely; fine trim on the rest distance.
// ZOOM-SCALED in phys_collide (see "THE CONTACT SOLVER FOLLOWS THE CAMERA"): this is
// the CLOSE-CAMERA value, ramping linearly with the zoom ratio up to the MAX below.
// One flat number could not serve both ends — 0.005 is Mike's zoomed-in pick and 0.02
// the zoomed-out one, on the same afternoon.
const BAUMGARTE: f32 = 0.005;
const BAUMGARTE_ZOOM_MAX: f32 = 0.02;
const FISH_CONTACT_SCALE: f32 = 1.60;
// m3.3-m3.4 DRAW-ONLY fish size (fish.wgsl vs + vs_sat). Physics radius is untouched:
// contact rest distance is 1.6x touching, so a 1.25x sprite still sits inside the gap.
// PER SUB, sized to hold the ON-SCREEN fish size of m3.2 (Mike 2026-09-02 "m3.3
// feels more zoomed in than m3.2 now" at a flat 1.25): the camera steps 3.29 →
// 3.45 → 4.2 across m3.2/m3.3/m3.4, so the lift tracks it — m3.3 x1.12 lands fish
// at ~1.07x their m3.2 screen size, m3.4 x1.25 at ~0.98x. Same fish on screen, more
// water around them: bigger without reading as a zoom.
// m3.2 x1.07 (2026-09-02, "m3.2 should be similar to m3.3"): m3.2 now carries m3.3's
// body count, and this lands its fish at exactly m3.3's on-screen size (1.07 at 3.29 ==
// 1.12 at 3.45), so the two subs read as the same water with a little more of it.
fn fish_m3_sprite_lift(milestone: f32) -> f32 {
    let mid = milestone >= 3.25;
    let late = milestone >= 3.35;
    return select(select(1.07, 1.12, mid), 1.25, late);
}
const PENETRATION_SLOP: f32 = 0.05;
// SHOCK TRANSFER (phys_collide) — how a blast CASCADES through a school. A contact
// closing faster than SHOCK_SPEED hands SHOCK_TRANSFER of the excess to the fish it
// hits, as velocity; that fish then closes on its own neighbours, so the wave walks
// outward a rank per frame and decays on the normal 0.98 drag. The threshold is what
// keeps ordinary schooling smooth — podmates close at a few units/s and never trip it,
// so this is silent until something violent happens. Raise TRANSFER for a wave that
// carries further, raise SPEED to make it pickier about what counts as a shock.
// SPEED must sit ABOVE the fastest ordinary closing speed or everyday schooling trips
// it and the whole ocean twitches — fish cruise 20-70 u/s, so two schools crossing head
// on already close at ~140. 30 was tried and it made things jittery, not lively.
const SHOCK_SPEED:    f32 = 200.0;
const SHOCK_TRANSFER: f32 = 0.90;
// How much of the trip threshold is ALSO withheld from what gets passed on. The gate has
// two jobs and they are not the same job: deciding whether a contact counts as a shock,
// and deciding how much energy survives the handoff. They used to be one number — mag was
// (closing - shock_gate) — so a contact that just cleared the gate handed on ~nothing and
// the wave died at rank one, and even a hard hit bled a FULL gate (~530 u/s at m4.1) per
// rank. That is why a blast moved the fish it touched and their neighbours barely stirred
// (Mike 2026-08-01: "the fish that push againt the nearby should cause liek ripple like
// effect ... the other fish nearby seems lke its not"). At 0.35 the trip threshold is
// completely unchanged — ordinary schooling still never fires it — but once something
// violent DOES happen, most of the closing speed carries into the neighbour, so the wave
// walks several ranks out before the 0.98 drag eats it. This is the "how far does it
// carry" dial; SHOCK_SPEED remains the "what counts as violent" dial.
// 0.6: the pushed fish have to SHOVE THE ONES AROUND THEM, not slide over them ("name
// ksure collide with the other fish around it not just draw over"). At 1.0 (the original
// math) a contact handed on its closing speed MINUS a full gate, so a fish shoved by the
// cursor arrived at its neighbour with nothing left to give and the clearing was a hole
// punched through a crowd that never reacted. 0.6 is deliberately short of the 0.35 that
// was live when m4.1 lagged — enough that the shove visibly propagates a few ranks, not
// so much that a blast keeps accelerating fish across the whole school and piles them up
// against the containment edge.
// 1.0 == the original math exactly (mag = closing - shock_gate), i.e. propagation OFF.
// 0.35 and 0.6 were both live when m4.1 fell over ("m4.1 overdraw is fragine. you broke it
// again", Mike 2026-08-01). The mechanism fits: a shove that carries rank to rank keeps
// accelerating fish outward until they stack against the containment edge, and a stack is
// hundreds of quads on the same pixels with nothing for early-Z to reject. Left OFF until
// there are real per-pass GPU numbers — this is the one lever that turns it off outright.
const SHOCK_GATE_KEEP: f32 = 1.0;
// ...OFF is M4-ONLY now (Mike 2026-09-01: "when i hit bot the fish go flying without
// interacting it should be like them ripple and bounce off each other. this happens
// with lots of fish in some scenarios"). The overdraw stack that turned it off is an
// m4.1 problem — the abyss volley rate plus a near-screen-sized school; M1-M3 never
// showed it. Below m4.0 the collide pass uses THIS value: the 0.6 the 08-01 note picked
// as the feel ("shove visibly propagates a few ranks, not a blast that keeps
// accelerating across the whole school"). phys_collide selects on push.milestone.
const SHOCK_GATE_KEEP_EARLY: f32 = 0.6;
// How hard a fish with NO neighbours in scan range hunts its school back down
// (phys_finalize). 1.0 = the old amble, which left visible strays drifting in open
// water once FISH_CONTACT_SCALE loosened the packing enough to drop fish out of the
// scan. Scales both the pull and its ceiling, so >1/0.7 lets a straggler outrun cruise
// speed on the way home.
const LOST_REJOIN: f32 = 3.5;
// How school POPULATION grows with the camera pulling back (phys_init). 0 = the old
// fixed 55-fish school, which dissolves into an even carpet of confetti once the abyss
// camera can see thousands of them at once. 2 = constant apparent size — school radius
// goes as sqrt(pop), so pop must go as zoom^2 to hold its on-screen footprint. Lower it
// for more, smaller schools; this changes GROUPING only, never the fish count.
const SCHOOL_POP_ZOOM: f32 = 2.0;
// (A SCHOOL_POP_ZOOM_CAP at 6.4 — m4.2+ split into ~2.6x more m4.0-sized schools —
// lived here 08-27→08-28 chasing "m4.2 fish feel clumpy". Deleted with the abyss
// brightness revert: the clump read was the brightness carpet, Mike's own "maybe
// its fish being more dark hid it" was right, and the many small schools moved
// visibly quicker than the 08-25 big slow ones ("it also feels faster? something
// just feels off"). If school grouping needs work again, test the MOTION at m4.2,
// not just a still frame.)
const SCHOOL_FP_SCALE: f32 = 64.0;   // fixed-point scale for positions
const SCHOOL_VEL_SCALE: f32 = 256.0;  // fixed-point scale for velocities

// Bot count (bots read from dedicated bot_buf)
const BOT_COUNT: u32 = 16u;

// Jellyfish - collectible physics objects (separate buffer)
const JELLY_COUNT: u32 = 128u;

// Tank fish for game over screen
const TANK_FISH_START: u32 = 55000u;
const TANK_FISH_PER_TIER: u32 = 2000u;
const TANK_FISH_COUNT: u32 = 8000u;
const TANK_FISH_END: u32 = TANK_FISH_START + TANK_FISH_COUNT;

// Zap particles - fish that fly to cursor when collected
const ZAP_FISH_START: u32 = 63000u;
const ZAP_FISH_COUNT: u32 = 300u;
const ZAP_FISH_END: u32 = ZAP_FISH_START + ZAP_FISH_COUNT;
// The LAST slots of zap_buf are pop-AOE BLAST events (creature-prize customs:
// SPINE BURST / TENDRIL CHAIN / FRENZY BITE — physics.wgsl spawn_blast). Plain
// zaps stay off them (spawn_zap mods by ZAP_FISH_COUNT - BLAST_SLOTS); zap.wgsl
// never draws them (blast entries carry radius 0.05, under its 0.1 validity gate).
const BLAST_SLOTS: u32 = 8u;
const ZAP_DELAY: f32 = 0.22;
const ZAP_STAGGER: f32 = 0.03;
const ZAP_STAGGER_COUNT: u32 = 6u;

// Whale constants + functions live in whale.wgsl (included by physics.wgsl and
// bots.wgsl). Ship/lab rendering lives in ship.wgsl (included by post.wgsl).

// --- COLOR PALETTE (auto-generated from palette.odin via //#palette directive) ---
//#palette

// --- HELPERS ---

// 1D sin-based hash returning pseudo-random float
fn hash11(n: f32) -> f32 { return fract(sin(n) * 1343758.5453); }
// 2D hash returning pseudo-random vec2
fn hash21(p: vec2f) -> vec2f { return vec2(hash11(dot(p, vec2(127.1, 311.7))), hash11(dot(p, vec2(269.5, 183.3)))); }
// "Shadertoy" 2D-to-1D hash — the classic `fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453)`.
// Use for film grain, dither, ad-hoc noise. (Distinct from hash21 above which uses different prime constants.)
fn noise21(p: vec2f) -> f32 { return fract(sin(dot(p, vec2f(12.9898, 78.233))) * 43758.5453); }

// sin remapped from [-1,1] to [0,1] — ubiquitous for pulse animations.
fn norm_sin(x: f32) -> f32 { return 0.5 + 0.5 * sin(x); }

// RGB phase triplet — three sinusoids 120° apart in [0,1], for rainbow / cycling hues.
fn rgb_phase(hue: f32) -> vec3f {
    return vec3f(norm_sin(hue), norm_sin(hue + 2.094), norm_sin(hue + 4.189));
}

// 2-triangle quad vertices, indexed by @builtin(vertex_index) 0..5.
// UV-space (0..1): for textured / per-pixel-UV quads.
// NDC-space (-1..1): for centered axis-aligned screen quads.
const QUAD_VERTS_UV  = array<vec2f, 6>(vec2f(0, 0), vec2f(1, 0), vec2f(0, 1), vec2f(1, 0), vec2f(1, 1), vec2f(0, 1));
const QUAD_VERTS_NDC = array<vec2f, 6>(vec2f(-1,-1), vec2f(1,-1), vec2f(-1,1), vec2f(1,-1), vec2f(1,1), vec2f(-1,1));
// World center position (half bounds)
fn center() -> vec2f { return vec2f(BOUNDS * 0.5); }

// God-ray shaft intensity radiating from the sun, in screen UV. Lives here rather
// than in post.wgsl because the FISH pass needs the same field: post lights the water
// with it, fish.wgsl dims the fish that are OUTSIDE it (FISH_UNLIT_DIM), and the two
// must be the same shafts or the light and the dark don't line up.
fn compute_shaft_strength(uv: vec2f, t: f32, aspect: f32) -> f32 {
    let sun = vec2f(0.5 + sin(t * 0.1) * 0.3, -0.2);
    let to = (sun - uv) * vec2f(aspect, 1.0);
    let sa = atan2(to.y, to.x);
    var rays = sin(sa * 8.0 + t * 0.3) * 0.5 + 0.5;
    rays *= sin(sa * 16.0 - t * 0.5) * 0.5 + 0.5;
    rays *= rays;
    let fall = 1.0 - smoothstep(0.0, 1.5, length(to));
    return rays * fall;
}
// How dark an Ocean fish goes when it is neither in a light shaft nor in the cursor's
// intake — 1.0 = the old flat brightness everywhere. 0.60 was too dark to read a
// PATTERN through: dimming preserves the contrast RATIO but shrinks the absolute
// difference between a fish's stripes and its body, and near-black those differences
// stop being visible at all. 0.75 keeps the lit/unlit separation while leaving the
// markings legible. The shafts were already ADDING
// light to the fish they cross (fs_composite); this is the other half of that contrast,
// so the water reads as lit columns over dark ocean instead of an evenly bright field,
// and the fish you are actually working on are the ones you can see.
const FISH_UNLIT_DIM: f32 = 0.75;
// ...but the dim is only half of a contrast: it needs the LIGHT it's contrasting
// against, and before m2.4 that light doesn't exist yet. The rig's drones (the
// MACHINE light, the brightest thing in the frame) and the hull only arrive from
// m2.4, and the early ocean is sparse — so pre-m2.4 the dim had nothing to play
// off and just made a near-empty black frame darker ("before m2.4 fish too dark").
// Ramped in over the EARLY WINDOW below, so the early ocean sits at the old flat
// brightness and the dim lands exactly as the gear that lights it does.

// THE EARLY-OCEAN WINDOW. m2.4 is where the rig arrives — hull, drone lamps, the
// zoom floor walking out — and it's also where the fish budget gets big enough for
// the water to look populated. Everything the early, empty, gear-less ocean needs
// compensated rides this one ramp so the handover happens on a single sub with no
// visible step: the unlit dim above fades IN across it, and the school bands below
// relax OUT of their early tightening. Sandbox/demo push milestone 4.0, so they are
// past the window and untouched.
const FISH_EARLY_MS_LO: f32 = 2.0;
const FISH_EARLY_MS_HI: f32 = 2.4;
// How far the roam/home bands (physics.wgsl) shrink at the start of that window.
// Same lever WAKE CURRENT pulls (dens_k) — it tightens grouping by giving a school
// less room to spread, not by shoving fish harder, so no extra per-frame motion.
// The early ocean's few schools were reading as loose scatter over black water
// ("before m2.4 make fish group together more in schools"). 0.55 tightened each
// clump but the frame still read as scatter, because tighter bands only shrink a
// school — they can't make it BIGGER. 0.30 was the second pass and it went too far,
// but that was the x6 population below doing it, not this: with the population back
// at x2.5 the schools are the right SIZE and only needed drawing in. 0.32 is that
// second tighten, kept just off 0.30 so the roam still has somewhere to go.
const SCHOOL_EARLY_TIGHT: f32 = 0.32;
// ...and the other half, which is what actually makes it read as a SCHOOL: cut the
// early budget into far fewer, far fatter masses. per_school (phys_init) is 55 at
// the opening camera, which turned m1's small fish budget into a dozen scattered
// specks. Total fish is untouched — this is GROUPING only, the same knob
// SCHOOL_POP_ZOOM turns for the abyss camera. Relaxes to 1.0 by m2.4, where the
// budget is big enough to fill the water on its own.
// x6 was TRIED and rejected from both ends of the window on 2026-07-29: at m1 it
// gathered the whole budget into one blob ("almost too clumped esp at start"), and
// by m2.x — where the budget is already large — 6x-fatter schools simply merged
// into a wall of fish with no gaps between them ("too much a mess"). The multiplier
// has to stay small enough that schools grow but still have WATER between them,
// because the gaps are what makes them read as separate schools at all.
const SCHOOL_EARLY_POP: f32 = 2.5;
// EARLY COLOUR POP (fish.wgsl, same ramp): the palettes were mixed for the late
// ocean, where a fish is one of thousands and the frame gets its colour from sheer
// mass. Pre-m2.4 there are a handful of schools on black water, and at that count
// the same pastels read as dusty rather than as species you want to go and catch.
// Saturation, not brightness, is the lever — the unlit dim above already restored
// the VALUE, and pushing value further just greys toward white. Both fade to 0 by
// m2.4, so the shipped late-game look is byte-identical.
const FISH_EARLY_SAT:   f32 = 0.50;   // extra saturation, as a multiple of the pull away from luma
const FISH_EARLY_VIVID: f32 = 0.10;   // small value lift under it so the saturation doesn't darken
// How much brighter a fish gets at the top of the speed-tint window (fish.wgsl), on
// top of the orange tint that window already applies. Speed is the third light source
// alongside the shafts and the intake — see the `lit` term there.
const FISH_SPEED_BRIGHT: f32 = 0.9;
// ...scaled DOWN in the early ocean (fish.wgsl `hot_ms`), on the same window as
// everything else here. Pre-m2.4 a drone pull read as a wash of red: the tint and the
// lift run at full strength on every fish hauled in, and the EARLY COLOUR POP below
// then multiplies that saturation on top ("less red on pull before m2.4"). Scales BOTH
// speed terms — the orange tint mix and the red lift — so the fish still visibly heat
// up as they accelerate, just nowhere near saturation. 1.0 by m2.4, so the shipped
// late-game look is byte-identical.
const FISH_EARLY_HOT: f32 = 0.35;
// Extra brightness on fish under (and just around) the cursor, ABOVE the undimmed
// baseline — the scanner carries its own pool of light. See fish.wgsl `cursor_lit`.
const FISH_CURSOR_BRIGHT: f32 = 0.42;
// OFF. Every value tried read as over-saturation while pulling — the scanner is a
// LIGHT, and brightness alone is what it should change. Kept as a named dial rather
// than deleted so it is obvious this was decided, not overlooked.
const FISH_CURSOR_SAT: f32 = 0.0;
// Extra brightness on fish standing in the cursor's INTAKE, above the undimmed
// baseline. Separate dial from the cursor halo because the suck reach is much wider
// than the bracket — see fish.wgsl `intake`.
const FISH_INTAKE_BRIGHT: f32 = 0.40;
// Per-channel weight for the speed brightness gain (fish.wgsl). MUST stay red-heavy:
// an even (1,1,1) gain clips all three channels together and the fish goes white,
// which is what the suction read as. Red clipping first — green and blue still well
// under 1 — is what keeps a saturating fish RED. The speed TINT colour itself is
// unchanged and stays inline at its original (1.0, 0.5, 0.1) / 0.6 mix.
const FISH_HOT_GAIN: vec3f = vec3f(1.0, 0.30, 0.10);
// Drones + their beams as light sources (physics.wgsl stamps the level into flags
// bits 22-25, fish.wgsl reads it): how much brighter a lit fish gets, and the cold
// beam-blue the spill tints toward so the light reads as coming from the gear.
const FISH_MACHINE_BRIGHT: f32 = 1.00;
const FISH_MACHINE_COL: vec3f = vec3f(0.35, 0.70, 1.0);
// ── ABYSS FISH LIGHTING (m4.0+, the whirlpool-lit abyss) ─────────────────────
// The abyss replaces the whole `in_ocean` light rig (unlit dim + shaft/cursor/machine
// lifts) with ONE per-fish term resolved in the vertex shader — see the ABYSS TINT
// block in fish.wgsl `vs` and its twin in `vs_sat`. Both sites MUST read these two
// constants or bodies and satellites light differently and the fan reads as two
// populations. `lq` (whirlpool proximity, flags bits 9-13) drives it:
//     ab_mul = FISH_ABYSS_UNLIT + FISH_ABYSS_LIT * lit
// UNLIT is the floor a fish in OPEN water sits at. BACK AT 0.42 (2026-08-28): it
// was lifted to 0.72 on 2026-08-27 for "fish too dark at the end levels", and that
// lift was DOUBLY wrong. First, it never fixed the darkness — the SPECK GAIN block
// below measured the real cause the same evening (fish pixel coverage, not this
// floor) and fixed it there. Second, it flattened the whirlpool lighting from a
// 2.9x lit/unlit ratio to 1.7x, which erased the one light STRUCTURE the abyss
// has: dark open water with fish igniting as the holes drag them in. Mike caught
// the flattening within a day ("the holes seemed better lighting up fish nicer
// before ... now its just whole screen and feels almost too chaotic"). So: the
// floor stays LOW for contrast. (The speck gain this note once pointed at as the
// legibility dial is deleted too — see the SPECK GAIN tombstone below. If the
// abyss ever reads "too dark" again, the answer is per-species palette work,
// NOT this floor and NOT a blanket gain.)
// LIT keeps the fully-lit peak the brightest water in the frame: the vortex mouth
// is where the eye goes; the heat/core bands above carry the "about to be eaten" read.
// 2026-09-02 (Mike: "m4.0+ make fish a bit brighter" then "more but during
// whirlpool when others red, make the non red ones less bright like it was"):
// UNLIT stays 0.42 — the open-water fish next to a feeding hole are the dark
// half of the contrast and lifting them (tried at 0.46 the same hour) read wrong.
// LIT 0.78 -> 1.00, peak 1.20 -> 1.42: the brightness goes ONLY to fish the
// whirlpool is lighting, so the ratio sharpens to ~3.4x instead of flattening.
// 2026-09-03 (Mike "make the fish slightly brighter m4+"): another notch on the
// same dial — LIT 1.00 -> 1.12 (peak 1.54, ratio ~3.7x). UNLIT still untouched.
const FISH_ABYSS_UNLIT: f32 = 0.42;
const FISH_ABYSS_LIT:   f32 = 1.12;
// ── SPECK GAIN — DELETED 2026-08-28 ──────────────────────────────────────────
// A x1.55 per-fish brightness lift on speck-sized fish lived here 08-27→08-28
// (fish_speck_gain, called from both fish `vs` sites), built on a 4K "pop"
// measurement showing m3.4+ fish sinking into the wash as they shrink to 1-3px.
// The measurement was real, but the cure was one of the three stacked sources
// (with the average-mask LOD colour and the fog footprint freeze, both also
// reverted) that turned the m4 abyss's dark-water/light-pool structure into a
// uniform bright carpet — Mike, after fans-going screenshots against 08-25:
// "just replace all of it the darkness blurryness etc". A lit-gated version
// (full gain in the light pools, 30% in the dark) was tried the same day and
// still read worse than 08-25's plain darkness. If far-fish legibility comes
// back as a complaint, fix it per-species in fish_skin.wgsl's palettes, not
// with any blanket brightness term — this is the third rejected variant of
// that idea (flat lift, chroma boost, size-keyed gain).
// Drone ambient glow, shared by the DRAWN pass (bots.wgsl vs_glow/fs_glow) and the
// physics lamp that lights the fish — they must agree or the light and the lit don't
// line up. Radius = bot radius * MULT * sqrt(zoom/1.2), level = IDLE + fill * CHARGE
// with the volley flash over the top.
// 4 body-radii — a LAMP: a small tight halo sitting on the drone, not an area light.
// The walk to get here: 12 was a pool over a chunk of the frame, 5 vanished, 7 read as
// a wide ambient haze ("the ambient light is weird, it should be small glow around the
// bot like a lamp"). Small radius + a steep core is what makes a bulb read as a bulb.
const GLOW_R_MULT: f32 = 4.0;
const GLOW_IDLE:   f32 = 0.10;
const GLOW_CHARGE: f32 = 0.12;
// (A chroma multiplier on the fish's own colour was TRIED on 2026-07-29 and REVERTED
// at 1.35 — Mike: "the fish way over saturated, i can't see pattern". Boosting chroma
// around the luminance drives channels into clipping, and the pattern lives in exactly
// those channel DIFFERENCES, so the markings flatten out as the colour intensifies.
// fish_skin.wgsl already budgets both chroma and luminance per palette; that is where
// a species' colour is decided, not here.)

// ── OCEAN DEPTH FOG FOOTPRINT (post.wgsl fs_composite) ───────────────────────
// The composite's distance fog measures WORLD distance from the camera centre
//     fog_ndc = ndc * vec2(aspect, 1) * zoom          (zoom = 160 * zoom_out)
// against FIXED world thresholds, then mixes that far toward FOG_COL. That is a
// depth haze only while the frame is small in world units. It is not: the frame
// GROWS with zoom, so the far threshold walks inward across the picture until the
// fog is no longer "the edge of visibility" but a flat mix over the whole
// playfield. Measured half-diagonal of the frame in world units:
//     m3.2 zoom 519  -> 1058     m3.4 zoom 1012 -> 2064
//     m4.0 zoom 1024 -> 2088     m4.2 zoom 1664 -> 3393
// FOG_NEAR/FAR are 200/800, so the share of the frame sitting at FULL fog goes
// from a corner treatment at m3.2 to essentially everything from m3.4 on.
//
// THIS IS THE "fish too dark in the late game" TERM (Mike, three times). It is
// not a brightness problem, which is why two multiplier passes did not land: a
// 0.7 mix toward a deep NAVY takes 70% of every fish pixel's own colour away and
// replaces it with the water's hue, so the fish lose their SEPARATION from the
// water rather than their brightness. Measured at 4K, fish pixels isolated by a
// high-pass against a 33px local blur, this one line alone (fog forced to 0):
//     sub    contrast over local bg      fish RED
//     m3.2   0.0915 -> 0.1079  (+18%)    0.279 -> 0.382
//     m3.4   0.0954 -> 0.1471  (+54%)    0.199 -> 0.359
//     m4.0   0.0973 -> 0.1478  (+52%)    0.292 -> 0.499
//     m4.2   0.1015 -> 0.1796  (+77%)    0.268 -> 0.534
// Note the SHAPE of that column: the fog costs m3.2 (Mike's "looks right"
// reference) 18% and m4.2 77%. The step tracks the camera, not the milestone —
// which is also why it did not show up in a per-sub ablation gated on m4.0.
//
// A FOOTPRINT FREEZE was the 08-27 answer (FOG_ZOOM_FREEZE: thresholds riding
// the camera past m3.2 so the haze stayed a frame-edge treatment) — REVERTED
// 2026-08-28. The full-fog band covering the m4 playfield is not a bug in the
// abyss's look, it IS the abyss's look: fans-going screenshots against the
// 08-25 build showed the frozen-fog frame as flatly brighter and busier, and
// Mike asked for the darkness back wholesale ("just replace all of it the
// darkness blurryness etc"). The measurements above stay true — the fog does
// cost m4.2 fish 77% of their contrast — but that veil is the intended mood,
// and the whirlpool light pools are what carve fish out of it.
const FOG_NEAR_WORLD: f32 = 200.0;   // no fog inside this world radius
const FOG_FAR_SPAN:   f32 = 600.0;   // ...ramping to full over the next this many
const FOG_COL: vec3f = vec3f(0.02, 0.08, 0.15);
const FOG_PEAK: f32 = 0.7;           // strongest mix toward FOG_COL

// ── Creature compound hitboxes ───────────────────────────────────────────────
// Each creature kind is several sub-circles in creature-local quad space
// (x, y in [-1,1], radius as a fraction of the quad half-size) instead of one
// fat circle, so fish interact with the body's actual shape. CSUB_OFF/CSUB_CNT
// index CSUB by kind 0..15. Keep in sync with the silhouettes in the creature
// shaders — toggle dbg_creature_rings (debug mode in creature_bracket.wgsl)
// to see them overlaid on the art.
const CSUB: array<vec3f, 76> = array<vec3f, 76>(
    // 0 pufferfish (1)
    vec3f(0.0, 0.0, 0.46),
    // 1 shark (6)
    vec3f(0.45, 0.0, 0.13), vec3f(0.2, 0.01, 0.17), vec3f(-0.05, 0.02, 0.18),
    vec3f(-0.3, 0.03, 0.13), vec3f(-0.55, 0.05, 0.09), vec3f(-0.8, 0.1, 0.08),
    // 2 dolphin (5)
    vec3f(0.45, 0.0, 0.12), vec3f(0.15, 0.02, 0.16), vec3f(-0.15, 0.0, 0.14),
    vec3f(-0.42, 0.0, 0.09), vec3f(-0.65, 0.0, 0.08),
    // 3 turtle (4)
    vec3f(0.45, 0.0, 0.10), vec3f(0.2, 0.0, 0.22), vec3f(-0.05, 0.02, 0.26), vec3f(-0.35, 0.0, 0.16),
    // 4 stingray (5)
    vec3f(0.4, 0.0, 0.10), vec3f(0.15, 0.01, 0.18), vec3f(-0.15, 0.0, 0.14),
    vec3f(-0.55, 0.0, 0.06), vec3f(-0.8, 0.02, 0.04),
    // 5 eel (6)
    vec3f(0.65, 0.0, 0.11), vec3f(0.4, 0.0, 0.12), vec3f(0.15, 0.0, 0.12),
    vec3f(-0.12, 0.0, 0.11), vec3f(-0.4, 0.0, 0.10), vec3f(-0.65, 0.0, 0.08),
    // 6 seahorse (5)
    vec3f(0.05, 0.45, 0.13), vec3f(0.1, 0.15, 0.13), vec3f(0.07, -0.1, 0.14),
    vec3f(-0.02, -0.32, 0.10), vec3f(0.05, -0.5, 0.09),
    // 7 jellyfish (2)
    vec3f(0.0, 0.2, 0.3), vec3f(0.0, -0.25, 0.18),
    // 8 whale (9) — dense chain along the spine + a belly circle
    vec3f(0.55, -0.04, 0.22), vec3f(0.34, -0.06, 0.26), vec3f(0.10, -0.06, 0.26),
    vec3f(-0.12, -0.05, 0.22), vec3f(-0.32, -0.04, 0.17), vec3f(-0.5, -0.02, 0.13),
    vec3f(-0.65, 0.0, 0.10), vec3f(-0.78, 0.0, 0.10), vec3f(0.22, -0.26, 0.13),
    // 9 hammerhead (6)
    vec3f(0.55, 0.01, 0.10), vec3f(0.3, 0.0, 0.13), vec3f(0.0, 0.0, 0.16),
    vec3f(-0.3, 0.02, 0.12), vec3f(-0.55, 0.05, 0.09), vec3f(-0.78, 0.1, 0.08),
    // 10 swordfish (5) (bill free)
    vec3f(0.35, 0.0, 0.11), vec3f(0.1, 0.0, 0.13), vec3f(-0.18, 0.0, 0.11),
    vec3f(-0.45, 0.02, 0.08), vec3f(-0.68, 0.05, 0.07),
    // 11 narwhal (5)
    vec3f(0.35, 0.0, 0.15), vec3f(0.05, 0.0, 0.17), vec3f(-0.25, 0.0, 0.13),
    vec3f(-0.55, 0.0, 0.09), vec3f(-0.72, 0.0, 0.08),
    // 12 manta (4) (wings flap free)
    vec3f(0.5, -0.02, 0.09), vec3f(0.2, 0.0, 0.16), vec3f(-0.15, 0.0, 0.10), vec3f(-0.45, 0.0, 0.05),
    // 13 squid (5)
    vec3f(0.55, 0.0, 0.09), vec3f(0.3, 0.0, 0.11), vec3f(0.0, 0.0, 0.12),
    vec3f(-0.3, 0.0, 0.11), vec3f(-0.55, 0.0, 0.09),
    // 14 angler (2)
    vec3f(0.1, 0.0, 0.3), vec3f(-0.45, 0.0, 0.12),
    // 15 sea snake (6)
    vec3f(0.65, 0.0, 0.07), vec3f(0.4, 0.0, 0.08), vec3f(0.12, 0.0, 0.08),
    vec3f(-0.16, 0.0, 0.08), vec3f(-0.44, 0.0, 0.08), vec3f(-0.7, 0.0, 0.07),
);
const CSUB_OFF: array<u32, 16> = array<u32, 16>(0u, 1u, 7u, 12u, 16u, 21u, 27u, 32u, 34u, 43u, 49u, 54u, 59u, 63u, 68u, 70u);
const CSUB_CNT: array<u32, 16> = array<u32, 16>(1u, 6u, 5u, 4u, 5u, 6u, 5u, 2u, 9u, 6u, 5u, 5u, 4u, 5u, 2u, 6u);

// Stroke cycle (s) per kind — MUST mirror the physics locomotion cycles — and
// tail-sway amplitude (quad units) for the kinds that swim with their tail.
// Rear sub-circles ride the body's bend wave so a beating tail physically
// sweeps through the water (and bats fish) where the art shows it.
const CSUB_CYC: array<f32, 16> = array<f32, 16>(
    2.5, 3.0, 2.6, 3.1416, 2.856, 2.094, 1.0, 4.0, 3.0,
    2.8, 1.6, 4.2, 4.488, 2.0, 1.0, 1.571);
const CSUB_SWAY: array<f32, 16> = array<f32, 16>(
    0.0, 0.13, 0.13, 0.0, 0.0, 0.16, 0.0, 0.0, 0.13,
    0.12, 0.09, 0.11, 0.0, 0.0, 0.0, 0.16);

// Sub-circle local position with the tail-sway animation applied (phase from
// the physics stroke clock: t = push-time, dart_t = the body's stroke stamp).
// The whale (kind 8) mirrors its ray-marched SDF wave EXACTLY (whale.wgsl
// W_GetDist: y -= sin(x*1.3 + t*0.6) * (x*0.7-0.6)^2 * 0.09, in SDF units;
// whale_creature.wgsl maps quad → SDF with half 3.9, centre 0.08 and runs the
// visual on the same push clock).
fn csub_local_anim(kind: u32, dart_t: f32, t: f32, sub: vec3f) -> vec2f {
    if kind == 8u {
        // Mirror W_GetDist exactly: its wave runs on swim.x = sdf_x - 1 (the
        // body is shifted before warping), and warping the SAMPLE (y -= s)
        // moves the rendered body by +s — so the rings follow +s.
        let wx = (sub.x * 3.9 + 0.08) - 1.0;
        let vv = wx * 0.7 - 0.6;
        return vec2f(sub.x, sub.y + sin(wx * 1.3 + t * 0.6) * (vv * vv) * 0.09 / 3.9);
    }
    // Mirrors the cruisers' whale-character wave: sin(x*2.5 - phase) with the
    // (x - 0.35)^2 * 0.10 envelope (CSUB_SWAY > 0 just gates sway on).
    let gate = step(0.001, CSUB_SWAY[kind]);
    let vv2 = sub.x - 0.35;
    let amp = vv2 * vv2 * 0.10 * gate;
    let ph = ((t - dart_t) / CSUB_CYC[kind]) * 6.2832;
    return vec2f(sub.x, sub.y + sin(sub.x * 2.5 - ph) * amp);
}

// Sub-circle → world space: same head-first orientation as creature_orient()
// (forward = heading, dorsal flips when facing left, matching the drawn body).
// Also returns the circle's own sway VELOCITY (numerical derivative — valid
// for every kind's sway formula) so a sweeping tail imparts push.
// The creature quad half-size is |size| * 16.8 * 0.5 (size in fish-lengths).
struct CSubW { pos: vec2f, r: f32, vel: vec2f }
fn csub_world_anim(cpos: vec2f, cangle: f32, csize: f32, kind: u32, dart_t: f32, t: f32, sub: vec3f) -> CSubW {
    let half = abs(csize) * 16.8 * 0.5;
    let d = vec2f(cos(cangle), sin(cangle));
    let f = select(1.0, -1.0, d.x < 0.0);
    let perp = vec2f(-d.y, d.x) * f;
    let l0 = csub_local_anim(kind, dart_t, t, sub);
    let l1 = csub_local_anim(kind, dart_t, t + 0.06, sub);
    var o: CSubW;
    o.pos = cpos + (d * l0.x + perp * l0.y) * half;
    o.r = sub.z * half;
    o.vel = perp * ((l1.y - l0.y) / 0.06) * half;
    return o;
}
// Soft-edged circle falloff from dist to rad with softness width
fn soft_circle(dist: f32, rad: f32, soft: f32) -> f32 { return clamp(1.0 - smoothstep(max(rad - soft, 0.0001), rad, dist), 0.0, 1.0); }

// LURE RUNNER (angler prize): how far the lure-knot has run out along its beam,
// 0..1 of the run length, from the volley's trigger_time. Used by bots.wgsl (the
// drawn comet) and physics.wgsl (the kill zone) — they MUST agree.
// The knot rides a SPINNING beam, so its world speed is radial AND tangential
// (r * spin). The old flat fract(t * 0.55) ramp ignored that: the tangential term
// outruns the radial one past ~r 550, so the knot visibly ACCELERATED down the
// run and then snapped back to the drone mid-volley when fract() wrapped. One
// eased-out run per volley instead — the radius slows exactly as the sweep speeds
// up, so the knot holds a near-constant screen speed and settles dangling at the
// beam tip (Mike 2026-07-28 "the turning feels weird, not taking the spin into
// account, different animation curve maybe").
// The run OUTLIVES the volley by LURE_TAIL: the beams snap off and the lure light
// keeps gliding outward in the dark, still fishing, then fades. That's where the
// prize's presence comes from — widening its bite instead just wiped the screen
// (Mike 2026-07-28 "before it was better, just make it last longer").
// CEILING: fish.odin flips bot_pop_time negative at laser_duration + 0.5 (the
// drone's cycle end) and BOTH the draw and the kill key off that pop_time, so
// 0.5 is the longest tail available without holding the drone's cycle open —
// which would slow its refire. Don't raise this without raising cycle_end too.
const LURE_TAIL: f32 = 0.5;   // seconds the light keeps running after the beam dies
fn lure_run_len(laser_duration: f32) -> f32 { return laser_duration + LURE_TAIL; }
fn lure_run_u(trigger_time: f32, run_len: f32) -> f32 {
    let inv = 1.0 - clamp(trigger_time / run_len, 0.0, 1.0);
    return 1.0 - inv * inv;
}
// d(lure_run_u)/dt — the knot's radial speed in run-lengths per second, so the
// comet trail can be spaced against its REAL (radial + tangential) motion.
fn lure_run_du(trigger_time: f32, run_len: f32) -> f32 {
    let inv = 1.0 - clamp(trigger_time / run_len, 0.0, 1.0);
    return 2.0 * inv / run_len;
}
// Fade for the lure's own life: in fast at the volley, out over the tail's last
// third. Replaces the beam's laser_on for the knot, which now outlives it.
fn lure_on(trigger_time: f32, run_len: f32) -> f32 {
    return smoothstep(0.0, 0.02, trigger_time) * smoothstep(run_len, run_len - LURE_TAIL * 0.45, trigger_time);
}



// END shared.wgsl
// BEGIN fish_skin.wgsl
// fish_skin.wgsl — the fish COLOR PALETTE and its six colour-morph recipes.
//
// Included by fish.wgsl (the real fish body) AND box.wgsl (the Lab research bar,
// whose slots are skinned with the pattern of the species scanned in them — Mike
// 2026-07-26: "make the texture of the bar the pattern of the fish"). One copy of
// the data, so a slot's colours can never drift from the fish's own.
// Do NOT include shared.wgsl here — the callers already have it where needed.

// Color palettes (base, accent1, accent2) for each pattern.
//
// 2026-07-31 (Mike, "some contrast overblown in some species esp green and blue
// ones", MILESTONE 1): M1's cast is REVEAL slots 0..12 in physics.wgsl —
// patterns 20, 21, 22, 34, 35, 0, 1, 2, 3, 4, 17, 18, 19 — not 0..12, so check
// that table before judging which palettes an early player actually sees.
//
// THE BASE (stop 0) IS THE ONLY THING TONED. Mike: "make actual patterns on fish
// contrasty and pop like before but keep the base color" — a whole school shares
// its body colour, so an overbright base is what floods the screen, while the
// MARKINGS are what let you pick one fish out of the mass ("this blue looks bad i
// can't even see fish that well"). So stops 1 and 2 and the PAL_P marking weights
// are all at their original full-pop values here; only c0 came down, on the three
// that flooded: 34 (its dark-green body is lifted 1.18x by morph 4, which ALSO
// swaps the loud yellow out for the quiet brown, so nothing breaks the green up),
// 1 and 18 (electric blue / navy bodies).
//
// Deliberately NOT touched: 20 (blue/gold/mint) and 35 (deep purple/rose) were
// toned once and put back. Mike: "it's ok to mix, it can make saturated pop a bit"
// — a uniformly desaturated scene is its own failure, so this is per-species and
// never a blanket pass. The other 31 palettes are untouched.
const PAL = array<vec3f, 144>(
    vec3(0.98,0.55,0.15), vec3(0.95,0.7,0.4), vec3(0.45,0.25,0.1),
    vec3(0.11,0.28,0.76), vec3(0.12,0.16,0.30), vec3(0.95,0.85,0.05),
    vec3(0.98,0.95,0.20), vec3(1.0,0.8,0.18), vec3(1.0,1.0,0.6),
    vec3(0.55,0.22,0.18), vec3(0.95,0.9,0.85), vec3(0.2,0.1,0.05),
    vec3(0.2,0.25,0.2), vec3(0.95,0.4,0.08), vec3(0.08,0.05,0.04),
    vec3(0.78,0.72,0.32), vec3(0.10,0.16,0.28), vec3(0.95,0.70,0.25),
    vec3(0.05,0.25,0.65), vec3(0.9,0.35,0.0), vec3(0.0,0.85,0.65),
    vec3(0.08,0.7,0.78), vec3(0.85,0.22,0.45), vec3(0.55,0.95,0.35),
    vec3(0.05,0.05,0.08), vec3(0.3,0.85,0.75), vec3(0.95,0.8,0.05),
    vec3(0.02,0.25,0.65), vec3(0.05,0.8,0.45), vec3(0.95,0.9,0.25),
    vec3(0.75,0.6,0.35), vec3(0.2,0.7,0.85), vec3(0.05,0.25,0.65),
    vec3(0.75,0.85,0.95), vec3(0.1,0.2,0.6), vec3(0.95,0.8,0.2),
    vec3(0.06,0.14,0.18), vec3(0.0,0.72,0.90), vec3(0.85,0.18,0.20),
    vec3(0.95,0.35,0.2), vec3(1.0,0.65,0.4), vec3(0.8,0.05,0.5),
    vec3(0.05,0.05,0.18), vec3(0.58,0.2,0.95), vec3(0.95,0.85,1.0),
    vec3(0.02,0.08,0.25), vec3(0.55,0.7,0.9), vec3(0.95,0.8,0.15),
    vec3(0.95,0.45,0.1), vec3(1.0,0.65,0.35), vec3(0.95,0.9,0.75),
    vec3(1.0,0.9,0.35), vec3(0.05,0.05,0.05), vec3(0.95,0.75,0.3),
    vec3(0.05,0.13,0.38), vec3(0.3,0.8,0.95), vec3(0.95,0.8,0.2),
    vec3(0.5,0.65,0.8), vec3(0.1,0.15,0.2), vec3(0.95,0.95,0.7),
    vec3(0.24,0.30,0.22), vec3(0.94,0.52,0.18), vec3(0.12,0.65,0.58),
    vec3(0.05,0.25,0.4), vec3(0.9,0.7,0.25), vec3(0.3,0.9,0.7),
    vec3(0.9,0.4,0.35), vec3(0.1,0.35,0.6), vec3(0.95,0.85,0.7),
    // New palettes 23-35
    vec3(0.08,0.45,0.5),  vec3(0.95,0.55,0.35), vec3(0.92,0.88,0.75), // 23: Deep teal + coral + cream
    vec3(0.75,0.78,0.82), vec3(0.08,0.12,0.35), vec3(0.9,0.75,0.2),   // 24: Silver + navy + gold
    vec3(0.35,0.42,0.18), vec3(0.85,0.55,0.15), vec3(0.18,0.12,0.06), // 25: Olive + burnt orange + brown
    vec3(0.92,0.9,0.85),  vec3(0.8,0.15,0.18), vec3(0.15,0.15,0.18),  // 26: Pearl + crimson + charcoal
    vec3(0.82,0.7,0.45),  vec3(0.08,0.08,0.06), vec3(0.9,0.65,0.15),  // 27: Sand + black + amber
    vec3(0.15,0.1,0.55),  vec3(0.7,0.72,0.8),  vec3(0.45,0.2,0.7),   // 28: Indigo + silver + violet
    vec3(0.1,0.55,0.5),   vec3(0.3,0.85,0.45), vec3(0.92,0.88,0.78), // 29: Teal + green + cream
    vec3(0.1,0.45,0.95),  vec3(0.4,0.9,0.25),  vec3(0.05,0.05,0.08), // 30: Electric blue + lime + black
    vec3(0.95,0.5,0.45),  vec3(0.15,0.6,0.55), vec3(0.92,0.92,0.9),  // 31: Coral pink + teal + white
    vec3(0.25,0.3,0.12),  vec3(0.95,0.6,0.1),  vec3(0.9,0.85,0.7),   // 32: Dark olive + orange + cream
    vec3(0.4,0.48,0.62),  vec3(0.75,0.48,0.2),  vec3(0.9,0.88,0.8),  // 33: Slate blue + copper + ivory
    vec3(0.10,0.27,0.17), vec3(0.92,0.85,0.2),  vec3(0.4,0.25,0.1),  // 34: Forest green + yellow + brown
    vec3(0.25,0.08,0.4),  vec3(0.9,0.45,0.55),  vec3(0.92,0.78,0.25),// 35: Deep purple + rose + gold
    // New species 36-47. Bases stay cool/neutral; warm appears only as small accent
    // stops (39 halo, 43 seam, 45 checks, 46 core), keeping the 60/30/10 budget.
    vec3(0.04,0.07,0.16), vec3(0.55,0.9,0.95),  vec3(0.75,0.8,0.85),  // 36: Abyss navy + photophore cyan + silver belly
    vec3(0.5,0.45,0.3),   vec3(0.92,0.9,0.8),   vec3(0.15,0.12,0.08), // 37: Taupe + cream grout + dark dorsal
    vec3(0.6,0.65,0.55),  vec3(0.2,0.14,0.1),   vec3(0.95,0.93,0.85), // 38: Sage grey + umber saddles + cream belly
    vec3(0.35,0.45,0.55), vec3(0.05,0.05,0.08), vec3(0.95,0.8,0.25),  // 39: Blue-grey + black disk + gold halo
    vec3(0.2,0.42,0.45),  vec3(0.05,0.1,0.22),  vec3(0.85,0.88,0.9),  // 40: Steel teal + navy squiggle + silver
    vec3(0.08,0.1,0.28),  vec3(0.3,0.35,0.5),   vec3(0.95,0.92,0.75), // 41: Deep indigo + slate haze + starlight
    vec3(0.65,0.72,0.62), vec3(0.06,0.3,0.3),   vec3(0.95,0.95,0.9),  // 42: Pale silver-green + dark teal bars + white seam
    vec3(0.25,0.3,0.45),  vec3(0.9,0.85,0.75),  vec3(0.95,0.55,0.25), // 43: Slate + cream + orange seam
    vec3(0.3,0.45,0.35),  vec3(0.08,0.12,0.1),  vec3(0.85,0.8,0.55),  // 44: Olive-teal + dark maze + khaki wash
    vec3(0.9,0.88,0.8),   vec3(0.55,0.12,0.2),  vec3(0.2,0.25,0.35),  // 45: Cream + wine checks + slate tail
    vec3(0.28,0.22,0.4),  vec3(0.85,0.82,0.9),  vec3(0.95,0.75,0.3),  // 46: Dusk violet + pale rings + warm core
    vec3(0.3,0.38,0.5),   vec3(0.95,0.85,0.3),  vec3(0.1,0.14,0.2),   // 47: Grey-blue + yellow zigzag + dark dorsal
);

const PAL_P = array<vec4f, 48>(
    vec4(1.0,0.9,0.06,-0.05), vec4(0.85,1.0,0.6,0.35), vec4(0.45,0.2,12.0,0.25),
    vec4(0.95,0.5,7.0,0.28), vec4(0.95,0.55,3.5,0.25), vec4(1.0,0.8,0.07,0.25),
    vec4(0.85,0.75,16.0,0.0), vec4(0.6,0.65,0.45,0.0), vec4(1.0,0.9,5.0,0.35),
    vec4(0.8,0.7,6.0,0.35), vec4(0.9,0.45,7.0,0.3), vec4(0.9,0.35,6.5,0.0),
    vec4(0.9,0.7,0.12,0.35), vec4(0.7,0.6,0.35,0.55), vec4(0.8,0.7,4.0,0.35),
    vec4(0.75,0.55,0.62,0.55), vec4(0.85,0.55,5.0,0.25), vec4(0.95,0.5,3.0,0.0),
    vec4(0.8,0.6,4.0,0.6), vec4(0.6,0.5,6.0,0.35), vec4(0.9,0.35,0.45,0.7),
    vec4(0.85,0.7,5.0,0.0), vec4(0.65,0.55,7.0,0.5),
    // New patterns 23-35
    vec4(0.9,0.7,8.0,0.3),    // 23: Chevron
    vec4(0.85,0.6,6.0,0.4),   // 24: Scales
    vec4(0.7,0.5,3.0,0.35),   // 25: Dappled
    vec4(0.95,0.8,0.5,0.45),  // 26: Half-split
    vec4(0.9,0.65,4.5,0.3),   // 27: Leopard
    vec4(0.8,0.4,14.0,0.0),   // 28: Pinstripes
    vec4(0.65,0.55,3.5,0.4),  // 29: Marble
    vec4(0.95,0.8,3.0,0.45),  // 30: Ocelli
    vec4(0.85,0.7,5.0,0.3),   // 31: Bands
    vec4(0.9,0.6,6.0,0.25),   // 32: Tiger
    vec4(0.75,0.5,8.0,0.2),   // 33: Speckled
    vec4(0.8,0.65,5.0,0.35),  // 34: Net
    vec4(0.6,0.45,2.5,0.5),   // 35: Cloud
    // New patterns 36-47: (accent1_strength, accent2_strength, param1, param2)
    vec4(0.95,0.8,9.0,0.24),  // 36: Photophore rows
    vec4(0.9,0.6,3.5,0.35),   // 37: Reticulated net
    vec4(0.9,0.7,2.5,0.55),   // 38: Saddles
    vec4(0.95,0.9,0.22,0.93), // 39: Tail ocellus
    vec4(0.9,0.75,7.0,3.0),   // 40: Mackerel
    vec4(0.6,0.95,4.5,0.45),  // 41: Constellation
    vec4(0.9,0.8,4.0,0.3),    // 42: Staggered bars
    vec4(0.9,0.85,0.7,0.5),   // 43: Oblique split
    vec4(0.85,0.5,4.0,4.0),   // 44: Labyrinth
    vec4(0.85,0.5,5.0,0.2),   // 45: Checkerboard
    vec4(0.8,0.9,5.0,0.18),   // 46: Bullseye
    vec4(0.95,0.6,3.5,0.4),   // 47: Zigzag line
);

// The three palette stops for pattern `bp` under colour morph `mi` (0..5). Morph 0
// is the base palette; the rest are channel-rotation recipes that keep the six
// clearly tellable apart (mirrored by school_morph/school_mask_slice in fish.odin,
// so the fused type name always matches the look).
fn fish_morph_pal(bp: u32, mi: u32) -> mat3x3f {
    var c0 = PAL[bp * 3u];
    var c1 = PAL[bp * 3u + 1u];
    var c2 = PAL[bp * 3u + 2u];
    if mi == 1u {        // AZURE — accents rotate cool
        c1 = mix(c1, c1.zxy, 0.62);
        c0 = c0 * 0.92;
    } else if mi == 2u { // EMBER — accents rotate warm
        c1 = mix(c1, c1.yzx, 0.62);
        c2 = mix(c2, c2.zxy, 0.30);
    } else if mi == 3u { // DUSK — dusk body, accents deepen
        c0 = c0 * 0.68;
        c2 = mix(c2, c2.yzx, 0.45);
    } else if mi == 4u { // SUNLIT — bright body, accent swap
        let t1 = c1; c1 = c2; c2 = t1;
        c0 = c0 * 1.18;
    } else if mi == 5u { // INK — inverted-feel: dark accents on lifted body
        c1 = mix(c1, vec3f(0.10, 0.08, 0.14), 0.45);
        c0 = c0 * 1.08;
        c2 = mix(c2, c2.zxy, 0.55);
    }
    return mat3x3f(c0, c1, c2);
}

// The finished body colour for a pattern: palette stops + the per-pattern marking
// WEIGHTS (PAL_P.xy — how strongly each accent shows), given a pattern-mask sample.
// fish.wgsl's body and box.wgsl's research-bar skin both go through this, so a slot
// can't drift from the fish (Mike: "the patterns aren't matching").
fn fish_skin_color(bp: u32, mi: u32, m: vec2f) -> vec3f {
    let pal3 = fish_morph_pal(bp, mi);
    let pp = PAL_P[bp];
    return mix(mix(pal3[0], pal3[1], m.x * pp.x), pal3[2], m.y * pp.y);
}

// END fish_skin.wgsl

// Coordinate convention: world Y+ is up, screen Y+ is down
// Clip space: Y+ up (WebGPU standard)

@group(0) @binding(0) var<uniform> push: Push;
@group(0) @binding(1) var<storage, read> fish_buf: array<Body>;
@group(0) @binding(2) var pattern_tex: texture_2d_array<f32>;
@group(0) @binding(3) var pattern_samp: sampler;

// Module scope to avoid DX12 dynamic indexing issues
// fish uses shared QUAD_VERTS_UV — alias kept for less churn at call sites.
const QUAD_VERTS = QUAD_VERTS_UV;

// Pattern layout, mirroring fish.odin (which #asserts these exact numbers):
// 0..47 fish species, 48 jelly, 49 meatfish, 50..64 creature collect buckets.
// Only fish and the meatfish ever reach a fish body — see fish_base_pattern.
const FISH_PAT_COUNT: u32 = 48u;
const JELLY_PAT: u32      = 48u;
const MEAT_PAT: u32       = 49u;

// Pattern -> the species slot the fish TABLES are indexed with. Every fish path
// went through its own copy of this clamp before, each spelling out the magic
// numbers again (`min(..., 37u)` then `select(.., 29u, ..== 37u)`), which is
// precisely what made adding species dangerous. One place now.
// Meatfish aliases Marble (29) for shape, tail and pattern gen — only its palette
// differs. The final min() is a hard guarantee that the result indexes the
// 48-entry tables, so a creature bucket or a jelly can never read off the end.
fn fish_base_pattern(p: u32) -> u32 {
    let is_meat = p == MEAT_PAT;
    return min(select(p, 29u, is_meat), FISH_PAT_COUNT - 1u);
}

// How far behind the fish the tail reaches, from the body radius already scaled by the
// species size_mult. The speed term is a WORLD constant, not a multiple of the radius,
// so a small fish's tail is a much bigger fraction of its own length — which is why the
// vertex stage sizes its quad off THIS rather than off the radius alone (see the tail
// reach note in `vs`). One definition, so the quad and the coverage can never drift.
fn fish_tail_len(r: f32, spd: f32) -> f32 {
    return r * 1.5 + min(min(spd, 40.0) * 0.2, 5.0);
}

// Reference view height the lab's distance measures are taken in (the headless /
// smallest supported window). Keeps the rack read identical on every monitor.
const LAB_REF_H: f32 = 540.0;

struct VsOut {
    @builtin(position) pos: vec4f,
    @location(0) local: vec2f,
    @location(1) vel: vec2f,
    @location(2) radius: f32,
    @location(3) @interpolate(flat) id: u32,
    @location(4) damage: f32,
    @location(5) pop_time: f32,
    @location(6) @interpolate(flat) pattern: u32,
    @location(7) world_pos: vec2f,
    // x: tank_center_y (lab scenes). yzw: LOD body colour, resolved PER FISH in the
    // vertex shader — only written on the ocean past FISH_LOD_ZOOM, the one place fs
    // reads it. The palette resolve is 4 dynamically-indexed const-array fetches plus
    // the morph chain, exactly the per-fragment work the LOD path exists to skip; the
    // two halves share a slot because the device pins maxInterStageShaderVariables at
    // 16 (main.odin) and scene 1 / scene 2 never read each other's half.
    @location(8) @interpolate(flat) tank_lod: vec4f,
    @location(9) hit_time: f32,
    @location(10) @interpolate(flat) flags: u32,
    @location(11) inv_mass: f32,
    @location(12) @interpolate(flat) mask_slice: u32,
    @location(13) spawn_time: f32,
    // ABYSS TINT, resolved PER FISH in the vertex shader (see below). fs applies it as
    // one multiply-add. flat: it is constant across the fish, so there is nothing to
    // interpolate.
    @location(14) @interpolate(flat) abyss_mul: vec3f,
    @location(15) @interpolate(flat) abyss_add: vec3f,
}

// Shape parameters: (aspect, head_curve, tail_curve, unused)
const SHAPES_A = array<vec4f, 48>(
    vec4(1.1, 0.3, 0.4, 0.5), vec4(1.3, 0.4, 0.5, 0.7), vec4(1.4, 0.3, 0.4, 0.8),
    vec4(1.2, 0.2, 0.3, 1.0), vec4(1.1, 0.2, 0.5, 0.45), vec4(1.5, 0.5, 0.45, 1.2),
    vec4(1.15, 0.2, 0.3, 0.6), vec4(1.0, 0.1, 0.4, 0.5), vec4(1.35, 0.4, 0.5, 0.7),
    vec4(1.05, 0.5, 0.6, 0.65), vec4(1.2, 0.1, 0.2, 0.3), vec4(1.15, 0.3, 0.4, 0.6),
    vec4(1.15, 0.4, 0.5, 0.6), vec4(1.05, 0.4, 0.5, 0.6), vec4(1.3, 0.1, 0.2, 0.15),
    vec4(1.0, 0.5, 0.7, 0.55), vec4(1.2, 0.2, 0.3, 0.8), vec4(1.45, 0.5, 0.5, 0.7),
    vec4(1.5, 0.4, 0.5, 0.9), vec4(1.0, 0.55, 0.7, 0.55), vec4(0.9, 0.4, 0.5, 0.4),
    vec4(1.1, 0.3, 0.4, 0.7), vec4(1.25, 0.2, 0.3, 0.55),
    // New body shapes 23-35
    vec4(1.8, 0.15, 0.2, 0.3),  // 23: Eel-like (very elongated)
    vec4(0.8, 0.6, 0.7, 0.8),   // 24: Disc/angelfish (short, round)
    vec4(1.6, 0.25, 0.3, 0.5),  // 25: Torpedo (sleek)
    vec4(0.95, 0.55, 0.25, 0.9),// 26: Big-head (round head, thin tail)
    vec4(1.1, 0.45, 0.55, 0.75),// 27: Teardrop (elegant)
    vec4(1.7, 0.2, 0.15, 0.35), // 28: Slim dart (very thin)
    vec4(1.0, 0.35, 0.45, 1.1), // 29: Chunky (thick, wide)
    vec4(1.3, 0.5, 0.6, 0.65),  // 30: Crescent (curved profile)
    vec4(0.85, 0.45, 0.5, 0.7), // 31: Stubby (short, round)
    vec4(1.4, 0.15, 0.35, 0.6), // 32: Arrow (pointy)
    vec4(1.25, 0.6, 0.65, 0.45),// 33: Flat (wide, flat)
    vec4(1.05, 0.3, 0.35, 0.95),// 34: Barrel (thick)
    vec4(1.65, 0.35, 0.4, 0.4), // 35: Ribbon (long, wavy)
    // New species 36-47 — bodies spread across the silhouette range.
    vec4(1.35, 0.30, 0.40, 0.70), // 36: Lantern (slim, deep-sea)
    vec4(0.90, 0.55, 0.60, 0.95), // 37: Netted (rounded, sturdy)
    vec4(1.15, 0.50, 0.35, 0.85), // 38: Saddled (broad back)
    vec4(1.05, 0.45, 0.50, 1.00), // 39: Falseye (balanced)
    vec4(1.55, 0.28, 0.30, 0.60), // 40: Mackerel (fast torpedo)
    vec4(1.25, 0.40, 0.45, 0.80), // 41: Constellation (long, calm)
    vec4(0.95, 0.50, 0.55, 0.90), // 42: Barred (deep-bodied)
    vec4(1.20, 0.35, 0.40, 0.75), // 43: Split (mid dart)
    vec4(1.00, 0.48, 0.52, 0.95), // 44: Labyrinth (rounded)
    vec4(0.85, 0.60, 0.65, 0.85), // 45: Checker (disc-like)
    vec4(1.10, 0.42, 0.48, 1.05), // 46: Bullseye (chunky)
    vec4(1.70, 0.22, 0.20, 0.45), // 47: Zigline (ribbon-thin)
);

// dorsal_pos, tail_fork, tail_len, size_mult
const SHAPES_B = array<vec4f, 48>(
    vec4(0.0, 0.3, 1.0, 1.0), vec4(0.1, 0.5, 0.9, 1.0), vec4(0.0, 0.4, 0.8, 1.0),
    vec4(-0.1, 0.2, 1.1, 1.0), vec4(0.2, 0.6, 0.95, 1.0), vec4(0.3, 0.3, 0.55, 1.0),
    vec4(0.0, 0.2, 0.9, 1.0), vec4(0.1, 0.4, 1.0, 1.0), vec4(0.2, 0.5, 0.8, 1.0),
    vec4(0.35, 0.8, 0.9, 1.0), vec4(0.0, 0.2, 0.7, 1.0), vec4(0.0, 0.4, 1.0, 1.0),
    vec4(0.1, 0.3, 0.7, 1.0), vec4(0.1, 0.6, 1.0, 1.0), vec4(0.0, 0.1, 1.2, 1.0),
    vec4(0.25, 0.2, 1.1, 1.0), vec4(0.0, 0.3, 0.9, 1.0), vec4(0.1, 0.4, 0.7, 1.0),
    vec4(0.0, 0.3, 0.6, 1.0), vec4(0.35, 0.7, 1.0, 1.0), vec4(0.1, 0.5, 0.75, 1.0),
    vec4(0.0, 0.5, 1.0, 1.0), vec4(0.0, 0.3, 0.8, 1.0),
    // New tail params 23-35
    vec4(0.0, 0.15, 1.4, 0.9),  // 23: Eel - long tail, barely forked
    vec4(0.4, 0.8, 0.7, 1.1),   // 24: Disc - high dorsal, big fork
    vec4(0.0, 0.2, 1.0, 1.0),   // 25: Torpedo - minimal fork
    vec4(-0.15, 0.35, 0.9, 1.2),// 26: Big-head - offset dorsal
    vec4(0.15, 0.45, 1.1, 0.95),// 27: Teardrop - medium fork
    vec4(0.0, 0.4, 0.8, 0.85),  // 28: Slim dart - compact tail
    vec4(0.2, 0.3, 0.85, 1.15), // 29: Chunky - thick tail
    vec4(0.3, 0.7, 0.95, 1.0),  // 30: Crescent - strong fork
    vec4(0.1, 0.35, 0.65, 1.05),// 31: Stubby - short tail
    vec4(-0.1, 0.55, 1.15, 0.9),// 32: Arrow - long forked tail
    vec4(0.25, 0.25, 0.75, 1.0),// 33: Flat - low fork
    vec4(0.0, 0.45, 0.9, 1.1),  // 34: Barrel - medium all
    vec4(0.05, 0.15, 1.3, 0.85),// 35: Ribbon - very long tail
    // New species 36-47 tails
    vec4(0.10, 0.40, 0.95, 0.90), // 36: Lantern
    vec4(0.20, 0.35, 0.80, 1.05), // 37: Netted
    vec4(0.15, 0.45, 0.85, 1.00), // 38: Saddled
    vec4(0.20, 0.50, 0.90, 0.95), // 39: Falseye
    vec4(-0.05, 0.60, 1.20, 0.85),// 40: Mackerel (deep fork)
    vec4(0.10, 0.40, 1.00, 0.95), // 41: Constellation
    vec4(0.25, 0.35, 0.75, 1.05), // 42: Barred
    vec4(0.15, 0.45, 0.90, 0.90), // 43: Split
    vec4(0.20, 0.40, 0.85, 1.00), // 44: Labyrinth
    vec4(0.30, 0.30, 0.70, 1.00), // 45: Checker
    vec4(0.15, 0.50, 0.95, 1.10), // 46: Bullseye
    vec4(0.05, 0.15, 1.30, 0.80), // 47: Zigline (long ribbon tail)
);



// Pattern params: (accent1_strength, accent2_strength, pattern_param1, pattern_param2)

const PAL_VAR = array<vec4f, 48>(
    vec4(0.05, 0.0, 0.0, 0.1), vec4(0.25, 0.0, 0.0, 0.3), vec4(8.0, 0.0, 0.0, 0.35),
    vec4(5.0, 0.0, 0.0, 0.2), vec4(2.5, 0.0, 0.0, 0.35), vec4(0.03, 0.0, 0.0, 0.3),
    vec4(6.0, 0.0, 0.0, 6.283), vec4(0.2, 0.0, 0.0, 1.0), vec4(3.0, 0.0, 0.0, 0.25),
    vec4(3.0, 0.0, 0.0, 0.25), vec4(3.0, 0.0, 0.0, 0.3), vec4(3.0, 0.0, 0.0, 1.0),
    vec4(0.08, 0.0, 0.0, 0.1), vec4(0.2, 0.0, 0.0, 0.25), vec4(5.0, 0.0, 0.0, 0.4),
    vec4(0.2, 0.0, 0.0, 0.25), vec4(1.5, 0.0, 0.0, 0.2), vec4(3.5, 0.0, 0.0, 0.3),
    vec4(4.0, 0.0, 0.0, 0.3), vec4(4.0, 0.0, 0.0, 0.1), vec4(0.2, 0.0, 0.0, 0.2),
    vec4(5.0, 0.0, 0.0, 1.0), vec4(4.0, 0.0, 0.0, 0.3),
    // New variations 23-35
    vec4(4.0, 0.0, 0.0, 0.25),  // 23: Chevron
    vec4(2.0, 0.0, 0.0, 0.3),   // 24: Scales
    vec4(2.5, 0.0, 0.0, 0.4),   // 25: Dappled
    vec4(0.1, 0.0, 0.0, 0.15),  // 26: Half-split
    vec4(2.0, 0.0, 0.0, 0.2),   // 27: Leopard
    vec4(3.0, 0.0, 0.0, 0.15),  // 28: Pinstripes
    vec4(2.0, 0.0, 0.0, 0.35),  // 29: Marble
    vec4(1.5, 0.0, 0.0, 0.3),   // 30: Ocelli
    vec4(2.0, 0.0, 0.0, 0.2),   // 31: Bands
    vec4(3.0, 0.0, 0.0, 0.3),   // 32: Tiger
    vec4(3.0, 0.0, 0.0, 0.15),  // 33: Speckled
    vec4(2.0, 0.0, 0.0, 0.25),  // 34: Net
    vec4(2.0, 0.0, 0.0, 0.4),   // 35: Cloud
    // New patterns 36-47 (per-fish spread of pattern_param1 / pattern_param2)
    vec4(2.0, 0.0, 0.0, 0.08),  // 36: Photophore rows
    vec4(1.5, 0.0, 0.0, 0.10),  // 37: Reticulated net
    vec4(1.0, 0.0, 0.0, 0.10),  // 38: Saddles
    vec4(0.08, 0.0, 0.0, 0.03), // 39: Tail ocellus
    vec4(3.0, 0.0, 0.0, 1.00),  // 40: Mackerel
    vec4(2.0, 0.0, 0.0, 0.15),  // 41: Constellation
    vec4(2.0, 0.0, 0.0, 0.08),  // 42: Staggered bars
    vec4(0.4, 0.0, 0.0, 0.15),  // 43: Oblique split
    vec4(2.0, 0.0, 0.0, 1.50),  // 44: Labyrinth
    vec4(2.0, 0.0, 0.0, 0.10),  // 45: Checkerboard
    vec4(2.0, 0.0, 0.0, 0.06),  // 46: Bullseye
    vec4(1.5, 0.0, 0.0, 0.15),  // 47: Zigzag line
);

// (BAKE_OFFSET / IS_EXPENSIVE lived here — a 208-slice partial bake from when only
//  13 patterns were expensive enough to pre-render. Every pattern is baked now
//  (EXPENSIVE_PATTERNS in fish.odin lists all of them), so both tables were dead
//  code sized to the old 36 — and indexing them with a new species would have read
//  off the end. Deleted rather than extended.)

// BEGIN fish_patterns.wgsl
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

// END fish_patterns.wgsl

// Integer hash (Murmur-style finalizer) -> [0,1). Used by the LOD fan-out, where the
// seed is an instance index in the millions and the sin()-based hash11 has no precision
// left. Cheap: three shifts, two multiplies, no transcendentals.
fn hash_bits(x: u32) -> u32 {
    var h = x;
    h ^= h >> 16u;  h *= 0x7FEB352Du;
    h ^= h >> 15u;  h *= 0x846CA68Bu;
    h ^= h >> 16u;
    return h;
}
fn hash_u32(x: u32) -> f32 {
    return f32(hash_bits(x)) * (1.0 / 4294967296.0);
}
// Stride between bodies in the fan-out hash seed. Any odd number > FISH_LOD_FANOUT
// keeps (body, satellite) pairs from colliding.
const FAN_HASH_STRIDE: u32 = 65537u;

// Playback rate for the whole death animation — punch, collapse, flare, recede.
// Everything that reads a fish's pop age multiplies by this, so the pieces stay in
// lockstep and the timing is one dial. 2.0 = the old curve in half the time
// (Mike 2026-08-04: the kill read too slow).
const POP_RATE: f32 = 2.0;

// Compute depth-buffer value from world position for draw ordering
fn fish_depth_from_world(pos: vec2f) -> f32 {
    let y_norm = saturate(pos.y / BOUNDS);
    let x_norm = saturate(pos.x / BOUNDS);
    return 0.34 + (y_norm * 0.9 + x_norm * 0.1) * 0.16;
}

// Per-fish unique depth offset, monotonic in instance ID. Because the rasterizer
// draws instances in ID order (0..FISH_COUNT-1), giving each instance a depth
// that increases with its ID = natural front-to-back rendering. Every later
// fragment then fails early-Z against the already-rendered front fish before
// the expensive fragment shader can run. Critical for cluster-stack overdraw.
fn fish_depth_bias(id: u32) -> f32 {
    return (f32(id) / f32(BODY_CAP) - 0.5) * 0.06;
}

// Vertex shader: position fish quads in world space with pop/death anim
// Pop-animation scale curve: snap up to a peak, fall back to 1.0. Returns 1.0
// when not popping. Ring cursor uses a punchier (faster, taller) curve.
fn fish_pop_scale(pop_time: f32, time: f32, cursor_style: f32) -> f32 {
    if pop_time <= 0.0 { return 1.0; }
    let pop_t = (time - pop_time) * POP_RATE;
    if pop_t < 0.0 || pop_t >= 0.25 { return 1.0; }
    let ring_pop = cursor_style >= 1.0;
    let snap_dur = select(0.1, 0.05, ring_pop);
    let peak_base = select(1.8, 2.6, ring_pop);
    // THE PUNCH FOLLOWS THE CAMERA. A pop is a MULTIPLE of the fish's own size, and the
    // fish is world-sized, so as the abyss camera pulls back the punch shrinks on screen
    // exactly as fast as the fish does — 1.8x of almost nothing is still almost nothing.
    // Same law every other m4 force already follows (see "FORCES FOLLOW THE CAMERA" in
    // physics.wgsl): scale it with zoom so the pop keeps its m1 presence at m4's camera.
    // Ramps across M4's own range (6.4 -> 10.4) and is exactly 1.0 below it, so M1-M3
    // pops are untouched.
    let peak = peak_base * (1.0 + smoothstep(5.5, 10.5, push.zoom) * 0.9);
    let fall_dur = select(0.15, 0.10, ring_pop);
    if pop_t < snap_dur {
        let p = pop_t / snap_dur;
        return 1.0 + sin(p * 1.5708) * (peak - 1.0);
    }
    let q = clamp((pop_t - snap_dur) / fall_dur, 0.0, 1.0);
    return mix(peak, 1.0, q);
}

// FRONT-ALIGNED GHOST POPS. From the fan gate a body's ghosts sit up to
// FAN_SPREAD body-radii from the point that was actually killed, and inheriting
// the body's pop_time verbatim pops that whole scatter on ONE frame — the
// "random sparkled fish all over the place" read at m3.4+ (Mike 2026-08-29;
// below the gate every drawn fish is a body and the ring wave's radial stagger
// already reads as starting at the cursor and sweeping out). Shift each ghost's
// pop to when the CURSOR WAVE FRONT reaches the ghost's own drawn spot: same
// travel law as the physics body stagger (0.11s across the cursor radius —
// keep in sync with stagger_radial in phys_finalize). The shift is the
// DIFFERENCE of the two cursor distances, so it is bounded by the ghost's own
// orbit and collapses toward 0 for kills that aren't cursor-shaped (laser,
// vortex, ship): those gain a few ms of cursor-facing order, never a wrong
// wave. Every downstream pop consumer already guards a future pop_time
// (fish_pop_scale returns 1.0, the collapse/implosion lines clamp), so a
// shifted ghost simply keeps swimming until its front arrives.
// (One piece of the reverted 08-29 batch, re-tried alone per the revert note.)
fn ghost_pop_shift(body_pos: vec2f, ghost_pos: vec2f) -> f32 {
    if push.cursor_x < 0.0 || push.damage_radius <= 0.0 { return 0.0; }
    // cursor screen-UV → world, same mapping as physics.wgsl's norm_to_world
    let aspect = push.screen.x / push.screen.y;
    var cuv = clamp(vec2f(push.cursor_x, push.cursor_y), vec2f(0.0), vec2f(1.0));
    cuv.y = 1.0 - cuv.y;
    let cw = vec2f(BOUNDS * 0.5) + (cuv * 2.0 - 1.0) * vec2f(aspect, 1.0) * 160.0 * push.zoom
        - vec2f(push.lab_scroll_x, push.lab_scroll_y);
    let max_r = push.damage_radius / push.screen.y * 160.0 * push.zoom;
    let shift = (length(ghost_pos - cw) - length(body_pos - cw)) / max(max_r, 1.0) * 0.11;
    return clamp(shift, -0.11, 0.11);
}

@vertex fn vs(@builtin(vertex_index) vi: u32, @builtin(instance_index) ii: u32) -> VsOut {
    let uv = QUAD_VERTS[vi];

    // LOD FAN-OUT: past FISH_LOD_ZOOM the Ocean draws `fan` instances per BODY — the
    // simulated fish (sat 0, exact) plus a cloud of drawn-only schoolmates around it.
    // The density law divides the body count by this same number, so the fan adds
    // fullness, never fish (see FISH_LOD_FANOUT in fish.odin). Every other scene and
    // every camera closer than the LOD zoom pushes 0/1 and this is a no-op — `ii` is
    // the body index and `sat` is 0, exactly as before.
    // ceil, not truncate: the sandbox pushes a FRACTIONAL fan (its zoom ramp) and
    // the CPU sizes the draw on ceil(fan) instances — truncating here would map
    // body_i past push.count for the top partial ring. Integer fans are unchanged.
    let real_fan = max(u32(ceil(push.lod_fan)), 1u);
    // SLIM SATELLITE SPLIT (see .FishSat in render.odin). Past FISH_LOD_ZOOM the Ocean
    // draws the fan's ghosts in their own cheap pass, so THIS draw is bodies only and
    // `ii` is a body index. Below that zoom nothing changes: the ghosts are still drawn
    // here, through the full shader, exactly as before. The predicate must match
    // `ocean_slim_sat` on the CPU or the two draws disagree about who draws what.
    let slim_sat = push.scene == 1.0 && real_fan > 1u && push.zoom >= FISH_LOD_ZOOM;
    var fan = real_fan;
    if slim_sat { fan = 1u; }
    var body_i = ii / fan;
    var sat    = ii % fan;
    // FRACTIONAL-FAN BAND (sandbox, fan > 1 below FISH_LOD_ZOOM): stride by BODY
    // COUNT instead. The divide/mod mapping re-derives every instance's (body,
    // sat) from the CURRENT fan, so each ceil crossing of the zoom ramp
    // reshuffled the whole assignment — every ghost in the water teleported to a
    // different body ("now its even worse", Mike 2026-08-18; it is also exactly
    // the popping that killed the old per-frame-integer fan shape). Transposed,
    // instance ii keeps ONE (body, sat) for life at any fan: growing the fan
    // only APPENDS the new ring, and `presence` below grows that ring in.
    // Ocean/slim regimes keep the original mapping — the ocean never runs
    // fan > 1 below the LOD zoom, so nothing there renumbers.
    if !slim_sat && fan > 1u {
        body_i = ii % push.count;
        sat    = ii / push.count;
    }
    // THE UNSPLIT INSTANCE ID. Depth slices and every per-fish hash below are keyed to
    // the combined numbering (body * fan + sat), so splitting the draw must not
    // renumber them — same fish, same layer, same colour roll, split or not.
    var oid = ii;
    if slim_sat { oid = ii * real_fan; }
    var b = fish_buf[body_i];

    if sat > 0u {
        // Per-satellite noise, INTEGER hash. The obvious hash11(f32 seed) does not work
        // here: it is fract(sin(n)*k), and the seed is (body index, satellite), which at
        // m4.2's ~70k bodies reaches ~500k. f32 has ~0.03 absolute precision up there, so
        // sin() quantises, neighbouring bodies get the SAME "random" numbers, and the
        // clouds line up into hard horizontal slabs of stacked fish across the frame.
        // (TRIED 2026-08-02: one hash_u32 sliced into four bit fields instead of four
        // calls, to cut ~24 ALU ops per vertex here. Measured 1.765 -> 1.771 ms at m4.2,
        // i.e. nothing — this pass is fill-bound, not vertex-ALU bound. Reverted.)
        let sd = body_i * FAN_HASH_STRIDE + sat;
        let h0 = hash_u32(sd);
        let h1 = hash_u32(sd ^ 0x9E3779B9u);
        let h2 = hash_u32(sd ^ 0x85EBCA6Bu);
        let h3 = hash_u32(sd ^ 0xC2B2AE35u);
        // Uniform disc (sqrt keeps it from bunching at the centre), spread as a
        // multiple of the fish's own length so the cloud reads as a school, not a
        // scatter. FAN_SPREAD is the "how loose is a school" dial.
        let ang = h0 * TAU + push.time * (0.18 + h1 * 0.22);   // slow swirl so the cloud is never rigid
        // THE SATELLITES FOLLOW PHYSICS HERE. Bits 26-29 carry how much of the full fan
        // spread is actually free of colliders, measured by phys_finalize on the body we
        // are orbiting (see "SATELLITE CLEARANCE" in physics.wgsl). Clamping the disc to
        // it means a ghost can never be drawn inside a shark or a drone its parent is
        // swimming alongside — the clearings the bodies carve stay carved, which is the
        // exact thing that killed the fan-out on 2026-07-31. Near a body the cloud tucks
        // in tight against the flank instead of smearing across it; in open water the
        // fraction is 15/15 and this is a no-op multiply by 1.
        let clear_frac = f32((b.flags >> 26u) & 15u) / 15.0;
        // FAR-CAMERA SPREAD (Mike 2026-08-18 "when its zoomed out it seems
        // clumpy" — the sandbox at zoom 9+): the cloud radius is body-relative,
        // so pulling the camera past the seeded density leaves each body's
        // ghosts huddled in a tight puff with dark water between puffs. Let the
        // orbit grow with the camera past the fan threshold: at the m4 ocean's
        // tuned zooms (~6.5-7.5) this is a <=8% touch, but at the sandbox's far
        // wheel (9-12) the clouds roughly double and fill the gaps. Clearance
        // clamp still applies on top, so carved clearings stay carved.
        // anchored at 8.0 — ABOVE the ocean's deepest camera — so the tuned m4
        // abyss spread is byte-identical; only the sandbox's far wheel (9..12)
        // widens.
        // Camera term AND fan term — see fan_disc_scale in shared.wgsl. physics.wgsl
        // measures the clearance span against the same call, so `clear_frac` below is
        // a fraction of THIS disc and the carved clearings stay carved.
        let rad = sqrt(h1) * b.radius * FAN_SPREAD * fan_disc_scale(push.lod_fan, push.zoom) * clear_frac;
        // FRACTIONAL FAN (sandbox zoom ramp): the newest ghost ring GROWS IN by
        // the fan's fractional part instead of popping — sat S is full once the
        // fan passes S+1, and scales up from nothing while the fan crosses
        // (S, S+1). Integer fans (the ocean) give presence 1 for every ring:
        // this line is a no-op there.
        let presence = clamp(push.lod_fan - f32(sat), 0.0, 1.0);
        b.radius *= presence;
        var off = vec2f(cos(ang), sin(ang)) * rad;
        // GHOSTS GROW IN WITH THEIR BODY (Mike 2026-09-02 "respawning and fan feels
        // weird"): the body scales up from zero over its grow window (below) but the
        // orbit sat at full spread from frame one, so every respawn popped a spread
        // cluster instead of one fish arriving. Collapse the orbit with the same
        // clock. MUST match the vs_sat twin.
        if b.spawn_time > 0.0 && push.scene == 1.0 && push.milestone >= 3.15 {
            let gd = select(0.45, 1.15, push.milestone >= 3.95);
            let g = clamp((push.time - b.spawn_time) / gd, 0.0, 1.0);
            off *= g * g * (3.0 - 2.0 * g);
        }
        // POP IMPLOSION (2026-08-28, Mike: "not collecting correctly (fish like pop
        // in weird places)" / "i feel the cutoff it feels jank" at m3.4+): the kill
        // stamp pops BODIES, and a body's ghosts sit up to FAN_SPREAD body-radii
        // away — so from the fan gate on, every bite scattered pops well outside
        // the swept shape. A ghost can't be killed individually, but it can DIE
        // TOWARD its body: collapse the orbit offset over the same 0.3s window the
        // radius collapse uses, so the cloud visibly implodes onto the point that
        // was actually hit and the catch reads as AT the cursor. clamp handles the
        // physics sweep's future pop_time (no shift before the pop lands).
        // MUST match the vs_sat twin.
        if b.pop_time > 0.0 {
            b.pop_time += ghost_pop_shift(b.pos, b.pos + off);   // front-aligned — see ghost_pop_shift
            off *= 1.0 - clamp((push.time - b.pop_time) * POP_RATE / 0.30, 0.0, 1.0);
        }
        // (A velocity STRETCH lived here — the cloud smeared along the body's heading,
        // meant to read as a school under thrust. It was removed 2026-07-31: near a
        // vortex EVERY fish is fast, so every cloud in the frame stretched at once and
        // the abyss read as streaky noise. A satellite is physics-blind; the less it
        // invents on top of its body's real motion, the better. Mike: "now it looks
        // noisy and chaotic".)
        b.pos += off;
        // Own heading + size, so the cloud is 20 fish rather than 20 copies of one.
        let turn = (h2 - 0.5) * 0.7;
        let cs = cos(turn); let sn = sin(turn);
        b.vel = vec2f(b.vel.x * cs - b.vel.y * sn, b.vel.x * sn + b.vel.y * cs);
        b.radius *= 0.78 + h3 * 0.44;
        // THE POP IS INHERITED — the rest is not. A body IS its cloud: one body is the
        // only killable thing in a group of `fan` drawn fish, so suppressing pop_time on
        // the satellites meant 19 of every 20 fish simply kept swimming when the group
        // was caught. Nothing visibly died anywhere (Mike 2026-08-01: "the fish aren't
        // getting killed by anything") — the kill feedback was there, on one fish out of
        // twenty, lost inside its own cloud. Now the whole group pops together, which is
        // what catching a group should look like.
        // damage / hit_time / spawn_time stay zeroed: those fire on every graze and every
        // respawn, and 19 ghosts flashing along with THOSE is what made the old LOD school
        // read as a mist. A kill happens once and is supposed to be seen; a graze is not.
        b.damage = 0.0;
        b.spawn_time = 0.0;
        b.hit_time = 0.0;
        // (A hashed 0..0.09s per-satellite pop DELAY was tried here 2026-08-28 — the
        // "crumble" was meant to soften the 20-fish block-delete at high fan — and
        // REVERTED the same day: a delayed ghost pops while DRIFTING, after the sweep
        // front has passed, at a spot the cursor already left. Mike: "not collecting
        // correctly (fish like pop in weird places)" at m3.4+. The whole cloud popping
        // on the body's exact frame is what makes a catch read as AT the cursor —
        // verbatim inheritance is correct, not lazy.)
    }

    // A fish draws at its true world size at every zoom — no minimum on-screen size.
    // (There WAS a comment here describing a FISH_MIN_PX floor plus a matching divide
    // of the body count in init_ocean_fish. Neither was ever implemented: no such
    // constant exists and init_ocean_fish states outright that it never looks at the
    // LOD. Removed rather than built, because a floor only helps paired with the count
    // divide, and that divide would cut the number of CATCHABLE fish at m4 — a
    // spawning/economy change, not a rendering one. Ask before adding it.)
    // ABYSS SIZE VARIETY. Past FISH_LOD_ZOOM a fish is about a pixel, and a field of
    // identically-sized specks reads as circles — noise, not a school. Physics only varies
    // radius through the rare TINY/CHONKY flags, so at speck size nearly every fish is the
    // same dot. A per-fish hash spread costs one hash in the vertex stage and nothing per
    // fragment, and it is the cheapest thing that makes the swarm read as animals of
    // different sizes (Mike 2026-08-01: "make look more like fish instead of circles and
    // different sizes colors etc"). Mean is ~1.02 so the density law is untouched; exactly
    // 1.0 below the threshold, so every camera before m4.1 is byte-identical. Integer hash,
    // not fract(sin(x)): fish ids run to hundreds of thousands, where the float hash
    // quantises and neighbouring fish get identical "random" values — the same trap the LOD
    // fan-out hit, which is why hash_u32 exists in this file.
    var rad_v = b.radius;
    // m3.3–m3.4 SPRITE LIFT, BACK (Mike 2026-09-02 "feels much better with the big
    // fish, can we just make the fish bigger without making it feel like it zoomed
    // in"). A version of this lived for a few hours on 2026-08-30 and was pulled
    // ("it should just zoom less") — that was before the tight-camera ladder, the
    // 100k real-body FULL tier and the fan/overlap pass, and the ask is now explicit.
    // Fish ONLY: drones, creatures, hole, cursor and the camera are untouched, so it
    // does not read as a zoom. World-true again from m4.0 (the abyss has its own
    // hot-fish swell below). MUST match the vs_sat twin.
    if push.scene == 1.0 && push.milestone >= 3.15 && push.milestone < 3.95 {
        rad_v *= fish_m3_sprite_lift(push.milestone);
    }
    if push.zoom >= FISH_LOD_ZOOM {
        // AREA-NEUTRAL, not radius-neutral. The quad scales with radius, so overdraw scales
        // with radius SQUARED — a spread centred on mean radius 1.0 still costs more
        // fragments than no spread at all, because E[r^2] > (E[r])^2. The first cut was
        // 0.62..1.42, mean radius 1.02 but E[r^2] = 1.09, i.e. ~9% more fragment area
        // handed to the one sub that keeps falling over. 0.573..1.373 is the same 0.80
        // spread solved so that E[r^2] = 1.000: identical variety, identical total fill.
        rad_v *= 0.573 + 0.80 * hash_u32(oid ^ 0x51ED2C1Fu);
        // HOT FISH SWELL (2026-08-28, Mike: "m4.0 teh redness and bigness feels
        // right" — and m4.1+ wasn't): past m4.0 the camera renders the same fish
        // 24-31% smaller, so the fish being hauled into a hole — the abyss's
        // whole show — shrinks right as the milestone escalates. A fish in the
        // speed-tint window (the same st the fs reds it with) swells up to +30%,
        // so the RED fish read m4.0-big at every M4 camera. Ocean only, and only
        // past FISH_LOD_ZOOM — m4.0 and everything before it is byte-identical.
        // MUST match the vs_sat twin.
        if push.scene == 1.0 {
            let vzk_hot = pow(max(push.zoom / 1.2, 1.0), FISH_SPEED_ZOOM);
            let st_hot = smoothstep(50.0 * vzk_hot, 300.0 * vzk_hot, length(b.vel));
            rad_v *= 1.0 + st_hot * 0.30;
        }
    }

    // Oriented tight quad: fish is long (along dir) and narrow (perp).
    // Body: forward ~r*2, tail back ~r*2.6, side ~r*1.9. Pad slightly for tail flap.
    let spd_v = length(b.vel);
    let dir_v = select(vec2f(1.0, 0.0), b.vel / spd_v, spd_v > 1e-5);
    let perp_v = vec2f(-dir_v.y, dir_v.x);
    // A SATELLITE GETS A TIGHTER QUAD. The pads above are tail-flap margin — the body
    // only reaches 4.6 along and 3.8 across, so 5.6 x 4.4 is ~30% empty quad. On the
    // simulated fish that margin is worth paying (it is the fish you are aiming at), but
    // the Fish pass is FILL-bound and at m4.2 fourteen of every fifteen drawn fish are
    // satellites a couple of pixels wide, where a clipped tail tip cannot be seen. Trimming
    // to the body extents cuts ~30% of the fan's fragment area, which is the only lever the
    // fan has: its cost is drawn-fish fill, not the satellite math (cutting that measured
    // 1.765 -> 1.771 ms, i.e. nothing).
    let sat_tight = select(1.0, 0.84, sat > 0u);
    var half_along = rad_v * 2.8 * sat_tight;   // covers forward 2.0 + tail 2.6, centered
    var half_side  = rad_v * 2.2 * sat_tight;   // covers side 1.9 + tail flap margin
    let center_off = rad_v * -0.3;    // shift center slightly back toward tail

    // THE TAIL IS NOT PROPORTIONAL TO RADIUS. Every extent above is a multiple of the
    // radius, but fish_body_cov draws the tail out to `r * 1.5 + min(spd * 0.2, 5.0)`
    // behind the fish, and that speed term is a WORLD CONSTANT. The quad's rear reach is
    // 3.1r (2.8r + the 0.3r centre shift), so it only covers the tail while the fish is
    // bigger than about radius 3.5 — below that the last third of the tail, which is
    // exactly the fin flare (the width factor pinches at tail_t 0.7 and only flares back
    // out past it), got sliced off flat and the fish read as a tadpole with no tail
    // (Mike 2026-08-18: "some fish render with missing tails" in the Sandbox, and "when i
    // zoom in it messes up fish tail in menu" — the Fish-tab card icons size their radius
    // off the camera, radius ~1 at the zoomed-IN end of the sandbox's 0.2 zoom, so they
    // lost their tails first and hardest). Cover the reach the fragment stage actually
    // draws. For any fish over ~3.5 radius this max() is a no-op and the fill is
    // byte-identical; SHAPES_B is the same module-const table the fs indexes by base
    // pattern. Not applied to the LOD-tight quad below: past FISH_LOD_ZOOM the fs draws
    // the teardrop only, which has no tail to clip.
    let tail_reach = fish_tail_len(rad_v * SHAPES_B[fish_base_pattern(u32(b.pattern))].w, spd_v);
    half_along = max(half_along, tail_reach - rad_v * 0.3);

    var anim_scale = fish_pop_scale(b.pop_time, push.time, push.cursor_style);

    // Showcase fish pop-in: spawn_time drives the elastic anim, only in lab scene
    if b.spawn_time > 0.0 && push.scene == 2.0 {
        let fish_age = push.time - b.spawn_time;
        if fish_age < 0.0 {
            var out: VsOut;
            out.pos = vec4f(0.0, 0.0, 2.0, 1.0);
            return out;
        }
        let et = clamp(fish_age / 0.1, 0.0, 1.0);
        anim_scale *= select(pow(2.0, -10.0 * et) * sin((et - 0.075) * 20.944) + 1.0, 1.0, et >= 1.0);
    }

    // m3.2+ Ocean respawn: subtle 0.45s grow-in. Cluster refills land INSIDE
    // already-dense school blobs, so a small fish scaling up among full-size
    // neighbours is effectively invisible (Mike: "grow fish in heavily
    // already clustered place so you don't even notice it grew"). Edge-stream
    // entrants spawn off-screen and finish growing before they're visible.
    // Paired with the white-flash gate in the fragment stage.
    if b.spawn_time > 0.0 && push.scene == 1.0 && push.milestone >= 3.15 {
        // M4: a much longer, gentler grow (paired with the fragment fade-in) —
        // the abyss respawn TELEPORTS fish to visible spots, and at the
        // reactor-era volley kill rate the whole population recycles through
        // the frame every second or two. A/B burst-frame proven (2026-08-21):
        // with every volley shove at literal zero the "fish flying" churn was
        // identical — the flicker of thousands of instant pop-ins IS the
        // flying. A fish scaling+fading in over a second shows zero motion.
        let grow_dur = select(0.45, 1.15, push.milestone >= 3.95);
        let grow = clamp((push.time - b.spawn_time) / grow_dur, 0.0, 1.0);
        anim_scale *= grow * grow * (3.0 - 2.0 * grow);
    }

    // LOD-TIGHT QUAD (pixel-exact). Past FISH_LOD_ZOOM the fs draws ONLY the
    // teardrop — hard-zero support |along| < rad*2.2, |side| < rad*1.05/taper —
    // while the pads above are tail-flap margin sized for the FULL-path fish:
    // out here they are pure dead fill on a pass that is volume-bound (~300M
    // shaded fragments at m4.2). Cover the support exactly (+ the 0.3r center
    // shift below). Grow-in/pop frames with anim_scale < 1 keep the old quad —
    // their crop is today's look, and this must never crop MORE than today.
    if push.scene == 1.0 && push.zoom >= FISH_LOD_ZOOM && anim_scale >= 1.0 {
        half_along = rad_v * 2.55;   // ±2.2r teardrop + the -0.3r center_off shift
        half_side  = rad_v * 1.10;
    }
    half_along *= anim_scale;
    half_side *= anim_scale;
    let uvc = uv * 2.0 - 1.0;
    let corner = dir_v * (center_off * anim_scale + uvc.x * half_along) + perp_v * (uvc.y * half_side);
    let quad_world = b.pos + corner;

    let aspect = push.screen.x / push.screen.y;
    let scroll = vec2f(push.lab_scroll_x, push.lab_scroll_y);

    var zoom = 160.0 * push.zoom;
    if push.scene == 2.0 || push.scene == 3.0 || push.scene == 4.0 {  // Lab, Computer, Summary
        let cols = f32(u32(push.lab_cols));
        let rows = f32(u32(push.lab_rows));
        let gh = rows * 180.0 + (rows - 1.0) * 8.0;
        let gw = cols * 198.0 + (cols - 1.0) * 8.0;
        zoom = max(gh * 0.575, gw * 0.575 / aspect) / push.lab_zoom;
    }

    let view_pos = (quad_world - vec2f(BOUNDS * 0.5) + scroll) / zoom;

    var depth = fish_depth_from_world(b.pos) + fish_depth_bias(body_i);
    // A STABLE LAYER PER FISH (Ocean/Sandbox). fish_depth_bias divides by BODY_CAP,
    // so its 0.06 slice is spread over 277k slots while the world term above spans
    // 0.16 — position always outranks identity, and at m1's few hundred live fish the
    // bias is effectively a constant. Draw order inside a school is therefore decided
    // purely by live y, so two overlapping fish swap which one is in front every time
    // their y ordering crosses: fish popping in and out of the layer (Mike 2026-07-29,
    // worst at the close m1 camera where the fish are big and the schools are fat, but
    // present at every milestone). Normalising by push.count — the LIVE fish count,
    // which is exactly the instance count the Fish pass draws — gives each fish its own
    // fixed slice of the same 0.34..0.50 band, so a fish keeps its layer for life.
    // This does not weaken the overdraw culling, it strengthens it: depth becomes
    // STRICTLY increasing in instance id, which is the exact front-to-back order the
    // rasterizer draws instances in, so every later fragment early-Z rejects against
    // the fish already in front. At endgame counts the slices are ~6e-7 apart, still
    // above depth precision, and a TIE is harmless — the later fragment fails the Less
    // test, so the lower id stays in front, which is the same stable order.
    // What's given up is the "lower on screen draws in front" cue, unreadable at the
    // m3+ fish size. Lab/Computer/Summary keep the world depth: their fish are grid-laid
    // showcase/tank/sorter fish with their own flag-driven layering below.
    if push.scene == 1.0 {
        // SATELLITES ALWAYS BELOW BODIES (Mike 2026-09-02 "the fan is just drawing
        // fish on top, the fan should always draw BELOW normal fish"). One shared
        // oid-ordered band put a ghost in front of a real fish about half the time,
        // so the fan looked like extra fish PAINTED OVER the school. Split the band:
        // bodies own 0.34..0.42, ghosts 0.42..0.50 — same total range, still strictly
        // increasing in draw order inside each half, so early-Z rejection is kept.
        // MUST match vs_sat's band.
        if sat == 0u {
            depth = 0.34 + (f32(body_i) + 0.5) / f32(max(push.count, 1u)) * 0.08;
        } else {
            depth = 0.42 + (f32(oid) + 0.5) / f32(max(push.count * real_fan, 1u)) * 0.08;
        }
    }
    depth = clamp(depth, 0.12, 0.88);
    if (b.flags & 16384u) != 0u {  // FISH_FLAG_CARGO — sorter pipe stream sits deep, behind the tank/pipe glass
        // Per-fish bias (like the regular fish) so OVERLAPPING cargo occlude cleanly
        // instead of alpha-blending into a flickering "glitched texture".
        depth = 0.75 + fish_depth_bias(body_i);
    } else if (b.flags & 256u) != 0u {  // FISH_FLAG_SCANNED — scan target pops in front of its tankmates
        // but stays behind UI text/boxes (SP_Z_TEXT equiv 0.00008)
        depth = 0.11;
        if (b.flags & 128u) != 0u { depth = 0.00009; }
    } else if (b.flags & 128u) != 0u {  // FISH_FLAG_OVERLAY — close-up fish in front of overlay UI
        depth = 0.0001;
    } else if (b.flags & (32u | 64u)) != 0u {
        // Panel or already-full fish: render in front of overlay (SP_Z_BASE=0.00012, SP_Z_TEXT=0.00008)
        depth = 0.00010;
    } else if b.pop_time > 0.0 {
        // DYING FISH GO ON TOP. These used to RECEDE — popped fish sank to 0.96 and
        // fully-damaged ones to 0.8, i.e. behind the whole school. In a packed school
        // that hides the one thing the player needs to see: what their cursor/drones
        // are actually killing. The kill flash, the pop punch and the damage tint are
        // all feedback, and feedback that renders behind 3 layers of healthy fish is
        // feedback you don't get. 0.31..0.335 is the FRONT of the fish band (healthy
        // fish start at 0.34, jelly brackets end at 0.30), so dying fish sit over
        // their schoolmates and under everything that was already in front of fish.
        // Popping beats merely-damaged, and both keep the same id-ordered slice
        // inside their band so overlapping dying fish still occlude cleanly.
        //
        // AT EVERY CAMERA, INCLUDING M4 (2026-08-01). This used to be gated to
        // zoom < 5.5, so all of M4 kept the old recede — a dying fish dropped to 0.96,
        // behind the whole school, and its punch, flash and tint were drawn under three
        // layers of healthy fish. That is the "juice" half of why killing at m4.0 "still
        // feels liek doenst do anyhthing": the feedback was rendering, just never where
        // anyone could see it.
        // The gate was a COST decision and its arithmetic no longer holds. On top means
        // out of draw order — the pass draws in id order with depth rising by id, so a
        // late-drawn fish in front shades over what already shaded there, 2 shades on
        // that pixel instead of 1, and a popping fish carries up to a 2.6x linear scale
        // punch. That was priced against M4 running the full 400k-body buffer, where it
        // came to thousands of big extra-shaded quads on exactly the volley frames that
        // own the p95 (est. +0.5-1ms at 4K, spiking ~2ms). The LOD fan-out now divides
        // the body count: M4 runs 45k-104k bodies, a THIRD to a NINTH of what that
        // estimate assumed, and only bodies can die — satellites inherit the pop but
        // are the same quads either way. The old note also argued "you can't see an
        // individual fish at M4 anyway", which the fan answers directly: a kill is now
        // a whole cluster popping at once, which is exactly the thing worth seeing.
        // ...but NOT past FISH_LOD_ZOOM. This is an EARLY-Z decision, and the original
        // gate was right about the cost even though it was wrong about m4.0: fish draw in
        // id order with depth rising by id, so the pass gets free front-to-back rejection,
        // and a front-depth dying fish shades over pixels that already shaded (2x) where
        // the recede made it reject entirely (0x). m4.1 is the worst case in the game for
        // that, because fish_armor peaks at 1.0 exactly there — fish take 3 snares to die
        // instead of 1, so the dying population is several times larger than at m4.0 or
        // m4.2, and I put every one of them in front of a 313k-fish school (Mike
        // 2026-08-01: "m 4.1 lags like crazy now" / "did you break overdrw ?"). Yes.
        // Front-depth is kept where it was actually wanted and is affordable — m1 through
        // m4.0, where a fish is legible and the dying population is small — and the abyss
        // keeps the cheap recede. Same threshold the cheap fragment path uses, so the two
        // cost decisions agree instead of splitting m4.0 off on its own.
        if push.zoom < FISH_LOD_ZOOM {
            depth = 0.310 + (f32(oid) + 0.5) / f32(max(push.count * real_fan, 1u)) * 0.010;
        } else {
            let recede = smoothstep(0.05, 0.25, (push.time - b.pop_time) * POP_RATE);
            depth = mix(depth, 0.96 + depth * 0.035, recede);
        }
    } else if b.damage >= 1.0 {
        // Same call, same threshold as the popping branch above. A fully-damaged fish is
        // the other half of "what is my cursor actually killing" — but at m4.1's armor
        // peak a fish SITS in this state for three snares, so it is the single biggest
        // contributor to the overdraw above. Front-depth to m4.0, recede past it.
        if push.zoom < FISH_LOD_ZOOM {
            depth = 0.323 + (f32(oid) + 0.5) / f32(max(push.count * real_fan, 1u)) * 0.010;
        } else {
            depth = min(0.97, 0.8 + depth * 0.18);
        }
    } else if b.damage > 0.05 && push.zoom <= 1.0 {
        // DAMAGED-BUT-ALIVE FISH GO ON TOP TOO — the bracketed ones. The two branches
        // above put dying and fully-damaged fish in the front band, but the fish you are
        // in the middle of chewing through kept its ordinary id slice, so it sat wherever
        // its id landed in the stack and got buried under healthy schoolmates. That is
        // the one fish the player is actually aiming at, and its bracket is the readout
        // for how far along the kill is (Mike 2026-08-16: "they get buried now").
        // 0.334..0.339 is the last gap before healthy fish start at 0.34, so a damaged
        // fish clears its whole school and still loses to the fully-damaged (0.323) and
        // popping (0.310) bands — the escalation reads front-to-back in the right order.
        // Same id-ordered slice inside the band, so overlapping damaged fish occlude
        // cleanly instead of z-fighting.
        //
        // GATED TO zoom <= 1.0, the EXACT test vs_bracket uses to show a bracket at all,
        // so the body and its bracket come forward and drop back together — the bracket
        // rides just behind this band at 0.3392, so the fish always draws over its own
        // plate and there is never a front-depth fish with no bracket on it.
        // It also keeps the early-Z bill
        // at zero everywhere the m4.1 overdraw lesson above applies: past zoom 1 nothing
        // in this branch runs, and the damaged-alive population is far larger than the
        // dying one, so this is the branch that could least afford to go out of draw
        // order at LOD counts.
        depth = 0.334 + (f32(oid) + 0.5) / f32(max(push.count * real_fan, 1u)) * 0.005;
    }

    var out: VsOut;
    out.pos = vec4f(view_pos.x / aspect, view_pos.y, depth, 1.0);
    out.local = corner;
    out.vel = b.vel;
    out.radius = rad_v;
    // LOD camera kill read (Mike 2026-08-03): a caught fish COLLAPSES — shrinks
    // to nothing over 0.3s in its own colours (the fs adds a brief self-glow).
    // Only pop_time drives this: respawns keep appearing at full size inside
    // occupied water like they always did — a visibly growing-in refill reads
    // as "it respawned right where I killed it", which is exactly wrong.
    if push.scene == 1.0 && push.zoom >= FISH_LOD_ZOOM && b.pop_time > 0.0 {
        // clamp(..1.0): pop_time can sit in the FUTURE (physics sweep stagger + the
        // satellite cascade), and 1 - negative would INFLATE the fish before its pop.
        out.radius = rad_v * clamp(1.0 - (push.time - b.pop_time) * POP_RATE / 0.30, 0.001, 1.0);
    }
    out.id = oid;
    out.damage = b.damage;
    out.pop_time = b.pop_time;
    out.pattern = u32(b.pattern);
    out.world_pos = b.pos;
    out.tank_lod = vec4f(b.school_center.y, 0.0, 0.0, 0.0);
    out.hit_time = b.hit_time;
    out.flags = b.flags;
    out.inv_mass = b.inv_mass;
    out.spawn_time = b.spawn_time;

    // ── ABYSS TINT — PER FISH, NOT PER FRAGMENT ───────────────────────────────────────
    // Every term here is constant over a fish: the whirlpool proximity comes from flags
    // bits 9-13, and the colour roll from the id. Evaluating them in the FRAGMENT shader
    // means running two smoothsteps, two mixes, a dot and a divide on every one of the
    // tens of millions of fish pixels m4 puts on a 4K frame — which is what broke m4.1
    // through m4.3 (Mike 2026-08-01: "your changes made game look better but just broke
    // it"). Same image for one multiply-add per fragment, ~300k evaluations instead of
    // ~30M. In the fish shader at m4, per-fragment work is the scarcest thing in the game.
    // NOTE this now also carries the abyss LIGHTING that used to live in the fs, so this
    // path is CHEAPER per fragment than before the tint existed at all.
    var ab_mul = vec3f(1.0);
    var ab_add = vec3f(0.0);
    if push.milestone >= 4.0 && push.blackhole_on > 0.0 && push.scene == 1.0 {
        let lq = f32((b.flags >> 9u) & 31u) / 31.0;
        let lit = smoothstep(0.0, 1.0, lq);
        ab_mul *= FISH_ABYSS_UNLIT + FISH_ABYSS_LIT * lit;
        ab_add += vec3f(0.06, 0.05, 0.03) * lit * lit;
        // Bands are wide relative to lq's 5-bit ladder (32 steps of 0.032) — a ramp only a
        // few steps wide pops level to level as a fish moves, which is a sparkle source.
        let heat = smoothstep(0.30, 0.92, lq);
        ab_mul *= mix(vec3f(1.0), vec3f(2.1, 0.62, 0.44), heat);
        ab_add += vec3f(0.30, 0.05, 0.015) * heat * heat;
        // Inside the mouth it stops being red and goes white-hot — the last band before a
        // fish is taken.
        let core = smoothstep(0.62, 1.0, lq);
        ab_add += vec3f(1.05, 0.86, 0.62) * core * core * 0.55;
    }
    // Per-fish hue variety on the cheap path, which skips the pattern fetch and would
    // otherwise give a whole species one flat colour. TONE ONLY — divided by its own
    // luminance so every fish keeps the brightness it would have had. Varying brightness
    // here makes the bright outliers bloom, and a ~1px fish's coverage flickers as it
    // moves, so those fish twinkle.
    if push.scene == 1.0 && push.zoom >= FISH_LOD_ZOOM {
        let ct = hash_u32(oid ^ 0x85EBCA6Bu) - 0.5;
        var tone = vec3f(1.0 + ct * 0.30, 1.0 + ct * 0.06, 1.0 - ct * 0.26);
        tone /= max(dot(tone, vec3f(0.299, 0.587, 0.114)), 0.001);
        ab_mul *= tone;
    }
    // (SPECK GAIN deleted 2026-08-28 — a x1.55 brightness lift on speck-sized fish,
    // 08-27→08-28, meant to fix "fish too dark at the end levels". It was one of the
    // three stacked sources that turned the m4 abyss into a wall of orange during
    // vortex feeds; a lit-gated compromise was tried the same day and still read
    // worse than the 08-25 build. Mike: "just replace all of it". If far-fish
    // legibility comes back as a complaint, solve it per-species in the palette,
    // not with a blanket brightness term here.)
    out.abyss_mul = ab_mul;
    out.abyss_add = ab_add;
    // DRONE PROXIMITY. Fish inside a drone's working radius saturate up, so the water
    // a drone is actually harvesting looks like the live part of the ocean and the eye
    // is pulled to where the catching happens. Reach is the drone's own shock radius
    // (zoom-scaled the same way the physics scales it), taken as a max over the bots
    // so overlapping drones don't stack into a hot spot. Ocean/Sandbox only — the lab
    // has no drones and shouldn't pay for the loop.
    // School-consistent mask slice: every fish in the same school (sharing
    // school_center) and pattern picks the same baked mask, so the school
    // reads as a coherent visual species instead of a random patchwork.
    let sc_hash = bitcast<u32>(b.school_center.x) ^ (bitcast<u32>(b.school_center.y) * 0x9e3779b9u);
    let p_hash = u32(b.pattern) * 2654435761u;
    // The slice picks BOTH the markings (432 baked masks) and the palette morph
    // (slice % 6 in render_fish), so a per-school slice is what lets one species
    // show up as six differently-coloured fish. push.species_looks caps the coats
    // a species may wear this round: at 1 every school of a pattern lands on the
    // same slice, so three species read as three fish, colour and pattern both.
    // 0 (lab, title, sandbox, demo) keeps the free-for-all.
    if push.species_looks > 0.0 {
        let coat = sc_hash % u32(push.species_looks);
        out.mask_slice = ((p_hash ^ (coat * 0x85ebca6bu) ^ bitcast<u32>(push.species_look_seed)) * 2246822519u >> 7u) % 432u;
    } else {
        out.mask_slice = (sc_hash ^ p_hash) % 432u;
    }
    // Meatfish always wears Marble's own veining bake (slices 29*12..+11), varied
    // per FISH like the demo did — immune to the coat mashup and species_looks,
    // the same way its butcher-red palette takes no morph.
    if u32(b.pattern) == MEAT_PAT {
        out.mask_slice = 29u * 12u + (oid * 2654435761u >> 8u) % 12u;
    }
    // AVERAGE-MASK body colour for the LOD speck path, per fish instead of per
    // fragment (see the note at the fs LOD branch — vec2f(0.5, 0.28) is the mean of
    // the pattern mask, so the cheap path and the full path agree on a fish's
    // average colour).
    if push.scene == 1.0 && push.zoom >= FISH_LOD_ZOOM {
        // BARE BASE STOP again (2026-08-28) — the average-mask resolve
        // (fish_skin_color at the mask mean, ~5x brighter on deep-base species) was
        // part of the 08-27 brightness pass and is reverted with it: the dark rust
        // haze it "fixed" is the 08-25 abyss look Mike asked to have back wholesale.
        // The per-fish vs resolve (tank_lod.yzw) stays — that part is the perf win.
        var lod_rgb = fish_morph_pal(fish_base_pattern(u32(b.pattern)), out.mask_slice % 6u)[0];
        // Meatfish LOD dot stays butcher-red, not Marble's teal body stop.
        if u32(b.pattern) == MEAT_PAT { lod_rgb = vec3f(0.5, 0.08, 0.15); }
        out.tank_lod = vec4f(out.tank_lod.x, lod_rgb);
    }
    return out;
}

// Compute fish body + tail coverage (body mask)
fn fish_body_cov(along: f32, side: f32, spd: f32, rad: f32, bp: u32, id: u32, lod: bool) -> f32 {
    let sha = SHAPES_A[bp];
    let shb = SHAPES_B[bp];
    let r = rad * shb.w;
    let sq = min(spd * 0.02, 0.4 / max(sha.x, 0.5));
    let an = along / max(r * (1.0 + sq), 0.001);
    let tt = clamp(abs(an), 0.0, 1.0);
    let prof = max(0.2, select(1.0 - tt * sha.z, 1.0 - tt * tt * sha.y, an > 0.0));
    let duv = vec2(along / (1.0 + sq), side * sha.x / ((1.0 - sq * 0.3) * prof));
    var cov = soft_circle(length(duv), r, max(r * 0.05, 0.15));

    let tail_spd = min(spd, 40.0);
    let tl = fish_tail_len(r, spd);
    if cov < 1.0 && along < 0.0 && along > -tl {
        let tail_t = -along / tl;
        // LOD: keep the tail SHAPE but drop the per-fragment flap animation
        // (sin/pow/smoothstep) — the wiggle is invisible at this zoom.
        var flap = 1.0;
        if !lod {
            let flap_speed = 2.0 + tail_spd * 0.07;
            let flap_phase = push.time * flap_speed + hash11(f32(id) * 7.31) * 6.2831853 - tail_t * 2.8;
            let flap_axis = abs(sin(flap_phase));
            let flap_shape = smoothstep(0.14, 0.9, pow(flap_axis, 0.65));
            let tip = smoothstep(0.12, 0.95, tail_t);
            let flap_amount = clamp(tail_spd / 22.0, 0.03, 0.55);
            let flap_width = mix(0.42, 1.0, flap_shape);
            flap = mix(1.0, flap_width, flap_amount * tip);
        }
        let wf = select(0.16 + (tail_t - 0.7) / 0.3 * 0.5, 1.0 - tail_t * 1.2, tail_t < 0.7);
        let w = r * (1.0 - sq * 0.5) * wf * 0.9 * flap;
        let gap = select(0.0, r * 0.15 * ((tail_t - 0.8) / 0.2), tail_t > 0.8);
        let curve = abs(side);
        let fade = select(1.0, curve / max(gap, 0.01), tail_t > 0.8 && curve < gap);
        cov = max(cov, (1.0 - smoothstep(w * 0.5, w, curve)) * (1.0 - tail_t * 0.3) * fade);
    }
    return cov;
}

// Render fish body, tail, pattern and eye
fn render_fish(pix: vec2f, vel: vec2f, rad: f32, p: u32, id: u32, mask_slice: u32, lod: bool) -> vec4f {
    let is_meat = p == MEAT_PAT;
    let bp = fish_base_pattern(p);

    let spd = length(vel);
    let dir = select(vec2(1.0, 0.0), vel / spd, spd > 1e-5);
    let perp = vec2(-dir.y, dir.x);
    let along = dot(pix, dir);
    var side = dot(pix, perp); if dir.x > 0.0 { side = -side; }

    // LAB SUB-PIXEL SPLAT. Pulled back over the whole rack a tank fish is thinner
    // than a pixel, so the body SDF falls BETWEEN the sample points and most fish
    // paint nothing at all — the tanks go black and the lab reads as empty exactly
    // where it should read as stocked. The floor is a fixed size in PIXELS at the
    // fish's own centre, NOT a bigger fish: the drawn body keeps shrinking with the
    // camera as it always did, and once it is wider than the splat (well before a
    // tank fills the screen) the max() below is a no-op. Pull further out and the
    // speck stops shrinking — it never grows.
    var zoom_l = 1.0;          // lab camera scale, same expression as the vertex stage
    var splat = 0.0;
    if push.scene == 2.0 {
        let aspect_l = push.screen.x / push.screen.y;
        let rows_l = f32(u32(push.lab_rows));
        let cols_l = f32(u32(push.lab_cols));
        let gh_l = rows_l * 180.0 + (rows_l - 1.0) * 8.0;
        let gw_l = cols_l * 198.0 + (cols_l - 1.0) * 8.0;
        zoom_l = max(gh_l * 0.575, gw_l * 0.575 / aspect_l) / max(push.lab_zoom, 0.01);
        splat = 1.0 - smoothstep(0.8, 1.7, length(pix) * push.screen.y * 0.5 / zoom_l);
    }

    // The body-extent reject has to let the splat's fragments through, or a
    // sub-pixel fish is discarded before it can paint its dot.
    if splat < 0.01 && (abs(side) > rad * 1.8 || along > rad * 2.0) { return vec4(0.0); }

    // Real fish silhouette at every LOD: fish_body_cov internally drops the
    // per-fragment flap/texture/eye work when lod is true (see its `lod` branch),
    // so the shape stays correct while staying cheap at the zoomed-out scale.
    var cov = fish_body_cov(along, side, spd, rad, bp, id, lod);

    // SMALL-ON-SCREEN CRISPEN. Past m3.2 a fish is only ~4-6 px long on screen, and
    // at that size the body SDF's soft edge is most of the fish — every one renders
    // as a dithered crumb instead of a fish shape, and a screenful of them reads as
    // texture, not as an ocean full of fish. Push the coverage through a hard ramp
    // once the fish drops under ~8 px so the silhouette (nose, belly, tail fork)
    // lands as solid pixels with a crisp edge. Costs one smoothstep on a value we
    // already have — no texture fetch, nothing baked, so it stays fast.
    // The LAB has the same problem from the other direction: a tank fish is drawn
    // big when you're down at one tank, but pulled back over a full rack it is the
    // same few-pixel crumb, so the racks read as grey fuzz. Same measure, same
    // ramp — it just needs the lab camera's zoom instead of the ocean's, so it
    // stays exactly 0 (no change at all) once you're zoomed in on a tank.
    // The lab measures its distance in a REFERENCE 540-tall view instead of real
    // pixels: how far out the rack camera is (how many tanks fill the screen) is what
    // should decide the look, not the monitor — otherwise the same rack reads two
    // different ways on a 4K screen and in a small window.
    var px_half = rad * push.screen.y / (320.0 * max(push.zoom, 0.01));
    if push.scene == 2.0 { px_half = rad * LAB_REF_H * 0.5 / zoom_l; }
    // Panel/overlay fish are CPU-sized to a fixed ~26 px, so this lands far past
    // the ramp for them and they are untouched without needing a flag test.
    let tiny = select(0.0, 1.0 - smoothstep(3.0, 8.0, px_half), push.scene == 1.0 || push.scene == 2.0);
    if tiny > 0.0 { cov = mix(cov, smoothstep(0.12, 0.42, cov), tiny); }
    cov = max(cov, splat);   // after the crispen ramp, which would binarize the dot away

    if cov < 0.01 { return vec4(0.0); }

    let sha = SHAPES_A[bp];
    let shb = SHAPES_B[bp];
    let r = rad * shb.w;
    let sq = min(spd * 0.02, 0.4 / max(sha.x, 0.5));

    let pp = PAL_P[bp];
    // Palette: Marble's teal/green/cream, or Meatfish's burgundy/gold/cream.
    // Palette + colour morph come from fish_skin.wgsl (shared with the research
    // bar's slot skin in box.wgsl).
    let pal3 = fish_morph_pal(bp, mask_slice % 6u);
    var c0 = pal3[0];
    var c1 = pal3[1];
    var c2 = pal3[2];
    if is_meat {
        // Meatfish keeps its signature butcher-red and takes no morph.
        c0 = vec3f(0.5, 0.08, 0.15);
        c1 = vec3f(0.9, 0.75, 0.2);
        c2 = vec3f(0.92, 0.88, 0.78);
    }
    var col = c0;
    let pat_uv = vec2(
        clamp(along / max(r, 0.001) * 0.5 + 0.5, 0.0, 1.0),
        clamp(side / max(r * (1.0 - sq * 0.25), 0.001) * 0.5 + 0.5, 0.0, 1.0)
    );

    // mask_slice is computed in the vertex shader from school_center + pattern
    // so every fish in the same school of the same pattern picks the same mask.
    // LOD: skip the texture fetch (the expensive per-fragment op) — the pattern
    // markings are invisible at this zoom, so use the average mix so the body
    // colour still lands in the right place between the palette stops.
    var m = vec2f(0.5, 0.28);
    if !lod { m = textureSampleLevel(pattern_tex, pattern_samp, pat_uv, i32(mask_slice), 0.0).rg; }
    // (same mix as fish_skin_color in fish_skin.wgsl — kept inline here because meat
    // overrides c0/c1/c2 above and `col` starts from the possibly-overridden c0)
    col = mix(mix(col, c1, m.x * pp.x), c2, m.y * pp.y);

    // Eye (skipped at LOD — sub-pixel at this zoom)
    if !lod {
        let er = r * 0.12;
        col = mix(col, vec3(0.02), soft_circle(length(vec2(along - r * 0.65, side + r * 0.15)), er, er * 0.3) * 0.9);
    }

    // Overhead lighting
    let top_light = smoothstep(r * 0.4, -r * 0.4, side);
    col *= 0.85 + top_light * 0.25;
    col += vec3(0.04, 0.05, 0.06) * top_light;

    // LAB DISTANCE POP. Zoomed in on a tank, `tiny` is 0 and the fish keeps exactly
    // its in-tank look — no tint, no lift, nothing. Pulled back, the eye no longer
    // resolves the pattern or the eye dot, only an average colour over ~3 px, and
    // that average sits dim and near-neutral: a rack of full tanks reads as grey.
    // Push saturation along the grey->colour axis and lift the level, ramped by the
    // same `tiny` that crispens the silhouette, so the species stay distinguishable
    // by colour at rack distance. Hue is untouched, so it is the same fish, louder.
    if tiny > 0.0 && push.scene == 2.0 {
        let l = dot(col, vec3f(0.299, 0.587, 0.114));
        let popped = mix(vec3f(l), col, 1.8) * 1.4 + vec3f(0.03, 0.045, 0.05);
        col = mix(col, max(popped, vec3f(0.0)), tiny);
    }

    return vec4(col, cov);
}

// Additive RGB to overlay on a popping fish (rainbow flash, 0 outside the pop window).
fn pop_flash_add(pop_t: f32, time: f32) -> vec3f {
    if pop_t < 0.0 || pop_t >= 0.25 { return vec3f(0.0); }
    let p = pop_t / 0.1;
    let intensity = select(1.0 - saturate((pop_t - 0.1) / 0.15), p, p < 1.0);
    return mix(vec3f(1.0), rgb_phase(time * 20.0), 0.2) * intensity * 2.0;
}

// Fragment shader: compose fish with damage tint, pop flash, and x-ray
@fragment fn fs(v: VsOut) -> @location(0) vec4f {
    let clip_uv = v.pos.xy / push.screen;
    if (clip_uv.x < push.clip_left || clip_uv.y < push.clip_top ||
        clip_uv.x > push.clip_right || clip_uv.y > push.clip_bottom) { discard; }

    // FISH_FLAG_CARGO — the sorter stream is clipped to the machine it lives in:
    // the tank-glass RECT, plus the two BORES it rides through. The wander amp
    // stacks on the home spread and a sprite extends ~1.4-2.8x its radius, so
    // without this fish poke out through the glass on every edge.
    //   TOP exemption — the exit stream rises above the tank inside the drawn
    //     outlet bore (kept only within its x-span; the CPU funnel forces exiting
    //     fish fully on-column before the top frame).
    //   LEFT exemption — the MIRROR of it: the entry stream rides in along the
    //     feeder bore, so fragments left of the wall are kept within the feeder
    //     bore's y-span. That is what makes the way IN look like the way OUT —
    //     one fish swimming down a visible tube, instead of the old hard-masked
    //     conveyor that got sliced in half at the wall when you zoomed in.
    // The 1e8 guard skips the mask when no sorter rect was pushed (defaults ±1e9).
    if (v.flags & 16384u) != 0u && push.sorter_wall_x < 1.0e8 {
        let cw = v.world_pos + v.local;
        if cw.x < push.sorter_wall_x {
            if cw.y < push.sorter_feed_y0 || cw.y > push.sorter_feed_y1 { discard; }
        } else {
            if cw.x > push.sorter_right_x || cw.y < push.sorter_bot_y { discard; }
            if cw.y > push.sorter_top_y && (cw.x < push.sorter_pipe_x0 || cw.x > push.sorter_pipe_x1) { discard; }
        }
    }

    // Title: skip all pattern/color/eye/lighting — only need body coverage for dark silhouettes
    if push.scene == 0.0 {
        let spd = length(v.vel);
        let dir = select(vec2(1.0, 0.0), v.vel / spd, spd > 1e-5);
        let perp = vec2(-dir.y, dir.x);
        let along = dot(v.local, dir);
        var side = dot(v.local, perp); if dir.x > 0.0 { side = -side; }
        if abs(side) > v.radius * 1.8 || along > v.radius * 2.0 { discard; }
        let bp = fish_base_pattern(v.pattern);
        let cov = fish_body_cov(along, side, spd, v.radius, bp, v.id, false);
        if cov < 0.05 { discard; }
        return vec4f(vec3f(0.01, 0.015, 0.03), cov);
    }

    // Zoomed-out LOD (Ocean): driven by the camera pull-back, not the milestone — the
    // fish still goes through the SAME shape/palette/lighting and all the tints below, so
    // it looks identical, it just skips the per-fragment work that's invisible at this
    // scale (pattern texture fetch, eye, tail-flap animation). Kicks in once the view is
    // zoomed out far enough that fish are tiny (same FISH_LOD_ZOOM the Sandbox uses).
    //
    // LOD is a per-fragment COST decision and nothing else: ONE body draws ONE fish at
    // every zoom. It used to draw NINE ("nine fish inside one fish") past FISH_LOD_ZOOM
    // to fake density without adding bodies — correct when the body count at that zoom
    // was small, and a 9x over-count once init_ocean_fish's ONE DENSITY LAW took over.
    // That law sizes the population from the water actually on screen and by m4.1 it
    // already asks for MORE bodies than the FISH_COUNT cap can hold (~323k vs 277,680),
    // i.e. it believes 277,680 bodies IS a full ocean. Multiplying that by 9 put ~2.5M
    // fish silhouettes on the frame — about five per pixel — so the ocean rendered as a
    // uniform sparkling mist with no readable fish and no visible response to the cursor
    // (Mike 2026-07-29, "milestone 4 fish sparkly and not interactive"). Density is the
    // law's job; the renderer must stay density-neutral.
    // (TRIED 2026-08-02: also taking this path whenever the fan is on, so m3.4 at zoom
    // 6.33 would stop paying for pattern/eye/flap on 438k specks. Measured 1.745 ->
    // 1.757 ms at m3.4, i.e. nothing — /Fish there is not fs-ALU bound, it is raw fill.
    // Reverted rather than shipped, since it changes what m4.0 looks like for no gain.)
    // ── LOD FISH: THE CHEAP PATH ────────────────────────────────────────────
    // Past FISH_LOD_ZOOM the camera is far enough out that a drawn fish is a few
    // pixels across and, with the fan on, ten of every eleven are satellites.
    // Nsight (2026-08-03, m4.1 at 3840x2400) put /Fish at 8.87 ms — 40.5% of the
    // whole frame — and everything below this point is invisible at that size:
    // the body SDF's nose/belly/tail fork, the palette morph, the eye, the
    // shaft/caustic/abyss lighting, the scan grid. So the LOD fish stops paying
    // for any of it and returns here (Mike 2026-08-03: "extremely zoomed out here
    // so can literally almost be circle if thats faster", perf over looks).
    //
    // KEPT, because each still reads at speck size for a few ALU ops:
    //   variety  per-fish value + warm/cool tilt; without it the abyss is one flat
    //            colour repeated a million times (the same three hashes the old
    //            cheap block used, moved up here)
    //   abyss    the per-fish mul/add the vertex stage already resolved
    //   speed    the red marking fish dragged into a whirlpool
    //   cursor   the lamp under the scanner — gameplay feedback, not decoration
    //
    // The shape is an oriented TEARDROP rather than a circle: a couple of ALU ops
    // more, and it still points where the fish is swimming.
    //
    // NOT a smaller quad. Measured 2026-08-03: shrinking the satellite quad to
    // 1/16 of its area saved 1.7 ms while removing the fish ENTIRELY saved 3.7 —
    // this pass is not fill-bound, so tightening the quad was never the lever.
    // The per-fish shader work is, which is what this skips.
    if push.scene == 1.0 && push.zoom >= FISH_LOD_ZOOM {
        let spd_l  = length(v.vel);
        let dir_l  = select(vec2f(1.0, 0.0), v.vel / spd_l, spd_l > 1e-5);
        let perp_l = vec2f(-dir_l.y, dir_l.x);
        let al_l   = dot(v.local, dir_l) / max(v.radius * 2.2, 1e-5);
        let sd_l   = dot(v.local, perp_l) / max(v.radius * 1.05, 1e-5);
        // Tail half narrows, so the blob carries a heading instead of being a dot.
        let taper_l = 1.0 + 0.6 * max(al_l, 0.0);
        let d_l = al_l * al_l + sd_l * sd_l * taper_l * taper_l;
        if d_l >= 1.0 { discard; }

        // Body colour resolved per FISH in vs (tank_lod.yzw, meatfish override
        // included) — the palette's dynamically-indexed const-array fetches don't
        // belong in this fragment path. Since 2026-08-28 vs writes the BARE BASE
        // STOP again (the brighter average-mask resolve was part of the reverted
        // 08-27 brightness pass — see the vs tank_lod block).
        var rgb_l = v.tank_lod.yzw;

        let cv_l = hash_u32(v.id ^ 0x9E3779B9u);
        let ct_l = hash_u32(v.id ^ 0x85EBCA6Bu) - 0.5;
        rgb_l *= (0.74 + 0.52 * cv_l) * vec3f(1.0 + ct_l * 0.22, 1.0 + ct_l * 0.05, 1.0 - ct_l * 0.20);
        rgb_l = rgb_l * v.abyss_mul + v.abyss_add;

        // Un-widened window, matching the full path — see the speed_tint note there.
        let vzk_l = pow(max(push.zoom / 1.2, 1.0), FISH_SPEED_ZOOM);
        var st_l  = smoothstep(50.0 * vzk_l, 300.0 * vzk_l, spd_l);
        // A fresh respawn arrives with a school-spring yank, so its first frames
        // sit in the "dragged into a whirlpool" window and it POPPED IN RED —
        // random red pepper across the abyss (Mike 2026-08-03). The tint means
        // sustained speed; mute it while the fish settles in.
        if v.spawn_time > 0.0 { st_l *= smoothstep(0.5, 1.2, push.time - v.spawn_time); }
        // 0.8, not the rich path's 0.6 (2026-08-28 "still not red enough after
        // m4.0"): this path's fish wear the dark BASE STOP, so the same mix
        // fraction lands visibly duller than m4.0's full-palette fish — the
        // stronger mix is what makes the red land equal. Twin: vs_sat.
        rgb_l = mix(rgb_l, vec3f(1.0, 0.5, 0.1), st_l * 0.8);
        rgb_l *= 1.0 + st_l * FISH_SPEED_BRIGHT * FISH_HOT_GAIN;

        let ch_l = max(push.damage_radius * 0.5, 1.0);
        let cd_l = length(v.pos.xy - vec2f(push.cursor_x, push.cursor_y) * push.screen);
        // 1.7x the close-camera lamp: at speck size the brighten is spread over
        // 2-3 px per fish, so the same gain reads far dimmer — the cursor has to
        // OBVIOUSLY light the water it's working (Mike 2026-08-03).
        rgb_l *= 1.0 + (1.0 - smoothstep(ch_l, ch_l * 2.6, cd_l)) * FISH_CURSOR_BRIGHT * 1.7;
        // KILL READ: the dying fish flares in its OWN colours while it collapses
        // (radius shrink in vs) — the fish is affected, not the water. The first
        // cut mixed toward flat white, which at volley kill-rates fogged whole
        // beam paths into "giant white light" (Mike 2026-08-03).
        if v.pop_time > 0.0 {
            let pa_l = (push.time - v.pop_time) * POP_RATE;
            if pa_l >= 0.0 {
                // Self-coloured flare + a WHITE core inside the fish's own pixels.
                // MUTED ON DRAGGED FISH (st_l — the same "being hauled" window the
                // red tint uses): the vortex kills a continuous stream at its
                // mouth, and every one of those flashing white read as jank
                // sparkle around the hole (Mike 2026-08-03). Deliberate kills —
                // cursor, beams — hit fish swimming at school speed, so they keep
                // the full spark; the hole's chow-line dies quietly (the collapse
                // still shows it).
                let e_l = exp(-pa_l * 6.0) * (1.0 - st_l);
                rgb_l = rgb_l * (1.0 + 1.6 * e_l) + vec3f(1.5, 1.45, 1.3) * e_l;
            }
        }

        // CRISP EDGE + TAIL FORK, or a screenful of these reads as CLUMPS rather than
        // fish (Mike 2026-08-03). This is the same problem — and the same answer — as
        // the SMALL-ON-SCREEN CRISPEN in render_fish: at a few pixels across, a soft
        // falloff IS most of the fish, so neighbours blend into one another and the
        // shoal turns into cloud. Ramp coverage hard so the body lands as solid pixels
        // with a one-pixel rim, then bite a notch out of the trailing tip so the
        // silhouette forks. Two smoothsteps on values already in hand.
        var cov_l = smoothstep(1.0, 0.74, d_l);
        cov_l *= 1.0 - smoothstep(0.60, 1.0, al_l) * (1.0 - smoothstep(0.0, 0.34, abs(sd_l)));
        if cov_l < 0.02 { discard; }
        return vec4f(rgb_l, cov_l);
    }

    let cheap = push.scene == 1.0 && push.zoom >= FISH_LOD_ZOOM;
    var col = render_fish(v.local, v.vel, v.radius, v.pattern, v.id, v.mask_slice, cheap);
    // ABYSS COLOUR VARIETY. The cheap path skips the pattern texture fetch, so every fish
    // of a species comes out the same flat colour — at speck size that is a field of
    // identical dots. This is the fetch's variety put back with arithmetic instead of
    // bandwidth: a per-fish value shift plus a small warm/cool channel tilt, three hashes
    // and a multiply, no sampler, no extra memory traffic. Only on the cheap path, so it
    // cannot touch any camera where the real pattern is actually visible.
    if cheap {
        let cv = hash_u32(v.id ^ 0x9E3779B9u);
        let ct = hash_u32(v.id ^ 0x85EBCA6Bu) - 0.5;
        let tone = vec3f(1.0 + ct * 0.22, 1.0 + ct * 0.05, 1.0 - ct * 0.20);
        col = vec4f(col.rgb * (0.74 + 0.52 * cv) * tone, col.a);
    }

    // Sorter cargo is seen through cyan process water. Keep the real pattern,
    // but pull it into the pipe/tank lighting so it reads as submerged instead
    // of a normal fish sprite painted over the plumbing.
    if (v.flags & 16384u) != 0u {
        col = vec4f(mix(col.rgb, vec3f(0.035, 0.16, 0.20), 0.24) * 0.82, col.a * 0.92);
        // Underwater caustics ripple over the submerged cargo as it flows through
        // the pipe — dappled cyan light that shifts independently of the fish.
        let cw = v.world_pos;
        let cau = 0.5 + 0.5 * sin(cw.x * 0.05 + cw.y * 0.03 + push.time * 2.0
                                  + sin(cw.x * 0.018 - push.time * 1.3) * 2.0);
        col = vec4f(col.rgb + vec3f(0.06, 0.13, 0.15) * pow(cau, 3.0), col.a);
    }

    // Mutant: subtle hue shift
    if (v.flags & 1u) != 0u {
        col = vec4f(mix(col.rgb, col.gbr, 0.5), col.a);
    }

    let eff_damage = v.damage;  // damage is always non-negative (panel fish carry FISH_FLAG_PANEL, damage stays 0)

    // "Moving fast" is relative to the CAMERA, not to world units: swim speed is
    // scaled by fish_zoom_k (physics.wgsl), so a flat 50..300 window would light the
    // whole pulled-back ocean orange (m4.1 cruise alone lands mid-window). Scale the
    // window by the same factor — the tint keeps meaning "faster than its schoolmates".
    // push.zoom is 0 in the lab push, so max(..,1) leaves every lab/panel fish alone.
    let vel_zk = pow(max(push.zoom / 1.2, 1.0), FISH_SPEED_ZOOM);
    // ...and widened again past FISH_LOD_ZOOM. The zoom scaling above keeps the tint
    // meaning "faster than its schoolmates", but from m4.1 the whirlpools are strong
    // enough that most of the frame clears the top of the window, so the whole ocean
    // reddens instead of just the water being dragged into a hole ("m4.1+ only make more
    // red near blackhole not entire screen", Mike 2026-08-01). The fade itself is already
    // right — a fish reddens as it accelerates, and the fastest fish ARE the ones spiralling
    // in — so this is only the window, moved up so the gradient lands around the vortex
    // rather than saturating across the frame. The top moves further than the bottom, which
    // steepens it: ordinary abyss cruising sits below the ramp, and only the genuinely
    // hole-bound fish reach full red. Exactly 1.0 below the threshold — m4.0 and earlier
    // are untouched.
    // NO widened hot window past FISH_LOD_ZOOM any more (2026-08-28, Mike: "m4.0
    // the fish get much more red it looks way nicer"): the old ×2.2/×2.9 factor
    // made a hauled fish that reddens at m4.0 barely tint from m4.1 on — the one
    // milestone whose centrepiece IS fish being dragged fast lost its red at the
    // sub boundary. vel_zk already scales the thresholds with the camera; the
    // extra factor was double-compensation. MUST match the cheap-fs and vs_sat
    // twins.
    let speed_tint = smoothstep(50.0 * vel_zk, 300.0 * vel_zk, length(v.vel));

    // The Ocean's light terms — computed here because the HOT tint below needs the
    // intake, and the dim further down needs all of them. (Zero everywhere else, so
    // lab / panel / title fish are untouched.)
    let abyss_lit = push.milestone >= 4.0 && push.blackhole_on > 0.0 && push.scene == 1.0;
    let in_ocean = push.scene == 1.0 && !abyss_lit;
    var shaft = 0.0;
    var intake = 0.0;
    var cursor_lit = 0.0;
    // How hard the SPEED terms (orange tint + red lift) run. Full everywhere except the
    // early ocean — see FISH_EARLY_HOT.
    var hot_ms = 1.0;
    if in_ocean {
        shaft = compute_shaft_strength(v.pos.xy / push.screen, push.time, push.screen.x / push.screen.y);
        let cur_px = vec2f(push.cursor_x, push.cursor_y) * push.screen;
        let cur_d = length(v.pos.xy - cur_px);
        if push.suck != 0.0 && push.suck_radius > 0.0 {
            // screen-space, like the suction itself: suck_radius is world units and the
            // reach scales with zoom (physics.wgsl slop_sr), so converting to pixels
            // cancels the zoom entirely — the same disc at every camera distance.
            let reach_px = push.suck_radius * push.screen.y / 320.0 * 1.15;
            intake = 1.0 - smoothstep(reach_px * 0.35, reach_px, cur_d);
        }
        // THE CURSOR IS A LAMP, suction or not. Fish under it read at full brightness
        // and the light falls off over a halo well past the bracket, so the scanner
        // carries a pool of light with it instead of switching on at the bracket's
        // edge — you can see what you are ABOUT to be over. Half-span in pixels is
        // damage_radius * 0.5, the same mapping cursor.wgsl draws the bracket with.
        let cur_half = max(push.damage_radius * 0.5, 1.0);
        cursor_lit = 1.0 - smoothstep(cur_half, cur_half * 2.6, cur_d);
        // ...but NOT before m2.4. The lamp only exists to undim (and then over-lift) the
        // fish the dim took away, and the dim doesn't run down there — so all it did in
        // the early ocean was drag a bright disc around an already-lit school. Fades in
        // on the same window as the dim it answers (shared.wgsl), so the lamp and the
        // dark it's for arrive together.
        cursor_lit *= smoothstep(FISH_EARLY_MS_LO, FISH_EARLY_MS_HI, push.milestone);
        // ...and the speed terms come UP on that same window (shared.wgsl FISH_EARLY_HOT):
        // pre-m2.4 a pull read as a red disc. Ocean only, so lab / panel / title fish —
        // which don't carry a meaningful push.milestone — keep the tint they always had.
        hot_ms = mix(FISH_EARLY_HOT, 1.0,
                     smoothstep(FISH_EARLY_MS_LO, FISH_EARLY_MS_HI, push.milestone));
    }

    // The tint COLOUR is UNCHANGED — same hue, same 0.6 mix it always had from m2.4 on.
    // Pushing it further was tried and it flattened the whole read (Mike: "you changed
    // the red tint too much ... should be the same red as before"). hot_ms only scales
    // it DOWN in the early ocean, and is exactly 1.0 by m2.4.
    col = vec4f(mix(col.rgb, vec3f(1.0, 0.5, 0.1), speed_tint * 0.6 * hot_ms), col.a);
    // What's new is only the LIFT, and it is keyed on the fish's OWN SPEED — not on
    // standing in the intake. A radius-based term turns every fish in the suction red
    // on the same frame, which is a disc of red, not fish reacting ("not just do all
    // fish at once on suck"); keyed on speed, each fish reddens as it individually
    // accelerates into the pull and fades back as it slows, which is the same smooth
    // curve the tint above already rides. The intake still LIGHTS fish (the dim term
    // below), it just doesn't colour them.
    // The lift is RED-WEIGHTED, not a neutral scale: an even multiply raises all three
    // channels together, so the instant it clips the fish is white — which is what the
    // suction looked like. Red clipping first, with green/blue still climbing well
    // below 1, is what makes a saturating fish go BRIGHT RED instead of white.
    col = vec4f(col.rgb * (1.0 + speed_tint * FISH_SPEED_BRIGHT * hot_ms * FISH_HOT_GAIN), col.a);

    // Red damage tint (additive glow). Titanium fish (m4.1) take ~3× the damage to
    // pop, so they sit in this reddened state much longer as you wear them down —
    // that's the "turn red as you damage them" read, no flat armor coat needed.
    if eff_damage > 0.05 {
        let flex_red = vec3f(0.87, 0.32, 0.32) * 1.5;
        let shine = smoothstep(0.0, 0.8, eff_damage);
        col = vec4f(col.rgb + flex_red * shine * 0.6, col.a);
    }

    // UNLIT DIM (Ocean): a fish that is neither standing in a god-ray shaft nor inside
    // the cursor's intake runs dark. fs_composite already ADDS shaft light to the fish
    // it crosses; on its own that only made the bright ones brighter against an evenly
    // lit school, so the columns never read as columns. Dimming the rest is the other
    // half of the same contrast — and it puts the light exactly where the player is
    // working, since the intake counts as its own light source.
    //   SHAFT — the identical field post.wgsl lights the water with (shared.wgsl), read
    //           at this fragment's screen UV and this frame's time, so a fish lights up
    //           as a shaft sweeps over it rather than on some second, drifting pattern.
    //   INTAKE — screen-space, like the suction itself: suck_radius is world units and
    //           the reach scales with zoom (physics.wgsl slop_sr), so converting to
    //           pixels cancels the zoom out entirely and the lit disc is the same size
    //           on screen at every camera distance. Feathered, not a hard disc edge.
    // Skipped under the abyss whirlpool lighting below, which owns the same job down
    // there and would otherwise darken twice.
    if in_ocean {
        // SPEED is a light too: a fish moving fast is being ACTED ON — hauled by the
        // intake, blown by a volley, fleeing — and the dim exists to make exactly that
        // legible. Folding it in here (rather than letting the HOT lift above fight the
        // dim) means a fast fish keeps its full brightness wherever it is.
        // MACHINE LIGHT (bits 22-25, stamped in physics.wgsl): the drones and their
        // beams are light sources too — the brightest ones in the frame while a volley
        // runs — so the fish around them are lit BY them instead of the rig reading as
        // decals over dark water. Tinted toward the beams' own cold blue rather than
        // just brightened, so the pool of light belongs to the gear that cast it.
        let mach = f32((v.flags >> 22u) & 15u) / 15.0;
        let lit = saturate(max(max(shaft * 2.2, intake), max(max(speed_tint, cursor_lit), mach)));
        // The dim itself fades IN with progression (shared.wgsl): pre-m2.4 there is no
        // machine light and barely any school, so dimming only blackened an empty frame.
        let dim_ms = mix(1.0, FISH_UNLIT_DIM,
                         smoothstep(FISH_EARLY_MS_LO, FISH_EARLY_MS_HI, push.milestone));
        col = vec4f(col.rgb * mix(dim_ms, 1.0, lit), col.a);
        if mach > 0.0 {
            col = vec4f(col.rgb * (1.0 + mach * FISH_MACHINE_BRIGHT)
                        + FISH_MACHINE_COL * mach * mach * 0.45, col.a);
        }
        // ...and the cursor doesn't just restore brightness, it ADDS. Undimming alone
        // only brings a fish back to what every other fish looked like before today,
        // which is not "brighter under the cursor" — it's "not darker". This pushes
        // past the baseline, so the scanner's pool of light is a real highlight.
        col = vec4f(col.rgb * (1.0 + cursor_lit * FISH_CURSOR_BRIGHT), col.a);
        if cursor_lit > 0.001 {
            let cs_l = dot(col.rgb, vec3f(0.299, 0.587, 0.114));
            col = vec4f(max(mix(vec3f(cs_l), col.rgb, 1.0 + cursor_lit * FISH_CURSOR_SAT), vec3f(0.0)), col.a);
        }
        // ...and so does the INTAKE, on its own. Taking the intake out of the hot tint
        // (it was reddening the whole disc at once) also took away the only lift it
        // had, so a fish in the suction was merely un-dimmed — back to the brightness
        // every fish used to have, which next to the new dark water reads as DIMMER
        // than before ("the fish seem less bright during suck now"). The suck reach is
        // far wider than the cursor halo, so most of the intake got nothing at all.
        // This is a neutral lift, deliberately not red: colour stays the speed tint's
        // job, so fish still redden individually as they accelerate in rather than the
        // whole disc lighting up in one hue.
        col = vec4f(col.rgb * (1.0 + intake * FISH_INTAKE_BRIGHT), col.a);
        // EARLY COLOUR POP — same window as the dim, running the other way: full at m1,
        // gone by m2.4. Last of the ocean terms so it lifts the fish as the player
        // actually sees it, lights and all, rather than a palette value that the dim
        // and the lamps then push back around.
        let pop = 1.0 - smoothstep(FISH_EARLY_MS_LO, FISH_EARLY_MS_HI, push.milestone);
        if pop > 0.001 {
            let pop_l = dot(col.rgb, vec3f(0.299, 0.587, 0.114));
            col = vec4f(max(mix(vec3f(pop_l), col.rgb, 1.0 + pop * FISH_EARLY_SAT), vec3f(0.0))
                        * (1.0 + pop * FISH_EARLY_VIVID), col.a);
        }
    }

    // LIVE WIRE (eel prize): flags bit 20 = this body is crossing a live wire THIS
    // frame (physics re-stamps it) — a bright electric shock crackle over it, so
    // fish AND creatures visibly get zapped where they cross the current.
    if (v.flags & 0x100000u) != 0u {
        let crackle = 0.6 + 0.4 * sin(push.time * 46.0 + v.vel.x * 0.5 + f32(v.pattern) * 2.3);
        col = vec4f(mix(col.rgb, vec3f(0.55, 0.78, 1.2), 0.55) * crackle + vec3f(0.10, 0.22, 0.5), col.a);
    }

    // LURE DAZZLE (angler prize): flags bit 21 = this body is standing in a lure
    // light THIS frame (physics re-stamps it, dithered at the halo's rim). It
    // flares cold blue-white — moth-to-flame, the beat before the knot takes it.
    // Without this the run only THINNED the school and you couldn't tell the lure
    // from the beam; now the light visibly catches the fish it passes.
    if (v.flags & 0x200000u) != 0u {
        let daz = 0.8 + 0.2 * sin(push.time * 34.0 + f32(v.pattern) * 1.9);
        col = vec4f(mix(col.rgb, vec3f(0.62, 0.92, 1.35), 0.7) * daz + vec3f(0.06, 0.18, 0.42), col.a);
    }

    // ABYSS LIGHTING (m4 Ocean, whirlpool active — Mike: "i liked the fish
    // lighting m4.0"): the whirlpool is the abyss's LIGHT SOURCE — fish in the
    // open ocean run DARK (the creatures are the focus down here) and light up
    // SMOOTHLY inside the hole's radius (physics quantizes 0..31 proximity into
    // flags bits 9-13). A soft warm lift near the mouth so the pool of light
    // reads like the maelstrom's own glow.
    // Abyss lighting + whirlpool heat + per-fish hue, all resolved in the vertex shader
    // (see "ABYSS TINT" there). One multiply-add.
    col = vec4f(col.rgb * v.abyss_mul + v.abyss_add, col.a);


    if v.pop_time > 0.0 {
        let pop_t = (push.time - v.pop_time) * POP_RATE;
        col = vec4f(col.rgb + pop_flash_add(pop_t, push.time), col.a);
        if (1.0 - smoothstep(0.1, 0.3, pop_t)) < 0.3 { discard; }
    }

    // M4 abyss: respawned fish FADE in as well as grow (see the vertex grow) —
    // the respawn teleport must show zero flicker, or mass volleys read as
    // fish flying everywhere.
    if push.scene == 1.0 && push.milestone >= 3.95 && v.spawn_time > 0.0 {
        let fade_in = clamp((push.time - v.spawn_time) / 0.6, 0.0, 1.0);
        col *= fade_in * fade_in;
    }

    // Spawn / respawn flash: boost to white for ~0.3s. Lab uses this for showcase
    // fish entry; Ocean uses it for respawn after a snare kill so the cycle reads.
    // Blackhole respawns also set spawn_time, but the visible flash on every
    // recycled fish reads as noise — gate it.
    // The m3.2+ respawn range uses the quiet grow-in (vertex stage) instead —
    // a flash on every recycled fish there would announce exactly what the
    // grow is hiding.
    if v.spawn_time > 0.0 && (push.scene == 1.0 || push.scene == 2.0) && push.blackhole_on <= 0.0
        && !(push.scene == 1.0 && push.milestone >= 3.15) {
        let fa = push.time - v.spawn_time;
        if fa >= 0.0 && fa < 0.3 {
            let boost = 1.0 + exp(-fa * 20.0) * 4.0;
            col = vec4f(col.rgb * boost, col.a);
        }
    }

    // Species overlay — dim non-selected fish
    if push.scene == 2.0 && push.overlay_pattern >= 0.0 && v.tank_lod.x > -90000.0 && (v.flags & 16384u) == 0u {
        let is_selected = abs(f32(v.pattern) - push.overlay_pattern) < 0.5;
        if !is_selected {
            let lum = dot(col.rgb, vec3f(0.299, 0.587, 0.114));
            col = vec4f(mix(col.rgb, vec3f(lum), 0.7) * 0.6, col.a);
        }
    }

    // Lab fish: darken under scan beam (skeleton rendered as separate additive pass)
    if push.scene == 2.0 && push.scanner_on > 0.5 && push.scanner_on < 1.5 && v.tank_lod.x > -90000.0 && (v.flags & 16384u) == 0u {
        let scan_t = fract(push.time / scan_period(push.scanner_on));
        let scan_y_norm = select(scan_t * 2.0, 2.0 - scan_t * 2.0, scan_t > 0.5);
        let scan_dist = abs(v.world_pos.y - v.tank_lod.x - 178.0 * (1.0 - 2.0 * scan_y_norm)) / 356.0;
        let scan_intensity = 1.0 - smoothstep(0.0, 0.12, scan_dist);
        col = vec4f(mix(col.rgb, vec3f(0.05, 0.2, 0.25), scan_intensity * scan_intensity * 0.6), col.a);
    }

    // Research-scanned fish: revealed grid pieces go dark X-ray so the
    // additive skeleton pass reads through them
    if push.scene == 2.0 && (v.flags & 256u) != 0u && v.tank_lod.x > -90000.0 {
        let spd_s = length(v.vel);
        let dir_s = select(vec2(1.0, 0.0), v.vel / spd_s, spd_s > 0.5);
        let perp_s = vec2(-dir_s.y, dir_s.x);
        let along_s = dot(v.local, dir_s);
        var side_s = dot(v.local, perp_s); if dir_s.x > 0.0 { side_s = -side_s; }
        let rv = scan_grid_reveal(along_s, side_s, v.radius, v.flags, push.time);
        col = vec4f(mix(col.rgb, vec3f(0.02, 0.10, 0.14), rv * 0.85), col.a);
    }

    // Panel (top carousel) edge fade — inv_mass carries a per-fish screen-edge
    // alpha so the first/last fish in the row fade out instead of hard-cutting.
    if (v.flags & 32u) != 0u {  // FISH_FLAG_PANEL
        col = vec4f(col.rgb, col.a * clamp(v.inv_mass, 0.0, 1.0));
    } else if push.scene == 2.0 && v.tank_lod.x > -90000.0 && v.inv_mass < 0.99 {
        // Showcase fish fade — per-tank, via inv_mass
        col = vec4f(col.rgb, col.a * max(v.inv_mass, 0.0));
    }

    if col.a < 0.05 { discard; }
    if (push.scene == 2.0 || push.scene == 3.0 || push.scene == 4.0) {
        return vec4f(col.rgb * col.a, col.a);
    }
    return vec4f(col.rgb, 1.0);
}

// Research scan: piece-grid reveal for a scanned fish. Flags bit 8 marks the
// scan target, bits 9..13 carry progress (0..31). The fish body is split into
// a 5x3 grid of pieces in fish-local space (columns tail→head); pieces reveal
// one by one with progress, the live piece flickers. Mirrors the screen-space
// rig in journal.odin research_render_scan_fx.
fn scan_grid_reveal(along: f32, side: f32, fr: f32, flags: u32, time: f32) -> f32 {
    if (flags & 256u) == 0u { return 0.0; }
    let p = f32((flags >> 9u) & 31u) / 31.0;
    let done_f = p * 15.0;
    let colf = floor(clamp((along + fr * 1.7) / (fr * 2.7) * 5.0, 0.0, 4.999));
    let rowf = floor(clamp((side + fr * 0.8) / (fr * 1.6) * 3.0, 0.0, 2.999));
    let idx = colf * 3.0 + rowf;
    if idx < floor(done_f) { return 0.85 + 0.15 * sin(time * 6.0 + idx * 1.7); }
    if abs(idx - floor(done_f)) < 0.5 { return (0.35 + 0.65 * abs(sin(time * 9.0))) * 0.9; }
    return 0.0;
}

// Seconds for one ping-pong of the tank scan beam. The LAB (scanner_on 1.0) runs
// the slow 10s sweep — it is ambient, you are meant to catch it out of the corner
// of your eye. The MANUAL's DATASETS figure (2.0) is a diagram someone reads for a
// few seconds: at 10s the beam spends most of its cycle off the school and the
// page just sits there. 3.75s crosses the fish every couple of seconds.
fn scan_period(scanner_on: f32) -> f32 {
    return select(1.25 * 8.0, 1.25 * 3.0, scanner_on > 1.5);
}

// Skeleton overlay fragment shader (Lab scene only, additive pass)
@fragment fn fs_skeleton(v: VsOut) -> @location(0) vec4f {
    if push.scanner_on < 0.5 { discard; }
    if (v.flags & 16384u) != 0u { discard; }  // cargo is inside process pipes, not the lab X-ray sweep

    let bp = fish_base_pattern(v.pattern);
    let spd = length(v.vel);
    let dir = select(vec2(1.0, 0.0), v.vel / spd, spd > 0.5);
    let perp = vec2(-dir.y, dir.x);
    let along = dot(v.local, dir);
    var side_f = dot(v.local, perp); if dir.x > 0.0 { side_f = -side_f; }

    let cov = fish_body_cov(along, side_f, spd, v.radius, bp, v.id, false);
    if cov < 0.05 { discard; }

    if v.tank_lod.x < -90000.0 { discard; }

    // Showcase fade — hide skeleton when fish are hidden during lab growth animation
    if v.inv_mass < 0.05 { discard; }

    let scan_t = fract(push.time / scan_period(push.scanner_on));
    let scan_y_norm = select(scan_t * 2.0, 2.0 - scan_t * 2.0, scan_t > 0.5);
    // THE MANUAL'S FIGURE SCANS ONE FISH, NOT A BAND. A swept line lights every body
    // that happens to share its Y, which is a row of white fish across the tank —
    // Mike: "just put the single fish taht scan in the lab when its zoomed in". So on
    // scanner_on == 2.0 the sweep is parked out of range: `sweep` below is then
    // identically 0 and the ONLY thing that can light a body is `reveal`, the per-fish
    // piece grid, which manual.odin arms on one overlay fish at a time. The LAB
    // (scanner_on 1.0) keeps its sweeping band and is untouched.
    let swept_dist = abs(v.world_pos.y - v.tank_lod.x - 178.0 * (1.0 - 2.0 * scan_y_norm)) / 356.0;
    let scan_dist = select(swept_dist, 100.0, push.scanner_on > 1.5);

    let reveal = scan_grid_reveal(along, side_f, v.radius, v.flags, push.time);
    if reveal <= 0.0 && scan_dist >= 0.12 { discard; }

    let fr = v.radius;

    // Spine (stops before skull)
    let spine = (1.0 - smoothstep(0.0, fr * 0.08, abs(side_f))) * select(1.0, 0.0, along > fr * 0.15);

    // Angled ribs
    let rib_x = abs(fract((along + abs(side_f) * 0.6) / (fr * 0.35)) - 0.5) * fr * 0.35;
    let rib_h = fr * 0.5 * (1.0 - abs(along) / (fr * 1.2));
    let rib = (1.0 - smoothstep(0.0, fr * 0.06, rib_x))
            * (1.0 - smoothstep(rib_h * 0.5, rib_h, abs(side_f)))
            * select(0.0, 1.0, along > -fr * 0.8 && along < fr * 0.6);

    // Skull with eye hole
    let skull_d = length(vec2f((along - fr * 0.5) * 0.85, side_f));
    let skull = (1.0 - smoothstep(fr * 0.32, fr * 0.42, skull_d))
              - (1.0 - smoothstep(fr * 0.08, fr * 0.12, length(vec2f(along - fr * 0.65, side_f + fr * 0.15)))) * 0.8;

    // Tail bones - unrolled to avoid DX12 issues with local array indexing
    let tail_pos = vec2f(along + fr * 1.1, side_f);
    var tail = 0.0;

    var t_dir = vec2f(0.7648, -0.6442);
    var t_along = dot(tail_pos, t_dir);
    var t_perp = abs(dot(tail_pos, vec2f(0.6442, 0.7648)));
    tail = max(tail, select(0.0, 1.0 - t_along / (fr * 0.6), t_along > 0.0 && t_along < fr * 0.6 && t_perp < fr * 0.04));

    t_dir = vec2f(0.9394, -0.3429);
    t_along = dot(tail_pos, t_dir);
    t_perp = abs(dot(tail_pos, vec2f(0.3429, 0.9394)));
    tail = max(tail, select(0.0, 1.0 - t_along / (fr * 0.6), t_along > 0.0 && t_along < fr * 0.6 && t_perp < fr * 0.04));

    t_along = tail_pos.x;
    t_perp = abs(tail_pos.y);
    tail = max(tail, select(0.0, 1.0 - t_along / (fr * 0.6), t_along > 0.0 && t_along < fr * 0.6 && t_perp < fr * 0.04));

    t_dir = vec2f(0.9394, 0.3429);
    t_along = dot(tail_pos, t_dir);
    t_perp = abs(dot(tail_pos, vec2f(-0.3429, 0.9394)));
    tail = max(tail, select(0.0, 1.0 - t_along / (fr * 0.6), t_along > 0.0 && t_along < fr * 0.6 && t_perp < fr * 0.04));

    t_dir = vec2f(0.7648, 0.6442);
    t_along = dot(tail_pos, t_dir);
    t_perp = abs(dot(tail_pos, vec2f(-0.6442, 0.7648)));
    tail = max(tail, select(0.0, 1.0 - t_along / (fr * 0.6), t_along > 0.0 && t_along < fr * 0.6 && t_perp < fr * 0.04));

    let skeleton = max(max(max(spine, rib), skull), tail);
    let scan_intensity = 1.0 - smoothstep(0.0, 0.12, scan_dist);
    let si3 = scan_intensity * scan_intensity * scan_intensity;

    // Soften scanner for FISH_FLAG_OVERLAY fish so it doesn't overpower the close-up.
    // scanner_on == 2.0 is the MANUAL's figure (write_lab_scene_push scanner_full),
    // where the open tank IS the subject: 0.20 replaces BOTH dims. Keeping them
    // multiplied out to ~1% (0.08 * 0.12) and the page's fish never lit at all;
    // waiving them entirely (1.0) is 10x additive on a fish that fills a quarter of
    // the figure and every body in the beam band clipped to white. The skeleton is
    // what has to read, not the flash.
    let full_scan = push.scanner_on > 1.5;
    let ov_dim = select(select(1.0, 0.08, (v.flags & 128u) != 0u), 1.0, full_scan);
    let overlay_dim = select(select(1.0, 0.12, push.overlay_pattern >= 0.0), 0.20, full_scan);
    let skel_fade = select(1.0, clamp(push.damage_radius, 0.0, 1.0), push.damage_radius < 0.99);
    let showcase_fade = max(v.inv_mass, 0.0);
    let sweep = (10.0 * skeleton * si3 + exp(-scan_dist * scan_dist * 1500.0) * 0.4) * ov_dim * overlay_dim;
    // Research-scan reveal: revealed pieces show the skeleton at full strength
    // (no overlay dims — this IS the close-up showcase) + faint X-ray cell fill.
    let xray = (7.0 * skeleton + 0.3) * reveal;
    return vec4f(PAL_CYAN * (sweep + xray) * skel_fade * showcase_fade, 0.0);
}

// ============================================================================
// BRACKET PASS
// ============================================================================

// Compute L-shaped corner bracket mask for health indicator
fn fish_bracket_mask(pix: vec2f, rad: f32) -> f32 {
    let h_pad = rad * 0.9;
    let h_size = vec2f(rad * 1.35 + h_pad, rad * 1.1 + h_pad);
    let h_thick = max(rad * 0.1, 0.01);

    let d_outline = abs(pix) - h_size;
    let dist_outline = abs(max(d_outline.x, d_outline.y)) - h_thick;

    if dist_outline >= h_thick { return 0.0; }

    let corner_gate = select(
        step(h_size.x - h_size.x * 0.3, abs(pix.x)),
        step(h_size.y - h_size.x * 0.3, abs(pix.y)),
        d_outline.x > d_outline.y,
    );

    return (1.0 - smoothstep(0.0, h_thick, dist_outline)) * corner_gate;
}

struct BracketVsOut {
    @builtin(position) pos: vec4f,
    @location(0) local: vec2f,
    @location(1) radius: f32,
    @location(2) damage: f32,
    @location(3) hit_time: f32,
}

// Vertex shader: position damage bracket quads around damaged fish
@vertex fn vs_bracket(@builtin(vertex_index) v_idx: u32, @builtin(instance_index) i_idx: u32) -> BracketVsOut {
    let uv = QUAD_VERTS[v_idx];
    var out: BracketVsOut;
    let b = fish_buf[i_idx];

    // Show brackets for damaged fish that aren't dead yet (hide when zoomed out)
    if !(b.damage > 0.05 && b.pop_time == 0.0 && b.hit_time > 0.0 && push.zoom <= 1.0) {
        out.pos = vec4f(0.0, 0.0, 2.0, 1.0);
        out.local = vec2f(0.0);
        out.radius = 0.0;
        out.damage = 0.0;
        out.hit_time = 0.0;
        return out;
    }

    let h_pad = b.radius * 0.9;
    var extent = max(b.radius * 1.35 + h_pad, b.radius * 1.1 + h_pad) * 1.2;

    // Beat wobble
    var time_in_cycle = (push.time - push.beat_interval * 0.5) % push.beat_interval;
    if time_in_cycle < 0.0 { time_in_cycle += push.beat_interval; }
    let wobble = sin(time_in_cycle * 20.0) * exp(-time_in_cycle * 4.0) * 0.05;

    extent *= 1.0 + wobble;

    let corner = (uv * 2.0 - 1.0) * extent;
    let aspect = push.screen.x / push.screen.y;
    let scroll = vec2f(push.lab_scroll_x, push.lab_scroll_y);

    var zoom = 160.0 * push.zoom;
    if push.scene == 2.0 || push.scene == 3.0 || push.scene == 4.0 {
        let cols = f32(u32(push.lab_cols));
        let rows = f32(u32(push.lab_rows));
        let gh = rows * 180.0 + (rows - 1.0) * 8.0;
        let gw = cols * 198.0 + (cols - 1.0) * 8.0;
        zoom = max(gh * 0.575, gw * 0.575 / aspect) / push.lab_zoom;
    }

    let view_pos = (b.pos + corner - vec2f(BOUNDS * 0.5) + scroll) / zoom;

    // THE BRACKET SITS BETWEEN THE SCHOOL AND THE FISH IT WRAPS. Two failed ends:
    //  - world depth + 0.2 (the demo formula) lands at 0.54..0.70, behind EVERY ocean
    //    fish now that they are id-ordered in 0.34..0.50, so in a packed school the
    //    bracket is simply invisible (Mike 2026-08-16: "now i dont see the brackets").
    //  - 0.3205, in front of the whole fish band, put the frame AND its red damage-fill
    //    plate over the target itself, so the screen read as floating red boxes with no
    //    fish in them ("brackets cealry fucked up").
    // 0.3392..0.3398 is the gap between the damaged-fish band (0.334..0.339, fs) and
    // healthy fish (0.34): on top of the school so it reads like the demo's, and UNDER
    // the fish it labels, which draws over its own plate ("fish need to draw on top").
    // The fully-damaged (0.323) and popping (0.310) bands stay in front of it too.
    // vs_bracket and that fs band share the same zoom <= 1.0 gate, so a bracket never
    // exists without its fish being in the band ahead of it.
    // Per-instance slice keeps overlapping brackets in a stable order for the premul
    // blend. Ocean only — Lab/Computer/Summary brackets come from .LabBracket over
    // LabFishBuf, where push.count is not this pass's instance count and the grid-laid
    // world depth is still the right answer.
    var bracket_depth = min(0.98, fish_depth_from_world(b.pos) + fish_depth_bias(i_idx) + 0.2);
    if push.scene == 1.0 {
        bracket_depth = 0.3392 + (f32(i_idx) + 0.5) / f32(max(push.count, 1u)) * 0.0006;
    }
    out.pos = vec4f(view_pos.x / aspect, view_pos.y, bracket_depth, 1.0);
    out.local = corner;
    out.radius = b.radius;
    out.damage = b.damage;
    out.hit_time = b.hit_time;
    return out;
}

// Vertex shader: position damage bracket quads around damaged jellyfish
// Depth [0.17, 0.30] — behind jelly bodies [0.05, 0.20], in front of fish [0.31, 0.53]. Must match jelly.wgsl.
@vertex fn vs_bracket_jelly(@builtin(vertex_index) v_idx: u32, @builtin(instance_index) i_idx: u32) -> BracketVsOut {
    let uv = QUAD_VERTS[v_idx];
    var out: BracketVsOut;
    let b = fish_buf[i_idx];

    // Show brackets only for damaged jellyfish (not dead, has taken a hit)
    if !(b.damage > 0.05 && b.pop_time == 0.0 && b.radius > 0.01 && b.hit_time > 0.0) {
        out.pos = vec4f(0.0, 0.0, 2.0, 1.0);
        out.local = vec2f(0.0);
        out.radius = 0.0;
        out.damage = 0.0;
        out.hit_time = 0.0;
        return out;
    }

    let h_pad = b.radius * 0.9;
    var extent = max(b.radius * 1.35 + h_pad, b.radius * 1.1 + h_pad) * 1.2;

    var time_in_cycle = (push.time - push.beat_interval * 0.5) % push.beat_interval;
    if time_in_cycle < 0.0 { time_in_cycle += push.beat_interval; }
    let wobble = sin(time_in_cycle * 20.0) * exp(-time_in_cycle * 4.0) * 0.05;

    extent *= 1.0 + wobble;

    let corner = (uv * 2.0 - 1.0) * extent;
    let aspect = push.screen.x / push.screen.y;
    let scroll = vec2f(push.lab_scroll_x, push.lab_scroll_y);

    var zoom = 160.0 * push.zoom;
    if push.scene == 2.0 || push.scene == 3.0 || push.scene == 4.0 {
        let cols = f32(u32(push.lab_cols));
        let rows = f32(u32(push.lab_rows));
        let gh = rows * 180.0 + (rows - 1.0) * 8.0;
        let gw = cols * 198.0 + (cols - 1.0) * 8.0;
        zoom = max(gh * 0.575, gw * 0.575 / aspect) / push.lab_zoom;
    }

    let view_pos = (b.pos + corner - vec2f(BOUNDS * 0.5) + scroll) / zoom;

    let y_norm = saturate(b.pos.y / BOUNDS);
    let x_norm = saturate(b.pos.x / BOUNDS);
    let bracket_depth = min(0.30, 0.05 + (y_norm * 0.9 + x_norm * 0.1) * 0.15 + 0.12);
    out.pos = vec4f(view_pos.x / aspect, view_pos.y, bracket_depth, 1.0);
    out.local = corner;
    out.radius = b.radius;
    out.damage = b.damage;
    out.hit_time = b.hit_time;
    return out;
}

// Fragment shader: render damage brackets with fill bar and hit flash
@fragment fn fs_bracket(vert: BracketVsOut) -> @location(0) vec4f {
    if vert.radius < 0.01 || vert.hit_time <= 0.0 { discard; }

    let BRACKET_GRAY = PAL_GRAY;
    let BRACKET_RED = PAL_RED;
    let BRACKET_WHITE = PAL_WHITE;

    let h_pad = vert.radius * 0.9;
    let h_size = vec2f(vert.radius * 1.35 + h_pad, vert.radius * 1.1 + h_pad);
    let h_thick = max(vert.radius * 0.1, 0.01);

    let time_since_hit = push.time - vert.hit_time;
    let appear_t = max(saturate(time_since_hit * 3.0), saturate(vert.damage * 3.0));

    // Shake on recent damage
    var local = vert.local;
    let shake_t = saturate(1.0 - time_since_hit / 0.35);
    let shake_ease = shake_t * shake_t * (3.0 - 2.0 * shake_t);
    let shake = shake_ease * 0.35;
    local.x += sin(time_since_hit * 22.0) * shake;
    local.y += cos(time_since_hit * 16.0) * shake * 0.4;

    let fill_cov = saturate(1.0 - smoothstep(-h_thick, 0.0, max(abs(local).x - h_size.x, abs(local).y - h_size.y)));

    // Damage fill (damage-based to avoid flicker when hit_time resets each beat)
    let bar_fill = select(0.0, max(saturate(vert.damage), 0.15), vert.damage > 0.0);
    let fill_on = select(0.0, 1.0, local.y < -h_size.y + h_size.y * 2.0 * bar_fill);

    let m_bracket = fish_bracket_mask(local, vert.radius);

    if fill_cov < 0.01 && m_bracket < 0.01 { discard; }

    let pulse = 1.0 + shake_t * 0.15;
    var col = BRACKET_RED * (0.85 + 0.15 * sin(local.y * 0.25 + push.time * 8.0)) * pulse;
    var alpha = fill_cov * fill_on * 0.50 * pulse;

    if m_bracket > 0.0 {
        var bracket_col = mix(BRACKET_GRAY, BRACKET_RED, saturate(vert.damage));
        let hit_flash = saturate(1.0 - time_since_hit / 0.1);
        bracket_col = mix(bracket_col, BRACKET_WHITE, hit_flash * 0.4);
        bracket_col *= (1.0 + vert.damage * 0.5) * pulse;

        col = mix(col, bracket_col, m_bracket);
        alpha = max(alpha, m_bracket * 0.95);
    }

    alpha *= appear_t;
    if alpha < 0.01 { discard; }

    return vec4f(col * alpha, alpha);
}


// ── SLIM SATELLITE PASS (.FishSat) ───────────────────────────────────────────
// The fan's drawn-only schoolmates, past FISH_LOD_ZOOM only. Pixel-for-pixel the
// same image the cheap path in `fs` produced when these were drawn in the main
// pass — the arithmetic below is lifted from it verbatim — for a fraction of the
// per-instance cost:
//   * 4 varyings, not 16          * one oversized triangle, not a 6-vertex quad
//   * no pattern atlas binding    * every per-fish constant resolved in the vs
// A satellite is drawn-only: it has no physics, no damage, no spawn animation, and
// it inherits exactly one thing from its body — the POP, so a caught group dies
// together (see the fan notes in `vs`). Anything a satellite cannot have is simply
// absent here rather than branched around.
struct SatOut {
    @builtin(position) pos: vec4f,
    @location(0) local: vec2f,
    @location(1) @interpolate(flat) dirp: vec2f,
    @location(2) @interpolate(flat) radius: f32,
    @location(3) @interpolate(flat) rgb: vec3f,
}

@vertex fn vs_sat(@builtin(vertex_index) vi: u32, @builtin(instance_index) ii: u32) -> SatOut {
    // This pass draws satellites 1..fan-1 of every body, so the instance space is
    // (fan - 1) per body. `oid` rebuilds the UNSPLIT id (body * fan + sat) that the
    // combined draw used, because every hash and depth slice below is keyed to it.
    // ceil — the sandbox pushes a FRACTIONAL fan (its zoom ramp past the LOD
    // threshold) and the CPU sizes this draw on ceil(fan)-1 rings.
    let real_fan = max(u32(ceil(push.lod_fan)), 2u);
    let per_body = real_fan - 1u;
    // STABLE STRIDE-BY-COUNT mapping (same reasoning as the main vs): the old
    // ii/per_body mapping re-derived every ghost's (body, sat) from the CURRENT
    // fan, so each ceil crossing of the sandbox ramp reshuffled the whole field.
    // Striding by body count pins one (body, sat) per instance at any fan —
    // growing the fan only APPENDS rings. Integer ocean fans never change
    // mid-run, so this is only ever a fixed relabeling there.
    let body_i = ii % push.count;
    let sat = 1u + ii / push.count;
    let oid = body_i * real_fan + sat;
    var b = fish_buf[body_i];

    // ── satellite placement: identical to the sat > 0 block in `vs` ──
    let sd_h = body_i * FAN_HASH_STRIDE + sat;
    let h0 = hash_u32(sd_h);
    let h1 = hash_u32(sd_h ^ 0x9E3779B9u);
    let h2 = hash_u32(sd_h ^ 0x85EBCA6Bu);
    let h3 = hash_u32(sd_h ^ 0xC2B2AE35u);
    let ang = h0 * TAU + push.time * (0.18 + h1 * 0.22);
    // (Pop-delay cascade tried + reverted 2026-08-28 — see the twin note in `vs`.)
    let clear_frac = f32((b.flags >> 26u) & 15u) / 15.0;   // SATELLITE CLEARANCE
    // FAR-CAMERA SPREAD + FRACTIONAL PRESENCE — same pair as the main vs's sat
    // block (see there): clouds widen past the LOD zoom so far views don't read
    // as pearl-puffs with dark gaps, and the newest ring grows in by the fan's
    // fraction instead of popping.
    // fan_disc_scale, THE shared function — this line was a hand-rolled copy of it,
    // which is how the sqrt(fan) widening (fcf3545b) shipped applied in `vs` and the
    // clearance stamp but not here, and m4.2 clouds over-tucked near creatures. One
    // definition, three callers (vs, vs_sat, physics clearance), no drift.
    // (Note the old comment's "8.0 is above the ocean's deepest camera" was wrong
    // anyway — m4.2 measures zoom 10.4, so the ocean does cross it.)
    let far_spread = fan_disc_scale(push.lod_fan, push.zoom);
    var orbit = sqrt(h1) * b.radius * FAN_SPREAD * far_spread * clear_frac;
    // POP IMPLOSION — twin of the `vs` sat-block collapse (see there): ghosts die
    // TOWARD their body so the catch reads as at the cursor.
    if b.pop_time > 0.0 {
        b.pop_time += ghost_pop_shift(b.pos, b.pos + vec2f(cos(ang), sin(ang)) * orbit);   // front-aligned — see ghost_pop_shift
        orbit *= 1.0 - clamp((push.time - b.pop_time) * POP_RATE / 0.30, 0.0, 1.0);
    }
    // Orbit grows in with the body's respawn — twin of the `vs` block, keep locked.
    if b.spawn_time > 0.0 && push.scene == 1.0 && push.milestone >= 3.15 {
        let gd = select(0.45, 1.15, push.milestone >= 3.95);
        let g = clamp((push.time - b.spawn_time) / gd, 0.0, 1.0);
        orbit *= g * g * (3.0 - 2.0 * g);
    }
    let pos = b.pos + vec2f(cos(ang), sin(ang)) * orbit;
    let presence = clamp(push.lod_fan - f32(sat), 0.0, 1.0);

    let spd = length(b.vel);
    let dir0 = select(vec2f(1.0, 0.0), b.vel / spd, spd > 1e-5);
    let turn = (h2 - 0.5) * 0.7;
    let cs = cos(turn); let sn = sin(turn);
    let dir = vec2f(dir0.x * cs - dir0.y * sn, dir0.x * sn + dir0.y * cs);
    let perp = vec2f(-dir.y, dir.x);

    // radius: own size, then the abyss size-variety spread (always live here — this
    // pass only runs past FISH_LOD_ZOOM), then the kill collapse.
    var rad = b.radius * (0.78 + h3 * 0.44);
    if push.scene == 1.0 && push.milestone >= 3.15 && push.milestone < 3.95 { rad *= fish_m3_sprite_lift(push.milestone); }   // twin of the `vs` m3.3-m3.4 sprite lift
    rad *= 0.573 + 0.80 * hash_u32(oid ^ 0x51ED2C1Fu);
    // HOT FISH SWELL — twin of the vs site (see there): hauled fish read m4.0-big.
    {
        let vzk_hot = pow(max(push.zoom / 1.2, 1.0), FISH_SPEED_ZOOM);
        let st_hot = smoothstep(50.0 * vzk_hot, 300.0 * vzk_hot, spd);
        rad *= 1.0 + st_hot * 0.30;
    }
    rad *= presence;   // fractional-fan grow-in (1 for every integer-fan ring)
    // clamp(..1.0) — same future-pop_time guard as the main vs's collapse line.
    if b.pop_time > 0.0 { rad *= clamp(1.0 - (push.time - b.pop_time) * POP_RATE / 0.30, 0.001, 1.0); }

    // ── quad extents: the same LOD-tight / pop-frame split the main vs uses ──
    let anim_scale = fish_pop_scale(b.pop_time, push.time, push.cursor_style);
    var half_along = rad * 2.8 * 0.84;    // sat_tight
    var half_side  = rad * 2.2 * 0.84;
    if anim_scale >= 1.0 {
        half_along = rad * 2.55;
        half_side  = rad * 1.10;
    }
    half_along *= anim_scale;
    half_side  *= anim_scale;
    let center_off = rad * -0.3;

    // Oversized triangle: vi 0,1,2 -> uvc (-1,-1), (3,-1), (-1,3), which covers the
    // quad the fs then carves the teardrop out of. Half the vertex invocations of a
    // two-triangle quad, and this pass is vertex-bound on the hardware it is for.
    let uv = vec2f(f32((vi << 1u) & 2u), f32(vi & 2u));
    let uvc = uv * 2.0 - 1.0;
    let corner = dir * (center_off * anim_scale + uvc.x * half_along) + perp * (uvc.y * half_side);

    let aspect = push.screen.x / push.screen.y;
    let view_pos = (pos + corner - vec2f(BOUNDS * 0.5) + vec2f(push.lab_scroll_x, push.lab_scroll_y)) / (160.0 * push.zoom);

    // ── depth: the id-ordered slice, then the abyss recede for dying fish ──
    // Ghost band 0.42..0.50 — BELOW every body (bodies own 0.34..0.42 in `vs`; keep locked).
    // Keyed to `ii`, NOT oid: this pass walks ring 1 for every body, then ring 2 —
    // oid (body*fan+sat) restarts low at each ring, so a depth keyed to it put every
    // later ring IN FRONT of the previous ring's tail and threw away the early-Z
    // reject for it. Instance order is the draw order; depth must climb with it.
    var depth = clamp(0.42 + (f32(ii) + 0.5) / f32(max(push.count * per_body, 1u)) * 0.08, 0.12, 0.88);
    if b.pop_time > 0.0 {
        let recede = smoothstep(0.05, 0.25, (push.time - b.pop_time) * POP_RATE);
        depth = mix(depth, 0.96 + depth * 0.035, recede);
    }

    // ── colour: the cheap path's recipe, per fish instead of per fragment ──
    // School-consistent mask slice (same derivation as the main vs), which picks the
    // palette morph the cheap path reads as slice % 6.
    let sc_hash = bitcast<u32>(b.school_center.x) ^ (bitcast<u32>(b.school_center.y) * 0x9e3779b9u);
    let p_hash = u32(b.pattern) * 2654435761u;
    var mask_slice = (sc_hash ^ p_hash) % 432u;
    if push.species_looks > 0.0 {
        let coat = sc_hash % u32(push.species_looks);
        mask_slice = ((p_hash ^ (coat * 0x85ebca6bu) ^ bitcast<u32>(push.species_look_seed)) * 2246822519u >> 7u) % 432u;
    }
    // BARE BASE STOP — MUST match the `vs` tank_lod resolve (08-25 look restored
    // 2026-08-28; the brighter average-mask resolve reverted, see there).
    var rgb = fish_morph_pal(fish_base_pattern(u32(b.pattern)), mask_slice % 6u)[0];
    // Meatfish satellite dot stays butcher-red, not Marble's teal body stop.
    if u32(b.pattern) == MEAT_PAT { rgb = vec3f(0.5, 0.08, 0.15); }

    let cv = hash_u32(oid ^ 0x9E3779B9u);
    let ct = hash_u32(oid ^ 0x85EBCA6Bu) - 0.5;
    rgb *= (0.74 + 0.52 * cv) * vec3f(1.0 + ct * 0.22, 1.0 + ct * 0.05, 1.0 - ct * 0.20);

    // ABYSS TINT — the same per-fish mul/add the main vs resolves into abyss_mul/add.
    if push.milestone >= 4.0 && push.blackhole_on > 0.0 {
        let lq = f32((b.flags >> 9u) & 31u) / 31.0;
        let lit = smoothstep(0.0, 1.0, lq);
        var ab_mul = vec3f(FISH_ABYSS_UNLIT + FISH_ABYSS_LIT * lit);
        var ab_add = vec3f(0.06, 0.05, 0.03) * lit * lit;
        let heat = smoothstep(0.30, 0.92, lq);
        ab_mul *= mix(vec3f(1.0), vec3f(2.1, 0.62, 0.44), heat);
        ab_add += vec3f(0.30, 0.05, 0.015) * heat * heat;
        let core = smoothstep(0.62, 1.0, lq);
        ab_add += vec3f(1.05, 0.86, 0.62) * core * core * 0.55;
        // Per-fish tone, luminance-normalised (see the note in `vs`: varying BRIGHTNESS
        // here makes speck-sized fish twinkle, so this is hue only).
        var tone = vec3f(1.0 + ct * 0.30, 1.0 + ct * 0.06, 1.0 - ct * 0.26);
        tone /= max(dot(tone, vec3f(0.299, 0.587, 0.114)), 0.001);
        rgb = rgb * ab_mul * tone + ab_add;
    }
    // (SPECK GAIN deleted 2026-08-28 — twin of the deleted `vs` site, see there.)

    // Speed tint: dragged into a whirlpool. A satellite has spawn_time 0, so the
    // respawn mute in the cheap path is a no-op here and is left out.
    let vzk = pow(max(push.zoom / 1.2, 1.0), FISH_SPEED_ZOOM);
    let st = smoothstep(50.0 * vzk, 300.0 * vzk, spd);   // un-widened — twin of the fs sites
    rgb = mix(rgb, vec3f(1.0, 0.5, 0.1), st * 0.8);   // 0.8 on the dark base stop — twin of the cheap-fs note
    rgb *= 1.0 + st * FISH_SPEED_BRIGHT * FISH_HOT_GAIN;

    // KILL READ: self-coloured flare + white core, muted on fish being hauled.
    if b.pop_time > 0.0 {
        let pa = (push.time - b.pop_time) * POP_RATE;
        if pa >= 0.0 {
            let e = exp(-pa * 6.0) * (1.0 - st);
            rgb = rgb * (1.0 + 1.6 * e) + vec3f(1.5, 1.45, 1.3) * e;
        }
    }

    var o: SatOut;
    o.pos = vec4f(view_pos.x / aspect, view_pos.y, depth, 1.0);
    o.local = corner;
    o.dirp = dir;
    o.radius = rad;
    o.rgb = rgb;
    return o;
}

@fragment fn fs_sat(v: SatOut) -> @location(0) vec4f {
    let clip_uv = v.pos.xy / push.screen;
    if (clip_uv.x < push.clip_left || clip_uv.y < push.clip_top ||
        clip_uv.x > push.clip_right || clip_uv.y > push.clip_bottom) { discard; }

    // Oriented teardrop + the crisp edge and tail fork, exactly as the cheap path.
    let perp = vec2f(-v.dirp.y, v.dirp.x);
    let al = dot(v.local, v.dirp) / max(v.radius * 2.2, 1e-5);
    let sd = dot(v.local, perp) / max(v.radius * 1.05, 1e-5);
    let taper = 1.0 + 0.6 * max(al, 0.0);
    let d = al * al + sd * sd * taper * taper;
    if d >= 1.0 { discard; }

    // The cursor lamp is the one term that is genuinely per-FRAGMENT (it reads screen
    // position), so it stays here — one length + one smoothstep.
    var rgb = v.rgb;
    let ch = max(push.damage_radius * 0.5, 1.0);
    let cd = length(v.pos.xy - vec2f(push.cursor_x, push.cursor_y) * push.screen);
    rgb *= 1.0 + (1.0 - smoothstep(ch, ch * 2.6, cd)) * FISH_CURSOR_BRIGHT * 1.7;

    var cov = smoothstep(1.0, 0.74, d);
    cov *= 1.0 - smoothstep(0.60, 1.0, al) * (1.0 - smoothstep(0.0, 0.34, abs(sd)));
    if cov < 0.02 { discard; }
    return vec4f(rgb, cov);
}
