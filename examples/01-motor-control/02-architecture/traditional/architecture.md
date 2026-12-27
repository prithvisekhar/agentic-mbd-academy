# Architecture (solution) - 01 Motor control

Define the closed-loop speed-control architecture separating the **PID Controller** from the **DC Motor Plant** subsystem so the controller can later target code generation (Phase 05) and SIL (Phase 06).

- **Reference input:** `omega_ref` ($\text{rad/s}$, scalar double)
- **Control command:** `V_cmd` ($\text{V}$, scalar double, controller output to plant)
- **Plant output:** `omega` ($\text{rad/s}$, scalar double, rotor angular velocity)
- **Plant states:** armature current $i$ ($\text{A}$, initial $0$) and rotor speed $\omega$ ($\text{rad/s}$, initial $0$)
- **Coupled equations:**
  - Electrical: $L \frac{di}{dt} = V_{\text{cmd}} - R i - K_e \omega$
  - Mechanical: $J \frac{d\omega}{dt} = K_t i - b \omega$
