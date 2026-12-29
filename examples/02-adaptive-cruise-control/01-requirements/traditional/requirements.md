# Requirements (solution) - 02 Adaptive Cruise Control

| ID | Requirement (shall statement) | Rationale | Verification method | Linked model element | Linked test |
|---|---|---|---|---|---|
| REQ-001 | With no close lead, speed shall reach the set speed of 30 m/s from 20 m/s within 0.5 m/s by 30 s. | Proposed value, to be approved | Test (MIL) | `acc_follow` | `AccMilTest` |
| REQ-002 | Speed shall never exceed the set speed by more than 0.5 m/s. | Proposed value, to be approved | Test (MIL) | `acc_follow` | `AccMilTest` |
| REQ-003 | Behind a lead at 22 m/s, the gap shall be within 2 m of the desired gap (5 + 1.5 v) at 60 s. | Proposed value, to be approved | Test (MIL) | `acc_follow` | `AccMilTest` |
| REQ-004 | When the lead brakes from 25 to 15 m/s at 2 m/s^2, the gap shall stay above 10 m. | Proposed value, to be approved | Test (MIL) | `acc_follow` | `AccMilTest` |
| REQ-005 | The acceleration command shall stay within -3 to 2 m/s^2. | Proposed value, to be approved | Test (MIL) | `acc_follow` | `AccMilTest` |
