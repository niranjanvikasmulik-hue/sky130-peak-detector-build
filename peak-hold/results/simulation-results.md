# Hold-core simulation results

The transistor-level Sky130A peak-hold core was simulated with ngspice at the
typical (TT) corner, 25 °C and a 3.3 V analog supply. RESET swings between
0 and 1.8 V. The input starts at 0.6 V and reaches 1.8 V, 1.3 V and 0.8 V.
The test runs for 355 µs. These are pre-layout schematic simulations.

| Measurement | 20 ns max step | 10 ns max step |
|---|---:|---:|
| Input peak | 1.800 V | 1.800 V |
| Hold baseline at 69 µs | 0.60726 V | 0.607211 V |
| Hold at 95 µs | 1.79892 V | 1.79886 V |
| Hold at 195 µs | 1.79891 V | 1.79885 V |
| First hold maximum | 1.79991 V | 1.79986 V |
| Hold before second reset | 1.79890 V | 1.79884 V |
| Hold during reset | 6.31803 nV | −3.11727 nV |
| Hold at 350 µs | 0.799059 V | 0.799057 V |
| Capture error | 1.081 mV | 1.137 mV |
| Hold drift | 0.014 mV | 0.013 mV |
| Smaller-peak disturbance | 0.007 mV | 0.007 mV |
| Low-peak error | 0.9413 mV | 0.9429 mV |
| Idle supply current | 73.44641 µA | 73.44641 µA |

The capture error differs by 0.056 mV between the two runs. Measurement
definitions are in `hold-core/peak_hold_checks.inc`. The plots show the
input, stored voltage and reset signal. The logs contain the measured values.
Layout, extracted simulations and silicon verification remain pending.

## Reproduce

Install Xschem, ngspice, Python 3 and the Sky130A PDK. Run
`hold-core/run_simulation.py` with `--pdk` pointing to the installed
`sky130A` directory and `--xschem` and `--ngspice` pointing to the
executables. Set `--output` to a new directory. Xschem's command-line
helpers must be available on PATH. The runner builds the netlist and runs
both time steps in temporary work directories, then saves metrics, logs,
waveforms and plots in the output directory.

For interactive schematic viewing, set `SKY130A_DIR` to the PDK directory
and start Xschem with `hold-core/xschemrc` as the rcfile. The testbench's
model directive is a placeholder; the runner resolves it to the installed
model library for simulation.

The hold-core topology and testbench are a guided reproduction of the
Chipalooza review package. The schematics were recreated and the nominal
results checked with Xschem and ngspice.
