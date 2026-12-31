# Sequential Circuits – Design and Simulation Using TL-Verilog

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Platform:** Makerchip  
**HDL:** TL-Verilog

## 1. Introduction

Sequential circuits are digital circuits whose behaviour depends on present inputs and previously stored information. They contain memory elements that retain state, commonly updating that state in response to a clock event.

Sequential logic is used in registers, counters, controllers, processor datapaths and systems that perform operations over multiple clock cycles. This document covers the Fibonacci sequence and validity concepts from the workshop.

## 2. Aim

To understand state-based digital behaviour, study Fibonacci sequence generation and validity signalling, and examine their implementation and timing through TL-Verilog and Makerchip simulation.

## 3. Objectives

- Understand the difference between combinational and sequential logic.
- Learn the role of clocked storage and state.
- Understand the Fibonacci recurrence relation.
- Study how previous values are used to generate subsequent values.
- Understand the purpose of valid signals in a data-processing design.
- Interpret simulation waveforms over multiple cycles.

## 4. Sequential Logic Fundamentals

### 4.1 State and Memory

A sequential circuit retains information about its previous operation. This retained information is called state. Registers and flip-flops are common storage elements used to hold state.

### 4.2 Clock

A clock is a periodic timing signal used to coordinate state updates. In a synchronous design, state elements generally update at specified clock events.

### 4.3 State Transition

A state transition occurs when the stored state changes according to the current state, inputs and control conditions. A sequential design can therefore produce different outputs for the same current input if its stored state differs.

### 4.4 Combinational and Sequential Comparison

| Feature | Combinational circuit | Sequential circuit |
|---|---|---|
| Output depends on | Present inputs | Present inputs and stored state |
| State storage | Not required for functional behaviour | Required |
| Clock | Not generally required | Commonly used |
| Examples | MUX, logic functions | Registers, counters, state machines |

## 5. Fibonacci Sequence

### 5.1 Theory

The Fibonacci sequence is a mathematical sequence in which each term after the first two is the sum of the two preceding terms.

Initial values:

`F(0) = 0`

`F(1) = 1`

Recurrence relation:

`F(n) = F(n-1) + F(n-2)`

The sequence begins:

`0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...`

### 5.2 Working Principle

A sequential Fibonacci generator retains the two values required for the next calculation. The values are added to generate the next term. At the appropriate clock event, the stored values are updated so that the following cycle can calculate the next term.

A typical conceptual update is:

- New term = previous term 1 + previous term 2.
- Previous term 1 is moved into the previous-term-2 position.
- The new term becomes the latest previous term.

The exact reset, initialisation and update behaviour must follow the experiment's TL-Verilog source code.

### 5.3 Functional Block Diagram

```mermaid
flowchart LR
 P2[Earlier Fibonacci value] --> ADD[Adder]
 P1[Latest Fibonacci value] --> ADD
 ADD --> NEXT[Next Fibonacci value]
 P1 --> R1[State register]
 NEXT --> R2[State register]
 CLK((Clock)) -.-> R1
 CLK -.-> R2
 R1 --> P2
 R2 --> P1
```

### 5.4 Timing and State Considerations

- The initial values determine the starting point of the sequence.
- Stored values are used in later calculations.
- Clock events determine when state changes occur.
- The output may show an initial delay depending on the design.
- Signal widths must be large enough for the Fibonacci values being represented; otherwise overflow or wraparound may occur.

### 5.5 TL-Verilog and Simulation Evidence

**Source code:** Insert the exact Fibonacci TL-Verilog source code used in Makerchip.

**Simulation screenshot:** Insert the actual waveform and/or output view.

**Observed sequence:** Record the values shown by the simulation in their observed order.

**Result analysis:** Compare the observed sequence with the Fibonacci recurrence. Mention the reset and initial pipeline/state timing visible in the actual implementation.

## 6. Validity

### 6.1 Theory

A valid signal is a control signal that indicates whether associated data should be treated as meaningful. In a data-processing design, the data bus may contain changing values even when no meaningful transaction is present. A validity signal helps distinguish useful data from inactive or unqualified values.

Validity signalling is widely used in pipelined processors, streaming datapaths and transaction-based hardware designs.

### 6.2 Valid Input and Valid Output

- **Valid input:** Indicates that incoming data is available for processing.
- **Valid output:** Indicates that the output data represents a meaningful result.
- **Validity propagation:** Carries the validity information alongside the corresponding data through processing stages.

### 6.3 Conceptual Working Principle

When a valid input is accepted, its associated data is processed according to the design. The validity indication is propagated or updated so that the output consumer can identify when the result is meaningful.

The precise relationship between data and validity depends on the design's pipeline stages, reset behaviour and control conditions.

### 6.4 Functional Block Diagram

```mermaid
flowchart LR
 D[Input data] --> ST[Processing stage]
 VI[Input valid] --> VC[Validity control]
 ST --> OD[Output data]
 VC --> OV[Output valid]
 CLK((Clock)) -.-> ST
 CLK -.-> VC
```

### 6.5 Important Design Considerations

- Validity should remain associated with the data it qualifies.
- Reset behaviour should be checked in the source code.
- Pipeline latency may affect when output validity becomes active.
- A valid signal does not itself describe the numerical value of the data.
- The actual waveform should be used to identify the implemented behaviour.

### 6.6 TL-Verilog and Simulation Evidence

**Source code:** Insert the exact validity experiment TL-Verilog source code.

**Simulation screenshot:** Insert the actual Makerchip waveform.

**Result analysis:** Identify the input-valid and output-valid signals, record their observed transitions and explain how they correspond to the associated data in the actual design.

## 7. Simulation and Result Documentation

For each experiment, include:

1. Exact TL-Verilog source code.
2. Functional block diagram.
3. Actual Makerchip waveform or output screenshot.
4. Initial/reset conditions used.
5. Important input and state signals.
6. Observed output sequence or validity transitions.
7. Explanation of the observed timing.
8. Comparison with the expected theoretical behaviour.

### Suggested Result Table

| Item | Observation |
|---|---|
| Input / initial state | Enter the values used in the experiment |
| Clock or update condition | Describe the actual update condition |
| Expected behaviour | State the theoretical expectation |
| Observed behaviour | Record the waveform/output |
| Verification | Explain whether the observation agrees |

## 8. Learning Outcomes

After completing these experiments, the learner should be able to:

- Explain the role of state and storage in sequential circuits.
- Describe clock-controlled updates.
- Explain the Fibonacci recurrence relation.
- Understand how stored previous values generate subsequent sequence terms.
- Describe the purpose of valid input and valid output signals.
- Relate validity information to the data it qualifies.
- Interpret timing and state changes in simulation waveforms.
- Document actual simulation observations accurately.

## 9. Conclusion

The sequential-circuit topics introduce digital designs that depend on stored information and clock-controlled behaviour. Fibonacci generation demonstrates how previous values are retained and reused to calculate subsequent terms. Validity signalling demonstrates how control information identifies meaningful data as it moves through a design. The TL-Verilog source code and Makerchip waveforms should be used to explain and verify the exact behaviour of each experiment.

## 10. References

1. Makerchip: https://makerchip.com/
2. TL-Verilog resources: https://www.tl-x.org/
3. M. Morris Mano and Michael D. Ciletti, *Digital Design*, Pearson.
4. Workshop experiment material and notes.
