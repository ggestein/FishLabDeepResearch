@group(0) @binding(1) var<storage,read> grains:array<vec4f>;
@group(0) @binding(2) var light: texture_2d<f32>;
@group(0) @binding(3) var glow: texture_2d<f32>;
@group(0) @binding(4) var mist: texture_2d<f32>;
@group(0) @binding(5) var smooth_tex: sampler;
@group(0) @binding(6) var<storage,read> glyphs:array<vec2u>;

struct Flare {
    @builtin(position) clip: vec4f,
    @location(0) local: vec2f,
    @location(1) @interpolate(flat) tint: vec3f,
}
fn triangle(i:u32) -> vec2f {
    return vec2f(f32(i&1u),f32(i>>1u))*4.0-1.0;
}
@vertex fn particle(@builtin(vertex_index) v:u32, @builtin(instance_index) i:u32) -> Flare {
    let id=i%cfg.count;
    let ring=i/cfg.count;
    let k=(id*4021u+ring)^cfg.seed;
    let h=noise(k);
    let j=noise(k+31u);
    let b=grains[id];
    let s=side(id);
    let d=b.xy-pole(s,cfg.time);
    var p=b.xy;
    let speed=length(b.zw);
    let axis=unit(b.zw+vec2f(0.00001,0.0));
    if ring>0u {
        let a=6.283185*h+cfg.time*(j-0.5)*0.72;
        let spread=min(0.027,0.55*max(length(d)-0.068,0.0));
        let off=dir(a)*spread*sqrt(j);
        p+=axis*off.x*1.4+ortho(axis)*off.y*0.74;
    }
    let uv=triangle(v);
    let scale=clamp(sqrt(cfg.zoom),0.75,2.8);
    let rare=pow(noise(k+972u),24.0);
    let width=(0.78+0.27*h+rare*0.72)*scale;
    let extent=(1.32+speed*3.8+rare*1.8)*scale;
    let delta=(axis*uv.x*extent+ortho(axis)*uv.y*width)*2.0/cfg.screen.y;
    let clip=((p-cfg.camera)*cfg.zoom+delta)/aspect();

    let r=length(d)/size_scale(s);
    let gold=vec3f(1.0,0.37,0.078);
    let ice=vec3f(0.038,0.58,1.0);
    let violet=vec3f(0.35,0.14,1.0);
    let pearl=vec3f(0.60,0.95,1.0);
    var tint=mix(ice,pearl,h*h);
    tint=mix(tint,violet,0.66*smoothstep(0.32,0.9,r));
    if s>0.0 { tint=mix(gold,vec3f(1.0,0.76,0.34),j*j); }
    if cfg.mode==1u {
        tint=mix(tint,ice,smoothstep(0.32,0.74,r));
        tint=mix(gold,tint,smoothstep(0.16,0.43,r));
    }
    tint=mix(tint,vec3f(0.88,0.95,1.0),rare*0.84);
    let energy=(0.095+0.45*j*j+1.57*rare)*cfg.exposure;
    let attenuate=select(1.0,0.52,ring>0u);
    if cfg.solo!=0u && ring>0u { tint=vec3f(0.04,0.10,0.17); }
    if cfg.solo!=0u && ring==0u { tint=vec3f(1.0,0.35,0.025)*2.8; }
    return Flare(vec4f(clip,0.0,1.0),uv,tint*energy*attenuate);
}
@fragment fn grain(f:Flare) -> @location(0) vec4f {
    let m=max(0.0,1.0-dot(f.local,f.local));
    return vec4f(f.tint*m*m,0.0);
}

@vertex fn screen(@builtin(vertex_index) v:u32) -> @builtin(position) vec4f {
    return vec4f(triangle(v),0.0,1.0);
}
// Two 4x box reductions. Four linear samples cover all sixteen source texels.
@fragment fn down(@builtin(position) pos:vec4f) -> @location(0) vec4f {
    let step=1.0/vec2f(textureDimensions(light));
    let uv=pos.xy*step*4.0;
    var sum=vec3f(0.0);
    for(var i=0u;i<4u;i++){
        let d=vec2f(f32(i&1u),f32(i>>1u))*2.0-1.0;
        sum+=textureSampleLevel(light,smooth_tex,uv+d*step,0.0).rgb;
    }
    return vec4f(min(sum*0.25,vec3f(1.8)),1.0);
}

