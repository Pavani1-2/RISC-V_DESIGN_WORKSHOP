# Week 2 – Digital Logic Design using TL-Verilog

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Design platform:** [Makerchip](https://makerchip.com/)  
**Hardware description language:** TL-Verilog  
**Topics:** Logic Gates, Combinational Designs, Sequential Designs and Pipelined Designs

---

## 1. Introduction

Digital logic design is the foundation of modern digital systems such as processors, controllers, communication devices and embedded systems. Digital circuits represent and process information using binary values, logic 0 and logic 1. Logic gates perform basic Boolean operations, while combinations of gates form circuits capable of performing arithmetic, data selection and control functions.

This week explores digital design concepts using TL-Verilog in the Makerchip environment. The activities begin with the fundamentals of logic gates and continue with practical designs including a multiplexer, a combinational calculator, an FPGA multiplier and a Pythagorean-theorem-based design. Sequential logic is explored through a sequential calculator, and pipelining concepts are demonstrated through a Fibonacci design.

Each experiment section follows the same documentation order: aim, theory, design principle, simulation-result placeholder and observation. Replace the placeholders with your own Makerchip screenshots so that every result appears immediately after the theory it demonstrates.

## 2. Objectives

- Understand binary logic and the operation of basic logic gates.
- Interpret Boolean expressions and truth tables.
- Understand the difference between combinational and sequential circuits.
- Study data selection using a multiplexer.
- Understand arithmetic operations implemented in digital hardware.
- Explore a multiplier design and a calculator implemented using combinational logic.
- Understand how a sequential calculator uses stored state and clocked updates.
- Learn the basic idea of pipelining through a Fibonacci sequence design.
- Describe and simulate digital designs using TL-Verilog in Makerchip.
- Compare simulation results with expected circuit behaviour.

## 3. Design and Simulation Environment

### 3.1 Makerchip

[Makerchip](https://makerchip.com/) is an online environment for exploring and simulating digital hardware designs. It provides an editor and simulation views that help users describe a design, run it and inspect its behaviour.

### 3.2 TL-Verilog

Transaction-Level Verilog (TL-Verilog) is a hardware description language used to describe digital hardware. In this workshop, TL-Verilog is used within Makerchip to express the logic and behaviour of the assigned designs.

### 3.3 General Simulation Workflow

1. Open the Makerchip platform.
2. Create or open the required TL-Verilog design.
3. Enter or review the design description.
4. Run the compile or simulation process.
5. Inspect the outputs, waveforms or result view.
6. Compare the observed behaviour with the expected operation.
7. Capture the result and place it in the matching section of this document.

> **Screenshot guidance:** Replace every clearly marked result placeholder below with the corresponding screenshot from your own Makerchip simulation. Keep screenshots directly below the relevant theory.

---

# 4. Logic Gates

## 4.1 Introduction

A logic gate is a digital circuit that performs a Boolean operation on one or more binary inputs and produces a binary output. Logic gates are the basic building blocks of digital systems.

A binary signal has one of two possible values:
- **Logic 0:** LOW or false.
- **Logic 1:** HIGH or true.

The operation of a logic gate can be described using a Boolean expression and a truth table.

## 4.2 AND Gate

The AND gate produces logic 1 only when both inputs are logic 1.

**Boolean expression:** (Y=A\cdot B)

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Working:** The output is HIGH only when A and B are both HIGH.

## Circuit illustration – AND gate

```mermaid
flowchart LR
 A((A)) --> G[AND]
 B((B)) --> G
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – AND gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual AND-gate result screenshot.** |

**Observation:** The simulated output should match the AND truth table for all input combinations.

## 4.3 OR Gate

The OR gate produces logic 1 when at least one input is logic 1.

**Boolean expression:** (Y=A+B)

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**Working:** The output is LOW only when both inputs are LOW.

## Circuit illustration – OR gate

```mermaid
flowchart LR
 A((A)) --> G[OR]
 B((B)) --> G
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – OR gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual OR-gate result screenshot.** |

**Observation:** The simulated output should become HIGH when either input or both inputs are HIGH.

## 4.4 NOT Gate

The NOT gate, also called an inverter, has one input and produces its complement.

**Boolean expression:** (Y=\overline{A})

| A | Y |
|---:|---:|
| 0 | 1 |
| 1 | 0 |

**Working:** A LOW input produces a HIGH output, and a HIGH input produces a LOW output.

## Circuit illustration – NOT gate

```mermaid
flowchart LR
 A((A)) --> G[NOT / Inverter]
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – NOT gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual NOT-gate result screenshot.** |

**Observation:** The output should always be the logical complement of the input.

## 4.5 NAND Gate

The NAND gate is the complement of the AND gate. Its output is LOW only when both inputs are HIGH.

**Boolean expression:** (Y=\overline{A\cdot B})

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

## Circuit illustration – NAND gate

```mermaid
flowchart LR
 A((A)) --> G[NAND]
 B((B)) --> G
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – NAND gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual NAND-gate result screenshot.** |

**Observation:** The output should be LOW only for the input combination A = 1 and B = 1. NAND is a universal gate.

## 4.6 NOR Gate

The NOR gate is the complement of the OR gate. Its output is HIGH only when both inputs are LOW.

**Boolean expression:** (Y=\overline{A+B})

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

## Circuit illustration – NOR gate

```mermaid
flowchart LR
 A((A)) --> G[NOR]
 B((B)) --> G
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – NOR gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual NOR-gate result screenshot.** |

**Observation:** The output should be HIGH only when both inputs are LOW. NOR is also a universal gate.

## 4.7 XOR Gate

The XOR (Exclusive-OR) gate produces logic 1 when its two inputs are different.

**Boolean expression:** (Y=A\oplus B)

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

## Circuit illustration – XOR gate

```mermaid
flowchart LR
 A((A)) --> G[XOR]
 B((B)) --> G
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – XOR gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual XOR-gate result screenshot.** |

**Observation:** The output should be HIGH when exactly one input is HIGH.

## 4.8 XNOR Gate

The XNOR (Exclusive-NOR) gate produces logic 1 when its two inputs are equal.

**Boolean expression:** (Y=\overline{A\oplus B})

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

## Circuit illustration – XNOR gate

```mermaid
flowchart LR
 A((A)) --> G[XNOR]
 B((B)) --> G
 G --> Y((Y))
```

**Your Makerchip simulation screenshot – XNOR gate**

| Screenshot to be added |
|---|
| **Replace this box with your actual XNOR-gate result screenshot.** |

**Observation:** The output should be HIGH when both inputs have the same value.

## 4.9 Combined Truth Table

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

## 4.10 Applications

Logic gates are used in arithmetic circuits, control units, data-selection circuits, comparison operations, memory systems and processor datapaths. Complex digital functions are constructed by combining these basic gates.

## 4.11 Overall Observation

The logic-gate simulations demonstrate how binary inputs are processed according to Boolean operations. Comparing each output with its truth table verifies the expected operation of the basic gates.

---

# 5. Combinational Designs

## 5.1 Introduction

A combinational circuit is a digital circuit whose output depends only on the present input values. It does not store previous input values as part of its functional operation. The circuit is formed by connecting logic gates to implement a required Boolean or arithmetic function.

Combinational circuits are used in arithmetic units, calculators, data-routing systems and many parts of a processor.

## 5.2 Multiplexer (MUX)

A multiplexer is a data-selection circuit. It selects one of several input signals and forwards the selected signal to a single output. The selection is controlled by one or more select lines.

### 2-to-1 Multiplexer

A 2-to-1 multiplexer has two data inputs, A and B, one select input S and one output Y.

**Boolean expression:**

[
Y=\overline{S}A+SB
]

| Select S | Output |
|---:|---|
| 0 | A |
| 1 | B |

**Working:** When S = 0, input A is selected. When S = 1, input B is selected. A multiplexer is useful when a circuit must choose one data source from several available sources.

## Circuit illustration – 2-to-1 MUX

```mermaid
flowchart LR
 A((Input A)) --> M[MUX]
 B((Input B)) --> M
 S((Select S)) --> M
 M --> Y((Output Y))
```

**Your Makerchip simulation screenshot – MUX**

| Screenshot to be added |
|---|
| **Replace this box with your actual MUX result screenshot.** |

**Observation:** The output should follow the input selected by the select signal. Verify the output for each select condition shown in the experiment.

## 5.3 Combinational Calculator

A combinational calculator is a digital circuit that performs a selected arithmetic or logical operation on its current input values. The inputs are supplied to the circuit, and the operation-selection signals determine which function is performed. The output is generated by combinational logic without storing a previous calculation as state.

### General Working Principle

1. The operands are applied at the input.
2. The operation-selection input identifies the required operation.
3. The combinational logic performs the selected operation.
4. The calculated value is presented at the output.
5. When the inputs or operation selection change, the output responds according to the new values.

**Design considerations:** The supported operations, operand width, output width and handling of overflow depend on the actual implementation. Document these details according to the Makerchip design used in the workshop.

## Functional block diagram – Combinational calculator

```mermaid
flowchart LR
 A[Operand A] --> ALU[Combinational operation logic]
 B[Operand B] --> ALU
 OP[Operation select] --> ALU
 ALU --> R[Result]
```

**Your Makerchip simulation screenshot – Combinational calculator**

| Screenshot to be added |
|---|
| **Replace this box with your actual combinational-calculator result screenshot.** |

**Observation:** The output should correspond to the current operands and selected operation. Compare the displayed result with the expected result for the input combination used in the simulation.

## 5.4 FPGA Multiplier

A multiplier is an arithmetic circuit that produces the product of two input values. In digital hardware, multiplication can be implemented using partial products and addition logic. The exact architecture depends on the design requirements, such as operand width, signed or unsigned operation and desired performance.

### Basic Multiplication Principle

For two binary operands A and B, the output is their product:

[
P=A\times B
]

In a basic binary multiplication process, each bit of one operand contributes a partial product. These partial products are shifted according to bit position and added to obtain the final product.

### Design Considerations

- **Operand width:** Defines the number of bits in each input.
- **Product width:** A full product of two n-bit unsigned operands may require up to 2n bits.
- **Signed or unsigned operation:** The interpretation of input bit patterns affects the multiplication result.
- **Hardware structure:** Partial-product generation and addition logic determine the implementation.
- **Verification:** Test cases should include representative input values and compare the output with the expected product.

## Functional block diagram – Multiplier

```mermaid
flowchart LR
 A[Operand A] --> M[Multiplication logic]
 B[Operand B] --> M
 M --> P[Product]
```

**Your Makerchip simulation screenshot – FPGA multiplier**

| Screenshot to be added |
|---|
| **Replace this box with your actual multiplier result screenshot.** |

**Observation:** The multiplier output should represent the product of the two input operands according to the signedness and bit widths used in the design. Confirm that the output width is sufficient for the implemented multiplication.

## 5.5 Pythagorean Theorem Design

The Pythagorean theorem describes the relationship between the three sides of a right-angled triangle. The square of the hypotenuse is equal to the sum of the squares of the other two sides.

For perpendicular sides a and b, and hypotenuse c:

[
a^2+b^2=c^2
]

<LearningViz type_id="PYTHAGOREAN_THEOREM" locale_override="en-IN"/>

### Digital Design Principle

A digital design based on the Pythagorean theorem can use arithmetic operations to calculate or verify the relationship between the side values. Depending on the implementation, the circuit may square the two input values, add the squared values and compare the result with the square of the hypotenuse, or calculate a value using the supported arithmetic blocks.

### General Steps

1. Provide the side values as inputs.
2. Calculate the required squares using multiplication.
3. Add the squared values where required.
4. Compare or display the calculated result according to the design.
5. Check the output against the mathematical relationship.

**Implementation note:** The actual design may use integer or fixed-width arithmetic. The supported input range, precision and output format depend on the implementation.

## Functional block diagram – Pythagorean theorem

```mermaid
flowchart TD
 A[Side a] --> S1[Square a]
 B[Side b] --> S2[Square b]
 S1 --> ADD[Add squared values]
 S2 --> ADD
 ADD --> CHECK[Compare with c squared / implemented output]
 C[Hypotenuse c] --> CHECK
 CHECK --> R[Result]
```

**Your Makerchip simulation screenshot – Pythagorean theorem**

| Screenshot to be added |
|---|
| **Replace this box with your actual Pythagorean-theorem result screenshot.** |

**Observation:** The output should demonstrate the arithmetic relationship implemented by the design. Verify it using the input values and output format supported by the experiment.

## 5.6 Combinational Design – Overall Observation

The MUX, combinational calculator, multiplier and Pythagorean-theorem design demonstrate how digital logic can be used for data selection and arithmetic computation. Their outputs are determined by the current input values and control signals. Each simulation should be checked against the corresponding selection rule or mathematical operation.

---

# 6. Sequential Designs

## 6.1 Introduction

A sequential circuit is a digital circuit whose behaviour depends on present inputs and stored state. It contains memory elements and commonly uses a clock signal to control when the stored state is updated.

Unlike a combinational circuit, a sequential circuit can retain information from an earlier clock event. This property is important in registers, counters, processor control and other state-based systems.

## 6.2 Combinational and Sequential Logic Comparison

| Feature | Combinational logic | Sequential logic |
|---|---|---|
| Output depends on | Present inputs | Present inputs and stored state |
| Memory | No state storage | Uses state-storage elements |
| Clock | Not normally required | Commonly clock-controlled |
| Examples | MUX, arithmetic logic | Registers, counters, sequential calculator |

## 6.3 Sequential Calculator

A sequential calculator performs arithmetic operations while using clocked state or storage elements as part of its operation. Depending on the design, it may store operands, intermediate values or the result across clock cycles. The exact sequence of operations is determined by its control logic.

### General Working Principle

1. Input values are provided to the design.
2. The required operation is selected.
3. The design captures or processes the input according to its clock and control conditions.
4. Stored values or intermediate results are updated at the appropriate clock event.
5. The output reflects the calculator's current state and completed operation.

### Important Design Concepts

- **Clock:** Provides the timing reference for state updates.
- **State:** Represents the information retained by the design.
- **Input capture:** Stores input values when the relevant condition is met.
- **Control:** Determines the operation or state transition.
- **Output:** Presents the result according to the design's operation and timing.

## Functional block diagram – Sequential calculator

```mermaid
flowchart LR
 I[Inputs and operation] --> L[Logic and control]
 L --> REG[Clocked storage]
 CLK[Clock] --> REG
 REG --> O[Stored / displayed result]
```

**Your Makerchip simulation screenshot – Sequential calculator**

| Screenshot to be added |
|---|
| **Replace this box with your actual sequential-calculator result screenshot.** |

**Observation:** Observe how the output and stored values change across clock events. Compare the sequence with the intended operation of the calculator.

## 6.4 Sequential Design – Overall Observation

The sequential calculator demonstrates the use of stored state and clock-controlled behaviour in a digital design. Its operation must be understood over a sequence of events, rather than by considering only the present input values.

---

# 7. Pipelined Design – Fibonacci

## 7.1 Introduction to Pipelining

Pipelining is a design technique in which a computation is divided into a number of stages. Registers or other state elements separate the stages so that intermediate results can be stored between clock cycles.

Instead of completing every part of a long operation in one stage, the work is distributed across stages. Once the pipeline is filled, different data items or computation steps can be processed in different stages during the same clock period.

### General Pipeline Representation

```mermaid
flowchart LR
    A[Input] --> B[Stage 1]
    B --> C[Pipeline register]
    C --> D[Stage 2]
    D --> E[Pipeline register]
    E --> F[Stage 3]
    F --> G[Output]
```

## 7.2 Fibonacci Sequence

The Fibonacci sequence is a number sequence in which each term after the first two is obtained by adding the two preceding terms.

A common starting convention is:

[
F_0=0,\quad F_1=1
]

For subsequent terms:

[
F_n=F_{n-1}+F_{n-2}
]

The sequence begins:

[
0,\ 1,\ 1,\ 2,\ 3,\ 5,\ 8,\ 13,\ 21,\ 34,\ldots
]

## 7.3 Pipelined Fibonacci Design

A pipelined Fibonacci design organizes the computation of Fibonacci terms across clocked stages. Intermediate values are retained in pipeline registers so that the next computation can use the required preceding values.

### General Working Principle

1. Initial Fibonacci values are supplied or initialized.
2. The required previous terms are made available to the computation.
3. Addition logic calculates the next term.
4. Pipeline registers store intermediate values at clock events.
5. The sequence advances as the pipeline stages update.
6. The output presents the generated Fibonacci values according to the implemented pipeline timing.

### Important Points

- The addition operation generates each new term.
- Previous terms must be retained so that they can be used in the next calculation.
- Pipeline registers separate stages and store intermediate values.
- The output timing depends on the number and arrangement of pipeline stages.
- The initial values and reset behaviour depend on the actual implementation.

## Pipeline illustration – Fibonacci

```mermaid
flowchart LR
 A[Previous terms] --> S1[Stage 1: prepare terms]
 S1 --> R1[Pipeline register]
 R1 --> S2[Stage 2: add terms]
 S2 --> R2[Pipeline register]
 R2 --> S3[Stage 3: next term]
 S3 --> O[Sequence output]
 CLK[Clock] -.-> R1
 CLK -.-> R2
```

**Your Makerchip simulation screenshot – Pipelined Fibonacci**

| Screenshot to be added |
|---|
| **Replace this box with your actual pipelined-Fibonacci result screenshot.** |

**Observation:** Check that the generated values follow the Fibonacci recurrence and that the values appear according to the pipeline's clock-cycle timing. Account for any initial pipeline latency when interpreting the output.

## 7.4 Importance of Pipelining

Pipelining can improve the throughput of a digital design by allowing multiple operations or data items to occupy different stages at the same time. It does not automatically reduce the total latency of an individual result; the latency depends on the number of pipeline stages and the design's timing.

---

# 8. Simulation Verification and Result Documentation

Simulation is an important step in digital design because it allows the behaviour of a circuit to be examined before hardware implementation. The observed output can be compared with the expected result derived from the theory.

For each experiment, include:

1. **Experiment title:** Use the exact name of the completed design.
2. **Aim:** State what the experiment is intended to demonstrate.
3. **Theory:** Explain the principle behind the circuit.
4. **Design details:** Include the important inputs, outputs, equations or state behaviour.
5. **Simulation result:** Insert the actual Makerchip screenshot.
6. **Observation:** Explain what the result demonstrates.

### Screenshot Presentation

For a clean and professional report:

- Place each screenshot directly below its matching theory.
- Use a clear caption, such as *Figure 5.1: MUX simulation result*.
- Keep screenshots readable and avoid unnecessary cropping.
- If an experiment has more than one result view, place the views together under that experiment.
- Replace the placeholder text with your actual screenshots.
- Remove any section that does not correspond to work completed during Week 2.

---

# 9. Overall Learning Outcomes

The Week 2 activities provide experience with the following concepts:

- Understanding binary logic and the operation of fundamental gates.
- Reading and interpreting Boolean expressions and truth tables.
- Understanding data selection using a multiplexer.
- Understanding arithmetic computation in digital hardware.
- Exploring multiplier-based arithmetic and a Pythagorean-theorem application.
- Distinguishing between combinational and sequential designs.
- Understanding how clocked storage supports sequential computation.
- Learning the role of pipeline stages and intermediate registers.
- Understanding the Fibonacci recurrence in a pipelined digital design.
- Using TL-Verilog and Makerchip to describe and simulate digital hardware.
- Comparing simulation outputs with theoretical expectations.

# 10. Conclusion

Week 2 develops an understanding of digital logic design through both fundamental concepts and practical TL-Verilog experiments. Logic gates introduce the basic Boolean operations used in digital systems. Combinational designs demonstrate how these operations can be connected to perform data selection and arithmetic functions, including a MUX, a combinational calculator, an FPGA multiplier and a Pythagorean-theorem-based design.

Sequential logic introduces the use of stored state and clock-controlled updates, as demonstrated by the sequential calculator. The pipelined Fibonacci design provides an introduction to dividing a computation into stages and storing intermediate values between clock cycles.

Using Makerchip for simulation helps connect the theoretical principles with the behaviour of the implemented designs. Placing each actual simulation screenshot directly after its corresponding theory makes the documentation easier to understand, verify and review.

# 11. References and Learning Resources

1. [Makerchip – Online hardware design and simulation environment](https://makerchip.com/)
2. [TL-Verilog – Learning and documentation resources](https://www.tl-x.org/)
3. M. Morris Mano and Michael D. Ciletti, *Digital Design*, Pearson.
4. Workshop notes and experiment material used during the RISC-V Design Workshop.

---

## Final Documentation Checklist

- [ ] Confirm that the experiment headings match the actual Week 2 activities.
- [ ] Replace each screenshot placeholder with the corresponding Makerchip result.
- [ ] Add figure captions below the screenshots.
- [ ] Verify that equations and truth tables match the implemented designs.
- [ ] Write observations based on the actual simulation outputs.
- [ ] Remove any optional or unused sections that were not part of the completed workshop.
- [ ] Check that all screenshots are readable in GitHub's README view.

**Note:** The image spaces are intentional placeholders for your own simulation evidence. No simulation result has been invented or substituted.


---

## 12. Circuit and Pipeline Illustration Guide

The Mermaid illustrations above are conceptual block diagrams intended to explain signal flow. They are not screenshots of the Makerchip implementation. Replace the clearly labelled screenshot boxes with the actual simulation evidence from your experiments. Keep the theory, diagram, simulation screenshot and observation together in each experiment section.
