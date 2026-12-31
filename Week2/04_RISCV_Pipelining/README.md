<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/c1ce1f13-4776-448c-a308-0a116a359efb" />

# RISC-V Architecture, Pipelining and Re-pipelining

**Workshop:** RISC-V Design Workshop  
**Week:** 02  
**Platform:** Makerchip  
**HDL:** TL-Verilog

## 1. Introduction

RISC-V is an open-standard Instruction Set Architecture (ISA) based on Reduced Instruction Set Computer principles. An ISA defines the instructions and programmer-visible behaviour supported by a processor. RISC-V is modular and can be implemented in processors ranging from small embedded cores to more capable application processors.

Pipelining is a processor implementation technique that divides instruction processing into stages. Multiple instructions can occupy different stages at the same time, increasing the rate at which instructions can be completed once the pipeline is operating steadily.

This document introduces RISC-V architecture and its main components, pipeline stages, pipeline hazards and re-pipelining.

## 2. Aim

To study the main components of a RISC-V processor and understand pipelined execution, pipeline hazards and re-pipelining through architecture diagrams, theoretical explanation and TL-Verilog simulation evidence.

## 3. RISC-V Architecture

### 3.1 What is an ISA?

An Instruction Set Architecture defines the instructions available to software and the behaviour that processor hardware must provide. It specifies items such as instruction formats, registers, data types and memory access behaviour.

RISC-V is an open standard. Its base instruction sets can be extended with optional standard extensions to support additional operations.

### 3.2 Major Processor Components

**Program Counter (PC):** Holds the address used to identify the instruction to be fetched. The PC is updated according to sequential execution or control-flow instructions.

**Instruction Memory:** Supplies the instruction identified by the fetch address.

**Instruction Decoder / Control Unit:** Interprets the instruction fields and generates control information for the datapath.

**Register File:** Stores general-purpose registers used as instruction operands and destinations.

**Immediate Generator:** Extracts and forms immediate values encoded in an instruction.

**Arithmetic Logic Unit (ALU):** Performs arithmetic and logical operations required by instructions.

**Data Memory Interface:** Supports loads and stores for instructions that access memory.

**Multiplexers:** Select between alternative data sources, such as register operands, immediate values, ALU inputs or write-back data.

**Pipeline Registers:** In a pipelined implementation, hold data and control information between stages.

### 3.3 Conceptual Processor Datapath

```mermaid
flowchart LR
 PC[Program Counter] --> IM[Instruction Memory]
 IM --> DEC[Instruction Decode and Control]
 DEC --> RF[Register File]
 DEC --> IMM[Immediate Generator]
 RF --> ALU[Arithmetic Logic Unit]
 IMM --> ALU
 ALU --> DM[Data Memory]
 ALU --> WB[Write-back Selection]
 DM --> WB
 WB --> RF
 PC -. next address .-> PC
```

This is a conceptual datapath illustration. The exact structure and connections depend on the processor implementation.

## 4. Instruction Execution Stages

A common educational five-stage pipeline is described using the following stages:

| Stage | Name | Main function |
|---|---|---|
| IF | Instruction Fetch | Obtain the instruction |
| ID | Instruction Decode | Decode instruction and read operands |
| EX | Execute | Perform ALU operation or address calculation |
| MEM | Memory Access | Access data memory when required |
| WB | Write Back | Write a result to the register file when required |

Not every instruction uses every stage in the same way. For example, an arithmetic instruction may not need a data-memory operation.

## 5. Pipelining

### 5.1 Definition

Pipelining divides a processing task into stages separated by storage elements. Each stage performs part of the overall work. While one instruction is in a later stage, another can be in an earlier stage.

### 5.2 Five-Stage Pipeline Block Diagram

```mermaid
flowchart LR
 IF[IF: Fetch] --> R1[IF/ID]
 R1 --> ID[ID: Decode]
 ID --> R2[ID/EX]
 R2 --> EX[EX: Execute]
 EX --> R3[EX/MEM]
 R3 --> MEM[MEM: Memory]
 MEM --> R4[MEM/WB]
 R4 --> WB[WB: Write back]
```

### 5.3 Pipeline Working

1. IF obtains an instruction from instruction memory.
2. ID interprets the instruction and obtains required operands.
3. EX performs the required arithmetic, logic or address calculation.
4. MEM performs a data-memory operation when the instruction requires it.
5. WB writes the result to the destination register when required.

