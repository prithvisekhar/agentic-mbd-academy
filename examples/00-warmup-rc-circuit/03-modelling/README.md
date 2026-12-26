# Modelling - Warm-up: RC Circuit

## Objective
Build the first-order RC plant model $\dot{V}_c = \frac{V_{\text{in}} - V_c}{RC}$ in Simulink (`rc_plant.slx`) and verify its step response visually against the analytical curve $V_c(t) = V_{\text{in}}(1 - e^{-t/RC})$.

=== "Traditional"
    1. Open Simulink and create a new model `rc_plant.slx` in `traditional/`.
    2. Add `Step` (`Time = 0`, `Before = 0`, `After = 5`), `Subtract`, `Gain` (`1/(R*C)`), `Integrator` (`InitialCondition = 0`), and `Out1` (`V_c`).
    3. Define `R = 10e3; C = 100e-6;` in the MATLAB base workspace (or Model Workspace), set `StopTime = 5`, and `MaxStep = 0.01`.
    4. Run the simulation and inspect `V_c` at $t = 1\,\text{s}$ ($\approx 3.16\,\text{V}$) and $t = 5\,\text{s}$ ($\approx 4.97\,\text{V}$).

=== "Agentic (MCP)"
    1. You can use the reference builder script [`build_rc_plant.m`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/00-warmup-rc-circuit/03-modelling/build_rc_plant.m) or ask your agent via MCP:
       > "Build `rc_plant.slx` in `agentic/` implementing V_c' = (V_in - V_c)/(R*C) with R = 10e3, C = 100e-6, V_in = 5 V step at t = 0, and StopTime = 5 s. Show me the block connections and plot V_c vs the analytical solution."
    2. **Check for common agent pitfalls:** agent hardcoding `0.1` instead of `1/(R*C)` (making parameter sweeps impossible) or forgetting to close/save the model cleanly.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Inspect the model diagram and step-response plot before moving to Phase 04.

## Validation evidence
Saved `rc_plant.slx` + response vs analytical curve plot.

## Key learning
Parameterising `R` and `C` rather than hardcoding `1/(RC)` keeps the model reusable for component-tolerance sweeps and hardware calibration.

## Resources
See [external sources](../../../common/resources/external-sources.md).
