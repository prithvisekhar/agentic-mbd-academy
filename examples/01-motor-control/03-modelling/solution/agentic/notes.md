# Notes

Nothing here has been run. MATLAB was not available when the files were written.

## Design choices
- RC: Step (at t = 0, final value `V_in`), Sum, Gain `1/(R*C)`, Integrator, Outport.
- Motor: plant built from basic blocks in `DC Motor Plant`; controller is the built-in
  Simulink PID Controller block (parallel form, filter N, +/-12 V, clamping).
- The limit is stored as `V_max` in the model workspace.
- Both builders close any loaded model of the same name without saving it, and
  overwrite the `.slx` in `targetDir`. `targetDir` must already exist.
- MATLAB versions use `ode45` with fixed output grids (RC 0.01 s, motor 1 ms).
  The motor version reproduces the block's filter form `D = N*(Kd*e - x)` and its
  clamping rule.

## Assumptions
- The derivative acts on the error, so the reference step gives a derivative kick.
  The 12 V limit absorbs it.
- "Settling time 2%" means omega stays within 0.98 to 1.02 rad/s.
- Simulink results use variable time steps, so tests should interpolate at t = 1 s.

## Gains and requirements
The given gains are unchanged. This is a hand estimate, not a simulation:
- DC gain is about 0.0999 (rad/s)/V, so 1 rad/s needs about 10 V, leaving about 2 V
  of headroom below the limit.
- Open-loop poles are near -2 and -10 rad/s. The controller stays saturated for most
  of the rise, then the integrator closes the remaining error with a time constant of
  about Kp/Ki = 0.5 s.
- Estimated 2% settling time is roughly 1.5 to 1.8 s, with little or no overshoot.
  The margin to the 2.0 s limit is the weakest point.

## Unsure about
- Clamping can switch rapidly at the limit. This may slow either simulation, or raise
  a zero-crossing warning or error in Simulink.
- The Simulink and MATLAB motor traces may differ slightly while saturated.
- The PID block parameter names and `arrangeSystem` behaviour in R2026b are from
  memory of the API.
