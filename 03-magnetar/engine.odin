package main

import "core:math"
import w "vendor:wgpu"

MAX_GRAINS :: 1<<20
BINS :: 320*180
Settings :: struct {
    screen: [2]f32, time, dt: f32,
    count, copies, mode, contacts: u32,
    cursor: [2]f32, brush, zoom: f32,
    camera: [2]f32, exposure: f32, srgb: u32,
    hud, solo, flock, seed: u32,
}
#assert(size_of(Settings)==80)
Engine :: struct {
    g: ^GPU,
    cfg: Settings,
    uniform, bins, heads, links, hud: w.Buffer,
    state: [2]w.Buffer,
    birth, scatter, advance: w.ComputePipeline,
    init: w.BindGroup,
    bin, step, render: [2]w.BindGroup,
    grain, down, resolve: w.RenderPipeline,
    sampler: w.Sampler,
    layers: [3]Target,
    filter: [3]w.BindGroup,
    current: int,
    reset: bool,
}

compute :: proc(g: ^GPU, shader: w.ShaderModule, name: string) -> w.ComputePipeline {
    return w.DeviceCreateComputePipeline(g.device,&w.ComputePipelineDescriptor{
        label=name, compute={module=shader,entryPoint=name},
    })
}
dispatch :: proc(enc:w.CommandEncoder, pipe:w.ComputePipeline, bg:w.BindGroup, count:u32) {
    pass := w.CommandEncoderBeginComputePass(enc)
    w.ComputePassEncoderSetPipeline(pass,pipe)
    w.ComputePassEncoderSetBindGroup(pass,0,bg)
    w.ComputePassEncoderDispatchWorkgroups(pass,(count+127)/128,1,1)
    w.ComputePassEncoderEnd(pass)
    w.ComputePassEncoderRelease(pass)
}

