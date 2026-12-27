# Requirements (solution) - 01 Motor control

| ID | Requirement (shall statement) | Rationale | Verification method | Linked model element | Linked test |
|---|---|---|---|---|---|
| REQ-001 | For a $1.0\,\text{rad/s}$ step input from rest, motor speed $\omega(t)$ shall settle within $\pm 2\%$ of $\omega_{\text{ref}}$ in under $2.0\,\text{s}$. | Closed-loop response speed | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testSettlingTime` |
| REQ-002 | Closed-loop overshoot for a $1.0\,\text{rad/s}$ step input shall be less than $5\%$. | Avoid mechanical/current stress | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testOvershoot` |
| REQ-003 | Steady-state speed error at $t = 3.0\,\text{s}$ shall be less than $1\%$ of $\omega_{\text{ref}}$. | Integral action check | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testSteadyStateError` |
| REQ-004 | With $\omega_{\text{ref}} = 0\,\text{rad/s}$ and zero initial states, $\omega(t)$ shall remain $0 \pm 10^{-6}\,\text{rad/s}$. | Zero-input equilibrium check | Test (MIL) | `motor_speed/DC Motor Plant` | `MotorControlMilTest/testZeroInput` |
| REQ-005 | The voltage command shall satisfy $\lvert V_{\text{cmd}} \rvert \le 12\,\text{V}$ at all times. | Actuator limit (assumed 12 V supply until the motor is chosen) | Test (MIL) | `motor_speed/PID Controller` | `MotorControlMilTest/testActuatorLimit` |
