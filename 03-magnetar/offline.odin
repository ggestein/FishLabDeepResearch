package main

import "core:fmt"
import "core:math"
import "core:os"
import "core:time"
import stb "vendor:stb/image"
import w "vendor:wgpu"

save :: proc(g:^GPU,tex:w.Texture, file:cstring, width,height:u32) {
    stride:=(width*4+255)&~u32(255)
    tmp:=buffer(g,u64(stride*height),{.MapRead,.CopyDst})
    defer w.BufferRelease(tmp)
    enc:=w.DeviceCreateCommandEncoder(g.device)
    w.CommandEncoderCopyTextureToBuffer(enc,&w.TexelCopyTextureInfo{texture=tex,aspect=.All},
        &w.TexelCopyBufferInfo{layout={bytesPerRow=stride,rowsPerImage=height},buffer=tmp},
        &w.Extent3D{width,height,1})
    submit(g,enc)
    data:=readback(g,tmp)
    defer w.BufferUnmap(tmp)
    if stb.write_png(file,i32(width),i32(height),4,raw_data(data),i32(stride))==0 { failed("PNG write failed") }
    fmt.println("Saved",string(file))
}

// Inspect every physical particle, plus conservation of the binned population.
// Use this outside the measured interval. A frame with copies should still have N entries.
check :: proc(e:^Engine) {
    size:=u64(e.cfg.count)*16
    tmp:=buffer(e.g,size+BINS*20,{.MapRead,.CopyDst})
    defer w.BufferRelease(tmp)
    enc:=w.DeviceCreateCommandEncoder(e.g.device)
    w.CommandEncoderCopyBufferToBuffer(enc,e.state[e.current],0,tmp,0,size)
    w.CommandEncoderCopyBufferToBuffer(enc,e.bins,0,tmp,size,BINS*20)
    submit(e.g,enc)
    bytes:=readback(e.g,tmp)
    defer w.BufferUnmap(tmp)
    state:=cast([^][4]f32)raw_data(bytes)
    cells:=cast([^][5]i32)(&bytes[size])
    total, peak, moving:=0,0,0
    for i in 0..<BINS {
        total+=int(cells[i][4])
        peak=max(peak,int(cells[i][4]))
    }
    for i in 0..<e.cfg.count {
        x,y,vx,vy:=state[i][0],state[i][1],state[i][2],state[i][3]
        speed2:=vx*vx+vy*vy
        if !(abs(x)<=2.5 && abs(y)<=1.40625 && speed2<=3.43) { failed("Particle state outside bounds") }
        if speed2>1e-7 { moving+=1 }
    }
    if total!=int(e.cfg.count) || moving<total*9/10 { failed("State check failed") }
    fmt.printf("  binned=%d  moving=%d  peak/cell=%d  PASS\n",total,moving,peak)
}

stress :: proc(g:^GPU) {
    e:=start(g)
    defer stop(&e)
    resize(&e,1280,720)
    dst:=target(g,1280,720,g.format)
    defer drop(dst)
    hud_write(&e,0,true)
    for i in 0..<3600 {
        if i==480 {e.cfg.contacts=1; e.cfg.brush=1; e.cfg.cursor={-0.3,0.2}}
        if i==720 {e.cfg.brush= -1}
        if i==900 {e.cfg.contacts=0; e.cfg.brush=0}
        frame(&e,dst.view,1)
        if i%600==599 {fmt.print(i+1);check(&e)}
    }
    save(g,dst.tex,"minute.png",1280,720)
}

offline :: proc(g:^GPU, bench:bool) {
    W :: 1600
    H :: 900
    e:=start(g)
    defer stop(&e)
    resize(&e,W,H)
    dst:=target(g,W,H,g.format)
    defer drop(dst)
    e.cfg.hud=0
    if !bench {
        for i in 0..<3 {
            e.cfg.mode=u32(i)
            e.reset=true
            for _ in 0..<85 { frame(&e,dst.view,1) }
            files:=[3]cstring{"binary.png","halo.png","braid.png"}
            save(g,dst.tex,files[i],W,H)
        }
        return
    }
    fmt.println("Offscreen 1600x900 | 1 fixed step + HDR + two reductions + resolve | 24 warmup / 120 measured | 5 repeats")
    cases:=[6][3]u32{{65536,1,0},{65536,16,0},{65536,16,1},{1048576,1,0},{1048576,4,0},{69420,20,0}}
    for c in cases {
        e.cfg.count,e.cfg.copies,e.cfg.contacts=c[0],c[1],c[2]
        fmt.printf("N=%d F=%d contacts=%d instances=%d  ms:",c[0],c[1],c[2],c[0]*c[1])
        samples:[5]f64
        for &ms in samples {
            e.reset=true
            for _ in 0..<24 { frame(&e,dst.view,1) }
            w.DevicePoll(g.device,true)
            t:=time.tick_now()
            for _ in 0..<120 { frame(&e,dst.view,1) }
            w.DevicePoll(g.device,true)
            ms=time.duration_seconds(time.tick_since(t))*1000/120
            fmt.printf(" %.3f",ms)
        }
        for i in 0..<len(samples) {
            for j in i+1..<len(samples) {
                if samples[i]>samples[j] { samples[i],samples[j]=samples[j],samples[i] }
            }
        }
        fmt.printf("  median=%.3f",samples[2])
        check(&e)
    }
}

// Pipe 360 RGBA frames to a local encoder. This export path is never timed.
stream :: proc(g:^GPU) {
    W :: 1280
    H :: 720
    e:=start(g)
    defer stop(&e)
    resize(&e,W,H)
    dst:=target(g,W,H,g.format)
    defer drop(dst)
    tmp:=buffer(g,W*H*4,{.MapRead,.CopyDst})
    defer w.BufferRelease(tmp)
    e.cfg.hud=0
    for i in 0..<360 {
        t:=f32(i)/30.0
        if i==180 { load_preset(&e,2); e.cfg.mode=2 }
        e.cfg.zoom=0.92+0.14*math.sin(t*0.523599)
        e.cfg.brush=0
        if i>=70 && i<145 {
            e.cfg.cursor={-0.94+(t-2.333)*0.68,0.21*math.sin(t*3.0)}
            e.cfg.brush=1
        }
        frame(&e,dst.view,1)
        frame(&e,dst.view,1)
        enc:=w.DeviceCreateCommandEncoder(g.device)
        w.CommandEncoderCopyTextureToBuffer(enc,&w.TexelCopyTextureInfo{texture=dst.tex,aspect=.All},
            &w.TexelCopyBufferInfo{layout={bytesPerRow=W*4,rowsPerImage=H},buffer=tmp},
            &w.Extent3D{W,H,1})
        submit(g,enc)
        bytes:=readback(g,tmp)
        for len(bytes)>0 {
            n,err:=os.write(os.stdout,bytes)
            if err!=nil || n==0 { failed("Stream write failed") }
            bytes=bytes[n:]
        }
        w.BufferUnmap(tmp)
    }
}

