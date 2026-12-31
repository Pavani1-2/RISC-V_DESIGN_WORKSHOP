# Logic Gates – Digital Logic Design Using TL-Verilog

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Platform:** Makerchip  
**HDL:** TL-Verilog

## 1. Introduction

Logic gates are the fundamental building blocks of digital electronics. They operate on binary inputs, represented by logic 0 (LOW) and logic 1 (HIGH), and produce outputs according to Boolean rules. Logic gates are combined to construct arithmetic units, control circuits, processors, memory interfaces and other digital systems.

This document covers six two-input gates: AND, OR, NAND, NOR, XOR and XNOR. Each experiment should be supported by its own source code and actual Makerchip simulation evidence.

## 2. Aim

To study the operation of fundamental logic gates, express their behaviour using Boolean algebra, implement the corresponding logic in TL-Verilog and compare simulation outputs with theoretical truth tables.

## 3. Objectives

- Understand binary logic and Boolean operations.
- Derive and interpret Boolean expressions.
- Construct and read truth tables.
- Implement gate operations using TL-Verilog operators.
- Inspect simulation waveforms and verify output behaviour.

## 4. Fundamental Concepts

A two-input logic gate receives inputs A and B and generates output Y. With two binary inputs, there are four possible input combinations: 00, 01, 10 and 11. A complete functional check considers all four combinations.

### 4.1 AND Gate

The AND gate produces HIGH only when both inputs are HIGH.

**Boolean expression:** `Y = A · B`

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Working:** Both input conditions must be true for the output to become 1. If either input is 0, the output is 0.

**Block diagram**

```mermaid
flowchart LR
 A((A)) --> G[AND]
 B((B)) --> G
 G --> Y((Y))
```

### 4.2 OR Gate

The OR gate produces HIGH when at least one input is HIGH.

**Boolean expression:** `Y = A + B`

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

**Working:** The output is 0 only when both inputs are 0.

**Block diagram**

```mermaid
flowchart LR
 A((A)) --> G[OR]
 B((B)) --> G
 G --> Y((Y))
```

### 4.3 NAND Gate

NAND is the complement of AND. It produces LOW only when both inputs are HIGH.

**Boolean expression:** `Y = NOT(A · B)`

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Working:** The AND result is inverted. NAND is called a universal gate because suitable combinations of NAND gates can implement any Boolean function.

**Block diagram**

```mermaid
flowchart LR
 A((A)) --> G[NAND]
 B((B)) --> G
 G --> Y((Y))
```

### 4.4 NOR Gate

NOR is the complement of OR. It produces HIGH only when both inputs are LOW.

**Boolean expression:** `Y = NOT(A + B)`

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 0 |

**Working:** The OR result is inverted. NOR is also a universal gate.

**Block diagram**

```mermaid
flowchart LR
 A((A)) --> G[NOR]
 B((B)) --> G
 G --> Y((Y))
```

### 4.5 XOR Gate

The Exclusive-OR gate produces HIGH when its two inputs are different.

**Boolean expression:** `Y = A XOR B`

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

**Working:** The output is 1 when exactly one input is 1. XOR is commonly used in adders and parity-generation logic.

**Block diagram**

```mermaid
flowchart LR
 A((A)) --> G[XOR]
 B((B)) --> G
 G --> Y((Y))
```

### 4.6 XNOR Gate

The Exclusive-NOR gate is the complement of XOR. It produces HIGH when both inputs are equal.

**Boolean expression:** `Y = NOT(A XOR B)`

| A | B | Y |
|---:|---:|---:|
| 0 | 0 | 1 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Working:** The output is 1 for equal input values and 0 for different input values. XNOR is useful in equality comparison.

**Block diagram**

```mermaid
flowchart LR
 A((A)) --> G[XNOR]
 B((B)) --> G
 G --> Y((Y))
```

## 5. Combined Truth Table

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

## 6. Common TL-Verilog Implementation

All six logic gates were implemented as part of a **single TL-Verilog experiment** in Makerchip. The same experiment contains the input signals and the logic expressions for AND, OR, NAND, NOR, XOR and XNOR. Therefore, the source code is presented only once in this section instead of repeating the same program under every gate.

### 6.1 Implementation Approach

