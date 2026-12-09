# Verilog cheat sheet

- A module is a hardware block with inputs and outputs.
- [3:0] describes a four-bit signal.
- assign describes logic that responds to its inputs without a clock.
- A clocked block updates state at a clock edge.
- I use <= when updating clocked state.
- In older Verilog, wire is a net and reg is a procedural variable.
  reg does not automatically mean a physical flip-flop.
- SystemVerilog logic is the signal type used in my examples.
