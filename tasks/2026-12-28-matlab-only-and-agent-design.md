# Design: MATLAB-only simulation and agent answers (examples 00 and 01)

## Intent
Each example can be solved in MATLAB without Simulink, and `solution` holds a genuine agent attempt to compare against.

## Approaches
- **Chosen:** MATLAB scripts meet the same requirements as the Simulink models.
- Rejected: only compare script output with Simulink output (misses a mistake both share).

## Interfaces
- `[t, V_c] = simulate_rc(V_in)`: column vectors, t from 0 to 5 s; R = 10e3, C = 100e-6, V_c(0) = 0.
- `[t, omega, V_cmd] = simulate_motor(omega_ref)`: column vectors, t from 0 to 3 s, zero initial state.
  J = 0.01, b = 0.1, Ke = Kt = 0.01, R = 1, L = 0.5, Kp = 100, Ki = 200, Kd = 10, N = 100,
  |V_cmd| <= 12 V with clamping anti-windup.
- Only base MATLAB (`ode45` or `ode15s`) inside the functions.

## Files
- `main`: `03-modelling/starter/simulate_*.m`; `tests/RcCircuitScriptTest.m`, `tests/MotorControlScriptTest.m`.
- `solution`: `03-modelling/solution/simulate_*.m`; `03-modelling/solution/agentic/` (agent's `.m`, `.slx`, `run-log.md`).

## Tests
`MODEL_DIR` set: judge the script there. Unset: judge the solution if the branch has one, else skip.

## Agent run
A fresh agent gets the phase prompts, requirements and interfaces only. It does not use MCP. Its first files are committed unchanged; every correction is a later commit and a line in `run-log.md`.

## Constraints
All development runs in MATLAB Online (CI still runs on pull requests). Nothing merges into `main` or `solution` without approval. Out of scope: examples 02 and 03, phases 05-09.
