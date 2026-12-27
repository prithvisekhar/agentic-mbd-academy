# Architecture - 01 Motor Control

## Objective
Define the closed-loop speed-control architecture separating the **PID Controller** from the **DC Motor Plant** subsystem so the controller can later target code generation (Phase 05) and SIL (Phase 06).

- **Reference input:** `omega_ref` ($\text{rad/s}$, scalar double)
- **Control command:** `V_cmd` ($\text{V}$, scalar double, controller output to plant)
- **Plant output:** `omega` ($\text{rad/s}$, scalar double, rotor angular velocity)
- **Plant states:** armature current $i$ ($\text{A}$, initial $0$) and rotor speed $\omega$ ($\text{rad/s}$, initial $0$)
- **Coupled equations:**
  - Electrical: $L \frac{di}{dt} = V_{\text{cmd}} - R i - K_e \omega$
  - Mechanical: $J \frac{d\omega}{dt} = K_t i - b \omega$

=== "Traditional"
    1. Sketch the closed-loop block diagram with two clear subsystems: `PID Controller` and `DC Motor Plant`.
    2. Document signal names, units, and Model Workspace parameters (`J`, `b`, `Ke`, `Kt`, `R`, `L`, `Kp`, `Ki`, `Kd`, `N`) in `traditional/architecture.md`.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Propose a Simulink architecture for closed-loop DC motor speed control (`motor_speed`). Separate controller and plant into subsystems, list all signals with units, and specify solver settings. Do not build yet."
    2. **Check for common agent pitfalls:** flattening plant and controller together (which blocks clean SIL replacement later), forgetting back-EMF feedback $K_e \omega$, or leaving out a derivative filter $N$ on the PID block.

## Files
- **Starter:** [`traditional/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/01-motor-control/02-architecture/traditional/architecture.md) or [`agentic/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/01-motor-control/02-architecture/agentic/architecture.md)
- **Solution** (open after your own attempt): [`architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/01-motor-control/02-architecture/traditional/architecture.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Approve the plant/controller boundary and parameter list before modelling.

## Validation evidence
Architecture review checklist and subsystem boundary diagram in `traditional/` or `agentic/`.

## Key learning
Separating `PID Controller` and `DC Motor Plant` in Phase 02 is what makes Phase 06 SIL back-to-back testing possible without rewiring the harness.

## Resources
See [external sources](../../../common/resources/external-sources.md).
