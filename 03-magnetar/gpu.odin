package main

import "core:fmt"
import "core:os"
import "base:runtime"
import "vendor:glfw"
import glue "vendor:wgpu/glfwglue"
import w "vendor:wgpu"

GPU :: struct {
    instance: w.Instance,
    surface:  w.Surface,
    adapter:  w.Adapter,
    device:   w.Device,
    queue:    w.Queue,
    format:   w.TextureFormat,
}

failed :: proc(msg: string) {
    fmt.eprintln(msg)
    os.exit(1)
}

on_adapter :: proc "c" (s: w.RequestAdapterStatus, a: w.Adapter, msg: string, user, _: rawptr) {
    context = runtime.default_context()
    if s != .Success { failed(fmt.tprintf("No compatible WebGPU adapter (%v) %s", s, msg)) }
    (^GPU)(user).adapter = a
}
on_device :: proc "c" (s: w.RequestDeviceStatus, d: w.Device, msg: string, user, _: rawptr) {
    context = runtime.default_context()
    if s != .Success { failed(fmt.tprintf("Device unavailable (%v) %s", s, msg)) }
    (^GPU)(user).device = d
}
on_error :: proc "c" (_: ^w.Device, s: w.ErrorType, msg: string, _, _: rawptr) {
    context = runtime.default_context()
    failed(fmt.tprintf("WebGPU %v\n%s", s, msg))
}

gpu_open :: proc(g: ^GPU, win: glfw.WindowHandle) {
    g.instance = w.CreateInstance()
    if g.instance == nil { failed("Cannot start wgpu-native") }
    if win != nil { g.surface = glue.GetSurface(g.instance, win) }
    w.InstanceRequestAdapter(g.instance, &w.RequestAdapterOptions{
        powerPreference = .HighPerformance, compatibleSurface = g.surface,
    }, {mode = .AllowProcessEvents, callback = on_adapter, userdata1 = g})
    for g.adapter == nil { w.InstanceProcessEvents(g.instance) }
    info, status := w.AdapterGetInfo(g.adapter)
    if status == .Success {
        fmt.eprintln("GPU", info.device, info.description, info.backendType)
        w.AdapterInfoFreeMembers(info)
    }
    w.AdapterRequestDevice(g.adapter, &w.DeviceDescriptor{
        uncapturedErrorCallbackInfo = {callback = on_error},
    }, {mode = .AllowProcessEvents, callback = on_device, userdata1 = g})
    for g.device == nil { w.InstanceProcessEvents(g.instance) }
    g.queue = w.DeviceGetQueue(g.device)
    g.format = .RGBA8Unorm
    if win != nil {
        caps, ok := w.SurfaceGetCapabilities(g.surface, g.adapter)
        if ok != .Success || caps.formatCount == 0 { failed("No window formats") }
        g.format = caps.formats[0]
        for i in 0..<caps.formatCount {
            f := caps.formats[i]
            if f == .BGRA8Unorm || f == .RGBA8Unorm { g.format = f; break }
        }
        w.SurfaceCapabilitiesFreeMembers(caps)
    }
}

gpu_close :: proc(g: ^GPU) {
    w.DevicePoll(g.device, true)
    if g.surface != nil { w.SurfaceRelease(g.surface) }
    w.QueueRelease(g.queue)
    w.DeviceRelease(g.device)
    w.AdapterRelease(g.adapter)
    w.InstanceRelease(g.instance)
}

module :: proc(g: ^GPU, name, text: string) -> w.ShaderModule {
    source := w.ShaderSourceWGSL{chain = {sType = .ShaderSourceWGSL}, code = text}
    return w.DeviceCreateShaderModule(g.device, &w.ShaderModuleDescriptor{label=name, nextInChain=&source.chain})
}

submit :: proc(g: ^GPU, enc: w.CommandEncoder) {
    cmd := w.CommandEncoderFinish(enc)
    w.QueueSubmit(g.queue, []w.CommandBuffer{cmd})
    w.CommandBufferRelease(cmd)
    w.CommandEncoderRelease(enc)
}

