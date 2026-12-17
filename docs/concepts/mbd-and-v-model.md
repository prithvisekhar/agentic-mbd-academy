# MBD and the V-model
- **MIL** (Model-in-the-Loop): controller model + plant model, all in simulation.
- **SIL** (Software-in-the-Loop): generated code + plant model, on the host computer.
- **PIL** (Processor-in-the-Loop): generated code on the target processor.
- **HIL** (Hardware-in-the-Loop): controller on real hardware with real or emulated I/O.
- **Key proof:** back-to-back equivalence between MIL, SIL and HIL within agreed tolerances.

TODO: add V-model diagram (Mermaid).
