"""Numerical reading of the late main-dive branch, for positive finite inputs.
The governor rounds at f32 boundaries. Demand is an approximate real-valued
expression, so exact in-game thresholds may differ. No game or save access.
"""
import math, argparse, struct
from dataclasses import dataclass

@dataclass
class Budget:
    target: float
    first_fan: int
    fan: int
    bodies: int
    instances: int
    catch_factor: float

def f32(x):
    return struct.unpack("<f",struct.pack("<f",x))[0]

def estimate(target, fx=1.0):
    assert target>0 and fx in (1.0,0.85,0.70,0.55)
    target,fx=f32(target),f32(fx)
    capacity = f32(100_000*fx)
    def fan(x):
        return min(20,max(1,math.ceil(f32(x))))
    first=fan(target/capacity)
    provisional=min(f32(target/first),capacity)
    actual=fan(target/max(1,provisional))
    # M4 branch with legacy flag gates satisfied. The matched cap is applied
    # after the fan is chosen, not fed back into the fan calculation.
    n=min(int(capacity),int(min(f32(69_420*fx),max(100,f32(target/actual)))))
    caught=max(1,f32(f32(first*provisional)/max(n,1)))
    return Budget(target, first, actual, n, n*actual, caught)

def demand(stage, sub, aspect, zoom, fish_count, jellyfish, rounds):
    assert stage==4 and sub>=0 and aspect>0
    z=min(16,max(0.3,zoom))
    area=4*max(540*aspect,160*aspect*z*1.2)*max(528,160*z*1.2)
    progress=1+0.8*min(1,max(0,(stage*100+sub-100)/340))
    multiplier=1 if jellyfish else min(2.5,1+0.08*rounds)
    return area*progress*1.25*10.4*(max(100,fish_count)/8400)**0.25*multiplier/1000*0.82

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--target",type=float,help="override demand using an illustrative D")
    p.add_argument("--aspect",type=float,default=16/9)
    p.add_argument("--zoom",type=float,default=10.4)
    p.add_argument("--sub",type=int,default=2)
    p.add_argument("--fish-count",type=float,default=8400)
    p.add_argument("--rounds",type=int,default=0)
    p.add_argument("--jellyfish",action="store_true")
    a=p.parse_args()
    d=a.target if a.target is not None else demand(4,a.sub,a.aspect,a.zoom,a.fish_count,a.jellyfish,a.rounds)
    if not (d>0 and math.isfinite(d)): p.error("D must be positive and finite")
    print("Illustrative inputs, not a save or a measured frame. D = %.3f"%d)
    print("  fx    F0  fan    bodies    instances    catch factor")
    for fx in (1,.85,.70,.55):
        b=estimate(d,fx)
        print("%5.2f %5d %4d %9d %12d %15.5f"%(fx,b.first_fan,b.fan,b.bodies,b.instances,b.catch_factor))
    assert estimate(2_100_000).instances==1_388_400
    assert estimate(1_850_000).fan==19

