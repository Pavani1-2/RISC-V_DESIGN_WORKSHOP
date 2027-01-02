# Assignment 02 – Student-ID-Based Pipelined Arithmetic Design Using TL-Verilog

> **Workshop:** RISC-V Design Workshop  
> **Week:** 02  
> **Assignment:** 02  
> **Student ID:** 24014  
> **Design Environment:** Makerchip  
> **Hardware Description Language:** Transaction-Level Verilog (TL-Verilog)

---

## 1. Introduction

This assignment demonstrates the implementation of a student-ID-based arithmetic circuit using Transaction-Level Verilog (TL-Verilog). The design is developed in the Makerchip environment and organized as a two-stage pipeline.

Pipelining is a technique used in digital hardware design to divide a computation into smaller processing stages. Each stage performs a part of the overall operation, and intermediate results are passed from one stage to the next. This makes the data flow easier to organize and provides a practical introduction to sequential hardware design.

In this assignment, the arithmetic operands are derived from the assigned student ID. The required expression is divided into two stages: the first stage calculates an intermediate sum, while the second stage uses that sum to calculate the final output. A valid-control signal is also included to represent the validity of the data associated with the output.

The purpose of this documentation is to explain the parameter derivation, mathematical calculation, pipeline organization, TL-Verilog implementation, and the design evidence collected from Makerchip.

## 2. Objectives

The objectives of this assignment are:

- To understand the basic concept and purpose of pipelining in digital design.
- To become familiar with the TL-Verilog language and its pipeline-oriented notation.
- To derive arithmetic parameters from the assigned student ID.
- To translate a mathematical expression into a hardware description.
- To divide an arithmetic operation into two processing stages.
- To understand how an intermediate signal is used by a subsequent pipeline stage.
- To implement and propagate a valid-control signal.
- To document the complete TL-Verilog source code and inspect the simulation waveform.
- To relate the source code, pipeline architecture, and expected arithmetic result.
- To document the design process and its supporting visual evidence in a structured manner.

## 3. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Makerchip | Online environment for writing and simulating the TL-Verilog design |
| TL-Verilog | Hardware description language used to describe the pipeline |
| TL-Verilog Source Code | Complete implementation of the two-stage arithmetic pipeline |
| Simulation Waveform | Time-based view of the design signals |
| GitHub | Version control and assignment documentation |

### 3.1 Makerchip Environment

Makerchip provides an environment for developing and exploring hardware designs written in TL-Verilog. It allows users to enter source code, run simulations, and inspect signal behaviour through waveform views.

For this assignment, Makerchip is used to enter and run the TL-Verilog source code and inspect the simulation waveform.

### 3.2 Transaction-Level Verilog

Transaction-Level Verilog is a hardware description approach that uses pipeline-oriented concepts to describe digital systems. In the source code, the pipeline scope is identified by a name, and the `@` notation identifies the stage in which a signal is described.

The design uses the stages `@0` and `@1` to separate the initial addition from the final multiplication-and-addition operation.

## 4. Student-ID-Based Parameter Derivation

The operands used in the arithmetic expression are obtained from the assigned student ID.

**Student ID: 24014**

| Parameter | Derivation | Assigned value |
|---|---|---:|
| A | First two digits | 24 |
| B | Middle digit | 0 |
| C | Last two digits | 14 |
| D | Sum of all digits | 11 |

The value of D is calculated as:

`D = 2 + 4 + 0 + 1 + 4 = 11`

These values are assigned as constants in the TL-Verilog source code. They are used as the operands for the arithmetic operation described in the following sections.

## 5. Problem Statement and Functional Expression

The required arithmetic operation is:

`Y = (A + B) × C + D`

Where:

- `A` is the first operand derived from the student ID.
- `B` is the second operand derived from the student ID.
- `C` is the third operand derived from the student ID.
- `D` is the additional value obtained from the sum of the student-ID digits.
- `Y` represents the final arithmetic output.

For student ID 24014, the expression becomes:

`Y = (24 + 0) × 14 + 11`

The design is organized into two pipeline stages so that the initial addition is described separately from the remaining arithmetic computation.

## 6. Mathematical Calculation

The expected result can be determined by substituting the derived operand values into the given expression.

**Original expression**

`Y = (A + B) × C + D`

**Substitution**

`Y = (24 + 0) × 14 + 11`

**Step 1 – Addition**

`24 + 0 = 24`

