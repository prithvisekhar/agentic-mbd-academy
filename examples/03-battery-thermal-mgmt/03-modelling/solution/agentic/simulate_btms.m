function [t, T, mode] = simulate_btms(T0, T_amb, q_load, t_end, t_fault)
%SIMULATE_BTMS Battery thermal control, 1 s forward Euler.
% Modes: 0 Off, 1 Cooling, 2 Heating, 3 Fault (latched).
t = (0:1:t_end)';
n = numel(t);
T = zeros(n, 1);
mode = zeros(n, 1);
T(1) = T0;
m = 0;
hold = 60;                  % first change is allowed at once
for k = 1:n
    reading = T(k);
    if t(k) >= t_fault, reading = 150; end
    prev = m;
    if prev == 3 || reading < -40 || reading > 90
        m = 3;
    elseif hold >= 60       % 60 s between normal changes; a fault is not delayed
        if prev == 0 && reading > 35
            m = 1;
        elseif prev == 0 && reading < 10
            m = 2;
        elseif (prev == 1 && reading < 30) || (prev == 2 && reading > 15)
            m = 0;
        end
    end
    if m ~= prev
        hold = 1;
    else
        hold = min(hold + 1, 60);
    end
    mode(k) = m;
    if k < n
        q_act = 200*(m == 2) - 300*(m == 1);
        T(k+1) = T(k) + (q_act + q_load - 5*(T(k) - T_amb))/5000;
    end
end
end
