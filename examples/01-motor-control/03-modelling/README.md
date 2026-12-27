# Modelling - 01 Motor Control

## Objective
Build the first-principles DC motor plant and PID speed controller in Simulink (`motor_speed.slx`) and tune `Kp`, `Ki`, `Kd` to meet `REQ-001` through `REQ-005`.

=== "Traditional"
    1. Create `motor_speed.slx` in `traditional/` with a `DC Motor Plant` subsystem implementing the electrical and mechanical differential equations.
    2. Add a `PID Controller` block (`Form = Parallel`, `P = Kp`, `I = Ki`, `D = Kd`, `N = N`) driven by `omega_ref - omega`. Limit its output to $\pm 12\,\text{V}$ with anti-windup (`clamping`), and log `V_cmd` as the second root Outport.
    3. Define motor parameters (`J = 0.01`, `b = 0.1`, `Ke = 0.01`, `Kt = 0.01`, `R = 1`, `L = 0.5`) and initial PID gains (`Kp = 100`, `Ki = 200`, `Kd = 10`, `N = 100`) in the Model Workspace.
    4. Simulate for `StopTime = 3` s and verify settling time, overshoot, and steady-state error.

=== "Agentic (MCP)"
    1. You can use the reference builder script [`build_motor_speed.m`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/01-motor-control/03-modelling/build_motor_speed.m) or prompt your agent via MCP:
       > "Build `motor_speed.slx` in `agentic/` with a `DC Motor Plant` subsystem (J=0.01, b=0.1, K=0.01, R=1, L=0.5) and a parallel PID controller (Kp=100, Ki=200, Kd=10, N=100), output limited to +/-12 V with clamping anti-windup, and V_cmd logged as the second Outport. Run a 3 s step simulation and plot `omega`."
    2. **Check for common agent pitfalls:** incorrect sign on viscous damping feedback (the plant alone becomes unstable, but the PID loop can hide it) or on back-EMF (small effect with these parameters and not caught by the current tests, so check the sign by inspection), or leaving `V_cmd` unlimited (these gains ask for about 1100 V on a unit step) or limiting it without anti-windup.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Inspect the `DC Motor Plant` subsystem wiring and closed-loop step response plot.

## Validation evidence
Saved `motor_speed.slx` + step-response and control-effort plots.

## Key learning
Always inspect the internal plant feedback signs (back-EMF and damping must oppose motion/voltage) before trusting a closed-loop plot.

## Resources
See [external sources](../../../common/resources/external-sources.md).
