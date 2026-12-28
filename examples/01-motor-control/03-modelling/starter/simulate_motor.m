function [t, omega, V_cmd] = simulate_motor(omega_ref)
%SIMULATE_MOTOR Starter: motor speed control in MATLAB only (no Simulink).
%   Copy this file into ../traditional or ../agentic, complete the TODO steps,
%   then check it as described on the MIL testing page.

J = 0.01; b = 0.1; Ke = 0.01; Kt = 0.01; R = 1; L = 0.5;
Kp = 100; Ki = 200; Kd = 10; N = 100;
Vmax = 12;

t = linspace(0, 3, 3001).';
omega = zeros(size(t));
V_cmd = zeros(size(t));

% TODO 1: choose the states: speed, current, integrator and derivative filter.
% TODO 2: write their derivatives, limiting the voltage to +/- Vmax.
% TODO 3: stop the integrator winding up while the voltage is limited.
% TODO 4: solve with ode15s (the loop is stiff), then compute omega and V_cmd.
end
