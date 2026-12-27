# Requirements - 01 Motor Control

## Objective
Define testable closed-loop speed-control requirements for a first-principles DC motor plant ($J = 0.01\,\text{kg}\cdot\text{m}^2$, $b = 0.1\,\text{N}\cdot\text{m}\cdot\text{s}$, $K = 0.01$, $R = 1\,\Omega$, $L = 0.5\,\text{H}$) with a unit step speed reference $\omega_{\text{ref}} = 1.0\,\text{rad/s}$.

| ID | Requirement (shall statement) | Rationale | Verification method | Linked model element | Linked test |
|---|---|---|---|---|---|
| REQ-001 | For a $1.0\,\text{rad/s}$ step input from rest, motor speed $\omega(t)$ shall settle within $\pm 2\%$ of $\omega_{\text{ref}}$ in under $2.0\,\text{s}$. | Closed-loop response speed | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testSettlingTime` |
| REQ-002 | Closed-loop overshoot for a $1.0\,\text{rad/s}$ step input shall be less than $5\%$. | Avoid mechanical/current stress | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testOvershoot` |
| REQ-003 | Steady-state speed error at $t = 3.0\,\text{s}$ shall be less than $1\%$ of $\omega_{\text{ref}}$. | Integral action check | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testSteadyStateError` |
| REQ-004 | With $\omega_{\text{ref}} = 0\,\text{rad/s}$ and zero initial states, $\omega(t)$ shall remain $0 \pm 10^{-6}\,\text{rad/s}$. | Zero-input equilibrium check | Test (MIL) | `motor_speed/DC Motor Plant` | `MotorControlMilTest/testZeroInput` |
| REQ-005 | The voltage command shall satisfy $\lvert V_{\text{cmd}} \rvert \le 12\,\text{V}$ at all times. | Actuator limit (assumed 12 V supply until the motor is chosen) | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testActuatorLimit` |

=== "Traditional"
    1. Open the blank template `traditional/requirements.md`.
    2. Write `REQ-001` through `REQ-005` with explicit units (`rad/s`, `s`, `%`) and verification methods.
    3. Map each requirement to the planned controller/plant subsystem and test case.

=== "Agentic (MCP)"
    1. Open the blank template `agentic/requirements.md`.
    2. Prompt your agent:
       > "Draft 5 testable speed-control requirements for a DC motor (J=0.01, b=0.1, K=0.01, R=1, L=0.5) tracking a 1 rad/s step. Include settling time, overshoot, steady-state error, zero-input checks, and a 12 V limit on the voltage command. Wait for approval."
    3. **Check for common agent pitfalls:** mixing RPM and rad/s without unit conversion, omitting initial conditions, or setting contradictory targets (e.g., 10 ms settling time with $L = 0.5\,\text{H}$ and no voltage limit).

## Files
- **Starter:** [`traditional/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/01-motor-control/01-requirements/traditional/requirements.md) or [`agentic/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/01-motor-control/01-requirements/agentic/requirements.md)
- **Solution** (open after your own attempt): [`requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/01-motor-control/01-requirements/traditional/requirements.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm units (`rad/s`) and numeric tolerances are consistent across all 5 requirements.

## Validation evidence
Requirements table + trace matrix in `traditional/` or `agentic/`.

## Key learning
Always lock physical units (`rad/s` vs `RPM`) in Phase 01—unit mismatches are one of the most common errors when agents translate requirements into Simulink gains.

## Resources
See [external sources](../../../common/resources/external-sources.md).
