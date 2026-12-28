# Architecture (solution) - 03 Battery Thermal Management

- Inputs: ambient `T_amb` (degC), load `q_load` (W), sensor fault time `t_fault` (s)
- Outputs, in order: `T` (degC), `mode` (0 Off, 1 Cooling, 2 Heating, 3 Fault)
- Thermal mass: `5000 T' = q_heat - q_cool + q_load - 5 (T - T_amb)`
- Heater 200 W; cooler 300 W
- Cooling on above 35 degC, off below 30; heating on below 10, off above 15
- Fault latches; from `t_fault` the sensor reads 150 degC
- Solver: fixed step 1 s