start :: proc(g: ^GPU) -> (e: Engine) {
    e.g = g
    e.cfg = {count=65536,copies=16,zoom=1,flock=1,dt=1.0/60.0,hud=1,seed=73819}
    e.reset = true
    if g.format==.BGRA8UnormSrgb || g.format==.RGBA8UnormSrgb { e.cfg.srgb=1 }
    e.uniform=buffer(g,size_of(Settings),{.Uniform,.CopyDst})
    e.hud=buffer(g,4*56*8,{.Storage,.CopyDst})
    e.heads=buffer(g,BINS*9*4,{.Storage,.CopyDst})
    e.links=buffer(g,MAX_GRAINS*4,{.Storage})
    e.bins=buffer(g,BINS*20,{.Storage,.CopyDst,.CopySrc})
    for &b in e.state { b=buffer(g,MAX_GRAINS*16,{.Storage,.CopySrc}) }

    base :: #load("field.wgsl",string)
    physics := module(g,"flow",base+#load("simulate.wgsl",string))
    light := module(g,"light",base+#load("light.wgsl",string))
    defer w.ShaderModuleRelease(physics)
    defer w.ShaderModuleRelease(light)
    e.birth=compute(g,physics,"birth")
    e.scatter=compute(g,physics,"scatter")
    e.advance=compute(g,physics,"advance")
    e.grain=pipeline(g,light,"particle","grain",.RGBA16Float,true)
    e.down=pipeline(g,light,"screen","down",.RGBA16Float)
    e.resolve=pipeline(g,light,"screen","resolve",g.format)
    e.sampler=w.DeviceCreateSampler(g.device,&w.SamplerDescriptor{
        addressModeU=.ClampToEdge,addressModeV=.ClampToEdge,addressModeW=.ClampToEdge,
        magFilter=.Linear,minFilter=.Linear,mipmapFilter=.Nearest,maxAnisotropy=1,lodMaxClamp=1,
    })
    u := binding(0,e.uniform)
    e.init=group(g,w.ComputePipelineGetBindGroupLayout(e.birth,0),u,binding(2,e.state[0]))
    for b,i in e.state {
        src, dst := binding(1,b),binding(2,e.state[1-i])
        bins,heads,links := binding(3,e.bins),binding(4,e.heads),binding(5,e.links)
        e.bin[i]=group(g,w.ComputePipelineGetBindGroupLayout(e.scatter,0),u,src,bins,heads,links)
        e.step[i]=group(g,w.ComputePipelineGetBindGroupLayout(e.advance,0),u,src,dst,bins,heads,links)
        e.render[i]=group(g,w.RenderPipelineGetBindGroupLayout(e.grain,0),u,src)
    }
    return
}

release_layers :: proc(e:^Engine) {
    if e.layers[0].tex==nil {return}
    for bg in e.filter { w.BindGroupRelease(bg) }
    for t in e.layers { drop(t) }
}
resize :: proc(e:^Engine,width,height:u32) {
    g:=e.g
    release_layers(e)
    e.cfg.screen={f32(width),f32(height)}
    if g.surface!=nil {
        w.SurfaceConfigure(g.surface,&w.SurfaceConfiguration{
            device=g.device,format=g.format,width=width,height=height,
            usage={.RenderAttachment},presentMode=.Fifo,alphaMode=.Auto,
        })
    }
    for &t,i in e.layers {
        n:=u32(1)<<uint(2*i)
        t=target(g,(width+n-1)/n,(height+n-1)/n,.RGBA16Float)
    }
    s:=w.BindGroupEntry{binding=5,sampler=e.sampler}
    for i in 0..<2 {
        e.filter[i]=group(g,w.RenderPipelineGetBindGroupLayout(e.down,0),
                          w.BindGroupEntry{binding=2,textureView=e.layers[i].view},s)
    }
    e.filter[2]=group(g,w.RenderPipelineGetBindGroupLayout(e.resolve,0),binding(0,e.uniform),
                     w.BindGroupEntry{binding=2,textureView=e.layers[0].view},
                     w.BindGroupEntry{binding=3,textureView=e.layers[1].view},
                     w.BindGroupEntry{binding=4,textureView=e.layers[2].view},s,binding(6,e.hud))
}
stop :: proc(e:^Engine) {
    release_layers(e)
    w.SamplerRelease(e.sampler)
    w.BindGroupRelease(e.init)
    for b,i in e.state {
        w.BindGroupRelease(e.bin[i])
        w.BindGroupRelease(e.step[i])
        w.BindGroupRelease(e.render[i])
        w.BufferRelease(b)
    }
    for b in ([5]w.Buffer{e.uniform,e.heads,e.links,e.bins,e.hud}) {w.BufferRelease(b)}
    for p in ([3]w.ComputePipeline{e.birth,e.scatter,e.advance}) {w.ComputePipelineRelease(p)}
    for p in ([3]w.RenderPipeline{e.grain,e.down,e.resolve}) {w.RenderPipelineRelease(p)}
}

frame :: proc(e:^Engine, dst:w.TextureView, steps:int) {
    c:=&e.cfg
    if e.reset { c.time=0 }
    c.time+=f32(steps)*c.dt
    intensity:=f32(c.count)*(1+0.52*f32(c.copies-1))
    c.exposure=0.32*math.pow(f32(580000.0)/intensity,f32(0.76))*clamp(c.screen.y/900,0.6,2.5)
    w.QueueWriteBuffer(e.g.queue,e.uniform,0,c,size_of(Settings))
    enc:=w.DeviceCreateCommandEncoder(e.g.device)
    if e.reset {
        e.current=0
        dispatch(enc,e.birth,e.init,c.count)
        e.reset=false
    }
    for _ in 0..<steps {
        if c.flock!=0 || c.contacts!=0 {
            w.CommandEncoderClearBuffer(enc,e.bins,0,BINS*20)
            if c.contacts!=0 { w.CommandEncoderClearBuffer(enc,e.heads,0,BINS*9*4) }
            dispatch(enc,e.scatter,e.bin[e.current],c.count)
        }
        dispatch(enc,e.advance,e.step[e.current],c.count)
        e.current=1-e.current
    }
    draw(enc,e.layers[0].view,e.grain,e.render[e.current],c.count*c.copies)
    for i in 0..<2 { draw(enc,e.layers[i+1].view,e.down,e.filter[i],1) }
    draw(enc,dst,e.resolve,e.filter[2],1)
    submit(e.g,enc)
}

