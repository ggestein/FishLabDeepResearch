"""Read-only extractor for the local Fish Lab build. No game code is run."""
from pathlib import Path
from hashlib import sha256
import re, sys, json, struct, math

game = Path(sys.argv[1] if len(sys.argv)>1 else r"D:\Software\Steam\steamapps\common\Fish Lab")
out = Path(__file__).resolve().parent
raw, flat = out / "original", out / "expanded"
for folder in (raw, flat):
    folder.mkdir(exist_ok=True)
sources = ["shared", "physics", "fish", "ship", "whale", "fish_skin", "pattern_bake", "fish_patterns"]
files = [s+".wgsl" for s in sources]
hashes = {}
for name in files + ["fishlab", "Fishlab.exe", "asset/tech_nodes.csv"]:
    data = (game/name).read_bytes()
    hashes[name] = {"bytes":len(data), "sha256":sha256(data).hexdigest()}
    if name in files:
        (raw/name).write_bytes(data)
        assert (raw/name).read_bytes() == data
elf = (game/"fishlab").read_bytes()
exe = (game/"Fishlab.exe").read_bytes()
# Compiler-generated Odin type equality names retain the field order and types.
descriptions = [s.decode() for s in re.findall(rb'__\$equal\$\$struct#align\(\d+\)\{([^{}]+)\}',elf)]
layouts = {}
def layout(name, match, align):
    signature, = [s for s in descriptions if match in s]
    lines = []
    offset = 0
    for pair in signature.split(","):
        field, ty = pair.split(":")
        dims = list(map(int,re.findall(r'\[(\d+)\]',ty)))
        scalar = ty.split("]")[-1]
        assert scalar in ("u32","f32")
        n = dims.pop() if dims else 1
        assert n in (1,2,4)
        wgsl = scalar if n==1 else "vec%d%s"%(n,scalar[0])
        for length in reversed(dims):
            wgsl = "array<%s, %d>"%(wgsl,length)
        stride = 4*n
        assert offset%stride == 0
        lines.append(f"    {field}: {wgsl}, // +{offset}")
        offset += stride*math.prod(dims)
    size = (offset+align-1)//align*align
    layouts[name] = {"odin":signature, "size":size, "align":align}
    return f"// Inferred from Odin type metadata. Stride {size} B.\nstruct {name} {{\n"+"\n".join(lines)+"\n}"
defs = {"Body":layout("Body","pos_prev:[2]f32,school_center:",8),
        "BigBody":layout("BigBody","dart_t:f32,damage:",8),
        "Push":layout("Push","lod_fan:f32,suck_radius:",16)}
assert [v["size"] for v in layouts.values()] == [72,64,848]
(flat/"types.wgsl").write_text("\n\n".join(defs.values())+"\n",encoding="utf8")
def expand(name, stack=()):
    assert name in files and name not in stack
    code = (raw/name).read_text(encoding="utf-8-sig")
    code = re.sub(r'(?m)^//\s*#struct<(\w+)>[ \t]*$',lambda m:defs[m[1]],code)
    return re.sub(r'(?m)^//\s*#include "([^"]+)"[ \t]*$',
        lambda m:f"// BEGIN {m[1]}\n"+expand(m[1],stack+(name,))+f"\n// END {m[1]}",code)
# ELF .rela.dyn names the string targets for the compiler's PALETTE_WGSL table.
refs = {v:a for v,k,a in struct.iter_unpack("<QQq",elf[0x6460:0x6460+0xb7738]) if k==8}
colors = ""
for va in range(0xf0fc40,0xf0fde0,32):
    n,*rgb = struct.unpack_from("<Q3f",elf,va-0x2000+8)
    key = elf[refs[va]:refs[va]+n].decode()
    if key in {"PAL_CYAN","PAL_GRAY","PAL_RED","PAL_WHITE"}:
        colors += f"const {key} = vec3f("+", ".join(format(c,".9g") for c in rgb)+");\n"
assert colors.count("const ")==4
for name in ["physics.wgsl","fish.wgsl","pattern_bake.wgsl"]:
    palette = colors if name=="fish.wgsl" else ""
    (flat/name).write_text("// Analysis expansion, not the shipped file.\n"+palette+expand(name),encoding="utf8")
# The addresses below are fingerprints for this build, not a cross-version interface.
windows = {}
for k,off,n in [("FX",0x1c7428,4),("fan_max",0x1f4f40,1),("body_cap",0x1f5358,1),
                ("budget",0x1f535c,1),("late_cap",0x1f5360,1)]:
    windows[k] = [round(v,6) for v in struct.unpack_from("<%df"%n,exe,off)]
assert windows == dict(FX=[1,.85,.7,.55],fan_max=[20],body_cap=[192000],budget=[100000],late_cap=[69420]), "Build changed. Recheck PE references."
assert all(elf[a:a+n]==exe[b:b+n] for a,b,n in [
    (0xbff20,0x1c7428,16),(0xe5270,0x1f4f40,4),(0xe4654,0x1f5358,4),
    (0xe5bf8,0x1f535c,4),(0xe4718,0x1f5360,4)])
manifest = {"files":hashes, "layout":layouts, "budget_constants_same_in_PE_and_ELF":windows}
(out/"manifest.json").write_text(json.dumps(manifest, indent=2)+"\n",encoding="utf8")
print("Verified",len(files),"original shaders. Expanded 3 modules.",windows)

