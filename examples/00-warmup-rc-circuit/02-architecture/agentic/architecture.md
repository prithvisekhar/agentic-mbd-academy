# Architecture (solution) - Warm-up: RC circuit

Define the signal boundary, parameters, and solver assumptions for `rc_plant` before building blocks in Simulink.

- **Inputs:** `V_in` (V, scalar double, 0 V or 5 V step at $t = 0\,\text{s}$)
- **Outputs:** `V_c` (V, scalar double, capacitor voltage)
- **Parameters:** `R = 10e3` ($\Omega$), `C = 100e-6` ($\text{F}$), initial voltage `Vc0 = 0` ($\text{V}$)
- **Plant equation:** $\dot{V}_c = \frac{V_{\text{in}} - V_c}{RC}$
- **Solver:** Continuous fixed-step or variable-step (`ode45`, `MaxStep = 0.01 s`) for MIL; discrete fixed-step when preparing for hardware logging.
