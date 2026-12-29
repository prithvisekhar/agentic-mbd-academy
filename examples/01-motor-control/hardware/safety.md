# Safety

**Not ready: do not build.** The parts and wiring are unverified drafts.

- Agents never drive hardware. A human runs every session.
- Check power ratings before connecting.
- Rotating parts: fix the motor down; keep fingers, hair and loose items clear.
- A stalled motor draws high current: use a current-limited supply and a fuse.
- Never power the motor from the Arduino pins or its USB supply.
- Keep a power switch within reach, and switch off before changing wiring.
- Before the first powered run, turn the shaft by hand with motor power off and check the encoder counts and sign.
- If the encoder is unplugged or A and B are swapped, the controller can drive the motor to full voltage and hold it there. Stop the run at once.
- First run: low voltage limit, low current limit, no load.
- Do not use the MIL gains until the motor's parameters have been measured. On a different motor they can swing the command between full forward and full reverse.
