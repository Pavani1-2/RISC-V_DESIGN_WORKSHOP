# Combinational Circuits – Design and Simulation Using TL-Verilog

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Platform:** Makerchip  
**HDL:** TL-Verilog

## 1. Introduction

A combinational circuit is a digital circuit in which the output is determined by the present input values. It does not rely on stored previous state to determine its functional output. Combinational circuits are built from logic gates and are used in arithmetic units, data-selection paths, calculators and processor datapaths.

This document covers the Half Adder, Full Adder, Multiplexer, Pythagorean-theorem computation and FPGA multiplication experiments.

## 2. Aim

To understand the theory and operation of selected combinational circuits, implement the designs using TL-Verilog and examine their behaviour through Makerchip simulation.

## 3. Objectives

- Understand the characteristics of combinational logic.
- Study arithmetic addition using a Full Adder.
- Understand data selection using a MUX.
- Explore arithmetic computation using multiplication and addition.
- Understand the datapath of a multiplier.
- Compare actual simulation outputs with theoretical expectations.

## 4. Combinational Circuit Fundamentals

A combinational circuit can be represented as a function of its current inputs:

`Y = f(A, B, ...)`

The output changes in response to changes in the inputs, subject to the propagation delay of the implemented logic. There is no functional state memory in a purely combinational block.

## 5. Half Adder

### 5.1 Theory

A Half Adder is a basic combinational arithmetic circuit used to add two single-bit binary inputs, A and B. It produces two outputs: Sum (S) and Carry (C). The Sum output represents the least significant bit of the addition, while the Carry output indicates whether the addition generates a carry to the next bit position.

A Half Adder is called a "half" adder because it does not accept a carry input from a previous stage. It is commonly used as a basic building block for understanding binary addition and can be combined with other logic elements in arithmetic circuits.

**Sum equation:** `S = A XOR B`

**Carry equation:** `C = A AND B`

### 5.2 Truth Table

| A | B | Sum (S) | Carry (C) |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

### 5.3 Working Principle

The Half Adder performs the addition of two binary input bits. When both inputs are 0, the output Sum and Carry are 0. When only one input is 1, the Sum becomes 1 and the Carry remains 0. When both inputs are 1, the binary addition result is 10; therefore, Sum becomes 0 and Carry becomes 1.

The circuit can be implemented using one XOR gate to generate the Sum and one AND gate to generate the Carry. Both outputs are produced from the same two input signals.

### 5.4 Block Diagram

```mermaid
flowchart LR
 A((Input A)) --> HA[Half Adder]
 B((Input B)) --> HA
 HA --> S((Sum))
 HA --> C((Carry))
```

### 5.5 Circuit Diagram and Simulation Evidence

**Half Adder circuit diagram**

<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/59ab35cc-271f-4043-b51c-b571cba25269" />


**Makerchip waveform / simulation**
<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/90dda417-03ef-46be-9c1d-4a1da1a0c021" />


**Observation and result analysis**

Record the applied values of A and B and note the corresponding Sum and Carry outputs. Compare the observed values with the truth table in Section 5.2. Explain how the XOR operation generates the Sum and the AND operation generates the Carry. Include only observations supported by the actual Makerchip simulation.

## 6. Full Adder

### 6.1 Theory

A Full Adder is a combinational circuit that adds three one-bit values: A, B and carry-in (Cin). It generates a one-bit Sum and a carry-out (Cout).

**Sum equation:** `Sum = A XOR B XOR Cin`

**Carry equation:** `Cout = (A AND B) OR (A AND Cin) OR (B AND Cin)`

### 6.2 Truth Table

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

### 6.3 Working Principle

The circuit adds the three input bits. The Sum output represents the least significant bit of the total, while Cout represents the carry generated when the total is greater than one. A Full Adder can be constructed using two XOR gates, two AND gates and one OR gate.

### 6.4 Block Diagram

```mermaid
flowchart LR
 A((A)) --> FA[Full Adder]
 B((B)) --> FA
 CI((Carry in)) --> FA
 FA --> S((Sum))
 FA --> CO((Carry out))
```

### 6.5 Circuit Diagram and Simulation Evidence

**Full Adder circuit diagram**


<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/b1f13771-955f-4c58-ac77-c63c6a40d00d" />


**Makerchip waveform / simulation **


<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 7 21 23 PM" src="https://github.com/user-attachments/assets/8442bc73-194b-4290-87e1-4ee199931797" />


**Observation and result analysis**

Record the applied values of A, B and Cin, and note the observed Sum and Cout. Compare the outputs with the Full Adder truth table in Section 6.2. Explain whether the observed values match the expected sum and carry for the tested combinations.

