function [t, v, gap, a_cmd] = simulate_acc(v0, v_set, gap0, t_lead, v_lead)
%SIMULATE_ACC Adaptive cruise control, fixed-step RK4 (base MATLAB).
dt = 0.01;
t_end = t_lead(end);
t = (0:dt:t_end)';
if t(end) < t_end, t(end+1, 1) = t_end; end
n = numel(t);
x = zeros(n, 3);            % [v, a, gap]
a_cmd = zeros(n, 1);
x(1, :) = [v0, 0, gap0];
lead = @(tq) interp1(t_lead(:), v_lead(:), min(max(tq, t_lead(1)), t_end));
spacing = false;
for k = 1:n
    xk = x(k, :);
    [a_cmd(k), spacingNow] = controller(xk, lead(t(k)), v_set, spacing);
    if k == n, break; end
    h = t(k+1) - t(k);
    f = @(tq, xq) deriv(xq, lead(tq), v_set, spacing);
    k1 = f(t(k), xk);
    k2 = f(t(k) + h/2, xk + h/2*k1);
    k3 = f(t(k) + h/2, xk + h/2*k2);
    k4 = f(t(k) + h, xk + h*k3);
    x(k+1, :) = xk + h/6*(k1 + 2*k2 + 2*k3 + k4);
    spacing = spacingNow;
end
v = x(:, 1);
gap = x(:, 3);
end

function dx = deriv(x, vl, v_set, spacingPrev)
a_cmd = controller(x, vl, v_set, spacingPrev);
dx = [x(2), (a_cmd - x(2))/0.5, vl - x(1)];
end

function [a_cmd, spacing] = controller(x, vl, v_set, spacingPrev)
a_speed = 0.4*(v_set - x(1));
a_space = 0.1*(x(3) - (5 + 1.5*x(1))) + 0.6*(vl - x(1));
if spacingPrev
    spacing = a_space <= a_speed + 0.2;
else
    spacing = a_space < a_speed;
end
if spacing
    a = a_space;
else
    a = a_speed;
end
a_cmd = min(max(a, -3), 2);
end
