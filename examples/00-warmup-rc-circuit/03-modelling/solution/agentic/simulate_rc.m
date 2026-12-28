function [t, V_c] = simulate_rc(V_in)
%SIMULATE_RC RC step response, 0 to 5 s, V_c(0) = 0.
R = 10e3;
C = 100e-6;
opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
[t, V_c] = ode45(@(~, v) (V_in - v) / (R * C), (0:0.01:5)', 0, opts);
end
