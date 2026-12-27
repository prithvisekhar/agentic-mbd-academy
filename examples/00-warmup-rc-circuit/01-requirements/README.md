# Requirements - Warm-up: RC Circuit

## Objective
Define testable, unambiguous requirements for a first-order RC circuit plant model driven by a 5 V step input ($R = 10\,\text{k}\Omega$, $C = 100\,\mu\text{F}$, $\tau = RC = 1.0\,\text{s}$).

| ID | Requirement (shall statement) | Rationale | Verification method | Linked model element | Linked test |
|---|---|---|---|---|---|
| REQ-001 | Starting from $V_c(0) = 0\,\text{V}$, the model shall reach $63.2\% \pm 2\%$ of $V_{\text{in}}$ ($3.16\,\text{V}$ for $V_{\text{in}}=5\,\text{V}$) at $t = \tau = 1.0\,\text{s}$. | First-order time constant check | Test (MIL) | `rc_plant/Integrator` | `RcCircuitMilTest/testTimeConstant` |
| REQ-002 | The model shall settle within $\pm 2\%$ of $V_{\text{in}}$ ($4.90\,\text{V}$–$5.10\,\text{V}$) by $t = 5\tau = 5.0\,\text{s}$. | Steady-state accuracy check | Test (MIL) | `rc_plant/Gain` | `RcCircuitMilTest/testSteadyState` |
| REQ-003 | With $V_{\text{in}} = 0\,\text{V}$ and $V_c(0) = 0\,\text{V}$, $V_c(t)$ shall remain $0\,\text{V} \pm 1\,\text{mV}$ for all $t \ge 0$. | Zero-input / initial-condition check | Test (MIL) | `rc_plant/Integrator` | `RcCircuitMilTest/testZeroInput` |

=== "Traditional"
    1. Open the blank template `traditional/requirements.md`.
    2. Write `REQ-001` through `REQ-003` with explicit parameters ($R$, $C$, $V_{\text{in}}$), tolerances, and verification methods.
    3. Map each requirement to its planned Simulink block and test ID.

=== "Agentic (MCP)"
    1. Open the blank template `agentic/requirements.md`.
    2. Prompt your agent:
       > "Draft 3 testable requirements for a 10 kOhm, 100 uF RC circuit with a 5 V step input. Include tolerances and verification methods. Wait for my approval before writing."
    3. **Check for common agent pitfalls:** vague tolerances ("about 63%"), missing initial condition $V_c(0) = 0\,\text{V}$, or inventing Simulink block names before modelling.

## Files
- **Starter:** [`traditional/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/00-warmup-rc-circuit/01-requirements/traditional/requirements.md) or [`agentic/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/00-warmup-rc-circuit/01-requirements/agentic/requirements.md)
- **Solution** (open after your own attempt): [`requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/00-warmup-rc-circuit/01-requirements/traditional/requirements.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm every requirement has a numeric tolerance and a verification method.

## Validation evidence
Requirements table + trace matrix in `traditional/` or `agentic/`.

## Key learning
A requirement without an explicit initial condition and numeric tolerance cannot be turned into an automated pass/fail MIL test.

## Resources
See [external sources](../../../common/resources/external-sources.md).
