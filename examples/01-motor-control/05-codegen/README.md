# Code generation - 01 Motor Control

## Objective
Generate C code from the `PID Controller` in `motor_speed.slx`. The plant stays in Simulink.

!!! warning "Untested"
    These steps have not been run for this repository: they need products that were not available. TODO(verify) each step against the documentation for your release.

=== "Traditional"
    1. Put the controller in its own atomic subsystem or referenced model.
    2. Use a fixed-step solver, and replace the continuous PID with a discrete one at your sample time. Keep a continuous solver (for example `ode4`) while the plant is in the model; only the controller is discrete.
    3. Re-run the MIL tests on the discrete model before generating code.
    4. Generate code with Embedded Coder and read the report.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Propose the code generation settings for the controller, with a reason for each. Change nothing until I approve."
    2. **Check for common agent pitfalls:** changing gains or tolerances to hide a discretisation error.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm the discrete model still passes MIL.

## Validation evidence
Code generation report and the passing MIL run of the discrete model.

## Key learning
Code generation starts from a discrete controller, so re-test after discretising.

## Resources
See [external sources](../../../common/resources/external-sources.md).
