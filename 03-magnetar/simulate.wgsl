// Each grid cell stores five signed integer sums. Local position (in cell units)
// avoids overflow even when all 2^20 grains collapse into one cell.
struct Bin {
    x: atomic<i32>, y: atomic<i32>, vx: atomic<i32>, vy: atomic<i32>, n: atomic<i32>,
}
@group(0) @binding(1) var<storage, read> old: array<vec4f>;
@group(0) @binding(2) var<storage, read_write> next: array<vec4f>;
@group(0) @binding(3) var<storage, read_write> bins: array<Bin>;
@group(0) @binding(4) var<storage, read_write> heads: array<atomic<u32>>;
@group(0) @binding(5) var<storage, read_write> links: array<u32>;

const GRID = vec2i(320,180);
const HALF = vec2f(2.5,1.40625);
const SCALE = 64.0;
fn cell(p:vec2f) -> vec2i { return clamp(vec2i((p+HALF)*SCALE), vec2i(0), GRID-1); }
fn index(q:vec2i) -> u32 { return u32(q.x+q.y*GRID.x); }
fn fine(p:vec2f) -> vec2i { return clamp(vec2i((p+HALF)*SCALE*3.0), vec2i(0), GRID*3-1); }
fn fi(q:vec2i) -> u32 { return u32(q.x+q.y*GRID.x*3); }

@compute @workgroup_size(128)
fn birth(@builtin(global_invocation_id) inv:vec3u) {
    let id = inv.x;
    if id >= cfg.count { return; }
    let k = id ^ cfg.seed;
    let s = side(id);
    let roll = noise(k+19u);
    let width = noise(k+187u);
    let strand = floor(noise(k+13u)*5.0);
    let wave = noise(k+91u)+noise(k+354u)-1.0;
    let radius = (0.085 + 0.84*pow(roll,1.35))*size_scale(s);
    let angle = 5.8*roll + 1.256637*strand + 1.7*s
             + wave*(0.12 + width*width*1.25) + 0.10*sin(roll*20.0+strand);
    var p = pole(s,0.0) + dir(angle)*radius;
    if noise(k+299u)<0.10 { p = (vec2f(width,roll)*2.0-1.0)*HALF; }
    p = clamp(p,-HALF+0.001,HALF-0.001);
    next[id] = vec4f(p,ortho(unit(p-pole(s,0.0)))*0.36);
}

@compute @workgroup_size(128)
fn scatter(@builtin(global_invocation_id) inv:vec3u) {
    let id = inv.x;
    if id >= cfg.count { return; }
    let a = old[id];
    let q = cell(a.xy);
    let i = index(q);
    let delta = (a.xy+HALF)*SCALE-vec2f(q)-0.5;
    let v = vec2i(round(a.zw*512.0));
    let pos = vec2i(round(delta*1024.0));
    atomicAdd(&bins[i].x,pos.x);
    atomicAdd(&bins[i].y,pos.y);
    atomicAdd(&bins[i].vx,v.x);
    atomicAdd(&bins[i].vy,v.y);
    atomicAdd(&bins[i].n,1);
    if cfg.contacts!=0u { links[id] = atomicExchange(&heads[fi(fine(a.xy))],id+1u); }
}

// Jacobi-style contact solve. Every read refers to the same immutable state.
fn separate(id:u32,p:vec2f) -> vec2f {
    var correction = vec2f(0.0);
    var hits = 0.0;
    let q = fine(p);
    for(var y=-1;y<=1;y++) { for(var x=-1;x<=1;x++) {
        let b = q+vec2i(x,y);
        if any(b<vec2i(0)) || any(b>=GRID*3) { continue; }
        var link = atomicLoad(&heads[fi(b)]);
        for(var j=0u; j<6u && link>0u; j++) {
            let other=link-1u;
            if other!=id {
                let delta=p-old[other].xy;
                let d2=dot(delta,delta);
                if d2<0.0027*0.0027 && d2>1e-12 {
                    correction += delta*(0.0027*inverseSqrt(d2)-1.0);
                    hits+=1.0;
                }
            }
            link=links[other];
        }
    }}
    return correction*inverseSqrt(max(1.0,hits));
}

