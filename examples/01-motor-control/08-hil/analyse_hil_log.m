function result = analyse_hil_log(file, omega_ref)
%ANALYSE_HIL_LOG Judge a logged step response against REQ-001, 002, 003 and 005.
%   file is a CSV with columns t (s, starting at the step), omega (rad/s), V_cmd (V).
%   The error is taken 3 s after the first sample (REQ-003). A log shorter than 3 s,
%   with a blank value, or with more than 0.1 s between samples does not pass.
%   This script reads a log. It never talks to hardware.

data = readtable(file);
info = stepinfo(data.omega, data.t, omega_ref);
result.settlingTime = info.SettlingTime;
result.overshoot = info.Overshoot;
atThreeSeconds = interp1(data.t, data.omega, min(data.t(1) + 3, data.t(end)));
result.steadyStateError = abs(omega_ref - atThreeSeconds) / abs(omega_ref);
result.maxVoltage = max(abs(data.V_cmd));
complete = all(isfinite([data.t; data.omega; data.V_cmd])) && max(diff(data.t)) <= 0.1;
result.pass = complete && data.t(end) - data.t(1) >= 3 - 1e-6 ...
    && result.settlingTime < 2.0 && result.overshoot < 5 ...
    && result.steadyStateError < 0.01 && result.maxVoltage <= 12;
end
