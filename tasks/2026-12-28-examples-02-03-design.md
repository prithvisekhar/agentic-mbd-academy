# Design: examples 02 and 03, phases 01-04

Same layout as 00 and 01: starters on `main`; answers and a recorded agent attempt on `solution`.
Mode logic is a MATLAB Function block for now (MATLAB Online has no Stateflow); a Stateflow chart comes later.
Opened as draft PRs. Requirement numbers below are proposals for the project lead to approve.

## 02 Adaptive cruise control (`acc`)
Ego vehicle: v' = a, a' = (a_cmd - a)/0.5. Desired gap d_des = 5 + 1.5 v (m).
Speed mode: a_cmd = 0.4 (v_set - v). Spacing mode: a_cmd = 0.1 (gap - d_des) + 0.6 (v_lead - v).
Enter spacing when the spacing command is below the speed command; leave when it exceeds it by 0.2 m/s^2.
a_cmd is limited to [-3, 2] m/s^2.

| ID | Requirement |
|---|---|
| REQ-001 | With no close lead, v shall reach v_set = 30 m/s from 20 m/s within +/- 0.5 m/s by 30 s. |
| REQ-002 | v shall never exceed v_set by more than 0.5 m/s. |
| REQ-003 | Behind a lead at 22 m/s, the gap shall be within +/- 2 m of d_des at 60 s. |
| REQ-004 | When the lead brakes from 25 to 15 m/s at 2 m/s^2, the gap shall stay above 10 m. |
| REQ-005 | a_cmd shall stay within [-3, 2] m/s^2. |

Interface: `[t, v, gap, a_cmd] = simulate_acc(v0, v_set, gap0, t_lead, v_lead)`, column vectors,
t from 0 to t_lead(end), lead speed linearly interpolated.

## 03 Battery thermal management (`btms`)
One thermal mass: 5000 T' = q_heat - q_cool + q_load - 5 (T - T_amb), J/K, W.
Heater 200 W; cooler 300 W. (A first value of 500 J/K made the modes chatter and failed REQ-003.) Modes: 0 Off, 1 Cooling, 2 Heating, 3 Fault.
Cooling on above 35 degC, off below 30. Heating on below 10, off above 15.
Fault (latched, both actuators off) if the sensor reading is outside [-40, 90] degC.

| ID | Requirement |
|---|---|
| REQ-001 | With a 100 W load at 25 degC ambient from 25 degC, T shall stay at or below 36 degC. |
| REQ-002 | From 0 degC at 0 degC ambient, T shall reach 10 degC within 1800 s. |
| REQ-003 | Mode shall not change more than once in any 60 s window (no chatter). |
| REQ-004 | Heater and cooler shall never be on together. |
| REQ-005 | A sensor reading outside [-40, 90] degC shall latch Fault with both actuators off. |

Interface: `[t, T, mode] = simulate_btms(T0, T_amb, q_load, t_end, t_fault)`, column vectors,
1 s step; from t_fault (Inf for none) the sensor reads 150 degC.
