function [t, omega, V_cmd] = simulate_motor(omega_ref)
%SIMULATE_MOTOR Motor speed control in MATLAB only (no Simulink).

p = struct('J', 0.01, 'b', 0.1, 'Ke', 0.01, 'Kt', 0.01, 'R', 1, 'L', 0.5, ...
    'Kp', 100, 'Ki', 200, 'Kd', 10, 'N', 100, 'Vmax', 12, 'omega_ref', omega_ref);

% States: speed, current, integrator output, derivative filter.
t = linspace(0, 3, 3001).';
options = odeset('RelTol', 1e-6, 'AbsTol', 1e-9, 'MaxStep', 0.01);
[t, x] = ode15s(@(~, x) derivatives(x, p), t, zeros(4, 1), options);

omega = x(:, 1);
V_cmd = zeros(size(t));
for k = 1:numel(t)
    [~, V_cmd(k)] = derivatives(x(k, :).', p);
end
end

function [dx, V_cmd] = derivatives(x, p)
omega = x(1);
current = x(2);
e = p.omega_ref - omega;
derivative = p.N * (p.Kd * e - x(4));
demand = p.Kp * e + x(3) + derivative;
V_cmd = min(max(demand, -p.Vmax), p.Vmax);

% Clamping anti-windup: hold the integrator while it pushes further into the limit.
dIntegral = p.Ki * e;
if demand ~= V_cmd && sign(dIntegral) == sign(demand)
    dIntegral = 0;
end

dx = [(p.Kt * current - p.b * omega) / p.J;
      (V_cmd - p.R * current - p.Ke * omega) / p.L;
      dIntegral;
      derivative];
end
