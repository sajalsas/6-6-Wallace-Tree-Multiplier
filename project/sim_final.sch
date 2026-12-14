v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -640 -410 -580 -410 {lab=#net1}
N -640 -390 -630 -390 {lab=m0}
N -640 -370 -630 -370 {lab=m1}
N -640 -350 -630 -350 {lab=m2}
N -640 -330 -630 -330 {lab=m3}
N -640 -310 -630 -310 {lab=m4}
N -640 -290 -630 -290 {lab=m5}
N -640 -270 -630 -270 {lab=m6}
N -640 -250 -630 -250 {lab=m7}
N -640 -230 -630 -230 {lab=m8}
N -640 -210 -630 -210 {lab=m9}
N -640 -190 -630 -190 {lab=m10}
N -640 -170 -630 -170 {lab=m11}
N -1030 -340 -1030 -320 {lab=i1}
N -640 -510 -640 -430 {lab=#net2}
N -640 -510 -610 -510 {lab=#net2}
N -1000 -210 -1000 -200 {lab=i2}
N -1000 -230 -1000 -210 {lab=i2}
N -970 -310 -940 -310 {lab=GND}
N -960 -350 -940 -350 {lab=GND}
N -1020 -430 -940 -430 {lab=i1}
N -960 -370 -940 -370 {lab=i1}
N -960 -390 -940 -390 {lab=i1}
N -960 -410 -940 -410 {lab=i2}
N -970 -330 -940 -330 {lab=i1}
N -1030 -430 -1030 -340 {lab=i1}
N -1030 -430 -1020 -430 {lab=i1}
N -1000 -290 -1000 -230 {lab=i2}
N -970 -250 -940 -250 {lab=i1}
N -950 -210 -940 -210 {lab=i1}
N -970 -210 -950 -210 {lab=i1}
N -1000 -410 -960 -410 {lab=i2}
N -1000 -410 -1000 -290 {lab=i2}
N -990 -390 -960 -390 {lab=i1}
N -990 -430 -990 -390 {lab=i1}
N -960 -390 -960 -370 {lab=i1}
N -970 -390 -970 -330 {lab=i1}
N -970 -270 -940 -270 {lab=i1}
N -970 -270 -970 -250 {lab=i1}
N -980 -270 -970 -270 {lab=i1}
N -980 -390 -980 -270 {lab=i1}
N -980 -210 -970 -210 {lab=i1}
N -980 -270 -980 -210 {lab=i1}
N -970 -290 -940 -290 {lab=GND}
N -970 -310 -970 -290 {lab=GND}
N -960 -350 -960 -310 {lab=GND}
N -960 -290 -950 -290 {lab=GND}
N -950 -290 -950 -230 {lab=GND}
N -950 -230 -940 -230 {lab=GND}
N -1000 -200 -1000 -190 {lab=i2}
C {code_shown.sym} -790 -110 0 0 {name=s1 only_toplevel=false value="
.include fs_extracted.spice
.control
tran 10p 22n
plot v(i2) v(m11)
meas tran rise TRIG v(i2) val=0.9 rise=1 targ v(m11) val=0.9 rise=1
meas tran fall TRIG v(i2) val=0.9 fall=1 targ v(m11) val=0.9 fall=1
let delay=(rise+fall)/2
print delay
.endc"}
C {sky130_fd_pr/corner.sym} -950 -100 0 0 {name=CORNER only_toplevel=false corner=tt}
C {lab_wire.sym} -630 -390 0 0 {name=p1 sig_type=std_logic lab=m0}
C {lab_wire.sym} -630 -370 0 0 {name=p2 sig_type=std_logic lab=m1}
C {lab_wire.sym} -630 -350 0 0 {name=p3 sig_type=std_logic lab=m2}
C {lab_wire.sym} -630 -330 0 0 {name=p4 sig_type=std_logic lab=m3}
C {lab_wire.sym} -630 -310 0 0 {name=p5 sig_type=std_logic lab=m4}
C {lab_wire.sym} -630 -290 0 0 {name=p6 sig_type=std_logic lab=m5}
C {lab_wire.sym} -630 -270 0 0 {name=p7 sig_type=std_logic lab=m6}
C {lab_wire.sym} -630 -250 0 0 {name=p8 sig_type=std_logic lab=m7}
C {lab_wire.sym} -630 -230 0 0 {name=p9 sig_type=std_logic lab=m8}
C {lab_wire.sym} -630 -210 0 0 {name=p10 sig_type=std_logic lab=m9}
C {lab_wire.sym} -630 -190 0 0 {name=p11 sig_type=std_logic lab=m10}
C {lab_wire.sym} -630 -170 0 0 {name=p12 sig_type=std_logic lab=m11}
C {vsource.sym} -1030 -290 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -1030 -260 0 0 {name=l3 lab=GND}
C {vsource.sym} -580 -380 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} -580 -350 0 0 {name=l1 lab=GND}
C {vsource.sym} -610 -480 0 0 {name=V3 value=1.8 savecurrent=false}
C {gnd.sym} -610 -450 0 0 {name=l2 lab=GND}
C {fs.sym} -790 -300 0 0 {name=x1}
C {vsource.sym} -1000 -160 0 0 {name=V4 value="PULSE(0 1.8 0 5p 5p 5n 10n)" savecurrent=false}
C {gnd.sym} -1000 -130 0 0 {name=l4 lab=GND}
C {lab_wire.sym} -1030 -330 0 0 {name=p13 sig_type=std_logic lab=i1}
C {lab_wire.sym} -1000 -220 0 0 {name=p14 sig_type=std_logic lab=i2}
C {gnd.sym} -940 -350 0 0 {name=l5 lab=GND}
