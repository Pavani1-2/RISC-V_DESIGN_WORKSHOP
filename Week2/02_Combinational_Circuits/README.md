# Combinational Circuits – Design and Simulation Using TL-Verilog

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Platform:** Makerchip  
**HDL:** TL-Verilog

## 1. Introduction

A combinational circuit is a digital circuit in which the output is determined by the present input values. It does not rely on stored previous state to determine its functional output. Combinational circuits are built from logic gates and are used in arithmetic units, data-selection paths, calculators and processor datapaths.

This document covers the Full Adder, Multiplexer, Pythagorean-theorem computation and FPGA multiplication experiments.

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

## 5. Full Adder

### 5.1 Theory

A Full Adder is a combinational circuit that adds three one-bit values: A, B and carry-in (Cin). It generates a one-bit Sum and a carry-out (Cout).

**Sum equation:** `Sum = A XOR B XOR Cin`

**Carry equation:** `Cout = (A AND B) OR (A AND Cin) OR (B AND Cin)`

### 5.2 Truth Table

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

### 5.3 Working Principle

The circuit adds the three input bits. The Sum output represents the least significant bit of the total, while Cout represents the carry generated when the total is greater than one. A Full Adder can be constructed using two XOR gates, two AND gates and one OR gate.

### 5.4 Block Diagram

```mermaid
flowchart LR
 A((A)) --> FA[Full Adder]
 B((B)) --> FA
 CI((Carry in)) --> FA
 FA --> S((Sum))
 FA --> CO((Carry out))
```

### 5.5 Experiment Code, Circuit Diagram and Simulation Evidence

**TL-Verilog source code**

Paste the exact Full Adder source code used in Makerchip below. Include the complete program and preserve the signal names and widths from your experiment.

```tlv
// Paste the actual Full Adder TL-Verilog code here.
```

**Full Adder circuit diagram placeholder**

[Insert the actual Full Adder circuit diagram screenshot here.]

**Makerchip waveform / simulation screenshot placeholder**

[Insert the actual Full Adder waveform or simulation screenshot here.]

**Observation and result analysis**

Record the applied values of A, B and Cin, and note the observed Sum and Cout. Compare the outputs with the Full Adder truth table in Section 5.2. Explain whether the observed values match the expected sum and carry for the tested combinations.

## 6. Multiplexer (MUX)

### 6.1 Theory

A multiplexer is a combinational data-selection circuit. It selects one of several input signals and connects the selected signal to a single output. The selection is controlled by select lines.

A 2:1 MUX has two data inputs A and B, one select input S and one output Y.

**Boolean expression:** `Y = (~S AND A) OR (S AND B)`

### 6.2 Truth / Selection Table

| Select S | Output Y |
|---:|---|
| 0 | A |
| 1 | B |

### 6.3 Working Principle

When S is 0, the MUX forwards A to the output. When S is 1, it forwards B. The MUX therefore provides controlled selection between two data sources.

### 6.4 Block Diagram

```mermaid
flowchart LR
 A((Data A)) --> M[2:1 MUX]
 B((Data B)) --> M
 S((Select S)) --> M
 M --> Y((Output Y))
```

### 6.5 Experiment Code, Circuit Diagram and Simulation Evidence

**TL-Verilog source code**

Paste the exact 2:1 MUX source code used in Makerchip below. Include the complete program and preserve the signal names and widths from your experiment.

```tlv
// Paste the actual 2:1 MUX TL-Verilog code here.
```

**MUX circuit diagram placeholder**

[Insert the actual 2:1 MUX circuit diagram screenshot here.]

**Makerchip waveform / simulation screenshot placeholder**

[Insert the actual MUX waveform or simulation screenshot here.]

**Observation and result analysis**

Record the values applied to data inputs A and B and select input S. Check whether the output Y follows A when S is 0 and follows B when S is 1. Compare the observed output with the selection table in Section 6.2.

## 7. Pythagorean-Theorem Computation

### 7.1 Theory

The Pythagorean theorem describes the relationship between the sides of a right-angled triangle. The square of the hypotenuse is equal to the sum of the squares of the two perpendicular sides.

