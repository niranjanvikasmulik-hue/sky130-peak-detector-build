v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 170 220 0 0 {name=MBIAS model=pfet_g5v0d10v5 W=12 L=1.5 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 190 370 0 0 {name=RBIAS model=res_xhigh_po_0p35 L=8.4 mult=1 spiceprefix=X}
N 150 220 120 220 {lab=pbias}
N 120 220 120 290 {lab=pbias}
N 120 290 190 290 {lab=pbias}
N 190 250 190 290 {lab=pbias}
N 190 290 190 340 {lab=pbias}
N 190 190 190 150 {lab=avdd}
N 190 220 255 220 {lab=avdd}
N 190 290 230 290 {lab=pbias}
N 170 370 140 370 {lab=avss}
N 190 400 190 436 {lab=avss}
C {devices/iopin.sym} 190 150 1 0 {name=P1 lab=avdd sim_pinnumber=1}
C {devices/lab_pin.sym} 255 220 0 1 {name=P2 lab=avdd}
C {devices/lab_pin.sym} 230 290 0 0 {name=P3 lab=pbias}
C {devices/lab_pin.sym} 140 370 0 0 {name=P4 lab=avss}
C {devices/lab_pin.sym} 190 436 3 0 {name=P5 lab=avss}

C {sky130_fd_pr/pfet_g5v0d10v5.sym} 515 190 0 0 {name=MTAIL model=pfet_g5v0d10v5 W=12 L=1.5 nf=1 mult=1 spiceprefix=X}
N 535 160 535 142 {lab=avdd}
N 535 190 615 190 {lab=avdd}
N 495 190 460 190 {lab=pbias}
N 535 220 535 246 {lab=psrc}
C {devices/lab_pin.sym} 535 142 1 0 {name=P6 lab=avdd}
C {devices/lab_pin.sym} 615 190 0 1 {name=P7 lab=avdd}
C {devices/lab_pin.sym} 460 190 0 0 {name=P8 lab=pbias}
C {devices/lab_pin.sym} 535 246 0 0 {name=P9 lab=psrc}

C {sky130_fd_pr/pfet_g5v0d10v5.sym} 410 295 0 0 {name=MPFB model=pfet_g5v0d10v5 W=24 L=1.5 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 620 295 0 0 {name=MPVIN model=pfet_g5v0d10v5 W=24 L=1.5 nf=1 mult=1 spiceprefix=X}
N 430 246 535 246 {lab=psrc}
N 535 246 640 246 {lab=psrc}
N 430 246 430 265 {lab=psrc}
N 640 246 640 265 {lab=psrc}
N 390 295 348 295 {lab=vhold}
N 600 295 562 295 {lab=vin}
N 430 295 502 295 {lab=avdd}
N 640 295 710 295 {lab=avdd}
N 430 325 430 365 {lab=sense}
N 640 325 640 365 {lab=mirror}
C {devices/lab_pin.sym} 348 295 0 0 {name=P10 lab=vhold}
C {devices/ipin.sym} 562 295 0 0 {name=P11 lab=vin sim_pinnumber=3}
C {devices/lab_pin.sym} 502 295 0 1 {name=P12 lab=avdd}
C {devices/lab_pin.sym} 710 295 0 1 {name=P13 lab=avdd}
C {devices/lab_pin.sym} 430 365 0 0 {name=P14 lab=sense}
C {devices/lab_pin.sym} 640 365 0 0 {name=P15 lab=mirror}

C {sky130_fd_pr/nfet_g5v0d10v5.sym} 410 445 0 0 {name=MNOUT model=nfet_g5v0d10v5 W=8 L=2 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 620 445 0 0 {name=MNREF model=nfet_g5v0d10v5 W=8 L=2 nf=1 mult=1 spiceprefix=X}
N 430 365 430 415 {lab=sense}
N 640 365 640 415 {lab=mirror}
N 640 365 568 365 {lab=mirror}
N 390 445 335 445 {lab=mirror}
N 600 445 570 445 {lab=mirror}
N 570 445 570 365 {lab=mirror}
N 430 445 502 445 {lab=avss}
N 640 445 710 445 {lab=avss}
N 430 475 430 512 {lab=avss}
N 640 475 640 512 {lab=avss}
C {devices/lab_pin.sym} 335 445 0 0 {name=P16 lab=mirror}
C {devices/lab_pin.sym} 502 445 0 1 {name=P17 lab=avss}
C {devices/lab_pin.sym} 710 445 0 1 {name=P18 lab=avss}
C {devices/lab_pin.sym} 430 512 3 0 {name=P19 lab=avss}
C {devices/lab_pin.sym} 640 512 3 0 {name=P20 lab=avss}

C {sky130_fd_pr/pfet_g5v0d10v5.sym} 875 180 0 0 {name=MPLIM model=pfet_g5v0d10v5 W=3 L=1.5 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 875 270 0 0 {name=MCHARGE model=pfet_g5v0d10v5 W=1 L=1 nf=1 mult=1 spiceprefix=X}
N 895 150 895 130 {lab=avdd}
N 895 180 965 180 {lab=avdd}
N 855 180 813 180 {lab=pbias}
N 895 210 895 240 {lab=ch_src}
N 895 270 965 270 {lab=avdd}
N 855 270 813 270 {lab=pgate}
N 895 300 895 329 {lab=vhold}
C {devices/lab_pin.sym} 895 130 1 0 {name=P21 lab=avdd}
C {devices/lab_pin.sym} 965 180 0 1 {name=P22 lab=avdd}
C {devices/lab_pin.sym} 813 180 0 0 {name=P23 lab=pbias}
C {devices/lab_pin.sym} 965 270 0 1 {name=P39 lab=avdd}
C {devices/lab_pin.sym} 813 270 0 0 {name=P40 lab=pgate}
C {devices/lab_pin.sym} 895 225 0 1 {name=P41 lab=ch_src}

C {sky130_fd_pr/cap_mim_m3_1.sym} 1020 415 0 0 {name=CHOLD model=cap_mim_m3_1 W=49.81 L=49.81 MF=4 spiceprefix=X}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1165 455 0 0 {name=MRESET model=nfet_g5v0d10v5 W=2 L=0.5 nf=1 mult=1 spiceprefix=X}
N 895 329 1020 329 {lab=vhold}
N 1020 329 1185 329 {lab=vhold}
N 1185 329 1253 329 {lab=vhold}
N 1020 329 1020 385 {lab=vhold}
N 1020 445 1020 512 {lab=avss}
N 1185 329 1185 425 {lab=vhold}
N 1145 455 1095 455 {lab=reset}
N 1185 455 1253 455 {lab=avss}
N 1185 485 1185 520 {lab=avss}
C {devices/opin.sym} 1253 329 0 1 {name=P24 lab=vhold sim_pinnumber=5}
C {devices/iopin.sym} 1020 512 3 0 {name=P25 lab=avss sim_pinnumber=2}
C {devices/lab_pin.sym} 1095 455 0 0 {name=P26 lab=reset}
C {devices/lab_pin.sym} 1253 455 0 1 {name=P27 lab=avss}
C {devices/lab_pin.sym} 1185 520 3 0 {name=P28 lab=avss}

C {sky130_fd_pr/res_xhigh_po_0p35.sym} 195 641 0 0 {name=RRST model=res_xhigh_po_0p35 L=17.5 mult=1 spiceprefix=X}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 175 766 0 0 {name=MLEVEL model=nfet_g5v0d10v5 W=2 L=0.5 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 405 686 0 0 {name=MCLAMP model=pfet_g5v0d10v5 W=4 L=0.5 nf=1 mult=1 spiceprefix=X}
N 195 611 195 583 {lab=avdd}
N 175 641 141 641 {lab=avss}
N 195 671 195 700 {lab=rstb}
N 195 700 260 700 {lab=rstb}
N 195 700 195 736 {lab=rstb}
N 155 766 105 766 {lab=reset}
N 195 766 260 766 {lab=avss}
N 195 796 195 831 {lab=avss}
N 385 686 341 686 {lab=rstb}
N 425 656 425 620 {lab=avdd}
N 425 686 499 686 {lab=avdd}
N 425 716 425 764 {lab=pgate}
C {devices/lab_pin.sym} 195 583 1 0 {name=P29 lab=avdd}
C {devices/lab_pin.sym} 141 641 0 0 {name=P30 lab=avss}
C {devices/lab_pin.sym} 260 700 0 1 {name=P31 lab=rstb}
C {devices/ipin.sym} 105 766 0 0 {name=P32 lab=reset sim_pinnumber=4}
C {devices/lab_pin.sym} 260 766 0 1 {name=P33 lab=avss}
C {devices/lab_pin.sym} 195 831 3 0 {name=P34 lab=avss}
C {devices/lab_pin.sym} 341 686 0 0 {name=P35 lab=rstb}
C {devices/lab_pin.sym} 425 620 1 0 {name=P36 lab=avdd}
C {devices/lab_pin.sym} 499 686 0 1 {name=P37 lab=avdd}
C {devices/lab_pin.sym} 425 764 3 0 {name=P38 lab=pgate}

C {sky130_fd_pr/pfet_g5v0d10v5.sym} 705 665 0 0 {name=MPDRV model=pfet_g5v0d10v5 W=2 L=1 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 705 765 0 0 {name=MNDRV model=nfet_g5v0d10v5 W=2 L=0.5 nf=1 mult=1 spiceprefix=X}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 705 860 0 0 {name=MNEN model=nfet_g5v0d10v5 W=4 L=0.5 nf=1 mult=1 spiceprefix=X}

N 725 635 725 607 {lab=avdd}
N 725 665 795 665 {lab=avdd}
N 685 665 637 665 {lab=sense}
N 637 665 637 765 {lab=sense}
N 637 765 685 765 {lab=sense}
N 725 695 725 715 {lab=pgate}
N 725 715 725 735 {lab=pgate}
N 725 715 805 715 {lab=pgate}
N 725 765 795 765 {lab=avss}
N 725 795 725 830 {lab=drive_src}
N 685 860 637 860 {lab=rstb}
N 725 860 795 860 {lab=avss}
N 725 890 725 916 {lab=avss}

C {devices/lab_pin.sym} 725 607 1 0 {name=P42 lab=avdd}
C {devices/lab_pin.sym} 795 665 0 1 {name=P43 lab=avdd}
C {devices/lab_pin.sym} 637 665 0 0 {name=P44 lab=sense}
C {devices/lab_pin.sym} 805 715 0 1 {name=P45 lab=pgate}
C {devices/lab_pin.sym} 795 765 0 1 {name=P46 lab=avss}
C {devices/lab_pin.sym} 725 810 0 1 {name=P47 lab=drive_src}
C {devices/lab_pin.sym} 637 860 0 0 {name=P48 lab=rstb}
C {devices/lab_pin.sym} 795 860 0 1 {name=P49 lab=avss}
C {devices/lab_pin.sym} 725 916 3 0 {name=P50 lab=avss}
