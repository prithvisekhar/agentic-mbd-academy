function [t, T, mode] = simulate_btms(T0, T_amb, q_load, t_end, t_fault)
%SIMULATE_BTMS Battery thermal management in MATLAB only (no Simulink).
%   Modes: 0 Off, 1 Cooling, 2 Heating, 3 Fault. From t_fault the sensor reads 150 degC.

t = (0:1:t_end).';
T = zeros(size(t));
mode = zeros(size(t));
T(1) = T0;
m = 0;
for k = 1:numel(t)
    reading = T(k);
    if t(k) >= t_fault
        reading = 150;
    end
    if m == 3 || reading < -40 || reading > 90
        m = 3;
    elseif m == 1 && reading < 30 || m == 2 && reading > 15
        m = 0;
    elseif m == 0 && reading > 35
        m = 1;
    elseif m == 0 && reading < 10
        m = 2;
    end
    mode(k) = m;

    if k < numel(t)
        q = 200 * (m == 2) - 300 * (m == 1) + q_load - 5 * (T(k) - T_amb);
        T(k + 1) = T(k) + q / 5000;
    end
end
end
