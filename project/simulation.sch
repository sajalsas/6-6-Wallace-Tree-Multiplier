v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 610 -620 670 -620 {lab=#net1}
N 610 -600 620 -600 {lab=m0}
N 610 -580 620 -580 {lab=m1}
N 610 -560 620 -560 {lab=m2}
N 610 -540 620 -540 {lab=m3}
N 610 -520 620 -520 {lab=m4}
N 610 -500 620 -500 {lab=m5}
N 610 -480 620 -480 {lab=m6}
N 610 -460 620 -460 {lab=m7}
N 610 -440 620 -440 {lab=m8}
N 610 -420 620 -420 {lab=m9}
N 610 -400 620 -400 {lab=m10}
N 610 -380 620 -380 {lab=m11}
N 310 -640 310 -540 {lab=#net2}
N 220 -550 220 -530 {lab=#net2}
N 220 -550 310 -550 {lab=#net2}
N 610 -720 610 -640 {lab=#net3}
N 610 -720 640 -720 {lab=#net3}
N 280 -420 310 -420 {lab=#net2}
N 280 -550 280 -420 {lab=#net2}
N 280 -500 310 -500 {lab=#net2}
N 280 -460 310 -460 {lab=#net2}
N 220 -470 310 -520 {lab=GND}
N 220 -470 310 -480 {lab=GND}
N 220 -470 310 -440 {lab=GND}
C {fs.sym} 460 -510 0 0 {name=x1}
C {code_shown.sym} 840 -490 0 0 {name=s1 only_toplevel=false value="
.control
tran 100p 0.1n
plot v(m0)
plot v(m1)
plot v(m2)
plot v(m3)
plot v(m4)
plot v(m5)
plot v(m6)
plot v(m7)
plot v(m8)
plot v(m9)
plot v(m10)
plot v(m11)
.endc"}
C {sky130_fd_pr/corner.sym} 410 -310 0 0 {name=CORNER only_toplevel=false corner=tt}
C {lab_wire.sym} 620 -600 0 0 {name=p1 sig_type=std_logic lab=m0}
C {lab_wire.sym} 620 -580 0 0 {name=p2 sig_type=std_logic lab=m1}
C {lab_wire.sym} 620 -560 0 0 {name=p3 sig_type=std_logic lab=m2}
C {lab_wire.sym} 620 -540 0 0 {name=p4 sig_type=std_logic lab=m3}
C {lab_wire.sym} 620 -520 0 0 {name=p5 sig_type=std_logic lab=m4}
C {lab_wire.sym} 620 -500 0 0 {name=p6 sig_type=std_logic lab=m5}
C {lab_wire.sym} 620 -480 0 0 {name=p7 sig_type=std_logic lab=m6}
C {lab_wire.sym} 620 -460 0 0 {name=p8 sig_type=std_logic lab=m7}
C {lab_wire.sym} 620 -440 0 0 {name=p9 sig_type=std_logic lab=m8}
C {lab_wire.sym} 620 -420 0 0 {name=p10 sig_type=std_logic lab=m9}
C {lab_wire.sym} 620 -400 0 0 {name=p11 sig_type=std_logic lab=m10}
C {lab_wire.sym} 620 -380 0 0 {name=p12 sig_type=std_logic lab=m11}
C {vsource.sym} 220 -500 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 220 -470 0 0 {name=l3 lab=GND}
C {vsource.sym} 670 -590 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 670 -560 0 0 {name=l1 lab=GND}
C {vsource.sym} 640 -690 0 0 {name=V3 value=1.8 savecurrent=false}
C {gnd.sym} 640 -660 0 0 {name=l2 lab=GND}
