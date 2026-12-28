# Notes

Nothing here has been run in MATLAB or Simulink (not available). The control laws
were only checked with a throwaway Python re-implementation of the equations.

## Design choices
- Both models use one MATLAB Function block for the control logic. Memory (ACC
  mode, BTMS mode and hold counter) sits in Unit Delay blocks, not persistent
  variables, so solver minor steps cannot corrupt it. No Stateflow.
- The block code is set through `MATLABFunctionConfiguration.FunctionScript`.
- ACC: continuous plant, ode4, 0.01 s step. `simulate_acc` uses the same RK4 step
  and the same mode update.
- BTMS: discrete, 1 s forward Euler in both the model and `simulate_btms`
  (thermal time constant 1000 s, so the Euler error is small).
- Control logic is written twice (model and MATLAB function). Keep them in step.

## Assumptions
- ACC initial acceleration is 0 and the initial mode is speed mode.
- The 0.2 m/s^2 hysteresis compares the unsaturated commands; saturation is last.
- Lead speed is held at its end values outside `t_lead`.
- `t_lead` is strictly increasing with at least two points. A step given as two
  equal times is not supported.
- Ego speed and gap are not clipped at 0, because clipping would break the lag
  relation between `a_cmd` and `v`. A stopped lead could give negative speed.
- BTMS adds a 60 s minimum time between Off, Cooling and Heating changes. It is
  not in the control description, only in the requirement. Fault overrides it,
  so a fault may follow a mode change by less than 60 s.
- A true temperature outside [-40, 90] also latches Fault.
- The fault is active for t >= t_fault.
- Model defaults (scenario values, StopTime) are placeholders; tests override them.

## Uncertainties
- `MATLABFunctionConfiguration` behaviour without Stateflow in R2026b.
- MATLAB Function blocks may need a supported C compiler on the test machine.
- Library block paths and parameter names (Lookup Table, Discrete-Time
  Integrator) are from memory.
- Size or type inference in the feedback loop through the Unit Delays.
- How tests read root outputs (no logging format is set; MATLAB defaults apply).
- Simulink and `simulate_acc` may differ slightly around mode switches.
