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