`a² + b² = c²`

Where:
- a is one perpendicular side.
- b is the other perpendicular side.
- c is the hypotenuse.

### 7.2 Digital Working Principle

A digital implementation can perform the required arithmetic using multiplication and addition blocks. For a verification-style design, the circuit may calculate a² and b², add the results and compare the sum with c². The exact operations and output depend on the supplied experiment code.

### 7.3 Functional Block Diagram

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

### 7.4 Design Considerations

- Operand widths must be sufficient for the input values.
- Squaring can require a wider result than the original operand.
- Addition may require an additional carry bit.
- The implementation may use fixed-width integer arithmetic.
- The actual output should be interpreted according to the source code and signal widths.

### 7.5 Experiment Code, Functional Diagram and Simulation Evidence

**TL-Verilog source code**

Paste the exact Pythagorean-theorem experiment source code used in Makerchip below. Include the complete program and preserve the original signal names and widths.

```tlv
// Paste the actual Pythagorean-theorem TL-Verilog code here.
```

**Functional / datapath diagram placeholder**

[Insert the actual Pythagorean computation circuit or datapath diagram screenshot here.]

**Makerchip waveform / simulation screenshot placeholder**

[Insert the actual Pythagorean experiment waveform or simulation screenshot here.]

**Observation and result analysis**

Record the input values used for the two perpendicular sides and hypotenuse, where applicable. Write the expected mathematical calculation and compare it with the output shown by the simulation. Explain the result according to the actual implementation; do not claim verification unless the simulation supports it.

## 8. FPGA Multiplication / FPGA Multiplier

### 8.1 Theory

A multiplier is an arithmetic circuit that generates the product of two operands. In binary multiplication, each bit of one operand contributes a partial product. The partial products are shifted according to bit position and combined to produce the final result.

FPGA implementations may use configurable logic resources, dedicated arithmetic blocks or a combination of both, depending on the device and synthesis mapping.

### 8.2 Mathematical Representation

`P = A × B`

For two unsigned n-bit operands, the full product may require up to 2n bits. Signed multiplication requires the appropriate signed representation and interpretation.

### 8.3 Working Principle

1. Apply the two operands to the multiplier inputs.
2. Generate partial products or use the multiplication operator supported by the design.
3. Combine the partial products through arithmetic logic.
4. Present the product at the output.
5. Check the observed product against the expected arithmetic value.

### 8.4 Functional Block Diagram

```mermaid
flowchart LR
 A[Operand A] --> MUL[Multiplier]
 B[Operand B] --> MUL
 MUL --> P[Product P]
```

### 8.5 Design Considerations

- Input operand width.
- Signed or unsigned interpretation.
- Product output width.
- Overflow and truncation behaviour.
- Timing and implementation resources.

### 8.6 Experiment Code, Multiplier Diagram and Simulation Evidence

**TL-Verilog source code**

Paste the exact FPGA multiplication / multiplier source code used in Makerchip below. Include the complete program and preserve the original signal names and widths.

```tlv
// Paste the actual FPGA multiplier TL-Verilog code here.
```

**Multiplier block diagram placeholder**

[Insert the actual FPGA multiplier circuit or datapath diagram screenshot here.]

**Makerchip waveform / simulation screenshot placeholder**

[Insert the actual multiplier waveform or simulation screenshot here.]

**Observation and result analysis**

Record the two input operands, the expected product and the output observed in Makerchip. Mention whether the design uses signed or unsigned values, if applicable, and note any output-width or truncation behaviour visible in the experiment. Compare the observed product with the expected arithmetic result.

## 9. Overall Simulation and Verification

For every experiment, include the following evidence directly below its explanation:

1. Exact TL-Verilog source code.
2. Circuit or functional block diagram.
3. Actual Makerchip waveform or output screenshot.
4. Input values used for the test.
5. Expected output calculated from the theory.
6. Observed output from the simulation.
7. A short comparison explaining whether the observation agrees with the expected behaviour.

