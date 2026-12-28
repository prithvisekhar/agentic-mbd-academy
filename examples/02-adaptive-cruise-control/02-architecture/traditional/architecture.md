# Architecture (solution) - 02 Adaptive Cruise Control

- Inputs: set speed `v_set` (m/s), lead speed `v_lead` (m/s)
- Outputs, in order: `v` (m/s), `gap` (m), `a_cmd` (m/s^2)
- Actuator: `a' = (a_cmd - a) / 0.5`; vehicle: `v' = a`; `gap' = v_lead - v`
- Speed mode: `a_cmd = 0.4 (v_set - v)`
- Spacing mode: `a_cmd = 0.1 (gap - (5 + 1.5 v)) + 0.6 (v_lead - v)`
- Enter spacing when its command is the lower one; leave when it is higher by 0.2 m/s^2
- Solver: fixed step 0.01 s
