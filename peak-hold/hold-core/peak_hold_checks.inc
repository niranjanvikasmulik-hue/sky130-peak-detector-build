* Nominal hold-core checks. The analog node is intentionally unloaded.
.control
set wr_singlescale
set wr_vecnames
tran 20n 355u 0 20n
meas tran vin_peak MAX v(vin) FROM=70u TO=90u
meas tran vhold_baseline FIND v(vhold) AT=69u
meas tran vhold_at_read FIND v(vhold) AT=95u
meas tran vhold_late FIND v(vhold) AT=195u
meas tran first_hold_max MAX v(vhold) FROM=70u TO=195u
meas tran smaller_before_reset FIND v(vhold) AT=240u
meas tran vhold_during_reset FIND v(vhold) AT=280u
meas tran vhold_at_low_peak FIND v(vhold) AT=350u
meas tran avdd_idle FIND i(vavdd) AT=195u

let capture_error_mv = 1e3*abs(vin_peak-vhold_at_read)
let hold_drift_mv = 1e3*abs(vhold_late-vhold_at_read)
let smaller_disturbance_mv = 1e3*abs(smaller_before_reset-vhold_late)
let low_peak_error_mv = 1e3*abs(0.8-vhold_at_low_peak)
let avdd_idle_ua = -1e6*avdd_idle
print capture_error_mv hold_drift_mv smaller_disturbance_mv
print low_peak_error_mv avdd_idle_ua
wrdata peak_hold_waveforms.dat v(vin) v(vhold) v(reset) i(vavdd)
quit
.endc