Do not substitute an illustrative block diagram for a simulation screenshot. The diagrams in this README explain the conceptual signal flow; the simulation evidence must come from the actual experiment.

## 10. Learning Outcomes

After completing these experiments, the learner should be able to:

- Explain the difference between combinational and sequential logic.
- Describe Full Adder sum and carry generation.
- Explain how a MUX selects data using a select signal.
- Translate a mathematical relationship into an arithmetic datapath.
- Explain the basic operation of binary multiplication.
- Identify operand-width and product-width requirements.
- Describe the input, processing and output paths using block diagrams.
- Interpret Makerchip simulation outputs and compare them with theoretical calculations.

## 11. Conclusion

The combinational-circuit experiments demonstrate how digital logic performs arithmetic and data-selection operations. The Full Adder introduces binary addition with carry, while the MUX demonstrates controlled data selection. The Pythagorean-theorem and multiplier experiments show how mathematical operations can be represented as hardware datapaths. TL-Verilog implementation and simulation provide a practical way to examine these concepts and verify the observed behaviour.

## 12. References

1. Makerchip: https://makerchip.com/
2. TL-Verilog resources: https://www.tl-x.org/
3. M. Morris Mano and Michael D. Ciletti, *Digital Design*, Pearson.
4. Workshop experiment material and notes.


## 13. Detailed Design Methodology

The experiments in this section follow a common digital-design workflow. Each design begins with a functional requirement, which is converted into a logical or arithmetic representation before being described in TL-Verilog and examined through simulation.

### 13.1 Understand the Functional Requirement

Identify the purpose of the circuit and the role of every input and output. For arithmetic circuits, determine the operands, operation and expected result. For selection circuits, identify the data inputs and control signals.

### 13.2 Develop the Logic or Arithmetic Representation

Use a truth table, Boolean expression or mathematical equation to describe the expected behaviour. This representation acts as a reference during implementation and verification.

### 13.3 Implement the Design in TL-Verilog

Describe the required operations using TL-Verilog syntax supported by the Makerchip environment. Keep signal names meaningful and ensure that signal widths are appropriate for the values being represented. The source-code placeholders above should contain the exact code used for the corresponding workshop experiment.

### 13.4 Simulate and Inspect the Outputs

Run the design in Makerchip and inspect the generated waveform or output view. Check the input values and corresponding outputs carefully. A simulation screenshot should clearly show the relevant signals and enough information to understand the test.

### 13.5 Compare Expected and Observed Behaviour

Use the truth table or mathematical calculation to determine the expected output. Compare it with the simulated output and document any differences. If a mismatch occurs, review the input values, Boolean expression, arithmetic widths, signedness and implementation.

## 14. Important Digital-Design Concepts

### 14.1 Propagation Delay

Although a combinational circuit does not store a previous state, its output does not change instantaneously in physical hardware. A change at an input must pass through the circuit's logic elements before the output settles. This time is known as propagation delay.

### 14.2 Logic Levels

Digital circuits represent information using two logical states, conventionally written as 0 and 1. The physical voltage ranges corresponding to these states depend on the technology and device specifications. In the logical analysis of the experiments, 0 and 1 are used to describe the expected behaviour.

### 14.3 Bit Width and Range

The bit width determines the range of values a signal can represent. For an unsigned n-bit signal, the representable range is 0 to 2^n − 1. A signed signal uses a signed number representation, such as two's complement, and has a different range. Width selection is particularly important in arithmetic experiments because intermediate and final results may need more bits than the input operands.

### 14.4 Overflow and Truncation

When an arithmetic result requires more bits than the destination signal can hold, the result may be truncated or overflow according to the language and implementation rules. Therefore, the source code's declared widths must be considered when comparing a simulated result with a mathematical calculation.

## 15. Experiment-Wise Technical Discussion

### 15.1 Full Adder – Significance

The Full Adder is a fundamental building block of binary arithmetic. It processes two operand bits together with an incoming carry and produces a sum bit and an outgoing carry. Multiple Full Adders can be connected to form multi-bit addition structures. This makes the Full Adder relevant to arithmetic datapaths used in processors and other digital systems.