The implementation uses two binary input signals, A and B. The six output expressions are evaluated from these inputs. Each output represents the behaviour of one logic gate.

| Gate | Boolean operation | TL-Verilog bitwise expression |
|---|---|---|
| AND | A AND B | `A & B` |
| OR | A OR B | `A | B` |
| NAND | NOT (A AND B) | `~(A & B)` |
| NOR | NOT (A OR B) | `~(A | B)` |
| XOR | A exclusive-OR B | `A ^ B` |
| XNOR | NOT (A exclusive-OR B) | `~(A ^ B)` |

These expressions describe the expected Boolean operations. The exact signal names, widths, input assignments and code structure should match the program used in the Makerchip experiment.

### 6.2 Complete TL-Verilog Source Code



<img width="720" height="1600" alt="image" src="https://github.com/user-attachments/assets/5487dd61-a06c-48a5-a9a2-7925a95871d7" />

### 6.3 Code Explanation

The common source code can be understood through the following functional stages:

1. **Input definition:** The two input signals represent the binary values supplied to the logic-gate experiment.
2. **AND operation:** The AND expression produces 1 only when both input signals are 1.
3. **OR operation:** The OR expression produces 1 when one or both input signals are 1.
4. **NAND operation:** The AND result is complemented, producing the opposite output of the AND gate.
5. **NOR operation:** The OR result is complemented, producing the opposite output of the OR gate.
6. **XOR operation:** The output becomes 1 when the two input values are different.
7. **XNOR operation:** The XOR result is complemented, so the output becomes 1 when the input values are equal.

When the input signals change, all six output expressions respond according to their respective Boolean functions. This makes it possible to study the behaviour of all the gates within one experiment.

### 6.4 Expected Verification

For two input signals, the possible combinations are 00, 01, 10 and 11. The output values for all six gates should correspond to the combined truth table in Section 5. The simulation evidence should be checked against this table before recording the final observations.

## 7. Circuit Diagrams and Simulation Evidence

The source code is common to all six gates, but the circuit diagrams and simulation waveforms are documented separately. This section provides an individual place for each gate's actual diagram and corresponding Makerchip waveform.

**Note:** The diagrams and waveform images below are placeholders. Replace each placeholder with the screenshot captured during the experiment. Keep the images in the matching gate subsection so that the circuit and its simulation evidence can be identified easily.

### 7.1 AND Gate – Circuit Diagram and Waveform

**Theory recap:** The AND gate produces a HIGH output only when both inputs A and B are HIGH. For all other input combinations, its output remains LOW.

**Circuit diagram**

<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/5656da8b-be61-4a67-ae23-0e89cfbef098" />


**Makerchip waveform / simulation result**

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 7 05 52 PM" src="https://github.com/user-attachments/assets/443399d9-4244-48b3-8d73-ec80cb70a62c" />


**Observation and analysis:** Examine the waveform for the four possible input combinations. Verify that the output becomes 1 only for A = 1 and B = 1. Compare the observed output with the AND truth table in Section 4.1.

### 7.2 OR Gate – Circuit Diagram and Waveform

**Theory recap:** The OR gate produces a HIGH output when at least one of the two inputs is HIGH. Its output is LOW only when both inputs are LOW.

**Circuit diagram**

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 7 03 07 PM" src="https://github.com/user-attachments/assets/71853499-5144-4330-aa7f-09e9b9dd8a23" />


**Makerchip waveform / simulation result**

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 7 02 41 PM" src="https://github.com/user-attachments/assets/4a296dfa-9352-48a3-b630-8df9e0fa85ce" />


**Observation and analysis:** Check the output for each input combination. Confirm that the output is 0 for A = 0 and B = 0, and 1 for the remaining combinations. Compare the waveform with the OR truth table in Section 4.2.

### 7.3 NAND Gate – Circuit Diagram and Waveform

**Theory recap:** NAND is the complement of the AND operation. Its output is LOW only when both inputs are HIGH; for all other combinations, the output is HIGH.

**Circuit diagram**

<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/50bc2c09-3085-4646-93fc-16c294845155" />


**Makerchip waveform / simulation result**

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 6 59 53 PM" src="https://github.com/user-attachments/assets/e095fefe-f066-4067-88b8-c3cb79f9af5c" />


