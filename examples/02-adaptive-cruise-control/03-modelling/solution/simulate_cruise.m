function [t, v, F_cmd] = simulate_cruise(v_ref, t_end)
%SIMULATE_CRUISE Cruise control in MATLAB only (no Simulink). Starts at rest.

m = 1000; b = 50; Kp = 800; Ki = 160; Fmax = 4000;
dt = 0.01;
t = (0:dt:t_end).';
v = zeros(size(t));
F_cmd = zeros(size(t));
integral = 0;
for k = 1:numel(t)
    e = v_ref - v(k);
    u = Kp * e + integral;
    F_cmd(k) = min(max(u, 0), Fmax);
    if k < numel(t)
        % Anti-windup: hold the integrator while it pushes further into the limit.
        if ~(u ~= F_cmd(k) && e * (u - F_cmd(k)) > 0)
            integral = integral + Ki * e * dt;
        end
        v(k + 1) = v(k) + dt * (F_cmd(k) - b * v(k)) / m;
    end
end
end
