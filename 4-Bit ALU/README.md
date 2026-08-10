# 4-Bit ALU in Verilog

A simple 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL.

## Features

The ALU supports 8 operations:

| ALU_Sel | Operation | Description |
|---------|-----------|-------------|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A AND B |
| 011 | OR | A OR B |
| 100 | XOR | A XOR B |
| 101 | NOT | NOT A |
| 110 | SHL | Shift A left |
| 111 | SHR | Shift A right |

## Inputs

- `A` - 4-bit input
- `B` - 4-bit input
- `ALU_Sel` - 3-bit operation selector

## Outputs

- `ALU_Out` - 4-bit ALU result
- `Carry_Out` - Carry/shift-out flag
- `Zero` - Indicates whether the result is zero

## Project Structure

```text
4-bit-ALU/
├── src/
│   └── alu_4bit.v
├── tb/
│   └── alu_4bit_tb.v
└── README.md
