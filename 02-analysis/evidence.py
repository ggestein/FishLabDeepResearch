"""Print only the simulation-related symbol and instruction ranges referenced in the report."""
from pathlib import Path
import hashlib, json, re, subprocess, sys
game=Path(sys.argv[1] if len(sys.argv)>1 else r"D:\Software\Steam\steamapps\common\Fish Lab")
manifest=json.loads((Path(__file__).resolve().parents[1]/"01-shaders"/"manifest.json").read_text())
def section(name, label, a, b, pattern):
    prog=game/name
    raw=subprocess.check_output(["llvm-objdump","-d","--no-show-raw-insn","--x86-asm-syntax=intel",
                "--start-address="+hex(a),"--stop-address="+hex(b),str(prog)]).decode(errors="replace")
    print("\n",name, label, hex(a),"..",hex(b),"(selected instructions)")
    for row in raw.splitlines():
        line=" ".join(row.split())
        if not re.match("[0-9a-f]+:",line) or not re.search(pattern,line):continue
        target=re.search(r"# 0x([0-9a-f]+)",line)
        if target and "ss " in line:
            va=int(target[1],16)
            off=va-0x140001a00 if name.endswith(".exe") else va
            if 0<off<0x2b0000:
                import struct
                val,=struct.unpack_from("<f",data[name],off)
                line=line.split("#")[0]+"# "+hex(va)+" float=%.8g"%val
        print(line[:155])
data={}
elf,pe="fishlab","Fishlab.exe"
for name in (elf,pe):
    data[name]=(game/name).read_bytes()
    if hashlib.sha256(data[name]).hexdigest()!=manifest["files"][name]["sha256"]:
        raise RuntimeError("Build changed: "+name)
print("Addresses belong to the build in 01-shaders/manifest.json. ELF VA and PE preferred VA.")
relocs=subprocess.check_output(["llvm-objdump","-R",str(game/elf)]).decode(errors="replace")
for row in relocs.splitlines():
    if row.startswith("0000000000f7cd48"): print(row)
symbols=subprocess.check_output(["llvm-nm","-S",str(game/elf)]).decode(errors="replace")
for row in symbols.splitlines():
    if re.search(r' main::(FISH_BODY_BY_FX|PALETTE_WGSL|init_ocean_fish|fish_active_n|fish_fanout_cur|fish_catch_fanout|push_snap|frame_update|frame_render|write_push|init_fish_gpu|expand_shader|start_fish_drop)$',row):print(row)
section(elf,"init_ocean_fish / density",0x4dca80,0x4dcef0,r"(maxss|minss|mulss|divss|addss|movss).*#|4dce5c:|cmp ebx|4dcecf:|4dcd91:")
section(elf,"init_ocean_fish / governor",0x4dd01a,0x4dd3cd,r'4dd048:|4dd0f3:|4dd100:|4dd2be:|4dd2c4:|4dd3b9:|4dd3c5:|maxss|minss|divss|mulss|fish_fanout_cur|4dd34[5ac]:')
section(elf,"late cap",0x4dd6ea,0x4dd6f7,".")
section(elf,"init_fish_gpu",0x4db4a0,0x4db500,"fish_active_n")
section(elf,"write_push",0x55ee98,0x55ef8d,"cmp r13|cmp eax|55eeb6:|fish_fanout_cur")
section(elf,"start_fish_drop",0x4b48df,0x4b4913,"cmp eax|fish_catch_fanout")
section(elf,"frame_update / accumulator and scene",0x500ec4,0x504e95,r"500ec[4fb]:|50345[6e]:|504bb0:|504c(3b|57|5b|60|68|78|c8|f2|f7):|504d1[4a]:|504e(65|69|6f|74|77|7a|81|84):")
section(elf,"frame_update / dispatch",0x504ee3,0x5053c9,r"504ee3:|phys_steps_last|50516[7b]:|50517c:|5051d9:|50523f:|50526[49]:|launch_gpu_nf|DispatchWorkgroups")
section(elf,"frame_render / split",0x51e695,0x51e823,r"fish_active_n|fish_fanout_cur|ucomiss|EncoderDraw|mov esi, 0x|mov edx, r14d|cmp r14|jb ")
section(elf,"frame_render / second draw",0x52e6ef,0x52e779,r"fish_fanout_cur|dec r14|imul r14|mov esi, 0x|jmp")
section(pe,"Windows budget cross-check",0x14007e5e5,0x14007ed34,r'1401c8e28|1401f6d5[8c]|1401f6d60|1401f6940|14007e8(c4|ca|d8):|14007e9(30|34|4e|56):|14007ed2f:')
section(pe,"Windows skip gate",0x1400a5a07,0x1400a6100,r'1400a5a(07|0b|10|18|29):|1400a5c(2b|36):|1400a602[9e]:|call 0x1401c18f0')
section(pe,"Windows split",0x1400bf1f7,0x1400bf2b0,r'1400bf1fb:|1400bf202:|1400bf208:|1400bf299:|1400bf2a9:')

