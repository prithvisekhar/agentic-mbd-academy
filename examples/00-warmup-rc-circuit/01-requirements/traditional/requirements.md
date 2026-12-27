# Requirements (solution) - Warm-up: RC circuit

| ID | Requirement (shall statement) | Rationale | Verification method | Linked model element | Linked test |
|---|---|---|---|---|---|
| REQ-001 | Starting from $V_c(0) = 0\,\text{V}$, the model shall reach $63.2\% \pm 2\%$ of $V_{\text{in}}$ ($3.16\,\text{V}$ for $V_{\text{in}}=5\,\text{V}$) at $t = \tau = 1.0\,\text{s}$. | First-order time constant check | Test (MIL) | `rc_plant/Integrator` | `RcCircuitMilTest/testTimeConstant` |
| REQ-002 | The model shall settle within $\pm 2\%$ of $V_{\text{in}}$ ($4.90\,\text{V}$–$5.10\,\text{V}$) by $t = 5\tau = 5.0\,\text{s}$. | Steady-state accuracy check | Test (MIL) | `rc_plant/Gain` | `RcCircuitMilTest/testSteadyState` |
| REQ-003 | With $V_{\text{in}} = 0\,\text{V}$ and $V_c(0) = 0\,\text{V}$, $V_c(t)$ shall remain $0\,\text{V} \pm 1\,\text{mV}$ for all $t \ge 0$. | Zero-input / initial-condition check | Test (MIL) | `rc_plant/Integrator` | `RcCircuitMilTest/testZeroInput` |
