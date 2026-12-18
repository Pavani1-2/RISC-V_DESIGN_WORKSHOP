<div align="center">

# RISC-V Architecture and Instruction Set Simulation

**From C code to RISC-V assembly, simulated on Spike**

`RV64I` · `RV64M` · `ABI` · `GCC Toolchain` · `Spike`

</div>

---

> [!NOTE]
> Welcome to my RISC-V learning journey. In this session, I explored the fundamentals of RISC-V architecture, the instruction set architecture (ISA), compiler operations, and the software-to-hardware execution flow.

**Objective:** to understand how C programs are converted into RISC-V assembly instructions, how a RISC-V processor executes them, and how simulation tools (Spike) are used to verify program execution.

**Also explored:** RV64I base integer instructions, the RV64M multiplication extension, pseudo instructions, number representation, memory allocation, the stack pointer, and the Application Binary Interface (ABI).

## Contents

| Part | Topics |
|---|---|
| **A. Foundations** | [1. Introduction](#1-introduction-to-risc-v-architecture) · [2. Execution Flow](#2-software-and-hardware-execution-flow) · [3. Toolchain](#3-risc-v-compiler-and-toolchain) |
| **B. Instructions** | [4. Instruction Sets](#4-understanding-risc-v-instruction-sets) · [5. RV64I](#5-rv64i-base-integer-instructions) · [6. RV64M](#6-rv64m-multiplication-extension) · [7. Pseudo Instructions](#7-pseudo-instructions) |
| **C. Data and Memory** | [8. Number Systems](#8-integer-representation-and-number-systems) · [9. Signed and Unsigned](#9-signed-and-unsigned-numbers) · [10. Stack Pointer](#10-memory-allocation-and-stack-pointer) · [11. ABI](#11-application-binary-interface-abi) |
| **D. Hands-on** | [12. Compile and Simulate](#12-compiling-and-simulating-programs) · [13. Lab](#13-lab-highest-and-lowest-representable-numbers) |
| **E. Wrap-up** | [14. Results](#14-results) · [15. Summary](#15-summary) |

---

# Part A: Foundations

## 1. Introduction to RISC-V Architecture

RISC-V is an open-standard Instruction Set Architecture (ISA) based on Reduced Instruction Set Computer (RISC) principles. It defines the instructions that a processor can understand and execute.

| Key Features |
|---|
| Open and extensible ISA |
| Simple and modular instruction design |
| Support for different processor widths (32, 64, 128 bit) |
| Base instruction sets with optional extensions |
| Suitable for embedded systems, processors, and hardware development |

### Architecture and Implementation

RISC-V defines the instruction set, while hardware implementations execute those instructions. The session introduced the relationship between:

| Layer | Meaning |
|---|---|
| RISC-V Architecture | The ISA |
| Implementation | e.g., the PicoRV32 CPU core written in Verilog RTL |
| Physical design | Chip layout (generated with the qflow flow) |

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1917" height="1078" alt="Screenshot 2026-12-12 122725" src="https://github.com/user-attachments/assets/ee855d04-8b5e-46ec-b18a-672868272c87" />
</details>

## 2. Software and Hardware Execution Flow

A software application communicates with hardware through several stages:

```mermaid
flowchart LR
    A[Application written in C] --> B[Compiler: C to assembly]
    B --> C[Assembler: assembly to machine code]
    C --> D[Processor executes machine code]
    D --> E[Hardware performs the operations]
```

| Component | Role |
|---|---|
| **Application Software** | Programs written by users (e.g., a stopwatch app) |
| **System Software** | The operating system (Windows, Linux, macOS) that handles I/O operations, allocates memory, and performs low-level system functions |
| **Compiler** | Converts high-level code into assembly instructions |
| **Assembler** | Converts assembly instructions into machine code |
| **Hardware** | Executes machine instructions |

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1882" height="1051" alt="Screenshot 2026-12-12 123039" src="https://github.com/user-attachments/assets/360942cf-0326-4daf-b17e-4f085077f190" />
</details>

The assembler output (for example `add x6, x10, x6`) becomes a binary pattern that is understood by RTL hardware, synthesized into a netlist, and finally implemented as a physical chip layout.

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1907" height="1075" alt="Screenshot 2026-12-12 123246" src="https://github.com/user-attachments/assets/20429b34-5856-422c-b95b-569429b57cef" />
</details>

## 3. RISC-V Compiler and Toolchain

A compiler toolchain is a collection of tools used to convert source code into executable machine instructions.

| Tool | Command / Name |
|---|---|
| GCC compiler | `riscv64-unknown-elf-gcc` |
| Assembler | Part of the toolchain |
| Linker | Part of the toolchain |
| Object file utilities | `riscv64-unknown-elf-objdump` |
| Simulator | Spike (with the proxy kernel `pk`) |

**Compilation flow**

```
C Program → Compiler → Assembly Code → Machine Code → Simulation
```

The session involved compiling C programs with the RISC-V toolchain and examining the generated assembly and execution output (see [Section 12](#12-compiling-and-simulating-programs) for the screenshots).

---

# Part B: Instructions

## 4. Understanding RISC-V Instruction Sets

RISC-V supports a base instruction set and optional extensions.

| Instruction Set | Description |
|---|---|
| RV64I | Base 64-bit integer instruction set |
| RV64M | Integer multiplication and division extension |
| Pseudo Instructions | Simplified assembly mnemonics |
| Floating-Point (F/D) | Single and double precision floating-point operations |

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1705" height="1078" alt="Screenshot 2026-12-12 130045" src="https://github.com/user-attachments/assets/f7b4c4e0-2213-4efb-af2d-1852ce2b43f2" />
</details>

## 5. RV64I Base Integer Instructions

RV64I is the base integer instruction set for 64-bit RISC-V processors.

| Supported Operations |
|---|
| Integer addition and subtraction |
| Logical operations |
| Shift operations |
| Load and store operations |
| Branch and jump operations |

> [!IMPORTANT]
> RV64I has 32 general-purpose integer registers, `x0` to `x31`, each 64 bits wide. `x0` is hardwired to zero.

The disassembly below (from `riscv64-unknown-elf-objdump -d`) shows typical RV64I instructions such as `lui`, `addi`, `sd`, `ld`, `auipc`, `jalr`, and `ret`.

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1845" height="1061" alt="Screenshot 2026-12-12 125830" src="https://github.com/user-attachments/assets/95fe9fba-ac76-4ddf-a9f0-769240fb3492" />
<img width="1388" height="737" alt="Screenshot 2026-12-12 130140" src="https://github.com/user-attachments/assets/d331adc6-e131-4c6f-a434-8b7af788c280" />
</details>

## 6. RV64M Multiplication Extension

RV64M is an optional extension that adds multiplication and division instructions to the base integer instruction set.

| Instruction | Description |
|---|---|
| `MUL` | Multiplication (lower 64 bits) |
| `MULH` | Signed high-half multiplication |
| `MULHU` | Unsigned high-half multiplication |
| `MULHSU` | Signed × unsigned high-half multiplication |
| `DIV` / `DIVU` | Signed / unsigned division |
| `REM` / `REMU` | Signed / unsigned remainder |
| `MULW`, `DIVW`, `DIVUW`, `REMW`, `REMUW` | 32-bit (word) variants operating on the lower 32 bits |

In the compiled program below, `mulw` and `divw` appear when the C code multiplies and divides `int` values.

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1795" height="1071" alt="Screenshot 2026-12-12 130334" src="https://github.com/user-attachments/assets/074eff3f-176c-4eb7-a78b-cff858fe9c66" />
</details>

## 7. Pseudo Instructions

Pseudo instructions are simplified assembly mnemonics provided by the assembler. They improve readability and are translated into real RISC-V instructions.

| Pseudo Instruction | Expands To |
|---|---|
| `li a0, 10` | `addi a0, x0, 10` |
| `mv a0, s0` | `addi a0, s0, 0` |
| `ret` | `jalr x0, 0(ra)` |
| `nop` | `addi x0, x0, 0` |

> [!TIP]
> `mv`, `li`, and `ret` can be seen in the disassembly screenshots in Sections 5 and 12.

---

# Part C: Data and Memory

## 8. Integer Representation and Number Systems

Humans understand decimal, while computers understand binary (0 and 1).

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1270" height="701" alt="Screenshot 2026-12-13 230107" src="https://github.com/user-attachments/assets/0b65ec42-12ef-4253-b07c-d67264ac861f" />
</details>

### Data Sizes

| Name | Bytes | Bits |
|---|---|---|
| Byte | 1 | 8 |
| Halfword | 2 | 16 |
| Word | 4 | 32 |
| Doubleword | 8 | 64 |

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1283" height="671" alt="Screenshot 2026-12-13 230208" src="https://github.com/user-attachments/assets/b2b2b5e2-4878-4666-9bf6-c0000f5b1af2" />
</details>

### Number of Patterns

An n-bit number has 2ⁿ patterns.

| Bits | 2 | 3 | 4 | 64 |
|---|---|---|---|---|
| Patterns | 4 | 8 | 16 | 2⁶⁴ |

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1397" height="716" alt="Screenshot 2026-12-13 230320" src="https://github.com/user-attachments/assets/3c25deb9-93e0-4cb7-9a92-2bb60c78e9e7" />
<img width="1307" height="631" alt="Screenshot 2026-12-13 230334" src="https://github.com/user-attachments/assets/58b0b562-55a1-4f8e-9a51-d0357ae83900" />
</details>

### 64-bit Representation

| Type | Range |
|---|---|
| Unsigned | `0` to `2⁶⁴ − 1` (18,446,744,073,709,551,615) |
| Signed (two's complement) | `−2⁶³` to `2⁶³ − 1` |

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1317" height="727" alt="Screenshot 2026-12-13 230429" src="https://github.com/user-attachments/assets/ad140c96-acc6-4eaa-8992-5e1601cc521f" />
<img width="1270" height="420" alt="Screenshot 2026-12-13 230443" src="https://github.com/user-attachments/assets/5433749d-24c4-4ade-9410-88df414b6267" />
</details>

## 9. Signed and Unsigned Numbers

| Unsigned Numbers | Signed Numbers |
|---|---|
| Represent only zero and positive values | Represent both positive and negative values |
| All bits contribute to the magnitude | RISC-V uses two's complement |
| | MSB `0` means positive, MSB `1` means negative |

### Two's Complement

To negate a number:

1. Invert all the bits.
2. Add 1.

The MSB carries a negative weight, so a 64-bit value is:

```
(b63 × −2^63) + (b62 × 2^62) + ... + (b1 × 2^1) + (b0 × 2^0)
```

For example, −2 is all ones except the last bit (…1110):

![Two's complement weights for -2](images/17_twos_complement_weights.png)

### Limits

| Limit | Bit Pattern | Value |
|---|---|---|
| **Largest signed** | `0111…1111` | 9,223,372,036,854,775,807 (2⁶³ − 1) |
| **Smallest signed** | `1000…0000` | −9,223,372,036,854,775,808 (−2⁶³) |

<details open>
<summary>📷 Largest signed value</summary>
<br>
<img width="1323" height="688" alt="Screenshot 2026-12-13 230407" src="https://github.com/user-attachments/assets/f7ec3ffb-02b7-4a84-ac19-e503344a8bfd" />
</details>

<details open>
<summary>📷 Smallest signed value</summary>
<br>
<img width="1317" height="727" alt="Screenshot 2026-12-13 230429" src="https://github.com/user-attachments/assets/b56f4d3e-f151-421d-9381-547f9e2e520a" />
</details>

<details open>
<summary>📷 Summary of ranges for a RISC-V doubleword</summary>
<br>
<img width="1270" height="420" alt="Screenshot 2026-12-13 230443" src="https://github.com/user-attachments/assets/4d93d602-9277-44c5-a7e7-2fa22bf07b17" />
</details>

## 10. Memory Allocation and Stack Pointer

Memory allocation is the process of reserving memory for program data and execution. The stack is a memory region used to store temporary data during function execution.

### Stack Pointer

The stack pointer is held in register `sp` (`x2`).

| Use | Example |
|---|---|
| Managing function calls | |
| Storing local variables | |
| Saving and restoring registers | `sd ra, 24(sp)` and `ld ra, 24(sp)` |
| Allocating and freeing stack frames | `addi sp, sp, -32` ... `addi sp, sp, 32` |

The slide below highlights the stack-pointer operations in the assembly:

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1795" height="1071" alt="Screenshot 2026-12-12 130334" src="https://github.com/user-attachments/assets/a23b1b35-0084-45c6-b325-791662b4b254" />
</details>

Using `spike -d` (debug mode), register values such as `sp` can be inspected while stepping through instructions:

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1333" height="811" alt="Screenshot 2026-12-13 154406" src="https://github.com/user-attachments/assets/32ef5906-34f8-4998-8399-ddaaaead4223" />
</details>

## 11. Application Binary Interface (ABI)

The ABI defines the conventions used between software components and the processor. It specifies:

- Register usage
- Function calling conventions
- Argument passing
- Return values
- Stack management

### Register ABI Names

| Register | ABI Name | Role |
|---|---|---|
| x0 | zero | Hardwired zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x3 | gp | Global pointer |
| x4 | tp | Thread pointer |
| x5–x7, x28–x31 | t0–t6 | Temporaries |
| x8, x9, x18–x27 | s0–s11 | Saved registers |
| x10–x17 | a0–a7 | Arguments / return values |

When compiling, the ABI is selected with `-mabi=lp64` (64-bit `long` and pointers) together with `-march=rv64i`.

---

# Part D: Hands-on

## 12. Compiling and Simulating Programs

The practical session used the RISC-V GCC toolchain and the Spike simulator in an Ubuntu virtual machine.

### Step 1: Write a C Program

A simple program that sums the numbers from 1 to 100 (`sumton.c`) was written in a text editor.

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1915" height="1065" alt="Screenshot 2026-12-12 223414" src="https://github.com/user-attachments/assets/7ea159e9-8412-4484-9da3-ce24c3bd9616" />
<img width="1917" height="1038" alt="Screenshot 2026-12-12 223143" src="https://github.com/user-attachments/assets/70d8b22a-1faa-4df8-8539-127bde3bafc7" />
</details>

### Step 2: Compile and Run Natively

The program was first compiled with the native `gcc` and run with `./a.out`, giving a sum of 5050.

```bash
gcc sumton.c
./a.out
```

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1917" height="1078" alt="Screenshot 2026-12-12 223436" src="https://github.com/user-attachments/assets/65ee38de-565e-4f4f-b75c-da9b8ffefe8f" />
</details>

### Step 3: Compile with the RISC-V Toolchain

```bash
riscv64-unknown-elf-gcc -Ofast -mabi=lp64 -march=rv64i -o sumton.o sumton.c
```

> [!WARNING]
> A wrong flag value produces an *unrecognized command line option* error, and `-march=rv64` alone is rejected because the ISA subset must start with `e`, `i`, or `g`.

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1917" height="1021" alt="Screenshot 2026-12-13 150244" src="https://github.com/user-attachments/assets/8e54f360-1838-4ada-82da-75c3075693bf" />
</details>

### Step 4: Run on Spike

```bash
spike pk sumton.o
```

The Spike installation with the proxy kernel (`pk`) is shown below, followed by the output `sum of numbers from 1 to 100 is 5050`.

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1376" height="832" alt="Screenshot 2026-12-13 153431" src="https://github.com/user-attachments/assets/b0933bef-fcfd-49c4-99d8-75f4ae284eaa" />
<img width="1376" height="832" alt="Screenshot 2026-12-13 153431" src="https://github.com/user-attachments/assets/d252e862-e83f-49f3-aa64-06f82114015a" />
<img width="1916" height="1012" alt="Screenshot 2026-12-13 150456" src="https://github.com/user-attachments/assets/f0fc5b25-c78b-493e-9d51-50036ac5e4dc" />
<img width="1917" height="1021" alt="Screenshot 2026-12-13 151054" src="https://github.com/user-attachments/assets/41c46164-3154-4d9a-b1d9-c75a98f9afbd" />
</details>

### Step 5: Examine the Assembly

```bash
riscv64-unknown-elf-objdump -d sumton.o
```

The disassembly is shown in [Section 5](#5-rv64i-base-integer-instructions).

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1333" height="811" alt="Screenshot 2026-12-13 154406" src="https://github.com/user-attachments/assets/bed245f8-d5c4-44b1-9433-9ee90a4cce4f" />
<img width="1301" height="828" alt="Screenshot 2026-12-13 154209" src="https://github.com/user-attachments/assets/868b6b6b-53a0-4518-abe9-e5494edc2870" />
</details>

## 13. Lab: Highest and Lowest Representable Numbers

To verify the number ranges, small C programs were compiled and run on Spike.

### Unsigned Highest Value

The program computes `(unsigned long long int)(pow(2,64) - 1)` and prints it.

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1367" height="860" alt="Screenshot 2026-12-13 190044" src="https://github.com/user-attachments/assets/1c7186da-4de3-4a8e-9d50-b8bdd21dd4d1" />
</details>

Running it prints the highest unsigned value, 18446744073709551615. Changing the exponent gives smaller values (e.g., 1023 for 2¹⁰ − 1), and using a signed type prints a negative value such as −1024.

<details open>
<summary>📷 Screenshot</summary>
<br>
<img width="1351" height="812" alt="Screenshot 2026-12-13 185307" src="https://github.com/user-attachments/assets/0c33d8b8-74b6-4b21-9170-1886b2ea71a2" />
</details>

### Signed Highest and Lowest Values

The program prints the largest and smallest `long long int` values.

<details open>
<summary>📷 Screenshots</summary>
<br>
<img width="1367" height="860" alt="Screenshot 2026-12-13 190044" src="https://github.com/user-attachments/assets/af3f3554-e4a7-4e29-a843-4cc4abefa66e" />
<img width="1322" height="812" alt="Screenshot 2026-12-13 190059" src="https://github.com/user-attachments/assets/12045f6b-5f84-4ff5-84e7-6606ebffeb5b" />
</details>

---

# Part E: Wrap-up

## 14. Results

- [x] Explored the fundamentals of RISC-V architecture.
- [x] Understood the relationship between software and hardware.
- [x] Learned about the RISC-V compiler toolchain.
- [x] Studied RV64I base integer instructions.
- [x] Explored the RV64M multiplication and division extension.
- [x] Understood pseudo instructions.
- [x] Studied signed and unsigned integer representations.
- [x] Understood binary representation and two's complement.
- [x] Learned about memory allocation and stack pointer operations.
- [x] Explored the Application Binary Interface (ABI).
- [x] Compiled C programs using the RISC-V toolchain.
- [x] Examined assembly output and machine instructions.
- [x] Executed and debugged programs using the Spike simulator.
- [x] Verified the highest and lowest 64-bit values in practice.

## 15. Summary

This session provided practical exposure to RISC-V architecture and software-to-hardware execution. I gained an understanding of how high-level programs are converted into RISC-V instructions and how the processor executes them.

I also explored instruction set extensions, binary number representation, memory management, and simulation using Spike. Overall, this session strengthened my understanding of computer architecture, RISC-V instruction sets, and low-level software execution.