## 7. Multiplexer (MUX)

### 7.1 Theory

A multiplexer is a combinational data-selection circuit. It selects one of several input signals and connects the selected signal to a single output. The selection is controlled by select lines.

A 2:1 MUX has two data inputs A and B, one select input S and one output Y.

**Boolean expression:** `Y = (~S AND A) OR (S AND B)`

### 7.2 Truth / Selection Table

| Select S | Output Y |
|---:|---|
| 0 | A |
| 1 | B |

### 7.3 Working Principle

When S is 0, the MUX forwards A to the output. When S is 1, it forwards B. The MUX therefore provides controlled selection between two data sources.

### 7.4 Block Diagram

```mermaid
flowchart LR
 A((Data A)) --> M[2:1 MUX]
 B((Data B)) --> M
 S((Select S)) --> M
 M --> Y((Output Y))
```

### 7.5 Circuit Diagram and Simulation Evidence


<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/cc75a8a1-3988-4845-a964-a73f0c0517d8" />

**Makerchip waveform**


<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/8ce309e8-d331-4495-92e1-5f4222accbcc" />

**Observation and result analysis**

Record the values applied to data inputs A and B and select input S. Check whether the output Y follows A when S is 0 and follows B when S is 1. Compare the observed output with the selection table in Section 7.2.

## 8. Pythagorean-Theorem Computation

### 8.1 Theory

The Pythagorean theorem describes the relationship between the sides of a right-angled triangle. The square of the hypotenuse is equal to the sum of the squares of the two perpendicular sides.

`a² + b² = c²`

Where:
- a is one perpendicular side.
- b is the other perpendicular side.
- c is the hypotenuse.

### 8.2 Digital Working Principle

A digital implementation can perform the required arithmetic using multiplication and addition blocks. For a verification-style design, the circuit may calculate a² and b², add the results and compare the sum with c². The exact operations and output depend on the supplied experiment code.

### 8.3 Functional Block Diagram

```mermaid
flowchart TD
 A[Input side a] --> MA[Multiply a by a]
 B[Input side b] --> MB[Multiply b by b]
 C[Input hypotenuse c] --> MC[Multiply c by c]
 MA --> ADD[Add a squared and b squared]
 MB --> ADD
 ADD --> CMP[Compare with c squared]
 MC --> CMP
 CMP --> OUT[Implemented result]
```

### 8.4 Design Considerations

- Operand widths must be sufficient for the input values.
- Squaring can require a wider result than the original operand.
- Addition may require an additional carry bit.
- The implementation may use fixed-width integer arithmetic.
- The actual output should be interpreted according to the source code and signal widths.

### 8.5 Functional Diagram and Simulation Evidence

**Combined circuit diagram and waveform screenshot**


<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/6530d6d1-ef5f-48fc-82da-81d8113cd98d" />



**Observation and result analysis**

Record the input values used for the two perpendicular sides and hypotenuse, where applicable. Write the expected mathematical calculation and compare it with the output shown by the simulation. Explain the result according to the actual implementation; do not claim verification unless the simulation supports it.

## 9. FPGA Multiplication / FPGA Multiplier

### 9.1 Theory

A multiplier is an arithmetic circuit that generates the product of two operands. In binary multiplication, each bit of one operand contributes a partial product. The partial products are shifted according to bit position and combined to produce the final result.

FPGA implementations may use configurable logic resources, dedicated arithmetic blocks or a combination of both, depending on the device and synthesis mapping.

### 9.2 Mathematical Representation

`P = A × B`

For two unsigned n-bit operands, the full product may require up to 2n bits. Signed multiplication requires the appropriate signed representation and interpretation.

### 9.3 Working Principle

1. Apply the two operands to the multiplier inputs.
2. Generate partial products or use the multiplication operator supported by the design.
3. Combine the partial products through arithmetic logic.
4. Present the product at the output.
5. Check the observed product against the expected arithmetic value.

### 9.4 Functional Block Diagram

```mermaid
flowchart LR
 A[Operand A] --> MUL[Multiplier]
 B[Operand B] --> MUL
 MUL --> P[Product P]
```

### 9.5 Design Considerations

- Input operand width.
- Signed or unsigned interpretation.
- Product output width.
- Overflow and truncation behaviour.
- Timing and implementation resources.

### 9.6 Multiplier Diagram and Simulation Evidence

<img width="602" height="293" alt="image" src="https://github.com/user-attachments/assets/d53b30c8-d688-4bc2-9f8d-3f2de3635bf4" />



**Makerchip waveform**


<img width="619" height="362" alt="WhatsApp Image 2026-12-31 at 8 00 21 PM" src="https://github.com/user-attachments/assets/2aa13fc3-8c47-4fd9-b9ed-d4baa25718b0" />



