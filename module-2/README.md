<div align="center">

# RISC-V ABI Lab

**C to Assembly and Execution on a PicoRV32 CPU**

</div>

---

This repository documents a hands-on lab on the **RISC-V Application Binary Interface (ABI)**. A C program calls a function written in **RISC-V assembly**. The program is compiled with the RISC-V GNU toolchain, simulated with **Spike**, inspected with **objdump**, and finally run on a **PicoRV32 CPU** simulated in **Verilog** using Icarus Verilog.

## Contents

| Part | Sections |
|---|---|
| Basics | [1. Objective](#1-objective) · [2. Tools](#2-tools-and-environment) |
| Theory | [3. ABI](#3-what-is-an-abi) · [4. Registers](#4-risc-v-registers-and-abi-names) · [5. Instruction Formats](#5-instruction-formats) |
| Labs | [6. Assembly](#6-lab-1-rewrite-a-c-function-in-assembly) · [7. Spike](#7-lab-2-compile-and-run-with-spike) · [8. objdump](#8-lab-3-disassemble-with-objdump) · [9. PicoRV32](#9-lab-4-run-the-c-program-on-picorv32) |
| Wrap-up | [10. Results](#10-results) · [11. Troubleshooting](#11-troubleshooting) · [12. Structure](#12-repository-structure) · [13. Conclusion](#13-conclusion) · [14. References](#14-references) |

---

## 1. Objective

- Understand the role of the **ABI** between software and hardware.
- Learn the RISC-V register set (`x0`–`x31`) and its ABI names.
- Write a function in **RISC-V assembly** that is called from a **C program**.
- Compile, run and verify the program using **Spike**.
- Build a firmware hex file and execute it on a **PicoRV32** core using a Verilog testbench.

## 2. Tools and Environment

| Tool | Purpose |
|------|---------|
| Ubuntu (VirtualBox VM) | Development environment |
| `riscv64-unknown-elf-gcc` | Compile C and assembly for RISC-V |
| `riscv64-unknown-elf-objdump` | Disassemble the generated object file |
| `spike` + `pk` | RISC-V ISA simulator and proxy kernel |
| `iverilog` / `vvp` | Compile and simulate the Verilog design |
| PicoRV32 (`picorv32.v`) | Small RISC-V CPU core written in Verilog |
| `vim` / Leafpad | Text editors |

Lab files are cloned from:

```bash
git clone https://github.com/kunalg123/riscv_workshop_collaterals.git
cd riscv_workshop_collaterals/labs
ls -ltr
```

<img width="1383" height="886" alt="Screenshot 2026-12-13 192601" src="https://github.com/user-attachments/assets/5b036d50-3792-4ad7-b15d-8fb82ae46f8a" />

<img width="1390" height="852" alt="Screenshot 2026-12-13 191317" src="https://github.com/user-attachments/assets/2120fae1-b060-443d-8c06-2881838ab3b2" />

---

## 3. What is an ABI?

The ABI is the interface between a compiled **program** and the **hardware/OS**. It defines:

- how functions receive arguments and return values,
- which registers are preserved across calls,
- the stack layout and calling convention,
- how system calls are made.

### ISA, API and ABI

| Term | What it defines | Example |
|---|---|---|
| **ISA** | Instructions and registers the processor provides | RV64I |
| **API** | Functions a programmer calls in source code | `printf()` |
| **ABI** | How compiled code interacts at the binary level | `lp64`, `ilp32` |

Because C code and assembly code follow the same ABI, they can be compiled separately and linked into one program.

### Data Models

| ABI | `int` | `long` | Pointer | Used in |
|---|---|---|---|---|
| `ilp32` | 32 bits | 32 bits | 32 bits | PicoRV32 lab |
| `lp64` | 32 bits | 64 bits | 64 bits | Spike lab |

<img width="1825" height="1065" alt="Screenshot 2026-12-13 230547" src="https://github.com/user-attachments/assets/20f4649d-6101-473c-acdc-06dafd4447fc" />

### Software-to-Hardware Layers

Application program → Standard libraries → Operating system (system calls) → ISA (RISC-V, ARM, x86) → Hardware (RTL)

<img width="1247" height="692" alt="Screenshot 2026-12-13 230647" src="https://github.com/user-attachments/assets/e0231a1d-5811-4d71-978b-b8e289c21aad" />

---

## 4. RISC-V Registers and ABI Names

RISC-V has **32 integer registers** (`x0`–`x31`). The register width (XLEN) is **32 bits for RV32** and **64 bits for RV64**. Five bits are enough to encode a register number (2^5 = 32).

| Register | ABI Name | Usage | Saver |
|----------|----------|-------|-------|
| x0 | zero | Hard-wired zero | - |
| x1 | ra | Return address | Caller |
| x2 | sp | Stack pointer | Callee |
| x3 | gp | Global pointer | - |
| x4 | tp | Thread pointer | - |
| x5–x7 | t0–t2 | Temporaries | Caller |
| x8 | s0/fp | Saved register / frame pointer | Callee |
| x9 | s1 | Saved register | Callee |
| x10–x11 | a0–a1 | Arguments / return values | Caller |
| x12–x17 | a2–a7 | Arguments | Caller |
| x18–x27 | s2–s11 | Saved registers | Callee |
| x28–x31 | t3–t6 | Temporaries | Caller |

### Caller-saved and Callee-saved

- **Caller-saved** registers may be overwritten by the called function. The caller saves them first if it still needs the values.
- **Callee-saved** registers must hold the same values on return. A function that uses them saves them on the stack and restores them.

### Stack and Calling Convention

The stack grows toward lower addresses, and `sp` stays 16-byte aligned in the standard ABIs. The first arguments go in `a0`–`a7`, and the result comes back in `a0`. A call (`jal`) stores the return address in `ra`, and `ret` jumps back to it.

<img width="1860" height="1078" alt="Screenshot 2026-12-13 231116" src="https://github.com/user-attachments/assets/9f5d5048-8c4f-4de7-9f32-bf2f823b97d7" />

<img width="1102" height="721" alt="Screenshot 2026-12-13 230730" src="https://github.com/user-attachments/assets/f5603e08-77ee-45f7-b2e8-68a54b5fc647" />

---

## 5. Instruction Formats

Base RV32I/RV64I instructions are 32 bits long. The fields are placed so that register numbers stay in the same positions, which keeps decoding simple.

| Format | Used for | Fields |
|---|---|---|
| R-type | Register arithmetic (`add`) | `funct7 \| rs2 \| rs1 \| funct3 \| rd \| opcode` |
| I-type | Immediates and loads (`addi`, `ld`) | `imm[11:0] \| rs1 \| funct3 \| rd \| opcode` |
| S-type | Stores (`sd`) | `imm[11:5] \| rs2 \| rs1 \| funct3 \| imm[4:0] \| opcode` |
| B-type | Conditional branches (`blt`) | S-type layout with a rearranged branch offset |
| U-type | Upper immediates (`lui`) | `imm[31:12] \| rd \| opcode` |
| J-type | Jumps (`jal`) | `imm (rearranged) \| rd \| opcode` |

Example from the lab (64-bit):

```asm
ld   x8, 16(x23)   # load doubleword: x8 = Mem[x23 + 16]
add  x8, x24, x8   # x8 = x24 + x8
sd   x8, 8(x23)    # store doubleword: Mem[x23 + 8] = x8
```

<img width="1813" height="1076" alt="Screenshot 2026-12-13 230923" src="https://github.com/user-attachments/assets/80f23984-44fa-4f14-8a8d-5cd938c84720" />

<img width="1731" height="1071" alt="Screenshot 2026-12-13 230812" src="https://github.com/user-attachments/assets/9d2e6ccb-6c42-4a35-b45b-efc83e0f631b" />

---

## 6. Lab 1: Rewrite a C Function in Assembly

**Goal:** the C `main()` passes arguments in `a0` and `a1` to an assembly routine, which returns the result in `a0`.

<img width="992" height="597" alt="Screenshot 2026-12-13 231219" src="https://github.com/user-attachments/assets/65c4cc1e-a86a-4596-81fe-554a2ed4e2a4" />

### 6.1 C Program: `1to9_custom.c`

```c
#include <stdio.h>

extern int load(int x, int y);

int main() {
    int result = 0;
    int count = 9;
    result = load(0x0, count + 1);
    printf("Sum of number from 1 to %d is %d\n", count, result);
}
```

The `extern` keyword tells the compiler that `load` is defined in another file. The linker connects the call to the assembly label.

<img width="1406" height="860" alt="Screenshot 2026-12-13 190811" src="https://github.com/user-attachments/assets/8f5d17a3-9911-4e54-a06a-c353ec842a26" />

### 6.2 Assembly Program: `load.s`

```asm
.section .text
.global load
.type load, @function

load:
    add  a4, a0, zero   # Initialize sum register a4 with 0x0
    add  a2, a0, a1     # Store count of 10 in register a2 (a1 holds 0xa from main)
    add  a3, a0, zero   # Initialize intermediate sum register a3 with 0
loop:
    add  a4, a3, a4     # Incremental addition
    addi a3, a3, 1      # Increment intermediate register by 1
    blt  a3, a2, loop   # If a3 < a2, branch to label named <loop>
    add  a0, a4, zero   # Store final result in a0 so main can read it
    ret
```

`.global` makes the label visible to the linker, and `.type` marks it as a function.

<img width="1365" height="855" alt="Screenshot 2026-12-13 191114" src="https://github.com/user-attachments/assets/23f412cc-2f37-415a-ad5d-6df918db61a0" />

### 6.3 Algorithm

```mermaid
flowchart TD
    A([Start: a0 = 0, a1 = 10]) --> B[a4 = 0, a3 = 0, a2 = 10]
    B --> C[a4 = a3 + a4]
    C --> D[a3 = a3 + 1]
    D --> E{a3 < a2?}
    E -- Yes --> C
    E -- No --> F[a0 = a4]
    F --> G([Return])
```

<img width="1636" height="1073" alt="Screenshot 2026-12-13 231235" src="https://github.com/user-attachments/assets/cd223ded-0b8e-47d1-9886-2ac41e12a025" />

---

## 7. Lab 2: Compile and Run with Spike

**Theory:** Spike is the RISC-V ISA simulator. It models what each instruction does, not the hardware timing. The proxy kernel `pk` handles system calls such as the output from `printf`.

```bash
riscv64-unknown-elf-gcc -Ofast -mabi=lp64 -march=rv64i -o 1to9_custom.o 1to9_custom.c load.s
spike pk 1to9_custom.o
```

**Expected output:**

```
bbl loader
Sum of number from 1 to 9 is 45
```

<img width="1361" height="787" alt="Screenshot 2026-12-13 192013" src="https://github.com/user-attachments/assets/ff4185a4-5082-47c4-9d5c-41934ce51cc5" />

---

## 8. Lab 3: Disassemble with objdump

**Theory:** disassembly turns machine code back into readable assembly, so you can check what the compiler and assembler produced.

```bash
riscv64-unknown-elf-objdump -d 1to9_custom.o | less
```

This shows the machine code of `main`, `register_fini`, `_start` and the custom `load` routine, with instructions such as `addi`, `li`, `sd`, `jal`, `ld` and `ret`.

---

## 9. Lab 4: Run the C Program on PicoRV32

**Idea:** run the compiled program on a RISC-V CPU written in **Verilog**. The memory holds the **hex-format** firmware, and the display shows *"Sum of number from 1 to n is ___"*.

### 9.1 Files in the `labs` Directory

`picorv32.v`, `testbench.v`, `rv32im.sh`, `start.S`, `riscv.ld`, `syscalls.c`, `load.S`, `hex8tohex32.py`, `1to9_custom.c`

| File | Role |
|---|---|
| `start.S` | Start-up code that runs before `main` |
| `riscv.ld` | Linker script that sets the memory layout |
| `syscalls.c` | Minimal system call support, since there is no OS |
| `hex8tohex32.py` | Converts byte-wide hex into 32-bit words |

### 9.2 PicoRV32 Core

PicoRV32 is a small, size-optimized RISC-V CPU core written in Verilog by Claire Wolf. It can be configured as RV32E, RV32I, RV32IC, RV32IM or RV32IMC.

<img width="1417" height="887" alt="Screenshot 2026-12-13 193857" src="https://github.com/user-attachments/assets/afea375f-2cae-49de-a7b9-42ab2b37a241" />

### 9.3 Testbench

A testbench is simulation-only code that drives the design and observes it. Here it generates the clock and reset, instantiates `picorv32`, and loads the firmware with `$readmemh`:

```verilog
reg [31:0] memory [0:MEM_SIZE/4-1];
initial $readmemh("firmware32.hex", memory);
```

<img width="1402" height="863" alt="Screenshot 2026-12-13 192736" src="https://github.com/user-attachments/assets/36ee5300-7622-4473-87c0-cf23642c308a" />

### 9.4 Build and Run

The script compiles the C and assembly for **RV32IM**, links them into an ELF file, converts it to hex and simulates it.

```bash
chmod 777 rv32im.sh
./rv32im.sh
```

Main steps inside `rv32im.sh`:

```bash
riscv64-unknown-elf-gcc -c -mabi=ilp32 -march=rv32im -o 1to9_custom.o 1to9_custom.c
riscv64-unknown-elf-gcc -c -mabi=ilp32 -march=rv32im -o load.o load.S
riscv64-unknown-elf-gcc -mabi=ilp32 -march=rv32im -Wl,--gc-sections -o firmware.elf load.o 1to9_custom.o syscalls.o -T riscv.ld -lstdc++
riscv64-unknown-elf-objcopy -O verilog firmware.elf firmware.tmp
python3 hex8tohex32.py firmware.hex > firmware32.hex
iverilog -o testbench.vvp testbench.v picorv32.v
vvp -N testbench.vvp
```

<img width="1347" height="832" alt="Screenshot 2026-12-13 192858" src="https://github.com/user-attachments/assets/2934eb85-65c2-4243-b8fb-38c0d0f81d2e" />

<img width="1358" height="842" alt="Screenshot 2026-12-13 193950" src="https://github.com/user-attachments/assets/e5b39819-423f-4e2d-8964-c3615f172909" />

### 9.5 Firmware Hex File

<img width="1346" height="846" alt="Screenshot 2026-12-13 193732" src="https://github.com/user-attachments/assets/ec156119-37c2-40d6-98a8-101a73b3d88c" />

---

## 10. Results

| Test | Output |
|------|--------|
| Spike (RV64) | `Sum of number from 1 to 9 is 45` |
| PicoRV32 (count = 2) | `Sum of number from 1 to 2 is 3` |
| PicoRV32 (count = 3) | `Sum of number from 1 to 3 is 6` |
| PicoRV32 (count = 9) | `Sum of number from 1 to 9 is 45` |

The simulation ends with a `TRAP`, which is the expected termination of the PicoRV32 testbench.

<img width="1917" height="1016" alt="Screenshot 2026-12-15 200420" src="https://github.com/user-attachments/assets/edd01bd8-6f64-43f3-bd6d-201d6ebabd80" />

---

## 11. Troubleshooting

| Problem | Cause | Fix |
|---------|-------|-----|
| `1to9_custom: No such file or directory` | Wrong output file name used | Use `-o 1to9_custom.o` |
| `Error: illegal operands "add a4,a0,zero//Initialize..."` | Long comment wrapped onto a new line in `load.s` | Keep each comment on one line, or use `#` comments |
| `Warning: end of file not at end of a line; newline inserted` | No newline at end of `load.s` | Run `echo >> load.s` |
| Wrong sum printed | Changed `count` but forgot `count + 1` as the loop bound | Pass `count + 1` to `load()` |

---

## 12. Repository Structure

```
.
├── README.md
├── images/                 # fig01.png ... fig31.png
├── labs/
│   ├── 1to9_custom.c
│   ├── load.s
│   ├── testbench.v
│   ├── picorv32.v
│   ├── rv32im.sh
│   ├── start.S
│   ├── riscv.ld
│   ├── syscalls.c
│   └── hex8tohex32.py
└── docs/
```

## 13. Conclusion

This lab shows the full flow from a C program to execution on a RISC-V CPU:

1. Learned how the ABI defines registers, calling convention and the hardware/software boundary.
2. Wrote an assembly function using the ABI registers.
3. Verified the program on **Spike**.
4. Inspected the generated machine code with **objdump**.
5. Converted the program into a hex file and ran it on **PicoRV32** with a Verilog testbench.

## 14. References

- RISC-V Instruction Set Manual: https://riscv.org/technical/specifications/
- RISC-V ABI Specification: https://github.com/riscv-non-isa/riscv-elf-psabi-doc
- PicoRV32: https://github.com/YosysHQ/picorv32
- Workshop collaterals: https://github.com/kunalg123/riscv_workshop_collaterals
- Spike simulator: https://github.com/riscv-software-src/riscv-isa-sim

---

## Author

**G PAVANI**
B.Tech ECE
