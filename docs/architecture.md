# Architecture

## Overview

`rtl/rv32i_core.v` is the integration top level. It connects a five-stage in-order datapath: Instruction Fetch (IF), Instruction Decode (ID), Execute (EX), Memory Access (MEM), and Write Back (WB). Four pipeline registers carry instruction data and controls between stages. The design is an educational Verilog prototype, not a complete RV32I processor.

```mermaid
flowchart LR
    IF["IF: PC, PC+4, instruction memory"] --> IFID["IF/ID"]
    IFID --> ID["ID: decode, register file, immediate"]
    ID --> IDEX["ID/EX"]
    IDEX --> EX["EX: forwarding, ALU, branch compare"]
    EX --> EXMEM["EX/MEM"]
    EXMEM --> MEM["MEM: word data memory"]
    MEM --> MEMWB["MEM/WB"]
    MEMWB --> WB["WB: result mux, register write"]
    WB -. "register writeback" .-> ID
    EX -. "PC redirect" .-> IF
    EX -. "EX/MEM forwarding" .-> EX
    WB -. "MEM/WB forwarding" .-> EX
    ID -. "load-use stall / EX bubble" .-> IFID
    ID -. "load-use stall" .-> IF
```

## Top-level connections

The IF stage obtains the current instruction from `instr_mem` using the PC and computes the sequential PC. `pc_mux` selects either PC+4 or the target provided by the core. IF/ID passes the instruction and its PC to decode. ID extracts register and function fields, generates controls and immediate values, and reads the register file. ID/EX carries operands, IDs, immediate, PC, and controls into execute.

EX uses the forwarding controls to choose register-file, MEM/WB, or EX/MEM values. The ALU result and forwarded second operand pass through EX/MEM. MEM accesses the word-oriented data memory. MEM/WB carries the ALU and memory results to a result mux, whose output returns to the register file.

The core computes `branch_target_e = pc_e + imm_ext_e` and `pc_src_e = branch_e & zero_e`. This is equality-style branch behavior. Although JAL decode signals and pipeline controls exist, jump control does not select the PC and the result mux receives zero for PC+4. JAL is not functional end-to-end. JALR is absent. The IF/ID flush input is not connected in the top level, so a taken branch can leave a wrong-path instruction in decode.

## Major blocks

- **Register file:** 32 entries with two combinational read ports and one clocked write port; x0 is hardwired to read as zero and protected from writes.
- **Immediate generator:** I-, S-, B-, and J-immediate layouts are recognized for the listed opcodes.
- **Main decoder:** Produces controls for R-type, I-type arithmetic, word load/store, branch, and JAL opcodes. It does not provide full instruction-specific RV32I control.
- **ALU decoder and ALU:** Implement selected arithmetic, logical, shift-left/logical-shift-right, and signed less-than operations.
- **Hazard and forwarding units:** Detect a load-use dependency and select EX/MEM or MEM/WB forwarding for EX operands.
- **Memories:** Instruction memory initializes from `program.mem`; data memory is word-indexed. Neither the data memory nor register file is initialized in the RTL.

The exact supported and incomplete instruction categories are listed in [instruction support](instruction-support.md).