Pipeline registers carry the relevant data and control information between stages. The pipeline can process different instructions in different stages during the same clock period.

### 5.4 Pipeline Timing Illustration

```mermaid
flowchart TD
 subgraph C1["Cycle 1"]
 I1A["Instruction 1: IF"]
 end
 subgraph C2["Cycle 2"]
 I1B["Instruction 1: ID"]
 I2A["Instruction 2: IF"]
 end
 subgraph C3["Cycle 3"]
 I1C["Instruction 1: EX"]
 I2B["Instruction 2: ID"]
 I3A["Instruction 3: IF"]
 end
 subgraph C4["Cycle 4"]
 I1D["Instruction 1: MEM"]
 I2C["Instruction 2: EX"]
 I3B["Instruction 3: ID"]
 I4A["Instruction 4: IF"]
 end
 subgraph C5["Cycle 5"]
 I1E["Instruction 1: WB"]
 I2D["Instruction 2: MEM"]
 I3C["Instruction 3: EX"]
 I4B["Instruction 4: ID"]
 I5A["Instruction 5: IF"]
 end
```

This is an illustrative schedule for a simple pipeline without inserted stalls. Actual timing depends on instruction dependencies, memory behaviour and the implementation.
**waveform and diagram**

<img width="1600" height="1000" alt="image" src="https://github.com/user-attachments/assets/6df63180-2c0c-4d8b-953a-3a2522c2ed6f" />

### 5.5 Latency and Throughput

**Latency** is the time taken for an individual instruction or result to pass through the pipeline.

**Throughput** is the rate at which instructions or results are completed. Pipelining primarily aims to improve throughput. It does not necessarily reduce the latency of an individual instruction.

## 6. Pipeline Hazards and Handling

### 6.1 Definition

A pipeline hazard is a condition that prevents an instruction from proceeding in the intended pipeline stage during the expected cycle. Hazards can require stalls, forwarding, flushing or changes in resource organisation.

### 6.2 Structural Hazard

A structural hazard occurs when two or more pipeline operations need the same hardware resource at the same time, but the resource cannot serve all requests simultaneously.

**General handling approaches:**
- Provide separate resources where practical.
- Use multi-ported resources when appropriate.
- Schedule or stall an operation until the resource is available.

### 6.3 Data Hazard

A data hazard occurs when an instruction depends on a value that has not yet been made available by an earlier instruction.

A common example is a read-after-write (RAW) dependency: a later instruction reads a register whose new value is still being produced by an earlier instruction.

**General handling approaches:**
- Forwarding / bypassing: make an available result accessible to a dependent stage without waiting for normal write-back.
- Stalling: delay the dependent instruction until its required value is available.
- Compiler scheduling: where applicable, arrange independent instructions to reduce dependency delays.

### 6.4 Control Hazard

A control hazard occurs when the next instruction address depends on a branch or jump decision that has not yet been resolved.

**General handling approaches:**
- Stall until the control decision is known.
- Flush instructions fetched along an incorrect path.
- Resolve control-flow decisions earlier when supported by the design.
- Use prediction techniques in more advanced implementations.

### 6.5 Hazard Summary

| Hazard | Cause | Common response |
|---|---|---|
| Structural | Resource conflict | Resource duplication or stall |
| Data | Operand dependency | Forwarding or stall |
| Control | Branch / jump uncertainty | Stall, flush or prediction |

### 6.6 Conceptual Hazard Diagram

```mermaid
flowchart TD
 H[Pipeline hazard detected] --> T{Hazard type}
 T --> S[Structural: resource conflict]
 T --> D[Data: operand dependency]
 T --> C[Control: branch decision]
 S --> S1[Resolve resource conflict or stall]
 D --> D1[Forward result or stall]
 C --> C1[Resolve branch, flush or stall]
```

This diagram summarises general hazard categories and possible responses. It does not claim that every technique is implemented in the user's experiment.

## 7. Re-pipelining

### 7.1 Definition

Re-pipelining means modifying the boundaries or organisation of pipeline stages so that the processing work is distributed differently. It may be considered when the delay of one stage is substantially greater than the delay of other stages.

### 7.2 Why Re-pipeline?

- To balance the amount of work between stages.
- To address a stage that limits the clock period.
- To reorganise a long combinational path.
- To explore a different balance between stage count, latency and throughput.

