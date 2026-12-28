// Compute shader: bake expensive fish pattern types into a texture array
// Dispatched once at startup — output is RG16Float via pack2x16float to storage buffer

// #include "shared.wgsl"

@group(0) @binding(0) var<storage, read> params: array<vec4f>;
@group(0) @binding(1) var<storage, read_write> output: array<u32>;

// #include "fish_patterns.wgsl"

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
