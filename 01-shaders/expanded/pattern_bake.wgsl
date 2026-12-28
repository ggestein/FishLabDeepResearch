// Analysis expansion, not the shipped file.
// Compute shader: bake expensive fish pattern types into a texture array
// Dispatched once at startup — output is RG16Float via pack2x16float to storage buffer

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

@group(0) @binding(0) var<storage, read> params: array<vec4f>;
@group(0) @binding(1) var<storage, read_write> output: array<u32>;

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

@compute @workgroup_size(16, 16, 1)
fn main(@builtin(global_invocation_id) gid: vec3u) {
    if gid.x >= 256u || gid.y >= 256u { return; }
    let slice = gid.z;
    let p0 = params[slice * 2u];
    let p1 = params[slice * 2u + 1u];
    let typ = u32(p0.x);
    let seed = p0.y;
    let fish_var = p0.z;
    let uv = (vec2f(gid.xy) + 0.5) / 256.0;
    let loc = (uv - 0.5) * 2.0;
    let m = pattern(typ, uv, loc, seed, p1.xy, fish_var);
    let idx = slice * 256u * 256u + gid.y * 256u + gid.x;
    output[idx] = pack2x16float(m);
}
