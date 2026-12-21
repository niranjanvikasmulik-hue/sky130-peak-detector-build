"""Run the Sky130A hold-core testbench at two maximum time steps.

Example:
  python run_simulation.py --pdk PATH_TO_SKY130A --xschem PATH_TO_XSCHEM --ngspice PATH_TO_NGSPICE --output simulation-results
The installed Xschem environment must have its usual command-line helpers
available on PATH. Output directories must not already exist.
"""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

from plot_waveforms import plot_waveforms

FILES = (
    "xschemrc", "my-peak-hold.sch", "my-peak-hold.sym",
    "my-peak-hold-tb.sch", "bench_pwl.sym", "peak_hold_checks.inc",
)
METRICS = (
    "vin_peak", "vhold_baseline", "vhold_at_read", "vhold_late",
    "first_hold_max", "smaller_before_reset", "vhold_during_reset",
    "vhold_at_low_peak", "avdd_idle", "capture_error_mv", "hold_drift_mv",
    "smaller_disturbance_mv", "low_peak_error_mv", "avdd_idle_ua",
)


def read_metrics(log):
    values = {}
    for key in METRICS:
        match = re.search(r"^" + key + r"\s*=\s*([-+\d.eE]+)", log, re.M)
        if not match:
            raise RuntimeError(f"Measurement missing: {key}")
        values[key] = float(match.group(1))
    if not re.search(r"ngspice-\d+ done", log):
        raise RuntimeError("ngspice did not report completion")
    return values


def run_case(args, step, destination):
    source = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="sky130-hold-") as temp:
        work = Path(temp)
        for name in FILES:
            shutil.copyfile(source / name, work / name)
        model = args.pdk / "libs.tech" / "ngspice" / "sky130.lib.spice"
        tb = work / "my-peak-hold-tb.sch"
        text = tb.read_text(encoding="utf-8")
        text = text.replace(".lib sky130.lib.spice tt", f".lib {model.as_posix()} tt")
        text = text.replace(".include peak_hold_checks.inc",
                            f".include {(work / 'peak_hold_checks.inc').as_posix()}")
        tb.write_text(text, encoding="utf-8")
        checks = work / "peak_hold_checks.inc"
        checks.write_text(checks.read_text(encoding="utf-8").replace(
            "tran 20n 355u 0 20n", f"tran {step}n 355u 0 {step}n"),
            encoding="utf-8")
        env = dict(os.environ, SKY130A_DIR=args.pdk.as_posix())
        subprocess.run([args.xschem, "-x", "-q", "-n", "-s", "--rcfile",
                        str(work / "xschemrc"), "-o", str(work), str(tb)],
                       cwd=work, env=env, check=True)
        netlist = work / "my-peak-hold-tb.spice"
        if not netlist.is_file() or not netlist.stat().st_size:
            raise RuntimeError("Xschem did not produce a netlist")
        subprocess.run([args.ngspice, "-b", "-o", "run.log", str(netlist)],
                       cwd=work, env=env, check=True)
        log = (work / "run.log").read_text(encoding="utf-8", errors="replace")
        metrics = read_metrics(log)
        destination.mkdir(parents=True, exist_ok=False)
        (destination / "metrics.json").write_text(
            json.dumps(metrics, indent=2) + "\n", encoding="utf-8")
        log = log.replace(work.as_posix(), "<workdir>").replace(str(work), "<workdir>")
        log = log.replace(args.pdk.as_posix(), "<pdk>").replace(str(args.pdk), "<pdk>")
        (destination / "run.log").write_text(log, encoding="utf-8")
        shutil.copyfile(work / "peak_hold_waveforms.dat",
                        destination / "peak_hold_waveforms.dat")
        plot_waveforms(destination / "peak_hold_waveforms.dat",
                       destination / "waveforms.svg", step)
        print(f"{step} ns: capture {metrics['capture_error_mv']} mV, "
              f"drift {metrics['hold_drift_mv']} mV")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pdk", type=Path, required=True)
    parser.add_argument("--xschem", required=True)
    parser.add_argument("--ngspice", required=True)
    parser.add_argument("--output", type=Path, default=Path("simulation-results"))
    args = parser.parse_args()
    args.pdk = args.pdk.resolve()
    if not (args.pdk / "libs.tech/ngspice/sky130.lib.spice").is_file():
        parser.error("The PDK model library was not found")
    if args.output.exists():
        parser.error("Choose a new output directory")
    for step in (20, 10):
        run_case(args, step, args.output / f"{step}ns")


if __name__ == "__main__":
    main()
