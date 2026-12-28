// Analysis expansion, not the shipped file.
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
// Inferred from Odin type metadata. Stride 64 B.
struct BigBody {
    pos: vec2f, // +0
    vel: vec2f, // +8
    kind: f32, // +16
    size: f32, // +20
    angle: f32, // +24
    seed: f32, // +28
    dart_t: f32, // +32
    damage: f32, // +36
    spawn_t: f32, // +40
    radius: f32, // +44
    inv_mass: f32, // +48
    alive: f32, // +52
    hit_time: f32, // +56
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
// BEGIN ship.wgsl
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

// END ship.wgsl
// BEGIN whale.wgsl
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

// END whale.wgsl

// Mode values must match PUSH_MODE_* in render.odin
const PUSH_MODE_INTEGRATE:   u32 = 1u;
const PUSH_MODE_INIT:        u32 = 2u;
const PUSH_MODE_SCATTER:     u32 = 3u;
const PUSH_MODE_COLLIDE:     u32 = 4u;
const PUSH_MODE_FINALIZE:    u32 = 5u;
const PUSH_MODE_BIGBODY:    u32 = 6u;   // GPU creature bodies: swim + collide + collect
const PUSH_MODE_PRIZE_DMG: u32 = 7u;    // creature-prize catch/shove zones (per FISH, walking the live slots)

const MAX_BIGBODY: u32 = 192u;   // must match MAX_PLACED_CREATURES
// Slots 0..BIGBODY_OBSTACLES are the CPU-written bot/ship obstacle proxies
// (creatures.odin bigbody_write_obstacles, rewritten every frame); creatures are placed
// after them. They are NOT in the creature grid — phys_bigbody early-outs on kind >= 30
// before registering — so anything that needs them must loop this range explicitly.
// BOT_COUNT(16) + SHIP_SIBLING_COUNT(9) + primary hull. #assert'd in creatures.odin.
const BIGBODY_OBSTACLES: u32 = 26u;

// Turret multi-laser fan: per-beam angular step (rad), decided CPU-side by
// turret_fan_step() (fish.odin) and shipped as push.laser_fan_step — the kill rays sit
// exactly under the beams bots.wgsl draws with the same value. The const is only the
// zero-push fallback; see the note in bots.wgsl.
const LASER_FAN_STEP: f32 = 0.16;
fn laser_fan_step() -> f32 { return select(push.laser_fan_step, LASER_FAN_STEP, push.laser_fan_step <= 0.0); }
// A STANDARD DRONE's fan base angle — the inline copies above/below, as a
// function, because the VOLLEY ARC needs TWO drones' angles at once (a rung's
// far end lives on the neighbour's beam). Identical twin in bots.wgsl; turrets
// aim their own fan (Body.pattern) and never take rungs, so drones only.
fn drone_beam_base(idx: u32) -> f32 {
    let giant_spin = select(1.0, 0.25, push.laser_giant > 0.5);
    if push.laser_spin_speed <= 0.0 {
        return select(0.0, push.spin_time * -push.laser_spin_speed, push.laser_giant > 0.5);
    }
    return push.spin_time * (push.laser_spin_speed + f32(idx) * 0.2) * giant_spin + f32(idx) * 2.0;
}
// Once-per-round laser prize events (v2) — geometry shared with bots.wgsl
// (same const names there): HAMMER BARRAGE bolt rows, THE CUT windup+sweep
// clock, MAELSTROM BURST spoke window. CPU triggers in rounds.odin.
const HB_SPACING: f32 = 170.0;
const HB_STAGGER: f32 = 0.06;
const HB_WINDUP:  f32 = 0.26;
const HB_STRIKE:  f32 = 0.45;
const HB_IMPACT:  f32 = 0.30;
const HB_REACH:   f32 = 480.0;
const HB_FLIGHT:  f32 = 1.7;
const BURST_T: f32 = 2.2;
const BURST_LEN: f32 = 1400.0;

// Prize-effect collection strength. Scales ONLY the radii/amounts
// that POP fish & creatures — the projectile sprites, blast rings and shock-front
// knock-back forces are untouched, so the weapons look identical but catch less.
// 1.0 = original power; lower = fewer fish popped per shot. Single dial.
const LAUNCH_COLLECT_SCALE: f32 = 0.55;

// Titanium-fish "armor". push.fish_armor (0 = normal, 1 = peak at m4.1, eased back
// to 0 by the very end — CPU curve in render.odin: fish_armor_factor) divides every
// fish-collection strength below, so armored fish are HARD to pop right when the
// giant ship arrives at m4.1 and slowly get easier afterward. FISH_TOUGH_MAX is the
// peak resistance (×harder). The same fish_armor drives the red tint in fish.wgsl.
const FISH_TOUGH_MAX: f32 = 3.0;
fn armor_collect_mult(armor: f32) -> f32 { return 1.0 / (1.0 + armor * (FISH_TOUGH_MAX - 1.0)); }

// The cursor (scanner + ring) damages EVERY FRAME in the snare window, and by M4 the
// player's scan power is far past the 1.0 pop threshold — so merely dividing it still
// one-frames the fish (it "clears all fish under the cursor"). Instead, armored fish
// take cursor damage at most ONCE PER SNARE, capped to a per-beat budget, so they need
// up to ARMOR_HITS_PEAK snares to pop no matter how overkill the scanner is. The budget
// eases from 1/ARMOR_HITS_PEAK at the m4.1 peak back to 1.0 (one-shot) as armor fades.
const ARMOR_HITS_PEAK: f32 = 3.0;
fn armor_per_beat_budget(armor: f32) -> f32 { return mix(1.0, 1.0 / ARMOR_HITS_PEAK, armor); }

// Snare knock-back on armored fish: titanium fish are heavy, so they still flinch on
// the snare but get shoved around far less at the m4.1 peak (eases back as armor fades).
fn armor_react_mult(armor: f32) -> f32 { return mix(1.0, 0.35, armor); }

// The GIANT SHIP cannons resist the titanium fish MUCH harder than the cursor does
// (SHIP_TOUGH_MAX >> FISH_TOUGH_MAX): at the m4.1 armor peak the ship is nearly off
// (~1/15 power) so it can't vacuum the armored school, recovering to full as the
// armor eases off later. Keeps the giant ship from trivialising the spike.
const SHIP_TOUGH_MAX: f32 = 15.0;
fn ship_collect_mult(armor: f32) -> f32 { return 1.0 / (1.0 + armor * (SHIP_TOUGH_MAX - 1.0)); }

// Max per-circle push for the generic creature collider (world units/substep). Keeps
// a creature dropped onto a dense school from teleporting deeply-embedded fish.
const CREATURE_MAX_SNAP: f32 = 12.0;

@group(0) @binding(0) var<uniform> push: Push;
@group(0) @binding(1) var<storage, read_write> bodies: array<Body>;
@group(0) @binding(2) var<storage, read_write> grid: array<atomic<u32>>;
@group(0) @binding(3) var<storage, read_write> next_idx: array<u32>;
@group(0) @binding(4) var<storage, read_write> collect: array<atomic<u32>>;
@group(0) @binding(5) var<storage, read_write> zap_buf: array<Body>;
@group(0) @binding(6) var<storage, read> bot_buf: array<Body>;
// Counters live at the tail of `collect` (offsets COLLECT_COUNTERS_OFFSET..+3) — merged
// in to keep the compute storage-buffer count low (device limit requested is 10).
@group(0) @binding(7) var<storage, read_write> school_grid: array<atomic<i32>>;  // coarse grid: 5 i32s per cell (sum_px, sum_py, sum_vx, sum_vy, count)
@group(0) @binding(8) var<storage, read_write> bigbodies: array<BigBody>;        // GPU creature bodies
@group(0) @binding(9) var<storage, read> launch_buf: array<Body>;                // creature-prize flashes, PACKED into [0..live) by launcher.odin — a radius-0 slot ends the run
const PRIZE_FLASH_MAX: u32 = 128u;  // must match MAX_FLASH in launcher.odin
@group(0) @binding(10) var<storage, read_write> creature_grid: array<atomic<u32>>; // coarse creature grid (CG_*): [count, idx*STRIDE] per cell — 10th storage buf (== limit)

// === M4 BEAM LENS — MIRROR OF bots.wgsl (identical constants + bodies). The drawn
// beam IS the kill zone, so the lens that bends the DRAWN beam toward a whirlpool has
// to bend the beam the fish are tested against by exactly the same amount, and the
// stretch the hole swallows must kill nothing. See the long note in bots.wgsl.
const BH_LENS_REACH:   f32 = 5.0;   // × hole radius: where the deflection field dies out
const BH_LENS_CAP:     f32 = 1.2;   // × hole radius: peak sample displacement (the sag)
const BH_LENS_SWALLOW: f32 = 2.0;   // × hole radius: a beam crossing the accretion disk is EATEN, not bent

// beam_lens_off is the MINIMAL/POTATO presets (see GPU_Push): the lens is what
// forces .BotBeamsAdd's quads to be padded by 1.2 x hole radius to hold the sag,
// and that padding is 56% of the pass. Gated HERE, in the one predicate both the
// draw (bots.wgsl) and the kill zone (physics.wgsl bh_beam_alive) already share,
// so a cheap-beams frame cannot end up eating fish the beams visibly miss.
fn bh_lens_on() -> bool { return push.blackhole_on > 0.0 && push.milestone >= 3.95 && push.beam_lens_off < 0.5; }

// A hole's grip on light — MIRROR of bh_grip in bots.wgsl (see the note there): NOT the
// cursor charge, which floors at 0.1 and so left the beams straight unless you were
// actively working a hole. Resting grip is nearly full; charge is a surge on top.
fn bh_grip(hb: Body) -> f32 {
    if hb.radius < 1.0 { return 0.0; }
    return min(1.0, 0.8 + 0.2 * hb.damage);
}

// Is this spot inside some whirlpool's COLLECT mouth (the radius that actually eats
// fish, not the much larger pull radius)? Used by the deep-abyss respawn so a fish the
// vortex just swallowed cannot be placed straight back inside it. Small loop —
// blackhole_on is the hole COUNT, 1..BLACKHOLE_MAX.
fn bh_mouth_hit(p: vec2f) -> bool {
    let r = push.blackhole_collect * 1.15;
    for (var mi = 0u; mi < u32(push.blackhole_on); mi++) {
        if length(p - bot_buf[mi].pos) < r { return true; }
    }
    return false;
}
fn bh_lens_world(p: vec2f) -> vec2f {
    var q = p;
    for (var hi = 0u; hi < u32(push.blackhole_on); hi++) {
        let hb = bot_buf[hi];
        let grip = bh_grip(hb);
        if grip <= 0.0 { continue; }
        let away = p - hb.pos;
        let dh = length(away);
        let reach = hb.radius * BH_LENS_REACH;
        if dh > reach || dh < 1.0 { continue; }
        let near = 1.0 - dh / reach;
        q += (away / dh) * (hb.radius * BH_LENS_CAP * near * near * near * grip);
    }
    return q;
}

// How much of a beam survives at `proj` along it: 0 past a hole the beam ran into
// (the swallowed stretch kills nothing), 1 everywhere else. Mirror of bh_gate in
// bots.wgsl — `origin` is the firing bot, `dir` the beam's unit direction.
fn bh_beam_alive(origin: vec2f, dir: vec2f, proj: f32) -> f32 {
    if !bh_lens_on() { return 1.0; }
    var alive = 1.0;
    let perp = vec2f(-dir.y, dir.x);
    for (var hi = 0u; hi < u32(push.blackhole_on); hi++) {
        let hb = bot_buf[hi];
        if bh_grip(hb) <= 0.0 { continue; }
        let hl = hb.pos - origin;
        let hp = dot(hl, dir);
        if hp <= 0.0 { continue; }
        let swallow = hb.radius * BH_LENS_SWALLOW;
        // Sag-credited + all-or-nothing (keep in sync: bots.wgsl bh_caught).
        // The DRAWN beam sags toward the hole by up to CAP*radius, so the
        // straight-line distance is credited half of that; and past a slight
        // graze the disk eats the WHOLE beam — a partial catch used to leave a
        // half-strength ghost killing out the far side.
        let d_line = max(abs(dot(hl, perp)) - hb.radius * BH_LENS_CAP * bh_grip(hb) * 0.35, 0.0);
        // Grazing survives whole / solid hits eaten whole — keep in sync with
        // bots.wgsl bh_caught (see the note there: the wider first cut made the
        // m4.2 lasers stop killing past the mid-screen vortex).
        let caught = smoothstep(0.35, 0.65, 1.0 - smoothstep(swallow * 0.6, swallow, d_line));
        if caught <= 0.0 { continue; }
        let horizon = hb.radius * BOT_SOLID;
        alive = min(alive, 1.0 - caught * smoothstep(hp - horizon, hp + horizon, proj));
    }
    return alive;
}

// Zoomed far out, fish are allowed outside the world box so schools fill the
// whole visible screen (see the containment clamp in phys_integrate and the
// home spread in phys_finalize). grid_ws() stretches the spatial-hash mapping
// about the world centre to cover that expanded area, so schooling lookups keep
// working out there. ws = 1 (viewport inside the world box) reproduces the
// original pos / CELL_SIZE mapping exactly.
// SCHOOL GRID ONLY. Stretching is fine for cohesion/alignment — that reads a
// cell AVERAGE, so a fatter cell costs it resolution and nothing else. It is NOT
// fine for contacts, which read a capped LIST and start dropping neighbours the
// moment a cell holds more than 16 fish. The contact grid has its own finer,
// unstretched mapping (fcell_xy / FGRID_SIZE); this one keeps the 5x5 schooling
// scan camera-relative, which is what it always was.
fn grid_ws() -> f32 {
    let aspect = push.screen.x / push.screen.y;
    let vz = 160.0 * push.zoom;
    let ext = max(aspect * vz + abs(push.lab_scroll_x), vz + abs(push.lab_scroll_y));
    return max(1.0, ext / (BOUNDS * 0.5));
}
// Map world position to spatial hash grid cell coords / index
fn cell_xy(p: vec2f) -> vec2i {
    let c = vec2f(BOUNDS * 0.5);
    let q = (p - c) / grid_ws() + c;
    return clamp(vec2i(q / CELL_SIZE), vec2i(0), vec2i(i32(GRID_SIZE) - 1));
}
fn grid_cell(p: vec2f) -> u32 { let cc = cell_xy(p); return u32(cc.y) * GRID_SIZE + u32(cc.x); }

// CONTACT grid mapping — same idea, but the grid is FGRID_SIZE across, so the same
// 5-unit cell covers the whole spread field without stretching (see FGRID_SIZE).
// Returns 1.0 at every camera the grid can cover outright, which is every zoom the
// game reaches; beyond that (a very wide window at m4.4) it falls back to the same
// stretch grid_ws() does, so it degrades instead of clamping every rim fish into one
// cell. The contact solver therefore runs at a FIXED world cell size — the 16-per-cell
// walk cap means the same thing at m1 and in the abyss.
fn fgrid_ws() -> f32 {
    let aspect = push.screen.x / push.screen.y;
    let vz = 160.0 * push.zoom;
    let ext = max(aspect * vz + abs(push.lab_scroll_x), vz + abs(push.lab_scroll_y));
    return max(1.0, ext / (f32(FGRID_SIZE) * CELL_SIZE * 0.5));
}
fn fcell_xy(p: vec2f) -> vec2i {
    let c = vec2f(BOUNDS * 0.5);
    let q = (p - c) / fgrid_ws() + vec2f(f32(FGRID_SIZE) * CELL_SIZE * 0.5);
    return clamp(vec2i(q / CELL_SIZE), vec2i(0), vec2i(i32(FGRID_SIZE) - 1));
}
fn fgrid_cell(p: vec2f) -> u32 { let cc = fcell_xy(p); return u32(cc.y) * FGRID_SIZE + u32(cc.x); }

// How many LIVE fish are sitting around this world point, from the school grid
// phys_scatter filled this same frame (3x3 cells ~ 35 world units at m1, ~80 at m4).
// The count is the one thing in the ocean that answers BOTH respawn questions at once:
//   "is it dense here"      -> a high count IS a school
//   "did fish just die here" -> phys_scatter skips dead bodies (pop_time > 0), so an area
//                               a whirlpool or a laser swath just emptied reads 0 until
//                               live fish actually swim back into it. No death bookkeeping,
//                               no decay timer — the absence IS the signal, and it clears
//                               itself the moment the water genuinely refills.
// Read-only; the grid is fully built by the time finalize runs.
fn live_density(p: vec2f) -> f32 {
    let cc = cell_xy(p);
    var n = 0;
    for (var dy = -1; dy <= 1; dy++) {
        let ny = cc.y + dy;
        if ny < 0 || ny >= i32(GRID_SIZE) { continue; }
        for (var dx = -1; dx <= 1; dx++) {
            let nx = cc.x + dx;
            if nx < 0 || nx >= i32(GRID_SIZE) { continue; }
            n += atomicLoad(&school_grid[(u32(ny) * GRID_SIZE + u32(nx)) * 5u + 4u]);
        }
    }
    return f32(n);
}
// Coarse CREATURE grid cell — same world→grid stretch as cell_xy (so fish & creatures
// align when zoomed out), but only CG_SIZE cells across.
fn cg_xy(p: vec2f) -> vec2i {
    let c = vec2f(BOUNDS * 0.5);
    let q = (p - c) / grid_ws() + c;
    return clamp(vec2i(q / (BOUNDS / f32(CG_SIZE))), vec2i(0), vec2i(i32(CG_SIZE) - 1));
}
fn cg_cell(p: vec2f) -> u32 { let cc = cg_xy(p); return u32(cc.y) * CG_SIZE + u32(cc.x); }

// Half extents of the packed school-home box (init layout at area_scale 1).
// The old fixed (960, 528) was tuned on a 16:9 window, where the viewport
// half-width at m3-ish zoom is ~0.8× of 960. In a THIN (portrait) window the
// same 960 spread ~60% of all schools permanently off-screen left/right —
// fish piled up as curtains at the side edges while the centre sat empty and
// only refilled via edge-entry streams. Scale the horizontal extent with the
// actual aspect so every window shape keeps the 16:9 box-to-viewport coverage:
// aspect * 540 == 960 exactly at 16:9, so wide windows are unchanged.
fn home_box_half() -> vec2f {
    let aspect = push.screen.x / push.screen.y;
    return vec2f(aspect * 540.0, 528.0);
}

// Field spread factor — original 0.9 fit everywhere. (A 1.35 past-the-edge
// overshoot was TRIED for m3.2+ and reverted: entrants crossing toward
// overshot/off-screen homes pressed into the viewport border instead of
// settling naturally. With the m3.2+ cluster-share floor, the re-homed
// on-screen refills keep the field filled without it.) Kept as ONE function
// so spread_home + the three inverse maps can never drift apart again.
fn spread_over() -> f32 {
    // 1.0 past the packed box: the school field then covers exactly the visible
    // frame instead of stopping 10% short of it. Below zoom ~3.3 spread_home is
    // identity either way (mul clamps to 1), so this only touches the pulled-back
    // m3.3+ camera — where the 0.9 inset used to be invisible against empty water
    // and became a hard rectangular border once the schools actually filled it.
    // 1.2 = the off-screen RESERVOIR (MUST match FISH_FIELD_OVER in fish.odin):
    // at 1.0 the field is exactly the frame, so the whole population is on screen
    // and one sweep empties the ocean. (The old 1.35 overshoot failed because the
    // count was 3x higher then — entrants crossing to off-screen homes pressed
    // into the border as a visible wall. At the corrected density the streams are
    // thin enough to read as fish swimming in.)
    // SANDBOX: 1.1, not 1.2 — a DENSITY lever, not the earlier zoom-box theory.
    // spread_over sets how far the field runs past the frame, so it also sets what
    // FRACTION of the population is on screen: 1.2 keeps ~31% of the fish out in the
    // reservoir at all times, and zoomed out that reads as a thin ocean. 1.1 puts ~83%
    // of them in frame instead, which is most of a 1.3x density gain for free — no
    // extra bodies, no extra draws. Kept above 1.0 so there is still a margin of water
    // past the edge for fish to swim in from, rather than a wall at the screen border.
    return select(1.2, 1.1, push.sandbox_on > 0.5);
}

// School home spread: zoomed out, homes migrate from the packed init box
// (home_box_half about the world centre) across the visible viewport, so
// schools fill the whole screen. mul = 1 at normal zoom, so low-zoom play
// is exactly the original packed layout.
fn spread_home(sc: vec2f) -> vec2f {
    let aspect = push.screen.x / push.screen.y;
    let half_view = vec2f(aspect, 1.0) * 160.0 * push.zoom;
    let mul = max(half_view * spread_over() / home_box_half(), vec2f(1.0));
    let wc = vec2f(BOUNDS * 0.5);
    return wc + (sc - wc) * mul;
}

// Fish swim speed vs zoom. Every speed in the ocean — the phys_init round-start
// velocity, the respawn entries, the school cruise — was a WORLD constant tuned at
// the opening camera, but 1 world unit projects to screen.y/(320*zoom) px, so the
// same 25 u/s that reads as a swim at zoom 1.2 covers a sixth as much screen at
// m3.4's 6.33 and the ocean looks frozen (Mike 2026-07-28: "initial fish velocity
// needs to scale correctly w zoom, when zoomed out it seems like dont start moving
// that much"). Scale the speed with the zoom so the ON-SCREEN pace keeps up with the
// camera — but SQRT, not the cursor tools' full zoom-linear (push.suck): linear was
// tried first and Mike called it "way way too far", the same verdict full-linear got
// on the drone suction, so this uses bot_zk's exact softener.
// Floored at 1, so M1 (zoom 0.5-1.2) is byte-identical to before.
// The roam bands (x_band / y_band / home_rad) deliberately DON'T scale: a school
// keeps the footprint the density pass gave it, it just crosses it at a constant
// on-screen pace instead of drifting. Softening dial: FISH_SPEED_ZOOM.
//
// ── FORCES FOLLOW THE CAMERA ─────────────────────────────────────────────────────────
// This factor is not only for cruise speed. Anything that is supposed to visibly MOVE a
// fish — a drone shouldering the school aside, a laser's flinch, a bomb ring, a
// creature's wake — has to be quoted in the same units as the fish's own pace, or it
// silently weakens as the camera pulls out: at m4.2 the school swims 2.9x faster and a
// world-fixed shove is 2.9x less of an event. That is what "bots and stuff, it doesn't
// feel like interacting m4.0+" and "the explosions look bad" both were (Mike
// 2026-07-31) — not one broken effect, one missing multiply repeated across every force
// written before the camera started moving.
//
// Two families already did this right and are the precedent, not new invention:
//   • SCREEN-SPACE stimuli (cursor, shockwave, suction, ring) carry `* push.zoom`, full
//     linear — they are aimed at a point on the SCREEN, so they scale with the screen.
//   • WORLD-SPACE actors (drones, creatures, blasts) carry this sqrt factor, which is
//     bot_zk's exact softener. Full linear was tried on both the fish speed and the
//     drone suction and rejected both times ("way way too far").
// A force with NEITHER is a bug, and the whole m4 "nothing reacts" family was that bug.
// Floored at 1, so every camera at zoom <= 1.2 (M1 through m2.3) is byte-identical.
fn fish_zoom_k() -> f32 { return pow(max(push.zoom / 1.2, 1.0), FISH_SPEED_ZOOM); }

// PRIZE KILL RADII FOLLOW THE CAMERA (Mike 2026-08-21, m3.2: "killing outside
// massive radius / too many fish per bot"): the tesla storm (720) and the
// energy-burp ring (800) are fixed WORLD-unit radii that read sane at the abyss
// zoom (m4.0 = 6.4, where 160·zoom = 1024 half-view) but cover MORE than the
// whole visible ocean under M2/M3's zoomed-in camera — one bot's volley killed
// the entire screen. Constant on-screen share below the m4.0 anchor,
// byte-identical at/above it (the shock_cam clamp idiom, render.odin — only
// ever pulls the early reach IN). Mirrored in bots.wgsl's burp-ring draw —
// keep in sync. Bombs keep their fixed detonation size on purpose.
fn prize_cam() -> f32 { return min(push.zoom / 6.4, 1.0); }
// The energy BURP's own camera factor: prize_cam with a FLOOR (Mike 2026-09-01:
// "the blast of the bomb at end of volley in demo branch did it effect fish cause
// now it doesn't"). The demo's ring was a fixed 800 — the whole screen at M2 zooms —
// and the 08-21 prize_cam scaling meant to tame that shrank it to ~160 x 16 at m2.4,
// a band that touches nothing and passes too fast to wound. 0.5 keeps a 400-unit ring
// through M2/M3 and hands off to the untouched full scale from zoom 3.2 up. Mirrored
// in bots.wgsl burp_cam — the drawn ring and the wound are one event.
fn burp_cam() -> f32 { return max(prize_cam(), 0.5); }

// CRUISE — the velocity a live fish's schooling target settles at (phys_finalize).
// phys_init seeds the round with exactly this, so the water OPENS at swimming pace
// on each school's own heading. It used to open with a flat 18-32 u/s pointed +X for
// EVERY school: no relative motion anywhere, the whole ocean sliding sideways as one
// sheet, which reads as a still image being panned rather than fish swimming (Mike
// 2026-07-28: "when the game starts it still feels like the fish are still"). The +X
// was also sticky — the cruise picks dir_x off sign(vel.x) when the fish is already
// moving, so the hashed per-school direction below never got a say until a school
// first hit its x_band, ~15s in.
fn fish_cruise_dir(ss: f32) -> f32 { return select(-1.0, 1.0, hash11(ss * 13.37) > 0.5); }
fn fish_cruise_speed(tier: u32, ss: f32, fi: f32, radius: f32) -> f32 {
    let base_spd = select(select(select(20.0, 25.0, tier == 2u), 30.0, tier == 1u), 40.0, tier == 0u);
    // Size-coupled: small fish flit, big fish cruise — radius 1.5 swims ~1.3x,
    // radius 5 ~0.65x. With every species/school now a different size (phys_init)
    // this is what makes the water read as many KINDS of fish, not one kind at
    // many scales moving in lockstep.
    let size_pace = clamp(1.7 - radius * 0.22, 0.6, 1.35);
    return base_spd * (0.5 + hash11(ss * 101.1)) * (0.9 + hash11(fi * 47.89) * 0.2)
         * 0.85 * size_pace * push.fish_speed_mult * fish_zoom_k();
}
// Per-school heading tilt, shared by the cruise target and the round-start seed.
fn fish_cruise_ang(ss: f32) -> f32 { return (hash11(ss * 19.99) - 0.5) * 0.5; }

const END_MARKER: u32 = 0u;
const PATTERN_COLLECT_BUCKETS: u32 = 65u;  // 48 fish + jelly(48) + meatfish(49) + 15 creatures(50..64). Must match PATTERN_COUNT (fish.odin, which #asserts it)
const JELLY_PATTERN: u32 = 48u;           // Jelly's own bucket
const MEAT_PATTERN: u32 = 49u;            // Meatfish: rare burgundy Marble variant
const CREATURE_PATTERN_BASE: u32 = 50u;   // creature kinds 0..6 → 50..56, whale(8) → 57, big kinds 9..15 → 58..64 (jelly keeps 48)
const TRAIT_COLLECT_OFFSET: u32 = 65u;    // packed trait counts per pattern (6 bits each)
const COLLECT_BUCKETS: u32 = 130u;        // 65 base patterns + 65 trait slots (= COLLECT_BUF_SLOTS, fish.odin)
const COLLECT_COUNTERS_OFFSET: u32 = 130u; // tail slots: [130]=pop, [131]=damage, [132]=jelly_damage, [133]=jelly_collect, [134]=eel_wire kills

// Compute trait flags for a fish (mirrors CPU fish_trait_flags)
fn fish_trait_flags_gpu(pattern: u32, slot: u32) -> u32 {
    let seed = bitcast<u32>(push.fish_name_seed);
    var h = ((pattern * 48271u) ^ (slot * 91573u)) ^ seed;
    h = h ^ (h >> 13u);
    let h2 = h * 1103515245u + 12345u;
    var flags = 0u;
    if (h % 79u) == 0u { flags |= 1u; }   // MUTANT
    if (h2 % 83u) == 0u { flags |= 2u; }  // TINY
    if ((h2 >> 11u) % 89u) == 0u { flags |= 4u; }  // CHONKY
    if ((h2 >> 17u) % 97u) == 0u { flags |= 8u; }  // SPEEDY
    if (flags & 2u) != 0u && (flags & 4u) != 0u { flags &= ~4u; }
    return flags;
}

// Atomically increment collection counter for a fish pattern + trait counts
fn record_collect(pattern: f32, flags: u32) {
    let raw_pat = u32(i32(pattern));
    let pat_i = clamp(raw_pat, 0u, PATTERN_COLLECT_BUCKETS - 1u);
    atomicAdd(&collect[pat_i], 1u);
    // Pack traits (6 bits each: mutant|tiny|chonky|speedy). Bits 24-29 used to
    // carry a GOLDEN count; golden is deleted, so they are simply unused now.
    var packed = 0u;
    if (flags & 1u) != 0u { packed += 1u; }         // MUTANT: bits 0-5
    if (flags & 2u) != 0u { packed += 64u; }        // TINY: bits 6-11
    if (flags & 4u) != 0u { packed += 4096u; }      // CHONKY: bits 12-17
    if (flags & 8u) != 0u { packed += 262144u; }    // SPEEDY: bits 18-23
    if packed != 0u {
        atomicAdd(&collect[TRAIT_COLLECT_OFFSET + pat_i], packed);
    }
}

// Every jelly banks into the one jelly bucket — there is no golden variant any more.
fn jelly_collect_pattern(id: u32) -> f32 {
    return f32(JELLY_PATTERN);
}

// Spawn a zap particle at origin that will fly toward the cursor
fn spawn_zap(id: u32, origin: vec2f, tier: f32) {
    var z: Body;
    z.pos = origin;
    z.pos_prev = origin;
    z.radius = 5.0;
    z.tier = tier;
    z.hit_time = push.time;
    zap_buf[id % (ZAP_FISH_COUNT - BLAST_SLOTS)] = z;   // plain zaps stay off the blast tail slots
}

// Spawn a pop-AOE BLAST event into the zap_buf tail slots (the fish-to-fish
// channel for the creature-prize customs — a fish thread can't touch its
// neighbors directly, so pops leave a short-lived blast that every fish scans
// a fixed BLAST_SLOTS window for). class_rem = class*100 + remaining chain
// jumps: 1xx SPINE BURST (crit), 2xx TENDRIL CHAIN (lightning), 3xx FRENZY
// BITE (any catch). radius 0.05 keeps zap.wgsl from drawing the slot (its
// validity gate is radius >= 0.1); blast radius/damage-rate ride in pos_prev.
// Same-frame same-slot collisions just drop a blast — harmless.
// `from` = where the event LEAPT from (previous kill / the striking bot):
// rides the otherwise-unused vel field so zap.wgsl can draw the hop itself
// (TENDRIL CHAIN arc). Pass origin for point events — a zero-length hop
// falls back to the plain radial burst.
fn spawn_blast(id: u32, origin: vec2f, src_pos: vec2f, radius: f32, power: f32, class_rem: f32) {
    var z: Body;
    z.pos = origin;
    z.vel = src_pos;
    z.pos_prev = vec2f(radius, power);
    z.radius = 0.05;
    z.tier = class_rem;
    z.hit_time = push.time;
    zap_buf[(ZAP_FISH_COUNT - BLAST_SLOTS) + (id % BLAST_SLOTS)] = z;
}

// 1D hash for deterministic fish initialization
fn init_hash11(n: f32) -> f32 {
    return fract(sin(n) * 1343758.5453);
}
// 2D hash for deterministic fish initialization
fn init_hash21(p: vec2f) -> vec2f {
    return vec2f(
        init_hash11(p.x * 127.1 + p.y * 311.7),
        init_hash11(p.x * 269.5 + p.y * 183.3)
    );
}

// Integer bit-mixing hash for seeding fish properties
fn init_mix_u32(v: u32) -> u32 {
    var x = v;
    x = x ^ (x >> 16u);
    x = x * 0x7feb352du;
    x = x ^ (x >> 15u);
    x = x * 0x846ca68bu;
    x = x ^ (x >> 16u);
    return x;
}

// Convert u32 hash to float in [0, 1) range
fn init_rand01_u32(v: u32) -> f32 {
    return f32(v >> 8u) * (1.0 / 16777216.0);
}

// Per-fish [0,1) random keyed off the INTEGER body id, for rolls that must stay
// well spread across the whole buffer. init_hash11 (fract(sin(x))) CANNOT: it
// loses its argument precision past ~1e5 and these ids run to 200k, so it
// degenerates to a handful of buckets — a readback of the live fish buffer found
// all 180k fish sharing only 164 distinct schools of the 1200 the tier asks for
// (measured identical at m2.6/m3.3/m3.4/m4.3). Same collapse the zoomed-out
// respawn scatter already had to fix with the same integer mix.
fn init_rand_id(body_id: u32, seed: f32, salt: u32) -> f32 {
    return init_rand01_u32(init_mix_u32(body_id * 2654435761u + salt * 0x9e3779b9u + u32(seed * 4096.0)));
}

// Convert cursor screen UV to world-space position
fn cursor_world_pos() -> vec2f {
    return norm_to_world(push.cursor_x, push.cursor_y);
}
// Same screen-UV → world mapping for any point (manta-wake prev cursor etc.)
fn norm_to_world(nx: f32, ny: f32) -> vec2f {
    let aspect = push.screen.x / push.screen.y;
    let zoom = 160.0 * push.zoom;
    var uv = clamp(vec2f(nx, ny), vec2f(0.0), vec2f(1.0));
    uv.y = 1.0 - uv.y;
    let drift = vec2f(push.lab_scroll_x, push.lab_scroll_y);
    return center() + (uv * 2.0 - 1.0) * vec2f(aspect, 1.0) * zoom - drift;
}

// Compute entry: integrate, init, scatter, collide, or finalize by mode
// PUSH_MODE_INTEGRATE — extracted from main switch.
fn phys_integrate(id: u32) {
if id < FGRID_SIZE * FGRID_SIZE {
    atomicStore(&grid[id], END_MARKER);
}
// Clear school grid — 5 i32s per cell, one thread per cell (the collision grid above is
// FINER than this one now, so the dispatch is sized on IT — see FGRID_SIZE)
if id < GRID_SIZE * GRID_SIZE {
    let base = id * 5u;
    atomicStore(&school_grid[base + 0u], 0);
    atomicStore(&school_grid[base + 1u], 0);
    atomicStore(&school_grid[base + 2u], 0);
    atomicStore(&school_grid[base + 3u], 0);
    atomicStore(&school_grid[base + 4u], 0);
}
// Clear the coarse creature grid cell counts (one thread per cell).
if id < CG_COUNT { atomicStore(&creature_grid[id * CG_REC], 0u); }
// Fish integrate (old style: center pull + drift for dead)
if id >= push.count { return; }
var b = bodies[id];
let dt = push.delta;
b.pos_prev = b.pos;

if b.pop_time > 0.0 {
    // Dead fish: drift in place, but bleed velocity fast so collected fish don't
    // skate along the lab hull tangentially for the full pop window.
    b.vel *= pow(0.5, dt * 60.0);
    b.pos += b.vel * dt;
} else {
    // Alive fish: center pull
    let d = vec2f(BOUNDS * 0.5) - b.pos;
    let len_d = length(d);
    if len_d > 1.0 { b.vel += d * (20.0 * dt / len_d); }
    b.pos += b.vel * dt;
}

let rad = b.radius;
// Containment box = world box expanded to the visible viewport when zoomed
// out, so schools can fill the whole screen instead of pressing into a
// visible square at the world bounds. Zoomed in it is the original world box.
// The viewport expansion extends 250 PAST the visible edge (matching the
// respawn clamp + stray-recycle margins): without it, whenever the viewport
// outgrows the world box (widescreen + zoomed out — the square world box is
// NARROWER than a 16:10 view at m3 zooms) the wall sat EXACTLY on the
// visible screen border — edge entrants spawned 40-180 off-screen were
// clamped onto the border the same frame (fish materializing ON the screen
// edge) and swimmers bounced off the visible frame like glass. In a square
// window the wall was off-screen and everything read naturally — Mike's
// "square window works perfect, fullscreen broken". When the world box
// dominates (all low-zoom / square cases) this is byte-identical.
let aspect_w = push.screen.x / push.screen.y;
let view_c = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
let half_view = vec2f(aspect_w, 1.0) * 160.0 * push.zoom;
// The margin is the SAME off-frame band the respawns scatter into
// (SPAWN_OFF_FRAME), floored at the old 250: spawn wider than the wall and every
// fish that lands outside is clamped onto it the next frame — a solid line of
// fish tracing the box, which is the square edge in its brightest form.
let off_margin = max(vec2f(250.0), half_view * (SPAWN_OFF_FRAME - 1.0));
let lo = min(vec2f(rad), view_c - half_view - off_margin);
let hi = max(vec2f(BOUNDS - rad), view_c + half_view + off_margin);
b.pos = clamp(b.pos, lo, hi);
let hit = vec2f(f32(b.pos.x <= lo.x || b.pos.x >= hi.x),
               f32(b.pos.y <= lo.y || b.pos.y >= hi.y));
b.vel = mix(b.vel, abs(b.vel) * sign(view_c - b.pos), hit);

// (Fish↔ship is the bigbody solver now — ships are tagged bigbodies fish bounce off in phys_collide.)
bodies[id] = b;
}

// M1's school field, as a multiple of the visible frame (see phys_init's half_area).
// The knob for how full the M1 opening reads: the share of the population on camera
// goes as 1/M1_FIELD_OVER², so 2.0 shows ~a quarter of it and the rest is the
// off-screen reservoir schools swim in from. Post-M1 keeps the packed box (~3.3x).
const M1_FIELD_OVER: f32 = 1.25;

// PUSH_MODE_INIT — extracted from main switch.
fn phys_init(id: u32) {
let id_offset = u32(push.init_id_offset);
let body_id = id + id_offset;
let fi = f32(body_id);
let max_tier = u32(clamp(push.init_max_tier, 0.0, 5.0));
let max_pattern = u32(clamp(push.init_max_pattern, 0.0, 47.0)); // FISH_PATTERN_COUNT - 1 — 48 species; the tree floor stops at 35, VARIETY orbs walk the last 12 in
let seed = push.init_seed;
let partial_spawn = id_offset > 0u;

if id >= push.count {
    // Only zero fish in full init mode (not partial spawn)
    if !partial_spawn {
        var dead: Body;
        dead.pos = vec2f(0.0);
        dead.pos_prev = vec2f(0.0);
        dead.vel = vec2f(0.0);
        dead.school_center = vec2f(0.0);
        bodies[id] = dead;
    }
    return;
}
if body_id >= BODY_CAP { return; }

var tier: u32 = 0u;
if max_tier > 0u {
    let r = init_hash11(fi * 43.21 + seed);
    if r >= 0.65 {
        tier = 1u;
        if max_tier >= 2u && r >= 0.85 {
            tier = 2u;
            if max_tier >= 3u && r >= 0.97 {
                tier = 3u;
            }
        }
    }
}
if max_tier >= 4u {
    let r2 = init_hash11(fi * 89.31 + seed);
    if r2 < 0.15 { tier = 4u; }
    if max_tier >= 5u && r2 > 0.985 { tier = 5u; }
}
// Fixed tier override (sandbox specific-species spawn)
let has_fixed_tier = push.init_fixed_tier >= 0.0;
if has_fixed_tier { tier = u32(push.init_fixed_tier); }

// Per-tier school-count CEILING (the actual count comes from the budget below —
// tier 0 raised 1200 -> 4096 so a late-game budget still gets ~55-fish schools
// instead of 200-fish lumps; gx/gy are re-cut from the count, so the old
// per-tier grids are only the starting shape).
var school_count: u32 = 4096u;
var gx: u32 = 40u;
var gy: u32 = 30u;
var spread_base: f32 = 18.7;
switch tier {
    case 1u: {
        school_count = 450u;
        gx = 30u;
        gy = 15u;
        spread_base = 27.2;
    }
    case 2u: {
        school_count = 75u;
        gx = 25u;
        gy = 6u;
        spread_base = 35.7;
    }
    case 3u: {
        school_count = 36u;
        gx = 12u;
        gy = 3u;
        spread_base = 44.2;
    }
    case 4u: {
        school_count = 3000u;
        gx = 50u;
        gy = 60u;
        spread_base = 14.0;
    }
    case 5u: {
        school_count = 6u;
        gx = 3u;
        gy = 2u;
        spread_base = 60.0;
    }
    default: {}
}

// Which school this fish joins. School SIZE is the constant (per_school) and the
// COUNT rides the budget, so buying fish adds schools across the water instead of
// fattening a few clumps in place. 55 is the opening's own school size (9072
// fish / 165 schools), so the same rule reproduces m1 and scales to the abyss.
//
// The bucket MUST come from the integer hash: init_hash11 (fract(sin(x))) loses
// its argument precision past ~1e5 and these ids run to 200k, so it collapsed to
// 164 distinct schools at EVERY milestone (measured off the live buffer) — fish
// piled ten deep in 164 clumps with three quarters of the water empty. That was
// the "not enough fish" report.
// School size is a SCREEN quantity, not a world one. 55 was picked at the opening
// camera, and holding it fixed means that by the abyss the same budget is cut into
// thousands of pixel-sized schools scattered evenly over the frame — the water loses
// all structure and reads as one uniform carpet of fish (Mike 2026-07-29, m4 screenshot:
// "doesnt look like schools"). Scale the population with zoom squared and a school keeps
// roughly the same APPARENT size at every camera distance: fewer, bigger masses instead
// of more confetti. Total fish is untouched — init_ocean_fish owns the density law; this
// only decides how that budget is GROUPED.
// EARLY OCEAN: fatten the schools so the small pre-m2.4 budget lands as one or two
// masses instead of a dozen specks (shared.wgsl). Same ramp the bands and the unlit
// dim ride, so the whole early look hands over on one sub.
let early_pop = mix(SCHOOL_EARLY_POP, 1.0,
                    smoothstep(FISH_EARLY_MS_LO, FISH_EARLY_MS_HI, push.milestone));
// SCHOOL SIZE vs the camera. SCHOOL_POP_ZOOM is 2, so a dive's schools grow with the
// SQUARE of the zoom: at the sandbox's zoom 12 that is 55 * 100 = ~5,500 fish per school,
// which cuts 57k bodies into about TEN enormous clumps with bare water between them. That
// is the "scattered, not filling the screen" look — it was never the count, it was ten
// piles instead of hundreds of schools. A gentler exponent in the toy box splits the same
// population into ~250 schools at that camera, so the water reads as continuous.
// Sandbox only: the dive's shoal reading at m3/m4 is exactly what the 2.0 buys.
let pop_zoom_k = select(SCHOOL_POP_ZOOM, 0.35, push.sandbox_on > 0.5);   // 0.6 still left gaps — smaller schools, more of them
// UNCAPPED again (2026-08-28): a SCHOOL_POP_ZOOM_CAP at 6.4 lived here for one day
// (08-27's "m4.2 clumpy" — m4.2 got ~2.6x more m4.0-sized schools instead of fewer
// huge ones). Reverted with the rest of that theory: the clump read was the abyss
// brightness carpet (see abyss-brightness-revert), and the extra small schools
// changed the WATER'S MOTION — school agility scales with size, so many small
// schools dart where few huge ones lumber (Mike: "it also feels faster? something
// just feels off"). The 08-25 behaviour is the big slow schools.
let per_school = 55.0 * pow(max(push.zoom / 1.2, 1.0), pop_zoom_k) * early_pop;
school_count = clamp(u32(f32(push.count) / per_school), 1u, school_count);
// Re-cut the home grid to the school count. cell_linear walks the grid in strides
// of 73, which is a bijection only at one school per cell — leave a 1200-cell grid
// under 450 schools and the occupied cells land on a regular sublattice, i.e.
// DIAGONAL STRIPES of schools with empty lanes between them. gx*gy == the count
// fills every cell, so there is no sublattice to see. Keep the box aspect square-ish.
let grid_ar = home_box_half().x / home_box_half().y;
gy = max(1u, u32(round(sqrt(f32(school_count) / grid_ar))));
gx = max(1u, school_count / gy);
school_count = gx * gy;
// VARIED SCHOOL SIZES. A uniform pick hands every school the same population, so
// the ocean comes out as a field of identical blobs — even, and dead-looking, the
// "doesn't feel natural" read. Skew the pick with a power curve instead: a few
// schools come out big, most are middling and the tail is near-loners, which is
// how schools actually spread. The population of school i is then
// ((i+1)/N)^(1/skew) - (i/N)^(1/skew) of the budget — computed below so each
// school can also be PACKED at its own size.
let school_u = init_rand_id(body_id, seed, 3u);
let school_idx = min(u32(pow(school_u, SCHOOL_SIZE_SKEW) * f32(school_count)), school_count - 1u);
let sk_inv = 1.0 / SCHOOL_SIZE_SKEW;
let school_pop = max(f32(push.count) * (pow(f32(school_idx + 1u) / f32(school_count), sk_inv)
                                      - pow(f32(school_idx)      / f32(school_count), sk_inv)), 1.0);
let school = tier * 1000u + school_idx;
let fs = f32(school);
let jitter = init_hash21(vec2f(fs * 17.3 + seed * 0.019, fs * 41.9 + seed * 0.023));
let cell_count = gx * gy;
let cell_start = u32(init_hash11(seed * 0.071 + f32(tier) * 13.0) * f32(cell_count));
let cell_linear = (school_idx * 73u + cell_start) % cell_count;
let cell_x = cell_linear % gx;
let cell_y = cell_linear / gx;

// Jitter each school most of a cell off its grid point (the old 0.35 barely moved
// it): one school per cell + near-full jitter = stratified scatter, which reads as
// schools roaming rather than a laid-out quilt.
let cell_u = (f32(cell_x) + 0.5 + (jitter.x - 0.5) * 0.9) / f32(gx);
let cell_v = (f32(cell_y) + 0.5 + (jitter.y - 0.5) * 0.9) / f32(gy);

let area_scale = clamp(push.zoom, 0.3, 1.0);
let has_center = push.init_center_x != 0.0 || push.init_center_y != 0.0;
let spawn_spread = select(1.0, 0.12, has_center);  // Tight cluster for cursor spawn
// THE FIELD MUST BE THE FRAME WHILE THERE ARE ONLY A HANDFUL OF SCHOOLS. The packed
// box (home_box_half * area_scale) is ~3.3x the visible frame on BOTH axes at the
// opening camera — an 11x-area off-screen reservoir. That is fine with hundreds of
// schools (a proportional share is always on camera), but the early ocean now groups
// the small budget into a few fat schools (SCHOOL_EARLY_POP): m1.0's 700 fish come out
// as a 2x2 grid of schools whose cell centres ALL sit outside the frame, so whether a
// round opens with fish on screen is decided by the jitter roll — Mike 2026-07-29,
// "second round no fish". Blend the init box down to the frame + the same 1.2
// reservoir the respawn/re-home paths already use (they anchor to the VIEW, not to
// this box), on the same ramp the early school-fattening rides. Demo/sandbox push
// milestone 4.0, so their opening is untouched.
// M1 field size, as a multiple of the visible frame (the post-M1 box is ~3.3x).
// M1 ONLY (Mike): the ramp is gone by milestone 2.0, so M2+ takes the mix's
// original branch exactly — not one number of the post-M1 ocean moves.
let half_view = vec2f(push.screen.x / push.screen.y, 1.0) * 160.0 * push.zoom;
let early_field = 1.0 - smoothstep(1.8, 2.0, push.milestone);
let half_area = mix(home_box_half() * area_scale, half_view * M1_FIELD_OVER, early_field) * spawn_spread;
let spawn_center = select(vec2f(BOUNDS * 0.5), vec2f(push.init_center_x, push.init_center_y), has_center);
var sc = vec2f(
    spawn_center.x + (cell_u - 0.5) * half_area.x * 2.0,
    spawn_center.y + (cell_v - 0.5) * half_area.y * 2.0
);

// (Schools may now home over the ships — the ship is a subtle background
// structure deep in the ocean with no fish collision, so a school whose home
// lands on a hull simply swims across it. The old "mirror the home out across
// the hull rim" relocation is gone; it only existed to keep the now-removed hull
// collision from piling an engulfed school onto the rim shell and exploding it.)

// Per-school PACKING character: some schools are tight bait balls (0.75), most
// middling, some loose scatters (2.1). The old 1.0..1.6 made every school the
// same blob at a slightly different size.
let spread = 0.75 + init_hash11(fs * 99.99 + seed) * 1.35;
var sb = spread_base * spread * 1.5;
// Pack the school at the density the COLLIDER settles at, not tighter. spread_base
// was picked for ~55-fish schools; stuff more than that into the same blob and it
// starts at several times overlap, then phys_collide blows it apart over the first
// second — the "they expand once the game starts" pop. Area scales with population,
// so radius scales with its square root and the school opens at the size it holds.
sb *= sqrt(school_pop / 55.0);   // THIS school's population, not the average
// ...and at the spacing the collider settles at. spread_base was tuned when contacts
// rested at plain touching, so widening the rest distance needs compensating here or
// schools spawn too tight and expand over the first second (the pop above), which also
// corrupts the seeded cruise velocity — the frame-1 corrections get back-derived into it.
// But NOT by the full FISH_CONTACT_SCALE: the sqrt(contacts) softening in phys_collide
// lets a crowd squish well inside its nominal contact distance, so a school settles
// TIGHTER than that distance implies. Compensating fully spread the spawn so wide the
// ocean opened as an even speckle and only gathered into schools over the first couple
// of seconds. sqrt splits the difference — the geometric mean of "touching" and "full
// contact distance".
sb *= sqrt(FISH_CONTACT_SCALE);
if push.zoom < FISH_SPREAD_ZOOM {
    // Close in, keep schools off the world rim. (Zoomed out the homes legitimately
    // sit outside the 0..BOUNDS box, which makes edge_room negative and would
    // collapse every rim school to the 24-unit floor.)
    let edge_room = min(min(sc.x, BOUNDS - sc.x), min(sc.y, BOUNDS - sc.y)) - 8.0;
    sb = min(sb, max(edge_room, 24.0));
}

let base_seed_u = u32(seed * 4096.0) + 0x9e3779b9u;
let off_seed = init_mix_u32(base_seed_u + id * 1664525u + school * 1013904223u);
let off_u = init_rand01_u32(init_mix_u32(off_seed + 0x68bc21ebu));
let off_v = init_rand01_u32(init_mix_u32(off_seed + 0x02e5be93u));
let off_w = init_rand01_u32(init_mix_u32(off_seed + 0x27d4eb2du));
let off_t = init_rand01_u32(init_mix_u32(off_seed + 0x165667b1u));

let school_seed = init_mix_u32(base_seed_u + school * 0x85ebca6bu);
let clump_count = 3u + u32(init_rand01_u32(init_mix_u32(school_seed + 0xc2b2ae35u)) * 3.0);
let clump_seed = init_mix_u32(school_seed + u32(off_u * f32(clump_count)) * 0x27d4eb2du);

let clump_angle = init_rand01_u32(init_mix_u32(clump_seed + 0x68bc21ebu)) * 6.2831853;
// Clumps sit NEAR the school centre, not scattered across its whole footprint. Each
// clump is only ~sb*0.16-0.36 wide, so throwing their centres out to sb*0.9 (the old
// 0.15 + 0.75) spawned every school as 3-5 separate little blobs with gaps between
// them — the ocean opened as an even speckle and only gathered into schools over the
// next couple of seconds, once cohesion had hauled the pieces together. Keeping them
// inside ~sb*0.4 makes the clumps overlap into one mass at spawn while still giving
// the school its lumpy internal texture.
var clump_radius = sb * (0.10 + sqrt(init_rand01_u32(init_mix_u32(clump_seed + 0x02e5be93u))) * 0.30);
if off_w < 0.2 { clump_radius *= 0.5; }
let clump_center = sc + vec2f(cos(clump_angle), sin(clump_angle)) * clump_radius;

let clump_orient = init_rand01_u32(init_mix_u32(clump_seed + 0x517cc1b7u)) * 6.2831853;
let co = cos(clump_orient);
let so = sin(clump_orient);
let axis_a = sb * (0.16 + init_rand01_u32(init_mix_u32(clump_seed + 0x9e3779b9u)) * 0.20);
let axis_b = axis_a * (0.50 + init_rand01_u32(init_mix_u32(clump_seed + 0x85ebca6bu)) * 0.50);
let local_x = (off_v * 2.0 - 1.0) * axis_a;
let local_y = (off_t * 2.0 - 1.0) * axis_b;
var local_jitter = vec2f(local_x * co - local_y * so, local_x * so + local_y * co);
if off_u < 0.25 { local_jitter *= 0.6; }
let pos = clump_center + local_jitter;

let roll = init_hash21(vec2f(fs * 0.13 + fract(seed * 0.00073), fs * 11.1 + fract(seed * 0.00131))).y;
// SPECIES DISTRIBUTION THAT READS AS AN OCEAN, not confetti. A uniform per-school
// roll sprinkles every unlocked species evenly across the water — 25+ colors in
// arm's reach of each other, which is a random color field, not a sea. Real water
// has DOMINANCE and TERRITORY: a sardine-run region where every school is the same
// species, a round-wide dominant species that shows up everywhere, and only the
// occasional odd school as an accent. Three-way pick, per school:
//   ~50%  its REGION's species — the home grid is cut into ~5x4 coarse territories
//         (seeded per round) and every school in a territory shares one species,
//         so neighbouring schools mass into what reads as ONE GIANT SCHOOL
//   ~25%  the round's DOMINANT species — the same one across the whole map
//   ~25%  a uniform accent — the stray school that keeps it from looking painted
let seed_u = u32(fract(seed * 0.000167) * 16777216.0);
let region_id = init_mix_u32((cell_x * 5u / max(gx, 1u)) * 73856093u
                           ^ (cell_y * 4u / max(gy, 1u)) * 19349663u ^ seed_u);
let region_roll = init_rand01_u32(region_id);
let dominant_roll = init_rand01_u32(init_mix_u32(seed_u ^ 0x51ed270bu));
let mix_pick = init_rand01_u32(init_mix_u32(school * 0x9e3779b9u + seed_u));
// TERRITORY FADE, m3.0 → m4.3: the territory/dominant mixing makes the water
// near any one drone locally mono-species, so a round's CATCH only ever samples
// a handful of the roster no matter how wide the cast is. Early game that is the
// point (an ocean, not confetti); the late game wants the opposite — the abyss
// draws the full 48-species pool and the summary should show it. Ramp the
// region/dominant shares down (50/25 → 20/10) so late-M4 most fish roll uniform
// and every species in the roster shows up in the water AND in the catch. The
// window runs to m4.3 so each M4 sub still reads as MORE kinds than the last.
let terr_fade = clamp((push.milestone - 3.0) / 1.3, 0.0, 1.0);
let t_region = mix(0.5, 0.2, terr_fade);
let t_dom    = mix(0.75, 0.3, terr_fade);
var species_u = roll;
if mix_pick < t_region { species_u = region_roll; }
else if mix_pick < t_dom { species_u = dominant_roll; }
// PER-FISH SCATTER, same window: every roll above is PER SCHOOL, so the
// distinct-species ceiling is the school count (~a few dozen at abyss zoom) — a
// wide roster could never all surface, in the water or in the summary. Ramp a
// share of each school's fish re-rolling species INDIVIDUALLY: schools keep
// their read (most of their body stays one kind), but every species swims
// everywhere, so the catch samples the whole cast. sqrt = fast attack, so
// mid-M3 already mixes visibly instead of saving it all for the abyss.
let scatter_roll = init_hash21(vec2f(fi * 0.71 + fract(seed * 0.0011), fi * 3.7 + fract(seed * 0.0007)));
if scatter_roll.x < 0.6 * sqrt(terr_fade) { species_u = scatter_roll.y; }
// Species reveal order: tier0 first, then tier1, tier2, tier3, tier4 (mirrors fish.odin REVEAL_ORDER)
let REVEAL = array<u32, 48>(
    20u, 21u, 22u, 34u, 35u,                             // tier 0 (slots 0-4)
    0u, 1u, 2u, 3u, 4u, 17u, 18u, 19u, 23u, 24u, 25u,  // tier 1 (slots 5-15)
    5u, 6u, 7u, 8u, 9u, 16u, 26u, 27u, 28u, 29u,       // tier 2 (slots 16-25)
    10u, 11u, 12u, 13u, 14u, 15u, 30u, 31u, 32u, 33u,  // tier 3 (slots 26-35)
    36u, 37u, 38u, 39u, 40u, 41u,                        // tier 4 (slots 36-41) — the 12 post-demo species, VARIETY-orb only
    42u, 43u, 44u, 45u, 46u, 47u                         // tier 4 (slots 42-47)
);
// ROUND ROSTER: the unlocked pool is [0..max_pattern], but a main-game round only
// draws the cast the CPU picked for it (init_fish_gpu) — ordered
// [dominant | second | accent] with roster_split = (dominant n, second n, total).
// The population splits 60/30/10 across those three blocks, which is the game's
// colour budget: mostly cool water, a neutral second, a warm accent. With no
// roster (demo, sandbox, title: total 0) the whole unlocked pool is fair game.
var pattern: u32 = 0u;
let r_total = push.roster_split.z;
if r_total == 0u {
    let slot = min(u32(species_u * f32(max_pattern + 1u)), max_pattern);
    pattern = REVEAL[slot];
} else {
    let n_a = push.roster_split.x;
    let n_b = push.roster_split.y;
    let n_c = max(r_total - n_a - n_b, 1u);
    // Block + position within it, from the same species roll — so the whole
    // school-level mixing above (region / dominant / uniform) still drives it.
    var ri = 0u;
    if species_u < 0.60 {
        ri = min(u32(species_u * (1.0 / 0.60) * f32(n_a)), n_a - 1u);
    } else if species_u < 0.90 {
        ri = n_a + min(u32((species_u - 0.60) * (1.0 / 0.30) * f32(n_b)), n_b - 1u);
    } else {
        ri = n_a + n_b + min(u32((species_u - 0.90) * (1.0 / 0.10) * f32(n_c)), n_c - 1u);
    }
    let w = push.roster_packed[ri >> 4u][(ri >> 2u) & 3u];
    pattern = (w >> ((ri & 3u) * 8u)) & 0xFFu;
}
// Meatfish: rare variant of Marble (pat 29) — ~2% of marble whenever marble
// spawns at all (the demo's effective rule: it ran max_pattern=35 from the
// start, so meatfish was always in play; the old `max_pattern >= 33` extra
// gate kept it out of the MAIN game until late M3 — Mike: "add back meatfish").
if pattern == 29u {
    let meat_roll = init_hash11(fi * 51.29 + seed);
    if meat_roll < 0.02 { pattern = MEAT_PATTERN; }
}
// Fixed pattern override (sandbox specific-species spawn)
let has_fixed_pattern = push.init_fixed_pattern >= 0.0;
if has_fixed_pattern { pattern = u32(push.init_fixed_pattern); }

var out: Body;
// Spread the school out to its ON-SCREEN home at round start (same map the swim
// orbit uses, spread_home), keeping each fish's in-school offset. Without this the
// round opened with every school packed into a ~960u centre patch (area_scale caps
// at zoom 1) and only fanned out over the first second as the orbit pulled them to
// spread_home — so the round visibly started clustered. At low zoom (early game)
// spread_home is identity, so the demo opening is unchanged. school_center stays the
// raw world value (the orbit re-applies spread_home to it every frame).
let sc_spread = spread_home(sc);
let pos_spread = sc_spread + (pos - sc);
out.pos = pos_spread;
out.school_center = sc;
let base_pattern = pattern;
let type_hash = init_hash11(f32(base_pattern) * 19.31 + 0.73);
let fish_jitter = init_hash11(f32(id) * 91.7 + f32(base_pattern) * 7.3 + seed) - 0.5;
if tier == 4u {
    out.radius = 0.8 + type_hash * 0.35 + fish_jitter * 0.12;
} else if tier == 5u {
    out.radius = 7.0 + type_hash * 4.0 + fish_jitter * 1.0;
} else {
    // SPECIES size identity x SCHOOL age x individual jitter. The old flat
    // 2.0..4.0 gave every species nearly the same build; now a species is
    // committed to a size class (1.6x span: baitfish vs proper fish), each
    // school of it reads as juveniles or adults (0.85..1.2), and individuals
    // still vary. Total span ~1.4..5.3 — an ocean, not a print pattern.
    let species_size = 0.65 + type_hash * 1.05;
    let school_age = 0.85 + init_hash11(fs * 5.417 + seed) * 0.35;
    // MAIN-GAME FLOOR (push.fish_min_radius, fish.odin init push): the species x age
    // BASE is floored, jitter rides on top, so a floored school still varies
    // individual to individual instead of reading as a stamped row.
    let size_base = max(2.6 * species_size * school_age, push.fish_min_radius);
    out.radius = size_base * (1.0 + fish_jitter * 0.9 / 2.6);
}
// Compute trait flags and apply size/speed effects
let trait_flags = fish_trait_flags_gpu(pattern, body_id);
if (trait_flags & 2u) != 0u && push.fish_min_radius <= 0.0 { out.radius *= 0.6; }   // TINY (off under the main-game floor)
if (trait_flags & 4u) != 0u { out.radius *= 1.4; }   // CHONKY

// Open the round already swimming, at the exact velocity the cruise settles at —
// same per-school direction and heading tilt phys_finalize would pick, same
// size/tier-coupled speed. Seeded AFTER the radius so size_pace sees the real size.
let cruise_ang = fish_cruise_ang(fs);
let cruise_dir = fish_cruise_dir(fs);
out.vel = vec2f(cruise_dir * cos(cruise_ang), cruise_dir * sin(cruise_ang))
        * fish_cruise_speed(tier, fs, fi, out.radius);
if (trait_flags & 8u) != 0u { out.vel *= 1.8; }      // SPEEDY
out.pos_prev = pos_spread - out.vel * 0.016;

out.inv_mass = 1.0;
out.damage = 0.0;
out.pop_time = 0.0;
out.hit_time = 0.0;
out.spawn_time = push.time;
out.pattern = f32(pattern);
out.tier = f32(tier);
out.school = fs;
out.flags = trait_flags;
bodies[body_id] = out;
}

// PUSH_MODE_SCATTER — extracted from main switch.
fn phys_scatter(id: u32) {
if id >= push.count { return; }
let b = bodies[id];
if b.radius < 0.1 || b.pop_time > 0.0 { return; }
next_idx[id] = atomicExchange(&grid[fgrid_cell(b.pos)], id + 1u);
// Accumulate pos/vel into school grid (fixed-point atomic adds)
let sg_base = grid_cell(b.pos) * 5u;
atomicAdd(&school_grid[sg_base + 0u], i32(b.pos.x * SCHOOL_FP_SCALE));
atomicAdd(&school_grid[sg_base + 1u], i32(b.pos.y * SCHOOL_FP_SCALE));
atomicAdd(&school_grid[sg_base + 2u], i32(b.vel.x * SCHOOL_VEL_SCALE));
atomicAdd(&school_grid[sg_base + 3u], i32(b.vel.y * SCHOOL_VEL_SCALE));
atomicAdd(&school_grid[sg_base + 4u], 1);
}

// PUSH_MODE_COLLIDE — extracted from main switch.
fn phys_collide(id: u32) {
// Fish collision
if id >= push.count { return; }
var b = bodies[id];
if b.radius < 0.1 || b.pop_time > 0.0 { return; }
let rad_a = b.radius;

let cc_b = fcell_xy(b.pos);
let cx = cc_b.x;
let cy = cc_b.y;
var corr = vec2f(0.0);
var shock_n = vec2f(0.0);   // strongest closing contact this frame (SHOCK TRANSFER)
var shock_mag = 0.0;
var shock_hold = 0.0;   // 0..1: how much an active drone suction suppresses incoming shocks here
var contacts = 0.0;

// THE CONTACT SOLVER FOLLOWS THE CAMERA. Every number in here carries units — a
// resolve RATE, a slop LENGTH, a correction CEILING, a shock SPEED — and all of them
// were tuned at the opening camera. Nothing else in the ocean stayed still around
// them: fish swim at fish_zoom_k() times their old speed, and SCHOOL_POP_ZOOM makes a
// zoomed-out school hold zoom² times as many fish. So the same constants meet deeper
// per-frame penetration in far bigger crowds the further the camera pulls back, which
// is why one setting can't serve both ends (Mike 2026-07-29: 0.005 "zoomed is worse
// but zoomed in is better"). Each one below gets the scaling its own units call for.
// The one number that does NOT scale is FISH_CONTACT_SCALE — it is a dimensionless
// RATIO of the fish radius, so it already means the same thing at every zoom.
let solver_zk = fish_zoom_k();
// BIAS — a rate, and the one Mike A/B'd at both ends: 0.005 is his zoomed-in pick,
// 0.02 was the old flat value he preferred zoomed out. Ramp LINEARLY in the zoom
// ratio (not the sqrt the lengths use — penetration grows with both the closing
// speed AND the crowd size) and CAP at the old value, so the far camera lands exactly
// on the setting it already liked instead of overshooting past it into a hard shove.
// Reached by m3.3; the abyss holds there.
var dyn_bias = min(BAUMGARTE * max(push.zoom / 1.2, 1.0), BAUMGARTE_ZOOM_MAX);
// SLOP — a length. sqrt-scaled like every other world length out here, so the overlap
// it forgives stays the same size ON SCREEN rather than shrinking with the camera.
var dyn_slop = PENETRATION_SLOP * solver_zk;
// The suck/bot branches below ramp AWAY from these, so they need the zoom-scaled
// values as their starting point, not the raw constants.
let slop_base = dyn_slop;
let bias_base = dyn_bias;
if push.suck != 0.0 {
    let slop_sr = push.suck_radius * push.zoom * 1.15;   // matches the zoom-scaled suck reach in finalize
    let dist = length(b.pos - cursor_world_pos());
    if dist < slop_sr {
        let suck_factor = smoothstep(slop_sr, slop_sr * 0.125, dist);
        dyn_slop = min(dyn_slop, mix(slop_base, 0.0, suck_factor));
        dyn_bias = max(dyn_bias, mix(bias_base, 0.1, suck_factor));
    }
}

// Tighter packing near triggered bots
if push.bot_count > 0.0 {
    // M4 CALM part 3 (Mike 2026-08-21, "still happening"): this pop-gather
    // tightens packing across 600*slop_zk (~1700 world units at abyss zoom)
    // for 1.2s after EVERY volley, and phys_finalize turns those position
    // corrections straight into velocity — which the SHOCK TRANSFER cascade
    // then carries school-wide. At the abyss volley rate that is a permanent
    // ocean-wide twitch. Third of the strength there; M1-M3 untouched.
    let m4_pack = select(1.0, 0.0, push.milestone >= 3.95);
    for (var j = 0u; j < BOT_COUNT; j++) {
        let bot = bot_buf[j];
        // A FEEDING WHIRLPOOL OWNS ITS FISH too (2026-09-01, same day as the drone
        // suction hold: "the fan in m3.3 and m3.4 dont feel like they do anything when
        // lots of shit going on"). Bots 0..blackhole_on are the holes; bot.damage is
        // the eased fan/reactor gate (the pull's own spin factor). Inside the grip,
        // fish falling in at 9-30k pull were shocking the gathered pack back OUT the
        // moment the cascade went live — so no hand-offs there while the hole feeds,
        // fading to full ripple at the reach's edge. A sleeping hole (spin <= 0.2)
        // holds nothing, matching the pull's own gate.
        if j < u32(push.blackhole_on) && bot.damage > 0.2 {
            let hd = length(b.pos - bot.pos);
            let hold_h = smoothstep(push.blackhole_radius, push.blackhole_radius * 0.3, hd) * clamp(bot.damage, 0.0, 1.0);
            shock_hold = max(shock_hold, hold_h);
        }
        if bot.pop_time > 0.0 {
            let trigger_time = push.time - bot.pop_time;
            if trigger_time < 1.2 {
                let dist_to_bot = length(b.pos - bot.pos);
                if dist_to_bot < 600.0 {
                    // same zoom-scaled reach as the suction in phys_finalize
                    let slop_zk = sqrt(max(push.zoom / 1.2, 1.0));
                    let suck_factor = smoothstep(600.0 * slop_zk, 30.0, dist_to_bot) * (1.0 - trigger_time / 1.2) * m4_pack;
                    dyn_slop = min(dyn_slop, mix(slop_base, 0.0, suck_factor));
                    dyn_bias = max(dyn_bias, mix(bias_base, 0.15, suck_factor));
                    // THE SUCTION OWNS ITS FISH (2026-09-01, first day the shock cascade was
                    // live: "now pull not strong enough"). Fish hauled in at speed were shocking
                    // the ones already gathered at the drone back OUT — the ripple working
                    // against the pull. Inside an active suction window the gathered fish
                    // don't take hand-offs; the shock fades on the same curve the packing
                    // tightens on, so it is full strength again at the reach's edge.
                    shock_hold = max(shock_hold, suck_factor);
                }
            }
        }
    }
}

for (var dy: i32 = -1; dy <= 1; dy++) {
    let ny = cy + dy;
    if ny < 0 || ny >= i32(FGRID_SIZE) { continue; }
    for (var dx: i32 = -1; dx <= 1; dx++) {
        let nx = cx + dx;
        if nx < 0 || nx >= i32(FGRID_SIZE) { continue; }
        var jplus1 = atomicLoad(&grid[u32(ny) * FGRID_SIZE + u32(nx)]);
        for (var i = 0u; i < 16u && jplus1 != END_MARKER; i++) {
            let j = jplus1 - 1u;
            if j < BODY_CAP && j != id {
                let other = bodies[j];
                let delta = other.pos - b.pos;
                let d2 = dot(delta, delta);
                // Rest distance, not just touching — see FISH_CONTACT_SCALE. Spacing
                // lives here so BAUMGARTE can stay low enough to stay smooth.
                let md = (rad_a + other.radius) * FISH_CONTACT_SCALE;

                if d2 < md * md && d2 > 0.0001 {
                    let d = sqrt(d2);
                    let pen = max(md - d - dyn_slop, 0.0);
                    if pen > 0.0 {
                        let n = delta / d;
                        let total_inv = b.inv_mass + other.inv_mass;
                        let my_share = select(0.5, b.inv_mass / total_inv, total_inv > 0.0001);
                        let sep = pen * dyn_bias * my_share;
                        corr -= n * sep;
                        // SHOCK TRANSFER — the cascade. Overlap alone can only travel
                        // as fast as the position correction, and making THAT big is
                        // what reads as jerky (phys_finalize turns the jump straight
                        // into velocity). So carry a fast contact as MOMENTUM instead:
                        // take the closing speed along the normal and hand a share of
                        // it to this fish as velocity, which the integrator spends
                        // smoothly over the following frames — and which then closes on
                        // ITS neighbours, so the wave walks outward one rank per frame
                        // with nothing ever teleporting.
                        // Gated on SHOCK_SPEED so ordinary schooling never triggers it:
                        // podmates close at a few units/s, a blasted fish arrives at
                        // hundreds. Strongest contact only, NEVER the sum — summing 100+
                        // contacts multiplies the push (same reason the creature wake
                        // takes only its strongest sub-circle).
                        // ...and the threshold is a SPEED, so it has to ride the same
                        // fish_zoom_k() the cruise does or ordinary schooling starts
                        // tripping it as the camera pulls back: at m3.3 a 20-70 u/s
                        // cruise is really 40-140, so two schools crossing head on close
                        // at ~280 and clear a flat 200 — every routine crossing firing
                        // the blast cascade, which is the ocean-wide twitch. Scaled, the
                        // gate keeps meaning "faster than anything that swims".
                        contacts += 1.0;
                        let shock_gate = SHOCK_SPEED * solver_zk;
                        let closing = -dot(other.vel - b.vel, n);
                        // RECEIVER ONLY (2026-09-01, first live frame of the cascade: "better but now
                        // they dont fly at all"): closing is symmetric, so the BLASTED fish took the
                        // same shock from every fish it hit and braked dead on first contact. The
                        // one moving INTO the contact faster keeps its speed; only the fish being
                        // run into takes the hand-off — that is what makes a wave walk outward
                        // ahead of the flier instead of the flier stopping at rank one.
                        let approach_other = -dot(other.vel, n);   // other's speed toward me
                        let approach_me    =  dot(b.vel, n);       // my speed toward other
                        if closing > shock_gate && approach_other > approach_me {
                            // Propagation ON below m4.0 (SHOCK_GATE_KEEP_EARLY), OFF at M4 —
                            // see shared.wgsl. push.milestone is 4.0 outside the main game.
                            let gate_keep = select(SHOCK_GATE_KEEP, SHOCK_GATE_KEEP_EARLY, push.milestone < 3.95);
                            let mag = (closing - shock_gate * gate_keep) * my_share;
                            if mag > shock_mag { shock_mag = mag; shock_n = n; }
                        }
                    }
                }
            }
            jplus1 = next_idx[j];
        }
    }
}

// (Fish↔bot is the bigbody solver now — bots are tagged bigbodies in the loop below.)

// SMOOTHING ceiling on the one-frame position correction — this is what keeps fish
// from juddering, because phys_finalize turns the position delta straight back into
// velocity and an oversized correction becomes a velocity SPIKE. Keep it TIGHT: it no
// longer has to carry explosions, since SHOCK TRANSFER above moves that energy as
// momentum instead. Raising this to widen a blast's reach was tried and it just made
// the schools jerky. Not a perf saving either — it runs after the neighbour walk, and
// the only bound that matters for cost is the 16-per-cell cap there.
// SOFTEN BY CROWD SIZE — this is what stops a CLUMP juddering. The per-cell list is
// built with atomicExchange (phys_scatter), so its order depends on thread scheduling
// and is DIFFERENT EVERY FRAME, while the walk above reads only the first 16 per cell.
// Past 16 in a cell — i.e. exactly a clump — a fish therefore sees a random subset of
// its neighbours each frame, and a raw SUM over that subset jumps around in magnitude
// and direction frame to frame. (Much rarer since the contact grid stopped stretching
// with the camera — a cell is 5 world units at EVERY zoom now, so past-zoom-4 play no
// longer hands this cap 5x the fish it was tuned for. It still bites inside a real
// bait ball, which is what it is for.) Dividing by sqrt(contacts) shrinks that noise
// (the estimator stops scaling with how many happened to be visible) and, as a bonus,
// makes dense packs SQUISHY: a fish with one neighbour still gets the full push, a fish
// buried in a crowd settles for less and stays nestled instead of being juggled.
if contacts > 1.0 { corr /= sqrt(contacts); }
// ...and the ceiling is a LENGTH: a flat 1.5 world units is a sixth as much SCREEN
// movement at m3.3 as it is at the opening camera, so zoomed out it stops being a
// safety rail and becomes the binding constraint — every correction pinned at the
// same magnitude, re-aimed each frame by the reshuffled neighbour subset, which is
// jitter in its purest form. sqrt-scaled it keeps a constant on-screen budget.
let corr_max = 1.5 * solver_zk;
let corr_len = length(corr);
if corr_len > corr_max { corr = normalize(corr) * corr_max; }
b.pos += corr;
// Spend the shock as velocity, so it accelerates smoothly and keeps travelling.
// ...and hand it to pos_prev TOO (2026-09-01): phys_finalize rebuilds vel from
// (pos - pos_prev), so a velocity written here alone was discarded the same substep —
// the cascade never reached frame two, on ANY gate setting, which is why a blasted fish
// slid through its neighbours untouched (Mike: "fish go flying without interacting",
// "should be like a ripple going out of fish physics"). Backing pos_prev up by the
// shock's one-step travel makes finalize derive the same velocity the line above set.
if shock_mag > 0.0 {
    let shock_v = shock_n * (shock_mag * SHOCK_TRANSFER * (1.0 - shock_hold));
    b.vel -= shock_v;
    b.pos_prev += shock_v * push.delta;
}

// Fish vs everything: ONE loop over the creature buffer. Bot/ship obstacle
// proxies (kind >= 30) stay plain circles — they ARE circles. Creatures use
// their compound sub-circle hitbox (CSUB, shared.wgsl) with a per-fish FUZZED
// contact radius (spatial + temporal wobble) so the boundary never reads as
// clean geometric circles.
var creature_hit = false;
// OBSTACLE PROXIES (kind >= 30): bots and ship hulls. Their own loop because they are
// deliberately absent from the creature grid (see BIGBODY_OBSTACLES). Only the leading
// obstacle_n slots are ever filled (bigbody_write_obstacles) — the rest are zeroed and
// were dying on the alive test below, so stopping early is the same collision.
let obstacle_n = min(u32(push.obstacle_n), BIGBODY_OBSTACLES);
for (var ci = 0u; ci < obstacle_n; ci++) {
    let cc = bigbodies[ci];
    if cc.alive < 0.5 || cc.damage >= 1.0 { continue; }   // mid-slurp bodies don't push fish
    if cc.kind >= 30.0 {
        let cr = cc.radius;
        let cdiff = b.pos - cc.pos;
        let cdist = length(cdiff);
        let pen = (cr + b.radius) - cdist;
        if pen > 0.0 && cdist > 0.001 {
            let cn = cdiff / cdist;
            b.pos += cn * min(pen, CREATURE_MAX_SNAP);
            let v_dot_n = dot(b.vel, cn);
            if v_dot_n < 0.0 { b.vel -= cn * v_dot_n; }
            creature_hit = true;
        }
        continue;
    }
}
// CREATURES: read this fish's own cell's short list instead of all MAX_BIGBODY. This is
// the same grid phys_finalize already uses (built by phys_bigbody, cleared by
// phys_integrate — dispatch order INTEGRATE, BIGBODY, SCATTER, COLLIDE, so it is fresh).
// It was ported here 2026-08-16: phys_collide was the ONE per-fish path still brute-
// forcing 192 slots, which measured 20ms of a 118ms frame on an Intel iGPU at m4.3
// (69,420 fish x 192 slots x up to 4 substeps), while ~30 of those slots were alive.
// COVERAGE: the builder registers each creature into every cell within
// (r*2.4 + 110)*cg_clear, and the contact reach below is r*2.4 + b.radius + 40 with fish
// radii well under 70 — so the grid is a strict superset of what this loop needs.
let cg_c  = cg_cell(b.pos) * CG_REC;
let cg_cn = min(atomicLoad(&creature_grid[cg_c]), CG_STRIDE);
for (var ii = 0u; ii < cg_cn; ii++) {
    let ci = atomicLoad(&creature_grid[cg_c + 1u + ii]);
    let cc = bigbodies[ci];
    if cc.alive < 0.5 || cc.damage >= 1.0 || cc.kind >= 30.0 { continue; }
    // Broad phase: skip creatures whose whole compound shape is out of reach.
    let cdiff0 = b.pos - cc.pos;
    let broad = cc.radius * 2.4 + b.radius + 40.0;
    if dot(cdiff0, cdiff0) > broad * broad { continue; }
    let kk = u32(clamp(cc.kind, 0.0, 15.0));
    let off0 = CSUB_OFF[kk];
    let cnt = CSUB_CNT[kk];
    // Resolve against the DEEPEST-penetrating sub-circle only — the circles
    // overlap heavily inside a body (especially the whale), and resolving each
    // in sequence ping-pongs the fish between boundaries.
    // Per-FISH fuzz: each fish carries its OWN contact-radius offset (hash of
    // its index) plus a slow personal drift — incoherent across the school, so
    // the boundary is a diffuse band instead of a scalloped sine wave.
    let fz = 0.78 + 0.4 * init_hash11(f32(id) * 0.731) + 0.08 * sin(push.time * 1.3 + f32(id) * 2.7);
    var best_pen = 0.0;
    var best_n = vec2f(0.0);
    var best_vel = vec2f(0.0);
    for (var sj = 0u; sj < cnt; sj++) {
        let sc = csub_world_anim(cc.pos, cc.angle, cc.size, kk, cc.dart_t, push.time, CSUB[off0 + sj]);
        let cdiff = b.pos - sc.pos;
        let cdist = length(cdiff);
        let pen = (sc.r * fz + b.radius) - cdist;
        if pen > best_pen && cdist > 0.001 {
            best_pen = pen;
            best_n = cdiff / cdist;
            best_vel = sc.vel;
        }
    }
    if best_pen > 0.0 {
        b.pos += best_n * min(best_pen, CREATURE_MAX_SNAP);
        let v_dot_n = dot(b.vel, best_n);
        if v_dot_n < 0.0 { b.vel -= best_n * v_dot_n; }
        // The sweeping tail carries the fish with it.
        b.vel += best_vel * 0.5;
        creature_hit = true;
    }
}
if creature_hit {
    let dt_eff = max(push.delta, 0.0001);
    b.pos_prev = b.pos - b.vel * (dt_eff / 0.98);
}

bodies[id] = b;
}

// PUSH_MODE_FINALIZE — extracted from main switch.
fn phys_finalize(id: u32) {
let cursor_world = cursor_world_pos();
let dt = push.delta;
let t = push.time;
// half_size_world is the world-space half-extent matching the cursor's pixel
// footprint exactly. Derivation: 1 world unit projects to screen.y / (2 * 160 *
// zoom) pixels, so damage_radius (px) * 160 * zoom / screen.y (world) projects
// back to damage_radius / 2 = cursor_half_size pixels — which is what
// cursor.wgsl draws as the bracket half-span and the ring base radius. Use
// this directly for the collect zone so it's literally the rendered cursor.
let half_size_world = push.damage_radius / push.screen.y * 160.0 * push.zoom;
let cursor_hit_world = half_size_world;


// --- Fish section ---
if id >= push.count { return; }
var b = bodies[id];
if b.radius < 0.1 { return; }

// ── PER-FRAME FLAG CLEARS — FIRST, BEFORE ANY EARLY RETURN ────────────────────────
// All four are POSITION-KEYED: each says "this fish is standing in something RIGHT NOW",
// and each is re-stamped later in this pass if it still is.
//   bit 20     LIVE WIRE      crossing an eel wire
//   bit 21     LURE DAZZLE    standing in an angler light
//   bits 9-13  ABYSS LIGHT    proximity to the nearest whirlpool
//   bits 22-25 MACHINE LIGHT  proximity to a firing drone / its beams
// They used to be cleared HALFWAY DOWN the pass, which is a bug by construction: finalize
// has early returns above that point — respawn-teleport, dead-fish drift, stray cleanup —
// so a fish taking any of those paths kept last frame's stamp, describing a place it is no
// longer in. The respawn case is the loud one: a fish collected by a whirlpool carries a
// MAXED abyss-light level to wherever it re-enters the world, landing anywhere on screen
// still stamped "inside the hole" (Mike 2026-08-01: red sparkles "across entire screen
// maybe not reset after respawn", then "i tink there might be generic bug here" — there
// was, and this is it). Invisible for as long as these bits only drove soft lighting
// lifts; obvious the moment proximity drove anything bright.
// Clearing at the TOP makes it structural rather than a list of patched exits: no return
// can skip a clear because there is nothing to skip past. Every SET of these bits happens
// later in the pass, so nothing is lost by clearing here. Pure bookkeeping — no extra
// per-fragment or per-fish work, just four ANDs moved earlier.
b.flags &= ~0x100000u;
b.flags &= ~0x200000u;
b.flags &= ~0x3E00u;
b.flags &= ~0x3C00000u;



// === FINALIZE (old style: simple velocity from position delta) ===
if b.pop_time <= 0.0 {
    b.vel = (b.pos - b.pos_prev) * (0.98 / max(dt, 0.0001));
}

// === SWIM ===
// Respawn dead fish — spawn at viewport edge so they swim in naturally
if b.pop_time > 0.0 {
    let dead_time = t - b.pop_time;
    let zoom_t = saturate((push.zoom - 0.7) / 0.3); // 0 below 0.7, 1 at 1.0+
    // DECORRELATE THE REFILL FROM THE CAPTURE. A flat delay makes every fish killed by
    // one volley re-enter on the same frame, so the streams arrive as a slab a fixed
    // beat after you capture — the inflow reads as a RESPONSE to the player instead of
    // as ocean traffic that was always running. The mean is unchanged (0.35 + ~0.55);
    // it's the SPREAD that does the work: one volley's worth of fish now trickles in
    // over a couple of seconds, so arrivals from successive captures overlap and there
    // is no longer a pulse to tie back to any one of them. Keyed on pop_time as well as
    // id so the same fish doesn't draw the same slot every death.
    // Spread in STEPS, not smoothly. A continuous per-fish delay decorrelates the
    // refill from the capture (which is the point) but it also stretches every school
    // into a thin line — the first fish back is a second and a half ahead of the last,
    // so they arrive as a trickle of singles and never look like a school. Quantising
    // to four arrival slots keeps the same spread while making each slot a CLUMP: the
    // batch still comes back over ~1.4s, but as four groups instead of a smear.
    let rs_slot = floor(hash11(f32(id) * 27.13 + b.pop_time * 5.9) * 4.0);
    var respawn_delay = mix(999.0, 0.15 + rs_slot * 0.4, zoom_t);
    let level_u = u32(push.level);
    let is_ring_cursor = push.cursor_style >= 1.0;
    let blackhole_active = push.blackhole_on > 0.0;
    if is_ring_cursor && level_u >= 4u && !blackhole_active {
        // Late-game ring cursor (blackhole off): small per-fish jitter so a
        // wiped school streams back in over ~a second instead of materializing
        // on a single frame — but quick, the screen should refill fast.
        let stagger = hash11(f32(id) * 73.91 + b.pop_time * 13.3) * 1.0;
        respawn_delay += stagger;
    } else {
        if level_u >= 4u { respawn_delay = min(respawn_delay, 0.5); }
    }
    // m3.2+ (torrent turret era, pre-abyss): turrets multiply the kill rate, so
    // the 1.2s+ wait (up to 2.2s with the ring-cursor stagger) leaves the screen
    // visibly thinned between refills. Cut the wait ~3x — the on-screen cluster
    // share + quiet grow-in already make each refill unobtrusive, so the faster
    // cycle doesn't read as churn. Scaling (not clamping) keeps the ring-cursor
    // stagger's stream-in shape, just compressed.
    // 0.35 → 0.15 (2026-08-30, Mike: "fish are getting killed MUCH faster at
    // this stage, so we need to make fish rush massivly in from sides"): at the
    // m3 kill rate the refill IS the spectacle — dead fish turn around fast so
    // the edge streams run thick and continuous instead of pulsing.
    // 0.15 → 0.4 (Mike 2026-09-02 "something with respawning ... feels weird, m2.4
    // feels good"): at 0.15 the refill was a permanent firehose — dead fish were
    // back in ~0.2s. 0.4 keeps the rush, halfway back toward m2.4's full wait.
    if push.milestone >= 3.15 && push.milestone < 3.95 { respawn_delay *= 0.4; }
    // At m4.0+ (abyss finale) a fish still has to stay gone long enough that
    // collecting READS as a dent rather than a refill in the same circle — but the
    // old flat 1.0s was a full second of empty ocean every time a volley cleared the
    // frame ("you wipe the whole screen then no fish"). 0.35s + a per-fish stagger
    // keeps the dent and streams the refill back in; with the off-screen reservoir
    // (FISH_FIELD_OVER) most of that refill now swims in from the edges instead of
    // materialising where it died.
    if push.milestone >= 3.95 {
        respawn_delay = 0.35 + hash11(f32(id) * 41.7 + b.pop_time * 9.1) * 0.25;
    }

    // NO REGEN (m4.0+ main game — push.fish_no_regen, NOT push.milestone, which is
    // pinned to 4.0 for the sandbox and every non-main mode). A fish the player CAUGHT
    // is gone for the dive: the abyss depletes as you fish it instead of recycling the
    // same population past the cursor. fish.wgsl already shrinks a popped body to
    // radius*0.001 within 0.3/POP_RATE seconds, so a retired fish is invisible without
    // any new render path; the early return below also stops it costing the dead-drift
    // work, and phys_scatter/live_density have never counted dead bodies.
    // Strays (FISH_FLAG_RESPAWNS) are exempt — see there.
    let no_regen = push.fish_no_regen > 0.5 && (b.flags & FISH_FLAG_RESPAWNS) == 0u;
    if no_regen && dead_time > respawn_delay { return; }

    if dead_time > respawn_delay {
        let aspect = push.screen.x / push.screen.y;
        let vz = 160.0 * push.zoom;
        let drift = vec2f(push.lab_scroll_x, push.lab_scroll_y);
        let view_center = center() - drift;
        let half_w = aspect * vz;
        let half_h = vz;

        // m3 FAN RESPAWN — which SPINNING hole ate this fish, if any. Only a fish that
        // died inside a powered whirlpool's reach takes the vortex branch below; a
        // laser kill on the other side of the frame keeps the edge rush-in even with
        // the fan held. (b.pos is where it died: the dead drift is slow.)
        var m3_hole = -1;
        var m3_hole_d = 1e9;
        if push.scene == 1.0 && push.milestone >= 3.25 && push.milestone < 3.95 {
            for (var hi = 0u; hi < u32(push.blackhole_on); hi++) {
                if bot_buf[hi].damage <= 0.2 { continue; }
                let d = length(bot_buf[hi].pos - b.pos);
                if d < m3_hole_d { m3_hole_d = d; m3_hole = i32(hi); }
            }
            if m3_hole_d > push.blackhole_radius * 1.6 { m3_hole = -1; }
        }
        var spawn_quiet = false;

        // 3.95 = the WHOLE abyss (m4.0+), was 4.15 (m4.2+). The early-abyss branch below
        // respawned each fish into its OWN school; under M4's KILL RATE that recycles the
        // entire population through a handful of tight school cores every second, and at
        // this camera those cores are sub-pixel — the frame turns into uniform white
        // STATIC, edge to edge (Mike 2026-07-29). m4.2+ never had it because it already
        // took this branch. Same fish count on both sides of the old threshold, which is
        // why it never looked like a density problem, and pinning every m4.2 game_var
        // onto m4.1 changes nothing — it is this branch, not tuning.
        //
        // REPRODUCING THIS NEEDS BOTH: ~2560x1600 AND sustained fire (force every
        // rt.bot_fill[i]=1 + rt.bot_pop_time[i] each frame). A frozen round shows only the
        // INITIAL spawn layout, where the two branches look nearly identical — this exact
        // fix was verified against a frozen 960x540 run once and both the bug and the fix
        // were invisible. Kill throughput is the whole mechanism; test with it or not at all.
        if push.milestone >= 3.95 {
            // DEEP ABYSS (m4.0+): respawn EVERYWHERE — each fish lands at a uniformly
            // random spot across the whole visible viewport, immediately, so the doubled
            // swarm fills the screen instead of leaving a box/void left by the insane
            // lasers / whirlpool clearing huge swaths at max zoom. (Was m5.0+; re-homed
            // to the back half of the merged M4. The early abyss m4.0-4.1 keeps the
            // coherent school respawn below so collecting reads as depleting a school,
            // not reshuffling, before the many-beam lasers come online.)
            // Re-homed at its new spot (inverse spread_home map) so it STAYS there and
            // the stored centre stays in the world box for zoom-in.
            // Uses the INTEGER bit-mix hash on `id` (a sin-hash of f32(id)~277k loses
            // precision → corner pile; fract(id*k) is a lattice → visible grid).
            // Keyed on the DEATH TIME as well as the id: an id-only key gives each fish
            // one fixed viewport spot for the whole round, so a draining ocean converges
            // onto the same frozen speckle every refill.
            let h = init_mix_u32(id * 2654435761u + u32(b.pop_time * 1024.0));
            let rx = init_rand01_u32(h);
            let ry = init_rand01_u32(init_mix_u32(h ^ 0x9e3779b9u));
            // Sample across the frame AND a margin BEYOND it. Bounding the scatter to
            // the window (the old 0.95) means the population stops dead at the window
            // rectangle: fish everywhere inside, none outside, so the frame edge reads
            // as a hard SQUARE — obvious the moment the whirlpool clears the middle and
            // the rim is all that is left. Spawning past the edge lets fish swim IN and
            // leaves no boundary to see.
            let scatter_ext = vec2f(half_w, half_h) * SPAWN_OFF_FRAME;
            var spot = view_center + (vec2f(rx, ry) - 0.5) * 2.0 * scatter_ext;
            // Don't drop the fish straight back into the area an effect just cleared
            // (giant laser swath, blast, blackhole, cursor, …): if the random spot
            // landed near where it died (b.pos), shove it out past a clear radius so
            // the emptied area actually READS as cleared. Works for EVERY effect —
            // they all just set pop_time at the fish's death position.
            // ...EXCEPT for the whirlpool. A vortex is not a swath the player swept, it
            // is a stationary DRAIN that eats thousands of fish a second from one point,
            // and it sits where the player plays. Clearing a screen-fraction disc around
            // ITS mouth pumps its whole intake to the rim continuously — the same
            // outward pump RESPAWN_CLEAR_FRAC was cut to fix, just fed by the biggest
            // kill source in the abyss. Its intake carries FISH_FLAG_RESPAWNS (Mike's
            // whirlpool exemption from the no-regen rule), so the two are the same test:
            // hole intake gets NO death-clear, and the only thing it must avoid is the
            // hole's own COLLECT radius below — otherwise it is eaten again next frame
            // and the school just recirculates through the mouth.
            let from_hole = (b.flags & FISH_FLAG_RESPAWNS) != 0u && push.blackhole_on > 0.0;
            // m4.0+ MAIN GAME keeps the wide 0.85 disc; every sub below it and every
            // non-main mode keeps the 0.28 the 2026-08-27 pass cut it to. The whirlpool
            // exemption applies to BOTH — it is the fix that actually landed. See
            // RESPAWN_CLEAR_FRAC / RESPAWN_CLEAR_FRAC_M4 in shared.wgsl.
            let clear_frac = select(RESPAWN_CLEAR_FRAC, RESPAWN_CLEAR_FRAC_M4, push.fish_m4_legacy > 0.5);
            let clear_r = select(min(half_w, half_h) * clear_frac, 0.0, from_hole);   // big enough to clear a giant effect's footprint, small enough not to ban the playfield — see shared.wgsl
            // RE-ROLL a fresh spot; do NOT project the rejected one onto the clear
            // circle. THE BANDS: a whirlpool kills thousands of fish at ONE point, so
            // "shove it out along the death direction to exactly clear_r" put every one
            // of them on ONE circle of that radius — the bright arcs sweeping across the
            // frame, with the disc inside left empty. Fresh uniform taps keep the
            // scatter uniform; the disc is ~30% of the sampled box so two retries clear
            // it for ~97% of fish.
            //
            // ...AND LAND IN WATER THAT ALREADY HAS FISH IN IT. A uniform tap treats the
            // frame as empty space, so a fish is as likely to materialise alone in a
            // cleared swath as it is to join a school — which is the tell: refills appear
            // out of nothing in the gaps the player just made, instead of the schools
            // thickening back up. Score each candidate by live_density() (see there: one
            // read answers both "is this a school" and "was this just emptied", because
            // dead fish are not in that grid) and keep the BEST, not the first legal one.
            // BEST-OF-N, not a global search: a hard "go where it is densest" is a magnet —
            // every respawn in the frame converges on one blob and the rest of the ocean
            // drains. Four uniform taps keep the scatter uniform in shape and only BIAS it
            // toward occupied water, and the bias self-limits, since a spot stops being the
            // best one as soon as enough fish have landed on it.
            // ...but only for RESPAWN_DENSITY_BIAS of the refills. An unconditional
            // argmax over density is a one-way ratchet toward wherever the fish
            // already are, so water the player empties can never be picked again —
            // see RESPAWN_DENSITY_BIAS. The rest take the first legal uniform tap,
            // which is what actually refills a swept area.
            // ...on every sub below m4.0 and in every non-main mode. The m4.0+ main game
            // takes RESPAWN_DENSITY_BIAS_M4 (1.0), i.e. the unconditional argmax again —
            // the tap is [0,1) so the early-out below is simply never taken there.
            let dens_bias = select(RESPAWN_DENSITY_BIAS, RESPAWN_DENSITY_BIAS_M4, push.fish_m4_legacy > 0.5);
            let seek_dense = init_rand01_u32(init_mix_u32(h + 0x2545f491u)) < dens_bias;
            var best_score = -1.0;
            var best_spot = spot;
            for (var tap = 0u; tap < 4u; tap++) {
                if tap > 0u {
                    let ht = init_mix_u32(h + tap * 0x9e3779b9u);
                    let tx = init_rand01_u32(ht);
                    let ty = init_rand01_u32(init_mix_u32(ht ^ 0x85ebca6bu));
                    spot = view_center + (vec2f(tx, ty) - 0.5) * 2.0 * scatter_ext;
                }
                if length(spot - b.pos) < clear_r { continue; }   // still never back into your own kill zone
                // Never straight back down the throat. The MOUTH (blackhole_collect),
                // not the pull radius: the pull reaches most of the frame at m4, so
                // rejecting on it would ban the playfield all over again, while being
                // inside the pull is just "swimming in a current", which is the read.
                if from_hole && bh_mouth_hit(spot) { continue; }
                if !seek_dense { best_score = 0.0; best_spot = spot; break; }
                let score = live_density(spot);
                if score > best_score { best_score = score; best_spot = spot; }
            }
            spot = best_spot;
            if best_score < 0.0 {
                // Leftovers: a RANDOM bearing at a randomised distance past the clear
                // radius, so the fallback is a diffuse halo rather than a shell.
                let hf = init_mix_u32(h + 0x7feb352du);
                let ang_f = init_rand01_u32(hf) * TAU;
                let rad_f = clear_r * (1.0 + init_rand01_u32(init_mix_u32(hf ^ 0xc2b2ae35u)) * 0.6);
                spot = clamp(b.pos + vec2f(cos(ang_f), sin(ang_f)) * rad_f,
                             view_center - scatter_ext, view_center + scatter_ext);
            }
            // Inverse of spread_home — must match it, INCLUDING the sandbox pin, or a
            // re-home divides by a factor spread_home will not multiply back.
            let mul = max(vec2f(half_w, half_h) * spread_over() / home_box_half(), vec2f(1.0));
            b.school_center = vec2f(BOUNDS * 0.5) + (spot - vec2f(BOUNDS * 0.5)) / mul;
            b.pos = spot;
            b.pos_prev = spot;
            let va = init_rand01_u32(init_mix_u32(h + 0x68e31da4u)) * TAU;
            b.vel = vec2f(cos(va), sin(va)) * 30.0 * fish_zoom_k();
        } else if push.milestone >= 3.95 {
            // EARLY ABYSS (m4.0-4.1): respawn the fish back into ITS OWN school, on-screen,
            // after the ~1s delay. The school keeps its shape and the screen stays full
            // at M4's high zoom, with NO random teleport-scatter (that's the deep abyss
            // m4.2+ above) and NO off-screen edge-entry (the normal path's sin-hash
            // corner-piles at high fish IDs → the bottom-left pile). school_center is left
            // untouched so the school stays where the round placed it; INTEGER hash avoids the pile.
            let sc4 = spread_home(b.school_center);
            let h4 = init_mix_u32(id * 2654435761u + u32(b.pop_time * 1024.0));
            // Don't respawn a fish back INSIDE the blackhole's pull radius. The vortex (bot 0)
            // eats fish at its centre; if their school sits in its grip they respawn in-range and
            // get re-pulled in every beat, packing the central spatial-hash cells tighter and
            // tighter over the round → phys_scatter atomic contention climbs → fine first half,
            // laggy second half, so the trapped school has to drain instead of recirculating.
            // RE-ROLL to get out, do NOT project onto the pull circle: projecting put every
            // fish of a gripped school at exactly blackhole_radius*1.1 from the hole, i.e. all
            // on ONE circle — THE BANDS (arcs of packed fish curving round each whirlpool,
            // worst late in a round when the ocean is thin). Tap 0 keeps the "respawn into
            // your own school" reading; the retries scatter across the viewport, which is
            // where a school sitting inside the grip has to go anyway.
            var spot4 = vec2f(0.0);
            let ext4 = vec2f(half_w, half_h) * SPAWN_OFF_FRAME;
            for (var tap = 0u; tap < 3u; tap++) {
                let ht4 = init_mix_u32(h4 + tap * 0x9e3779b9u);
                let u4 = init_rand01_u32(ht4);
                let v4 = init_rand01_u32(init_mix_u32(ht4 ^ 0x85ebca6bu));
                if tap == 0u {
                    spot4 = sc4 + vec2f(cos(u4 * TAU), sin(u4 * TAU)) * (40.0 + v4 * 220.0);
                } else {
                    spot4 = view_center + (vec2f(u4, v4) - 0.5) * 2.0 * ext4;
                }
                var gripped = false;
                for (var rbh = 0u; rbh < u32(push.blackhole_on); rbh++) {
                    if length(spot4 - bot_buf[rbh].pos) < push.blackhole_radius * 1.1 { gripped = true; }
                }
                // "Back into its own school" is only a school while the school still EXISTS.
                // Once a volley has wiped it the spot is open water, and the fish pops into
                // being alone in the hole the player just made. One density read (see
                // live_density) sends those to the viewport taps instead; a school that is
                // merely thinned still reads > 0 and keeps the intended behaviour.
                let empty = tap == 0u && live_density(spot4) < 1.0;
                if !gripped && !empty { break; }
            }
            // Still gripped after the retries (a hole big enough to swallow most of the
            // frame): random bearing at a randomised distance past the pull radius, so the
            // last resort is a diffuse halo rather than a shell.
            for (var rbh = 0u; rbh < u32(push.blackhole_on); rbh++) {
                let clear_bh = push.blackhole_radius * 1.1;
                if length(spot4 - bot_buf[rbh].pos) < clear_bh {
                    let hb = init_mix_u32(h4 + rbh * 0x165667b1u + 0x7feb352du);
                    let ab = init_rand01_u32(hb) * TAU;
                    let rb = clear_bh * (1.0 + init_rand01_u32(init_mix_u32(hb ^ 0xc2b2ae35u)) * 0.5);
                    spot4 = bot_buf[rbh].pos + vec2f(cos(ab), sin(ab)) * rb;
                }
            }
            b.pos = spot4;
            b.pos_prev = spot4;
            let va4 = init_rand01_u32(init_mix_u32(h4 + 0x68e31da4u)) * TAU;
            b.vel = vec2f(cos(va4), sin(va4)) * 30.0 * fish_zoom_k();
        } else if push.blackhole_on > 0.0 && !(push.scene == 1.0 && push.milestone >= 3.15 && m3_hole < 0) {
            // Blackhole mode: the DEMO'S RESPAWN TRICK — a fish the vortex ate comes
            // straight back to be eaten again, so the whirlpool never runs dry.
            // m3.3/m3.4 TAKE IT WHILE THE FAN IS ON (Mike 2026-09-02 "for m3.3 and m3.4
            // do respawn trick from demo branch, it should feel crazy to suck in
            // always", then "only for fan ... there should be fish rushing in from
            // edges like before"): the m3 ocean enters here only for a fish that died
            // inside a SPINNING hole's reach (m3_hole above); every other m3 death, fan
            // on or off, keeps the edge rush-in below. bot.damage is the eased fan gate
            // (the same > 0.2 spin test the pull uses), so the switch flips with the
            // whirlpools and nothing lands in a hole that has just gone to sleep.
            // Sandbox/demo holes (other scenes) keep the school-centre form; m4.0+
            // never reaches here.
            if m3_hole >= 0 {
                // HIDDEN (Mike 2026-09-02 "try to hide whirlpool respawn better, it's
                // obvious what it's doing"): the demo form put the fish back ON its
                // school centre, i.e. right in the hole's mouth, growing in from zero
                // over 0.45s under the brightest light in the frame — a fish visibly
                // materialising where one just vanished, on repeat. Three things hide
                // it: (1) it re-enters on the RIM of the reach (0.75-1.05 radius, random
                // bearing), where the grip is weakest and the abyss light (bits 9-13,
                // proportional to 1 - d/r) is under a quarter — the dim outer band the
                // eye reads as "fish being drawn in", not the mouth; (2) it is already
                // MOVING inward at cruise speed, so its first frames look like the pull
                // taking hold, and the spin then does the rest; (3) NO grow-in and no
                // white flash — spawn_quiet zeroes spawn_time below, so it appears at
                // full size in a crowd of fish doing exactly the same thing. Random
                // radius band, never a fixed ring: one circle is THE BANDS (see the m4
                // branch above). Bodies eaten per second are unchanged — this moves
                // WHERE they come back, not how fast.
                let hp = bot_buf[m3_hole].pos;
                let hr = init_mix_u32(id * 2654435761u + u32(b.pop_time * 1024.0) + 0x3c6ef372u);
                let ang = init_rand01_u32(hr) * TAU;
                let band = 0.75 + init_rand01_u32(init_mix_u32(hr ^ 0x85ebca6bu)) * 0.30;
                var pos = hp + vec2f(cos(ang), sin(ang)) * push.blackhole_radius * band;
                pos = clamp(pos, vec2f(b.radius + 1.0), vec2f(BOUNDS - b.radius - 1.0));
                b.pos = pos;
                b.pos_prev = pos;
                let inward = hp - pos;
                b.vel = inward / max(length(inward), 1.0) * 45.0 * fish_zoom_k();
                spawn_quiet = true;
            } else {
                // Sandbox/demo: spawn at school center (on-screen). [morning behaviour]
                let sc = b.school_center;
                let spawn_seed = t + f32(id) * 13.7;
                let off = (hash21(vec2f(spawn_seed * 17.89, spawn_seed * 41.23)) - 0.5) * 30.0;
                var pos = sc + off;
                pos = clamp(pos, vec2f(b.radius + 1.0), vec2f(BOUNDS - b.radius - 1.0));
                b.pos = pos;
                b.pos_prev = pos;
                b.vel = vec2f(0.0);
            }
        } else {
            // Normal mode [morning behaviour]: respawns enter from the viewport edges
            // in school groups; zoomed far out (5→7) they instead form a new cluster
            // at a random viewport spot, shared per (school, window), re-homed there.
            let margin = 40.0;
            let ss = f32(u32(b.school));
            // Keyed on WHEN THE FISH DIED, not when it happens to respawn. The entry
            // point is shared per (school, wave), so with an arrival-time key the
            // refill stagger — which deliberately spreads one volley's fish across a
            // second or more — walks them over the 1.5s wave boundary and hands the
            // second half a different edge entirely. The school arrives as scattered
            // singles instead of as a school. Death time is the same for everything a
            // volley killed, so its fish all still enter at one point; they just enter
            // over a stretch of time, which is the stream we wanted.
            let wave = floor(b.pop_time / 1.5);
            let gseed = ss * 57.31 + wave * 11.93;
            let edge_pick = u32(hash11(gseed * 17.13) * 4.0) % 4u;
            // Full edge, CORNER TO CORNER. This was 1.2 (±0.6 of the half-extent), which
            // confined every stream to the middle 60% of its edge — the four corners never
            // received one and the entry pattern read as a plus-sign. ±1.0 reaches the
            // corner exactly; the extra 0.15 lets a stream start just past it, so the
            // corners are covered by BOTH of the edges that meet there instead of being a
            // seam that each edge only just touches.
            let along_t = (hash11(gseed * 29.41) - 0.5) * 2.3;
            // Entry speed is a MULTIPLE OF THIS FISH'S OWN CRUISE, not an absolute
            // number. The old (90..150) * fish_zoom_k() was set when the ocean sat at
            // low zoom; by m3.3 the camera is pulled back far enough that it lands at
            // 200-340 u/s against a ~57 u/s cruise, so entrants tear across a field of
            // fish that are ambling — the streams read as projectiles rather than as
            // schools arriving. Pinning the RATIO keeps "fast in from the sides" at
            // every zoom, since cruise already carries the fish_zoom_k scaling.
            let cruise_e = fish_cruise_speed(u32(b.tier), ss, f32(id), b.radius);
            // m3.2+ streams RUSH (2026-08-30, three rounds of Mike the same hour:
            // "i play for a bit and just gets sparse" → 2.6x, "not rushing in at
            // all like m2.4, edges are calm" → 4.0x, then the final word: "the
            // fish jus need to finn in from edges extremely fast"): the 2.0x-cruise
            // ratio was pinned when the complaint was streams reading as
            // projectiles, but the m3 aesthetic has flipped since — the refill
            // torrent IS the show. 9.0x ("faster" — Mike, one word, after 7.0x)
            // crosses the capped m3 views in ~1.1s (~840 u/s against a ~900-unit
            // half-view at m3.3) — the practical ceiling before entrants read as
            // teleport streaks. M1/M2 and m3.0/m3.1 keep the blessed 2.0x.
            // 9 → 4 (Mike 2026-09-02, with the delay above): 9x cruise read as fish
            // rocketing in; 4x is still an obvious rush against m2.4's 2x.
            let stream_k = select(2.0, 4.0, push.milestone >= 3.15);
            let school_speed = cruise_e * (stream_k + hash11(gseed * 43.77) * 0.8);
            let fj = hash21(vec2f(f32(id) * 7.31 + ss, b.pop_time * 3.7));
            let side_off = (fj.x - 0.5) * 90.0;
            let back_off = fj.y * 140.0;
            let speed = school_speed * (0.9 + hash11(f32(id) * 47.89) * 0.2);
            var pos: vec2f;
            var vel: vec2f;
            // A stream entering at a corner has to angle INWARD or it just grazes the
            // frame it was meant to enter — a fish arriving at the top-left of the left
            // edge travelling straight right only ever traverses the top border. The
            // cross-component scales with how far along the edge the entry sits, so
            // mid-edge streams still run straight in and only the corner ones come in
            // diagonally, which is also what a school rounding a corner looks like.
            // REFILL THE CLEARING (Mike 2026-09-02, m3.3 FULL at 100k real bodies: "it's
            // thin, but a way to make respawning from edges better?"): the stream used
            // to enter from a per-wave RANDOM edge at a random point and swim straight
            // across — the thin spots are the kill zones, and the refill only reached
            // them by luck. From m3.2 (same gate as the fast refill) a dead fish comes
            // back through the edge NEAREST where it died, at that edge's matching
            // coordinate, and is steered AT its death spot below, so the edge streams
            // converge on whatever the turrets/hole/cursor just carved out. 30% keep
            // the random edge so every side stays alive. b.pos is still the death
            // position here (nothing has overwritten it yet). m2.x untouched.
            let death = b.pos;
            var e_pick = edge_pick;
            var a_t = along_t;
            let aim_death = push.milestone >= 3.15 && hash11(gseed * 61.7 + f32(id) * 0.013) < 0.7;
            if aim_death {
                let dn = (death - view_center) / vec2f(max(half_w, 1.0), max(half_h, 1.0));
                if abs(dn.x) > abs(dn.y) {
                    e_pick = select(0u, 1u, dn.x > 0.0);
                    a_t = clamp(dn.y, -1.0, 1.0);
                } else {
                    e_pick = select(2u, 3u, dn.y > 0.0);
                    a_t = clamp(dn.x, -1.0, 1.0);
                }
            }
            let corner_in = -a_t * speed * 0.55;
            // m3.2+ ONLY: floor the on-screen-cluster share at 0.85. The entry
            // MECHANICS from here on are byte-identical to m3.0/m3.1 (all four
            // edges, same speeds, entrants cross to their real school homes —
            // Mike: pre-m3.2 "the fish naturally swim in from all sides") —
            // the ONLY thing wrong at m3.2 was VOLUME: turrets multiply the
            // kill rate, so the same stream mechanic ran at several times the
            // density that reads natural. Fewer, identical streams; the rest
            // refill on-screen with the quiet grow-in.
            // How many refills appear as an on-screen cluster instead of swimming
            // in from a frame edge. The m3.2+ 0.85 FLOOR is now a CAP: it was there
            // because the entry streams ran at several times the density that reads
            // natural, but that was against a 180k population; at the corrected
            // density (init_ocean_fish) the same mechanic is ~3x thinner, and with
            // the reservoir there is finally somewhere for entrants to come FROM.
            // Half stream in from the sides, half fill in place, so a wiped screen
            // visibly repopulates instead of waiting on the respawn timer.
            // RAMP STARTS AT 3.0, not 5.0 (Mike 2026-08-29: m3.3 "feels sparse ...
            // not swimming fast enough to refill kills"). MEASURED: the ramp's old
            // start left school_share at EXACTLY 0.00 for m3.0-m3.3 and only lit up
            // at m3.4 (zoom 6.33) — so m3.3, at zoom 4.22, refilled ONE way: every
            // dead fish had to swim in from a frame edge ~1200 world units away at
            // ~130 u/s, i.e. ~9 seconds to reach the middle. Meanwhile the ship's
            // snare punches a kill disc 56% of the screen HEIGHT every other snare.
            // Holes opened far faster than the edge streams could walk them shut,
            // which is the sparseness — not the body count (m3.3 runs 67k bodies at
            // fan 3, 201k drawn). This is not a new behaviour: it is the half-and-half
            // refill the comment above already describes and m3.4 already had, closed
            // over the gap it never covered. m3.0/m3.1 (zoom 2.80) still evaluate to
            // 0.00 and keep the blessed pre-m3.2 "fish naturally swim in from all
            // sides" look byte-identical, as do M1/M2; m3.4 stays pinned at its 0.5
            // cap, and M4 never reaches this branch at all.
            // RAMP ANCHORED AT m3.0/m3.1's OWN CAMERA (2.80) AND STEEPER (2026-08-30,
            // Mike: "i play for a bit and just gets sparse ... m3.2 even" + "m2.4
            // never does[,] fish rush in"): the 3.0-start ramp left m3.2 (zoom 3.24)
            // at share 0.12 — the same coverage gap m3.3 sat in before 08-29, one
            // sub earlier. 88% of m3.2's refills walked in from a frame edge against
            // a turret+helm kill rate, so the middle drained over a round. Anchoring
            // at 2.80 keeps m3.0/m3.1 (and every M1/M2 camera below them) at EXACTLY
            // 0.00 — byte-identical — while m3.2 now hits the 0.5 cap like m3.3/m3.4:
            // half in place, half streaming in from the edges.
            var school_share = saturate((push.zoom - 2.8) * 1.2);
            // Cap 0.5 → 0.25 (2026-08-30, same directive as the delay cut above:
            // "rush massivly in from sides"): three quarters of the m3 refill
            // volume now arrives THROUGH the edge streams — the rush is the
            // show — and the quarter that fills in place keeps the middle from
            // reading dead between waves. The compressed respawn delay (0.15x)
            // is what keeps this from re-opening the old walk-in sparseness:
            // the streams are thick because the corpses turn around fast.
            if push.milestone >= 3.15 { school_share = min(school_share, 0.25); }
            // Decided per (SCHOOL, wave), not per fish. Rolling it per fish splits every
            // returning school down the middle — some of its fish materialise as a
            // cluster at a random anchor while the rest swim in from an edge hundreds of
            // units away, so nothing ever arrives as a school. (The per-fish form was
            // also feeding f32(id) into the sin-hash, which collapses past ~1e5 and made
            // the "random" split blocky rather than random.) One roll per batch means a
            // school either streams in together or fills in together — the share across
            // many schools still averages out the same.
            let is_cluster = hash11(gseed * 5.19) < school_share;
            if is_cluster {
                let ah = hash21(vec2f(gseed * 3.71, gseed * 9.13));
                // Same off-frame margin as the deep-abyss scatter — anchors bounded to
                // 0.85 of the window drew a rectangle of clusters inside the frame.
                let anchor = view_center + (ah - 0.5) * 2.0 * vec2f(half_w, half_h) * SPAWN_OFF_FRAME;
                let mul = max(vec2f(half_w, half_h) * spread_over() / home_box_half(), vec2f(1.0));
                b.school_center = vec2f(BOUNDS * 0.5) + (anchor - vec2f(BOUNDS * 0.5)) / mul;
                // m3.2+: sqrt = uniform-area disc (a plain lerp on radius
                // piles fish at the inner band → the "ring of fish" Mike
                // reported at m3.4). Pre-m3.2 keeps the original sampling.
                let ja = fj.x * TAU;
                let jr = select(60.0 + fj.y * 220.0, 280.0 * sqrt(fj.y), push.milestone >= 3.15);
                pos = anchor + vec2f(cos(ja), sin(ja)) * jr;
                let va = hash11(f32(id) * 91.3 + b.pop_time * 7.7) * TAU;
                vel = vec2f(cos(va), sin(va)) * (25.0 + fj.y * 30.0) * fish_zoom_k();
            // A stream entering at a corner has to angle INWARD or it just grazes the
            // frame it was meant to enter — a fish arriving at the top-left of the left
            // edge travelling straight right only ever traverses the top border. The
            // cross-component scales with how far along the edge the entry sits, so
            // mid-edge streams still run straight in and only the corner ones come in
            // diagonally, which is also what a school rounding a corner looks like.
            } else if e_pick == 0u {
                pos = vec2f(view_center.x - half_w - margin - back_off, view_center.y + a_t * half_h + side_off);
                vel = vec2f(speed, corner_in);
            } else if e_pick == 1u {
                pos = vec2f(view_center.x + half_w + margin + back_off, view_center.y + a_t * half_h + side_off);
                vel = vec2f(-speed, corner_in);
            } else if e_pick == 2u {
                pos = vec2f(view_center.x + a_t * half_w + side_off, view_center.y - half_h - margin - back_off);
                vel = vec2f(corner_in, speed);
            } else {
                pos = vec2f(view_center.x + a_t * half_w + side_off, view_center.y + half_h + margin + back_off);
                vel = vec2f(corner_in, -speed);
            }
            // ...and STEER AT THE CLEARING: heading straight for the death spot, at
            // the stream speed, so the school lands in the hole it left instead of
            // crossing the frame. Only the aimed share, only the edge (non-cluster) path.
            if aim_death && !is_cluster {
                let to_d = death - pos;
                let ld = length(to_d);
                if ld > 1.0 { vel = to_d / ld * speed; }
            }
            // (Entrant re-homing near the entry edge was TRIED and reverted —
            // every variant created a rectangular band where streams braked,
            // Mike's "square area". Entrants keep their real school home and
            // cross to it exactly like the natural-reading m3.0/m3.1 entries.)
            // m3.2+ STREAMS START INSIDE THE RIM (2026-08-30, the last step of the
            // "finn in from edges extremely fast" ladder — 9x speed alone still
            // spends the first beat off-screen): pull each edge entrant 0..18% of
            // the way toward the view centre (0.35 scaled back same day — Mike:
            // "scale this back a bit"), so the stream is already visible at the
            // rim the frame it exists without materialising deep inside the view.
            // Clusters (is_cluster) keep their own anchors; M1/M2 and m3.0/m3.1
            // keep the off-frame entry.
            // (The 18% inward shift toward view_center for m3.15+ non-cluster entrants
            // was removed 2026-09-02 — fish materialising part-way into the frame is
            // what made the refill read as "respawning", not "swimming in".)
            // Clamp to the world box expanded to the viewport (matches the
            // phys_integrate containment).
            // same off-frame band as the containment wall in phys_integrate
            let rm = max(vec2f(250.0), vec2f(half_w, half_h) * (SPAWN_OFF_FRAME - 1.0));
            let lo_r = min(vec2f(b.radius + 1.0), view_center - vec2f(half_w, half_h) - rm);
            let hi_r = max(vec2f(BOUNDS - b.radius - 1.0), view_center + vec2f(half_w, half_h) + rm);
            pos = clamp(pos, lo_r, hi_r);
            b.pos = pos;
            b.pos_prev = pos;
            b.vel = vel;
        }
        b.damage = 0.0;
        b.pop_time = 0.0;
        b.flags &= ~FISH_FLAG_RESPAWNS;   // one exemption per trip, never sticky
        // spawn_time marks the respawn moment — fish.wgsl flashes the body
        // white for ~0.3s so the player visibly registers the respawn. The
        // white flash is gated off in fish.wgsl when blackhole is active so
        // the on-screen recycle still reads quietly.
        // spawn_quiet: the hidden m3 vortex re-entry above appears at full size, no
        // grow-in, no flash (both key off spawn_time > 0 in fish.wgsl).
        b.spawn_time = select(t, 0.0, spawn_quiet);
        b.hit_time = 0.0;
        bodies[id] = b;
        return;
    }

    // Dead fish swim away from school center
    var away = b.pos - b.school_center;
    let away_len = length(away);
    if away_len < 1e-3 {
        away = (hash21(vec2f(f32(id) * 9.91, f32(id) * 3.37)) - 0.5) * 2.0;
    }
    let dead_dir = normalize(away);
    let tier_d = u32(b.tier);
    let ss_d = f32(u32(b.school));
    let base_spd_d = select(select(select(20.0, 25.0, tier_d == 2u), 30.0, tier_d == 1u), 40.0, tier_d == 0u);
    let speed_d = base_spd_d * (0.5 + hash11(ss_d * 101.1)) * (0.9 + hash11(f32(id) * 47.89) * 0.2) * 0.85 * fish_zoom_k();
    let target_vel_d = dead_dir * speed_d * 0.65;
    b.vel += (target_vel_d - b.vel) * (1.0 - pow(0.01, dt));
    bodies[id] = b;
    return;
}

// Stray cleanup: a fish left far outside BOTH the world box and the current
// viewport (after zooming back in from a spread-out state) is invisible and
// would take minutes to swim home — recycle it through the edge-refill
// torrent instead. Margin 250 > the respawn entry offset (margin 40 +
// back_off 140), so freshly respawned entrants are never re-killed.
if push.zoom > 1.0 {
    let aspect_r = push.screen.x / push.screen.y;
    let half_view_r = vec2f(aspect_r, 1.0) * 160.0 * push.zoom;
    let view_c_r = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
    let out_world = b.pos.x < 0.0 || b.pos.y < 0.0 || b.pos.x > BOUNDS || b.pos.y > BOUNDS;
    let out_view = any(b.pos < view_c_r - half_view_r - 250.0) || any(b.pos > view_c_r + half_view_r + 250.0);
    if out_world && out_view {
        // HOUSEKEEPING, not a catch — this fish must still come back even under the
        // m4.0+ no-regen rule, or zooming in after a spread-out state would silently
        // delete everything that had drifted off. See FISH_FLAG_RESPAWNS.
        b.flags |= FISH_FLAG_RESPAWNS;
        b.pop_time = t;
        bodies[id] = b;
        return;
    }
}

// (V-key suck used to apply here AND in the continuous block below — same code
// twice per frame. Folded into the single zoom-scaled block below.)

// Shockwave expanding ring push on fish
if push.shockwave_time > 0.0 {
    let sw_elapsed = t - push.shockwave_time;
    if sw_elapsed > 0.0 && sw_elapsed < push.shockwave_duration {
        let sw_aspect = push.screen.x / push.screen.y;
        let sw_zoom = 160.0 * push.zoom;
        var sw_uv = clamp(vec2f(push.shockwave_x, push.shockwave_y), vec2f(0.0), vec2f(1.0));
        sw_uv.y = 1.0 - sw_uv.y;
        let sw_drift = vec2f(push.lab_scroll_x, push.lab_scroll_y);
        let sw_center = center() + (sw_uv * 2.0 - 1.0) * vec2f(sw_aspect, 1.0) * sw_zoom - sw_drift;
        let sw_prog = sw_elapsed / push.shockwave_duration;
        // The shockwave is triggered at a screen position and has no rendered ring —
        // the fish displacement IS the visual. Scale radius + strength by push.zoom
        // so the burst covers (and moves fish across) the same on-screen area at
        // every zoom level instead of shrinking to nothing when zoomed out.
        let sw_radius = push.shockwave_radius * push.zoom;
        let sw_ring_rad = sw_prog * sw_radius;
        let sw_thick = sw_radius * 0.15;
        let to_fish_sw = b.pos - sw_center;
        let dist_sw = length(to_fish_sw);
        let dist_from_ring_sw = abs(dist_sw - sw_ring_rad);
        if dist_from_ring_sw < sw_thick && dist_sw > 5.0 {
            let ring_near = 1.0 - dist_from_ring_sw / sw_thick;
            let time_fade = pow(1.0 - sw_prog, 1.2);
            b.vel += (to_fish_sw / dist_sw) * push.shockwave_strength * push.zoom * ring_near * time_fade * dt;
            // Loadout SHOCK AMP / WIDE SHOCK: a wave amped past its base power
            // (1200) or radius (500) also COLLECTS the fish it hits — at stock
            // values the amp term is exactly 0, so the base game only pushes.
            // Same record/collect idiom as the blackhole eat below.
            let sw_amp = clamp(max(push.shockwave_strength / 1200.0, push.shockwave_radius / 500.0) - 1.0, 0.0, 2.0);
            if sw_amp > 0.0 {
                let sw_chance = sw_amp * 0.06 * dt * 60.0;
                let sw_roll = hash11(f32(id) * 9.71 + t * 27.3);
                if sw_roll < sw_chance {
                    b.damage = 1.0;
                    b.pop_time = t;
                    b.hit_time = t;
                    spawn_zap(id, b.pos, b.tier);
                    record_collect(b.pattern, b.flags);
                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                }
            }
        }
    }
}

// Schooling
let tier = u32(b.tier);
let school = u32(b.school);
// Zoomed out: homes spread across the visible viewport so fish fill the
// screen instead of a centre square. Containment + grid mapping expand to
// match (phys_integrate / grid_ws); zooming back in shrinks the spread and
// homing (plus the stray recycle above) pulls schools back.
let sc = spread_home(b.school_center);
let ss = f32(school);
let fi = f32(id);
let speed = fish_cruise_speed(tier, ss, fi, b.radius);
var dir_x = select(fish_cruise_dir(ss), sign(b.vel.x), abs(b.vel.x) > 0.1);
// School density (Plug WAKE CURRENT, tech): higher density →
// smaller roam/home bands → visibly tighter schools. Base 0.5 → factor 1.0 (no change).
// The EARLY OCEAN (pre-m2.4) tightens on the same lever: few schools on empty black
// water read as scatter, so shrink the bands and relax back out across the window
// (shared.wgsl). Multiplied in rather than clamped with dens_k so WAKE CURRENT still
// tightens on top of it.
let early_k = mix(SCHOOL_EARLY_TIGHT, 1.0,
                  smoothstep(FISH_EARLY_MS_LO, FISH_EARLY_MS_HI, push.milestone));
let dens_k = clamp(0.5 / max(push.school_density, 0.1), 0.45, 1.0) * early_k;
let x_band = (420.0 + hash11(ss * 11.1) * 260.0) * dens_k;
if b.pos.x > sc.x + x_band && dir_x > 0.0 { dir_x = -1.0; }
else if b.pos.x < sc.x - x_band && dir_x < 0.0 { dir_x = 1.0; }
let ang = fish_cruise_ang(ss);
let bob = sin(t * (0.5 + hash11(fi * 33.3)) + hash11(fi * 55.5) * TAU) * (2.0 + hash11(fi * 44.4) * 3.0);

// School cohesion & alignment from pre-accumulated grid
let scc = cell_xy(b.pos);
let scx = scc.x;
let scy = scc.y;
var school_pos_sum = vec2f(0.0);
var school_vel_sum = vec2f(0.0);
var school_cnt = 0.0;
for (var sdy = -2; sdy <= 2; sdy++) { for (var sdx = -2; sdx <= 2; sdx++) {
    let snx = scx + sdx; let sny = scy + sdy;
    if snx < 0 || snx >= i32(GRID_SIZE) || sny < 0 || sny >= i32(GRID_SIZE) { continue; }
    let sg_base = u32(sny) * GRID_SIZE * 5u + u32(snx) * 5u;
    let cnt = atomicLoad(&school_grid[sg_base + 4u]);
    if cnt > 0 {
        let fc = f32(cnt);
        school_pos_sum += vec2f(f32(atomicLoad(&school_grid[sg_base + 0u])) / SCHOOL_FP_SCALE,
                                f32(atomicLoad(&school_grid[sg_base + 1u])) / SCHOOL_FP_SCALE);
        school_vel_sum += vec2f(f32(atomicLoad(&school_grid[sg_base + 2u])) / SCHOOL_VEL_SCALE,
                                f32(atomicLoad(&school_grid[sg_base + 3u])) / SCHOOL_VEL_SCALE);
        school_cnt += fc;
    }
}}
// Subtract self contribution
school_cnt -= 1.0;
school_pos_sum -= b.pos;
school_vel_sum -= b.vel;

let to_home = sc - b.pos;
let dist_home = length(to_home);
let home_rad = (260.0 + f32(tier) * 80.0) * dens_k;
let lost = school_cnt <= 0.5;
let need_home = lost || dist_home > home_rad;
var home = vec2f(0.0);
if need_home && dist_home > 1e-3 {
    // A LOST fish (nothing in its 5x5 cell scan) hunts its school much harder than one
    // that has merely wandered past the home radius — it is alone in open water, which
    // reads as a stray rather than a school. LOST_REJOIN scales both the pull and its
    // ceiling, so a straggler can beat cruise speed getting back instead of ambling.
    // Matters more the wider FISH_CONTACT_SCALE goes: looser packing means more fish
    // fall out of the scan in the first place.
    let home_str = select(
        min((dist_home - home_rad) * 0.004, 0.7),
        min(dist_home * 0.006 * LOST_REJOIN, 0.7 * LOST_REJOIN),
        lost
    );
    // Far-migration dash: when the home is way beyond normal roaming range
    // (zooming out just relocated every school's viewport-spread home), swim
    // there at a multiple of cruise speed instead of drifting for minutes.
    // 900 sits above the max x_band roam (~680), so normal schooling never
    // triggers it. Skipped for the first seconds after a respawn so the
    // edge-entry torrent keeps its straight-in streaming look.
    var dash = 0.0;
    if t - b.spawn_time > 3.0 {
        dash = saturate((dist_home - 900.0) / 600.0) * 4.0;
    }
    home = normalize(to_home) * speed * (home_str + dash);
}

if school_cnt > 0.5 {
    let avg_pos = school_pos_sum / school_cnt;
    let avg_vel = school_vel_sum / school_cnt;
    let to_ctr = avg_pos - b.pos;
    let dist_ctr = length(to_ctr);
    let cohesion = select(vec2f(0.0), normalize(to_ctr) * speed * min(dist_ctr * 0.006, 1.0), dist_ctr > 1e-3);
    let target_vel = vec2f(dir_x * cos(ang), dir_x * sin(ang)) * speed + vec2f(0.0, bob) + cohesion + (avg_vel - b.vel) * 0.26 + home;
    b.vel += (target_vel - b.vel) * (1.0 - pow(0.01, dt));
} else {
    let target_vel = vec2f(dir_x * cos(ang), dir_x * sin(ang)) * speed + vec2f(0.0, bob) + home;
    b.vel += (target_vel - b.vel) * (1.0 - pow(0.01, dt));
}

// Idle darts — every so often a fish breaks into a short burst along its own
// heading, like it spooked at nothing. ~5% of fish darting at any moment, in
// hashed ~0.7s windows so they fire at different times. Force is proportional
// to the fish's own school speed (roughly doubles it for the window), so it
// needs no zoom scaling and stays in character for slow vs fast tiers.
let dart_win = floor(t * 1.4);
if hash11(fi * 3.71 + dart_win * 23.3) < 0.05 {
    let vlen = length(b.vel);
    if vlen > 1.0 { b.vel += (b.vel / vlen) * speed * 5.0 * dt; }
}

// Y-band confinement
let y_band = (360.0 + f32(tier) * 90.0) * dens_k;
// The band is world-fixed but the push that holds fish inside it has to keep up
// with the (now zoom-scaled) swim speed, or a zoomed-out school leaks vertically
// out of its own band before the nudge can turn it around.
let y_push = 110.0 * fish_zoom_k();
if b.pos.y < sc.y - y_band { b.vel.y += y_push * dt; }
if b.pos.y > sc.y + y_band { b.vel.y -= y_push * dt; }

// Bot avoidance (constant repulsion).
// SCALED BY THE CAMERA — see "FORCES FOLLOW THE CAMERA" below. A drone that shoulders
// fish aside at the m1 camera does nothing visible at the m4 one without this.
// SOLID DRONES, m4.0+. The hard bot contact has always lived in phys_collide (the
// kind >= 30 obstacle proxies) — and render.odin SKIPS that whole pass for the M4
// Ocean, because it is superlinear over 400k bodies. So from m4.0 the only thing
// between a fish and a drone is the soft avoidance force below, and a force can be
// out-run: at the abyss camera the school is moving fast enough to sail straight
// through the hull (Mike 2026-08-01: "the fish still flying under the bots m4.0+").
// Same answer as the creature bodies — a POSITIONAL exclusion, which no force can
// beat and which cannot oscillate. Bots are plain circles, so it is one distance
// test inside a loop that already runs. Below m4.0 this is off and phys_collide
// still does the job exactly as before.
// SATELLITE CLEARANCE — how far this fish is from the nearest SOLID collider surface.
// The LOD fan-out draws `push.lod_fan` schoolmates in a disc around each simulated body,
// and a satellite is physics-blind: it has no idea a shark is there, so every clearing
// the bodies carve gets refilled with drawn-only ghosts. That is the one reason the
// fan-out was switched off on 2026-07-31 ("noisy and chaotic ... solid blocks of space
// between blackhole and sharks").
// The fix is nearly free, because BOTH loops below are already computing this exact
// distance for their own reasons — the bot exclusion and the creature sub-circle test.
// Take the running minimum, stamp it into spare flag bits at the end of the pass, and
// fish.wgsl's vs shrinks the satellite disc to fit. A satellite then physically cannot
// land inside a body its parent is standing next to, so the clearings stay clean at
// whatever fan-out we run. Cost: one min() per collider already being visited.
var sat_clear = 1.0e9;
// ABYSS CLEARING WIDTH and LOCAL VORTEX PULL. Both are read by the bot avoidance
// immediately below AND by the creature wake further down. They used to be computed
// just above the creature loop, which is precisely why the drones never got either of
// them — see the note on the avoid radius below.
let clear_mult = 1.0 + smoothstep(6.0, 9.0, push.zoom);   // ×1 near → ×2 in the abyss
// Measure the strongest vortex pull on THIS fish, so a repulsion below can be quoted
// relative to it. Small loop: blackhole_on is the hole COUNT, 1..BLACKHOLE_MAX (5), and
// the same bots are already walked further down. Zero iterations before M4.
var bh_pull_here = 0.0;
for (var bp = 0u; bp < u32(push.blackhole_on); bp++) {
    let bhp = bot_buf[bp];
    let spin_p = bhp.damage;
    if spin_p <= 0.2 { continue; }
    let dist_p = length(bhp.pos - b.pos);
    if dist_p >= push.blackhole_radius || dist_p <= 1.0 { continue; }
    let near_p = 1.0 - dist_p / push.blackhole_radius;
    bh_pull_here = max(bh_pull_here, near_p * near_p * spin_p * push.blackhole_power);
}
let solid_bots = push.milestone >= 3.95;
if push.bot_count > 0.0 {
    let av_zk = fish_zoom_k();
    // The fish's own heading, for the lateral steer inside the loop. Hoisted: it does not
    // change per drone, and the loop runs BOT_COUNT times for every body in the ocean.
    let spd_f = length(b.vel);
    let steer_on = spd_f > 20.0;
    let dirf = b.vel / max(spd_f, 0.001);
    // Per-fish strength, same hash the creature wake uses — without it the whole school
    // peels at one strength and the flow traces clean lanes.
    let f_str_b = 0.75 + 0.85 * init_hash11(f32(id) * 0.713);
    for (var bj = 0u; bj < BOT_COUNT; bj++) {
        if bj < u32(push.blackhole_on) { continue; }   // holes pull, they don't repel like bots
        let bot = bot_buf[bj];
        if bot.radius < 1.0 { continue; }
        let d_av = b.pos - bot.pos;
        let dist_av = length(d_av);
        // A drone gets the SAME two m4 terms as a creature body (see the wake below),
        // because out here it is in the same situation and was failing in the same way:
        //   • the halo WIDENS with the abyss camera (clear_mult). A world-fixed +80 is a
        //     couple of pixels once zoom_out passes 9, so the school ran flush against
        //     the hull and a drone read as having no presence at all next to a shark.
        //   • the shove is quoted RELATIVE to the local vortex pull, not only in world
        //     units. m4.1 is where the whirlpools arrive, and blackhole_power (3,000 at
        //     m4.0 → 45,000 by m4.4) dwarfs a fixed 350, so inside a hole's radius the
        //     fish poured straight through the drones. Same bug that was fixed for
        //     creatures on 2026-07-31 ("fish are not avoiding the sharks"); the bots
        //     were simply never given the term.
        // SHARE stays below 1 for the reason it does there: the net must remain inward,
        // so there is no crossover for fish to stall and buzz on. The hard guarantee that
        // a fish is never INSIDE a drone is still the exclusion below, not this force.
        let avoid_rad = (bot.radius + 80.0) * clear_mult;
        if dist_av < avoid_rad && dist_av > 1.0 {
            let s_av = 1.0 - dist_av / avoid_rad;
            let av_push = 350.0 * av_zk + bh_pull_here * CREATURE_VORTEX_SHARE;
            b.vel += (d_av / dist_av) * (av_push * s_av * s_av) * dt;
        }
        // STREAM AROUND IT, don't get stopped by it. The radial push above is the whole
        // story only for a fish drifting PAST a drone. For one swimming AT it, radial is
        // pure braking: it opposes the approach head-on, loses (the school is fast out
        // here), and the fish reaches the hull anyway and gets snapped sideways by the
        // exclusion. That last-moment snap is exactly what reads as going straight through
        // even though nothing is ever actually inside it (Mike 2026-08-01: "the fish feel
        // like they just go straight thru even if technically they arent").
        // A creature never has this problem, and the reason is its ANTICIPATION term
        // further down: that push is LATERAL, steering fish out of the corridor the body
        // is about to sweep, so they peel off early and flow around the flank. A hovering
        // drone sweeps no corridor of its own — but the fish does, so mirror the term and
        // let the FISH's heading define it: push it sideways out of its own approach line.
        // Steering costs a fish no speed, which is the difference between a school bending
        // around an obstacle and a school piling into one.
        if steer_on {
            let toward = -d_av;                  // fish → drone
            let along = dot(toward, dirf);       // how far ahead the drone sits on this heading
            let reach = spd_f * 1.1 + avoid_rad;
            if along > 0.0 && along < reach {
                let lat = toward - dirf * along; // drone's offset from the fish's line
                let dl = length(lat);
                if dl < avoid_rad {
                    // Away from the drone's side of the line. Dead-on (dl≈0) has no side to
                    // pick, so hash one per fish — otherwise every fish on the centre line
                    // breaks the same way and the school splits along a seam.
                    var latn = vec2f(-dirf.y, dirf.x);
                    if dl > 0.5 { latn = -lat / dl; }
                    else if init_hash11(f32(id) * 0.917) < 0.5 { latn = -latn; }
                    // Strongest dead ahead and dead centre, fading out along both axes, so
                    // the school opens gradually instead of flicking aside at a boundary.
                    let s_a = (1.0 - dl / avoid_rad) * (1.0 - along / reach);
                    let ant_s = s_a * (0.35 + 0.65 * s_a);
                    b.vel += latn * ((380.0 + spd_f * 3.5) * av_zk * ant_s * f_str_b) * dt;
                }
            }
        }
        // BOT_SOLID, not the raw radius: Body.radius is the drone's GAMEPLAY circle
        // (scan/fill reach) and the hull is drawn at 0.7 of it, so excluding on the
        // full radius would park fish in a visible ring of empty water around each
        // drone. + b.radius for the same reason the creature exclusion carries it —
        // the fish is a body, not a point.
        sat_clear = min(sat_clear, dist_av - bot.radius * BOT_SOLID);
        if solid_bots {
            let hard_r = bot.radius * BOT_SOLID + b.radius;
            if dist_av < hard_r && dist_av > 0.001 {
                let n_hb = d_av / dist_av;
                b.pos += n_hb * (hard_r - dist_av);
                // Damp, never cancel — a fish pinned on a drone by a vortex must still
                // read as being dragged, exactly as on a shark's flank.
                let v_in_b = dot(b.vel, -n_hb);
                if v_in_b > 0.0 { b.vel += n_hb * v_in_b * CREATURE_SOLID_DAMP; }
            }
        }
    }
}

// Creature wake — fish part around swimming bigbodies (placed creatures, jellies,
// whale creatures) BEFORE contact instead of only reacting to the hard collision
// snap in phys_collide. Extra shove when the creature is bearing down on the fish
// so a dart-burst visibly scatters the school in front of it. World-space stimulus
// (creature radius is world-sized) → world-fixed force. Skips obstacle proxies
// (kind >= 30: bots/ships — bots have their own avoidance above, ships have none).
// Read only THIS fish's coarse creature-grid cell (≤ CG_STRIDE) instead of looping
// all MAX_BIGBODY — the creature registered itself into every cell within its reach.
// Far-zoom (m4 abyss) creature clearing: fish get WAY further out of the
// creatures' way, so every creature swims in a visible dark clearing through the
// swarm — that negative space is what makes them findable when zoomed out (Mike
// 2026-07-21: "make fish go way further out of way of creatures"). Ramps with
// zoom so near play keeps the tight old wake. MUST match the cg_reach multiplier
// in the bigbody grid registration below or far fish never see the creature.
// (2026-07-21 second pass: ×3 → ×4.5 — Mike: "should get out way of creatures more".)
// ×4.5 was tuned while the coarse grid was silently dropping creatures (CG_STRIDE, see
// shared.wgsl), so only a handful of bodies were ever pushing anything. With every
// creature visible to the school again ×4.5 is far too wide at m4.1: each shark's wake
// spans a third of the screen, forty of them tile the whole frame, and the swarm is
// evacuated instead of parted — no clearing reads because everything is a clearing.
// ×2 keeps a body-sized halo of negative space around each creature, which is what makes
// them findable, and leaves water for the fish to be in.
// (clear_mult and bh_pull_here are both computed once at the top of this pass — the bot
// avoidance above needs them for exactly the same reasons the wake here does.)
// THE CREATURE BODY IS SOLID (see the exclusion after the sub-circle loop below), and
// its wake ADDS to whatever else is acting on the fish.
//
// The wake shove is a FORCE, and a force can always be out-muscled: techtree.odin
// scales blackhole_power ×5 at m4.0 and ×15 by m4.4 (3,000 → 45,000) while the wake
// stayed a world-fixed ~450-1200, so inside a hole's pull radius the creature was worth
// 1-3% of the drag and the school poured straight THROUGH it — the clearing that makes
// a creature findable at abyss zoom simply vanished next to a hole (Mike 2026-07-31,
// "when sharks are near the blackhole the fish are not avoiding the sharks m4.0+").
//
// Answering a big force with a big force is what it looks like it should be, and it is
// wrong: two ~30,000 u/s² terms in opposition oscillate, and the fish twitch on the
// boundary instead of swimming round ("it just looks jank" — that was this, tried and
// removed). A POSITIONAL constraint has no such failure mode. It wins against any pull
// strength by construction, costs nothing to balance, and cannot ring, because it never
// pushes past the surface it is enforcing.
//
// So: the wake force keeps its old job — the soft, hashed, early get-out-of-the-way at
// range — and simply rides the same camera scaling as everything else in the abyss
// (fish_zoom_k, the factor cruise speed already uses). The hard guarantee that a fish is
// never INSIDE a shark is the exclusion, not the force.
let cg_w = cg_cell(b.pos) * CG_REC;
let cg_wn = min(atomicLoad(&creature_grid[cg_w]), CG_STRIDE);
for (var ii = 0u; ii < cg_wn; ii++) {
    let ci = atomicLoad(&creature_grid[cg_w + 1u + ii]);
    let cw_c = bigbodies[ci];
    if cw_c.alive < 0.5 || cw_c.damage >= 1.0 || cw_c.kind >= 30.0 { continue; }
    // Broad phase on the whole compound shape, then per sub-circle (CSUB) with
    // a fuzzed reach so the parting crowd doesn't trace a clean circle.
    let d_cw0 = b.pos - cw_c.pos;
    let broad_w = (cw_c.radius * 2.4 + 100.0) * clear_mult;
    if dot(d_cw0, d_cw0) > broad_w * broad_w { continue; }
    let kk = u32(clamp(cw_c.kind, 0.0, 15.0));
    let off0 = CSUB_OFF[kk];
    let cnt = CSUB_CNT[kk];
    // Take only the STRONGEST sub-circle's wake — the circles overlap inside a
    // body, and summing every overlap multiplied the push 3-5× near big
    // creatures (frantic scatter around the whale).
    // Per-FISH escape character — each fish dodges its own way so the school
    // doesn't part along clean lanes: hashed reach (fz), strength (lazy vs
    // jumpy), and a heading skew up to ~±45° off the true escape normal with a
    // slow personal wobble. The skew rotates BOTH the wake and anticipation
    // pushes, so two neighbours shoved by the same body peel apart.
    let fz = 0.7 + 0.6 * init_hash11(f32(id) * 0.531) + 0.1 * sin(t * 1.1 + f32(id) * 3.1);
    let f_str = 0.75 + 0.85 * init_hash11(f32(id) * 0.713);
    let f_ang = (init_hash11(f32(id) * 1.371) - 0.5) * 1.5 + sin(t * 0.9 + f32(id) * 2.7) * 0.3;
    let f_rot = mat2x2f(cos(f_ang), sin(f_ang), -sin(f_ang), cos(f_ang));
    var best_s = 0.0;
    var best_n = vec2f(0.0);
    var best_sv = vec2f(0.0);
    // Deepest penetration into an actual BODY circle (not the wake) — the exclusion.
    var pen_d = 0.0;
    var pen_n = vec2f(0.0);
    // TAPERED CAPSULES, m3.4+. A chain of circles is a string of beads: between any two
    // beads the union pinches IN, and those notches are exactly where a fish sits looking
    // like it is inside the body. Linking each pair of consecutive sub-circles with a
    // tapered capsule (segment + interpolated radius) fills every notch and follows the
    // body's real taper — for FREE, off the same CSUB data, in the same loop: the circle
    // world positions are already being computed, so a segment costs one clamp and one
    // extra length() over the circle test it rides along with.
    // Gated at m3.4 because below it the fish are big, near, and swim away well before
    // contact (Mike 2026-08-01: "before m3.4 its fine cause fish swim away") — the notches
    // only start reading once the abyss camera shrinks a fish to a few pixels ON a body.
    // Ordering assumption: CSUB lists each kind nose→tail, so consecutive entries are
    // adjacent along the body. That holds for all 16 kinds (see the table in shared.wgsl).
    let caps_on = push.milestone >= 3.35;
    var prev_p = vec2f(0.0);
    var prev_r = 0.0;
    for (var sj = 0u; sj < cnt; sj++) {
        let sc = csub_world_anim(cw_c.pos, cw_c.angle, cw_c.size, kk, cw_c.dart_t, t, CSUB[off0 + sj]);
        if caps_on && sj > 0u {
            let ab = sc.pos - prev_p;
            let ab2 = max(dot(ab, ab), 0.0001);
            let tt = clamp(dot(b.pos - prev_p, ab) / ab2, 0.0, 1.0);
            let seg_p = prev_p + ab * tt;
            let seg_r = mix(prev_r, sc.r, tt) * CREATURE_SOLID + b.radius;
            let d_sg = b.pos - seg_p;
            let dist_sg = length(d_sg);
            if dist_sg < seg_r && dist_sg > 0.001 {
                let p_sg = seg_r - dist_sg;
                if p_sg > pen_d { pen_d = p_sg; pen_n = d_sg / dist_sg; }
            }
        }
        prev_p = sc.pos;
        prev_r = sc.r;
        let d_cw = b.pos - sc.pos;
        let dist_cw = length(d_cw);
        let wake_rad = (sc.r + 90.0 * fz) * clear_mult;
        if dist_cw < wake_rad && dist_cw > 1.0 {
            let s_cw = 1.0 - dist_cw / wake_rad;
            if s_cw > best_s {
                best_s = s_cw;
                best_n = d_cw / dist_cw;
                best_sv = sc.vel;
            }
        }
        // Inside the solid body. Take the DEEPEST overlap only: the sub-circles overlap
        // each other along a creature, and resolving every one of them at once is the
        // same multiplied-shove bug the wake loop already avoids by taking best_s.
        // + b.radius: the fish is a BODY, not a point. Without it the exclusion parks the
        // fish's CENTRE on the surface, so half of every fish is still drawn inside the
        // creature — the sliver of overlap that reads as clipping through the edge, on
        // every kind, at every zoom. phys_collide has always used (sc.r * fz + b.radius);
        // this constraint just never matched it. Free — same loop, one add.
        sat_clear = min(sat_clear, dist_cw - sc.r * CREATURE_SOLID);
        let solid_r = sc.r * CREATURE_SOLID + b.radius;
        if dist_cw < solid_r && dist_cw > 1.0 {
            let p_cw = solid_r - dist_cw;
            if p_cw > pen_d { pen_d = p_cw; pen_n = d_cw / dist_cw; }
        }
    }
    // SOLID-BODY EXCLUSION. Position, not force — so no pull, however large, can push a
    // fish through a creature, and there is nothing for a big force to fight with (see
    // the note above clear_mult). Two parts, both required:
    //   • project the fish back out to the surface, so it is never drawn inside a shark
    //   • cancel only the INWARD velocity component — cancel, not reflect. A bounce
    //     would fire fish back up the vortex every frame, which is its own jank; zeroing
    //     leaves the tangential part untouched, so the fish keeps its speed and simply
    //     slides around the body and carries on into the hole.
    if pen_d > 0.0 {
        b.pos += pen_n * pen_d;
        // DAMP the inward velocity, never cancel it. Zeroing it was an OVERRIDE: the
        // instant a fish touched a shark the vortex's pull was erased, so the two
        // effects took turns instead of both being visible at once (Mike 2026-07-31:
        // "sharks should push AND blackhole force at same time, it's overriding").
        // Damping bleeds the component that would drive the fish deeper while leaving
        // the rest of the pull intact, so a fish on a shark's flank is still visibly
        // being dragged holeward — it just cannot get inside the body.
        let v_in = dot(b.vel, -pen_n);
        if v_in > 0.0 { b.vel += pen_n * v_in * CREATURE_SOLID_DAMP; }
    }
    if best_s > 0.0 {
        // Closing speed includes the circle's own sway — a sweeping tail
        // (whale/shark/eel) bats the school out of its arc.
        let closing = max(dot(cw_c.vel + best_sv, -best_n), 0.0);
        let esc_n = f_rot * best_n;
        // Linear-quadratic blend instead of pure s² — pure quadratic left fish
        // nearly idle until the body was on top of them, then they couldn't
        // outrun it. Mid-wake fish now already swim off.
        let wake_s = best_s * (0.35 + 0.65 * best_s);
        // Push scales up with the widened abyss wake (clear_mult) — a bigger
        // no-go zone needs faster evacuation or fish linger in the clearing.
        // ...and rides the camera on fish_zoom_k, the same factor cruise speed uses. The
        // wake was the only m4 force still quoted in un-scaled world units, which is why
        // it read as "fish aren't reacting" out in the abyss: the school had gotten ~2.9x
        // faster around it and the shove hadn't. Bounded (~2.9x at m4.2), so it moves the
        // clearing back to its old FEEL rather than trying to out-pull a vortex — the
        // exclusion above is what actually guarantees the body stays empty.
        // fish_zoom_k() is 1.0 at zoom <= 1.2, so m1-m2.3 are byte-identical.
        let esc_world = (450.0 + closing * 9.0) * (0.8 + 0.2 * clear_mult) * fish_zoom_k();
        // ADD the vortex-relative term, never max() it. Both were tried on 2026-07-31:
        //   max()  — one of the two wins. Worse, they TIE near the crossover, where the
        //            escape almost exactly cancels the pull: fish stall on that boundary
        //            and buzz there. That was "it just looks jank".
        //   +      — the two effects are simply both present. With SHARE below 1 the net
        //            is always still inward, so there is no stall point to oscillate
        //            about; the fish keeps falling toward the hole the whole time, just
        //            on a path that bends hard around the shark. Which is the ask:
        //            "sharks should push AND blackhole force at same time".
        let esc = esc_world + bh_pull_here * CREATURE_VORTEX_SHARE;
        b.vel += esc_n * esc * wake_s * f_str * dt;
        // Spook-dart: in the wake some fish break into a burst along their
        // own escape bearing — hashed 0.5s windows so they pop off one by one
        // instead of the whole school sliding out in formation.
        if best_s > 0.15 + 0.35 * init_hash11(f32(id) * 0.213) {
            let spook_win = floor(t * 2.0);
            if hash11(fi * 5.31 + spook_win * 17.7) < 0.5 {
                b.vel += esc_n * speed * 10.0 * dt;
            }
        }
    }
    // ANTICIPATION — fish clear the path BEFORE the creature arrives: a
    // lateral push out of the corridor the body sweeps over the next ~1.3s,
    // strongest right in front, fading toward the far end of the lead. Force
    // scales with the creature's speed so a sprinting swordfish parts the
    // school as cleanly as a drifting whale — a fixed force can't keep up
    // with cruisers doing 150-200 u/s.
    let spd_c = length(cw_c.vel);
    if spd_c > 20.0 {
        let dirc = cw_c.vel / spd_c;
        let ahead = b.pos - cw_c.pos;
        let along = dot(ahead, dirc);
        let reach = spd_c * 1.3 + cw_c.radius;
        if along > 0.0 && along < reach {
            let lat = ahead - dirc * along;
            let dl = length(lat);
            let corridor = cw_c.radius * 1.15 + 60.0 * fz;
            if dl < corridor {
                var latn = vec2f(-dirc.y, dirc.x);
                if dl > 0.5 { latn = lat / dl; }
                else if init_hash11(f32(id) * 0.917) < 0.5 { latn = -latn; }
                let s_a = (1.0 - dl / corridor) * (1.0 - along / reach);
                let ant_s = s_a * (0.35 + 0.65 * s_a);
                // Same camera scaling as the wake shove it partners (esc_world above) —
                // leaving one of the pair unscaled would make a creature's reaction half
                // strength at the abyss camera and half at the old one.
                b.vel += (f_rot * latn) * ((380.0 + spd_c * 3.5) * fish_zoom_k() * ant_s * f_str) * dt;
            }
        }
    }
}

// === MARK DAMAGE ===
let is_epic = push.level >= 4.0;
let epic_mult = select(1.0, 2.0, is_epic);

var machine_lit = 0.0;

// PREHENSILE GRIP (seahorse prize): CHARGING drones REEL nearby fish in — a
// steady spiral pull that drags the grip ring visibly inward along a curve
// (Mike 2026-07-20: the ONE prize allowed to move fish; the hard beat-YANK
// variant was rejected — fish vanished mid-flight — "just do the curve that
// looks good then pull a bit harder"). While reeled, the tail keeps the catch
// wound: gripped fish slow down and their damage winds to the BRINK
// (pinned at 0.95, straining red). On
// DISCHARGE every wound fish still in the ring is HARVESTED where it hangs,
// guaranteed, even outside the blast's own kill reach. The ring is WIDER than
// the lightning kill reach (140·bot_shock_radius/80): +30% per tier. Radius
// formula mirrored in bots.wgsl's tendril visual — keep in sync.
if push.grip_hold > 0.0 && push.bot_count > 0.0 && b.pop_time == 0.0 {
    let grip_r = (140.0 * push.bot_shock_radius / 80.0) * (1.0 + 0.3 * push.grip_hold);
    for (var gj = 0u; gj < BOT_COUNT; gj++) {
        let gb = bot_buf[gj];
        if gb.radius < 0.1 || gb.tier == 1.0 { continue; }      // bombs have no tail
        let gdv = gb.pos - b.pos;
        if dot(gdv, gdv) > grip_r * grip_r { continue; }
        if gb.pop_time > 0.0 {
            // DISCHARGE: the tendrils never let go — every fish the tail wound
            // up pops in place, regardless of blast/arc distance. Gate matches
            // what a last-beat arrival can actually wind to (~0.65), not 0.9.
            // STAGGERED per fish: all popping in one frame read as the whole
            // school blinking out (Mike: "all the fish just disappear — wrong");
            // a per-fish delay ripples the harvest across the ring over ~0.6s,
            // each catch popping with its own zap.
            let hdelay = hash11(f32(id) * 7.31) * 0.55;
            let hage = t - gb.pop_time;
            if hage >= hdelay && hage < hdelay + 0.3 && b.damage >= 0.65 {
                b.damage = 1.0;
                b.pop_time = t;
                b.hit_time = t;
                spawn_zap(id, b.pos, b.tier);
                record_collect(b.pattern, b.flags);
                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                break;
            }
            continue;
        }
        // DEACTIVATE once this drone has fired (seahorse, per bot): its grip stops
        // reeling for the rest of the round — only fresh, never-fired drones reel.
        if (push.grip_spent_mask & (1u << gj)) != 0u { continue; }
        // RESTING drones reel too — the pull no longer waits for a charge. Drones
        // fill and fire so fast (near one-shot) that the charge-only gate left the
        // grip barely visible; now even a just-fired drone winds nearby fish in at
        // the base rate (reel's 350 constant), ramping harder as it charges toward
        // its next shot. Only CHARGE still winds fish to the harvest brink (below).
        if push.suck == 0.0 {   // the player's suction always outranks the tail
            let gd = max(length(gdv), 1.0);
            // Wound in the tail: gripped fish lose their swim (also stops a
            // yanked fish from flying out the far side — no drag on alive fish
            // otherwise, so this is the yank's terminal-velocity brake).
            b.vel *= 1.0 - 1.5 * dt;
            // THE REEL: a steady inward + curl force so schools visibly SPIRAL
            // into the drone along a readable curve, matching the winding
            // tendril. Continuous and moderate — the beat-synced hard YANK was
            // rejected ("now they disappear, looks bad"): fish must stay
            // watchable the whole way in, just pulled a bit harder than a
            // drift. Fades at the mouth so hauled fish settle at the drone
            // instead of churning through it; the swim drain above is the
            // terminal-velocity brake.
            let gn = gdv / gd;
            let curl = vec2f(-gn.y, gn.x);
            let keep = smoothstep(30.0, 80.0, gd);
            // CAMERA-SCALED (Mike 2026-09-02 "later levels also make seahorse effect
            // work better"): the reel was a fixed 350-800 while fish swim fish_zoom_k()
            // faster from m3 on (~2.3x by m4.0), so the same tug that spirals an m2
            // school barely bent an abyss one. Same rule as the drone nudge and the
            // idle whirlpool swirl — see FORCES FOLLOW THE CAMERA. Pre-m3 cameras
            // sit at k = 1, so m2 is byte-identical.
            let reel = (350.0 + 450.0 * gb.damage) * (0.85 + 0.15 * push.grip_hold) * keep * fish_zoom_k();
            b.vel += (gn + curl * 0.8) * reel * dt;
        }
        if b.damage < 0.95 {
            let was0_gr = b.damage < 0.01;
            // Wind rate must reach the brink WITHIN one charge (a full charge is
            // only ~1-3 beats of fill once bot_fill_rate upgrades land — the old
            // 0.5·fill topped out near 0.34/cycle and the harvest never fired).
            b.damage = min(b.damage + 1.6 * gb.damage * dt, 0.95);
            if was0_gr { b.hit_time = t; }
        }
        break;
    }
}

// LIVE WIRE (eel prize): a kill-current runs BETWEEN lightning-armed drones —
// fish crossing a wire segment get zapped. LIGHTNING system only: gated on the
// lightning unlock + the lightning ability mask, never the laser mask.
if push.eel_wire > 0.0 && push.bot_lightning_on > 0.0 && b.pop_time == 0.0 {
    var wprev = -1;
    for (var wj = 0u; wj < BOT_COUNT; wj++) {
        if (push.bot_ability_mask.x & (1u << wj)) == 0u { continue; }
        if bot_buf[wj].radius < 0.1 { continue; }
        if wj < u32(push.blackhole_on) { continue; }   // holes are skipped by the drawn wire (bots.wgsl) — kills must track the visuals
        if wprev >= 0 {
            let wa = bot_buf[u32(wprev)].pos;
            let wc = bot_buf[wj].pos;
            let wab = wc - wa;
            let wl2 = dot(wab, wab);
            if wl2 > 1.0 {
                let wt = clamp(dot(b.pos - wa, wab) / wl2, 0.0, 1.0);
                let wproj = wa + wab * wt;
                let woff = b.pos - wproj;
                let wd = length(woff);
                let wire_w = 14.0 + 6.0 * push.eel_wire;
                if wd < wire_w {
                    // Custom SHOCK: flag the crossing body so fish.wgsl crackles an
                    // electric shock right ON it — works for fish AND creatures (same
                    // buffer), always exactly where it crosses. Cleared each frame.
                    b.flags |= 0x100000u;
                    // Kill only — no school-parting shove (the specials never push
                    // fish around; movement stays the core systems' job). A bit stronger.
                    let wroll = hash11(f32(id) * 5.77 + t * 23.9 + f32(wj) * 7.7);
                    if wroll < 0.09 * push.eel_wire * dt * 60.0 * armor_collect_mult(push.fish_armor) {
                        b.damage = 1.0;
                        b.pop_time = t;
                        b.hit_time = t;
                        spawn_zap(id, b.pos, b.tier);
                        // Death SPARK: a class-4 electric burst right where the wire
                        // got it (visual-only, power 0 — the blast scan skips 4xx).
                        // Spark radius is world units, tuned at the m4 far zoom — at
                        // m3's close zoom the same world size filled a chunk of the
                        // screen (Mike: "m3.0 zap of eel wire too big... the sparks"),
                        // so it shrinks proportionally below zoom 5.
                        let spark_z = min(push.zoom / 5.0, 1.0);
                        spawn_blast(id, b.pos, b.pos, (60.0 + 10.0 * push.eel_wire) * spark_z, 0.0, 400.0);
                        record_collect(b.pattern, b.flags);
                        // ITS OWN COUNTER, not the pop counter. Counter 0 is what plays the
                        // COLLECT sound on the CPU, and a fish that swam into a live wire did
                        // not get collected — it got electrocuted, so it has to sound like the
                        // drone lightning that killed it (Mike 2026-08-01). The catch itself is
                        // unaffected: record_collect above still banks the fish, and the CPU
                        // folds this count back into XP and the arcade tally.
                        atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 4u], 1u);
                        break;
                    }
                    b.hit_time = t;   // sparked but survived — flinch flash
                    // Contact SPARKS: rate-limited visual-only bursts so the wire
                    // visibly fizzes wherever the school drags across it.
                    let sroll = hash11(f32(id) * 3.13 + t * 17.3);
                    if sroll < 0.045 * dt * 60.0 {
                        spawn_blast(id, b.pos, b.pos, (30.0 + 6.0 * push.eel_wire) * min(push.zoom / 5.0, 1.0), 0.0, 400.0);
                    }
                }
            }
        }
        wprev = i32(wj);
    }
}

// VOLLEY ARC (narwhal prize, chain_jumps): LIGHTNING ACROSS THE LASERS — while
// two neighboring drones both have LIVE volleys, rungs of electric current
// bridge between their beams, each end anchored on its OWN drone's beam k at
// the same station (drone_beam_base — the m4.1+ aligned fans make that the
// perpendicular rung; m4.0's spinning star does not, and assuming it there put
// the drawn arcs in open water and these kills at yet another angle).
// Fish caught between the beams at a rung get fried. Chained consecutive-pair
// scan like the eel wire (never O(n²)); pairing + rung stations MUST mirror
// bots.wgsl so kills track the drawn arcs exactly. Laser family: gated on the
// laser mask, never lightning.
if push.chain_jumps > 0.0 && push.bot_lasers_on > 0.0 && b.pop_time == 0.0 {
    let arc_lc = max(u32(push.laser_count), 1u);
    var aprev = -1;
    for (var aj = 0u; aj < BOT_COUNT; aj++) {
        if b.pop_time != 0.0 { break; }
        if (push.bot_ability_mask.y & (1u << aj)) == 0u { continue; }
        let abot = bot_buf[aj];
        if abot.radius < 0.1 || abot.tier == 2.0 { continue; }   // turrets aim their own fan — never parallel
        if aj < u32(push.blackhole_on) { continue; }
        let a_age = t - abot.pop_time;
        if abot.pop_time <= 0.0 || a_age < 0.0 || a_age >= push.laser_duration { continue; }
        if aprev >= 0 {
            let apos = bot_buf[u32(aprev)].pos;
            let gapv = abot.pos - apos;
            let gd = length(gapv);
            if gd > 60.0 && gd < 1900.0 {   // "close enough" — MUST match bots.wgsl
                let rel = b.pos - apos;
                let a_pop = bot_buf[u32(aprev)].pop_time;   // fs seeds off the EARLIER drone's pop
                for (var k = 0u; k < arc_lc; k++) {
                    if b.pop_time != 0.0 { break; }
                    let ka   = drone_beam_base(u32(aprev)) + f32(k) * (TAU / f32(arc_lc));
                    let ka_o = drone_beam_base(aj)         + f32(k) * (TAU / f32(arc_lc));
                    let kd = vec2f(cos(ka), sin(ka));
                    let kd_o = vec2f(cos(ka_o), sin(ka_o));
                    // Which station is this fish nearest? Rungs LEAVE from my beam,
                    // so its distance along that beam still picks the candidates.
                    let u_p = dot(rel, kd);
                    // jittered, ~60%-alive stations every arc_s along the whole
                    // beam + per-rung bow — MUST mirror bots.wgsl exactly
                    let arc_s = 24.0 * push.zoom;
                    let jmax = max(floor(push.laser_range / arc_s), 1.0);
                    let jf = floor(u_p / arc_s);
                    let arc_birth = t - max(a_pop, abot.pop_time);
                    for (var jj = 0u; jj < 2u; jj++) {
                        let rj = clamp(jf + f32(jj), 1.0, jmax);
                        let seed_r = a_pop * 13.7 + f32(k) * 7.7 + rj * 3.9;
                        // FIXED RIPPLE — mirror bots.wgsl: every station fires in
                        // strict outward phase order; kills ride the strike phase
                        let ig = arc_birth - rj * 0.03;
                        if ig <= 0.0 { continue; }
                        let cyc_len = max(push.beat_interval * 0.5, 0.25);
                        let cph = ig / cyc_len - rj * 0.16;
                        if cph <= 0.0 { continue; }
                        if fract(cph) > 0.7 { continue; }
                        let u_i = (rj + (hash11(seed_r * 1.7) - 0.5) * 0.7) * arc_s;
                        let bow = (hash11(seed_r * 2.3) - 0.5) * 0.5 * arc_s;
                        // The rung itself — mirror bots.wgsl: my station, the closest
                        // point on the neighbour's beam, same short-gap gate.
                        let pa_a = kd * u_i;
                        let pb_a = gapv + kd_o * max(dot(pa_a - gapv, kd_o), 0.0);
                        let segv = pb_a - pa_a;
                        let seg_len = length(segv);
                        if seg_len < 30.0 || seg_len > gd * 1.6 + 60.0 { continue; }
                        let sdir = segv / seg_len;
                        // arc_bolt bows along n = perp(seg) by bow*sin(PI*tt): the
                        // kill band follows that same bowed centerline.
                        let tt_a = clamp(dot(rel - pa_a, sdir) / seg_len, 0.0, 1.0);
                        let cen = pa_a + segv * tt_a
                                + vec2f(-sdir.y, sdir.x) * bow * sin(3.14159 * tt_a);
                        let arc_w = 3.0 * push.zoom * (2.0 + push.chain_jumps);
                        if length(rel - cen) > arc_w { continue; }
                        // same crackle flag + kill-only rule as the eel wire
                        b.flags |= 0x100000u;
                        let aroll = hash11(f32(id) * 6.91 + t * 21.7 + f32(aj) * 9.1 + f32(k) * 3.3);
                        if aroll < 0.30 * push.chain_jumps * dt * 60.0 * armor_collect_mult(push.fish_armor) {
                            b.damage = 1.0;
                            b.pop_time = t;
                            b.hit_time = t;
                            spawn_zap(id, b.pos, b.tier);
                            let spark_z = min(push.zoom / 5.0, 1.0);
                            spawn_blast(id, b.pos, b.pos, (70.0 + 12.0 * push.chain_jumps) * spark_z, 0.0, 400.0);
                            record_collect(b.pattern, b.flags);
                            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            break;
                        }
                        b.hit_time = t;
                    }
                }
            }
        }
        aprev = i32(aj);
    }
}

// (The manta's GLIDE SWEEP lived here: a catch capsule swept between last
// frame's cursor and this one, so a gliding cursor harvested fish along its
// path. DELETED 2026-07-31 — Mike: "remove the mantaray cursor, it does
// something different now not cursor effect". The manta prize IS the CLOSING
// SWEEP below; the cursor-wake half was the previous design left running
// alongside it off the same manta_wake var, which is why the prize read as
// "the cursor got stronger" instead of as an event. push.manta_wake stays —
// the tube churn below reads it as the prize TIER.)

// CLOSING SWEEP tube churn (manta prize): fish INSIDE the drilled tunnel are
// caught in the vortex — a spring drags them onto the traveling helix strand
// (same phase math as launcher.wgsl kind 116 — keep locked) plus a backward
// drift, so the whole tube visibly churns with trapped fish spiraling along
// the rope swirl instead of swimming placidly through it (Mike 2026-07-24
// "fish not affected by being inside the vortex — that's wrong"). Per-fish
// because the tunnel spans the whole screen — the launch grid sweep only
// covers the head. Fades with distance behind the head (older tube = calmer).
if push.manta_sweep_af > 0.15 && push.manta_sweep_af < 0.79 && b.pop_time == 0.0 && push.suck == 0.0 {
    let sw_mouth = 160.0 * push.zoom * (0.16 + 0.05 * clamp(push.manta_wake, 1.0, 3.0));
    let sw_dy = b.pos.y - push.manta_sweep_y;
    let sw_behind = (push.manta_sweep_headx - b.pos.x) * push.manta_sweep_dir;
    // ARRIVAL GATE. The phase gate above (af > 0.15) is a clock, not a position: the
    // head spends the opening of its run OFF-SCREEN, so the intake was already hauling
    // fish onto the line while there was visibly nothing there to haul them — the ocean
    // funnelled toward an empty stripe seconds before the manta showed up (Mike: "pulls
    // the fish towards it way way too early ... because it's off screen and when it's
    // early"). Ramp the grip in with how far the head has actually entered the frame, so
    // the pull cannot precede the thing doing the pulling.
    let sw_vc = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
    let sw_halfw = (push.screen.x / push.screen.y) * 160.0 * push.zoom;
    let sw_head_in = (sw_halfw - abs(push.manta_sweep_headx - sw_vc.x)) / max(sw_halfw, 1.0);
    let sw_gate = smoothstep(0.0, 0.16, sw_head_in);
    if push.manta_sweep_af < 0.73 {
        // the whole TUBE is an aggressive intake, not just the head: fish
        // within ~4.5 mouth-radii of the line get YANKED into the tunnel all
        // along its length (Mike 2026-07-24 "fish massively interact") —
        // the tube GATHERS, it doesn't kill yet
        if sw_behind > 0.0 && abs(sw_dy) < sw_mouth * 7.0 {
            // Spring toward the line + damping, not a constant shove: the
            // shove overshot and parked fish against the top edge instead of
            // in the tube (Mike 2026-07-24 "a bunch getting stuck at top").
            // EVERY boundary here is feathered. Hard cutoffs — an inner edge
            // at 1.15 mouths, an outer one at 7, and a flat tail cut at 20 —
            // drew their own shapes in the fish: inside the box they slammed
            // toward the line, one pixel outside they swam normally, so the
            // intake zone showed up as a literal rectangle (Mike 2026-07-24
            // "the physics looks jank i can see like square").
            let in_w = 1.0 - smoothstep(sw_mouth * 2.2, sw_mouth * 7.0, abs(sw_dy));
            let in_fade = exp(-sw_behind / (sw_mouth * 34.0));
            let in_k = in_w * in_w * in_fade * sw_gate;
            b.vel.y += (push.manta_sweep_y - b.pos.y) * 26.0 * in_k * push.delta;
            b.vel.y -= b.vel.y * 7.0 * in_k * push.delta;
        }
        if abs(sw_dy) < sw_mouth * 1.45 && sw_behind > 0.0 {
            // inside: SNAPPED onto the rope — a hard spring pins them to the
            // traveling helix strand so the visible chrome rope is literally
            // MADE of thrashing fish, the whole screen-length of it (slow
            // exp fade: the far tail keeps churning, not just the head)
            // feathered at the mouth wall too, so the rope's grip fades in
            // instead of switching on at a line
            let tstr = exp(-sw_behind / (sw_mouth * 30.0)) * (1.0 - smoothstep(sw_mouth * 1.05, sw_mouth * 1.45, abs(sw_dy))) * sw_gate;
            // helix phase at this fish's x — LOCKED to launcher.wgsl kind 116:
            // ph = m.x*1.9 + ts*6.5 + pre²*26 (over-rev), amp cinches ×0.37
            // in the wind-up so the fish cable winds TIGHT before the bang
            let sw_pre = smoothstep(0.695, 0.727, push.manta_sweep_af);   // LOCKED to launcher.wgsl pre
            let sw_ph = (-sw_behind / sw_mouth) * 1.9 + push.manta_sweep_af * 8.2 * 6.5 + sw_pre * sw_pre * 26.0;
            let sw_target = push.manta_sweep_y + sin(sw_ph) * 0.82 * (1.0 - sw_pre * 0.63) * sw_mouth;
            b.vel.y += (sw_target - b.pos.y) * (34.0 + sw_pre * 44.0) * tstr * push.delta;
            b.vel.x -= push.manta_sweep_dir * 1100.0 * tstr * push.delta;   // swallowed water drifts backward
        }
    // SCREEN-wide, not WORLD-wide: the design above says "one screen-wide wall of
    // catch", but the y-band was the only test, so the pop also collected every
    // fish in the stripe far off camera — with the head off-screen by construction
    // at af 0.73 (headx = 1.45 view half-widths), the prize visibly fired with
    // nothing on screen doing it (Mike 2026-08-28 "the manta prize is active even
    // though its not on the screen"). One mouth of pad so fish straddling the
    // edge still pop inside the blast flash.
    } else if abs(sw_dy) < sw_mouth * 3.2 && abs(b.pos.x - sw_vc.x) < sw_halfw + sw_mouth {
        // 3.2 mouths, not 1.4: with the head no longer eating on contact the
        // ONLY catch is this pop, and a narrow band threw away most of what
        // the tube spent five seconds gathering (Mike 2026-07-24 "i feel like
        // not collecting enough"). The intake reaches 7, so anything it pulled
        // in is inside 3.2 by now.
        // THE POP (af 0.73, the crossing completes): the tunnel bursts and
        // EVERYTHING it gathered dies at once — one screen-wide wall of
        // catch bursts inside the blast flash (Mike settled on the original
        // simultaneous blast after trying medusa-curve and zipper variants).
        b.damage = 1.0;
        b.pop_time = t;
        b.hit_time = t;
        spawn_zap(id, b.pos, b.tier);
        record_collect(b.pattern, b.flags);
        atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
    }
}

// INK CLOUD blind zone (squid prize): fish inside a live ink blot are slowed
// and BLIND — their cursor-flee/escape response is suppressed (in_ink gates the
// escape block below). The catching half lives in the PRIZE_DMG cloud pass.
var in_ink = false;
if push.ink_data[0][2] > 0.0 {
    for (var ik = 0u; ik < 4u; ik++) {
        let ic = push.ink_data[ik];
        if ic[2] <= 0.0 { continue; }
        let ioff = b.pos - vec2f(ic[0], ic[1]);
        if dot(ioff, ioff) < ic[2] * ic[2] { in_ink = true; }
    }
}


// Lightning AOE (continuous, during bot trigger)
if push.bot_lightning_on > 0.0 && b.pop_time == 0.0 {
    let arc_win = 2.0;   // arcs crackle + can kill for 2s after a pop
    for (var j = 0u; j < BOT_COUNT; j++) {
        let bot = bot_buf[j];
        // Kill reach = EXACTLY the drawn-arc reach (bots.wgsl
        // bot_lightning_reach: 120·shock/80 · bot_radius/20 + 20). The old
        // flat 140·shock/80 ignored the drone's camera-tracked VISUAL scale
        // (bot.radius), so at zoomed-in cameras fish died well outside the
        // visible bolts (Mike 2026-08-21 "not matching visuals"). Per-bot
        // because bot.radius varies. Keep in sync with bots.wgsl.
        let shock_reach = 120.0 * max(push.bot_shock_radius, 0.0) / 80.0 * (bot.radius / 20.0) + 20.0;
        if (push.bot_ability_mask.x & (1u << j)) == 0u { continue; }   // only drones assigned lightning
        if bot.pop_time <= 0.0 { continue; }
        let trigger_time = t - bot.pop_time;
        if trigger_time < 0.2 || trigger_time > arc_win { continue; }
        let to_bot = bot.pos - b.pos;
        let dist_lb = length(to_bot);
        if dist_lb > shock_reach { continue; }
        let near_lb = 1.0 - dist_lb / shock_reach;
        let time_w = 1.0 - trigger_time / 2.0;   // kill odds still fade over the base 2s
        let base_chance = near_lb * max(time_w, 0.0) * push.bot_shock_chance * dt * 60.0;
        let roll = hash11(f32(id) * 7.13 + t * 31.7 + f32(j) * 13.3);
        if roll < base_chance {
            b.damage = 1.0;
            b.pop_time = t;
            b.hit_time = t;
            spawn_zap(id, b.pos, b.tier);
            record_collect(b.pattern, b.flags);
            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            // (The old jelly/narwhal TENDRIL CHAIN lightning re-arc lived here —
            // chain_jumps is now the narwhal VOLLEY ARC prize, laser family, see
            // the arc block below the eel LIVE WIRE.)
            break;
        } else {
            // ...and if it MISSES, it still nudges the fish toward the drone. 400 is
            // the tuned value (Mike 2026-09-01 "keep it at 400" — a 1200 lived a day,
            // read as a change on the manta sub, and a milestone gate would have
            // been the first drone stat to step DOWN mid-run).
            if time_w > 0.0 { b.vel += normalize(to_bot) * near_lb * time_w * 400.0 * fish_zoom_k() * dt; }   // camera-scaled: see FORCES FOLLOW THE CAMERA
        }
    }
}

// Blackholes (continuous, bots 0..N as vortexes — u32(push.blackhole_on) is the COUNT)
if push.blackhole_on > 0.0 && b.pop_time == 0.0 {
    for (var hi = 0u; hi < u32(push.blackhole_on); hi++) {
        let bh = bot_buf[hi];
        let to_hole = bh.pos - b.pos;
        let bh_dist = length(to_hole);
        let pull_radius = push.blackhole_radius;
        // ABYSS LIGHT (bits 9-13, cleared each frame above): smooth 0..31 proximity
        // to the hole — independent of spin so the light pool never flickers with
        // the charge; keep the MAX across holes. (Reverted once by mistake — Mike:
        // "i liked the fish lighting m4.0".)
        if bh_dist < pull_radius {
            // The pool of light follows the RAGE now (Mike 2026-08-21 "fish
            // are too red when not being sucked in / not cooling") — a
            // dormant or idle hole barely glows, a feeding one lights its
            // catch. bh.damage is the eased reactor gate (0.12s in/0.45s
            // out), so this cannot flicker the way raw hover-charge did.
            let lq = u32(clamp((1.0 - bh_dist / pull_radius) * 31.0 * clamp(bh.damage, 0.0, 1.0), 0.0, 31.0));
            let lcur = (b.flags >> 9u) & 31u;
            if lq > lcur { b.flags = (b.flags & ~0x3E00u) | (lq << 9u); }
        }
        let spin = bh.damage;
        if spin <= 0.2 {
            // A SLEEPING HOLE CALMS ITS WATER. The reactor gate cuts the pull
            // the moment cooling stops, and every fish mid-slingshot kept its
            // stored velocity — schools sprayed outward on each vent cycle
            // (Mike 2026-08-21 "fish flying around when the cooling isn't
            // happening"). Gentle drag inside the old grip takes the stolen
            // momentum back — damping only, never a counter-force (see FORCES
            // FOLLOW THE CAMERA).
            if bh_dist < pull_radius * 0.7 && bh_dist > 1.0 {
                let near_s = 1.0 - bh_dist / (pull_radius * 0.7);
                b.vel *= 1.0 - min(1.2 * near_s * dt, 0.05);
            }
            // ...BUT AN IDLE WHIRLPOOL STILL TURNS ITS WATER (Mike 2026-09-02 "idle
            // whirlpool should make fish spin around it a bit slightly"). The hole
            // visibly idles (bots.wgsl spin_angle keeps creeping), so fish inside its
            // reach drift into a lazy orbit — a small TANGENTIAL nudge in the visual
            // spin direction plus a quarter of that inward so the orbit holds instead
            // of flinging wide. Nothing like the feeding pull (near² · power, radial):
            // this is a few hundred units/s² at the rim and dies at the reach's edge,
            // camera-scaled like every other fish force (FORCES FOLLOW THE CAMERA).
            // The damping above stays, so it can never wind fish up past a stroll.
            // Reach is TWICE the feeding pull's (Mike 2026-09-02 "idle fan swirl make
            // bigger radius"): the idle turn is a mood over the whole neighbourhood of
            // the hole, not a grip, so it can afford to be wide where the pull cannot.
            let swirl_r = pull_radius * 2.0;
            if bh_dist < swirl_r && bh_dist > 1.0 {
                let bh_dir_i = to_hole / bh_dist;
                let tan_i = vec2f(bh_dir_i.y, -bh_dir_i.x);   // counter-clockwise about the hole, matching spin_angle
                let near_i = 1.0 - bh_dist / swirl_r;
                b.vel += (tan_i + bh_dir_i * 0.35) * near_i * 600.0 * fish_zoom_k() * dt;
            }
            continue;
        }
        let collect_radius = push.blackhole_collect;
        if bh_dist < pull_radius && bh_dist > 1.0 {
            // (The 2026-07-21 tangential SWIRL experiment was REVERTED — Mike:
            // "before the fish light change the blackhole physics and fish were
            // better". Pull is pure radial again, exactly the pre-swirl feel; the
            // m4 fish LIGHTING (bits 9-13 above) stays.)
            let bh_dir = to_hole / bh_dist;
            let near = 1.0 - bh_dist / pull_radius;
            let pull_force = near * near * spin * push.blackhole_power;
            b.vel += bh_dir * pull_force * dt;
            // ONE-WAY VALVE (Mike 2026-08-21 "only going INTO hole of
            // blackhole while cooling"): fish fall in untouched — the suck
            // feel is exactly the pull above — but the radial OUTBOUND
            // component dies inside the grip, so nothing the mouth misses
            // jets out the far side as ejecta. M4 only: M1-M3 pulls never
            // reached escape velocity.
            // Gate lowered 3.95 -> 3.35 on 2026-08-29 (m3.4 capstone hit 12,000 pull),
            // then 3.35 -> 3.25 on 2026-08-30: the m3-era base boost (techtree.odin)
            // puts m3.3 itself at 9,000 over a 650 reach, past the escape-velocity
            // premise too. The valve only strangles the OUTBOUND radial component
            // inside the grip, so it can never weaken the suck Mike asked for — it is
            // exactly what keeps a stronger pull from becoming an ejecta fountain.
            // m3.2 and below are unaffected (no holes exist before m3.3).
            if push.milestone >= 3.25 {
                let vr_bh = dot(b.vel, bh_dir);   // + = falling toward the hole
                if vr_bh < 0.0 {
                    b.vel -= bh_dir * vr_bh * min(5.8 * near * dt, 0.9);
                }
            }
            if bh_dist < collect_radius {
                let collect_near = 1.0 - bh_dist / collect_radius;
                let base_chance = collect_near * spin * push.blackhole_chance * dt * 60.0;
                // THE BANDS. This roll decides which fish the vortex eats each frame, and
                // it used to be the f32 sin-hash: `hash11(f32(id) * 13.7 + ...)`. Fish ids
                // run to ~277k, so `f32(id) * 13.7` lands where f32 steps in units of ~0.25
                // and whole BLOCKS of consecutive ids quantize to the same argument — over
                // 400 neighbouring fish the roll yields only ~60 distinct values. Ids are
                // laid out along a school, so an entire stripe of adjacent fish shares one
                // roll and therefore dies (or survives) on the same frame: the stripes ARE
                // the bands. init_rand_id is the integer bit-mix built for this exact
                // collapse — same fix the respawn scatter and the school hash already took.
                let roll = init_rand_id(id, t, hi + 101u);
                if roll < base_chance {
                    b.damage = 1.0;
                    b.pop_time = t;
                    b.hit_time = t;
                    // The vortex RECIRCULATES, it does not deplete — exempt from the
                    // m4.0+ no-regen rule. See FISH_FLAG_RESPAWNS.
                    b.flags |= FISH_FLAG_RESPAWNS;
                    spawn_zap(id, b.pos, b.tier);
                    record_collect(b.pattern, b.flags);
                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                    break;
                }
            }
        }
    }
}

// Ship weapons vs fish — gated on the hull being revealed (zoom) and the armed
// Helm weapon strengths (ship_w_core/blue/small).
if push.zoom > 2.0 && b.pop_time == 0.0 {
    let beat_iv = max(push.beat_interval, 0.001);
    let beat_off = beat_iv * 0.5;
    var tic = (t - beat_off) % beat_iv;
    if tic < 0.0 { tic += beat_iv; }
    let snare = select(0.0, 1.0 - tic / beat_off, tic < beat_off);
    let snare_idx = u32(max(0.0, floor((t - beat_off) / beat_iv)));
    // Per-weapon strengths 0..1 (travel-blended on the CPU, continuous across
    // mid-cruise retargets) — collection odds scale with each weapon's blend
    // weight, matching the post.wgsl visual blend.
    let small_str = push.ship_w_small;
    let core_str = push.ship_w_core;
	let blue_str = push.ship_w_blue;
	let aspect_ship = push.screen.x / max(push.screen.y, 1.0);
	let ship_center = lab_center(aspect_ship) + vec2f(push.ship_pan_x, push.ship_pan_y);

	// MAIN CANNONS: the rendered twin blue beams converge on the cursor on odd
	// snares. Damage is from the PRIMARY hull ONLY — the sibling fleet that fades
	// in on zoom-out (post.wgsl) is purely visual and does NOT stack damage, so
	// this is one ship's worth no matter how many copies are on screen. Kept
	// deliberately modest so the visual fleet doesn't read as a fish-vacuum.
	if snare > 0.5 && (snare_idx % 2u) == 1u && blue_str > 0.001 && push.cursor_x >= 0.0 {
		let beam_hit = main_cannon_coverage(b.pos, b.radius, ship_center, cursor_world, 0.0, t, push.ship_scale);
		if beam_hit > 0.0 {
			// Collection coefficient 0.03, but the titanium fish at m4.1 are armored
			// against it — armor_collect_mult cuts the giant ship to ~⅓ power right when
			// it arrives (so it can't vacuum the red school), recovering to full as the
			// armor eases off later. Plug MAIN-CANNON orbs (blue_str) still scale it up.
			let chance = beam_hit * 0.03 * dt * 60.0 * blue_str * ship_collect_mult(push.fish_armor);
			let roll = hash11(f32(id) * 9.17 + t * 29.3);
			if roll < chance {
				b.damage = 1.0;
				b.pop_time = t;
				b.hit_time = t;
				spawn_zap(id, b.pos, b.tier);
				record_collect(b.pattern, b.flags);
				atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
			}
		}
		// THE SNARE HIT — collect in a CIRCLE under the shockwave (Mike 2026-08-25:
		// "on its snare hit collect more fish in a circle, you already have the
		// shockwave"). This is the block that matters, because the CORE lance below
		// is currently unreachable: reactor_live() hard-returns false since the
		// reactor was removed, so helm_weapon_strengths always falls through to
		// {1,0,0} and ship_w_core is pinned at 0. The blue cannons are the ship
		// weapon that actually fires, and post.wgsl's big cursor shockwave keys off
		// sw_big = ship_w_blue + ship_w_core on this SAME odd snare — so the player
		// watches a ring burst out of the cursor and sweep the screen while the only
		// kill is the hairline beam test above. That gap IS the "feels like it does
		// nothing". Size the collect to the thing that is drawn: ~0.56 of the view
		// half-height (the ring itself runs to 1.7 screen heights, which would be a
		// fish vacuum), zoom-scaled so it holds its on-screen size at every camera.
		// ...and holding a CONSTANT on-screen share is exactly what made it too big
		// late (Mike 2026-08-29: "make it even more subtle and smaller change ...
		// m2.5ish of radius can be subtle"). Measured, the old 90·zoom was 0.56 of
		// the view half-height at EVERY camera — m2.5 198, m3.3 380, m4.0 576 — so as
		// the camera pulled back the disc swallowed a fixed 56% of screen height while
		// the population it ate from was spread over far more water. Paired with the
		// m3.3 refill dead zone (see school_share above), that is what emptied the
		// screen. m2.5's 198 is the size Mike names as subtle, so growth is LINEAR UP
		// TO THAT CAMERA (zoom 2.2) and SQRT-SOFTENED past it — the same
		// bot_zk/fish_zoom_k softener the house uses for every world-space reach, and
		// the same reason (full linear "way way too far"). At or below m2.5 this is
		// byte-identical; above it the disc still grows, just subtly: m3.0 223 (was
		// 252), m3.3 274 (was 380), m4.0 337 (was 576) — an on-screen share easing
		// 0.56 -> 0.41 -> 0.33 instead of sitting flat. Growth off the m2.5 anchor is
		// 1.7x, not 2.9x. The kill FRONTIER law (the clean expanding circle) is
		// untouched; only how far it runs changed.
		let imp_soft = min(push.zoom, 2.2) * sqrt(max(push.zoom / 2.2, 1.0));
		let imp_r = max(150.0, 90.0 * imp_soft);
		let imp_d = length(cursor_world - b.pos);
		if imp_d < imp_r && b.pop_time == 0.0 {
			// CLEAN-CIRCLE FRONTIER (Mike 2026-08-29 "should start at cursor then
			// go out in animation not just random sparkled fish all over the
			// place"; pixel-proved with the green/purple tint that the sparkle IS
			// this block — and a first fix that only time-staggered the random
			// roll came back "still spread out and sparkely ... not clean
			// circle"). So no roll at all: the TESLA-ARC LAW. A kill edge races
			// from the cursor to imp_r across the first ~45% of the snare window
			// (~0.28s pre-M4), and EVERY fish pops the frame the edge reaches it —
			// deterministic distance order, survivors never interleave with the
			// dead, the pop is a clean expanding circle behind post.wgsl's ring.
			// The old flat roll (0.55/frame over ~18 frames) already killed
			// essentially the whole disc, so total catch is unchanged; what
			// changed is only the ORDER. Armor / cannon blend-in still resist via
			// ONE per-snare roll (not per-frame — a re-rolled survivor is exactly
			// the sparkle this kills).
			let imp_front = imp_r * clamp(tic / (beat_off * 0.45), 0.0, 1.0);
			if imp_d < imp_front {
				let iroll = hash11(f32(id) * 5.37 + f32(snare_idx) * 31.1);
				if iroll < blue_str * ship_collect_mult(push.fish_armor) {
					b.damage = 1.0;
					b.pop_time = t;
					b.hit_time = t;
					spawn_zap(id, b.pos, b.tier);
					record_collect(b.pattern, b.flags);
					atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
				} else {
					b.hit_time = t;   // resisted (armor / blend-in) — flinch in the flash
				}
			} else {
				b.hit_time = t;   // ahead of the edge — lit by the flash, alive until it lands
			}
		}
	}

    // Point-defense turrets: fish caught in a small turret's target zone get
    // collected on its snare (even snares — match the visual). The zone centres
    // use the SAME ship-anchored target points the visual beams aim at
    // (small_turret_target, from ship.wgsl), so collection lines up with the
    // lasers and pans/zooms with the ship.
    if snare > 0.5 && (snare_idx % 2u) == 0u && small_str > 0.001 {
        let aspect_t = push.screen.x / max(push.screen.y, 1.0);
        // ship_pan = Helm station offset — the hull (and so its turrets) pans in the Ocean.
		let sc = lab_center(aspect_t) + vec2f(push.ship_pan_x, push.ship_pan_y);
        for (var j = 0u; j < SMALL_TURRET_COUNT; j++) {
            let tp = small_turret_target(j, t, sc);
            let d = length(tp - b.pos);
            let cr = 80.0;
            if d < cr {
                let near = 1.0 - d / cr;
                // HELM "GETS NEW SPECIES" (TANKS station): the turrets hunt species
                // not yet in the lab — 4x collect odds on an undiscovered pattern,
                // dampened on already-caught ones so new arrivals dominate the haul.
                // Masks both 0 (nothing new spawnable) → plain odds, the weapon
                // never goes weak after the collection completes. Goldens (pattern
                // >= 53) stay neutral — their rarity economy is its own system.
                var new_mul = 1.0;
                if (push.undiscovered_mask0 | push.undiscovered_mask1) != 0u {
                    let bp = u32(b.pattern);
                    if bp < 38u {
                        let lo = bp < 32u;
                        let bit = select(push.undiscovered_mask1 >> (bp - 32u), push.undiscovered_mask0 >> bp, lo) & 1u;
                        new_mul = select(0.35, 4.0, bit == 1u);
                    }
                }
                let chance = near * 0.05 * dt * 60.0 * small_str * ship_collect_mult(push.fish_armor) * new_mul;
                let roll = hash11(f32(id) * 5.71 + t * 19.3 + f32(j) * 11.1);
                if roll < chance {
                    b.damage = 1.0;
                    b.pop_time = t;
                    b.hit_time = t;
                    spawn_zap(id, b.pos, b.tier);
                    record_collect(b.pattern, b.flags);
                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                } else {
                    // Survivors scatter out of the strike zone instead of sitting
                    // still under the beam. World-anchored stimulus (the zone is a
                    // fixed 80 world units), so the shove is world-fixed too.
                    b.vel += (b.pos - tp) / max(d, 1.0) * 700.0 * near * small_str * dt;
                }
                break;
            }
        }
    }

    // CORE CANNON: the massive centre beam's impact is a HUGE blast at the
    // cursor on its snares (odd — match the visual): fish across a big radius
    // get popped, near-certain at the centre and tapering toward the edge.
    if snare > 0.5 && (snare_idx % 2u) == 1u && core_str > 0.001 && push.cursor_x >= 0.0 {
        let d = length(cursor_world - b.pos);
        // 110 -> 200 (Mike 2026-08-25: "on its snare hit collect more fish in a
        // circle — you already have the shockwave"). post.wgsl already bursts a
        // ring out of the cursor on this exact snare (sw_big, ring_r = snare_t *
        // 1.7 in screen heights); the collect circle only reached ~⅔ of the view
        // HALF-height, a fraction of the ring the player watches sweep the
        // screen, so the wave looked like it passed straight through the school.
        // 200 * zoom is ~1.25 half-heights — a circle the size of the thing that
        // is drawn, which is the whole point of the weapon.
        let cr = 200.0 * push.zoom;
        if d < cr {
            let near = 1.0 - d / cr;
            // LINEAR falloff, not near*near. This is the same fix the SHOVE just
            // below already got and for the identical reason: a quadratic gave a
            // fish at half-radius a QUARTER of the effect, so everything but the
            // dead centre survived and the blast read as small no matter how big
            // the radius was. Linear carries real odds out to the rim — the part
            // you actually see. 0.55 -> 0.85 on top, since flattening the curve
            // without lifting it would only trade centre kills for rim kills.
            // ship_collect_mult still cuts this to ~1/7 at the m4.1 armor peak,
            // so the beam continues to be unable to vacuum the titanium school.
            let chance = near * 0.85 * dt * 60.0 * core_str * ship_collect_mult(push.fish_armor);
            let roll = hash11(f32(id) * 7.91 + t * 23.7);
            if roll < chance {
                b.damage = 1.0;
                b.pop_time = t;
                b.hit_time = t;
                spawn_zap(id, b.pos, b.tier);
                record_collect(b.pattern, b.flags);
                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            } else if near > 0.1 {
                b.hit_time = t;   // outer fish flinch from the shockwave
                // ...and actually get thrown by it. The blast zone (cr) is already
                // zoom-scaled, so the shove scales with zoom too — same on-screen
                // violence whether the hull is barely revealed or fully zoomed out.
                // 1500 -> 3600, and near*near -> near (linear falloff). Both do the same
                // job: the blast should THROW the school, not nudge the middle of it.
                // The quadratic falloff meant a fish at half-radius got a quarter of the
                // shove, so everything but the dead centre barely moved and the blast
                // read as small — "should ahve more obvious effect blowing fish even
                // further". Linear carries real velocity out to the rim, which is the
                // part you actually see. Still zoom-scaled, so it is the same on-screen
                // violence at every camera.
                b.vel += (b.pos - cursor_world) / max(d, 1.0) * 3600.0 * push.zoom * near * core_str * dt;
            }
        }
    }
}


// CONSTRICTOR (sea snake prize): during the once-per-round bomb's PULL PHASE — it has
// hit full but hasn't blown (fish.odin holds it ~0.45s) — REEL the whole school hard
// into the throat with NO blast, so the gather is clearly visible; THEN it detonates
// and the blast takes the ball. The held bomb is the only one sitting at full & unpopped.
// push.constrict_coil zeroes after the fire (once per round).
if push.constrict_coil > 0.0 && b.pop_time == 0.0 && push.suck == 0.0 {
    for (var cj = 0u; cj < BOT_COUNT; cj++) {
        let cb = bot_buf[cj];
        if cb.tier != 1.0 || cb.pop_time > 0.0 || cb.damage < 0.999 { continue; }   // the held-at-full bomb (pull phase)
        let to_c = cb.pos - b.pos;
        let dc = length(to_c);
        let reach = 560.0 * (1.0 + 0.30 * (push.constrict_coil - 1.0));
        if dc < reach && dc > 1.0 {
            let n = to_c / dc;
            let curl = vec2f(-n.y, n.x);
            let closeness = 1.0 - dc / reach;                    // 0 at the edge → 1 at the throat
            let pull = 6000.0 + 26000.0 * closeness * closeness;  // WHOOSH — accelerates hard as it nears (non-linear, not a constant drag)
            b.vel += (n + curl * 0.7) * pull * dt;                // SPIRAL inward — coils like a snake, not a straight line
            if dc < reach * 0.28 { b.vel *= 1.0 - 4.0 * dt; }     // brake at the throat so they gather + churn, not fly through
        }
    }
}

// Bomb bots (Body.tier 1): detonation is one huge expanding blast ring — violent
// outward shove + heavy collection damage, plus an instant-pop core fireball.
if push.bot_count > 0.0 && b.pop_time == 0.0 {
    // The blast's SHOVE follows the camera, exactly like cruise speed does. The kicks
    // below are world-fixed numbers tuned at the close camera, but a fish's own pace is
    // scaled by fish_zoom_k() (FISH_SPEED_ZOOM) — ~2.3x by m4.0, ~2.9x at m4.2 — so
    // relative to how fast the school is already swimming, an unscaled blast lands
    // softer the further out the camera goes: the ring sweeps through and the school
    // barely opens (Mike 2026-07-31, "m4.0 the explosions ... looks bad in terms of
    // fish physics"). Same factor the ordinary swim uses, so m1-m2.3 (zoom <= 1.2,
    // fish_zoom_k == 1) are byte-identical. Radii are deliberately NOT scaled — the
    // blast's REACH is a gameplay number, and bot.radius already tracks the camera.
    let blast_zk = fish_zoom_k();
    // REACH stays in fixed world units ON PURPOSE — a prize_cam-scaled bomb was
    // tried 2026-08-21 and reverted same day (Mike: "now the bomb feels weird
    // and weak"). The bomb IS the whole-screen event; only the tesla/burp/
    // hammer footprints ride prize_cam.
    for (var j = 0u; j < BOT_COUNT; j++) {
        if b.pop_time != 0.0 { break; }
        let bot = bot_buf[j];
        if bot.tier != 1.0 || bot.pop_time <= 0.0 { continue; }
        let trigger_time = t - bot.pop_time;
        if trigger_time < 0.0 || trigger_time > 0.9 { continue; }
        let prog = trigger_time / 0.9;
        let blast_rad = bot.radius * 0.7 + prog * 1400.0;
        // M4 CALM part 4 ("i see fish flying everywhere but less"): the bomb
        // blast THROWS by design, but the abyss's titanium-phase bomb swarm
        // detonates so often that at m4 zoom the 6000/9000 shoves keep the
        // whole frame airborne. Shove only; the fireball/ring collects stay.
        let m4_bomb = select(1.0, 0.0, push.milestone >= 3.95);
        let to_fish = b.pos - bot.pos;
        let dist_bb = length(to_fish);
        // Core fireball: anything close when it goes off is collected outright
        if trigger_time < 0.15 && dist_bb < 220.0 && dist_bb > 1.0 {
            let near_bb = 1.0 - dist_bb / 220.0;
            let roll_bb = hash11(f32(id) * 9.17 + t * 41.3 + f32(j) * 5.1);
            if roll_bb < near_bb * 0.9 {
                b.damage = 1.0;
                b.pop_time = t;
                b.hit_time = t;
                spawn_zap(id, b.pos, b.tier);
                record_collect(b.pattern, b.flags);
                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                continue;
            }
            b.vel += (to_fish / dist_bb) * 6000.0 * m4_bomb * blast_zk * near_bb * dt;
        }
        // Expanding ring: shove + damage as it sweeps past
        let ring_d = abs(dist_bb - blast_rad);
        let ring_thick = 140.0;
        if ring_d < ring_thick && dist_bb > 5.0 {
            let ring_s = 1.0 - ring_d / ring_thick;
            let time_s = pow(1.0 - prog, 1.1);
            b.vel += (to_fish / dist_bb) * 9000.0 * m4_bomb * blast_zk * ring_s * time_s * dt;
            if b.damage < 1.0 {
                let was0_bb = b.damage < 0.01;
                b.damage = min(b.damage + 5.0 * ring_s * time_s * dt, 1.0);
                if was0_bb { b.hit_time = t; }
                if b.damage >= 1.0 && b.pop_time == 0.0 {
                    b.pop_time = t;
                    spawn_zap(id, b.pos, b.tier);
                    record_collect(b.pattern, b.flags);
                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                }
            }
        }
    }
}

// Pop-AOE blast resolution (creature-prize customs — SPINE BURST / TENDRIL
// CHAIN). Pops leave short-lived blast events in the zap_buf tail
// (spawn_blast); every fish scans that fixed BLAST_SLOTS window — same cost
// class as the BOT_COUNT loops above. Damage + shove copy the bomb-ring feel.
// A chain blast kill with jumps left re-arcs (jelly's hop cascade).
if push.crit_blast_radius > 0.0 && b.pop_time == 0.0 {
    for (var bs = 0u; bs < BLAST_SLOTS; bs++) {
        if b.pop_time != 0.0 { break; }
        let bl = zap_buf[(ZAP_FISH_COUNT - BLAST_SLOTS) + bs];
        if bl.tier < 99.0 { continue; }   // not a blast entry (radius 0.05 slots only ever hold blasts)
        if bl.tier >= 399.0 { continue; } // class 4+ = visual-only sparks (LIVE WIRE contact), never gameplay
        let bl_age = t - bl.hit_time;
        if bl_age < 0.0 || bl_age > 0.3 { continue; }
        let bl_rad = bl.pos_prev.x;
        let to_fish_bl = b.pos - bl.pos;
        let d_bl = length(to_fish_bl);
        if d_bl > bl_rad || d_bl < 1.0 { continue; }
        let s_bl = 1.0 - d_bl / bl_rad;
        let fade_bl = 1.0 - bl_age / 0.3;
        // No shove: prize blasts only DAMAGE. The old outward kick compounded
        // with suction/whirlpools/wake into flying-fish chaos when stacked
        // (Mike) — the specials must never fight the core fish movement.
        if b.damage < 1.0 {
            let was0_bl = b.damage < 0.01;
            b.damage = min(b.damage + bl.pos_prev.y * s_bl * fade_bl * dt * 60.0 * 0.05, 1.0);
            if was0_bl { b.hit_time = t; }
            if b.damage >= 1.0 && b.pop_time == 0.0 {
                b.pop_time = t;
                spawn_zap(id, b.pos, b.tier);
                record_collect(b.pattern, b.flags);
                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            }
        }
    }
}

// Lasers + Energy burp (continuous during bot trigger)
if push.bot_lasers_on > 0.0 && b.pop_time == 0.0 {
    // Beam shove + flinch + the burst ring below all follow the camera (see FORCES
    // FOLLOW THE CAMERA at fish_zoom_k). M4 is where the beams are widest and the
    // school is fastest, so an unscaled kick was exactly where it read as "the lasers
    // go through them and nothing happens".
    let laser_zk = fish_zoom_k();
    // Start PAST the holes (blackhole_on carries the hole COUNT) — identical to the
    // old `if j < holes { continue; }` guard, iteration for iteration. Deliberately
    // a DYNAMIC start: with a static 0..16 bound FXC force-unrolls this whole block
    // (beams + lure + burp, 16x) and dies at "unrolled loop is too large" (X3511) —
    // the D3D12 no-DXC boot crash. A runtime start makes the trip count unknowable,
    // so FXC emits the loop rolled, exactly as every other backend always has.
    for (var j = u32(push.blackhole_on); j < BOT_COUNT; j++) {
        let bot = bot_buf[j];
        if (push.bot_ability_mask.y & (1u << j)) == 0u { continue; }   // only drones assigned lasers
        if bot.pop_time <= 0.0 { continue; }
        if bot.tier == 1.0 { continue; }   // bombs blast (block above), no lasers/burp
        // Nothing in this drone's block can touch a fish beyond its own beams: the
        // kill/flee zone needs proj < laser_range with perp < flee_width (3*lw), the
        // glow spill stops at 9*lw, the LURE knot runs to min(laser_range,1500) plus
        // its own radius, and the energy burp ring tops out at radius*0.7 + 800 —
        // every one of those is inside laser_range + 9*lw of the drone. So a fish
        // farther than that can be skipped whole, instead of paying cos/sin +
        // projections for each of laser_count beams to discover it is out of range.
        // HAMMER BARRAGE is the exception — its bolts fly PERPENDICULAR off the
        // shaft, well outside this radius — so a drone running it keeps the full test.
        let hammer_live_j = push.hammer_beam > 0.0 && push.hammer_t > 0.0 && abs(bot.pop_time - push.hammer_t) < 0.15;
        if !hammer_live_j {
            let guard_r = push.laser_range + 9.0 * push.laser_width + bot.radius + 16.0;
            let to_bot_j = b.pos - bot.pos;
            if dot(to_bot_j, to_bot_j) > guard_r * guard_r { continue; }
        }
        let trigger_time = t - bot.pop_time;

        // Lasers
        if trigger_time >= 0.0 && trigger_time < push.laser_duration {
            let bot_idx = f32(j);
            let visual_rad = bot.radius * 0.7;
            // Turret (tier 2): an aim-centered fan of laser_count beams (Body.pattern carries the aim angle)
            let is_turret = bot.tier == 2.0;
            // M4 TORRENT RAMP (push.turret_power 0.35→1.0): the aimed turret's
            // kill beam is thinner + shorter + lower-odds while weak — mirrors
            // the drawn beam in bots.wgsl. Drones stay 1.0.
            let tw = select(1.0, push.turret_power, is_turret);
            let lw = push.laser_width * tw;
            let lrange = push.laser_range * (0.5 + 0.5 * tw);
            // Giant beams (M4+) sweep MUCH slower — match bots.wgsl's giant_spin so the
            // damage beam tracks the drawn one (phase offset bot_idx*2.0 is NOT slowed).
            let giant_spin = select(1.0, 0.25, push.laser_giant > 0.5);
            // push.spin_time (paused-aware sim clock), not t: matches bots.wgsl's drawn
            // beam exactly — the music clock in t can stall while the sim keeps stepping.
            // laser_spin_speed <= 0 = the M3+ ALIGNED-FANS signal: one shared fan
            // angle for every drone — static at M3, shared sweep at the MAGNITUDE
            // (-laser_spin_speed) for the M4 giants (keep in sync: bots.wgsl / fish.odin).
            var base_angle = push.spin_time * (push.laser_spin_speed + bot_idx * 0.2) * giant_spin + bot_idx * 2.0;
            if push.laser_spin_speed <= 0.0 {
                base_angle = 0.0;
                if push.laser_giant > 0.5 { base_angle = push.spin_time * -push.laser_spin_speed; }
            }
            if is_turret { base_angle = bot.pattern; }
            let lc = u32(push.laser_count);
            for (var li = 0u; li < lc; li++) {
                let radial_angle = base_angle + f32(li) * (TAU / f32(lc));
                let fan_angle    = base_angle + (f32(li) - (f32(lc) - 1.0) * 0.5) * laser_fan_step();
                let laser_angle  = select(radial_angle, fan_angle, is_turret);
                let laser_dir = vec2f(cos(laser_angle), sin(laser_angle));
                // M4 BEAM LENS: test the fish in the SAME lensed space bots.wgsl draws
                // the beam in, and drop everything past a hole the beam ran into — so a
                // beam that sags into a whirlpool kills along the curve it visibly takes
                // and kills NOTHING on the far side, where there is no longer a beam.
                var to_target = b.pos - bot.pos;
                if bh_lens_on() { to_target = bh_lens_world(b.pos) - bot.pos; }
                let proj = dot(to_target, laser_dir);
                let perp_dist = abs(dot(to_target, vec2f(-laser_dir.y, laser_dir.x)));
                let beam_alive = bh_beam_alive(bot.pos, laser_dir, proj);
                let flee_width = lw * 3.0;
                // BEAM GLOW: light spills sideways off the beam, far wider than it
                // kills (the kill width is lw; this reaches 9x that), and only along
                // the beam's actual length so the glow ends where the beam ends. Falls
                // off with the square so the core is hot and the spill is soft.
                if proj > 0.0 && proj < lrange {
                    let beam_fall = 1.0 - smoothstep(lw, lw * 9.0, perp_dist);
                    // ...and fades along the beam's run, like a real beam losing itself
                    // in the water rather than stopping at a line.
                    let along_fall = 1.0 - smoothstep(lrange * 0.35, lrange, proj);
                    machine_lit = max(machine_lit, beam_fall * beam_fall * (0.35 + 0.65 * along_fall) * beam_alive);
                }
                // HAMMER BARRAGE (hammerhead prize): the round's first volley
                // shoots bolt rows perpendicular off each beam — kill near any
                // bolt (positions mirrored from the bots.wgsl draw).
                if push.hammer_beam > 0.0 && push.hammer_t > 0.0 && abs(bot.pop_time - push.hammer_t) < 0.15 && b.pop_time == 0.0 && !is_turret {
                    let hb_age = t - push.hammer_t;
                    if hb_age > 0.0 && hb_age < HB_FLIGHT {
                        let hb_n = 3.0 + 3.0 * push.hammer_beam;
                        // Barrage footprint follows the camera (prize_cam): the
                        // fixed 170-spacing / 480-reach grid tiled the WHOLE
                        // m3.2 screen in kill bolts — one hammer volley (worse:
                        // an ECHO-CHORUS pod all carrying it at once) wiped the
                        // ocean. Mirrored in bots.wgsl + the respawn guard below.
                        let hbc = prize_cam();
                        let hb_r = (16.0 + 5.0 * push.hammer_beam) * hbc;
                        // ONE frozen frame for the whole barrage, mirrored from the
                        // bots.wgsl draw: the beam angle at ignition (push.hammer_spin
                        // — a snapshot of the beams' own anim clock, NOT spin_time
                        // rewound by a music-clock age) about the spot the drone
                        // occupied when it fired (bot.school_center). Launched bolts
                        // are free of the fan and of the drone both.
                        var hfb = push.hammer_spin * (push.laser_spin_speed + bot_idx * 0.2) * giant_spin + bot_idx * 2.0;
                        if push.laser_spin_speed <= 0.0 {
                            hfb = 0.0;
                            if push.laser_giant > 0.5 { hfb = push.hammer_spin * -push.laser_spin_speed; }
                        }
                        if is_turret { hfb = bot.pattern; }
                        let hfa = select(hfb + f32(li) * (TAU / f32(lc)),
                                         hfb + (f32(li) - (f32(lc) - 1.0) * 0.5) * laser_fan_step(), is_turret);
                        let hfdir = vec2f(cos(hfa), sin(hfa));
                        let to_frozen = b.pos - bot.school_center;
                        let hb_k = clamp(round(dot(to_frozen, hfdir) / (HB_SPACING * hbc)), 1.0, hb_n);
                        let hb_lt = hb_age - (hb_k - 1.0) * HB_STAGGER;
                        let dtk = max(hb_lt - HB_WINDUP, 0.0);
                        let hx = dot(to_frozen, hfdir) - hb_k * HB_SPACING * hbc;
                        let hp = clamp(dtk / HB_STRIKE, 0.0, 1.0);
                        let hb_off = (34.0 + HB_REACH * (1.0 - pow(1.0 - hp, 3.0))) * hbc;
                        let hy = abs(dot(to_frozen, vec2f(-hfdir.y, hfdir.x))) - hb_off;
                        let arrive = clamp((dtk - HB_STRIKE) / HB_IMPACT, 0.0, 1.0);
                        // Radius covers the drawn crossbar glyph (bar half-length
                        // ~1.9 * hb_r + tip lobes in bots.wgsl), not just a dot.
                        let bolt_hit = hb_lt > 0.0 && dtk < HB_STRIKE
                            && length(vec2f(hx, hy)) < hb_r * 1.8 + 12.0;
                        let ring_hit = arrive > 0.0 && arrive < 1.0
                            && abs(length(vec2f(hx, hy)) - arrive * 130.0 * hbc) < 30.0 * hbc;
                        if bolt_hit || ring_hit {
                            let hb_chance = 1.5 * push.laser_power * dt * 60.0 * armor_collect_mult(push.fish_armor);
                            let hb_roll = hash11(f32(id) * 9.31 + t * 43.7 + f32(li) * 4.9 + f32(j) * 6.1);
                            if hb_roll < hb_chance {
                                b.damage = 1.0;
                                b.pop_time = t;
                                b.hit_time = t;
                                spawn_zap(id, b.pos, b.tier);
                                record_collect(b.pattern, b.flags);
                                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            }
                        }
                    }
                }
                if proj > visual_rad * 0.5 && proj < push.laser_range && perp_dist < flee_width && beam_alive > 0.01 {
                    let perp_dir = vec2f(-laser_dir.y, laser_dir.x);
                    let perp_sign = sign(dot(to_target, perp_dir));
                    // laser_power: sandbox test control (1.0 in normal play) — scales the
                    // kill chance and every beam force, so 0% lasers are visual-only.
                    // M4 CALM (Mike 2026-08-21 "in m4.0 the fish are still
                    // flying on volley"): the beam's fish-parting shove was
                    // tuned for M1-M3 beam widths — the abyss's GIANT beams
                    // cover so much water that the same shove hurls whole
                    // schools across the frame. Cut it hard there; M1-M3
                    // untouched.
                    let m4_calm = select(1.0, 0.0, push.milestone >= 3.95);
                    // GIANT beams KILL WIDER THAN THEY DRAW. laser_width is pinned to
                    // constant on-screen PIXELS across the whole M4 zoom ramp
                    // (recalculate_game_vars — Mike wanted the beam no fatter than an
                    // m2.0 one), so the abyss's 539-billion headline weapon swept at
                    // the same apparent thickness as the very first laser in the game
                    // and only ever killed inside that hairline. Stack m4_calm — which
                    // zeroes the parting shove from m4.0 — and a volley had no visible
                    // consequence at all: light passing THROUGH the school (Mike
                    // 2026-08-25 "gaint laser still not killing bigger radius, they
                    // feel like does nothing"). Kill out to GIANT_KILL_W * lw. That is
                    // still well inside the beam's own GLOW, which spills to 9*lw, so
                    // the fish dying are fish standing in light the player can see —
                    // and inside the existing flee band (3*lw), so the outer gate and
                    // the guard radius above are untouched. The DRAWN beam keeps the
                    // thickness he asked for; the swath it clears does not.
                    // 2.5 until 2026-08-27, when it read as "too crazy" (Mike). Two things
                    // changed under it that day: the Wide Beam node (m4.3, laser_width x200%)
                    // started actually APPLYING — techtree.odin used to hard-overwrite
                    // laser_width, so the node was a no-op and this constant was tuned against
                    // a beam that could never widen — and the m4 respawn pump was fixed, so the
                    // fish the swath clears no longer get quietly re-seeded at the rim. Owned
                    // Wide Beam had put the effective swath at 5*lw. Cut to 1.6: unowned it is
                    // still wider than the drawn beam (the complaint this constant was born to
                    // fix), owned it lands at 3.2*lw — under the old 2.5 headline but still a
                    // visible upgrade, and both stay inside the glow (9*lw) and the flee band
                    // (3*lw), so the outer gate and guard radius above are untouched.
                    let GIANT_KILL_W = 1.6;
                    let kill_w = select(lw, lw * GIANT_KILL_W, push.laser_giant > 0.5);
                    if perp_dist < kill_w {
                        // Falloff spans the WIDER band, so this also lifts the odds
                        // inside the old width instead of only adding a weak fringe.
                        let hit_strength = 1.0 - perp_dist / kill_w;
                        let dist_from_bot = length(to_target);
                        let radial_falloff = exp(-dist_from_bot / lrange);
                        let base_chance = hit_strength * radial_falloff * 0.15 * tw * push.laser_power * beam_alive * dt * 60.0 * armor_collect_mult(push.fish_armor);
                        let roll = hash11(f32(id) * 11.3 + t * 47.1 + f32(li) * 7.7 + f32(j) * 3.3);
                        if roll < base_chance && b.pop_time == 0.0 {
                            b.damage = 1.0;
                            b.pop_time = t;
                            b.hit_time = t;
                            spawn_zap(id, b.pos, b.tier);
                            record_collect(b.pattern, b.flags);
                            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                        } else if b.damage < 0.01 && push.laser_power > 0.0 {
                            b.hit_time = t;
                        }
                    }
                    // The SHOVE stays keyed on the drawn width, so the M4 calm and the
                    // flee band behave exactly as before this change.
                    if perp_dist < lw {
                        let shove_strength = 1.0 - perp_dist / lw;
                        b.vel += perp_dir * perp_sign * 1500.0 * m4_calm * laser_zk * push.laser_power * tw * shove_strength * beam_alive * dt;
                    } else {
                        let flee_t = 1.0 - (perp_dist - lw) / max(flee_width - lw, 1.0);
                        b.vel += perp_dir * perp_sign * 700.0 * m4_calm * laser_zk * push.laser_power * tw * flee_t * beam_alive * dt;
                    }
                }
            }
        }

        // LURE RUNNER (angler prize): a lure-light knot travels each beam line
        // from the drone outward, catching the fish it passes — mopping up what
        // the beam's sparse kill-chance grazed past. Its OWN block, OUTSIDE the
        // beam window: the knot keeps running for LURE_TAIL after the beams die
        // (that lingering run is the prize's presence — widening its bite instead
        // just wiped the screen). Run curve + radii mirrored in bots.wgsl.
        if push.lure_runner > 0.0 && b.pop_time == 0.0 {
            let lr_run = lure_run_len(push.laser_duration);
            if trigger_time >= 0.0 && trigger_time < lr_run {
                let lr_len = min(push.laser_range, 1500.0);
                let lr_u = lure_run_u(trigger_time, lr_run);
                let lr_r = 68.0 + 18.0 * push.lure_runner;
                // same fan angle as the beam block above — keep in sync
                let lr_giant_spin = select(1.0, 0.25, push.laser_giant > 0.5);
                var lr_base = push.spin_time * (push.laser_spin_speed + f32(j) * 0.2) * lr_giant_spin + f32(j) * 2.0;
                if push.laser_spin_speed <= 0.0 {
                    lr_base = 0.0;
                    if push.laser_giant > 0.5 { lr_base = push.spin_time * -push.laser_spin_speed; }
                }
                let lr_turret = bot.tier == 2.0;
                if lr_turret { lr_base = bot.pattern; }
                let lr_to = b.pos - bot.pos;
                let lr_lc = max(u32(push.laser_count), 1u);
                for (var lk = 0u; lk < lr_lc; lk++) {
                    let lr_radial = lr_base + f32(lk) * (TAU / f32(lr_lc));
                    let lr_fan    = lr_base + (f32(lk) - (f32(lr_lc) - 1.0) * 0.5) * laser_fan_step();
                    let lr_angle  = select(lr_radial, lr_fan, lr_turret);
                    let lr_pos = vec2f(cos(lr_angle), sin(lr_angle)) * (lr_u * lr_len);
                    let lr_d = length(lr_to - lr_pos);
                    if lr_d < lr_r * 1.9 {
                        let lr_roll = hash11(f32(id) * 5.77 + t * 39.1 + f32(lk) * 11.3 + f32(j) * 2.9);
                        // DAZZLE (flags bit 21 → fish.wgsl): fish standing in the
                        // lure light flare cold blue-white while it's on them —
                        // moth-to-flame WITHOUT moving anything, and what makes the
                        // run read on the school. Dithered by distance (re-rolled
                        // each frame) so the halo twinkles out instead of ending on
                        // a hard disc edge.
                        let daz_t = 1.0 - smoothstep(lr_r, lr_r * 1.9, lr_d);
                        if lr_roll < daz_t * 1.3 { b.flags |= 0x200000u; }
                        if lr_d < lr_r {
                            let lr_chance = 0.5 * push.laser_power * dt * 60.0 * armor_collect_mult(push.fish_armor);
                            if lr_roll < lr_chance {
                                b.damage = 1.0;
                                b.pop_time = t;
                                b.hit_time = t;
                                spawn_zap(id, b.pos, b.tier);
                                record_collect(b.pattern, b.flags);
                                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            }
                        }
                    }
                }
            }
        }

        // Energy burp (after laser duration, 0.5s window)
        if trigger_time > push.laser_duration && trigger_time < push.laser_duration + 0.5 {
            let burst_time = trigger_time - push.laser_duration;
            let burst_prog = burst_time / 0.5;
            // prize_cam: the 800 was the whole visible ocean at M2/M3 zooms —
            // every volley wounded the entire screen (see prize_cam above);
            // thickness rides the same factor so the band keeps its share.
            let burst_rad = bot.radius * 0.7 + burst_prog * 800.0 * burp_cam();   // floored, see burp_cam
            let burst_thick = 80.0 * burp_cam();
            let to_fish = b.pos - bot.pos;
            let dist_burp = length(to_fish);
            let dist_from_ring_b = abs(dist_burp - burst_rad);
            if dist_from_ring_b < burst_thick && dist_burp > 5.0 {
                let ring_s = 1.0 - dist_from_ring_b / burst_thick;
                let time_s = pow(1.0 - burst_prog, 1.2);
                // M4 CALM, same as the beam shove above: every volley ends in
                // this shockwave ring, and at the abyss's volley rate + zoom
                // the 3500 shove was the OTHER thing hurling fish around
                // ("m4.0 stuff is making fish fly around during volley, not
                // just lasers"). Damage/collect below untouched.
                let m4_calm_b = select(1.0, 0.0, push.milestone >= 3.95);
                b.vel += (to_fish / dist_burp) * 3500.0 * m4_calm_b * laser_zk * push.laser_power * ring_s * time_s * dt;
                if b.damage < 1.0 {
                    let was_undamaged_bp = b.damage < 0.01;
                    b.damage = min(b.damage + 2.0 * push.laser_power * ring_s * time_s * dt * armor_collect_mult(push.fish_armor), 1.0);
                    // Per-BEAT restamp/count — on the live tempo, same reason as the
                    // creature bite window: 1.25 is the opener's beat, not m4's.
                    let bi_bp = max(push.beat_interval, 0.001);
                    let prev_beat_bp = floor(b.hit_time / bi_bp);
                    let cur_beat_bp = floor(t / bi_bp);
                    if was_undamaged_bp { b.hit_time = t; }
                    if prev_beat_bp != cur_beat_bp { b.hit_time = t; atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 1u], 1u); }
                    if b.damage >= 1.0 && b.pop_time == 0.0 {
                        b.pop_time = t;
                        spawn_zap(id, b.pos, b.tier);
                        record_collect(b.pattern, b.flags);
                        atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                    }
                }
            }
        }
    }
}

// MAELSTROM BURST (narwhal prize): during the once-per-round burst every
// whirlpool's rotating ivory spokes kill along their lines — angle-fold to the
// nearest spoke, mirrored from the bots.wgsl hole-block draw.
if push.maelstrom_burst > 0.0 && push.maelstrom_t > 0.0 && push.blackhole_on > 0.0 && b.pop_time == 0.0 {
    let bp = (t - push.maelstrom_t) / BURST_T;
    if bp > 0.05 && bp < 0.85 {
        let n = 6.0 + 2.0 * push.maelstrom_burst;
        let spn = TAU / n;
        let sw = 16.0 + 6.0 * push.maelstrom_burst;
        for (var hi = 0u; hi < u32(push.blackhole_on); hi++) {
            let hb = bot_buf[hi];
            let hto = b.pos - hb.pos;
            let hd = length(hto);
            if hd < hb.radius * 0.3 || hd > BURST_LEN { continue; }
            let rel = atan2(hto.y, hto.x) - hb.pattern;   // pattern = accumulated hole spin (bh_spin_angles)
            let fa = abs(fract(rel / spn + 0.5) - 0.5) * spn;
            if fa * hd < sw {
                let m_chance = 1.2 * dt * 60.0 * armor_collect_mult(push.fish_armor);
                let m_roll = hash11(f32(id) * 27.9 + t * 29.3 + f32(hi) * 5.1);
                if m_roll < m_chance {
                    b.damage = 1.0;
                    b.pop_time = t;
                    b.hit_time = t;
                    spawn_zap(id, b.pos, b.tier);
                    record_collect(b.pattern, b.flags);
                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                    break;
                }
            }
        }
    }
}

// Dead fish: skip all damage/suck/flash logic — only respawn matters
if b.pop_time > 0.0 { bodies[id] = b; return; }

// Beat timing (push.beat_interval — 1.25 pre-M4, 133 BPM from M4 —
// must match the CPU pattern in fish.odin and the cursor.wgsl flash)
let beat_interval_phy = max(push.beat_interval, 0.001);
let beat_offset_phy = beat_interval_phy * 0.5;
var time_in_cycle = (t - beat_offset_phy) % beat_interval_phy;
if time_in_cycle < 0.0 { time_in_cycle += beat_interval_phy; }
let is_ring_cursor = push.cursor_style >= 1.0;
let flash_t = time_in_cycle;
let beat_damage_mult = 1.0;

// Ambient ocean turbulence — a curl-like flow field driven by layered sines
// of world position + time. Sells the ocean as a living, churning current:
// fish drift through swirling eddies, schools separate and recombine
// chaotically. Only active in the ocean scene.
if push.scene == 1.0 && b.pop_time == 0.0 {
    let tx = b.pos.x * 0.0018;
    let ty = b.pos.y * 0.0018;
    let st = t * 0.45;
    // Two octaves of swirl. The perpendicular pair (cos/-sin) makes a curl
    // pattern so the flow rotates instead of just pushing in one direction.
    let s1 = sin(tx * 1.0 + ty * 0.7 + st);
    let c1 = cos(ty * 1.0 - tx * 0.5 + st * 1.1);
    let s2 = sin(tx * 2.3 - ty * 1.6 + st * 0.7 + 1.7);
    let c2 = cos(ty * 2.1 + tx * 1.8 - st * 0.9 + 0.6);
    let swirl_a = vec2f(c1, -s1) * 60.0;
    let swirl_b = vec2f(c2, -s2) * 30.0;
    // Per-fish hash so individual fish bias differently and the school doesn't
    // move as one rigid sheet — adds chaos beyond the smooth flow field.
    let chaos_seed = hash11(f32(id) * 11.31 + floor(t * 1.5) * 0.51);
    let chaos_dir = vec2f(cos(chaos_seed * TAU), sin(chaos_seed * TAU));
    b.vel += (swirl_a + swirl_b + chaos_dir * 35.0) * dt;
}

// V-key suck (continuous, not tied to flash beat; negative push.suck = blow/repel).
// The cursor is a screen-space tool, so both reach and force scale with push.zoom:
// 1 world unit = screen.y/(320*zoom) px, so a zoom-proportional world velocity is
// what keeps the on-screen response identical at zoom 0.2 and zoom 4+. Strength is
// linear in push.suck_strength so any configured force level scales the same way.
if push.suck != 0.0 {
    let sr2 = push.suck_radius * push.zoom;
    let suck_diff2 = cursor_world - b.pos;
    let suck_dist2 = length(suck_diff2);
    if suck_dist2 < sr2 && suck_dist2 > 1.0 {
        // STEERED DRAIN FLOW, not integrated force (jiggle fix v2). The original
        // accel ramp was an undamped spring — fish overshot the cursor and rang
        // around it, a whole school vibrating at early-level zoom. v1 damped that
        // spring (inner falloff + drag) and just made it SLOW and still janky.
        // Instead: blend each body's velocity toward an inward stream. Steering
        // cannot oscillate — there is no overshoot force to flip — and it also
        // outmuscles the school/home forces that used to fight the pull. The
        // stream runs FAST far out (the fun part) and eases at the mouth so
        // arrivals glide into the collect zone instead of jittering across it.
        let is_suck = push.suck > 0.0;
        // 0.28 = the tamed base stream (0.45 read as crazy once the nozzle
        // upgrades stacked) — SUCK_FLOW_K in render.odin, keep the two in sync.
        // The NOZZLE's real ceiling is write_push's SUCK_MAX_FLOW, clamped CPU-side
        // where the tiers live; this min() is now only a backstop for the arcade
        // CSV rows (their suction_power tops out at 2200, so it never binds there).
        let flow = min(push.suck_strength * 0.28, 1600.0) * push.zoom;
        let rrn = suck_dist2 / sr2;
        let prof = select(1.0, mix(0.10, 1.0, smoothstep(0.04, 0.5, rrn)), is_suck);
        var tv = (suck_diff2 / suck_dist2) * sign(push.suck) * flow * prof;
        // GATHER PEN (mode 2 — the NG+ left hold only): the hold collects
        // nothing, so cramming the catch into a dot at the mouth just looked
        // broken (Mike 2026-08-15 "they are getting sucked into too small
        // area"). Inside ~a third of the reach the stream's target turns from
        // inward to a slow ORBIT — the gathered school swirls in a wide pen,
        // held for the right-click gulp, instead of collapsing to a point.
        // Modes 5/4 (the right gulp-hold and its bite — "the GULP should suck
        // in all the way like it did before") and mode 1 (sandbox/arcade) keep
        // the full collapse: those actually eat what arrives.
        // Mode 6 = the SANDBOX's Suck tool: a PHYSICS gather, not a scripted one
        // (Mike 2026-08-15 "should do physics collide" — an orbit-pen version was
        // TRIED here and read as artificial, "clicking and holding just bundles
        // entire ocean, feels extremely jank"). Mode 6 gets NO pen and, below,
        // NO hard capture: the stream steers fish inward and then the ordinary
        // collider is what stops them — the herd packs into a bait ball at
        // contact density, edges bulging and leaking like a real crowd, because
        // nothing overrides the collision response. It also sits OUTSIDE the
        // collect-suppression window (nozzle_holding is 1.5..5.5), so the
        // sandbox cursor keeps working exactly as its CURSOR tab says.
        let sb_suck = push.suck > 5.5 && push.suck < 6.5;
        let gather_pen = push.suck > 1.5 && push.suck < 2.5;
        // Nozzle modes only (2/3/4/5) — arcade (1) keeps its hand-tuned feel, so
        // both fixes below leave it byte-identical. The SANDBOX suck now rides
        // mode 2 too (Mike 2026-08-18 "sandbox should have same suck") — its old
        // mode 6 bait-ball sat outside the collect-suppression window, so the
        // cursor mass-collected the gather as you held it; mode 6 below is now
        // reachable only if something re-codes it.
        let nozzle_stream = push.suck > 1.5 && push.suck < 5.5;
        // EARLY-REACH HOLD SCALE (Mike 2026-08-18 "very jittery when sucking at
        // first, by m2.0 only on edges"): the capture/pen bands are FRACTIONS of
        // the reach, but fish are world-fixed size — at the m1 ladder reach
        // (~45 world units) the velocity-overwritten hold zone was ~16 units,
        // barely three fish wide, so most of the gather sat in the rate-mixed
        // band where roughly half of every collision impulse survives each step:
        // the whole clump vibrated. Scale the bands up when the reach is small so
        // the hold never drops below ~30 world units; by m2.0 the reach clears it
        // on its own (hold_k = 1) and nothing changes.
        var hold_k = 1.0;
        if nozzle_stream { hold_k = clamp(30.0 / max(0.36 * sr2, 1.0), 1.0, 2.2); }
        if gather_pen {
            let pen = 1.0 - smoothstep(0.16 * hold_k, 0.36 * hold_k, rrn);
            let tang = vec2f(-suck_diff2.y, suck_diff2.x) / suck_dist2;
            let orbit = tang * flow * 0.14 + (suck_diff2 / suck_dist2) * flow * 0.03;
            tv = mix(tv, orbit, pen);
        }
        // Steering rate RISES toward the mouth, and the innermost zone is a HARD
        // CAPTURE (suck only): finalize runs LAST in the step, so setting the
        // velocity outright here means the next integrate moves the fish at
        // exactly the stream target — the collision push-back and school forces
        // the packed clump trades every frame are overwritten, not just damped.
        // Rate-based mixing alone left ~half of each impulse alive per step,
        // which at the zoomed-in m1 camera (~13px per world unit) still read as
        // extreme jitter. With the pen, the overwritten target is the orbit, so
        // the pen is jitter-proof for the same reason the old dot-clump was.
        // Mode 6 steers at a FLAT moderate rate: the ramp-to-26 near the mouth
        // exists to feed the capture zone, and mode 6 has no capture — a gentle
        // constant blend leaves roughly half of every collision impulse alive
        // per step, which is what lets the ball hold its shape instead of
        // compressing through itself.
        var kk = select(8.0, mix(26.0, 8.0, smoothstep(0.05, 0.4, rrn)), is_suck);
        if sb_suck { kk = 6.0; }
        // RIM EASE (same 2026-08-18 report — "by m2.0 it's only on the edges"):
        // the stream switched on as a hard STEP at the reach boundary, so fish
        // riding the rim flip between free-swimming and full-rate steering every
        // frame they cross it — rim jitter at every reach. Fade the steering rate
        // in over the outer 20% instead; the boundary becomes a soft onset.
        if nozzle_stream { kk *= 1.0 - smoothstep(0.80, 1.0, rrn); }
        var nv = mix(b.vel, tv, clamp(kk * dt, 0.0, 1.0));
        if is_suck && !sb_suck {
            // hold_k widens the overwrite zone at small reaches (see above) —
            // 1.0 outside the nozzle modes, so arcade capture is untouched.
            let cap_hi = select(0.30, 0.36, gather_pen) * hold_k;
            var capture = 1.0 - smoothstep(0.10, cap_hi, rrn);
            // NOZZLE: FULL overwrite through the entire hold zone, fading only
            // BEYOND it (Mike 2026-08-18 "still very jittery"). The old profile
            // faded 1→0 ACROSS the pen band — exactly where the gathered fish
            // pile up — so most of the clump sat at partial capture where every
            // packed-contact impulse survives half-strength each step and the
            // fish vibrate around the orbit. Overwritten fish all ride the same
            // smooth orbit/stream field, so relative motion inside the pen is
            // coherent by construction — the same reason the old dot-clump was
            // jitter-proof. Arcade (mode 1) keeps the original fading profile.
            if nozzle_stream { capture = 1.0 - smoothstep(cap_hi, cap_hi + 0.25, rrn); }
            nv = mix(nv, tv, capture);
        }
        b.vel = nv;
    }
}

// Bot effects (hit push, blast, suction). The CPU owns the timing signals:
// bot_pulse (write_push in render.odin) mirrors the old beat-window pulsing
// for the scan cursor, and pop_time (update_bots in fish.odin) anchors a
// single 0.3s impulse window for the ring cursor — same force and duration
// as the scan's beat pulse, but each ring trigger blasts and pulls exactly
// once, at the pop itself (even on an offbeat half-beat), and the window is
// never re-opened by later beats, so a bot can't pull the same fish twice.
// A drone's pull is partly a SCREEN-space event like the cursor's suck above:
// the player reads it as "fish get hauled into that drone from about this far
// across the frame". Its radii were world constants tuned at the opening zoom
// (1.2), so every zoom-out sub shrank the reach on screen — by m3.3 (zoom 4.9)
// a 600-unit suction covers less than one screen-height and the fish barely
// come in. But full zoom-linear scaling (the push.suck rule) overshoots hard:
// at m3.2/m3.3 that is a 2.7x/4.1x volley and it read as far too strong. SQRT
// is the landing — the reach still opens up with the camera (2.0x by m3.3,
// 2.8x at the abyss floor) without the volley growing faster than the water it
// is pulling from. Reach and force take the same factor, since covering more
// world distance inside the same 1.2s window needs proportional velocity.
let bot_zk = sqrt(max(push.zoom / 1.2, 1.0));

// DRONE LAMPS — FAINT. An idle drone lights the fish around it, but barely: the level
// here tops out near 0.2, so a fish beside a drone is a fifth brighter than the dark
// water, not a highlight. This is the third attempt and the first two failed the same
// way, both too strong — a floor of 0.35-0.45 lit whole schools flat and read as a
// glowing bubble stuck to each drone ("remove the custom wgsl light from bot"). What
// was wanted is presence, not illumination: you should notice the water near a drone
// isn't as dark, without ever looking at a lit disc.
// Its OWN loop rather than folded into the suction pass below, because that pass skips
// exactly the drones that should light — bombs leave it immediately, and so does a
// drone mid-TESLA-ARC. Reach rides bot_zk (the drone's own suction law) so the pool
// holds its size on screen as the camera pulls back.
// Mirrored in bots.wgsl's faint glow — the drawn glow and the lit fish are one light,
// so a change here needs the same change there.
if push.bot_count > 0.0 { for (var j = 0u; j < BOT_COUNT; j++) {
    let lb = bot_buf[j];
    if lb.radius < 0.5 { continue; }        // inactive slot
    let lamp_r = lb.radius * GLOW_R_MULT * bot_zk;
    let lamp_d = length(b.pos - lb.pos);
    if lamp_d >= lamp_r { continue; }
    let lamp_tt = t - lb.pop_time;
    let fire = select(0.0, exp(-max(lamp_tt, 0.0) * 2.2) * 0.5, lb.pop_time > 0.0 && lamp_tt >= 0.0);
    // fill rides in Body.damage for bots — the same field bots.wgsl draws the gauge from
    let glow = max(GLOW_IDLE + lb.damage * GLOW_CHARGE, fire);
    machine_lit = max(machine_lit, pow(1.0 - lamp_d / lamp_r, 2.0) * glow);
}}

if push.bot_count > 0.0 { for (var j = 0u; j < BOT_COUNT; j++) {
    let bot = bot_buf[j];
    if bot.tier == 1.0 { continue; }   // bombs blast outward (block above), never suck fish in
    // TESLA ARC (stingray): while the charged drone's volley ERUPTS, the arc
    // owns that drone's moment — its normal hit-push/blast/suction would
    // otherwise fight (and bury) the arc's outward shockwave + fry.
    if push.tesla_pulse_t > 0.0 && f32(j) == push.tesla_arc_bot && t - push.tesla_pulse_t < 1.5 { continue; }
    let tt = t - bot.pop_time;
    let in_beat_pulse = push.bot_pulse > 0.0;
    // THE m4 VOLLEY FLING, actually found (2026-08-21, after zeroing every
    // other volley force): this block's pop trilogy — 6-12k initial BLAST,
    // 4k hit kick, 10k+3k SUCTION — all ride bot_zk, which clamps at 5.5x
    // at the abyss camera. Every volley pop was a ~33k-force explosion plus
    // an ocean-wide vacuum PER DRONE. Invisible at M1-M3 zooms where it was
    // tuned; zeroed in the abyss (the beams do the collecting down there).
    // 2026-08-29: TWO gates now. The m3 pacing redo pushed m3.3/m3.4 to
    // near-abyss zooms (4.9+, bot_zk ~2x), so the outward half of the trilogy
    // (hit kick + blast) threw the same screen-wide starburst the m4 calm was
    // built for across the whole reactor era (Mike: "fish flowing all over the
    // place m3.3+ to m4.0") — fling_calm zeroes those from m3.3. But zeroing the
    // SUCTION there too emptied the water around the drones ("m3.3 feels
    // sparse"): the inward pull is the gather that keeps the action dense, so it
    // keeps the original m4.0 gate. m1–m3.2 zooms stay byte-identical.
    let m4_pop_calm = select(1.0, 0.0, push.milestone >= 3.95);
    // fling_calm gate 3.25 → 3.95 (Mike 2026-09-02 "m3.3 fish physics feels like
    // ass"): the 3.25 gate was cut when m3.3/m3.4 sat at zoom 4.9+ (bot_zk ~2x); the
    // tight-camera pass since put them at 3.45-4.2, so the starburst premise is gone
    // — and with the blast + kick zeroed, EVERY force at m3.3 pointed inward (drone
    // suction, x5 hole, one-way valve) and the school compressed into knots and
    // never breathed. m3.3/m3.4 keep the m3.2 volley trilogy; M4 calm unchanged.
    let m4_fling_calm = select(1.0, 0.0, push.milestone >= 3.95);
    // Pop window matches the scan's 0.3s beat pulse so both cursors deliver
    // the same force for the same duration — the ring's old 0.1s window made
    // its pull a third of the scan's total and the upgrade felt weaker.
    let in_pop_window = bot.pop_time > 0.0 && tt < 0.3;
    let ring_pop = is_ring_cursor && in_pop_window;

    // Push fish away when bot is HIT (beat-window pulsed, both cursor styles).
    // A ring pop also opens this: hit_time == pop_time on the trigger frame,
    // and the original impulse feel is the hit kick + blast + suction landing
    // together — an offbeat trigger must deliver all three, not a soft pull.
    if (in_beat_pulse || ring_pop) && bot.hit_time > 0.0 {
        let hit_elapsed = t - bot.hit_time;
        let hit_duration = select(0.15, 0.25, is_epic);
        if hit_elapsed > 0.0 && hit_elapsed < hit_duration {
            let d_hp = b.pos - bot.pos;
            let dist_hp = length(d_hp);
            let push_radius = 180.0 * epic_mult * bot_zk;
            if dist_hp < push_radius && dist_hp > 5.0 {
                let n_hp = d_hp / dist_hp;
                let s_hp = 1.0 - dist_hp / push_radius;
                let tf_hp = 1.0 - hit_elapsed / hit_duration;
                let push_mult = select(1.0, 1.25, is_epic);
                b.vel += n_hp * 4000.0 * m4_fling_calm * push_mult * bot_zk * s_hp * s_hp * tf_hp * tf_hp * dt;
            }
        }
    }

    if bot.pop_time > 0.0 {
        // Scan cursor: beat-window pulsed (bot_pulse). Ring cursor: one
        // pop-anchored 0.3s window so the pull can't repeat on later beats.
        let pop_active = select(in_beat_pulse, in_pop_window, is_ring_cursor);

        // Initial blast (0-0.18s) - push fish away
        let blast_dur = select(0.12, 0.18, is_epic);
        if pop_active && tt > 0.0 && tt < blast_dur {
            let d_bl = b.pos - bot.pos;
            let dist_bl = length(d_bl);
            let blast_radius = select(300.0, 450.0, is_epic) * bot_zk;
            if dist_bl < blast_radius && dist_bl > 5.0 {
                let n_bl = d_bl / dist_bl;
                let s_bl = 1.0 - dist_bl / blast_radius;
                let tf_bl = 1.0 - tt / blast_dur;
                let blast_force = select(6000.0, 12000.0, is_epic) * bot_zk;
                b.vel += n_bl * blast_force * m4_fling_calm * s_bl * s_bl * tf_bl * tf_bl * dt;
            }
        }

        // Suction (0-1.2s) - pull fish toward bot
        if pop_active && tt < 1.2 {
            let d_sk = bot.pos - b.pos;
            let dist_sk = length(d_sk);
            // SANDBOX: the drone's reach is capped to the FRAME. bot_zk clamps at 5.5, so
            // a 600-unit suction becomes 3300 — wider than the whole view at the toy box's
            // zooms, i.e. every pop vacuums the entire visible ocean toward the drone. A
            // dive gets away with it because the drone EATS what it pulls and the edges
            // refill; the sandbox consumes nothing, so each pop cycle leaves the herd
            // closer in and the drones tow it around with them. That is the comet-tail of
            // fish streaming into a corner (Mike 2026-08-15) — it needs drones placed,
            // which is why an empty world never showed it.
            var suction_radius = select(600.0, 900.0, is_epic) * bot_zk;
            if push.sandbox_on > 0.5 { suction_radius = min(suction_radius, 160.0 * push.zoom * 0.16); }   // 0.55 still swallowed the whole ocean in the 2-drone fixture
            if dist_sk < suction_radius && dist_sk > 5.0 {
                let n_sk = d_sk / dist_sk;
                let s_sk = 1.0 - dist_sk / suction_radius;
                let tf_sk = 1.0 - tt / 1.2;
				// The normalization is 400 — the ORIGINAL baseline, kept fixed so
				// every advertised multiplier stays observable and so the CSV base
				// is itself a dial. The TechTree scales it from there.
				// SPLIT THE DIFF (Mike 2026-09-01: "it should feel more powerful
				// first time, and just land at same place first upgrade"): the CSV
				// base was 600 (debut 1.5x, Bot Vortex cut ×135% → ×112% to absorb it so
				// m2.1 full stayed on 2.05x); later the same day, with the shock cascade
				// finally live, "early bot pulls like m2 etc feel too weak" — base 900
				// (m2.4 full 3.07x: "2.4 almost was too much"). Landed at base 800 with
				// Bot Vortex ×108%: debut 2.0x, m2.4 full 2.48x — and Pull Strength
				// (m3.4) trimmed ×112% → ×105% ("sucking up from bots just too much
				// also here" at m3.3-3.4), so m3.4 full lands on 2.85x, the old 2.82x
				// ceiling, instead of 3.41x. m3.3 holds m2.4's 2.48x by construction. The
				// strength lives in the FLOOR now and the node is the top-up; a
				// milestone-scoped boost was never an option — it would step DOWN at
				// m3.0, and no drone stat ever drops mid-run.
				// ...and its STRENGTH is pinned to the baseline there for the same reason:
				// the tree's 2.8x is balanced against a dive that removes fish.
				var pull_power = max(push.bot_pull_power, 0.0) / 400.0;
				if push.sandbox_on > 0.5 { pull_power = min(pull_power, 0.35); }   // a toy drone nudges a school, it does not hold the ocean
				// ALL OF M3: the REACH keeps following the camera, the FORCE stops (Mike
				// 2026-09-01 "sucking up from bots just too much also here" at m3.3-3.4,
				// then "m3.2 too much now" once only those two were cut). The m3 cameras
				// sit at zoom 2.8-3.4, so bot_zk is ~1.5-1.6 across the milestone and the
				// tree's 2.5-2.9x was landing as ~3.8-4.6x. Gating the whole milestone
				// keeps the force flat inside M3 (no step at m3.3); the one step is the
				// m3.0 rollover, where the ship and then the whirlpool take over. M2
				// untouched (m2.4 is at zoom ~1.27, lift ~1.03); M4 suction is zeroed.
				// M3 SPLIT (Mike 2026-09-02 "m3 needs more bot pull they feel weak, then
				// m3.3 they feel insane"): the flat 1.0 above left m3.0-3.2 limp (bot_zk's
				// ~1.5 was "too much", 1.0 is "weak" — land between), and from m3.3
				// m4_fling_calm zeroes the OUTWARD blast + hit kick, so the same suction
				// runs unopposed and reads far stronger than the number says. Same gate
				// as fling_calm so the trim lands exactly where the counter-push leaves.
				let m3_late_k = select(1.0, 0.7, push.milestone >= 3.25);
				let force_zk = select(bot_zk, 1.3 * m3_late_k, push.milestone >= 2.95);
				let force_sk = (10000.0 * s_sk * s_sk * s_sk + 3000.0 * s_sk * s_sk) * tf_sk * epic_mult * pull_power * force_zk;
                b.vel += n_sk * force_sk * m4_pop_calm * dt;
            }
        }
    }
}}

// Flash window effects (scanner, cursor suck, ring damage).
// Both cursor variants fire exactly once per beat, on the snare. The ring
// cursor used to add a second blast on the kick MIDI onset (dual-flash) —
// removed: the kick blast read as a phantom extra pulse and the player
// expected one-beat-one-shot to match the scan cursor.
let wave_duration = 0.3;
let ring_wave_duration = 0.1;
// THE SECONDARY FLASH COLLECTS (Mike 2026-08-21 "sometimes you can't collect
// the fish" / "make the secondary flash collect more"): the upgraded ring
// cursor SHOWS two sweeps per beat (cursor.wgsl scan_mult 2) but the kill
// wave only ever ran on the snare — the mid-beat sweep was a lie that
// collected nothing. Fold the cycle at the half-beat for the ring cursor so
// BOTH sweeps carry the same full-strength wave.
// ...but ONLY through M3. From m4.0 the cursor sweeps once per beat (Mike
// 2026-08-23 "for collecting fish m4.0+ just do the one scan not the secondary
// off beat"), so the fold stops here and cursor.wgsl stops drawing the second
// sweep on the same rule.
var flash_cycle = time_in_cycle;
if is_ring_cursor && push.milestone < 3.95 {
    flash_cycle = time_in_cycle % (beat_interval_phy * 0.5);
}
let in_snare_orig = flash_t < wave_duration && !is_ring_cursor;
let in_snare_ring = is_ring_cursor && flash_cycle < ring_wave_duration;
let effective_flash_t = select(flash_cycle, flash_t, in_snare_orig);
let active_wave = select(ring_wave_duration, wave_duration, in_snare_orig);
// While any bot is inside its BLAST window (0..0.35s post-pop — see
// BOT_EVENT_SUPPRESS_DUR in write_push), suppress the cursor's snare effects —
// damage, pull, ring push, splash — so the pop reads as the dominant one and fish
// don't get scooped up by the cursor at the same instant. It deliberately does NOT
// cover the drone's 1.2s suction tail or the ~2s laser sweep: a volley pops the whole
// bank at once, so a longer window left the cursor collecting nothing for most of a
// late-game dive. Lightning is triggered by the same bot pop, so this
// covers the lightning case too. (Earlier version also checked
// push.bot_lightning_on, but that's just the "lightning upgrade unlocked"
// flag — it permanently suppressed the cursor once you bought the upgrade.)
// One bool for the whole dispatch, so the CPU resolves it (write_push, from the
// same pop_times and the same push.time) instead of every fish re-scanning all
// BOT_COUNT bodies every substep.
let bot_event_active = push.bot_event_on > 0.5;
// The NOZZLE suppresses the cursor while GATHERING and through its recovery:
// the holds collect nothing (Mike 2026-08-15 "if you hold left click DO NOT
// kill or collect the fish ever" / "holding left mouse shouldn't scan collect
// at all"). push.suck is a mode here (see write_push): 2 = the LEFT gather
// hold (wide pen), 5 = the RIGHT gulp-hold between bites (full collapse to the
// mouth), 3 = spin-down + the post-release GRACE (still suppressed, so a
// herded school can be released somewhere without the scanner eating it),
// 4 = the beat-timed GULP window (collection back ON — the bite is the
// nozzle's only kill). 1 (sandbox / arcade) is unaffected — those paths never
// re-code it.
// Mode 4 (the gulp window) suppresses the scanner too — the bite kills at the
// MOUTH below, never as a widened cursor stamp.
let nozzle_holding = push.suck > 1.5 && push.suck < 5.5;
let cursor_suppressed = bot_event_active || nozzle_holding;

// NOZZLE MOUTH — the gulp window's kill (Mike 2026-08-15 "massive cursor
// collect feels weird, it should be like sucking in instead"): while the bite
// is live (mode 4), any fish the boosted stream delivers inside the MOUTH pops
// on arrival — a rush of individual swallows at the hub, not one big stamp.
// The spaghetti suck-in render already sells the ingestion. Armor-respecting
// near-instant kill, quill-block precedent.
let gulp_mode = push.suck > 3.5 && push.suck < 4.5;
if gulp_mode && b.pop_time == 0.0 && b.damage < 1.0 {
    let mouth_d = length(b.pos - cursor_world);
    // The mouth is a slice of the bite's own reach, so BIG BITE tiers widen the
    // swallow along with the pull; floored at the cursor footprint so early
    // tiers still eat what lands on the fan.
    let mouth_r = max(push.suck_radius * push.zoom * 0.14, cursor_hit_world);
    if mouth_d < mouth_r {
        let was0_nm = b.damage < 0.01;
        b.damage = min(b.damage + 90.0 * dt * armor_collect_mult(push.fish_armor), 1.0);
        if was0_nm { b.hit_time = t; }
        if b.damage >= 1.0 && b.pop_time == 0.0 {
            b.pop_time = t;
            spawn_zap(id, b.pos, b.tier);
            record_collect(b.pattern, b.flags);
            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
        }
    }
}

// Cursor escape + nervousness — fish under the cursor actively try to GET OUT,
// so scanning doesn't read as "stamping" once the footprint grows with
// zoom/cursor upgrades. Off while the suck tool runs and during bot events.
// push.cursor_flee (CPU, write_push) is a STRENGTH scalar, not a flag: 1.0 is the
// normal response, and the FIRST 8 ROUNDS of the main game run it HOT
// (EARLY_CURSOR_FLEE / EARLY_FLEE_ROUNDS in render.odin) so the opening dives read as
// the scanner SPOOKING the school (Mike 2026-08-26 "the first 3 rounds make the fish
// react more to the scanner", then "instead of first 3 do first 8"). Those rounds used to run it at 0 — sit-and-stamp as the
// early-game assist — but a school that ignores the cursor teaches nothing about
// what the cursor is for. The collect zone is unchanged and the burst is beat-gated
// (fish are taken mid-flee), so a hotter response is more VISIBLE, not less catchable.
// 0 only for the title screen and the demo, which shipped with no cursor flee at all.
// (in_ink: blinded fish never see the cursor coming — INK CLOUD suppresses the
// whole escape/nervousness response.)
if push.cursor_flee > 0.5 && push.cursor_x >= 0.0 && push.damage_radius > 0.0 && push.suck == 0.0 && !cursor_suppressed && !in_ink {
    let nerv_diff = b.pos - cursor_world;
    let nerv_dist = length(nerv_diff);

    // Directed escape: continuous PANICKED flee away from the cursor. The cursor
    // should never be able to sit on a school and stamp it; the player has to
    // chase. Terminal flee speed (through the 4.6/s schooling damping) is the max
    // of two terms:
    //   - footprint-relative: 2.4 footprint-radii/s, so even a huge late-game
    //     cursor is cleared in ~0.4s
    //   - screen-relative floor: 64*zoom u/s = 20% of screen height per second,
    //     a fast visible dart REGARDLESS of cursor size. Without this floor a
    //     small cursor produces a slow flee — milestone 1 starts at zoom_out 0.5
    //     with cursor_size 34, a ~5-world-unit footprint, where footprint-only
    //     scaling collapsed to a ~12 u/s crawl that still read as stamping.
    // The flee bubble gets the same treatment: at least ~20% of the screen around
    // the cursor panics even when the cursor itself is tiny. Per-fish angular
    // spread fans the school out instead of beaming everyone radially.
    let esc_rad = max(cursor_hit_world * 1.6, push.zoom * 30.0);
    if nerv_dist < esc_rad && nerv_dist > 1.0 {
        let esc_n = nerv_diff / nerv_dist;
        let esc_s = 1.0 - nerv_dist / esc_rad;
        let spread_a = (hash11(f32(id) * 7.77) - 0.5) * 1.2;
        let ca = cos(spread_a);
        let sa = sin(spread_a);
        let esc_dir = vec2f(esc_n.x * ca - esc_n.y * sa, esc_n.x * sa + esc_n.y * ca);
        // Beat-gated: NO pre-scatter. Fish hold position until a hair (~2 frames,
        // the smoothstep over the last 3% of the cycle) before the scan, then
        // BURST outward as the scan lands — the scanner collects them mid-flee.
        // The exp tail keeps the burst pushing through the snare window while
        // collection happens, then dies out, so there's no standing exclusion
        // bubble and no telegraphed early dodge (earlier surge-before-the-snare
        // envelopes both read as wrong). Force is ~2x the old sustained value
        // because the whole burst lives inside ~0.3s.
        let beat_phase = time_in_cycle / beat_interval_phy;
        let esc_beat = max(smoothstep(0.97, 1.0, beat_phase), exp(-time_in_cycle * 8.0));
        let esc_v = max(cursor_hit_world * 2.4, push.zoom * 64.0);
        b.vel += esc_dir * esc_v * 9.2 * esc_beat * (0.4 + 0.6 * esc_s) * push.cursor_flee * dt;
    }

    // Nervous twitch in a wider band: per-fish hashed half-second windows so
    // individual fish dart at different moments — organic scatter on top of the
    // deliberate escape. Screen-space stimulus → zoom-scaled.
    let nerv_rad = max(cursor_hit_world * 2.2, push.zoom * 42.0);
    if nerv_dist < nerv_rad && nerv_dist > 1.0 {
        let nerv_win = floor(t * 2.0);
        if hash11(f32(id) * 5.39 + nerv_win * 17.7) < 0.22 {
            let nerv_near = 1.0 - nerv_dist / nerv_rad;
            let nerv_a = hash11(f32(id) * 12.9 + nerv_win * 31.1) * TAU;
            let nerv_dir = vec2f(cos(nerv_a), sin(nerv_a)) * 0.6 + (nerv_diff / nerv_dist) * 0.4;
            b.vel += nerv_dir * 300.0 * push.zoom * nerv_near * push.cursor_flee * dt;
        }
    }
}


// ECHO CHORUS (dolphin prize) has NO physics of its own: the round's first
// drone volley calls the pod, and two beats later every other drone fires its
// REAL volley (rounds.odin → bots_force_volley) — the normal pop machinery
// does all the collecting. The chirp/breath choreography is pure visuals in
// bots.wgsl. (The old per-4-beat cursor scan ring that lived here was too
// weak to finish anything and read as noise — deleted 2026-07-22.)

// SPINE BURST (puffer prize): the 3-beat cursor PULSE made physical — the puffer
// flares 4 quills along the DIAGONALS (NE/NW/SE/SW) that burst OUT from the cursor
// edge and skewer (actually KILL) fish caught in them, a bit past the cursor. The
// 45°-rotated max/min-abs split maps each fish onto its dominant diagonal arm with
// no loop; the triangle bursts to full length fast then holds & fades. Reach past
// the cursor scales by crit_blast_radius (the puffer's tier knob) * zoom.
if push.spine_pulse_t > 0.0 && b.pop_time == 0.0 && !cursor_suppressed {
    let spine_age = t - push.spine_pulse_t;
    if spine_age > 0.0 && spine_age < 0.6 && b.damage < 1.0 {           // window holds through the drawn quills' full extent
        let sp = spine_age / 0.6;
        let grow = smoothstep(0.0, 0.30, sp);                        // quills puff out fast, then hold
        let start_r = cursor_hit_world * 0.9;                        // base tucked just INSIDE the cursor edge — no gap under the drawn quills
        let reach   = cursor_hit_world * 0.55 + push.crit_blast_radius * push.zoom * 0.6;  // reaches the DRAWN quill tips; tier still extends it
        let tip     = start_r + max(reach * grow, 1.0);
        let rel = b.pos - cursor_world;
        let along = length(rel);
        // 8 spokes: angular offset from the nearest spoke, as arc-length at this radius.
        let ang8 = atan2(rel.y, rel.x);
        let seg8 = abs(fract(ang8 / TAU * 8.0 + 0.5) - 0.5);         // 0 on a spoke axis
        let perp = seg8 * (TAU / 8.0) * along;
        let tt8 = clamp((along - start_r) / max(tip - start_r, 1.0), 0.0, 1.0);
        let half_w = cursor_hit_world * 0.26 * (1.0 - 0.6 * tt8);    // WIDER kill, and the tip keeps ~40% width so the whole drawn quill kills, not just its spine
        if along >= start_r && along <= tip && perp <= half_w {
            let was0_sp = b.damage < 0.01;
            b.damage = min(b.damage + 90.0 * dt * armor_collect_mult(push.fish_armor), 1.0);  // INSTANT — anything a quill sweeps over dies at once (Mike: kill the fish in the shape, more damage)
            if was0_sp { b.hit_time = t; }
            if b.damage >= 1.0 && b.pop_time == 0.0 {
                b.pop_time = t;
                spawn_zap(id, b.pos, b.tier);
                record_collect(b.pattern, b.flags);
                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            }
        }
    }
}

// TESLA ARC (stingray prize v6): once per round the mid-round CHARGED drone's
// volley erupts a colossal electric arc (bots.wgsl draws it off the same clock)
// — a HUGE kill wave whose frontier races outward over ~1.1s, frying fish the
// instant the edge reaches them, so the crowd pops one by one in distance
// order. The old velocity shove is GONE (Mike 2026-07-22: "pushes the fish way
// too slow" — the arc KILLS, it doesn't herd); only a tiny crackle-jolt rides
// the frontier. TIMING must mirror bots.wgsl (1.5s window, edge
// expands over 0..1.1s).
if push.tesla_pulse_t > 0.0 && b.pop_time == 0.0 {
    let arc_age = t - push.tesla_pulse_t;
    if arc_age > 0.0 && arc_age < 1.5 {
        let abot = bot_buf[u32(clamp(push.tesla_arc_bot, 0.0, f32(BOT_COUNT - 1u)))];
        let arc_full = (720.0 + 230.0 * (push.tesla_bolt - 1.0)) * prize_cam();
        let arc_r = arc_full * smoothstep(0.0, 1.1, arc_age);   // the kill EDGE — visibly sweeps outward across most of the window
        let dd_a = b.pos - abot.pos;
        let dl = max(length(dd_a), 1.0);
        // Distance-graded lethality (Mike 2026-07-23): the arc KILLS near the bot
        // and only WOUNDS out toward the frontier. Inner half = lethal core (cap
        // 1.0 → pops); outer half = a damage cap that fades 0.85→0.30 with radius,
        // so edge fish flash/injure but never reach 1.0 (survive). Visual/timing
        // (arc_full, arc_r) untouched → bots.wgsl arc looks identical.
        let dn = clamp(dl / arc_full, 0.0, 1.0);
        let is_edge = dn > 0.5;
        let dmg_cap = select(1.0, mix(0.85, 0.30, (dn - 0.5) * 2.0), is_edge);
        if dl < arc_r && b.damage < dmg_cap {
            let was0_tc = b.damage < 0.01;
            b.damage = min(b.damage + 80.0 * dt * armor_collect_mult(push.fish_armor), dmg_cap);   // near-INSTANT fry in the core; toward the edge the cap keeps fish alive (only wounded)
            if was0_tc { b.hit_time = t; }
            if b.damage >= 1.0 && b.pop_time == 0.0 {
                b.pop_time = t;
                spawn_zap(id, b.pos, b.tier);
                record_collect(b.pattern, b.flags);
                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            }
        }
        // Tiny CRACKLE at the frontier: a static-jolt shiver as the wall passes
        // — deliberately weak (~10% of the old shove), pure texture, not a push.
        let wq = exp(-(dl - arc_r) * (dl - arc_r) / (2.0 * 60.0 * 60.0));
        b.vel += (dd_a / dl) * 900.0 * wq * dt;
    }
}

// TESLA ARC v7 — THE LIVE DRONE: the eruption above lights the drone and it
// STAYS lit for the rest of the dive (Mike 2026-08-13, "the electricity just
// stays on that bot until end of round"). A permanent crackling field around
// that one drone frying anything that swims into it — the prize's real body of
// work, where the 1.5s storm was only its ignition. Radius MUST mirror
// bots.wgsl's field (TESLA_LIVE_R there): zoom-scaled, so it holds the same
// share of the screen as the camera pulls back.
if push.tesla_live_t > 0.0 && b.pop_time == 0.0 && t > push.tesla_live_t {
    let lbot = bot_buf[u32(clamp(push.tesla_arc_bot, 0.0, f32(BOT_COUNT - 1u)))];
    let live_r = (55.0 + 14.0 * (push.tesla_bolt - 1.0)) * push.zoom;
    let dd_l = b.pos - lbot.pos;
    let dll = max(length(dd_l), 1.0);
    if dll < live_r {
        let was0_lv = b.damage < 0.01;
        // Fast but not instant: a fish crossing the field visibly cooks (it
        // flashes, then pops) instead of vanishing the frame it touches the rim.
        b.damage = min(b.damage + 6.0 * dt * armor_collect_mult(push.fish_armor), 1.0);
        if was0_lv { b.hit_time = t; }
        if b.damage >= 1.0 && b.pop_time == 0.0 {
            b.pop_time = t;
            spawn_zap(id, b.pos, b.tier);
            record_collect(b.pattern, b.flags);
            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
        }
    }
}

if in_snare_orig || in_snare_ring {
    // Scanner damage (skip near blackhole — it collects its own way).
    // Ring Scanner upgrade switches the hit test from a square AABB to a circle.
    let d_box = abs(b.pos - cursor_world);
    // The collect zone is sized using the exact wobble formula each cursor shape
    // draws with — bracket cursor uses cursor.wgsl's sin(flash_t*18)*exp(-flash_t*4)
    // *0.25, ring cursor uses cursor.wgsl's pulse_spring*0.10. Match them here so
    // the hit area is literally the rendered cursor.
    let scan_wobble_box = sin(flash_t * 18.0) * exp(-flash_t * 4.0) * 0.25;
    let pulse_env_phy = exp(-time_in_cycle * 5.5);
    let pulse_spring_phy = sin(time_in_cycle * 19.0) * pulse_env_phy;
    let scan_wobble_ring = pulse_spring_phy * 0.10;
    let scan_wobble = select(scan_wobble_box, scan_wobble_ring, push.cursor_style >= 0.5);
    let scan_half_world = cursor_hit_world * (1.0 + scan_wobble);
    let in_box    = d_box.x <= scan_half_world && d_box.y <= scan_half_world;
    let in_circle = length(b.pos - cursor_world) <= scan_half_world;
    let in_scanner = select(in_box, in_circle, push.cursor_style >= 0.5);
    var near_bh = false;
    for (var nbh = 0u; nbh < u32(push.blackhole_on); nbh++) {
        if length(b.pos - bot_buf[nbh].pos) < 200.0 { near_bh = true; }
    }
    // Ring cursor: skip the instant whole-circle scanner hit so the radial ring
    // sweep below pops fish one-by-one outward instead of killing them all at once.
    // EVERY CURSOR SWEEPS. The instant whole-box AABB hit is gone: it read as a hard pop
    // rather than a wave, and it was the second of the two kill events on a box snare
    // ("the isntant aabb loks bad it should wave kill and push", Mike 2026-08-01). The
    // expanding wave below is now the ONLY kill for both cursors — square front for the
    // bracket, round for the ring. An earlier attempt at this scattered without collecting
    // because the wave's own shove threw fish outward faster than the front advanced; the
    // fix is in the push itself (it now only touches fish the front has already passed),
    // not in going back to an instant hit.
    let use_scanner = false;
    let is_snare = in_snare_orig || in_snare_ring;
    if use_scanner && in_scanner && b.damage < 1.0 && !near_bh && !cursor_suppressed {
        let was_undamaged = b.damage < 0.01;
        let crit_roll = hash11(f32(id) * 17.3 + floor(t / beat_interval_phy) * 53.7);
        let is_crit_s = crit_roll < push.crit_chance;
        let crit_factor = select(1.0, push.crit_mult, is_crit_s);
        // Flinch: a one-frame dart on the first hit of a scan, so survivors visibly
        // jolt instead of just flashing. Biased AWAY from the cursor (a startle-out,
        // so the scan doesn't read as sucking fish in) with some per-fish jitter.
        // Zoom-scaled and sized to a fraction of the cursor box (~8*zoom units of
        // drift before damping eats it) so flinching fish stay near the collect zone
        // and the snare pulse recaptures them next beat.
        // Same push.cursor_flee scalar as the escape/nervousness above: no startle
        // in the demo, and a HOTTER one in the opening main-game rounds.
        if was_undamaged && push.cursor_flee > 0.5 {
            let away = b.pos - cursor_world;
            let away_n = away / max(length(away), 1.0);
            let jit_a = hash11(f32(id) * 23.7 + floor(t / beat_interval_phy) * 7.9) * TAU;
            b.vel += (away_n * 0.7 + vec2f(cos(jit_a), sin(jit_a)) * 0.3) * 55.0 * push.zoom * push.cursor_flee;
        }
        var scan_add = push.fish_damage * push.scan_damage_mult * beat_damage_mult * crit_factor;
        if push.fish_armor > 0.01 {
            // Armored: only on a NEW snare, capped — so overkill scan power can't one-frame it.
            let new_beat_s = floor(t / beat_interval_phy) != floor(b.hit_time / beat_interval_phy);
            scan_add = select(0.0, min(scan_add, armor_per_beat_budget(push.fish_armor)), new_beat_s);
        }
        b.damage = min(b.damage + scan_add, 1.0);
        let prev_beat = floor(b.hit_time / beat_interval_phy);
        let cur_beat = floor(t / beat_interval_phy);
        b.hit_time = t;
        if prev_beat != cur_beat { atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 1u], 1u); }
        if b.damage >= 1.0 && b.pop_time == 0.0 {
            b.pop_time = t;
            spawn_zap(id, b.pos, b.tier);
            record_collect(b.pattern, b.flags);
            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            // SPINE BURST (puffer prize) is now a beat-synced cursor pulse
            // (push.spine_pulse_t block above) — no crit-triggered blast here.
        }
    }

    // Suck toward cursor during flash — exact 4-weeks-ago formula. Continuous
    // force per frame over the flash window, magnitude 400, linear distance
    // falloff, intensity tapers from full to zero with suck_t over the window.
    // Faded out zoomed far out: this pull (reach 2.5× footprint) and the escape
    // bubble (1.6×) trap survivors in an orbit ring between them — at far zoom
    // that band spans a huge world area and slowly vacuums the population into
    // a pile around the cursor dome. The pull is a close-range capture-feel
    // aid; out there the escape bubble should win.
    let far_fade = 1.0 - saturate((push.zoom - 5.0) / 3.0);
    if !cursor_suppressed && far_fade > 0.0 {
        let flash_diff = cursor_world - b.pos;
        let flash_dist = length(flash_diff);
        let flash_suck_radius = cursor_hit_world * 2.5;
        if flash_dist < flash_suck_radius && flash_dist > 1.0 {
            let suck_t = 1.0 - flash_t / wave_duration;
            // Scale by push.zoom — same reasoning as the ring damage push. Kept at
            // the original subtle 400: any hotter and the scan reads as "fish get
            // sucked IN" instead of a startle — the flinch below should dominate.
            b.vel += (flash_diff / flash_dist) * (1.0 - flash_dist / flash_suck_radius) * 400.0 * push.zoom * suck_t * far_fade * dt;
        }
    }

    // Ring damage. Ring cursor: cap at the visible ring radius (with the
    // same bounce/wobble applied in cursor.wgsl) so collection matches what
    // the player sees frame-by-frame, even during the snare wobble.
    let snare_tail_p = exp(-time_in_cycle * 7.0);
    let ring_bounce = sin(time_in_cycle * 22.0 - 0.25) * snare_tail_p;
    // Cap the radial sweep at exactly the rendered cursor outline:
    //   - scan/box cursor: cursor_hit_world (the bracket half-span)
    //   - ring cursor: cursor.wgsl's pulse_spring*0.10 modulation so the kill
    //     band tracks the visible ring during the snare wobble
    // (The 4-weeks-ago code used 2× cursor_hit_world for scan, but that meant
    // fish outside the visible bracket got collected — the kill shape didn't
    // match what the player sees.)
    let ring_visual_radius = cursor_hit_world * (1.0 + pulse_spring_phy * 0.10);
    let max_radius = select(cursor_hit_world, ring_visual_radius, push.cursor_style >= 0.5);
    let ring_t = effective_flash_t / active_wave;
    let current_radius = ring_t * max_radius;
    let wave_width = max_radius * 0.2;
    let ring_diff = b.pos - cursor_world;
    // The front's shape is the cursor's shape: Chebyshev = square rings for the bracket,
    // Euclidean = round rings for the ring cursor. Same wave, same timing, same push.
    let cheb = max(abs(ring_diff.x), abs(ring_diff.y));
    let is_round_cursor = push.cursor_style >= 0.5;
    let ring_dist = select(cheb, length(ring_diff), is_round_cursor);
    // Ring cursor: per-fish radial jitter so fish at the same actual radius
    // pop at different effective sweep times — organic one-by-one cascade.
    // ±3%, was ±9% (2026-08-28, Mike at the m3.4 ring-scanner handoff: "i feel
    // the cutoff it feels jank ... fish like pop in weird places"): at ±9% a
    // fish nearly a tenth of the cursor OUTSIDE the ring could pop while one
    // inside survived, so the ring's edge — the one thing the eye tracks — lied
    // by up to a fish-school's width. ±3% keeps the cascade texture without a
    // visible boundary violation.
    let radial_jitter = (hash11(f32(id) * 31.7 + floor(t / beat_interval_phy) * 11.3) - 0.5) * (max_radius * 0.06);
    // ZOOMED-IN BODY CREDIT (Mike 2026-08-18 "when i zoom in and collect its
    // wrong"): every kill test here is on the fish's CENTER with no allowance
    // for its body — right at normal zooms where fish are small against the
    // cursor, but zoomed IN a fish's body spans the whole sweep band, so the
    // cursor visibly sits ON a fish whose center never enters the swept circle
    // and nothing pops (repro: sandbox zoom 0.2, 8 beats of 100% snares, zero
    // kills under the ring). Credit the body radius scaled by how big the fish
    // is RELATIVE to the cursor: at ocean m1 sizes (~0.2 of the cursor) the
    // credit is a few percent — the tuned game is effectively untouched — and
    // it approaches the full radius only in the degenerate zoomed-in case.
    // HALF the radius, not the full one: full credit popped a giant fish the
    // moment its EDGE grazed the ring, and the pop flash draws at the fish's
    // CENTER — so kills sprayed in a wide circle around a small cursor ("15
    // random fish in a huge circle, as if it was zoomed out more", Mike
    // 2026-08-18). At half, the front has to reach the middle of the body —
    // the cursor is visibly ON the fish it pops.
    // THRESHOLDED so the MAIN GAME is byte-identical (Mike: "make sure only
    // sandbox was changed"): credit exists only once a fish's radius passes
    // 35% of the cursor's. Every ocean ratio sits below that (m1 ~0.22, m4
    // far smaller; only the sandbox's zoomed-in camera crosses it), so the
    // tuned ocean collect keeps a credit of exactly zero.
    let body_ratio = b.radius / max(max_radius, 0.001);
    let body_credit = b.radius * 0.5 * saturate((body_ratio - 0.35) / 0.4);
    let effective_ring_dist = select(ring_dist, ring_dist + radial_jitter, push.cursor_style >= 1.0) - body_credit;
    let dist_from_ring = abs(effective_ring_dist - current_radius);
    if dist_from_ring < wave_width && effective_ring_dist < max_radius && !cursor_suppressed {
        let ring_strength = 1.0 - dist_from_ring / wave_width;
        let was_undamaged_r = b.damage < 0.01;
        let was_below_r = b.damage < 1.0;
        let crit_roll_r = hash11(f32(id) * 17.3 + floor(t / beat_interval_phy) * 53.7);
        let is_crit_r = crit_roll_r < push.crit_chance;
        let crit_factor_r = select(1.0, push.crit_mult, is_crit_r);
        // Ring cursor: compensate for the disabled instant scanner. Tuned so each
        // fish takes ~2 band-frames to pop — a brief gradual buildup before death
        // instead of an instant kill. Cascade reads more clearly.
        let ring_dmg_boost = select(1.0, 1.8, push.cursor_style >= 1.0);
        // The bracket cursor keeps its OWN upgrade line (scan_damage_mult) — it is still the
        // scanner doing the killing, just delivered as a wave.
        let sweep_dmg_mult = select(push.scan_damage_mult, push.ring_damage_mult, is_round_cursor);
        // THE BRACKET DOES NOT TAPER ITS DAMAGE. ring_strength is 1.0 only at the exact
        // centre of the band and 0 at its edges — right for the ring cursor, whose sweep is
        // meant to feel like a passing wave, but the bracket's AABB hit always applied FULL
        // scan damage to everything inside the box. Inheriting the taper quietly cut early-
        // game damage to a fraction: at m1.0 fish_damage is far below the 0.999 one-shot
        // threshold, so every fish has to be worn down, and a fractional bite meant they
        // never died at all — "m1.0 i cant catch a fish" (Mike 2026-08-01). The bracket now
        // delivers its full damage as the front passes, exactly what the instant hit did;
        // it is still a wave, because the front still arrives at different times.
        let dmg_shape = select(1.0, ring_strength, is_round_cursor);
        // DUTY-CYCLE COMPENSATION for the bracket, at the SQUARE ROOT of the naive ratio.
        // The instant AABB hit damaged every fish in the box on every frame of the snare
        // window; the wave only touches a fish while the front is within wave_width, which
        // is 0.2 * max_radius, so a fish gets about a fifth of the frames it used to.
        // Compensating by the full 5x was wrong and made m1.0 too easy, because what
        // matters is TIME TO KILL, not damage-per-window: the old hit stopped the moment a
        // fish reached 1.0 damage, so it never spent the whole window on any one fish
        // anyway. Multiplying by the full ratio therefore did not restore the old rate, it
        // killed everything ~5x faster. sqrt(5) ~ 2.24 sits between the two measured
        // points — 1.0 read "slighter harder still", 5.0 read "too easy" — and still
        // follows wave_width if that is ever retuned.
        let duty_comp = select(sqrt(max_radius / max(wave_width, 1.0)), 1.0, is_round_cursor);
        var ring_dmg_add = push.fish_damage * dmg_shape * duty_comp * sweep_dmg_mult * beat_damage_mult * crit_factor_r * ring_dmg_boost;
        if push.fish_armor > 0.01 {
            // Armored: the sweep wears the fish down at most once per snare, capped — no
            // instant clear under the ring even with overkill ring power.
            let new_beat_rr = floor(t / beat_interval_phy) != floor(b.hit_time / beat_interval_phy);
            ring_dmg_add = select(0.0, min(ring_dmg_add, armor_per_beat_budget(push.fish_armor)), new_beat_rr);
        }
        // Snare one-shots the whole band on the upgraded ring cursor (kept
        // for capture feel) — visual pop is staggered below so fish animate
        // one-by-one instead of all at once. Only at full cursor power: the
        // sandbox weak-cursor test steps (fish_damage < 1) must accumulate.
        // Armored titanium fish (m4.1 spike) refuse the one-shot — they must be worn
        // down by the ring's accumulating damage above. Resumes once armor eases off.
        // A FULL-POWER SNARE CLEARS AS THE FRONT PASSES — for BOTH cursors now, since the
        // bracket lost its instant AABB hit and this wave is its only kill.
        // This was switched off for one iteration on the theory that it was what made m3.0
        // "just instant kill" instead of a wave. Wrong theory, and it cost catch rate at
        // every milestone — "you seemed to mess up how hard it is to catch fish m1.0"
        // (Mike 2026-08-01). The cascade does NOT come from fish needing several passes; it
        // comes from the FRONT REACHING THEM AT DIFFERENT TIMES. A fish can die the instant
        // the front touches it and the kill still sweeps outward one rank at a time, which
        // is the look. What actually read as an instant clear at m3.0 was the whole-box AABB
        // hit firing at once, and that is already gone.
        // The blackhole_on <= 0 term is GONE (Mike 2026-08-03 "the cursor should
        // actualy stamp out the area under it even if blackhole sucking"): it
        // switched the one-shot off for the ENTIRE abyss — under a vortex the
        // cursor only chip-damaged, and the stream dragged fish away before they
        // died, so the cursor read as doing nothing at exactly the milestones
        // with the most fish. Armored fish still refuse the one-shot.
        let snare_one_shot = is_snare && push.fish_damage >= 0.999 && push.fish_armor < 0.5;
        b.damage = select(min(b.damage + ring_dmg_add, 1.0), 1.0, snare_one_shot);
        let prev_beat_r = floor(b.hit_time / beat_interval_phy);
        let cur_beat_r = floor(t / beat_interval_phy);
        b.hit_time = t;
        if prev_beat_r != cur_beat_r { atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 1u], 1u); }
        if was_below_r && b.damage >= 1.0 && b.pop_time == 0.0 {
            // Stagger pop animation by radial distance + per-fish hash so the
            // simultaneously-killed fish pop one-by-one outward (~0–180ms spread).
            let stagger_radial = (effective_ring_dist / max(max_radius, 1.0)) * 0.11;
            let stagger_jitter = hash11(f32(id) * 7.91 + floor(t / beat_interval_phy) * 3.17) * 0.03;
            let stagger = select(0.0, stagger_radial + stagger_jitter, snare_one_shot);
            b.pop_time = t + stagger;
            spawn_zap(id, b.pos, b.tier);
            record_collect(b.pattern, b.flags);
            atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
            // SPINE BURST is now the beat-synced cursor pulse — no ring-crit blast.
        }
        // PUSH ONLY WHAT THE FRONT HAS ALREADY PASSED. This is why the wave-only kill
        // scattered without collecting: the shove fires on the band, and the band includes
        // fish just AHEAD of the front, so they were thrown outward faster than the front
        // advanced and the wave never caught them ("now feels like fish scatter and nothing
        // collected"). Restricting it to fish already swept means the wave always reaches a
        // fish before anything moves it, and the clearing still happens — it just trails
        // the kill instead of outrunning it.
        let swept = effective_ring_dist <= current_radius;
        // THE KILL IS THE CURSOR'S SHAPE, THE PUSH IS ALWAYS A CIRCLE. ring_dist is
        // Chebyshev for the bracket cursor so the kill front is a proper AABB, but a shove
        // quoted in that metric blows fish out in a SQUARE, which is not how water moves —
        // the clearing has to open radially ("the push out should be a circle but stiill
        // the kill thing is aabb", Mike 2026-08-01). So the push re-derives its own
        // Euclidean distance and falloff, independent of whichever front did the killing.
        let out_d = max(length(ring_diff), 1.0);
        let out_n = ring_diff / out_d;
        let out_str = 1.0 - saturate(out_d / max(max_radius, 1.0));
        if swept && out_d > 1.0 && !cursor_suppressed {
            // Scale by push.zoom so the visual displacement stays consistent
            // across zoom levels. World velocity in world-units; 1 world unit
            // = 320 * push.zoom / screen.y pixels — so multiplying the impulse
            // by push.zoom keeps the on-screen push the same at zoom_out=1
            // (early game) and zoom_out=4+ (late game).
            // 1600 (demo) -> 3400 -> 6000 -> 7500 -> 4500, landing between the demo amount
            // and the cranked one. and ring_strength*ring_strength ->
            // ring_strength (the squared falloff meant only fish dead-centre in the band
            // moved at all). Note this is now doing work that shock propagation used to
            // share — SHOCK_GATE_KEEP is off pending the m4.1 overdraw question — so if
            // propagation ever comes back, this and the splash both want backing off. The squared
            // falloff is the same mistake the core cannon had: strength is 1 at the centre
            // of the kill band and 0 at its edges, so squaring meant only fish on the exact
            // ring line got thrown and the rest of the band barely moved — the snare killed
            // without CLEARING (Mike 2026-08-01: "the cursor snare hits dont move hte fish
            // away enough ... it should kill some fish then go out"). Linear keeps real
            // velocity across the whole band, so the survivors get pushed out with the dead.
            // The push.zoom factor is the correct scaling and is unchanged: 1 world unit is
            // 320*push.zoom/screen.y pixels, so this is the same on-screen shove at the m1
            // camera and the abyss one. Nothing in today's work touched this line — it has
            // always been this weak; it just reads worse now that everything around it moves.
            b.vel += out_n * 4500.0 * push.zoom * out_str * dt * armor_react_mult(push.fish_armor);
        }
    }

    // Splash: fish around the ring feel a brief outward shove on the
    // snare attack — same envelope (snare_pulse) as the cursor's red
    // flash + wobble. Immediate-mode — force ties to per-frame envelope,
    // no scheduled events. Skips fish in the kill band (already shoved
    // hard above) and fish that have already popped this frame.
    // BOTH CURSORS. This was `in_snare_ring && cursor_style >= 1.0`, and in_snare_ring is
    // false for the bracket — so the outward splash, the entire "and then the school
    // scatters" half of a snare, has never fired for the bracket cursor at all. That is why
    // the early-game snare keeps reading as a kill with no clearing no matter how far the
    // band push is raised ("fish dont swim away eneough on snare trigger again", Mike
    // 2026-08-01): the band only touches fish the front has already swept, and outside it
    // nothing was moving. is_snare covers both cursors' windows.
    if is_snare && b.damage < 1.0 && b.pop_time == 0.0 && !cursor_suppressed {
        let snare_pulse_phy = exp(-time_in_cycle * 28.0);
        // Outside the band AND not still waiting to be swept. `outside_band` on its own
        // includes fish AHEAD of the front, and shoving those outward makes them outrun the
        // wave that was about to kill them — which is why the cursor started leaving
        // survivors once this splash was switched on for the bracket cursor ("why cursor
        // not killing all the fish"). A fish is fair game once the front has passed it, or
        // once it is beyond the kill radius entirely and was never going to be caught.
        // Two comparisons — no new per-fragment work.
        let past_front = effective_ring_dist <= current_radius;
        let beyond_kill = effective_ring_dist >= max_radius;
        let outside_band = (dist_from_ring >= wave_width || beyond_kill) && (past_front || beyond_kill);
        // Euclidean, like the band push above: the KILL is the cursor's shape, the CLEARING
        // is always a circle. ring_dist is Chebyshev on the bracket, which would splash the
        // school out in a square.
        let sp_d = length(ring_diff);
        if snare_pulse_phy > 0.05 && outside_band && sp_d > 1.0 && sp_d < max_radius * 1.05 {
            let r_norm = saturate(sp_d / max_radius);
            // Scale by push.zoom for consistent visual splash across zoom levels.
            // 900 (demo) -> 1900 -> 3400 -> 4400 -> 2600, same midpoint call as the band
            // push above. The shove on everything OUTSIDE the kill band, the
            // "and then it goes out" half of a snare. It has to read as one wave with the
            // band push above or the clear stops at the ring's edge.
            let splash_force = 2600.0 * push.zoom * snare_pulse_phy * (1.0 - r_norm) * armor_react_mult(push.fish_armor);
            let perp = vec2f(-ring_diff.y, ring_diff.x) / sp_d;
            let swirl = (hash11(f32(id) * 9.13 + floor(t / beat_interval_phy) * 4.7) - 0.5) * 0.4;
            b.vel += ((ring_diff / sp_d) + perp * swirl) * splash_force * dt;
        }
    }
}

// Stamp the machine light for fish.wgsl (bits 22-25, 0..15). Quantized like the abyss
// light rather than carried in a float, because Body has no spare field and the fish
// pass reads flags anyway.
b.flags |= (u32(saturate(machine_lit) * 15.0) & 15u) << 22u;

// Stamp the satellite clearance (bits 26-29, 0..15) as a FRACTION of the full fan
// spread, which is exactly the form fish.wgsl's vs needs: it multiplies the satellite
// disc radius by this, so 15 = spread freely, 0 = collapse onto the body. Storing the
// fraction rather than the raw distance keeps it meaningful across the whole zoom range
// without a second uniform. Only written when the fan is actually on, so every scene
// below m4.0 keeps its flags byte-identical.
if push.lod_fan > 1.5 {
    // The SAME disc fish.wgsl draws on (fan_disc_scale, shared.wgsl) — the stamped
    // value is a FRACTION of that disc, so measuring it against a narrower span
    // would hand the draw a clearance it does not have and put ghosts back inside
    // sharks. One call, two readers.
    let sat_span = max(b.radius * FAN_SPREAD * fan_disc_scale(push.lod_fan, push.zoom), 0.001);
    let sat_q = u32(saturate(sat_clear / sat_span) * 15.0) & 15u;
    b.flags = (b.flags & ~0x3C000000u) | (sat_q << 26u);
}

bodies[id] = b;
}

// ONE generic circle resolution: push `p` (inverse mass `inv`, radius `r`) out of a
// circle at `op` (radius `orr`, inverse mass `oinv`). Static obstacle = oinv 0 → `p`
// takes the full separation. Used for creature↔creature, creature↔bot, creature↔ship
// — no per-type collision code, just circles.
fn bigbody_push(p: vec2f, r: f32, inv: f32, op: vec2f, orr: f32, oinv: f32) -> vec2f {
    let d = p - op;
    let dist = length(d);
    let md = r + orr;
    if dist < md && dist > 0.01 {
        let tot = inv + oinv;
        if tot > 0.0 { return p + (d / dist) * (md - dist) * (inv / tot) * 0.8; }
    }
    return p;
}

// PUSH_MODE_BIGBODY — one thread per creature body: swim, collide (generically vs
// other bigbodies, bots, and the lab-ship hull), and get collected by the scan
// cursor. All on the GPU; fish bounce off these same bodies in phys_collide.
fn phys_bigbody(id: u32) {
    if id >= MAX_BIGBODY { return; }
    var c = bigbodies[id];
    if c.alive < 0.5 { return; }
    if c.kind >= 30.0 { return; }   // obstacle proxy (bot/ship) — positioned by the CPU, static
    let dt = push.delta;
    let t = push.time;
    let sz = abs(c.size);
    let r = c.radius;

    // Register this creature in the coarse creature grid — into every cell within its
    // wake reach — so each fish reads only its own cell's short list instead of looping
    // all MAX_BIGBODY. Skip mid-slurp bodies (damage>=1): they don't push fish (matches
    // the wake/collide skip). Uses the start-of-frame pos; the +110 reach margin covers
    // the at-most-few-units this body moves this frame.
    if c.damage < 1.0 {
        // clear_mult mirror — the far-zoom widened wake (fish loop) only works if
        // the creature registers into every cell that wake can reach.
        let cg_clear = 1.0 + smoothstep(6.0, 9.0, push.zoom);
        let cg_reach = (r * 2.4 + 110.0) * cg_clear;
        let cg_lo = cg_xy(c.pos - vec2f(cg_reach));
        let cg_hi = cg_xy(c.pos + vec2f(cg_reach));
        for (var gy = cg_lo.y; gy <= cg_hi.y; gy++) {
            for (var gx = cg_lo.x; gx <= cg_hi.x; gx++) {
                let cgb = (u32(gy) * CG_SIZE + u32(gx)) * CG_REC;
                let slot = atomicAdd(&creature_grid[cgb], 1u);
                if slot < CG_STRIDE { atomicStore(&creature_grid[cgb + 1u + slot], id); }
            }
        }
    }

    // Slurp collect (what the gameplay jelly did): once fully damaged the body is
    // sucked into the cursor — accelerating pull, shrinking as it goes — and is
    // consumed on arrival. Movement/collision stop; other bodies and fish ignore
    // it (damage>=1 gates below). vel carries the suck motion so the render side
    // can stretch the body along its travel direction (the spaghetti suck-in).
    if c.damage >= 1.0 {
        let cw = cursor_world_pos();
        let diff = cw - c.pos;
        let dist = length(diff);
        if dist < 15.0 + c.radius * 0.2 || t - c.hit_time > 1.5 {
            // m4.4 finale: a collected WHALE (kind 8) RESPAWNS instead of retiring, so the
            // abyss stays full of whales — collect one and another swims into view, a teeming
            // whale frenzy at the end. (Only whales ever slurp before m4.4 is reached, since
            // the pre-m4.4 lock caps their damage below 1.0.) The slurp shrank size+radius, so
            // restore the whale's spawn dims (CREATURE_FISH_LEN[8]=55 → radius 55*16.8*0.25).
            // ...and push.creature_regen runs that exact frenzy for EVERY collectable
            // through the whole of m4.2 (see GPU_Push.creature_regen): eat a shark and
            // another swims in, so the sub's crowd doesn't drain away as you work it.
            // The spawn dims come back off inv_mass, which the slurp never
            // touches (creatures_place sets it to 1/CREATURE_FISH_LEN[kind], and radius
            // is that length * 16.8 * 0.25) — for the whale that reproduces the 55/231
            // it used to hardcode, so both cases share one restore.
            if u32(c.kind) == 8u || push.creature_regen > 0.5 {
                let aspect = push.screen.x / push.screen.y;
                let view_c = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
                let half = vec2f(aspect, 1.0) * 160.0 * push.zoom;
                let h = init_mix_u32(id + u32(t * 41.0) + 7u);
                let rx = init_rand01_u32(h);
                let ry = init_rand01_u32(init_mix_u32(h ^ 0x9e3779b9u));
                c.pos = view_c + (vec2f(rx, ry) - 0.5) * 1.8 * half;
                let face = select(-1.0, 1.0, rx > 0.5);
                c.vel = vec2f(face, 0.0) * 30.0;
                c.damage = 0.0;
                c.hit_time = 0.0;
                let len = 1.0 / max(c.inv_mass, 0.0001);
                c.size = len * face;
                c.angle = select(3.14159265, 0.0, face > 0.0);
                c.radius = len * 16.8 * 0.25;
                // spawn_t is deliberately NOT re-armed: creatures_place stamps it with
                // anim_time and `t` here is MUSIC time, so writing it would mix the two
                // clocks on a field the render side reads as an age.
            } else {
                c.alive = 0.0;
            }
        } else {
            // Spiral suck-in: a tangential component that tightens as the body
            // closes on the cursor, so it corkscrews in instead of beelining.
            let dirn = diff / dist;
            let perp = vec2f(-dirn.y, dirn.x);
            c.vel = dirn * (300.0 + dist * 6.0) + perp * min(dist * 4.5, 360.0);
            c.pos += c.vel * dt;
            c.angle = atan2(c.vel.y, c.vel.x);
            let shrink = exp(-dt * 3.0);
            c.size *= shrink;
            c.radius *= shrink;
        }
        bigbodies[id] = c;
        return;
    }

    // M4 whirlpool tug: the maelstrom leans creatures off course — clearly
    // AFFECTED, never captured (Mike: "effect the creatures a bit but not like
    // suck in"). A gentle radial+tangential drift, ~3% of the fish pull, scaled
    // down further for the big kinds (inv_mass) so a whale barely notices while
    // a puffer visibly slides. No collect, no spiral-in.
    //
    // CLOSE IN THAT LEAN BECOMES A SLINGSHOT (Mike 2026-08-01: "the creatures
    // also can just go right next to it looks jank"). Two things made a creature
    // able to park on top of a raging vortex:
    //   1. THE DEAD ZONE. The old reach test also required hd > hb.radius * 2.5,
    //      which switched the tug off exactly where the maelstrom is DRAWN
    //      (bots.wgsl paints the swirl disk out to radius*1.75) — the one patch
    //      of water the player is looking at was the one patch with zero force.
    //   2. THE CHARGE GATE. rt.bot_fill decays to a 0.1 floor a few seconds after
    //      you stop working a hole, so `h_spin <= 0.2 → continue` left an idle
    //      vortex — still raging on screen, fish.odin pins its resting spin at
    //      2.2x — doing literally nothing. The veer reads the spin with a FLOOR
    //      instead: a live hole always veers, charging it just makes it fiercer.
    // The near field is a velocity STEER, not another shove: the body's heading is
    // turned toward tangential-plus-outward at a bit above its own cruise, so it
    // whips around the eye and is thrown clear. A steer cannot run away the way
    // two opposed forces do (that oscillation is the other jank — see the wake
    // note in the fish pass), and because the target heading points OUT, no
    // creature can ever be drawn in: still no collect, still no spiral.
    if push.blackhole_on > 0.0 && c.kind < 30.0 {
        for (var hi = 0u; hi < u32(push.blackhole_on); hi++) {
            let hb = bot_buf[hi];
            if hb.radius < 1.0 { continue; }
            // M4.0+ ONLY. The m3.4 Whirlpool capstone also turns blackhole_on on, and
            // its holes keep the original charge gate + dead zone exactly as they were.
            let veer_on = push.milestone >= 3.95;
            let h_spin = select(hb.damage, max(hb.damage, 0.35), veer_on);
            if h_spin <= 0.2 { continue; }
            let to_h = hb.pos - c.pos;
            let hd = max(length(to_h), 1.0);
            let inner = select(hb.radius * 2.5, 0.0, veer_on);
            if hd < push.blackhole_radius && hd > inner {
                let near_h = 1.0 - hd / push.blackhole_radius;
                let dirh = to_h / hd;
                let tangh = vec2f(dirh.y, -dirh.x);   // same CCW sense as the fish swirl
                let heft = clamp(c.inv_mass * 8.0, 0.25, 1.0);
                c.vel += (dirh * 0.020 + tangh * 0.016) * near_h * h_spin * push.blackhole_power * heft * dt;
                // Slingshot: 0 at four hole-radii out, full on the eye, so it ramps
                // smoothly out of the far-field lean instead of switching on.
                let core = select(0.0, 1.0 - smoothstep(hb.radius * 1.2, hb.radius * 4.0, hd), veer_on);
                if core > 0.001 {
                    let spd = max(length(c.vel), 40.0);
                    // ~31° outward off the tangent, at 1.9x the body's own pace.
                    let whip = (tangh * 0.85 - dirh * 0.52) * spd * 1.9;
                    let heft_v = clamp(c.inv_mass * 8.0, 0.15, 1.0);   // whales swing wide, slowly
                    c.vel += (whip - c.vel) * min(core * 7.0 * heft_v * h_spin * dt, 1.0);
                }
            }
        }
    }

    // Movement
    // A creature is written by creatures_place knowing only its FACING, so it enters
    // the round at |vel| = 1 and spends the next second or two accelerating up to pace
    // — the round opens with the seahorse and friends hanging in the water (Mike
    // 2026-07-28: "it needs to predict velocity of seahorse and other things as initial
    // velocity"). Both branches below PREDICT the speed their own integrator converges
    // to and start the body there. spawn_t is stamped from anim_time, so it can only be
    // compared against spin_time — push.time is the music clock and stalls (GPU_Push).
    // Obstacle proxies (kind >= 30) are rewritten by the CPU every frame, so they would
    // read as permanently fresh; they don't swim, so they're excluded.
    let fresh_spawn = c.kind < 30.0 && push.spin_time - c.spawn_t < 0.05;
    if c.kind == 7.0 {   // jellyfish dart (from the old gameplay jelly)
        let cyc = 4.0 + hash11(c.seed * 7.3) * 3.0;
        let phase = fract((t + c.seed * 1.3) / cyc);
        if phase < 0.05 && t - c.dart_t > cyc * 0.5 {
            let ba = hash11(c.seed * 13.7) * 6.28;
            let da = ba + sin(t * 0.08 + c.seed * 2.3) * 2.0;
            c.vel = vec2f(sin(da) * 80.0, abs(cos(da)) * 80.0);
            c.dart_t = t;
        }
        c.vel *= pow(0.97, dt * 60.0);
    } else {
        // Per-kind locomotion, FORCE-based: thrust is a smooth pulse profile
        // over each stroke cycle — NO instant velocity snaps. dart_t rolls
        // forward by exactly one cycle (phase-continuous) and the shaders read
        // it via creature_swim(), so the visible stroke IS the push: the body
        // accelerates while the tail/fin/mantle works, coasts between strokes.
        let k = i32(c.kind);
        let hx = select(-1.0, 1.0, c.vel.x >= 0.0);
        if k == 6 || k == 14 {
            // HOVERERS — seahorse / angler: near-stationary drift.
            let drift = vec2f(hx * 9.0, sin(t * 0.4 + c.seed * 4.0) * 6.0);
            if fresh_spawn { c.vel = drift; }
            else { c.vel += (drift - c.vel) * min(dt * 1.5, 1.0); }
        } else {
            // Stroke cycle per kind. Cruiser cycles = the shader tail-beat
            // period; flapper/jetter cycles = their fin/mantle stroke.
            var cyc = 3.0;     // shark — slow languid whale-like beat
            var force = 200.0;
            var drag = 0.985;
            var d_in = 0.30;   // thrust bump: ramp up to d_in,
            var d_out = 0.75;  //   die out by d_out (fractions of the cycle)
            if k == 0  { cyc = 2.5;    force = 70.0; }     // pufferfish putters
            // Sharks + dolphin GLIDE: light drag holds momentum between strokes
            // (heavy drag + big pulses reads as darting). Forces rescaled so the
            // cruise speed stays put while the per-stroke surge drops to ~±15%.
            if k == 1  { cyc = 3.0;    force = 90.0;  drag = 0.997; }   // shark
            if k == 2  { cyc = 2.6;    force = 125.0; drag = 0.997; }   // dolphin
            if k == 5  { cyc = 2.094;  force = 160.0; }    // eel
            if k == 8  { cyc = 3.0;    force = 115.0; }    // whale
            if k == 9  { cyc = 2.8;    force = 100.0; drag = 0.997; }   // hammerhead
            if k == 10 { cyc = 1.6;    force = 360.0; }    // swordfish sprints
            if k == 11 { cyc = 4.2;    force = 155.0; }    // narwhal
            if k == 15 { cyc = 1.571;  force = 195.0; }    // sea snake
            if k == 3  { cyc = 3.1416; force = 165.0; d_in = 0.25; d_out = 0.6; }   // turtle row
            if k == 4  { cyc = 2.856;  force = 195.0; d_in = 0.3;  d_out = 0.7; }   // ray wing
            if k == 12 { cyc = 4.488;  force = 165.0; d_in = 0.3;  d_out = 0.75; }  // manta soar
            if k == 13 { cyc = 4.5;    force = 720.0; drag = 0.955; }               // squid: mostly still, one punchy jet-dart per long cycle
            // Roll the cycle phase-continuously; stagger fresh spawns by seed.
            if t - c.dart_t > cyc * 2.0 { c.dart_t = t - fract(c.seed * 17.0) * cyc; }
            if t - c.dart_t > cyc { c.dart_t += cyc; }
            let ph01 = clamp((t - c.dart_t) / cyc, 0.0, 1.0);
            var thrust = smoothstep(0.02, d_in, ph01) * (1.0 - smoothstep(d_in + 0.1, d_out, ph01));
            // Cycle MEAN of that pulse, for the spawn prediction below. The bump is 1
            // between d_in and d_in+0.1 and each smoothstep flank contributes exactly
            // half its width, so the mean collapses to 0.5*d_out + 0.04 — the d_in
            // terms cancel.
            var mean_thrust = 0.5 * d_out + 0.04;
            if k == 13 {
                // Jetters (squid): one SHORT punchy jet at the start of the cycle, then it
                // coasts to a stop and STAYS PUT for the rest of the long cycle (Mike: "stay
                // put for a longer time then dart off"). Thrust matches the visual squeeze.
                thrust = smoothstep(0.0, 0.05, ph01) * (1.0 - smoothstep(0.08, 0.22, ph01));
                mean_thrust = 0.125;
            }
            let wob = sin(t * 0.5 + c.seed * 6.1);
            let dirv = normalize(vec2f(hx, wob * 0.35));
            if fresh_spawn {
                // Terminal speed of this integrator: the stroke adds force*thrust*dt and
                // the drag bleeds a fixed FRACTION per frame, so it settles where the
                // cycle-mean thrust balances the drag rate (drag^(60*dt) = e^(-rate*dt)).
                let drag_rate = -60.0 * log(drag);
                c.vel = dirv * (force * mean_thrust / max(drag_rate, 0.001));
            }
            c.vel += dirv * (force * thrust) * dt;
            c.vel *= pow(drag, dt * 60.0);
        }
    }
    var np = c.pos + c.vel * dt;
    // Containment box. ABOVE m4.0 it expands to the visible viewport (mirrors the
    // fish containment in phys_integrate) so creatures fill the zoomed-out screen
    // instead of pressing into a square at the world bounds. Below m4.0 c_half is
    // 0 → this reduces to the original world box [r, BOUNDS-r] (morning behaviour).
    let c_aspect = push.screen.x / push.screen.y;
    let c_view = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
    let c_half = select(vec2f(0.0), vec2f(c_aspect, 1.0) * 160.0 * push.zoom, push.milestone >= 3.95);   // m4.0+ (abyss finale)
    let c_lo = min(vec2f(r), c_view - c_half);
    let c_hi = max(vec2f(BOUNDS - r), c_view + c_half);
    if np.x < c_lo.x { np.x = c_lo.x; c.vel.x = abs(c.vel.x); }
    if np.x > c_hi.x { np.x = c_hi.x; c.vel.x = -abs(c.vel.x); }
    if np.y < c_lo.y { np.y = c_lo.y; c.vel.y = abs(c.vel.y); }
    if np.y > c_hi.y { np.y = c_hi.y; c.vel.y = -abs(c.vel.y); }
    c.pos = np;
    if abs(c.vel.x) > 2.0 { c.size = sz * select(1.0, -1.0, c.vel.x < 0.0); }
    if dot(c.vel, c.vel) > 4.0 { c.angle = atan2(c.vel.y, c.vel.x); }

    // Collision — ONE loop over every body. Creatures, bots, and ships are all just
    // circles with a radius + inverse mass; bigbody_push resolves them uniformly
    // (static obstacles carry inv_mass 0, so the creature takes the full separation).
    // The same pass gathers dolphin podmates (centroid + mean velocity).
    var pod_c = vec2f(0.0);
    var pod_v = vec2f(0.0);
    var pod_n = 0.0;
    for (var j = 0u; j < MAX_BIGBODY; j++) {
        if j == id { continue; }
        let o = bigbodies[j];
        if o.alive < 0.5 || o.damage >= 1.0 { continue; }   // skip bodies mid-slurp
        if c.kind == 2.0 && o.kind == 2.0 {
            let dd = o.pos - c.pos;
            if dot(dd, dd) < 900.0 * 900.0 { pod_c += dd; pod_v += o.vel; pod_n += 1.0; }
        }
        c.pos = bigbody_push(c.pos, r, c.inv_mass, o.pos, o.radius, o.inv_mass);
    }
    // Dolphin pods: dolphins seek each other and travel together — cohesion
    // toward the podmate centroid + heading alignment (separation comes free
    // from the collision push above, so the pod packs without overlapping).
    if c.kind == 2.0 && pod_n > 0.5 {
        let ctr = pod_c / pod_n;
        let dl = length(ctr);
        // Fade the pod steering near the world bounds: the wall bounce flips a
        // dolphin's velocity, but alignment would immediately drag it back
        // toward the pod's into-the-wall heading — the whole pod pins on the
        // edge jittering. Near a wall each dolphin is on its own; the pod
        // reforms once they've bounced clear.
        let edge = min(min(c.pos.x, BOUNDS - c.pos.x), min(c.pos.y, BOUNDS - c.pos.y));
        let pod_w = smoothstep(80.0, 320.0, edge);
        // Dead zone: only seek when actually spread out, so a gathered pod
        // CRUISES together instead of collapsing into a pinwheel around its
        // own centroid; alignment does the work once they're close.
        if dl > 160.0 { c.vel += ctr / dl * min(dl - 160.0, 120.0) * (1.2 * dt * pod_w); }
        c.vel += (pod_v / pod_n - c.vel) * (1.4 * dt * pod_w);
    }

    // Damage like the fish scanner: EVERY weapon bites ON the snare (a short
    // window once per beat), NOT on plain contact — cursor hover, bot lasers +
    // energy burp, bomb blasts, lightning, ship weapons and launcher fire all
    // chew a creature one beat-bite at a time, so the body shader's scan FX
    // (creature_scan_fx) fires per snare. Damage persists (no heal),
    // pops/collects at full — but only for kinds whose bit is set in
    // push.creature_catch_mask (CPU-derived from CREATURE_CATCH_TIER /
    // is_endgame_submilestone in creatures.odin — never milestone decimals here).
    // THE MUSIC'S GRID, not the opener's (Mike 2026-08-23 "the creatures aren't
    // hitting on snare m4.0"): this was pinned to the 96 BPM 1.25s while the M4
    // ocean track runs 133 BPM (0.902s), so from m4.0 every creature bite drifted
    // off the snare it is supposed to land on — the same bug the drone fill beats
    // had. push.beat_interval IS music_beat_interval() (write_push).
    let beat_interval_phy = max(push.beat_interval, 0.001);
    let beat_offset_phy = beat_interval_phy * 0.5;
    var tic = (t - beat_offset_phy) % beat_interval_phy;
    if tic < 0.0 { tic += beat_interval_phy; }
    let snare_w = select(0.3, 0.1, push.cursor_style >= 1.0);   // box vs ring cursor window
    // A LOCKED kind (catch tier not reached — big kinds before their M3.x sub, the
    // whale before the endgame sub) can still be scanned (bites + the x-ray FX)
    // but never collected: any weapon sparks it and builds visible damage so the
    // player SEES it's being worked, but the build is capped at 0.6 (below) and
    // drains back between bites — reading as "hit but won't land". Once its bit
    // flips on it becomes a normal (size-scaled tough) collectible grind.
    // (Obstacle proxies kind 30/31 have mask bits 0 → they stay in the drain arm.)
    var kind_catchable = ((push.creature_catch_mask >> u32(c.kind)) & 1u) == 1u;
    // SEA SNAKE + MANTA — never land one the player never saw (Mike 2026-08-27: "don't
    // capture sea snakes offscreen"). The snake is fast and sinuous enough to
    // spend most of a dive out past the frame (the containment box runs a full
    // off_margin band beyond the visible edge, and bombs/lightning/whirlpools all
    // reach out there), so its chapter kept ticking over on animals that were never on
    // camera. The MANTA has the same hole by geometry instead of speed: its m3.x solo
    // chapter spawns in a box ~2x the visible window (creatures.odin creature_spawn_box)
    // and below m4.0 containment never pulls creatures toward the frame, so ~24 of the
    // 40 solo-sub mantas are off-camera at any time and area weapons were banking them
    // sight-unseen (Mike 2026-08-28: "the manta prize is active even though its not on
    // the screen"). Off-screen either behaves exactly like a LOCKED kind: bites still
    // spark and build, capped at 0.6 and draining — swim it back into frame and the tag lands.
    // The frame is the SAME camera the containment clamp uses (phys_integrate's
    // view_c/half_view: centre minus lab_scroll, half extents aspect*160*zoom), never a
    // hardcoded box — and the body's own radius is the slack, so an animal half in
    // frame still counts as on-screen.
    if kind_catchable && (u32(c.kind) == 15u || u32(c.kind) == 12u) {
        let snake_view_c = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
        let snake_half_view = vec2f(push.screen.x / push.screen.y, 1.0) * 160.0 * push.zoom;
        let snake_off = abs(c.pos - snake_view_c) - snake_half_view - vec2f(r);
        if max(snake_off.x, snake_off.y) > 0.0 { kind_catchable = false; }
    }
    // ALWAYS-BRACKETED kinds: the SEAHORSE (kind 6) is the smallest animal in the water
    // and its brackets are how you find it — so its damage drains to a hair above the
    // bracket gate (creature_bracket.wgsl skips dmg <= 0.005) instead of to zero, and
    // the L-corner frame never goes away. Costs nothing else: every other read of
    // damage tests >= 1.0, and 0.01 draws an effectively empty meter, so an untouched
    // seahorse still reads as untouched. Mirrored by the spawn damage in creatures_place.
    let dmg_floor = select(0.0, 0.01, u32(c.kind) == 6u);
    if !kind_catchable {
        c.damage = max(c.damage - 0.25 * dt, dmg_floor);   // locked kind: always drains, never collects
    } else if t - c.hit_time > 3.0 {
        // Collectibles don't decay WHILE under fire (sticky chip-away), but must never
        // STRAND "full but uncollected": once nothing has bitten this body for a grace
        // window it drains fast so it recedes to a clearly-not-enough bar instead of
        // sitting full forever. Grace (3s) exceeds the longest single-weapon gap (ship
        // beams fire every other beat ≈ 2.5s) + the per-beat cursor gap, so a real
        // in-progress collect (hit_time restamped each snare) is never touched. So a
        // creature EITHER collects under sustained fire or clearly drains back. (Mike.)
        c.damage = max(c.damage - 1.0 * dt, dmg_floor);
    }
    if c.damage < 1.0 {
        var bite = 0.0;   // damage per second
        // CONTINUOUS sources (cursor hover, ship beams) only bite in the snare
        // window; EVENT sources (bot fire, bomb blasts, launcher shots) are
        // already beat-synced by their own triggers, so they bite whenever they
        // actually touch — gating them again made weapons miss creatures.

        // Cursor scan (the original collector — keeps its style-specific window).
        if tic < snare_w && push.damage_radius > 0.0 {
            let cw = cursor_world_pos();
            let cr = push.damage_radius / push.screen.y * 160.0 * push.zoom;
            if length(c.pos - cw) < cr + r { bite += 1.2; }
        }

        // Bots: bomb fireball + blast ring, laser beams + energy burp, lightning AOE.
        if push.bot_count > 0.0 || push.bot_lasers_on > 0.0 || push.bot_lightning_on > 0.0 {
            for (var j = 0u; j < BOT_COUNT; j++) {
                let bj = bot_buf[j];
                if bj.pop_time <= 0.0 { continue; }
                let trig = t - bj.pop_time;
                if trig < 0.0 { continue; }
                let to_c = c.pos - bj.pos;
                let dist_b = length(to_c);
                if bj.tier == 1.0 {
                    // Bomb: anything near the detonation, then the expanding ring.
                    if trig > 0.9 { continue; }
                    let prog = trig / 0.9;
                    if trig < 0.15 && dist_b < 220.0 + r { bite += 4.0; }
                    let ring_d = abs(dist_b - (bj.radius * 0.7 + prog * 1400.0));
                    if ring_d < 140.0 + r { bite += 3.0 * (1.0 - ring_d / (140.0 + r)) * (1.0 - prog); }
                    // The blast SHOVES creatures too (Mike 2026-07-21: "bomb should
                    // effect creatures") — a visible knock, heft-scaled so a puffer
                    // tumbles while a big kind just rocks. ~40% of the fish shove.
                    if dist_b > 1.0 {
                        let heft_b = clamp(c.inv_mass * 8.0, 0.2, 1.0);
                        let dir_b = to_c / dist_b;
                        if trig < 0.15 && dist_b < 220.0 + r {
                            c.vel += dir_b * 2400.0 * (1.0 - dist_b / (220.0 + r)) * heft_b * dt;
                        }
                        if ring_d < 140.0 + r {
                            c.vel += dir_b * 3600.0 * (1.0 - ring_d / (140.0 + r)) * (1.0 - prog) * heft_b * dt;
                        }
                    }
                } else {
                    let hole_bot = j < u32(push.blackhole_on);   // blackhole_on carries the hole COUNT
                    // Per-drone loadout (Drone Bay): this drone's FX vs creatures.
                    let bj_laser = (push.bot_ability_mask.y & (1u << j)) != 0u;
                    let bj_light = (push.bot_ability_mask.x & (1u << j)) != 0u;
                    if bj_laser && !hole_bot && trig < push.laser_duration {
                        // Beam segments vs the body circle (turret fans, spinners sweep).
                        let is_turret = bj.tier == 2.0;
                        // M4 TORRENT RAMP — mirror the fish-kill site: weak turret
                        // beams bite creatures thinner/shorter/softer too.
                        let tw = select(1.0, push.turret_power, is_turret);
                        // Giant beams (M4+) sweep MUCH slower — match bots.wgsl's giant_spin.
                        let giant_spin = select(1.0, 0.25, push.laser_giant > 0.5);
                        // push.spin_time — same sim-clock angle as the drawn beam (see above).
                        // laser_spin_speed <= 0 = the M3+ ALIGNED-FANS signal (see above).
                        var base_angle = push.spin_time * (push.laser_spin_speed + f32(j) * 0.2) * giant_spin + f32(j) * 2.0;
                        if push.laser_spin_speed <= 0.0 {
                            base_angle = 0.0;
                            if push.laser_giant > 0.5 { base_angle = push.spin_time * -push.laser_spin_speed; }
                        }
                        if is_turret { base_angle = bj.pattern; }
                        let lc = u32(push.laser_count);
                        // M4 BEAM LENS: bite along the CURVE the beam visibly takes past a
                        // whirlpool, and not at all past the hole that swallowed it — the
                        // same lensed space the fish kill and the drawn beam use.
                        var to_cl = to_c;
                        if bh_lens_on() { to_cl = bh_lens_world(c.pos) - bj.pos; }
                        for (var li = 0u; li < lc; li++) {
                            let radial_a = base_angle + f32(li) * (TAU / f32(lc));
                            let fan_a    = base_angle + (f32(li) - (f32(lc) - 1.0) * 0.5) * laser_fan_step();
                            let la       = select(radial_a, fan_a, is_turret);
                            let ldir = vec2f(cos(la), sin(la));
                            let proj = dot(to_cl, ldir);
                            let perp = abs(dot(to_cl, vec2f(-ldir.y, ldir.x)));
                            if proj > 0.0 && proj < push.laser_range * (0.5 + 0.5 * tw) && perp < push.laser_width * tw + r
                                && bh_beam_alive(bj.pos, ldir, proj) > 0.5 { bite += 1.6 * tw; }
                            // HAMMER BARRAGE (hammerhead prize): the bolt rows bite
                            // creatures in their band — mirrors the fish-kill bolts
                            // (ONE frozen frame for the barrage: the beam angle at
                            // ignition about the drone's spot at ignition, so the
                            // formation flies straight and does NOT sweep with the
                            // fan or trail the drone).
                            if push.hammer_beam > 0.0 && push.hammer_t > 0.0 && abs(bj.pop_time - push.hammer_t) < 0.15 && !is_turret {
                                let hb_age = t - push.hammer_t;
                                if hb_age > 0.0 && hb_age < HB_FLIGHT {
                                    let hb_n = 3.0 + 3.0 * push.hammer_beam;
                                    let hbc_g = prize_cam();   // mirror the kill block's camera factor
                                    var hfb = push.hammer_spin * (push.laser_spin_speed + f32(j) * 0.2) * giant_spin + f32(j) * 2.0;
                                    if push.laser_spin_speed <= 0.0 {
                                        hfb = 0.0;
                                        if push.laser_giant > 0.5 { hfb = push.hammer_spin * -push.laser_spin_speed; }
                                    }
                                    if is_turret { hfb = bj.pattern; }
                                    let hfa = select(hfb + f32(li) * (TAU / f32(lc)),
                                                     hfb + (f32(li) - (f32(lc) - 1.0) * 0.5) * laser_fan_step(), is_turret);
                                    let hfdir = vec2f(cos(hfa), sin(hfa));
                                    let to_frozen = c.pos - bj.school_center;
                                    let fproj = dot(to_frozen, hfdir);
                                    if fproj > HB_SPACING * hbc_g * 0.5 && fproj < hb_n * HB_SPACING * hbc_g + r {
                                        let hb_k = clamp(round(fproj / (HB_SPACING * hbc_g)), 1.0, hb_n);
                                        let hb_lt = hb_age - (hb_k - 1.0) * HB_STAGGER;
                                        let dtk = max(hb_lt - HB_WINDUP, 0.0);
                                        let fperp = abs(dot(to_frozen, vec2f(-hfdir.y, hfdir.x)));
                                        let hp = clamp(dtk / HB_STRIKE, 0.0, 1.0);
                                        let hb_off = (34.0 + HB_REACH * (1.0 - pow(1.0 - hp, 3.0))) * hbc_g;
                                        let arrive = clamp((dtk - HB_STRIKE) / HB_IMPACT, 0.0, 1.0);
                                        if hb_lt > 0.0 && dtk < HB_STRIKE
                                            && abs(fperp - hb_off) < 30.0 * hbc_g + r { bite += 1.5; }
                                        if arrive > 0.0 && arrive < 1.0
                                            && abs(fperp - (34.0 + HB_REACH) * hbc_g) < arrive * 130.0 * hbc_g + r { bite += 1.0 * (1.0 - arrive); }
                                    }
                                }
                            }
                        }
                    }
                    if bj_laser && !hole_bot && trig > push.laser_duration && trig < push.laser_duration + 0.5 {
                        // Energy burp ring after the beams die.
                        let bprog = (trig - push.laser_duration) / 0.5;
                        let brad = bj.radius * 0.7 + bprog * 800.0;
                        if abs(dist_b - brad) < 80.0 + r { bite += 2.0 * (1.0 - bprog); }
                    }
                    // mirror the fish-kill site: the drawn-arc reach formula
                    let creach = 120.0 * max(push.bot_shock_radius, 0.0) / 80.0 * (bj.radius / 20.0) + 20.0;
                    if bj_light && trig > 0.2 && trig < 2.0 && dist_b < creach + r {
                        bite += 1.2 * (1.0 - dist_b / (creach + r));
                    }
                }
            }
        }

        // MAELSTROM BURST (narwhal prize): the whirlpools' ivory spokes bite
        // creatures too — fold mirrored from the fish kill / bots.wgsl draw.
        if push.maelstrom_burst > 0.0 && push.maelstrom_t > 0.0 && push.blackhole_on > 0.0 {
            let m_bp = (t - push.maelstrom_t) / BURST_T;
            if m_bp > 0.05 && m_bp < 0.85 {
                let m_n = 6.0 + 2.0 * push.maelstrom_burst;
                let m_sp = TAU / m_n;
                for (var mh = 0u; mh < u32(push.blackhole_on); mh++) {
                    let m_hb = bot_buf[mh];
                    let m_to = c.pos - m_hb.pos;
                    let m_d = length(m_to);
                    if m_d < m_hb.radius * 0.3 || m_d > BURST_LEN { continue; }
                    let m_rel = atan2(m_to.y, m_to.x) - m_hb.pattern;
                    let m_fa = abs(fract(m_rel / m_sp + 0.5) - 0.5) * m_sp;
                    if m_fa * m_d < 16.0 + 6.0 * push.maelstrom_burst + r { bite += 1.5; }
                }
            }
        }

        // LIVE WIRE (eel prize): the drone-to-drone kill-current bites creatures
        // crossing it — chain geometry mirrored from the fish kill (lightning-armed
        // drones only, holes skipped like the drawn wire in bots.wgsl). NOT snare-
        // gated: a live current burns CONSTANTLY (Mike) — damage every frame the
        // body touches the wire; the hit_time restamp below still paces the scan
        // FX / zap sparks per beat, and a class-4 spark burst marks the contact
        // point ON the wire.
        if push.eel_wire > 0.0 && push.bot_lightning_on > 0.0 {
            var wwprev = -1;
            for (var wj = 0u; wj < BOT_COUNT; wj++) {
                if (push.bot_ability_mask.x & (1u << wj)) == 0u { continue; }
                if bot_buf[wj].radius < 0.1 { continue; }
                if wj < u32(push.blackhole_on) { continue; }
                if wwprev >= 0 {
                    let wwa = bot_buf[u32(wwprev)].pos;
                    let wwb = bot_buf[wj].pos;
                    let wwab = wwb - wwa;
                    let wwl2 = dot(wwab, wwab);
                    if wwl2 > 1.0 {
                        let wwt = clamp(dot(c.pos - wwa, wwab) / wwl2, 0.0, 1.0);
                        let wwproj = wwa + wwab * wwt;
                        let wwd = length(c.pos - wwproj);
                        let wwire_w = 14.0 + 6.0 * push.eel_wire;
                        if wwd < wwire_w + r {
                            // Continuous burn: tuned against the duty-cycled weapons
                            // (which only bite ~24% of the time) — parking on the
                            // wire chews a big body down in a few seconds.
                            bite += 0.6 + 0.3 * push.eel_wire;
                            if t - c.hit_time > beat_interval_phy * 0.5 {
                                // Zoom-shrunk below zoom 5 like the fish wire sparks
                                // (m3 close zoom made the world-sized burst huge).
                                spawn_blast(id, wwproj, wwproj, (min(r, 70.0) + 26.0) * min(push.zoom / 5.0, 1.0), 0.0, 400.0);
                            }
                            break;
                        }
                    }
                }
                wwprev = i32(wj);
            }
        }

        // VOLLEY ARC (narwhal prize): the beam-to-beam lightning rungs bite
        // creatures caught between the paired volleys — pair scan + station/
        // strike math mirrored from the fish kill above (and bots.wgsl). Burns
        // whenever a live strike touches the body, like the eel wire.
        if push.chain_jumps > 0.0 && push.bot_lasers_on > 0.0 {
            var va_base = 0.0;
            if push.laser_spin_speed <= 0.0 && push.laser_giant > 0.5 { va_base = push.spin_time * -push.laser_spin_speed; }
            let va_lc = max(u32(push.laser_count), 1u);
            var vaprev = -1;
            for (var vj = 0u; vj < BOT_COUNT; vj++) {
                if (push.bot_ability_mask.y & (1u << vj)) == 0u { continue; }
                let vbot = bot_buf[vj];
                if vbot.radius < 0.1 || vbot.tier == 2.0 { continue; }
                if vj < u32(push.blackhole_on) { continue; }
                let v_age = t - vbot.pop_time;
                if vbot.pop_time <= 0.0 || v_age < 0.0 || v_age >= push.laser_duration { continue; }
                if vaprev >= 0 {
                    let vpos = bot_buf[u32(vaprev)].pos;
                    let vgap = vbot.pos - vpos;
                    let vgd = length(vgap);
                    if vgd > 60.0 && vgd < 1900.0 {
                        // LENSED, like the drawn rungs (bots.wgsl samples beam_local
                        // through bh_lens_world) — the arcs curve toward the holes and
                        // the kill must curve with them.
                        var vrel = c.pos - vpos;
                        if bh_lens_on() { vrel = bh_lens_world(c.pos) - vpos; }
                        let v_pop = bot_buf[u32(vaprev)].pop_time;
                        let va_birth = t - max(v_pop, vbot.pop_time);
                        for (var k = 0u; k < va_lc; k++) {
                            let ka = va_base + f32(k) * (TAU / f32(va_lc));
                            let kd = vec2f(cos(ka), sin(ka));
                            let kp = vec2f(-kd.y, kd.x);
                            let gp = dot(vgap, kp);
                            if abs(gp) < 30.0 { continue; }
                            let w_p = dot(vrel, kp) / gp;
                            if w_p < -0.1 || w_p > 1.1 { continue; }
                            let u_p = dot(vrel, kd);
                            let arc_s = 24.0 * push.zoom;
                            let jmax = max(floor(push.laser_range / arc_s), 1.0);
                            let jf = floor(u_p / arc_s);
                            for (var jj = 0u; jj < 2u; jj++) {
                                let rj = clamp(jf + f32(jj), 1.0, jmax);
                                let seed_r = v_pop * 13.7 + f32(k) * 7.7 + rj * 3.9;
                                // FIXED RIPPLE — keep in lockstep with bots.wgsl + fish kill
                                let ig = va_birth - rj * 0.03;
                                if ig <= 0.0 { continue; }
                                let cyc_len = max(push.beat_interval * 0.5, 0.25);
                                let cph = ig / cyc_len - rj * 0.16;
                                if cph <= 0.0 { continue; }
                                if fract(cph) > 0.7 { continue; }
                                let u_i = (rj + (hash11(seed_r * 1.7) - 0.5) * 0.7) * arc_s;
                                // Both beams must be alive at the station — no rung
                                // bridges a swallowed stretch (mirror bots.wgsl).
                                if bh_beam_alive(vpos, kd, u_i) * bh_beam_alive(vbot.pos, kd, u_i - dot(vgap, kd)) < 0.5 { continue; }
                                let bow = (hash11(seed_r * 2.3) - 0.5) * 0.5 * arc_s;
                                let u_c = u_i - sign(gp) * bow * sin(3.14159 * clamp(w_p, 0.0, 1.0));
                                let arc_w = 3.0 * push.zoom * (2.0 + push.chain_jumps);
                                if abs(u_p - u_c) > arc_w + r { continue; }
                                bite += 0.8 + 0.3 * push.chain_jumps;
                                if t - c.hit_time > beat_interval_phy * 0.5 {
                                    let spos = vpos + kd * u_i + kp * gp * clamp(w_p, 0.0, 1.0);
                                    spawn_blast(id, spos, spos, (min(r, 70.0) + 26.0) * min(push.zoom / 5.0, 1.0), 0.0, 400.0);
                                }
                                break;
                            }
                        }
                    }
                }
                vaprev = i32(vj);
            }
        }

		// Ship weapons (hull revealed): main cannon beams, point-defense target
		// zones and the core cannon blast (travel-blended like the fish path).
		// ship_off<0.5 gates the bite to a LIVE hull (1 at M2 milestone<3 and in a
		// ship-off sandbox, render.odin:2124). The demo keeps ship_off=0 but is safe
		// by construction (no creatures / ARMORY_ZOOM 1.5 < the retained zoom>2 term).
        if push.ship_off < 0.5 && push.zoom > 2.0 && tic < 0.3 {
			let ship_snare_idx = u32(max(0.0, floor((t - beat_offset_phy) / beat_interval_phy)));
			if push.ship_w_blue > 0.001 && (ship_snare_idx % 2u) == 1u && push.cursor_x >= 0.0 {
				let aspect_b = push.screen.x / max(push.screen.y, 1.0);
				let sc_b = lab_center(aspect_b) + vec2f(push.ship_pan_x, push.ship_pan_y);
				let beam_bite = main_cannon_coverage(c.pos, r, sc_b, cursor_world_pos(), 0.0, t, push.ship_scale);
				// Primary hull only — the zoom-out sibling fleet is visual, not extra bite.
				// Buffed 0.5 -> 3.5 so the blue cannon CLEARLY collects creatures in a few
				// odd-snare pulses (not ~25s) — within the cursor-1.2 < x < bomb-4.0 band,
				// whale grind kept (collect_tough up to 6). The bite tracks the DRAWN beam:
				// cursor_x>=0 (gated above) holds exactly when mouse_in_window, which also
				// sets ship_lasers_orb>0.5 (post.wgsl beam gate); if that orb is re-wired to
				// a Plug toggle, re-gate this bite on it too or collection goes invisible.
				bite += beam_bite * 3.5 * push.ship_w_blue;
				// THE SNARE CIRCLE, creature edition (Mike 2026-08-25: "the
				// creatures also should be effected by the radius a bit"). Same
				// zoom-scaled disc the fish path collects in under the cursor
				// shockwave — mirror its radius exactly, keep in sync. "A bit":
				// 2.2 vs the beam's 3.5 — the same ~25s trap the beam bite's
				// 0.5 -> 3.5 buff documents applies here (a 1.2 circle needed
				// 10-40 snares parked dead-centre, unfeelable), so a centred
				// small kind lands in a few snares, a beam-tagged one still
				// dies fastest, and collect_tough (up to 6 on the big kinds)
				// keeps the whale-grind pacing intact.
				let snare_r = max(150.0, 90.0 * push.zoom);
				let snare_d = length(cursor_world_pos() - c.pos);
				if snare_d < snare_r + r {
					bite += 2.2 * (1.0 - snare_d / (snare_r + r)) * push.ship_w_blue;
				}
			}
			if push.ship_w_small > 0.001 && (ship_snare_idx % 2u) == 0u {
                let aspect_s = push.screen.x / max(push.screen.y, 1.0);
				let sc = lab_center(aspect_s) + vec2f(push.ship_pan_x, push.ship_pan_y);
                for (var j = 0u; j < SMALL_TURRET_COUNT; j++) {
                    let tpw = small_turret_target(j, t, sc);
                    if length(tpw - c.pos) < 80.0 + r { bite += 2.0 * push.ship_w_small; }
                }
            }
			if push.ship_w_core > 0.001 && (ship_snare_idx % 2u) == 1u && push.cursor_x >= 0.0 {
                let dd_core = length(cursor_world_pos() - c.pos);
                let ccr = 110.0 * push.zoom;
                if dd_core < ccr + r { bite += 2.5 * (1.0 - dd_core / (ccr + r)) * push.ship_w_core; }
            }
        }

        // CLOSING SWEEP (manta prize): creatures REACT to the drilling head —
        // too big to gulp, they get visibly SHOVED out of its line as it bores
        // past (Mike 2026-07-24 "creatures need to clearly react"). It is the
        // only prize effect that touches creatures; the rest are fish-only or
        // pure visual. Phase clocks mirror phys_prize_damage.
        for (var j = 0u; j < PRIZE_FLASH_MAX; j++) {
            let pj = launch_buf[j];
            if pj.radius < 0.001 { break; }        // packed run ends here
            if u32(pj.tier) != 116u { continue; }
            let saf = pj.pattern;
            let sw_R16 = pj.radius * 1.4;
            let sw_dir16 = select(1.0, -1.0, pj.school > 0.5);
            let sw_prog16 = clamp((saf - 0.15) / 0.58, 0.0, 1.0);
            let hx16 = pj.pos.x + mix(-0.88, 0.88, sw_prog16) * sw_dir16 * sw_R16;
            let mr16 = 160.0 * push.zoom * (0.16 + 0.05 * clamp(push.manta_wake, 1.0, 3.0));
            let dd16 = c.pos - vec2f(hx16, pj.pos.y);
            let d16 = max(length(dd16), 1.0);
            if saf > 0.15 && saf < 0.73 && d16 < mr16 * 3.0 {
                // a firm but composed bow-wave: creatures visibly yield out of
                // the drill's line without getting launched across the screen
                // (the 4.5k + point-blank-9k version sent them "way too crazy")
                let w16 = 1.0 - d16 / (mr16 * 3.0);
                // part AROUND the head: mostly-vertical push away from its line
                // (ay never cancels — no zero-length normalize)
                let ay = select(-1.0, 1.0, dd16.y >= 0.0);
                let away = normalize(vec2f(dd16.x * 0.2, dd16.y + ay * 30.0));
                c.vel += away * 1400.0 * w16 * w16 * push.delta;
            }
        }

        if bite > 0.0 {
            // Creatures are TOUGHER than fish — collection takes sustained fire,
            // scaled by body size so the big catches (whales) are a real grind
            // while small drifters still give way fairly quickly. (Fish are
            // unaffected; this is only the bigbody collection path.)
            // A bare cursor hover was landing small drifters in ~5s — too easy, so
            // rounds emptied of catchable creatures too fast. Ramp the toughness FLOOR
            // up from M2 on (M1 stays demo-identical: m_tough==0 through all of M1)
            // so a lone hover is a real sustained grind and your bots/ship/prizes are
            // what make collecting brisk. Big catches already sit at the 6.0 ceiling,
            // so this only lifts the trivially-easy small kinds — the clamp caps the rest.
            let m_tough = clamp(push.milestone - 2.0, 0.0, 2.0);   // 0 @≤M2.0 → 2.0 @M4.0+
            var collect_tough = clamp(1.5 + sz / 10.0 + m_tough * 0.9, 1.5, 6.0);
            // Endgame whale: the abyss is PACKED with whales, so make them a bit easier to land
            // (3.0 vs the size-based 6.0) — the frenzy should pay off, not be a slow grind one
            // whale at a time. Still tougher than a fish, just not the full prestige wall.
            if u32(c.kind) == 8u && kind_catchable { collect_tough = 3.0; }
            // Squid (kind 13) was too hard to land as a big kind — ease its collect so
            // it doesn't grind like a whale (Mike). Still tougher than a fish.
            if u32(c.kind) == 13u && kind_catchable { collect_tough = min(collect_tough, 2.2); }
            // Eel (kind 5) is the m3.0 catch target and it is a THIN ribbon — its
            // six sub-circles are r~0.11 of the body, so sustained fire keeps
            // sliding off a shape that is barely wider than the fish around it.
            // At its size (6 fish-lengths) the ramp put it at 3.0 tough, which
            // read as a grind on the one animal the m3.0 capture ring can ask
            // for. Flat 0.5 (same "the hunt is finding them, not grinding one"
            // logic as the sea snake below): once a beam tags an eel it lands.
            if u32(c.kind) == 5u && kind_catchable { collect_tough = 0.5; }
            // Sea snake (kind 15) is small, fast and sinuous — sustained fire barely
            // sticks, so at ~2.0 tough it was the hardest small catch in M2 (Mike
            // 2026-07-31 "too hard to catch"). Keep the 12-count chapter (journal
            // M2_SET) but drop the per-body damage needed way down: each snake pops
            // fast once tagged, the hunt is finding 12, not grinding one.
            // 0.6 -> 0.15 (Mike 2026-08-03, again): 0.6 still meant ~2s of held
            // cursor per body, and at 12 specimens that is the whole chapter spent
            // holding still on an animal that never stops moving.
            // 0.15 -> 0.3 (Mike 2026-08-09, "too easy"): one snare bite landing it
            // overshot — the snake popped before it even read as a chase. 0.3 is
            // ~1s of contact: a real tag on a moving target, still nothing like
            // the 0.6 hold-grind.
            // 2026-08-25: the flat 0.3 became a CPU-side ramp (push.snake_tough,
            // seasnake_collect_tough): 0.3 on the first find up to 1.5 as the set
            // fills, so the chapter spreads across the sub instead of insta-
            // collecting in the first minute. Progress is derived CPU-side —
            // never re-derive chapter state in a shader.
            if u32(c.kind) == 15u && kind_catchable { collect_tough = max(push.snake_tough, 0.05); }
            // BACKLOG kind (its catch sub has passed with the chapter still open):
            // ONE SHOT. Drop the grind to the floor so a single hit lands it — the
            // mop-up is meant to be trivial per animal, while the chapter still asks
            // for its full specimen count (creature_backlog, CPU-derived mask).
            let kind_backlog = ((push.creature_easy_mask >> u32(c.kind)) & 1u) == 1u;
            if kind_backlog && kind_catchable { collect_tough = 0.05; }
            // HARD kind (creature_hard_mask — the m3.0 dolphin before the TORRENT
            // unlock, and the m4.0 NARWHAL for its whole catch sub): catchable, but a
            // real fight. The narwhal pairs this with a chapter cut to 10 specimens
            // (journal M3_SET) — few, but each one earned. Pinned LAST and as a flat value so
            // neither the 6.0 size ceiling above nor the backlog collapse just before
            // can soften it — carrying the chapter into the next sub must not turn the
            // pod into free one-shots while the torrent is still unbought.
            let kind_hard = ((push.creature_hard_mask >> u32(c.kind)) & 1u) == 1u;
            // The NARWHAL keeps a HARDER flat 12.0 than the dolphin's dial (8.0 by
            // default, see below). Both are "a real
            // fight", but they are paid for differently: the dolphin's is a WALL you
            // buy your way past (the torrent clears the mask the same sub), while the
            // narwhal's is the whole chapter's texture — its set is only 10 (journal
            // M3_SET), so the tough value multiplies straight into the sub's length.
            // Measured on a cursor sweep at m4.0: 18.0 landed 2 narwhals in 120s, which
            // is 10 x ~60s — a LONGER chapter than the 24-at-6.0 it replaced, the exact
            // opposite of "require way less". 12.0 is 2x the size ceiling per animal and
            // still lands the set well inside the sub.
            // The DOLPHIN's value is the CPU dial push.hard_tough (creature_hard_tough
            // → game_vars "dolphin_tough"); the shader never owns a balance number.
            if kind_hard && kind_catchable { collect_tough = select(max(push.hard_tough, 0.05), 12.0, u32(c.kind) == 11u); }
            // Locked kind (catch tier not reached): take FULL bite damage so it sparks and
            // the scan FX fills — the player clearly sees weapons working it — but cap the
            // build well short of 1.0 so it can NEVER complete the collect here. With the
            // per-frame decay above it pulses up under fire and drains off, reading as
            // "hit but won't land." Catchable: full 1.0.
            let dmg_cap = select(0.6, 1.0, kind_catchable);
            c.damage = min(c.damage + bite * dt / collect_tough, dmg_cap);
            // Restamp ONCE per beat (not per frame) so the shader's bite pulse +
            // scan sweep fire cleanly on each snare instead of freezing at t=0
            // for the whole window. Every bite also bursts real zap sparks at
            // the body (the collect zap, fired early), not just the final pop.
            if t - c.hit_time > beat_interval_phy * 0.5 {
                c.hit_time = t;
                spawn_zap(id, c.pos, 0.0);
                if kind_catchable { atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 2u], 1u); }
            }
            // Only collectible, unlocked kinds can reach 1.0 — never-catchable bodies are
            // capped at dmg_cap above (their meter visibly tops out and drains back).
            if c.damage >= 1.0 {
                if kind_catchable {
                    // Fully damaged: start the slurp (handled at the top next frame) and
                    // record the catch now — hit_time doubles as the pop start (timeout).
                    // Every creature kind has its own collect bucket (jelly keeps 36;
                    // big kinds 9..15 record into 46..52).
                    c.hit_time = t;
                    spawn_zap(id, c.pos, 0.0);
                    let ck = u32(c.kind);
                    var pat = f32(JELLY_PATTERN);
                    if ck != 7u { pat = f32(CREATURE_PATTERN_BASE + select(ck, ck - 1u, ck > 7u)); }
                    record_collect(pat, 0u);
                    // Slurp SFX: every creature kind (jelly included) uses the jellyfish
                    // collect sound — bump the jelly_collect counter (+3) that drives
                    // play_jelly_collect on read-back (native + web).
                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 3u], 1u);
                } else {
                    c.damage = 0.95;   // locked: never pops — decays back instead (backstop; the 0.6 cap normally prevents this)
                }
            }
        }
    }

    bigbodies[id] = c;
}

// PUSH_MODE_PRIZE_DMG — creature-prize catch/shove zones. Every slot is a FLASH
// (tier = 100 + type, pattern = age 0→1) — ink blots, the CONSTRICTOR coil, the
// MEDUSA bloom and its droplets, the manta CLOSING SWEEP.
//
// ONE THREAD PER FISH, walking the live slots. The old form (64 lanes per slot
// sweeping the contact-grid neighbourhood) had a worst case of ~150 cells x 16
// chain steps per lane — big enough that FXC refused to unroll it (X3511, the
// D3D12 boot crash) and old FXC spent minutes trying. Per fish the loop is tiny:
// live slots, first empty slot breaks. Every force/catch expression below is
// VERBATIM from the sweep version, and the cell-square clip reproduces the old
// neighbourhood bound exactly — same fish eligible, same numbers applied. The
// only deltas are corrections of silent artifacts: no more 16-per-cell chain
// drops in dense clumps, and overlapping blasts apply in slot order instead of
// racing.
fn phys_prize_damage(gid: u32) {
    if gid >= BODY_CAP { return; }
    // Slot loop deliberately not indented: everything to the tail brace ran
    // per-slot before and keeps its indentation so the diff shows structure
    // only, never formulas.
    for (var slot = 0u; slot < arrayLength(&launch_buf); slot++) {
    let p = launch_buf[slot];
    if p.radius < 0.001 { break; }                  // packed [0..live): first empty slot ends the run
    let etype = u32(p.tier) - 100u;

    // Blast ring: position + width of the expanding shock front.
    let af = p.pattern;                              // blast age fraction 0→1
    let ring_r = p.radius * (0.15 + af * 1.05);
    let band = max(p.radius * 0.30, 12.0);
    let kick = 900.0;                                // ring impulse
    // Blast collect zone: fish caught in the early fireball get popped.
    let col_r = p.radius * 0.5 * LAUNCH_COLLECT_SCALE;   // pop fewer fish in the fireball; ring render is untouched

    var reach = ring_r + band * 2.5;
    if etype == 15u { reach = max(reach, p.radius * 2.4 + 16.0); }   // pop droplet: grid sweep must cover its catch ring at every age

    var pos = p.pos;
    // CLOSING SWEEP (manta prize, etype 16): the flash is one screen-wide pass
    // on the CURSOR'S LINE (the quad centre y IS the line) — the catch is a
    // disc traveling with the drilling head, so the grid sweep recenters on
    // the head each frame instead of covering the (huge) quad. Phase clocks
    // mirror launcher.wgsl kind 116 — keep LOCKED: telegraph af 0..0.15 (no
    // head yet), crossing prog = clamp((af-0.15)/0.58, 0, 1), x = mix(-0.88,
    // 0.88, prog)*dir in units of the quad half-extent R = p.radius*1.4,
    // y = 0; seed = dir (0=right). sweep_mouth_r = the gulp disc radius
    // (== the drawn maw crescent); reach covers the 3x suction zone.
    var sweep_mouth_r = 0.0;
    var sweep_gate = 1.0;
    if etype == 16u {
        let sw_R = p.radius * 1.4;
        let sw_dir = select(1.0, -1.0, p.school > 0.5);
        let sw_prog = clamp((af - 0.15) / 0.58, 0.0, 1.0);
        let sw_x = mix(-0.88, 0.88, sw_prog) * sw_dir;
        sweep_mouth_r = 160.0 * push.zoom * (0.16 + 0.05 * clamp(push.manta_wake, 1.0, 3.0));
        pos = p.pos + vec2f(sw_x * sw_R, 0.0);
        reach = sweep_mouth_r * 7.0 + 40.0;   // covers the (huge) suction zone
        // ARRIVAL GATE — same ramp as the tube churn's sw_gate (fish pass, keep
        // locked): the head starts 1.45 view half-widths OFF-SCREEN while the
        // 7-mouth inhale below already reaches well into the frame, so on-screen
        // fish visibly bent toward nothing seconds before the maw appeared
        // (Mike 2026-08-28 "manta i think ws moving fish around before its
        // there"). Grip ramps in with how far the head has actually entered the
        // frame — and back out as it exits the far side.
        let sw_vc = center() - vec2f(push.lab_scroll_x, push.lab_scroll_y);
        let sw_halfw = (push.screen.x / push.screen.y) * 160.0 * push.zoom;
        sweep_gate = smoothstep(0.0, 0.16, (sw_halfw - abs(pos.x - sw_vc.x)) / max(sw_halfw, 1.0));
    }
    let cc_q = fcell_xy(pos);
    let cx = cc_q.x;
    let cy = cc_q.y;
    // The sweep rides the CONTACT grid, whose cells no longer grow with the camera, so
    // a flat 20-cell cap would have quietly halved the world reach of every prize at m4.
    // Budget in WORLD units instead: the old cap was 20 stretched cells, so scale it by
    // how much finer this grid is. Same ground covered, same fish visited (more cells,
    // proportionally fewer fish in each) — the cap is unchanged in every unit that
    // matters. Ceil so it can never round down to nothing.
    let cell_budget = i32(ceil(20.0 * grid_ws() / fgrid_ws()));
    let cells = clamp(i32(ceil(reach / CELL_SIZE)), 1, cell_budget);
    {
        // EXACT old eligibility: the sweep visited the (2*cells+1)^2 cell square
        // around the blast (budget clamp included), so a fish was touchable iff
        // its contact cell sits inside that square. Same test, inverted.
        {
            let myc = fcell_xy(bodies[gid].pos);
            if abs(myc.x - cx) <= cells && abs(myc.y - cy) <= cells {
                let j = gid;
                if j < BODY_CAP {
                    let f = bodies[j];
                    if f.radius >= 0.1 && f.pop_time <= 0.0 {
                        let dd = f.pos - pos;
                        let dist2 = dot(dd, dd);
                        // INK CLOUD (squid prize, etype 9): a lingering blot, not
                        // a shock front — fish inside are slowed and tick
                        // damage-over-time for the cloud's whole life (the
                        // blind/no-flee half lives in phys_finalize off
                        // push.ink_data). Tier scaling arrives baked into
                        // radius/life by the CPU spawner. VENOM (etype 10) is
                        // visual-only here — its mechanic is the poison contagion
                        // applied by the bomb-ring block.
                        if etype == 9u {
                            let d = max(sqrt(dist2), 1.0);
                            if d < p.radius {
                                let s_cl = 1.0 - d / p.radius;
                                let fade_cl = 1.0 - af * af;
                                if push.suck == 0.0 { bodies[j].vel *= 1.0 - 1.6 * s_cl * fade_cl * push.delta; }   // slow, unless the suction owns them
                                let was0_cl = f.damage < 0.01;
                                bodies[j].damage = min(f.damage + 0.6 * s_cl * fade_cl * push.delta, 1.0);
                                if was0_cl { bodies[j].hit_time = push.time; }
                                if bodies[j].damage >= 1.0 {
                                    bodies[j].pop_time = push.time;
                                    bodies[j].hit_time = push.time;
                                    spawn_zap(j, f.pos, f.tier);
                                    record_collect(f.pattern, f.flags);
                                    atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                                }
                            }
                        } else if etype == 10u {
                            // venom flash: no fish interaction (contagion is elsewhere)

                        } else if etype == 12u {
                            // SOMERSAULT ENGULF (manta prize): the player drew a
                            // closed loop — everything inside the drawn circle is
                            // GULPED. Guaranteed catch, zero shove (LAW: prizes
                            // never move fish); the wings close over the first
                            // 60% of the blast life, then it's done.
                            let d = max(sqrt(dist2), 1.0);
                            if af < 0.6 && d < p.radius {
                                bodies[j].damage = 1.0;
                                bodies[j].pop_time = push.time;
                                bodies[j].hit_time = push.time;
                                spawn_zap(j, f.pos, f.tier);
                                record_collect(f.pattern, f.flags);
                                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            }
                        } else if etype == 13u {
                            // MEDUSA BLOOM pop: curve-synced to the WGSL bang (af 0.10 +
                            // cubic ease-out) — the whole CATCH lands in ~0.2s as one mass
                            // pop, and survivors at the front get SHOVED by the displaced
                            // water (Mike-authorized law relaxation, stingray-style: the
                            // water must visibly react or the pop reads as a ghost).
                            let d = max(sqrt(dist2), 1.0);
                            let bt13 = clamp((af - 0.10) / 0.35, 0.0, 1.0);
                            let wave = p.radius * (1.0 - pow(1.0 - bt13, 3.0));
                            let band13 = max(p.radius * 0.18, 40.0);
                            if af < 0.6 && d < wave {
                                bodies[j].damage = 1.0;
                                bodies[j].pop_time = push.time;
                                bodies[j].hit_time = push.time;
                                spawn_zap(j, f.pos, f.tier);
                                record_collect(f.pattern, f.flags);
                                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            } else if d < wave + band13 * 2.5 && bt13 > 0.0 {
                                let w13 = exp(-(d - wave) * (d - wave) / (2.0 * band13 * band13));
                                bodies[j].vel += (dd / d) * 9000.0 * w13 * (1.0 - af) * push.delta;
                            }
                        } else if etype == 15u {
                            // MEDUSA BLOOM pop DROPLET: a real flying gel particle — a
                            // small moving catch zone that pops every fish it passes on
                            // its ~0.6s flight. This is what makes the squirt DO things:
                            // each droplet mows a line through the school.
                            let d = max(sqrt(dist2), 1.0);
                            if af < 0.92 && d < p.radius * 2.4 + 16.0 {
                                bodies[j].damage = 1.0;
                                bodies[j].pop_time = push.time;
                                bodies[j].hit_time = push.time;
                                spawn_zap(j, f.pos, f.tier);
                                record_collect(f.pattern, f.flags);
                                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            }
                        } else if etype == 16u {
                            // CLOSING SWEEP (manta prize): the head KILLS NOTHING.
                            // It only inhales — fish ahead of it are yanked into
                            // the bore and ride the spiral until the whole tube
                            // detonates at af 0.73, where the per-fish churn block
                            // in the fish pass pops every gathered fish at once
                            // (Mike 2026-07-24 "the head is still killing fish, we
                            // want as many fish to go in spiral as possible" — a
                            // maw that eats on contact empties the tunnel behind
                            // it, so there was nothing left to blow up).
                            // dd measures from the head (pos was recentred above).
                            // Off while the player's suction owns them.
                            let d = max(sqrt(dist2), 1.0);
                            if af > 0.15 && af < 0.73 && push.suck == 0.0 && d < sweep_mouth_r * 7.0 {
                                // HUGE reaction (Mike 2026-07-24): fish get
                                // YANKED toward the maw from 7 mouth-radii out
                                // — whole streams visibly bend into the drill's
                                // path (30k out-muscles schooling + drone pulls;
                                // the stingray lesson: live-mix forces must be
                                // huge to read).
                                // Spring + DAMPER, never a raw shove: a constant
                                // 30k acceleration slingshot them straight past
                                // the bore and they piled up dead-stuck on the
                                // ceiling (Mike 2026-07-24 "a bunch getting stuck
                                // at top that should do nothing"). Damping bleeds
                                // the approach speed so they settle INTO the tube.
                                let w = 1.0 - d / (sweep_mouth_r * 7.0);
                                bodies[j].vel += (-dd / d) * 24000.0 * w * w * sweep_gate * push.delta;
                                bodies[j].vel -= bodies[j].vel * 3.5 * w * w * sweep_gate * push.delta;
                                // (the old wake EJECTION is gone — everything near
                                // the tunnel gets sucked IN now, via the per-fish
                                // tube-intake block in the fish pass)
                            }
                        } else {
                            // MEDUSA BLOOM idle floater (etype 14) and anything
                            // unhandled: the plain shock-front blast.
                            let d = max(sqrt(dist2), 1.0);
                            if af < 0.5 && d < col_r {
                                // Caught in the fireball → collected.
                                bodies[j].damage = 1.0;
                                bodies[j].pop_time = push.time;
                                bodies[j].hit_time = push.time;
                                spawn_zap(j, f.pos, f.tier);
                                record_collect(f.pattern, f.flags);
                                atomicAdd(&collect[COLLECT_COUNTERS_OFFSET + 0u], 1u);
                            } else if d < reach {
                                // Shock front: a gaussian band of force racing outward
                                // (inward for the vortex implosion), fading as it dies.
                                let w = exp(-(d - ring_r) * (d - ring_r) / (2.0 * band * band));
                                let fade = 1.0 - af * af;
                                bodies[j].vel += (dd / d) * kick * w * fade * push.delta;
                            }
                        }
                    }
                }
            }
        }
    }
    }   // for-slot (deliberately un-indented, see the loop's opening comment)
}

@compute @workgroup_size(64)
fn main(@builtin(global_invocation_id) gid: vec3u) {
    let id = gid.x;

    switch push.mode {
        case PUSH_MODE_INTEGRATE: { // integrate (fish+jelly) + clear grid + clear school grid
            phys_integrate(id);
        }
        case PUSH_MODE_INIT: { // GPU fish initialization
            phys_init(id);
        }
        case PUSH_MODE_SCATTER: { // scatter - collision grid + school grid accumulation
            phys_scatter(id);
        }
        case PUSH_MODE_COLLIDE: { // collision (fish + jelly merged)
            phys_collide(id);
        }
        case PUSH_MODE_FINALIZE: { // finalize position+velocity + swim + mark damage
            phys_finalize(id);
        }
        case PUSH_MODE_BIGBODY: { // GPU creature bodies (swim + collide + collect)
            phys_bigbody(id);
        }
        case PUSH_MODE_PRIZE_DMG: { // creature-prize catch/shove zones
            phys_prize_damage(id);
        }
        default: {}
    }
}
