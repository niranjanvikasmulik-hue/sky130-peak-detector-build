v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {Sky130A CMOS inverter} 170 25 0 0 0.55 0.55 {}
N 300 80 300 100 {lab=vdd}
N 300 100 300 120 {lab=vdd}
N 300 100 360 100 {lab=vdd}
N 360 100 360 150 {lab=vdd}
N 300 150 360 150 {lab=vdd}
N 300 180 300 220 {lab=out}
N 300 220 300 260 {lab=out}
N 300 220 365 220 {lab=out}
N 215 220 235 220 {lab=in}
N 235 150 260 150 {lab=in}
N 235 150 235 220 {lab=in}
N 235 220 235 290 {lab=in}
N 235 290 260 290 {lab=in}
N 300 290 360 290 {lab=0}
N 360 290 360 340 {lab=0}
N 300 340 360 340 {lab=0}
N 300 320 300 340 {lab=0}
N 300 340 300 360 {lab=0}
C {devices/lab_pin.sym} 300 80 1 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 215 220 0 0 {name=l2 lab=in}
C {devices/lab_pin.sym} 365 220 0 1 {name=l3 lab=out}
C {devices/gnd.sym} 300 360 0 0 {name=l4 lab=0}
C {sky130_fd_pr/pfet_01v8.sym} 280 150 0 0 {name=MP L=0.15 W=2 nf=1 mult=1 model=pfet_01v8 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 280 290 0 0 {name=MN L=0.15 W=1 nf=1 mult=1 model=nfet_01v8 spiceprefix=X}
C {devices/vsource.sym} 75 150 0 0 {name=VDD value=1.8}
C {devices/lab_pin.sym} 75 120 1 0 {name=l5 lab=vdd}
C {devices/gnd.sym} 75 180 0 0 {name=l6 lab=0}
C {devices/vsource.sym} 75 290 0 0 {name=VIN value=0}
C {devices/lab_pin.sym} 75 260 1 0 {name=l7 lab=in}
C {devices/gnd.sym} 75 320 0 0 {name=l8 lab=0}
C {devices/code_shown.sym} 430 90 0 0 {name=DC_CHECK only_toplevel=true
value=".lib ../.eda-tools/pdk/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.temp 27
.control
dc VIN 0 1.8 0.01
meas dc output_at_low_input find v(out) at=0
meas dc output_at_high_input find v(out) at=1.8
meas dc midpoint_input when v(out)=0.9 fall=1
set wr_singlescale
set wr_vecnames
wrdata sky130-inverter-xschem-dc.txt v(out)
quit
.endc"}
