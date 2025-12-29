# Microprogrammed 8-Register Processor in Verilog

This project implements a custom microprogrammed processor with 8 general-purpose registers using Verilog HDL.  
The design uses a finite state machine (FSM) based control unit and a single-bus datapath.

---

## Architecture Overview

The processor contains:

- 8 General Purpose Registers (R0–R7)
- Instruction Register (IR)
- Immediate Data Register (IMM)
- A Register (Operand)
- G Register (ALU Output)
- ALU (Add/Subtract)
- Control Unit (FSM)
- Internal Bus with Multiplexer

The architecture is similar to classic single-bus microprocessors.

---

## Instruction Format

The processor uses a **25-bit instruction format**:

DIN[24:22] → Opcode
DIN[21:19] → Destination Register (X)
DIN[18:16] → Source Register (Y)
DIN[15:0] → Immediate Data


---

## Supported Instructions

| Opcode | Instruction | Description |
|--------|------------|-------------|
| 000 | MOV | R[X] ← R[Y] |
| 001 | MOVI | R[X] ← Immediate |
| 010 | ADD | R[X] ← R[X] + R[Y] |
| 011 | SUB | R[X] ← R[X] − R[Y] |

---

## Example

To load R1 with value 10:
DIN = {3'b001, 3'b001, 3'b000, 16'd10};

Author

Srihari A S
ECE Undergraduate – VLSI & Digital Design
