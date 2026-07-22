# Parameterized ALU (Verilog)

## Overview

This project is a **parameterized Arithmetic Logic Unit (ALU)** designed in Verilog HDL. The ALU is written in a way that the data width can be changed using a single parameter, making the design reusable for different applications.

The project was developed to strengthen my understanding of combinational RTL design, parameterization, and digital logic implementation. Along with the RTL, a self-checking testbench was created to verify the functionality of all supported operations.

---

## Features

* Parameterized data width (`WIDTH`)
* Pure combinational design
* Synthesizable RTL
* Self-checking Verilog testbench
* Supports arithmetic, logical, shift, and comparison operations

---

## Supported Operations

| Opcode | Operation            |
| ------ | -------------------- |
| 0000   | Addition             |
| 0001   | Subtraction          |
| 0010   | AND                  |
| 0011   | OR                   |
| 0100   | XOR                  |
| 0101   | NOT (A)              |
| 0110   | Shift Left           |
| 0111   | Shift Right          |
| 1000   | Equal (A == B)       |
| 1001   | Greater Than (A > B) |
| 1010   | Less Than (A < B)    |

---

## Status Flags

The ALU generates the following status flags:

* **Carry** – Generated during arithmetic operations.
* **Zero** – Asserted when the result is zero.

---


## Simulation

The design was verified using a self-checking testbench. Multiple directed test cases were used to validate each ALU operation, including arithmetic, logical, shift, and comparison functions. The testbench automatically compares the DUT output with the expected result and reports **PASS** or **FAIL**.

---

## Skills Used

* Verilog HDL
* RTL Design
* Combinational Logic Design
* Parameterized Modules
* Digital Logic
* Testbench Development
* Functional Verification
* Simulation & Debugging

---

## Future Improvements

Some features that can be added in future versions:

* Signed arithmetic support
* Overflow flag
* Parity flag
* Variable shift amount
* Multiplication and Division operations
* SystemVerilog/UVM-based verification

---

## Learning Outcome

This project helped me understand:

* Designing reusable parameterized RTL modules
* Writing synthesizable Verilog code
* Generating and using status flags
* Building a self-checking testbench
* Verifying RTL functionality through simulation

---

## Author

**Niharika Naik**

PGCP-VLSI | RTL Design | Digital Design | Verification Enthusiast