fn corona(p:vec2f,s:f32) -> vec3f {
    let d=p-pole(s,cfg.time);
    let r=length(d)/size_scale(s);
    let col=select(vec3f(0.08,0.54,1.0),vec3f(1.0,0.33,0.044),s>0.0 || cfg.mode==1u);
    let theta=atan2(d.y,d.x);
    let edge=abs(r-0.062);
    let arc=0.64+0.36*sin(3.0*theta-cfg.time*1.25);
    let ring=exp(-edge*370.0)*arc*2.1;
    let haze=0.043/(1.0+90.0*r*r)+0.19*exp(-edge*30.0);
    return col*(ring+haze)+vec3f(exp(-edge*920.0)*arc);
}

fn label(px:vec2f) -> vec4f {
    let scale=clamp(min(floor((cfg.screen.x-48.0)/456.0),floor(cfg.screen.y/500.0+0.6)),1.0,3.0);
    let bottom=px.y>cfg.screen.y*0.5;
    let right=px.x>cfg.screen.x*0.5;
    let columns=56.0;
    let start=select(22.0,cfg.screen.x-22.0-columns*6.0*scale,right);
    let y=select(21.0,cfg.screen.y-21.0-7.0*scale,bottom);
    let u=floor((px-vec2f(start,y))/scale);
    if u.y<0.0 || u.y>=7.0 || u.x<0.0 || u.x>=columns*6.0 {return vec4f(0.0);}
    let col=u32(u.x)/6u;
    let mask=glyphs[col+select(0u,56u,right)+select(0u,112u,bottom)];
    let bit=u32(u.x)%6u*7u+u32(u.y);
    let on=(mask[bit/32u]>>(bit%32u))&1u;
    let ink=select(vec3f(0.73,0.85,0.92),vec3f(0.42,0.94,1.0),!right && !bottom);
    return vec4f(ink,f32(on));
}

@fragment fn resolve(@builtin(position) pos:vec4f) -> @location(0) vec4f {
    let uv=pos.xy/cfg.screen;
    let p=(uv*2.0-1.0)*vec2f(1.0,-1.0)*aspect()/cfg.zoom+cfg.camera;
    var c=textureLoad(light,vec2i(pos.xy),0).rgb;
    let uv4=pos.xy/(vec2f(textureDimensions(glow))*4.0);
    let uv16=pos.xy/(vec2f(textureDimensions(mist))*16.0);
    let close=textureSampleLevel(glow,smooth_tex,uv4,0.0).rgb;
    var far=vec3f(0.0);
    for (var j=-1;j<=1;j++) { for(var i=-1;i<=1;i++) {
        let weight=select(1.0,2.0,j==0)*select(1.0,2.0,i==0);
        far+=weight*textureSampleLevel(mist,smooth_tex,uv16+vec2f(f32(i),f32(j))/vec2f(textureDimensions(mist)),0.0).rgb;
    }}
    c+=close*0.19+far*0.021;
    let sky=(p+12.0)*34.0;
    let key=u32(sky.x)+u32(sky.y)*3001u;
    let star=fract(sky)-vec2f(0.17+noise(key)*0.66,0.17+noise(key+235u)*0.66);
    c+=vec3f(0.4,0.7,1.0)*pow(noise(key+155u),8.0)*0.46*exp(-dot(star,star)*230.0*cfg.zoom);
    c+=corona(p,-1.0);
    if cfg.mode!=1u {c+=corona(p,1.0);}
    c*=1.0-0.48*dot(uv-0.5,uv-0.5);
    c=pow(1.0-exp(-c),vec3f(0.71))+vec3f(0.012,0.022,0.051);
    if cfg.hud!=0u {
        let margin=min(pos.y,cfg.screen.y-pos.y);
        c*=0.30+0.70*smoothstep(12.0,82.0,margin);
        let text=label(pos.xy);
        c=mix(c,text.rgb,text.a);
    }
    if cfg.srgb!=0u { c=pow(c,vec3f(2.2)); }
    return vec4f(c,1.0);
}

