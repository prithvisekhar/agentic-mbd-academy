# HIL testing - 01 Motor Control

## Objective
Run the speed controller on a real motor and compare with the MIL response.

!!! warning "Do not build yet"
    The rig is a draft: parts, ratings and pins are not verified. See [safety](../hardware/safety.md). Nothing here has run on hardware.

=== "Traditional"
    1. Complete the [bill of materials](../hardware/bill-of-materials.md) and [wiring](../hardware/wiring.md), and have them reviewed.
    2. Deploy the discrete controller with the Simulink Support Package for Arduino. Do not use the MIL gains until the motor is measured; see [safety](../hardware/safety.md).
    3. A human starts and stops every run, with power within reach.
    4. Save a CSV log with columns `t`, `omega`, `V_cmd`, starting at the step.

=== "Agentic (MCP)"
    1. The agent may prepare scripts and analyse logs. It never drives the hardware.
    2. Prompt your agent:
       > "Analyse this HIL log against the requirements and compare it with the MIL response. Do not connect to any device."

## Analyse a log
```matlab
addpath('examples/01-motor-control/08-hil')
result = analyse_hil_log('my_run.csv', 1.0)
```

The limits are the MIL ones (REQ-001, 002, 003, 005). A real motor may need its own agreed limits; record any change at the human gate.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). A second person checks the wiring before power is applied.

## Validation evidence
CSV log, analysis result, and the MIL comparison.

## Key learning
A real motor differs from the model; explain the difference before tuning.

## Resources
See [external sources](../../../common/resources/external-sources.md).
