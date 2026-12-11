# Multi-Resolution Digital Timer & Multiplexed Display (SystemVerilog / FPGA)

A hierarchical RTL digital system designed in SystemVerilog for FPGA platforms, integrating four independent timer channels with distinct time resolutions (10s, 1s, 100ms, 10ms), local 4x4 RAM storage, and a time-multiplexed 7-segment display controller.

## Overview

The architecture combines sequential timing and memory logic with combinational routing and decoding blocks inside a unified top-level module (Top.sv). Each timer channel derives its own clock enable tick from the system clock and compares/selects timing data stored in a 4x4 RAM block, while the top-level display pipeline scans and renders the active digit values onto a 4-digit 7-segment display.

## Module Hierarchy

- Top.sv — Top-level module interconnecting the four timer instances and the multiplexed display pipeline.
- Timer.sv — Parameterizable timer unit integrating a frequency divider, 4x4 RAM block, counter, and 2-to-1 multiplexer (instantiated as Timer_10s, Timer_1s, Timer_100ms, and Timer_10ms).
- Div_Frecv.sv — Clock frequency divider generating the target time-base ticks (10s, 1s, 100ms, 10ms).
- RAM_4x4.sv — 4-word by 4-bit RAM block storing timing presets/thresholds.
- Counter_Param.sv — Parameterized counter used both inside the timer channels and for top-level display scanning.
- MUX_2in.sv — 2-to-1 multiplexer selecting between live counter values and stored RAM data.
- MUX_4in.sv — 4-to-1 multiplexer selecting the active timer channel/digit for display.
- Decodor.sv — Digit enable decoder controlling the active 7-segment anode/cathode.
- Transcodor.sv — 4-bit binary/BCD to 7-segment display transcoder.

## Tools & Technologies

- HDL: SystemVerilog (RTL Design)
- EDA & Simulation: Xilinx Vivado
