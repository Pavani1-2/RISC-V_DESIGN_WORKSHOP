# Week 2 – Digital Logic Design using TL-Verilog

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Design platform:** [Makerchip](https://makerchip.com/)  
**Hardware description language:** TL-Verilog  
**Main topics:** Logic Gates, Combinational Logic and Sequential Logic

---

## 1. Introduction

Digital logic design is the foundation of modern digital systems, including processors, controllers, communication devices and embedded systems. Digital circuits represent and process information using binary values: logic 0 and logic 1. These values are manipulated by logic gates and connected together to form larger circuits.

In this week, the concepts are studied in a progressive manner. First, the basic logic gates and their Boolean operations are introduced. Next, combinational circuits are considered, where outputs are determined by the present inputs. Finally, sequential circuits are studied, where the circuit also stores information and its behaviour depends on the previous state.

The designs are described and simulated using **TL-Verilog in the Makerchip environment**. The simulation view helps examine the behaviour of a design and compare its output with the expected logic operation.

## 2. Objectives

The objectives of this week's activities are:

- To understand binary logic and the purpose of digital logic gates.
- To study the Boolean expressions and truth tables of the basic gates.
- To understand how individual gates can be combined to implement a required logic function.
- To learn the operating principles of common combinational circuits.
- To distinguish combinational circuits from sequential circuits.
- To understand the role of memory elements, clock signals and stored states.
- To describe and simulate digital logic using TL-Verilog in Makerchip.
- To interpret simulation outputs and verify whether a design behaves as expected.

## 3. Design and Simulation Environment

### 3.1 Makerchip

Makerchip is an online environment used for designing and exploring digital hardware. It provides an editor and simulation-oriented views that help a learner describe a circuit, run the design and inspect its behaviour.

### 3.2 TL-Verilog

Transaction-Level Verilog (TL-Verilog) is a hardware description language used to express digital hardware designs. It provides constructs for describing hardware behaviour and organizing design pipelines. In this workshop, TL-Verilog is used within Makerchip to implement the assigned digital logic concepts.

### 3.3 General Simulation Workflow

The general workflow for an experiment is:

1. Open the Makerchip platform.
2. Create or open the required TL-Verilog design.
3. Enter the design description in the editor.
4. Run the available compile or simulation process.
5. Inspect the output, waveform or other result view provided by the platform.
6. Compare the observed behaviour with the expected Boolean function or state behaviour.
7. Record the result and document the observation.

> **Simulation evidence:** Place the screenshot for each experiment in the result placeholder immediately after its related theory. Replace the placeholder text with your own Makerchip screenshot.

---

# 4. Logic Gates

## 4.1 Introduction to Logic Gates

A logic gate is an electronic circuit that performs a Boolean operation on one or more binary inputs and produces a single binary output. Logic gates are the fundamental building blocks used to construct digital systems.

A binary input can have only one of two values:

- **Logic 0:** Represents the LOW or false state.
- **Logic 1:** Represents the HIGH or true state.

The relationship between the input and output of a gate is represented using a Boolean expression and a truth table.

## 4.2 AND Gate

The AND gate produces logic 1 at its output only when all its inputs are logic 1. If any input is 0, the output is 0.

**Boolean expression:** (Y = A \cdot B)

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Working:** For inputs A = 1 and B = 1, the output becomes 1. For the other three input combinations, the output is 0.

**Simulation result – AND gate**

> **[Replace this space with your AND-gate Makerchip screenshot]**

**Observation:** The AND-gate output is HIGH only when both inputs are HIGH.

## 4.3 OR Gate

The OR gate produces logic 1 when at least one of its inputs is logic 1. Its output is 0 only when all inputs are 0.

**Boolean expression:** (Y = A + B)

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**Working:** If either A or B is 1, the output is 1. When both inputs are 0, the output is 0.

**Simulation result – OR gate**

> **[Replace this space with your OR-gate Makerchip screenshot]**

**Observation:** The OR-gate output is HIGH when one or both inputs are HIGH.

## 4.4 NOT Gate

The NOT gate is also known as an inverter. It has one input and produces the complement of that input.

**Boolean expression:** (Y = \overline{A})

| A | Y |
|---:|---:|
| 0 | 1 |
| 1 | 0 |

**Working:** When the input is 0, the output is 1. When the input is 1, the output is 0.

**Simulation result – NOT gate**

> **[Replace this space with your NOT-gate Makerchip screenshot]**

**Observation:** The output is always the logical complement of the input.

## 4.5 NAND Gate

The NAND gate is the complement of the AND gate. Its output is 0 only when all inputs are 1.

**Boolean expression:** (Y = \overline{A \cdot B})

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Working:** The AND operation is performed first, and its result is inverted.

**Simulation result – NAND gate**

> **[Replace this space with your NAND-gate Makerchip screenshot]**

**Observation:** The NAND output is LOW only when both inputs are HIGH. NAND is called a universal gate because combinations of NAND gates can implement other basic logic functions.

## 4.6 NOR Gate

The NOR gate is the complement of the OR gate. Its output is 1 only when all inputs are 0.

**Boolean expression:** (Y = \overline{A + B})

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

**Working:** The OR operation is performed first, and its result is inverted.

**Simulation result – NOR gate**

> **[Replace this space with your NOR-gate Makerchip screenshot]**

**Observation:** The NOR output is HIGH only when both inputs are LOW. NOR is also a universal gate.

## 4.7 XOR Gate

The XOR (Exclusive-OR) gate produces logic 1 when its two inputs are different. It produces logic 0 when the inputs are equal.

**Boolean expression:** (Y = A \oplus B)

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Working:** The output is 1 for input combinations 01 and 10.

**Simulation result – XOR gate**

> **[Replace this space with your XOR-gate Makerchip screenshot]**

**Observation:** The XOR output is HIGH when exactly one of the two inputs is HIGH.

## 4.8 XNOR Gate

The XNOR (Exclusive-NOR) gate is the complement of the XOR gate. It produces logic 1 when both inputs are equal.

**Boolean expression:** (Y = \overline{A \oplus B})

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Working:** The output is 1 for input combinations 00 and 11.

**Simulation result – XNOR gate**

> **[Replace this space with your XNOR-gate Makerchip screenshot]**

**Observation:** The XNOR output is HIGH when both inputs have the same value.

## 4.9 Combined Truth Table of Two-Input Gates

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

## 4.10 Applications of Logic Gates

Logic gates are used in arithmetic circuits, control circuits, data selection, comparison operations, memory systems and processor datapaths. AND, OR and NOT operations are also used to construct more complex Boolean functions. NAND and NOR gates are particularly useful because they are universal gates.

## 4.11 Logic Gates – Overall Observation

The truth tables define the expected output for every possible input combination. By applying binary inputs and checking the simulation output, the operation of each gate can be verified. The results provide the foundation for understanding how larger digital circuits are constructed from basic gates.

---

# 5. Combinational Logic Designs

## 5.1 Introduction

A combinational logic circuit is a digital circuit in which the output depends only on the present input values. It does not have memory to store previous input conditions. When the inputs change, the output changes according to the logic function implemented by the circuit, after the circuit's propagation delay.

Combinational circuits are formed by connecting logic gates in a suitable arrangement. They are widely used in arithmetic operations, data routing, code conversion and decision-making logic.

## 5.2 General Block Representation

A combinational circuit can be represented as:

```mermaid
flowchart LR
    A[Input signals] --> B[Combinational logic]
    B --> C[Output signals]
```

The input signals are processed by the logic network to generate the required output signals. There is no stored state fed back from a previous operation.

## 5.3 Half Adder

A half adder is a combinational circuit used to add two single-bit binary numbers. It has two inputs, A and B, and two outputs: Sum and Carry.

**Boolean expressions:**

- Sum: (S = A \oplus B)
- Carry: (C = A \cdot B)

**Truth table:**

| A | B | Sum | Carry |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

**Working:** The XOR gate generates the Sum output, while the AND gate generates the Carry output. When both inputs are 1, the binary result is 10, so Sum is 0 and Carry is 1.

**Simulation result – Half adder**

> **[Replace this space with your half-adder Makerchip screenshot]**

**Observation:** The half-adder output should represent the binary addition of the two input bits. The Sum and Carry values can be checked against the truth table.

## 5.4 Full Adder

A full adder is a combinational circuit that adds three one-bit inputs: A, B and carry-in (Cin). It produces two outputs: Sum and carry-out (Cout). It is more capable than a half adder because it accepts a carry from a previous addition stage.

**Boolean expressions:**

- Sum: (S = A \oplus B \oplus C_{in})
- Carry-out: (C_{out} = AB + AC_{in} + BC_{in})

**Truth table:**

| A | B | Cin | Sum | Cout |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**Working:** The Sum output is 1 when an odd number of the three inputs are 1. The Carry-out output is 1 when at least two of the three inputs are 1.

**Simulation result – Full adder**

> **[Replace this space with your full-adder Makerchip screenshot]**

**Observation:** The full-adder result can be verified by comparing the Sum and Cout outputs with the eight possible input combinations in the truth table.

## 5.5 Multiplexer

A multiplexer (MUX) is a data-selection circuit. It selects one input from multiple data inputs and connects the selected input to a single output. The selection is controlled by select lines.

For a 2-to-1 multiplexer, there are two data inputs (A and B), one select input (S) and one output (Y).

**Boolean expression:**

[
Y = \overline{S}A + SB
]

| S | Output Y |
|---:|---|
| 0 | A |
| 1 | B |

**Working:** When S is 0, input A is selected. When S is 1, input B is selected.

**Simulation result – Multiplexer**

> **[Replace this space with your multiplexer Makerchip screenshot]**

**Observation:** The output follows the data input selected by the select line. The simulation can be checked by changing S and observing which input appears at Y.

## 5.6 Demultiplexer

A demultiplexer (DEMUX) performs the reverse data-routing function of a multiplexer. It takes one data input and routes it to one of several outputs according to the select lines.

For a 1-to-2 demultiplexer with data input D and select input S:

- (Y_0 = D\overline{S})
- (Y_1 = DS)

**Working:** When S is 0, the data is routed to output Y0. When S is 1, the data is routed to output Y1.

**Simulation result – Demultiplexer**

> **[Replace this space with your demultiplexer Makerchip screenshot, if included in your work]**

**Observation:** Only the output selected by the select input receives the data value.

## 5.7 Decoder

A decoder is a combinational circuit that converts an n-bit binary input into a maximum of (2^n) output lines. For each valid input combination, the corresponding output line is activated.

For example, a 2-to-4 decoder has two input bits and four output lines. Each input combination selects a different output.

| Input A1 A0 | Active output |
|---|---|
| 00 | Y0 |
| 01 | Y1 |
| 10 | Y2 |
| 11 | Y3 |

**Working:** The decoder interprets the binary input and activates the output associated with that input code.

**Simulation result – Decoder**

> **[Replace this space with your decoder Makerchip screenshot, if included in your work]**

**Observation:** For each input code, the corresponding decoder output should be activated according to the decoder design.

## 5.8 Encoder

An encoder converts an active input line into a binary code. It performs a coding operation that is complementary to decoding. A basic encoder assumes that only one input is active at a time; priority encoders are used when more than one input may be active.

For example, a 4-to-2 encoder represents one of four active input lines using a two-bit binary output.

**Simulation result – Encoder**

> **[Replace this space with your encoder Makerchip screenshot, if included in your work]**

**Observation:** The output code should identify the active input according to the encoder's defined input convention.

## 5.9 Comparator

A digital comparator is a combinational circuit that compares two binary values. It may indicate whether one value is greater than, less than or equal to the other.

**Working:** The comparator examines the corresponding bits of the two inputs and produces status outputs that indicate their relationship.

**Simulation result – Comparator**

> **[Replace this space with your comparator Makerchip screenshot, if included in your work]**

**Observation:** The comparison outputs should correctly indicate the relationship between the input values.

## 5.10 Combinational Logic – Overall Observation

Combinational circuits perform different functions by connecting logic gates in specific arrangements. Adders perform binary arithmetic, multiplexers select data, demultiplexers distribute data, and encoders and decoders convert between coded representations. Their outputs are determined by the present inputs, and the simulation can be verified using the relevant truth tables or expected input-output relationships.

---

# 6. Sequential Logic Designs

## 6.1 Introduction

A sequential logic circuit is a digital circuit whose output depends on the present inputs and the state stored from previous operations. Unlike combinational circuits, sequential circuits contain memory elements. These elements allow a circuit to remember information and update its state when required.

Many sequential circuits use a clock signal to control when state changes occur. The clock provides a timing reference so that data can be stored or updated in an organized manner.

## 6.2 General Block Representation

```mermaid
flowchart LR
    A[Inputs] --> B[Logic network]
    B --> C[Outputs]
    B --> D[Memory element]
    D --> B
    E[Clock] --> D
```

The logic network determines the next state, while the memory element stores the current state. The clock controls state updates in clocked designs.

## 6.3 Difference Between Combinational and Sequential Circuits

| Feature | Combinational circuit | Sequential circuit |
|---|---|---|
| Output depends on | Present inputs | Present inputs and stored state |
| Memory | No memory element | Contains memory elements |
| Clock | Not normally required | Often uses a clock |
| Feedback | Not required for normal operation | May be present |
| Examples | Adders, multiplexers, decoders | Registers, counters, flip-flops |

## 6.4 Latch

A latch is a level-sensitive memory element that stores one bit of information. Its output can change while its enable signal is active. When the latch is disabled, it retains the previously stored value.

**Key points:**

- A latch stores one binary bit.
- It is level-sensitive.
- Its output depends on the input and enable condition.
- It can retain its state when it is not enabled.

**Simulation result – Latch**

> **[Replace this space with your latch Makerchip screenshot, if included in your work]**

**Observation:** The latch should respond to its input while enabled and retain the stored value when disabled, according to the implemented latch type.

## 6.5 Flip-Flop

A flip-flop is a clock-controlled memory element used to store one bit of information. In an edge-triggered flip-flop, the stored state is updated at a specified clock edge. Between active clock edges, the output normally retains its value unless another control condition changes it.

### D Flip-Flop

A D flip-flop stores the value present at its D input at the active clock edge.

**Characteristic relationship:** (Q_{next}=D) at the active clock edge.

**Simulation result – D flip-flop**

> **[Replace this space with your D flip-flop Makerchip screenshot, if included in your work]**

**Observation:** At the active clock edge, the output Q should take the value present at D and retain that value until the next applicable update.

### SR Flip-Flop

An SR flip-flop has Set (S) and Reset (R) inputs. These inputs are used to set or clear the stored state. The exact behaviour of the simultaneous Set and Reset condition depends on the implementation.

**Simulation result – SR flip-flop**

> **[Replace this space with your SR flip-flop Makerchip screenshot, if included in your work]**

**Observation:** The output state should respond to the Set and Reset controls according to the implemented SR flip-flop behaviour.

### JK Flip-Flop

A JK flip-flop is a modified form of the SR flip-flop. It supports hold, set, reset and toggle operations. When both J and K are 1, the output toggles at the active clock edge.

| J | K | Next-state operation |
|---:|---:|---|
| 0 | 0 | Hold |
| 0 | 1 | Reset |
| 1 | 0 | Set |
| 1 | 1 | Toggle |

**Simulation result – JK flip-flop**

> **[Replace this space with your JK flip-flop Makerchip screenshot, if included in your work]**

**Observation:** The next state should follow the JK input combination at the active clock edge.

### T Flip-Flop

A T flip-flop toggles its stored state when T is 1 at the active clock edge. When T is 0, it retains its previous state.

| T | Next-state operation |
|---:|---|
| 0 | Hold |
| 1 | Toggle |

**Simulation result – T flip-flop**

> **[Replace this space with your T flip-flop Makerchip screenshot, if included in your work]**

**Observation:** The output should remain unchanged for T = 0 and toggle for T = 1 at the active clock edge.

## 6.6 Register

A register is a group of flip-flops used to store a multi-bit binary value. For example, an n-bit register uses n storage elements to hold n bits of data. Registers are important in processors because they temporarily store operands, addresses and intermediate results.

**Key points:**

- A register stores a group of binary bits.
- Its width is determined by the number of flip-flops.
- Registers are commonly updated using a clock.
- They are used for temporary data storage and transfer.

**Simulation result – Register**

> **[Replace this space with your register Makerchip screenshot, if included in your work]**

**Observation:** The register should capture and retain the input data according to its clock and control conditions.

## 6.7 Counter

A counter is a sequential circuit that moves through a predefined sequence of states in response to clock events. Counters are commonly used for event counting, timing and sequence generation.

### Up Counter

An up counter increases its binary count value by one at each active clock event, until it reaches its defined maximum and follows the designed rollover behaviour.

### Down Counter

A down counter decreases its binary count value by one at each active clock event, following its defined counting range.

**Simulation result – Counter**

> **[Replace this space with your counter Makerchip screenshot, if included in your work]**

**Observation:** The count should change in the specified direction at the appropriate clock events and follow the designed sequence.

## 6.8 Shift Register

A shift register is a group of flip-flops used to store and move binary data. At each applicable clock event, the stored bits shift from one stage to another. Depending on the design, data may be shifted left or right and may be loaded or read serially or in parallel.

**Simulation result – Shift register**

> **[Replace this space with your shift-register Makerchip screenshot, if included in your work]**

**Observation:** The stored data should move between register stages according to the selected shift direction and clock events.

## 6.9 Sequential Logic – Overall Observation

Sequential circuits store information and update their states according to input conditions and clock events. The simulation should therefore be examined over time rather than by checking only one input-output combination. Observing the clock, stored value and state transitions helps verify the correct operation of the design.

---

# 7. Simulation Verification and Result Documentation

Simulation is an important part of digital design because it provides a way to examine the behaviour of a circuit before considering hardware implementation. The output can be compared with the expected result derived from the circuit's theory.

For each experiment, the documentation should contain the following items:

1. **Experiment title:** The exact name of the design performed.
2. **Aim:** A short statement describing what the experiment demonstrates.
3. **Theory:** The principle and operation of the circuit.
4. **Boolean expression or state relationship:** Include the relevant equation where applicable.
5. **Truth table or expected behaviour:** Show the expected output or state transitions.
6. **Simulation result:** Insert the actual Makerchip screenshot.
7. **Observation:** Briefly describe what the displayed result demonstrates.

### Screenshot Placement

Keep each screenshot directly below the theory of its corresponding experiment. Replace the placeholder text with the screenshot you captured from Makerchip. If an experiment has multiple result views, place them together under that experiment and add a short caption to identify each view.

---

# 8. Overall Learning Outcomes

After completing the Week 2 topics, the following concepts are developed:

- Understanding of binary values and Boolean logic.
- Knowledge of the operation of basic and universal logic gates.
- Ability to interpret truth tables and Boolean expressions.
- Understanding of how logic gates form combinational circuits.
- Knowledge of arithmetic circuits such as half adders and full adders.
- Understanding of data-selection and code-conversion circuits.
- Ability to distinguish combinational logic from sequential logic.
- Understanding of memory elements and clock-controlled state updates.
- Familiarity with describing and simulating digital designs using TL-Verilog in Makerchip.
- Ability to compare simulated behaviour with expected circuit operation.

# 9. Conclusion

Week 2 covers important foundations of digital logic design using TL-Verilog and the Makerchip platform. The study begins with logic gates, which perform basic Boolean operations and act as the building blocks of digital circuits. It then progresses to combinational circuits, whose outputs are determined by their present inputs, and sequential circuits, which use memory elements to retain information and update their states over time.

The theory, Boolean expressions, truth tables and simulation evidence together provide a structured way to understand and verify the designs. By documenting each simulation result immediately after its corresponding theory, the relationship between the circuit principle and its observed behaviour becomes clear.

# 10. References and Learning Resources

1. [Makerchip – Online hardware design and simulation environment](https://makerchip.com/)
2. [TL-Verilog – Documentation and learning resources](https://www.tl-x.org/)
3. M. Morris Mano and Michael D. Ciletti, *Digital Design*, Pearson.
4. Digital logic design course notes and workshop material.

---

## Documentation Checklist

Before submitting the Week 2 work, check that:

- [ ] The actual experiment names match the headings.
- [ ] Each completed experiment includes its theory.
- [ ] The correct Makerchip screenshot is placed below the related theory.
- [ ] Truth tables and Boolean expressions are checked.
- [ ] Observations describe the actual simulation result.
- [ ] Unperformed optional topics and unused placeholders are removed.
- [ ] All screenshots are readable and properly captioned.

**Note:** The screenshot spaces are intentional placeholders. Replace them with your own simulation results. The optional circuit descriptions should be retained only if those topics are part of your Week 2 activities.
