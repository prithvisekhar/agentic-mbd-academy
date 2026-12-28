function [t, omega, V_cmd] = simulate_motor(omega_ref)
%SIMULATE_MOTOR Closed-loop DC motor speed step, 0 to 3 s, zero initial state.
p = struct('J', 0.01, 'b', 0.1, 'Ke', 0.01, 'Kt', 0.01, 'R', 1, 'L', 0.5, ...
    'Kp', 100, 'Ki', 200, 'Kd', 10, 'N', 100, 'V_max', 12);
opts = odeset('RelTol', 1e-6, 'AbsTol', 1e-9, 'MaxStep', 1e-3);
[t, x] = ode45(@(~, x) dynamics(x, omega_ref, p), (0:0.001:3)', zeros(4, 1), opts);
omega = x(:, 1);
V_cmd = zeros(size(t));
for k = 1:numel(t)
    [~, V_cmd(k)] = dynamics(x(k, :)', omega_ref, p);
end
end

function [dx, V] = dynamics(x, omega_ref, p)
% x = [omega; current; integrator state; derivative filter state]
omega = x(1);
i = x(2);
e = omega_ref - omega;
D = p.N * (p.Kd * e - x(4));
u = p.Kp * e + x(3) + D;
V = min(max(u, -p.V_max), p.V_max);

% Clamping anti-windup: freeze the integrator while saturated and
% the integrator input would push further into the limit.
dI = p.Ki * e;
if u ~= V && sign(dI) == sign(u - V)
    dI = 0;
end

dx = [(p.Kt * i - p.b * omega) / p.J
      (V - p.R * i - p.Ke * omega) / p.L
      dI
      D];
end
