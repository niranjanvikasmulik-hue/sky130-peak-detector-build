v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {Sky130A peak detector | nominal testbench} 80 38 0 0 0.6 0.6 {}
T {3.3 V supply, 25 C, TT     |     RESET: 0 to 1.8 V} 80 82 0 0 0.36 0.36 {}
T {Read VHOLD at 95 us and 195 us} 545 282 0 0 0.34 0.34 {}
T {Input: 0.6 V baseline} 80 333 0 0 0.35 0.35 {}
T {Peaks: 1.8 V at 80 us | 1.3 V at 225 us | 0.8 V at 335 us} 80 360 0 0 0.35 0.35 {}
T {First 50 us reset, then reset again from 255 us to 305 us} 80 390 0 0 0.35 0.35 {}
N 565 179 513 179 {lab=avdd}
N 565 199 513 199 {lab=0}
N 565 219 513 219 {lab=vin}
N 565 239 513 239 {lab=reset}
N 765 209 820 209 {lab=vhold}
N 105 191 105 161 {lab=avdd}
N 105 251 105 277 {lab=0}
N 235 191 235 161 {lab=vin}
N 235 251 235 277 {lab=0}
N 367 191 367 161 {lab=reset}
N 367 251 367 277 {lab=0}
C {my-peak-hold.sym} 665 209 0 0 {name=XHOLD}
C {devices/lab_pin.sym} 513 179 0 0 {name=P1 lab=avdd}
C {devices/lab_pin.sym} 513 219 0 0 {name=P3 lab=vin}
C {devices/lab_pin.sym} 513 239 0 0 {name=P4 lab=reset}
C {devices/lab_pin.sym} 820 209 0 1 {name=P5 lab=vhold}
C {devices/vsource.sym} 105 221 0 0 {name=VAVDD value="3.3"}
C {devices/lab_pin.sym} 105 161 1 0 {name=P6 lab=avdd}
C {devices/gnd.sym} 105 277 3 0 {name=P7 lab=0}
C {bench_pwl.sym} 235 221 0 0 {name=VIN value="PWL(0 0.6 70u 0.6 80u 1.8 90u 0.6 215u 0.6 225u 1.3 235u 0.6 325u 0.6 335u 0.8 345u 0.6)"}
C {devices/lab_pin.sym} 235 161 1 0 {name=P8 lab=vin}
C {devices/gnd.sym} 235 277 3 0 {name=P9 lab=0}
C {bench_pwl.sym} 367 221 0 0 {name=VRESET value="PWL(0 1.8 50u 1.8 50.001u 0 255u 0 255.001u 1.8 305u 1.8 305.001u 0)"}
C {devices/lab_pin.sym} 367 161 1 0 {name=P10 lab=reset}
C {devices/gnd.sym} 367 277 3 0 {name=P11 lab=0}
C {devices/gnd.sym} 513 199 3 0 {name=PGND lab=0}
C {devices/code_shown.sym} 550 345 0 0 {name=MODELS only_toplevel=true value=".lib sky130.lib.spice tt
.temp 25
.include peak_hold_checks.inc"}