The result of the first operation is 24.

**Step 2 – Multiplication**

`24 × 14 = 336`

The intermediate sum is multiplied by C, producing 336.

**Step 3 – Final addition**

`336 + 11 = 347`

Therefore, the expected arithmetic result is:

**Expected output: Y = 347**

This value is obtained through manual mathematical calculation. It is the reference value for inspecting the design; it should not be treated as proof of a successful simulation unless the corresponding output is confirmed in the waveform.

## 7. Pipeline Architecture

The arithmetic computation is represented using two pipeline stages within the `calc` pipeline scope.

A pipeline stage describes a portion of the overall computation. The first stage generates an intermediate result, and the next stage uses that result to complete the operation. This separation makes the flow of the arithmetic computation easier to understand.

### 7.1 Stage 1 – Initial Addition (@0)

The first stage is identified by `@0`. In this stage, the design assigns the student-ID-based operands and calculates their sum.

**Operation:**

`sum = A + B`

Substituting the values:

`sum = 24 + 0 = 24`

The result is stored in the intermediate signal `sum`, which is declared with a width of 9 bits.

This intermediate signal represents the result of the first arithmetic operation and is used by the following stage.

### 7.2 Stage 2 – Multiplication and Final Addition (@1)

The second stage is identified by `@1`. It uses the intermediate sum from the previous stage and performs the remaining arithmetic operations.

**Operation:**

`Y = (sum × C) + D`

Substituting the values:

`Y = (24 × 14) + 11`

`Y = 336 + 11 = 347`

The final result is represented by the signal `Y`, which is declared with a width of 16 bits.

### 7.3 Pipeline Stage Summary

| Stage | Signal / Operation | Purpose |
|---|---|---|
| `@0` – Stage 1 | `sum = A + B` | Calculates the intermediate sum |
| `@1` – Stage 2 | `Y = (sum × C) + D` | Calculates the final arithmetic output |

The two-stage structure demonstrates how a larger arithmetic expression can be described as a sequence of smaller operations.

## 8. Valid-Control Signal

The design includes an input valid signal and an output valid signal.

The input valid signal is assigned a constant logic-high value:

`$valid_in = 1'b1;`

The output valid signal is assigned from the input valid signal in the second stage:

`$valid_out = $valid_in;`

The purpose of a valid-control signal is to indicate whether the associated data should be treated as valid. In pipelined designs, control information must be associated with the corresponding data as it moves through the processing stages.

In this implementation, the input valid signal is held at logic 1 by the source code. The output valid signal is described as a propagated signal in the second stage. The waveform can be inspected to examine the valid signals during simulation.

## 9. Source-Code Organization

The source file is named `assignment_02.tlv`. Its main parts are described below.

### 9.1 TL-Verilog Version and Module Declaration

The source begins with the TL-Verilog version declaration and the Makerchip module declaration. These statements establish the format and module structure for the design.

### 9.2 Reset Assignment

The reset signal is assigned using:

`$reset = *reset;`

This connects the design reset signal to the reset provided by the Makerchip environment.

### 9.3 Pipeline Scope

The pipeline is grouped under the scope:

`|calc`

The scope contains the two stages used for the arithmetic computation.

### 9.4 Operand Assignments

The source assigns A, B, C, and D using the values derived from student ID 24014. The values are expressed as constant assignments in the design.

### 9.5 Intermediate and Final Results

The signal `sum` is used for the addition in stage `@0`. The signal `Y` is used for the multiplication and final addition in stage `@1`.

### 9.6 Simulation-Control Statements

The source includes `*passed` and `*failed` statements for simulation control. The pass condition is based on the cycle counter, while the failure signal is assigned a constant zero in this source.

These statements control the simulation status; they should not be confused with an independent assertion that the arithmetic output has been verified.

## 10. Design Implementation Workflow

The following sequence describes the general workflow for implementing the assignment in Makerchip:

1. Open the Makerchip design environment.
2. Create or open a TL-Verilog design workspace.
3. Enter the TL-Verilog version declaration and module structure.
4. Connect the reset signal.
5. Create the pipeline scope named `calc`.
6. Assign the values of A, B, C, and D based on student ID 24014.
7. Describe the addition operation in stage `@0`.
8. Describe the multiplication and final addition in stage `@1`.
9. Add the input and output valid-control signal assignments.
10. Include the simulation-control statements.
11. Review the TL-Verilog source code and confirm that the operand assignments and pipeline stages follow the required expression.
12. Run the design simulation in Makerchip.
13. Open the generated waveform and inspect the operand, intermediate-result, output, and valid-control signals.
14. Compare the observed signal values with the manually calculated expected arithmetic result.

