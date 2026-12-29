function [t, v, gap, a_cmd] = simulate_acc(v0, v_set, gap0, t_lead, v_lead)
%SIMULATE_ACC Starter: adaptive cruise control in MATLAB only (no Simulink).
%   t_lead and v_lead give the lead vehicle's speed over time.

% Actuator lag 0.5 s. Desired gap: 5 + 1.5 * v (m).
% Speed mode:   a_cmd = 0.4 * (v_set - v)
% Spacing mode: a_cmd = 0.1 * (gap - desired) + 0.6 * (v_lead - v)
dt = 0.01;
t = (0:dt:t_lead(end)).';
v = zeros(size(t));
gap = zeros(size(t));
a_cmd = zeros(size(t));

% TODO 1: start at speed v0 and gap gap0, with zero acceleration.
% TODO 2: choose speed or spacing mode, with a 0.2 m/s^2 hysteresis.
% TODO 3: limit a_cmd to [-3, 2] and apply the 0.5 s actuator lag.
% TODO 4: update speed and gap; the lead speed is interp1(t_lead, v_lead, t(k)).
end
