# Bill of materials

HIL setup: Arduino + resistor + capacitor; input from a digital output, voltage read on an analogue input.

| Item | Qty | Notes |
|---|---|---|
| Arduino Uno or Nano (5 V logic) | 1 | USB-powered; matches `V_in = 5 V` |
| Resistor, 10 kOhm (1/4 W) | 1 | Together with 100 uF gives $\tau = RC = 1.0\,\text{s}$ |
| Electrolytic capacitor, 100 uF (>= 10 V) | 1 | Observe polarity: `+` to resistor/A0, `-` to GND |
| Solderless breadboard + jumper wires | 1 set | |
