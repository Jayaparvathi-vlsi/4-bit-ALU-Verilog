# 4-Bit ALU in Verilog

## Project Overview

A combinational 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL. This project performs arithmetic, logical, and shift operations based on a 3-bit opcode.

The design is simulated using EDA Playground and Icarus Verilog.

## Ports

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `a` | Input | 4 bits | First operand |
| `b` | Input | 4 bits | Second operand |
| `opcode` | Input | 3 bits | Operation selection code |
| `result` | Output reg | 4 bits | ALU output |
| `carry` | Output reg | 1 bit | Carry output flag |
| `zero` | Output wire | 1 bit | High when result is zero |

## Supported Operations

| Opcode | Operation | Expression |
| :--- | :--- | :--- |
| `3'b000` | Addition | `{carry, result} = a + b` |
| `3'b001` | Subtraction | `result = a - b` |
| `3'b010` | Bitwise AND | `result = a & b` |
| `3'b011` | Bitwise OR | <code>result = a &#124; b</code> |
| `3'b100` | Bitwise XOR | `result = a ^ b` |
| `3'b101` | Bitwise NOT | `result = ~a` |
| `3'b110` | Logical Left Shift | `result = a << 1` |
| `3'b111` | Logical Right Shift | `result = a >> 1` |

## Status Flags

- **Carry Flag:** Indicates the carry-out during addition.
- **Zero Flag:** Indicates whether the ALU result is zero.

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## How to Run

1. Open [EDA Playground](https://edaplayground.com/).
2. Paste `alu_4bit.v` into the design window.
3. Paste the testbench code into the testbench window.
4. Select Icarus Verilog as the simulator.
5. Click Run to execute the simulation.
6. Check the simulation output and waveform.

## Project Files

- `rtl/alu_4bit.v` – ALU design code
- `tb/alu_4bit_tb.v` – Testbench code
- `sim/alu_waveform.png` – Simulation waveform

## What I Learned

- Writing combinational logic using `always @(*)`
- Using `case` statements to select ALU operations
- Performing arithmetic and logical operations
- Understanding carry and zero flags
- Writing a Verilog testbench
- Simulating and verifying the design using EDA Playground
