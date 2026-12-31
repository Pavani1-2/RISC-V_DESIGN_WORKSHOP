# Assignment 02 — Student-ID-Based Pipelined Arithmetic Using TL-Verilog

## Student Details
| Field | Value |
|---|---|
| Student ID | 24014 |
| Tool | Makerchip |
| HDL | TL-Verilog |

## 1. Student-ID-Based Parameters
For Student ID **24014**:
- **A** = first two digits = 24
- **B** = middle digit = 0
- **C** = last two digits = 14
- **D** = sum of all digits = 11

## 2. Assigned Design
- **Arithmetic operation:** \(Y = (A+B) \times C + D\)
- **Pipeline depth:** 2 stages (second-last digit is 1)
- **Valid-control condition:** accept input every cycle (first digit is 2)

## 3. Expected Arithmetic Result
\[
Y = (24+0) \times 14 + 11 = 347
\]

**Expected output: 347**

## 4. Pipeline Organization
- **Stage 1 (@0):** capture the ID-derived operands and calculate the partial sum \(A+B\).
- **Stage 2 (@1):** calculate \((A+B)\times C+D\) and propagate the valid signal.

The output is meaningful only when `valid_out = 1`.

## 5. Source and Evidence
- `assignment_02.tlv` — TL-Verilog source.
- `Screenshots/` — Makerchip code and simulation evidence.

> Add actual Makerchip waveform and output screenshots after running and verifying the design. The expected result above is a manual calculation, not a claim that a simulation has already been run.
