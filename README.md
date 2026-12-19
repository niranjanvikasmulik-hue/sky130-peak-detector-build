# Sky130 Xschem Inverter Lab

A transistor-level CMOS inverter built with Sky130A, Xschem 3.4.7, and ngspice 47. The first milestone covers the 6–7 December toolchain and inverter exercise.

## Source files

- [Xschem schematic](eda-smoke/sky130-inverter.sch)
- [Handwritten SPICE test deck](eda-smoke/sky130-inverter.cir)
- [Project Xschem configuration](eda-smoke/xschemrc)

## DC verification

The bench sweeps VIN from 0 V to 1.8 V in 10 mV steps at the typical process corner and 27 °C. The Xschem-generated netlist produced 181 data points, with VOUT at 1.800 V when VIN is low and approximately 0.215 µV when VIN is high. VOUT crosses 0.9 V at VIN ≈ 0.867 V.

For the original Windows setup, keep the tools and Sky130A PDK in a local .eda-tools directory beside eda-smoke. Open the schematic with the supplied xschemrc and run the SPICE bench from eda-smoke so its relative model path resolves.
