function [t, V_c] = simulate_rc(V_in)
%SIMULATE_RC Solve the RC circuit in MATLAB only (no Simulink).

R = 10e3;
C = 100e-6;
t = linspace(0, 5, 501).';

options = odeset('RelTol', 1e-6, 'AbsTol', 1e-9);
[t, V_c] = ode45(@(~, v) (V_in - v) / (R * C), t, 0, options);
end