fn school(p:vec2f,v:vec2f) -> vec2f {
    let q = cell(p);
    var total = vec4f(0.0);
    var count = 0.0;
    for(var y=-1;y<=1;y++) { for(var x=-1;x<=1;x++) {
        let b=q+vec2i(x,y);
        if any(b<vec2i(0)) || any(b>=GRID) { continue; }
        let i=index(b);
        let n=f32(atomicLoad(&bins[i].n));
        if n<=0.0 { continue; }
        let center=(vec2f(b)+0.5)/SCALE-HALF;
        let dp=vec2f(f32(atomicLoad(&bins[i].x)), f32(atomicLoad(&bins[i].y)))/(1024.0*SCALE);
        let dv=vec2f(f32(atomicLoad(&bins[i].vx)),f32(atomicLoad(&bins[i].vy)))/512.0;
        total+=vec4f(dp+(center-p)*n,dv-v*n);
        count+=n;
    }}
    // Relative offsets have zero self contribution before rounding.
    if count<1.5 { return vec2f(0.0); }
    // A dense crowd needs pressure even when the expensive contact pass is off.
    let pressure = smoothstep(0.6, 4.0, count*65536.0/(f32(cfg.count)*12.0));
    return (total.xy*mix(3.0,-11.0,pressure)+total.zw*1.25)/(count-1.0);
}

@compute @workgroup_size(128)
fn advance(@builtin(global_invocation_id) inv:vec3u) {
    let id=inv.x;
    if id>=cfg.count { return; }
    var p=old[id].xy;
    var v=old[id].zw;
    let s=side(id);
    let t=cfg.time;
    let h=cfg.dt;
    let center=pole(s,t);
    let d=p-center;
    let n=unit(d);
    let r=length(d);
    let size=size_scale(s);
    let roll=noise((id^cfg.seed)+19u);
    let base=(0.10+0.85*pow(roll,1.2))*size;
    let flow=sin(d.x*6.0+t*0.8)*cos(d.y*5.0-t*0.65);
    let drift=(pole(s,t+0.02)-center)*50.0;
    let spin_noise=noise((id^cfg.seed)+796u)-0.5;
    let speed=0.42*size/sqrt(0.55+r)+0.048*flow+0.072*spin_noise;
    let spin=select(1.0,s,cfg.mode==2u);
    // Radial restoring force includes an inward term for curved motion.
    let inward=1.56*(r-base)+speed*speed/(5.0*max(r,0.12));
    var desired=drift+ortho(n)*spin*speed + n*(0.062*flow-inward);
    let far=p-pole(-s,t);
    if cfg.mode!=1u { desired+=0.059*ortho(far)/(dot(far,far)+0.08); }
    // Slowly rotating spiral waves drive variations in the local tangential flow.
    let phase=atan2(d.y,d.x)*4.0-16.0*r-t*1.37*spin;
    desired+=ortho(n)*spin*0.13*sin(phase)+n*0.046*cos(phase);
    var a=5.0*(desired-v);
    if cfg.flock!=0u { a+=school(p,v); }
    if cfg.contacts!=0u { a+=separate(id,p)*170.0; }
    if cfg.brush!=0.0 {
        let diff=p-cfg.cursor;
        let f=exp(-dot(diff,diff)*9.0);
        a+=f*(unit(diff)*cfg.brush*10.0 + ortho(unit(diff))*5.0);
    }
    let rim=max(abs(p)-(HALF-0.065),vec2f(0.0));
    v+=(a-rim*sign(p)*72.0)*h;
    v*=min(1.0,1.85*inverseSqrt(dot(v,v)+1e-8));
    p+=v*h;
    v=select(v,-0.6*v,abs(p)>=HALF);
    next[id]=vec4f(clamp(p,-HALF,HALF),v);
}