**Observation and result analysis**

Record the two input operands, the expected product and the output observed in Makerchip. Mention whether the design uses signed or unsigned values, if applicable, and note any output-width or truncation behaviour visible in the experiment. Compare the observed product with the expected arithmetic result.

## 10. Overall Simulation and Verification

For every experiment, include the following evidence directly below its explanation:

1. Circuit or functional block diagram.
2. Actual Makerchip waveform or output screenshot.
3. Input values used for the test.
4. Expected output calculated from the theory.
5. Observed output from the simulation.
6. A short comparison explaining whether the observation agrees with the expected behaviour.

Do not substitute an illustrative block diagram for a simulation screenshot. The diagrams in this README explain the conceptual signal flow; the simulation evidence must come from the actual experiment.

## 11. Learning Outcomes

After completing these experiments, the learner should be able to:

- Explain the difference between combinational and sequential logic.
- Describe Full Adder sum and carry generation.
- Explain how a MUX selects data using a select signal.
- Translate a mathematical relationship into an arithmetic datapath.
- Explain the basic operation of binary multiplication.
- Identify operand-width and product-width requirements.
- Describe the input, processing and output paths using block diagrams.
- Interpret Makerchip simulation outputs and compare them with theoretical calculations.

## 12. Conclusion

The combinational-circuit experiments demonstrate how digital logic performs arithmetic and data-selection operations. The Full Adder introduces binary addition with carry, while the MUX demonstrates controlled data selection. The Pythagorean-theorem and multiplier experiments show how mathematical operations can be represented as hardware datapaths. TL-Verilog implementation and simulation provide a practical way to examine these concepts and verify the observed behaviour.

## 13. References

1. Makerchip: https://makerchip.com/
2. TL-Verilog resources: https://www.tl-x.org/
3. M. Morris Mano and Michael D. Ciletti, *Digital Design*, Pearson.
4. Workshop experiment material and notes.


## 14. Detailed Design Methodology

The experiments in this section follow a common digital-design workflow. Each design begins with a functional requirement, which is converted into a logical or arithmetic representation, implemented in TL-Verilog and examined through simulation. The source code is already maintained separately; this README focuses on the theory, diagrams, waveforms and result discussion.

### 14.1 Understand the Functional Requirement

Identify the purpose of the circuit and the role of every input and output. For arithmetic circuits, determine the operands, operation and expected result. For selection circuits, identify the data inputs and control signals.

### 14.2 Develop the Logic or Arithmetic Representation

Use a truth table, Boolean expression or mathematical equation to describe the expected behaviour. This representation acts as a reference during implementation and verification.

### 14.3 Implement the Design in TL-Verilog

The TL-Verilog implementation for each experiment is maintained separately in the project. Ensure that the implementation uses meaningful signal names and appropriate signal widths. This README does not repeat the source code; it provides the theoretical explanation and space for the corresponding circuit diagrams and simulation waveforms.

### 14.4 Simulate and Inspect the Outputs

Run the design in Makerchip and inspect the generated waveform or output view. Check the input values and corresponding outputs carefully. A simulation screenshot should clearly show the relevant signals and enough information to understand the test.

### 14.5 Compare Expected and Observed Behaviour

Use the truth table or mathematical calculation to determine the expected output. Compare it with the simulated output and document any differences. If a mismatch occurs, review the input values, Boolean expression, arithmetic widths, signedness and implementation.

## 15. Important Digital-Design Concepts

### 15.1 Propagation Delay

Although a combinational circuit does not store a previous state, its output does not change instantaneously in physical hardware. A change at an input must pass through the circuit's logic elements before the output settles. This time is known as propagation delay.

### 15.2 Logic Levels

Digital circuits represent information using two logical states, conventionally written as 0 and 1. The physical voltage ranges corresponding to these states depend on the technology and device specifications. In the logical analysis of the experiments, 0 and 1 are used to describe the expected behaviour.

### 15.3 Bit Width and Range

The bit width determines the range of values a signal can represent. For an unsigned n-bit signal, the representable range is 0 to 2^n − 1. A signed signal uses a signed number representation, such as two's complement, and has a different range. Width selection is particularly important in arithmetic experiments because intermediate and final results may need more bits than the input operands.

### 15.4 Overflow and Truncation

When an arithmetic result requires more bits than the destination signal can hold, the result may be truncated or overflow according to the language and implementation rules. Therefore, the source code's declared widths must be considered when comparing a simulated result with a mathematical calculation.

## 16. Experiment-Wise Technical Discussion

### 16.1 Half Adder – Significance

