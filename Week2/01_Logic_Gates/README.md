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

## 6. TL-Verilog Implementation Notes

The following operators are commonly used for bitwise logic in TL-Verilog:

| Operation | Operator / expression |
|---|---|
| AND | `A & B` |
| OR | `A | B` |
| NAND | `~(A & B)` |
| NOR | `~(A | B)` |
| XOR | `A ^ B` |
| XNOR | `~(A ^ B)` |

Use signal widths that match the experiment. For single-bit inputs and outputs, declare one-bit signals. Add the exact source code from each completed Makerchip experiment below its corresponding heading; do not replace it with an assumed implementation.

## 7. Experiment Evidence and Simulation Results

For each gate, insert the actual Makerchip waveform or result screenshot under the matching subsection.

### 7.1 AND Gate – Simulation Evidence

**TL-Verilog source code placeholder**

Paste the exact code used in Makerchip below.

```tlv
// Paste the AND gate TL-Verilog code here.
```

**Logic circuit diagram placeholder**

[Insert the AND gate circuit diagram image here.]

**Makerchip simulation / waveform placeholder**

[Insert the actual AND gate Makerchip waveform or simulation screenshot here.]

**Result analysis:** Record the tested input combinations and observed output. Compare the observed values with the AND truth table above.
### 7.2 OR Gate – Simulation Evidence

**TL-Verilog source code placeholder**

Paste the exact code used in Makerchip below.

```tlv
// Paste the OR gate TL-Verilog code here.
```

**Logic circuit diagram placeholder**

[Insert the OR gate circuit diagram image here.]

**Makerchip simulation / waveform placeholder**

[Insert the actual OR gate Makerchip waveform or simulation screenshot here.]

**Result analysis:** Record the tested input combinations and observed output. Compare the observed values with the OR truth table above.
### 7.3 NAND Gate – Simulation Evidence

**TL-Verilog source code placeholder**

Paste the exact code used in Makerchip below.

```tlv
// Paste the NAND gate TL-Verilog code here.
```

**Logic circuit diagram placeholder**

[Insert the NAND gate circuit diagram image here.]

**Makerchip simulation / waveform placeholder**

[Insert the actual NAND gate Makerchip waveform or simulation screenshot here.]

**Result analysis:** Record the tested input combinations and observed output. Compare the observed values with the NAND truth table above.
### 7.4 NOR Gate – Simulation Evidence

**TL-Verilog source code placeholder**

Paste the exact code used in Makerchip below.

```tlv
// Paste the NOR gate TL-Verilog code here.
```

**Logic circuit diagram placeholder**

[Insert the NOR gate circuit diagram image here.]

**Makerchip simulation / waveform placeholder**

[Insert the actual NOR gate Makerchip waveform or simulation screenshot here.]

**Result analysis:** Record the tested input combinations and observed output. Compare the observed values with the NOR truth table above.
### 7.5 XOR Gate – Simulation Evidence

**TL-Verilog source code placeholder**

Paste the exact code used in Makerchip below.

```tlv
// Paste the XOR gate TL-Verilog code here.
```

**Logic circuit diagram placeholder**

[Insert the XOR gate circuit diagram image here.]

**Makerchip simulation / waveform placeholder**

[Insert the actual XOR gate Makerchip waveform or simulation screenshot here.]

**Result analysis:** Record the tested input combinations and observed output. Compare the observed values with the XOR truth table above.
### 7.6 XNOR Gate – Simulation Evidence

**TL-Verilog source code placeholder**

Paste the exact code used in Makerchip below.

```tlv
// Paste the XNOR gate TL-Verilog code here.
```

**Logic circuit diagram placeholder**

[Insert the XNOR gate circuit diagram image here.]

**Makerchip simulation / waveform placeholder**

[Insert the actual XNOR gate Makerchip waveform or simulation screenshot here.]

**Result analysis:** Record the tested input combinations and observed output. Compare the observed values with the XNOR truth table above.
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