## 11. Design and Simulation Evidence

This section brings together the complete TL-Verilog source code and the visual evidence collected during the assignment. The source listing is provided first, followed by the pipeline architecture diagram and simulation waveform. Both screenshots are embedded directly in this README; no separate screenshots directory is required.

### 11.1 Complete TL-Verilog Source Code

The following code is the complete TL-Verilog implementation used for Assignment 02. It defines the student-ID-based operands, organizes the arithmetic expression into two pipeline stages, and includes the valid-control and simulation-control signals.

The code is included directly in this README so that the implementation can be reviewed without opening a separate source-code preview. The standalone source file, `assignment_02.tlv`, is also maintained in this assignment folder.

```tlv
\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   $reset = *reset;

   |calc
      @0
         // ROLL NO: 24EG104E14
         //Student id:24014
         $A[7:0] = 10 * 2 + 4;
         $B[7:0] = 0;
         $C[7:0] = 10 * 1 + 4;
         $D[7:0] = 2 + 4 + 0 + 1 + 4;
         $valid_in = 1'b1;

         // Stage 1: partial sum
         $sum[8:0] = $A + $B;

      @1
         // Stage 2: multiply and add
         $Y[15:0] = ($sum * $C) + $D;
         $valid_out = $valid_in;

   // Assert these to end simulation (before the cycle limit).
   *passed = *cyc_cnt > 40;
   *failed = 1'b0;
\SV
   endmodule
```

#### Explanation of the Source Code

**1. Version declaration and module setup**

The `m5_TLV_version` declaration identifies the TL-Verilog version used by the design. The Makerchip module declaration establishes the module structure in which the design is described.

**2. Reset connection**

The statement `$reset = *reset;` connects the design reset signal to the reset signal provided by the Makerchip environment.

**3. Pipeline scope**

The declaration `|calc` creates a named pipeline scope. The arithmetic signals and operations are described within this scope.

**4. Operand assignments**

The signals A, B, C, and D are assigned using the values derived from student ID 24014. A is assigned 24, B is assigned 0, C is assigned 14, and D is assigned 11. These are constant assignments in this implementation.

**5. Stage 1 – Intermediate addition**

The `@0` section represents the first pipeline stage. The statement `$sum[8:0] = $A + $B;` adds A and B and stores the intermediate result in the 9-bit signal `sum`. For the assigned values, the arithmetic sum is 24.

**6. Stage 2 – Final arithmetic operation**

The `@1` section represents the second pipeline stage. The statement `$Y[15:0] = ($sum * $C) + $D;` uses the intermediate sum, multiplies it by C, and adds D. The output signal Y is declared as 16 bits wide. The expected arithmetic value from the assigned operands is 347.

**7. Valid-control signals**

The input valid signal is assigned logic 1 using `$valid_in = 1'b1;`. The statement `$valid_out = $valid_in;` assigns the input valid signal to the output valid signal in the second stage. This demonstrates the use of a valid-control signal alongside the arithmetic data.

**8. Simulation-control statements**

The `*passed` statement sets the simulation pass condition based on the cycle counter being greater than 40. The `*failed` signal is assigned zero. These are simulation-control statements; they do not independently check whether Y equals 347.

The code listing above is intended to match the standalone `assignment_02.tlv` file. If the source file is changed later, update this README code listing as well so that both remain consistent.

### 11.2 Two-Stage Pipeline Architecture Diagram

The pipeline architecture diagram illustrates the organization of the arithmetic computation into two stages.

The first stage calculates the sum of A and B. The second stage uses the intermediate sum to perform multiplication with C and addition of D. The diagram should make the order of the operations and the movement of the intermediate result clear.

<img width="1550" height="765" alt="image" src="https://github.com/user-attachments/assets/4ff95bec-2d04-4192-86a9-a2a778e246cf" />


### 11.3 Simulation Waveform

The simulation waveform provides a time-based representation of the signals in the design. It can be used to inspect the reset, operand, intermediate-result, output, and valid-control signals.

The waveform should be reviewed to understand the signal values and transitions during simulation. The final output should be compared with the manually calculated expected value of 347.

