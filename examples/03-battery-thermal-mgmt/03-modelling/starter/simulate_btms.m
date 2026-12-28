function [t, T, mode] = simulate_btms(T0, T_amb, q_load, t_end, t_fault)
%SIMULATE_BTMS Starter: battery thermal management in MATLAB only (no Simulink).
%   Modes: 0 Off, 1 Cooling, 2 Heating, 3 Fault. From t_fault the sensor reads 150 degC.

t = (0:1:t_end).';
T = zeros(size(t));
mode = zeros(size(t));

% TODO 1: read the sensor (the true temperature, or 150 from t_fault).
% TODO 2: choose the mode, with hysteresis; Fault latches.
% TODO 3: update the temperature from the heater, cooler, load and ambient.
end
