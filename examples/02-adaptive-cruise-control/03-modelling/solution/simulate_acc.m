function [t, v, gap, a_cmd] = simulate_acc(v0, v_set, gap0, t_lead, v_lead)
%SIMULATE_ACC Adaptive cruise control in MATLAB only (no Simulink).

dt = 0.01;
t = (0:dt:t_lead(end)).';
v = zeros(size(t));
gap = zeros(size(t));
a_cmd = zeros(size(t));
lead = interp1(t_lead, v_lead, t);

v(1) = v0;
gap(1) = gap0;
a = 0;
spacing = false;
for k = 1:numel(t)
    a_speed = 0.4 * (v_set - v(k));
    a_gap = 0.1 * (gap(k) - (5 + 1.5 * v(k))) + 0.6 * (lead(k) - v(k));
    if spacing
        spacing = a_gap <= a_speed + 0.2;
    else
        spacing = a_gap < a_speed;
    end
    if spacing
        a_cmd(k) = a_gap;
    else
        a_cmd(k) = a_speed;
    end
    a_cmd(k) = min(max(a_cmd(k), -3), 2);

    if k < numel(t)
        v(k + 1) = v(k) + dt * a;
        gap(k + 1) = gap(k) + dt * (lead(k) - v(k));
        a = a + dt * (a_cmd(k) - a) / 0.5;
    end
end
end