<img width="1576" height="892" alt="image" src="https://github.com/user-attachments/assets/b7393fbf-474d-4d98-a526-112b6ce4275f" />


## 12. Verification Plan

Verification involves comparing the intended arithmetic operation with the signals observed in the simulation environment.

The mathematical reference result for this assignment is 347. The following table lists the values and signal behaviour to examine while reviewing the waveform.

| Item | Reference / Expected value |
|---|---|
| Student ID | 24014 |
| Operand A | 24 |
| Operand B | 0 |
| Operand C | 14 |
| Operand D | 11 |
| Intermediate arithmetic result | 24 |
| Final arithmetic calculation | (24 × 14) + 11 |
| Expected arithmetic output | 347 |
| Input valid signal assignment | Logic 1 |
| Output valid signal assignment | Propagated from input valid |

### 12.1 Points to Check in the Waveform

- Check that the operand signals correspond to the values derived from the student ID.
- Inspect the intermediate sum signal and compare it with the calculated value of 24.
- Inspect the final output signal and compare it with the expected arithmetic result of 347.
- Examine the input and output valid-control signals.
- Observe the signal transitions over the simulation cycles.
- Confirm that the displayed waveform corresponds to the current source code.

The table contains reference values and verification points. Actual waveform observations should be recorded only after inspecting the simulation output.

## 13. Technical Observations

The implementation illustrates several important concepts in digital design:

1. **Parameter derivation:** The operands are obtained systematically from the assigned student ID.
2. **Arithmetic decomposition:** The complete expression is separated into an initial addition and a subsequent multiplication-and-addition operation.
3. **Intermediate result:** The `sum` signal represents the output of the first arithmetic stage.
4. **Pipeline organization:** The `@0` and `@1` stage labels organize the computation into two stages.
5. **Signal-width selection:** The intermediate and output signals use widths selected in the TL-Verilog source.
6. **Control information:** The valid-control signals demonstrate how validity information is represented in the design.
7. **Design inspection:** The source-code listing, pipeline diagram, and waveform provide complementary information about the implementation.
8. **Mathematical reference:** Manual calculation provides an expected value that can be compared with the simulated output.

## 14. Learning Outcomes

Through this assignment, the following concepts and practical skills are introduced:

- Understanding the purpose of pipeline stages in digital hardware.
- Writing a basic TL-Verilog design using Makerchip.
- Describing arithmetic operations using hardware signals.
- Deriving operands from a student ID according to assignment requirements.
- Organizing a computation using multiple pipeline stages.
- Using intermediate signals to connect different stages of a computation.
- Understanding the role of valid-control signals.
- Interpreting a pipeline architecture diagram.
- Inspecting simulation waveforms and signal transitions.
- Comparing a mathematical reference calculation with simulation evidence.
- Maintaining clear and structured technical documentation in a GitHub repository.

## 15. Conclusion

This assignment presents the design of a student-ID-based pipelined arithmetic circuit using TL-Verilog in the Makerchip environment.

The arithmetic expression is divided into two stages to demonstrate the organization of sequential processing. The first stage calculates the sum of the first two operands, while the second stage uses the intermediate result to perform multiplication and the final addition. The implementation also includes valid-control signal assignments and simulation-control statements.

For student ID 24014, the expected arithmetic result obtained through manual calculation is **347**. The source-code listing, pipeline architecture diagram, and simulation waveform provide supporting material for examining the implementation and its behaviour.

Overall, the assignment provides practical exposure to TL-Verilog syntax, pipeline-stage organization, arithmetic hardware description, signal handling, and simulation-based design inspection.

## 16. Repository Structure

The assignment is organized under the Week 2 directory of the RISC-V Design Workshop repository.

```text
RISC-V_DESIGN_WORKSHOP/
└── Week2/
    └── Assignment-02/
        ├── README.md
        └── assignment_02.tlv
```

The assignment explanation, complete TL-Verilog code listing, pipeline architecture diagram, and waveform evidence are maintained in the same README file. This keeps the submission easy to navigate and allows the implementation and its supporting evidence to be reviewed in one place.

## 17. References

- Makerchip: https://makerchip.com/
- TL-Verilog: https://www.tl-x.org/
- RISC-V Design Workshop Repository: https://github.com/Pavani1-2/RISC-V_DESIGN_WORKSHOP

---

**End of Assignment 02**