buffer :: proc(g: ^GPU, size: u64, usage: w.BufferUsageFlags) -> w.Buffer {
    return w.DeviceCreateBuffer(g.device, &w.BufferDescriptor{size = size, usage = usage})
}

binding :: proc(index: u32, b: w.Buffer) -> w.BindGroupEntry {
    return {binding = index, buffer = b, size = w.BufferGetSize(b)}
}

group :: proc(g: ^GPU, layout: w.BindGroupLayout, args: ..w.BindGroupEntry) -> w.BindGroup {
    defer w.BindGroupLayoutRelease(layout)
    return w.DeviceCreateBindGroup(g.device, &w.BindGroupDescriptor{
        layout = layout, entryCount = uint(len(args)), entries = raw_data(args),
    })
}

Target :: struct { tex: w.Texture, view: w.TextureView }

target :: proc(g: ^GPU, width, height: u32, format: w.TextureFormat) -> Target {
    tex := w.DeviceCreateTexture(g.device, &w.TextureDescriptor{
        size = {width, height, 1}, dimension = ._2D, format = format, mipLevelCount = 1, sampleCount = 1,
        usage = {.RenderAttachment, .TextureBinding, .CopySrc},
    })
    return {tex, w.TextureCreateView(tex)}
}

drop :: proc(t: Target) {
    w.TextureViewRelease(t.view)
    w.TextureRelease(t.tex)
}

pipeline :: proc(g: ^GPU, m: w.ShaderModule, vs, fs: string, format: w.TextureFormat, additive := false) -> w.RenderPipeline {
    add := w.BlendComponent{operation=.Add, srcFactor=.One, dstFactor=.One}
    blend := w.BlendState{color=add, alpha=add}
    color := w.ColorTargetState{format=format, writeMask=w.ColorWriteMaskFlags_All}
    if additive { color.blend = &blend }
    frag := w.FragmentState{module=m, entryPoint=fs, targetCount=1, targets=&color}
    return w.DeviceCreateRenderPipeline(g.device, &w.RenderPipelineDescriptor{
        label=fs, vertex={module=m, entryPoint=vs}, fragment=&frag,
        primitive={topology=.TriangleList, frontFace=.CCW, cullMode=.None},
        multisample={count=1, mask=max(u32)},
    })
}

draw :: proc(enc: w.CommandEncoder, view: w.TextureView, pipe: w.RenderPipeline, bg: w.BindGroup, count: u32) {
    color := w.RenderPassColorAttachment{view=view, depthSlice=w.DEPTH_SLICE_UNDEFINED, loadOp=.Clear, storeOp=.Store}
    pass := w.CommandEncoderBeginRenderPass(enc, &w.RenderPassDescriptor{colorAttachmentCount=1, colorAttachments=&color})
    w.RenderPassEncoderSetPipeline(pass, pipe)
    w.RenderPassEncoderSetBindGroup(pass, 0, bg)
    w.RenderPassEncoderDraw(pass, 3, count, 0, 0)
    w.RenderPassEncoderEnd(pass)
    w.RenderPassEncoderRelease(pass)
}

on_map :: proc "c" (s: w.MapAsyncStatus, msg: string, done, _: rawptr) {
    context = runtime.default_context()
    if s != .Success { failed(fmt.tprintf("Readback failed %v %s",s,msg)) }
    (^bool)(done)^ = true
}

// Only the offline benchmark and snapshot path use synchronous readback.
readback :: proc(g: ^GPU, b: w.Buffer) -> []byte {
    size := uint(w.BufferGetSize(b))
    done := false
    w.BufferMapAsync(b, {.Read}, 0, size, {mode=.AllowProcessEvents, callback=on_map, userdata1=&done})
    for !done { w.DevicePoll(g.device, true); w.InstanceProcessEvents(g.instance) }
    return w.BufferGetConstMappedRange(b, 0, size)
}