The Half Adder introduces the basic operation of adding two single-bit binary inputs. Its Sum and Carry outputs demonstrate how XOR and AND logic can perform binary addition. It provides the foundation for understanding the Full Adder, which additionally handles an incoming carry.

### 16.2 Full Adder – Significance

The Full Adder is a fundamental building block of binary arithmetic. It processes two operand bits together with an incoming carry and produces a sum bit and an outgoing carry. Multiple Full Adders can be connected to form multi-bit addition structures. This makes the Full Adder relevant to arithmetic datapaths used in processors and other digital systems.

During verification, all eight input combinations should be considered where practical. The Sum and Cout signals should be checked independently because they represent different parts of the arithmetic result.

### 16.3 Multiplexer – Significance

A MUX is widely used wherever one signal must be selected from multiple possible sources. The select input determines which data input is transferred to the output. In a processor datapath, multiplexers can select operands, results or control-dependent data paths.

For the 2:1 MUX experiment, test both select conditions. Keep the data inputs distinguishable during testing so that the selected source can be identified clearly in the waveform.

### 16.4 Pythagorean-Theorem Computation – Significance

This experiment illustrates how a mathematical relationship can be represented using hardware arithmetic operations. Squaring values requires multiplication, and combining the squared values requires addition. If the design includes a comparison stage, the comparison determines whether the calculated relationship matches the supplied value.

The mathematical equation provides the reference for verification, while the TL-Verilog source determines the exact implemented data flow. The report should clearly distinguish between the theoretical equation and the operations actually present in the submitted code.

### 16.5 FPGA Multiplication – Significance

Multiplication is an important arithmetic operation in digital systems, including signal processing, embedded systems and processor datapaths. Binary multiplication can be understood through partial products and their accumulation. FPGA devices may provide dedicated arithmetic resources that can implement multiplication efficiently, depending on the target device and synthesis tools.

In this experiment, document the operand widths, output width and signedness used by the actual design. These details are necessary for a meaningful comparison between the expected product and the simulated result.

## 17. Verification Record Template

Use the following table to document the tests performed for each experiment. Add rows as needed and enter values taken from your actual Makerchip simulation.

| Experiment | Input values / control | Expected output | Observed output | Verification status |
|---|---|---|---|---|
| Half Adder | [Enter A, B] | [Enter Sum, Carry] | [Enter simulation output] | [Verified / Needs review] |
| Full Adder | [Enter A, B, Cin] | [Enter Sum, Cout] | [Enter simulation output] | [Verified / Needs review] |
| 2:1 MUX | [Enter A, B, S] | [Enter Y] | [Enter simulation output] | [Verified / Needs review] |
| Pythagorean computation | [Enter actual operands] | [Enter calculated result] | [Enter simulation output] | [Verified / Needs review] |
| FPGA multiplication | [Enter operands] | [Enter product] | [Enter simulation output] | [Verified / Needs review] |

## 18. Applications of Combinational Circuits

Combinational logic is used throughout digital hardware. Examples include:

- **Arithmetic Logic Units (ALUs):** perform arithmetic and logical operations on binary data.
- **Data-selection networks:** use multiplexers to route one of several input signals.
- **Address and control logic:** generate selection and control outputs from current input conditions.
- **Digital calculators:** combine arithmetic blocks to perform mathematical operations.
- **Processor datapaths:** use adders, multiplexers and other combinational blocks to process instructions and data.
- **FPGA-based systems:** implement custom arithmetic and control functions using configurable hardware resources.

## 19. Documentation and Evidence Guidelines

To make the experiment record clear and reproducible:

- Place each experiment's actual diagram and waveform under its corresponding experiment heading. The source code is maintained separately and does not need to be repeated in this README.
- Use readable screenshots in which signal names and values can be identified.
- Keep the actual experimental evidence separate from conceptual diagrams provided for explanation.
- Mention the test inputs and explain why they were selected.
- Record only outputs that are visible in the actual simulation.
- Ensure that the conclusion is consistent with the observed evidence.
- Preserve the original experiment code and results; improve the explanation without changing the design behaviour.

## 20. Extended Conclusion

The four experiments provide an introduction to the design and analysis of combinational digital systems. The Full Adder demonstrates binary addition and carry generation, while the Multiplexer demonstrates selection between data sources using a control signal. The Pythagorean-theorem computation connects mathematical expressions with arithmetic hardware, and the FPGA multiplication experiment introduces the implementation considerations associated with binary products.

Together, these activities strengthen the understanding of Boolean logic, arithmetic datapaths, signal widths, simulation-based verification and hardware-oriented problem solving. By comparing theoretical expectations with actual Makerchip outputs, the learner develops a systematic approach to describing, implementing and validating combinational circuits.
