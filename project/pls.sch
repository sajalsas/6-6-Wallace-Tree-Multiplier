v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 60 -100 120 -100 {lab=#net1}
N 60 -80 70 -80 {lab=m0}
N 60 -60 70 -60 {lab=m1}
N 60 -40 70 -40 {lab=m2}
N 60 -20 70 -20 {lab=m3}
N 60 0 70 0 {lab=m4}
N 60 20 70 20 {lab=m5}
N 60 40 70 40 {lab=m6}
N 60 60 70 60 {lab=m7}
N 60 80 70 80 {lab=m8}
N 60 100 70 100 {lab=m9}
N 60 120 70 120 {lab=m10}
N 60 140 70 140 {lab=m11}
N -240 -120 -240 -20 {lab=#net2}
N -240 0 -240 100 {lab=#net2}
N -330 -30 -330 -10 {lab=#net2}
N -330 -30 -240 -30 {lab=#net2}
N -240 -20 -240 0 {lab=#net2}
N 60 -200 60 -120 {lab=#net3}
N 60 -200 90 -200 {lab=#net3}
C {pp.sym} -90 10 0 0 {name=x1}
C {code_shown.sym} 290 30 0 0 {name=s1 only_toplevel=false value="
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
C {sky130_fd_pr/corner.sym} -140 210 0 0 {name=CORNER only_toplevel=false corner=tt}
C {lab_wire.sym} 70 -80 0 0 {name=p1 sig_type=std_logic lab=m0}
C {lab_wire.sym} 70 -60 0 0 {name=p2 sig_type=std_logic lab=m1}
C {lab_wire.sym} 70 -40 0 0 {name=p3 sig_type=std_logic lab=m2}
C {lab_wire.sym} 70 -20 0 0 {name=p4 sig_type=std_logic lab=m3}
C {lab_wire.sym} 70 0 0 0 {name=p5 sig_type=std_logic lab=m4}
C {lab_wire.sym} 70 20 0 0 {name=p6 sig_type=std_logic lab=m5}
C {lab_wire.sym} 70 40 0 0 {name=p7 sig_type=std_logic lab=m6}
C {lab_wire.sym} 70 60 0 0 {name=p8 sig_type=std_logic lab=m7}
C {lab_wire.sym} 70 80 0 0 {name=p9 sig_type=std_logic lab=m8}
C {lab_wire.sym} 70 100 0 0 {name=p10 sig_type=std_logic lab=m9}
C {lab_wire.sym} 70 120 0 0 {name=p11 sig_type=std_logic lab=m10}
C {lab_wire.sym} 70 140 0 0 {name=p12 sig_type=std_logic lab=m11}
C {vsource.sym} -330 20 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -330 50 0 0 {name=l3 lab=GND}
C {vsource.sym} 120 -70 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 120 -40 0 0 {name=l1 lab=GND}
C {vsource.sym} 90 -170 0 0 {name=V3 value=1.8 savecurrent=false}
C {gnd.sym} 90 -140 0 0 {name=l2 lab=GND}
