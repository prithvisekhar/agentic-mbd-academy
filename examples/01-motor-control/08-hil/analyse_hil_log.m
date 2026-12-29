function result = analyse_hil_log(file, omega_ref)
%ANALYSE_HIL_LOG Judge a logged step response against REQ-001, 002, 003 and 005.
%   file is a CSV with columns t (s, starting at the step), omega (rad/s), V_cmd (V).
%   This script reads a log. It never talks to hardware.

data = readtable(file);
info = stepinfo(data.omega, data.t, omega_ref);
result.settlingTime = info.SettlingTime;
result.overshoot = info.Overshoot;
result.steadyStateError = abs(omega_ref - data.omega(end)) / abs(omega_ref);
result.maxVoltage = max(abs(data.V_cmd));
result.pass = data.t(end) - data.t(1) >= 3 - 1e-6 ...
    && result.settlingTime < 2.0 && result.overshoot < 5 ...
    && result.steadyStateError < 0.01 && result.maxVoltage <= 12;
end