**Observation and analysis:** Observe the output transitions as the input values change. Verify that the output is 0 only for A = 1 and B = 1. Compare the result with the NAND truth table in Section 4.3.

### 7.4 NOR Gate – Circuit Diagram and Waveform

**Theory recap:** NOR is the complement of the OR operation. It produces a HIGH output only when both input signals are LOW.

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 6 35 07 PM" src="https://github.com/user-attachments/assets/4202b9e0-69b2-4a3c-ad42-76b0e9da687a" />



**Makerchip waveform / simulation result**

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 6 34 47 PM" src="https://github.com/user-attachments/assets/1b6958e4-dd20-4809-a4ca-84e2a67ecb02" />


**Observation and analysis:** Check whether the output remains LOW whenever at least one input is HIGH. Confirm that the output becomes 1 only for the input combination A = 0 and B = 0. Compare the waveform with the NOR truth table in Section 4.4.

### 7.5 XOR Gate – Circuit Diagram and Waveform

**Theory recap:** The XOR gate produces a HIGH output when its two inputs have different values. When both inputs are equal, the output is LOW.

**Circuit diagram**

<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 6 14 17 PM" src="https://github.com/user-attachments/assets/890ce38b-276a-4a7a-ba97-da9d10ffa20a" />


**Makerchip waveform / simulation result**

<img width="1600" height="940" alt="WhatsApp Image 2026-12-30 at 6 13 27 PM" src="https://github.com/user-attachments/assets/ee23162d-3307-4dc4-b766-b9cd274aa99d" />


**Observation and analysis:** Inspect the waveform for both equal and unequal input combinations. Verify that the output is HIGH for 01 and 10, and LOW for 00 and 11. Compare the observed behaviour with the XOR truth table in Section 4.5.

### 7.6 XNOR Gate – Circuit Diagram and Waveform

**Theory recap:** XNOR is the complement of XOR. It produces a HIGH output when both inputs are equal and a LOW output when they are different.

**Circuit diagram**



<img width="1600" height="1000" alt="WhatsApp Image 2026-12-30 at 7 11 52 PM" src="https://github.com/user-attachments/assets/05f4b5b2-e4b3-463a-8859-39cf621e3bd2" />


**Makerchip waveform / simulation result**


<img width="1600" height="940" alt="image" src="https://github.com/user-attachments/assets/a75b12d8-e35d-47b5-b6d3-87e994308d2b" />



**Observation and analysis:** Check the output for all four input combinations. Verify that the output is HIGH for 00 and 11, and LOW for 01 and 10. Compare the waveform with the XNOR truth table in Section 4.6.

### 7.7 Overall Experimental Verification

After adding all six circuit diagrams and waveform screenshots, review the experiment as a whole:

- Confirm that the common TL-Verilog program contains the logic expressions for all six gates.
- Check that each gate has its corresponding circuit diagram and Makerchip waveform.
- Compare the output values with the combined truth table in Section 5.
- Ensure that the screenshots are clear and that the input and output signal labels can be read.
- Record any differences between the expected truth-table values and the observed simulation output, if present.

**Overall result:** [After examining the actual Makerchip simulation, write whether the six gate outputs agree with their expected truth-table behaviour.]

## 8. Applications

- AND and OR operations are used in control and decision logic.
- NAND and NOR can be used to construct other logic functions.
- XOR is used in adders, parity circuits and bit manipulation.
- XNOR is used in equality comparison and matching circuits.

## 9. Learning Outcomes

After completing these experiments, the learner should be able to:

- Explain the operation of six fundamental logic gates.
- Write Boolean expressions and truth tables.
- Identify the relationship between complementary gates.
- Use TL-Verilog operators to describe Boolean functions.
- Read Makerchip waveforms and compare outputs with theoretical expectations.
- Explain how basic gates form larger digital systems.

## 10. Conclusion

The six logic-gate experiments establish the foundation of digital logic design. Their Boolean expressions and truth tables describe the expected output for every input combination. Implementing the operations in TL-Verilog and examining the actual Makerchip simulation evidence connects the theoretical concepts with digital hardware description.

## 11. References

1. Makerchip: https://makerchip.com/
2. TL-Verilog learning resources: https://www.tl-x.org/
3. M. Morris Mano and Michael D. Ciletti, *Digital Design*, Pearson.
