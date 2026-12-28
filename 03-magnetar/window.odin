package main

import "core:fmt"
import "core:math"
import "vendor:glfw"
import w "vendor:wgpu"

wheel:f64
scroll :: proc "c" (_:glfw.WindowHandle,_,dy:f64) { wheel+=dy }

Controls :: struct {
    win:glfw.WindowHandle,
    down:[512]bool,
    paused,drag:bool,
    remembered:u32,
    last:[2]f32,
}

pressed :: proc(input:^Controls,k:i32) -> bool {
    on:=glfw.GetKey(input.win,k)==glfw.PRESS
    was:=input.down[k]
    input.down[k]=on
    return on && !was
}

load_preset :: proc(e:^Engine,p:int) {
    // Identical visible workloads with different simulation budgets.
    presets:=[5][2]u32{{65536,1},{65536,16},{1048576,1},{1048576,4},{69420,20}}
    e.cfg.count,e.cfg.copies=presets[p][0],presets[p][1]
    e.reset=true
}

controls :: proc(u:^Controls,e:^Engine) {
    c:=&e.cfg
    for i in 0..<5 {
        if pressed(u,glfw.KEY_1+i32(i)) { load_preset(e,i); u.remembered=0 }
    }
    if pressed(u,glfw.KEY_SPACE) {u.paused=!u.paused}
    if pressed(u,glfw.KEY_H) {c.hud~=1}
    if pressed(u,glfw.KEY_S) {c.solo~=1}
    if pressed(u,glfw.KEY_C) {c.contacts~=1}
    if pressed(u,glfw.KEY_A) {c.flock~=1}
    if pressed(u,glfw.KEY_D) {
        if c.copies>1 {
            u.remembered=c.copies
            c.copies=1
        } else {
            c.copies=min(4194304/c.count,u.remembered>1 ? u.remembered : 16)
        }
    }
    if pressed(u,glfw.KEY_R) {c.seed+=7477; e.reset=true}
    if pressed(u,glfw.KEY_TAB) {c.mode=(c.mode+1)%3; e.reset=true}
    if pressed(u,glfw.KEY_LEFT_BRACKET) {c.copies=max(1,c.copies/2)}
    if pressed(u,glfw.KEY_RIGHT_BRACKET) {c.copies=min(min(64,4194304/c.count),c.copies*2)}
    if pressed(u,glfw.KEY_0) {c.zoom=1; c.camera={}}
    x,y:=glfw.GetCursorPos(u.win)
    width,height:=glfw.GetWindowSize(u.win)
    if height<=0 || width<=0 {return}
    uv:=[2]f32{(2*f32(x)-f32(width))/f32(height),1-2*f32(y)/f32(height)}
    if wheel!=0 {
        was:=c.zoom
        c.zoom=clamp(c.zoom*math.pow(f32(1.17),f32(wheel)),0.65,14)
        c.camera+=uv*(1/was-1/c.zoom)
        wheel=0
    }
    if glfw.GetMouseButton(u.win,glfw.MOUSE_BUTTON_MIDDLE)==glfw.PRESS {
        if u.drag {c.camera-=(uv-u.last)/c.zoom}
        u.drag=true
    } else {u.drag=false}
    u.last=uv
    c.camera.x=clamp(c.camera.x,-1.78,1.78)
    c.camera.y=clamp(c.camera.y,-1,1)
    c.cursor=uv/c.zoom+c.camera
    c.brush=0
    if glfw.GetMouseButton(u.win,glfw.MOUSE_BUTTON_LEFT)==glfw.PRESS {c.brush=1}
    if glfw.GetMouseButton(u.win,glfw.MOUSE_BUTTON_RIGHT)==glfw.PRESS {c.brush=-1}
}

window :: proc(test:bool) {
    if !glfw.Init() { failed("GLFW initialization failed") }
    defer glfw.Terminate()
    glfw.WindowHint(glfw.CLIENT_API,glfw.NO_API)
    if test { glfw.WindowHint(glfw.VISIBLE,false) }
    win:=glfw.CreateWindow(1440,810,"Magnetar  /  GPU Swarm Laboratory",nil,nil)
    if win==nil {failed("Window creation failed")}
    defer glfw.DestroyWindow(win)
    glfw.SetWindowSizeLimits(win,760,420,glfw.DONT_CARE,glfw.DONT_CARE)
    glfw.SetScrollCallback(win,scroll)
    g:GPU
    gpu_open(&g,win)
    defer gpu_close(&g)
    e:=start(&g)
    defer stop(&e)
    u:=Controls{win=win}
    last:=glfw.GetTime()
    mark:=last
    test_start:=last
    acc:=0.0
    frames,fps,presented:=0,0,0
    force:=true
    for !glfw.WindowShouldClose(win) {
        free_all(context.temp_allocator)
        glfw.PollEvents()
        if pressed(&u,glfw.KEY_ESCAPE) {break}
        if test {
            if presented==24 { break }
            if presented==6 {glfw.SetWindowSize(win,1024,576)}
            if presented%4==0 {load_preset(&e,presented/4%5)}
            if glfw.GetTime()-test_start>15 { failed("Presentation timeout") }
        }
        width,height:=glfw.GetFramebufferSize(win)
        if width<=0 || height<=0 {glfw.WaitEventsTimeout(0.1); continue}
        if force || e.cfg.screen!=([2]f32{f32(width),f32(height)}) {
            resize(&e,u32(width),u32(height))
            force=false
        }
        controls(&u,&e)
        back:=w.SurfaceGetCurrentTexture(g.surface)
        if back.status!=.SuccessOptimal && back.status!=.SuccessSuboptimal {
            if back.texture!=nil {w.TextureRelease(back.texture)}
            if back.status==.Error { failed("Surface acquisition failed") }
            force=back.status==.Lost || back.status==.Outdated
            glfw.WaitEventsTimeout(0.02)
            continue
        }
        force=back.status==.SuccessSuboptimal
        view:=w.TextureCreateView(back.texture)
        now:=glfw.GetTime()
        acc=min(4.0/60.0,acc+now-last)
        last=now
        if u.paused {acc=0}
        steps:=int(acc*60.0)
        acc-=f64(steps)/60.0
        if pressed(&u,glfw.KEY_PERIOD) && u.paused {steps=1}
        if test {steps=1}
        hud_write(&e,fps,u.paused)
        frame(&e,view,steps)
        w.TextureViewRelease(view)
        ok:=w.SurfacePresent(g.surface)
        w.TextureRelease(back.texture)
        if ok!=.Success { failed("Presentation failed") }
        frames+=1
        presented+=1
        if now-mark>=0.5 {
            fps=int(f64(frames)/(now-mark)+0.5)
            frames=0
            mark=now
        }
    }
    if test {fmt.println("Window and resize PASS",presented,"presented")}
}