### 7.3 Conceptual Illustration

```mermaid
flowchart LR
 subgraph OLD["Original organisation"]
 A1[Input] --> A2[Large processing stage] --> A3[Output]
 end
 subgraph NEW["Illustrative re-pipelined organisation"]
 B1[Input] --> B2[Stage 1] --> B3[Stage 2] --> B4[Stage 3] --> B5[Output]
 end
```

This is a conceptual comparison only. The actual original and modified stage boundaries must be taken from the experiment and its diagrams.

### 7.4 Design Considerations

Re-pipelining may change:
- The number of pipeline stages.
- The amount of combinational logic in each stage.
- The latency from input to output.
- The throughput and achievable clock period.
- The placement and handling of control and validity signals.

Any claimed performance improvement should be supported by measured timing or simulation evidence.

## 8. TL-Verilog Implementation

The workshop evidence for this section is available as one combined screenshot containing the TL-Verilog source code, the corresponding diagram(s) and the Makerchip waveform. Keep these three elements together in that single image rather than creating separate evidence images.

Explain the code with reference to:
- Stage declarations and stage labels.
- Input and output signals.
- Intermediate pipeline signals.
- Arithmetic or logical operations.
- Pipeline registers or stage-to-stage movement.
- Validity and control signals.
- Reset and initialisation behaviour, where present.

Do not replace the original experiment code with a generic example. Keep the source code consistent with the actual simulation evidence.

## 9. Block Diagrams and Simulation Results

### Combined Experiment Evidence

The pipeline experiment's actual evidence is arranged in one screenshot. The same image contains:

1. The TL-Verilog source code.
2. The corresponding pipeline / circuit diagram(s).
3. The Makerchip simulation waveform.


<img width="1600" height="1000" alt="WhatsApp Image 2026-12-31 at 2 04 07 PM" src="https://github.com/user-attachments/assets/7692cb9e-1cbd-4af7-9098-b3e866275b8e" />

Keep the image readable so that the code, diagram labels, signal names and waveform traces can be inspected. Do not split this evidence into three separate screenshots.

For the written result discussion, document the experiment name, input values or instruction sequence, expected behaviour, observed waveform behaviour and whether the result agrees with the theoretical explanation.

### 9.1 RISC-V Architecture Evidence

Use the architecture / component diagram included in the combined screenshot, where applicable. Explain the PC, instruction memory, decoder, register file, ALU, memory interface and write-back path shown.

### 9.2 Pipelining Evidence

Refer to the pipeline diagram and Makerchip waveform shown together in the combined screenshot. Identify the stages and explain how signals move between them.

### 9.3 Hazard Handling Evidence

If the combined screenshot includes a hazard-related diagram or simulation, identify the hazard type shown and explain the observed handling. If no hazard simulation was performed, retain the theory section and do not claim a simulated result.

### 9.4 Re-pipelining Evidence

If the combined screenshot includes the original and modified pipeline diagrams or related timing evidence, explain the differences visible in the experiment. Do not claim performance improvements unless they are supported by the actual evidence.

## 10. Learning Outcomes

After completing these topics, the learner should be able to:

- Explain the purpose of an Instruction Set Architecture.
- Identify the main components of a RISC-V processor.
- Describe the basic instruction execution stages.
- Explain the five-stage pipeline model.
- Distinguish latency from throughput.
- Identify structural, data and control hazards.
- Describe forwarding, stalling and flushing at a conceptual level.
- Explain the purpose of re-pipelining.
- Interpret pipeline diagrams and simulation waveforms.
- Document the actual behaviour of a TL-Verilog pipeline design.

## 11. Conclusion

RISC-V architecture provides the instruction-set foundation for processor design, while the processor datapath contains components that fetch, decode and execute instructions. Pipelining organises instruction processing into stages so that multiple instructions can be in progress at once. Structural, data and control hazards can interrupt the intended flow and require appropriate handling. Re-pipelining changes stage organisation to explore a different balance of processing delay, latency and throughput. Architecture diagrams, TL-Verilog source code and actual simulation evidence together provide a practical understanding of these concepts.

## 12. References

1. RISC-V International: https://riscv.org/
2. Makerchip: https://makerchip.com/
3. TL-Verilog resources: https://www.tl-x.org/
4. Computer Organization and Design: The Hardware/Software Interface, RISC-V Edition, Morgan Kaufmann.
