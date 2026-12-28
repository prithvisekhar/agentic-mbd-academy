# Requirements - 03 Battery Thermal Management

## Objective
Testable requirements for temperature limits, mode switching and sensor faults. The numbers are proposals for a learning model.

| ID | Requirement |
|---|---|
| REQ-001 | With a 100 W load at 25 degC ambient from 25 degC, temperature shall stay at or below 36 degC. |
| REQ-002 | From 0 degC at 0 degC ambient, temperature shall reach 10 degC within 1800 s. |
| REQ-003 | The mode shall not change more than once in any 60 s window. |
| REQ-004 | Heater and cooler shall never be on together. |
| REQ-005 | A sensor reading outside -40 to 90 degC shall latch Fault with both actuators off. |


=== "Traditional"
    Write the shall-statements into `traditional/requirements.md`, with units and a verification method.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Draft testable requirements for temperature limits, mode switching and sensor faults. Include tolerances and verification methods. Wait for my approval."
    2. **Check:** vague tolerances, missing initial conditions, missing units.

## Files
- **Starter:** [`traditional/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/03-battery-thermal-mgmt/01-requirements/traditional/requirements.md) or [`agentic/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/03-battery-thermal-mgmt/01-requirements/agentic/requirements.md)
- **Solution** (open after your own attempt): [`requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/03-battery-thermal-mgmt/01-requirements/traditional/requirements.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm every requirement has a number and a unit.

## Validation evidence
Requirements table with trace links.

## Key learning
A requirement without a number and a starting condition cannot become a pass/fail test.

## Resources
See [external sources](../../../common/resources/external-sources.md).
