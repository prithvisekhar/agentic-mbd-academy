# MBD and the V-model

Model-Based Design verifies embedded control software progressively across **MIL, SIL, PIL, and HIL**, proving numerical and functional equivalence at every step:

```mermaid
flowchart LR
    REQ["01 Requirements"] --> ARCH["02 Architecture"]
    ARCH --> MOD["03 Modelling"]
    MOD --> CODE["05 Code Generation"]
    CODE --> HIL["08 HIL (Target Hardware)"]
    MOD -. "04 MIL" .-> MIL["Plant + Controller in Simulink"]
    CODE -. "06 SIL" .-> SIL["Generated C/C++ (DLL) + Plant"]
    CODE -. "07 Static Analysis" .-> SA["Code & Model Checks"]
    HIL --> EV["09 Evidence Pack"]
```

## xIL Verification Stages
- **MIL (Model-in-the-Loop):** Controller model + plant model simulated together in Simulink to verify functional requirements before code generation.
- **SIL (Software-in-the-Loop):** C/C++ code generated from the controller (via Simulink Coder / Embedded Coder) is compiled into a host dynamic library (DLL / shared object) and run against the Simulink plant to verify **back-to-back equivalence** with MIL and measure code coverage.
- **PIL (Processor-in-the-Loop):** Compiled object code executes on the target microcontroller or instruction-set simulator to check target numerics and execution timing.
- **HIL (Hardware-in-the-Loop):** The production/target controller hardware runs in real time against a plant simulator (e.g. Simulink Real-Time or an Arduino learning rig) over physical I/O (ADC, PWM, digital I/O, CAN).
- **Orchestration:** **Simulink Test** automates requirements-linked test harnesses, back-to-back MIL-vs-SIL comparisons, and coverage reporting across stages.
