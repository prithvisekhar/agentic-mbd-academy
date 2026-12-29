# Wiring (draft, not verified)

**Do not wire from this table yet.** Pin numbers depend on the board and driver chosen.

| Signal | Direction | Pin | Type (digital/analogue/PWM) | Notes |
|---|---|---|---|---|
| Motor speed command | Arduino to driver | TODO(verify) | PWM | From `V_cmd` / 12 V |
| Motor direction | Arduino to driver | TODO(verify) | digital | Sign of `V_cmd` |
| Encoder A | encoder to Arduino | TODO(verify) | digital | Interrupt-capable pin |
| Encoder B | encoder to Arduino | TODO(verify) | digital | |
| Ground | common | GND | - | Supply, driver and board share ground |
