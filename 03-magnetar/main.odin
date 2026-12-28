package main
import "core:fmt"
import "core:os"
import w "vendor:wgpu"

main :: proc() {
    if len(os.args)==1 { window(false); return }
    if os.args[1]=="--window-test" { window(true); return }
    g: GPU
    gpu_open(&g, nil)
    defer gpu_close(&g)
    if os.args[1]=="--stream" { stream(&g); return }
    if os.args[1]=="--stress" { stress(&g); return }
    if len(os.args)>1 && os.args[1]=="--capture" { offline(&g,false); return }
    if os.args[1]=="--bench" { offline(&g,true); return }
    if os.args[1]!="--validate" || len(os.args)<3 { failed("Magnetar [--bench | --capture | --stress | --window-test | --stream | --validate FILE ...]") }
    for file in os.args[2:] {
        src, err := os.read_entire_file(file,context.allocator)
        if err != nil { failed("Cannot read input") }
        defer delete(src)
        m := module(&g,file,string(src))
        w.ShaderModuleRelease(m)
        fmt.println("module OK", file)
    }
}

