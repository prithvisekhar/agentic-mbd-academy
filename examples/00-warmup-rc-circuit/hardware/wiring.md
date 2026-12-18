# Wiring

| Signal | Direction | Pin | Type (digital/analogue/PWM) | Notes |
|---|---|---|---|---|
| `V_in` (step input) | Output (Arduino -> RC) | `D8` (or `D9`) | Digital output (0 V / 5 V) | Connect via 10 kOhm resistor to capacitor `+` node |
| `V_c` (capacitor voltage) | Input (RC -> Arduino) | `A0` | Analogue input (0–5 V, 10-bit) | Connect to node between 10 kOhm resistor and capacitor `+` |
| `GND` | Reference | `GND` | Ground | Connect to capacitor `-` lead |
