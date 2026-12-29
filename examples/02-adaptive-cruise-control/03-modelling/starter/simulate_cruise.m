function [t, v, F_cmd] = simulate_cruise(v_ref, t_end)
%SIMULATE_CRUISE Starter: cruise control in MATLAB only (no Simulink).
%   Vehicle: m * dv/dt = F - b * v, with m = 1000 kg and b = 50 N s/m.
%   PI controller; drive force limited to 0 to 4000 N. Starts at rest.

dt = 0.01;
t = (0:dt:t_end).';
v = zeros(size(t));
F_cmd = zeros(size(t));

% TODO 1: define m, b, Kp, Ki and Fmax.
% TODO 2: at each step, form the error v_ref - v and the PI output.
% TODO 3: limit the force, and stop the integrator winding up while it is limited.
% TODO 4: update the speed.
end
