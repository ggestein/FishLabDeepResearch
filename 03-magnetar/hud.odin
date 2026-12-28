package main

import "core:fmt"
import w "vendor:wgpu"

// A 5x7 alphabet, one column per byte. Packed into two words per glyph on upload.
font := [128][5]u8{
    '0'={62,81,73,69,62}, '1'={0,66,127,64,0}, '2'={98,81,73,73,70},
    '3'={34,65,73,73,54}, '4'={24,20,18,127,16}, '5'={39,69,69,69,57},
    '6'={60,74,73,73,48}, '7'={1,113,9,5,3}, '8'={54,73,73,73,54},
    '9'={6,73,73,41,30},
    'A'={126,9,9,9,126}, 'B'={127,73,73,73,54}, 'C'={62,65,65,65,34},
    'D'={127,65,65,34,28}, 'E'={127,73,73,73,65}, 'F'={127,9,9,9,1},
    'G'={62,65,73,73,122}, 'H'={127,8,8,8,127}, 'I'={0,65,127,65,0},
    'J'={32,64,65,63,1}, 'K'={127,8,20,34,65}, 'L'={127,64,64,64,64},
    'M'={127,2,12,2,127}, 'N'={127,4,8,16,127}, 'O'={62,65,65,65,62},
    'P'={127,9,9,9,6}, 'Q'={62,65,81,33,94}, 'R'={127,9,25,41,70},
    'S'={38,73,73,73,50}, 'T'={1,1,127,1,1}, 'U'={63,64,64,64,63},
    'V'={15,48,64,48,15}, 'W'={63,64,56,64,63}, 'X'={99,20,8,20,99},
    'Y'={3,4,120,4,3}, 'Z'={97,81,73,69,67}, '/'={96,16,8,4,3},
    '.'={0,96,96,0,0}, '-'={8,8,8,8,8}, '+'={8,8,62,8,8},
    '['={0,127,65,65,0}, ']'={0,65,65,127,0}, '='={20,20,20,20,20},
}

hud_write :: proc(e:^Engine,fps:int,paused:bool) {
    if e.cfg.hud==0 {return}
    c:=&e.cfg
    modes:=[3]string{"BINARY","HALO","BRAID"}
    status:=[2]string{"OFF","ON"}
    rate:=fmt.tprintf("%d FPS",fps)
    if paused { rate="PAUSED" }
    labels:=[4]string{
        fmt.tprintf("MAGNETAR / %s   %s",modes[c.mode],rate),
        fmt.tprintf("SIM %d  X%d  =  %d DRAW",c.count,c.copies,c.count*c.copies),
        "1-5 LOAD   TAB FIELD   [] FAN   H HUD",
        fmt.tprintf("A FLOCK %s   C CONTACT %s   S CORE %s",status[c.flock],status[c.contacts],status[c.solo]),
    }
    words:[4][56]u64
    for line,row in labels {
        offset:=row%2*(56-len(line))
        for i in 0..<len(line) {
            for bits,x in font[line[i]] { words[row][offset+i]|=u64(bits)<<uint(7*x) }
        }
    }
    w.QueueWriteBuffer(e.g.queue,e.hud,0,&words,size_of(words))
}

