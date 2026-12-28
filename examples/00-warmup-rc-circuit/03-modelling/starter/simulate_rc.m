function [t, V_c] = simulate_rc(V_in)
%SIMULATE_RC Starter: solve the RC circuit in MATLAB only (no Simulink).
%   Copy this file into ../traditional or ../agentic, complete the TODO steps,
%   then check it as described on the MIL testing page.

R = 10e3;
C = 100e-6;
t = linspace(0, 5, 501).';
V_c = zeros(size(t));

% TODO 1: write the derivative of V_c as a function of t and V_c.
% TODO 2: solve it with ode45 over t, starting from V_c = 0.
end
