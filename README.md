# Simple CPU

## About

A simple processor that supports sequence summation.

- The PC is 4 bits wide, with an initial value of 0.
- The GPR file contains 4 registers, each 8 bits wide.
- The processor supports the following 4 instructions.

Simulation is performed with **Verilator**, which compiles the RTL into a high-performance C++ model for cycle-accurate testing.

## sISA

```text
 7 6  5 4   3 2   1 0
+----+----+-----+-----+
| 00 | rd | rs1 | rs2 | R[rd]=R[rs1]+R[rs2]       # add指令, 寄存器相加
+----+----+-----+-----+
| 01 |   0000   | rs2 | output R[rs2] & trap      # out指令, CPU输出R[rs2]并立即自陷
+----+----+-----+-----+
| 10 | rd |    imm    | R[rd]=imm                 # li指令, 装入立即数, 高位补0
+----+----+-----+-----+
| 11 |   addr   | rs2 | if (R[0]!=R[rs2]) PC=addr # bner0指令, 若不等于R[0]则跳转
+----+----------+-----+
```

## Programs for Testing

Implement a 16×8-bit ROM. The ROM stores the following fixed programs:

### Program 1: Compute 1 + 2 + ... + 10

```assembly
# Compute 1 + 2 + ... + 10
li   10   r0        # r0 stores 10 as the termination flag
li   1    r1        # r1 stores 1 as the step size
li   0    r2        # r2 starts from 0 as the initial value
add  r2   r2   r1   # r2 = r2 + 1
add  r3   r3   r2   # r3 = r3 + r2
bner0     3    r2   # if r2 != r0 (10), jump back to 'add r2 r2 r1'
out            r3   # output r3

# Binary
10001010 10010001 10100000 00101001
00111110 11001110 01000011 00000000

# Hex
0x8A, 0x91, 0xA0, 0x29,
0x3E, 0xCE, 0x43, 0x00,
```

### Program 2: Compute 1 + 3 + ... + 9

```assembly
# Compute 1 + 3 + ... + 9
li   11   r0        # r0 stores 11 as the termination flag
li   2    r1        # r1 stores 2 as the step size
li   1    r2        # r2 starts from 1 as the initial value
add  r3   r3   r2   # r3 = r3 + r2
add  r2   r2   r1   # r2 = r2 + 2
bner0     3    r2   # if r2 != r0 (11), jump back to 'add r2 r2 r1'
out            r3   # output r3

# Binary
10001011 10010010 10100001 00111110
00101001 11001110 01000011 00000000

# Hex
0x8B, 0x92, 0xA1, 0x3E,
0x29, 0xCE, 0x43, 0x00,
```

## NVBoard Support

This project supports [NVBoard](https://github.com/NJU-ProjectN/nvboard), using the onboard 7-segment displays to show the final computation result of the program executed by the processor.

## STA

For more information, see[OSCPU/yosys-sta](https://github.com/OSCPU/yosys-sta).

```bash
# environment variable YOSYS_STA_HOME must be set
export YOSYS_STA_HOME=/path/to/yosys-sta
```

## Project Structure

```bash
.
├── constr
│   └── top.nxdc      # Board constraint file for NVboard.
├── csrc
│   ├── filelist.mk  
│   ├── include
│   │   └── macro.h   # Common macros used by the C simulation environment.
│   ├── rom.cpp       # ROM implementation (DPI-C), provides instruction fetch for the CPU.
│   ├── sim_main.cpp  # Verilator simulation entry point.
│   └── trap.cpp      # Trap handler for terminating or observing program execution.
├── Makefile          # Rules for build and simulation
├── sta.mk            # Rules for STA based on yosys-sta
├── README.md
└── vsrc
    ├── core
    │   ├── ALU.v            # Arithmetic Logic Unit (supports addition).
    │   ├── EXU.v            # Execution Unit: performs operations based on decoded ISA.
    │   ├── IDU.v            # Instruction Decode Unit.
    │   ├── IFU.v            # Instruction Fetch Unit (ROM interface).
    │   ├── RegisterFile.v   # 4×8-bit General-Purpose Register File.
    │   ├── sCPU.v           # Top-level simple CPU implementation.
    │   └── WBU.v            # WriteBack Unit: writes results to GPR and updates PC.
    ├── device
    │   ├── bin2bcd.v        # Converts binary to BCD for display.
    │   ├── data_display.v   # Drives the 7-segment display using BCD digits.
    │   └── seg.v            # Segment decoder for 7-segment displays.
    ├── filelist.mk
    └── top.v                # Top module connecting sCPU with display devices.
```

## Build and Run

```bash
# Simulation (NVBoard support)
make sim

# Simulation with wave display
make wave

# STA based on yosys-sta
make sta
```


> [!NOTE]
>
> For more information, see [E5 从RTL代码到可流片版图 | 官方文档](https://ysyx.oscc.cc/docs/2407/e/5.html#用rtl实现简单处理器).
