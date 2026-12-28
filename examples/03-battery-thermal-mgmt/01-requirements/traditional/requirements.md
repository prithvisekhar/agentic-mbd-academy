# Requirements (solution) - 03 Battery Thermal Management

| ID | Requirement (shall statement) | Rationale | Verification method | Linked model element | Linked test |
|---|---|---|---|---|---|
| REQ-001 | With a 100 W load at 25 degC ambient from 25 degC, temperature shall stay at or below 36 degC. | Proposed value, to be approved | Test (MIL) | `btms_control` | `BtmsMilTest` |
| REQ-002 | From 0 degC at 0 degC ambient, temperature shall reach 10 degC within 1800 s. | Proposed value, to be approved | Test (MIL) | `btms_control` | `BtmsMilTest` |
| REQ-003 | The mode shall not change more than once in any 60 s window. | Proposed value, to be approved | Test (MIL) | `btms_control` | `BtmsMilTest` |
| REQ-004 | Heater and cooler shall never be on together. | Proposed value, to be approved | Test (MIL) | `btms_control` | `BtmsMilTest` |
| REQ-005 | A sensor reading outside -40 to 90 degC shall latch Fault with both actuators off. | Proposed value, to be approved | Test (MIL) | `btms_control` | `BtmsMilTest` |