During verification, all eight input combinations should be considered where practical. The Sum and Cout signals should be checked independently because they represent different parts of the arithmetic result.

### 15.2 Multiplexer – Significance

A MUX is widely used wherever one signal must be selected from multiple possible sources. The select input determines which data input is transferred to the output. In a processor datapath, multiplexers can select operands, results or control-dependent data paths.

For the 2:1 MUX experiment, test both select conditions. Keep the data inputs distinguishable during testing so that the selected source can be identified clearly in the waveform.

### 15.3 Pythagorean-Theorem Computation – Significance

This experiment illustrates how a mathematical relationship can be represented using hardware arithmetic operations. Squaring values requires multiplication, and combining the squared values requires addition. If the design includes a comparison stage, the comparison determines whether the calculated relationship matches the supplied value.

The mathematical equation provides the reference for verification, while the TL-Verilog source determines the exact implemented data flow. The report should clearly distinguish between the theoretical equation and the operations actually present in the submitted code.

### 15.4 FPGA Multiplication – Significance

Multiplication is an important arithmetic operation in digital systems, including signal processing, embedded systems and processor datapaths. Binary multiplication can be understood through partial products and their accumulation. FPGA devices may provide dedicated arithmetic resources that can implement multiplication efficiently, depending on the target device and synthesis tools.

In this experiment, document the operand widths, output width and signedness used by the actual design. These details are necessary for a meaningful comparison between the expected product and the simulated result.

## 16. Verification Record Template

Use the following table to document the tests performed for each experiment. Add rows as needed and enter values taken from your actual Makerchip simulation.

| Experiment | Input values / control | Expected output | Observed output | Verification status |
|---|---|---|---|---|
| Full Adder | [Enter A, B, Cin] | [Enter Sum, Cout] | [Enter simulation output] | [Verified / Needs review] |
| 2:1 MUX | [Enter A, B, S] | [Enter Y] | [Enter simulation output] | [Verified / Needs review] |
| Pythagorean computation | [Enter actual operands] | [Enter calculated result] | [Enter simulation output] | [Verified / Needs review] |
| FPGA multiplication | [Enter operands] | [Enter product] | [Enter simulation output] | [Verified / Needs review] |

## 17. Applications of Combinational Circuits

Combinational logic is used throughout digital hardware. Examples include:

- **Arithmetic Logic Units (ALUs):** perform arithmetic and logical operations on binary data.
- **Data-selection networks:** use multiplexers to route one of several input signals.
- **Address and control logic:** generate selection and control outputs from current input conditions.
- **Digital calculators:** combine arithmetic blocks to perform mathematical operations.
- **Processor datapaths:** use adders, multiplexers and other combinational blocks to process instructions and data.
- **FPGA-based systems:** implement custom arithmetic and control functions using configurable hardware resources.

## 18. Documentation and Evidence Guidelines

To make the experiment record clear and reproducible:

- Place each experiment's source code, actual diagram and waveform under its corresponding experiment heading.
- Use readable screenshots in which signal names and values can be identified.
- Keep the actual experimental evidence separate from conceptual diagrams provided for explanation.
- Mention the test inputs and explain why they were selected.
- Record only outputs that are visible in the actual simulation.
- Ensure that the conclusion is consistent with the observed evidence.
- Preserve the original experiment code and results; improve the explanation without changing the design behaviour.

## 19. Extended Conclusion

The four experiments provide an introduction to the design and analysis of combinational digital systems. The Full Adder demonstrates binary addition and carry generation, while the Multiplexer demonstrates selection between data sources using a control signal. The Pythagorean-theorem computation connects mathematical expressions with arithmetic hardware, and the FPGA multiplication experiment introduces the implementation considerations associated with binary products.

Together, these activities strengthen the understanding of Boolean logic, arithmetic datapaths, signal widths, simulation-based verification and hardware-oriented problem solving. By comparing theoretical expectations with actual Makerchip outputs, the learner develops a systematic approach to describing, implementing and validating combinational circuits.
