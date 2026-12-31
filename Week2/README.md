# Week 2 – Digital Logic Design using TL-Verilog

**Platform:** [Makerchip](https://makerchip.com/)  
**Topics:** Logic Gates, Combinational Logic and Sequential Logic

## Overview

Week 2 introduces the foundations of digital logic design using TL-Verilog on the Makerchip platform. The topics progress from basic Boolean operations to combinational circuits and sequential circuits. Each experiment should be documented with its theory, corresponding simulation result and observation together.

## Learning Objectives

- Understand the operation of fundamental logic gates.
- Interpret Boolean expressions and truth tables.
- Explain the difference between combinational and sequential logic.
- Understand basic digital circuits and state storage.
- Simulate digital designs using TL-Verilog in Makerchip.

---

# 1. Logic Gates

## 1.1 Theory

Logic gates are the basic building blocks of digital systems. They accept binary inputs (0 or 1) and generate binary outputs according to Boolean operations.

| Gate | Boolean expression | Output condition |
|---|---|---|
| AND | \(Y=A\cdot B\) | 1 when both inputs are 1 |
| OR | \(Y=A+B\) | 1 when at least one input is 1 |
| NOT | \(Y=\overline{A}\) | Complement of input A |
| NAND | \(Y=\overline{A\cdot B}\) | 0 only when both inputs are 1 |
| NOR | \(Y=\overline{A+B}\) | 1 only when both inputs are 0 |
| XOR | \(Y=A\oplus B\) | 1 when inputs differ |
| XNOR | \(Y=\overline{A\oplus B}\) | 1 when inputs are equal |

### Truth Table

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

For the NOT gate:

| A | NOT A |
|---:|---:|
| 0 | 1 |
| 1 | 0 |

## 1.2 Simulation Result

> **Insert the corresponding Makerchip simulation screenshot(s) here.**

## 1.3 Observation

The output of each gate follows its Boolean expression and truth table. Compare the simulated outputs for each input combination with the expected truth-table values.

---

# 2. Combinational Logic Designs

## 2.1 Theory

A combinational circuit produces outputs that depend only on the present input values. It does not store previous input values. Such circuits are constructed by connecting logic gates to implement Boolean functions.

### Half Adder

A half adder adds two one-bit binary inputs, A and B, and produces Sum and Carry outputs.

- Sum: \(S=A\oplus B\)
- Carry: \(C=A\cdot B\)

| A | B | Sum | Carry |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

### Full Adder

A full adder adds three one-bit inputs: A, B and carry-in (Cin).

- Sum: \(S=A\oplus B\oplus C_{in}\)
- Carry-out: \(C_{out}=AB+AC_{in}+BC_{in}\)

### Multiplexer

A multiplexer selects one of several input signals and transfers the selected input to a single output. The selection is controlled by select lines.

For a 2-to-1 multiplexer:

\(Y=\overline{S}A+SB\)

### Decoder

A decoder converts an n-bit binary input into one of up to \(2^n\) output lines. The output corresponding to the input code is activated.

### Encoder

An encoder converts an active input line into a coded binary output. The behaviour when multiple inputs are active depends on the encoder design.

## 2.2 Simulation Results

> **Insert each combinational-circuit screenshot directly below the theory of the matching experiment.**

## 2.3 Observation

The outputs of combinational circuits depend on their current inputs. The simulation results should match the expected Boolean expressions and truth tables for the implemented circuits.

---

# 3. Sequential Logic Designs

## 3.1 Theory

A sequential circuit is a digital circuit whose behaviour depends on present inputs and stored state. It contains memory elements and is commonly controlled by a clock signal.

### Latch

A latch is a level-sensitive storage element that can retain one bit of information. Its output may change while its enable condition is active.

### Flip-Flop

A flip-flop is a clock-controlled storage element that stores one bit. Its state changes in response to a specified clock event.

Common types include:

- **SR flip-flop:** Has Set and Reset inputs.
- **D flip-flop:** Stores the value at its D input on the active clock edge.
- **JK flip-flop:** Supports set, reset, hold and toggle operations.
- **T flip-flop:** Toggles its state when enabled.

### Register

A register is a group of flip-flops used to store a multi-bit binary value.

### Counter

A counter is a sequential circuit that moves through a defined sequence of states in response to clock events. It may count upward, downward or follow a specified sequence.

## 3.2 Combinational vs Sequential Logic

| Feature | Combinational logic | Sequential logic |
|---|---|---|
| Output depends on | Present inputs | Present inputs and stored state |
| Memory | No memory element | Contains memory elements |
| Clock | Usually not required | Commonly clock-controlled |
| Examples | Adders, multiplexers, decoders | Flip-flops, registers, counters |

## 3.3 Simulation Results

> **Insert each sequential-circuit screenshot directly below the theory of the matching experiment.**

## 3.4 Observation

Sequential circuits retain information in their internal state. Their simulation should be examined over time, paying attention to clock events, input changes and state transitions.

---

# 4. Overall Learning Outcomes

This week's activities build an understanding of digital systems, beginning with Boolean operations and progressing to combinational circuits and sequential circuits. Simulation in Makerchip helps verify the behaviour of the implemented designs.

# 5. Conclusion

Week 2 introduced the fundamentals of digital logic design using TL-Verilog and the Makerchip platform. Logic gates form the basic building blocks of digital systems. Combinational circuits process present inputs, while sequential circuits also use stored state. The experiments and their corresponding simulation results demonstrate these concepts.

## Tools and Platform

- [Makerchip](https://makerchip.com/) – online environment used for TL-Verilog design and simulation.
- TL-Verilog – hardware description language used for the digital designs.

---

**Documentation note:** Add only the experiments actually completed. Place each simulation screenshot immediately after its matching theory, and update the experiment headings to reflect the exact designs performed.
