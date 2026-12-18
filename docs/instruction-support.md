# Instruction support

This table describes RTL decode/datapath presence and integration, not full RV32I conformance or verified correctness. “Implemented and integrated” indicates a path is present in the core; the available tests do not comprehensively verify every listed instruction.

| Category | Instructions | Notes |
|---|---|---|
| Implemented and integrated | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SLT`, `ADDI`, `LW`, `SW` | Word load/store only. ALU/control paths exist; processor-level expected-state checking has not been established. |
| Partially implemented | `ANDI`, `ORI`, `XORI`, `SLTI`, `SLLI`, `SRLI` | Shared immediate arithmetic opcode and ALU funct3 decode provide operation paths, but legal encoding checks and dedicated functional verification are incomplete. |
| Partially implemented | `BEQ` | Equality compare and B-immediate target logic exist, but the IF/ID flush connection is missing, risking wrong-path execution. |
| Partially implemented | `JAL` | Main decoder and J immediate generation exist; jump control is unused for PC selection and PC+4 writeback is tied to zero. Not functional end-to-end. |
| Not implemented | `JALR` | No corresponding decode, immediate, or register-indirect target path. |
| Not implemented | `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU` | Branch funct3 is not used to choose distinct conditions; branch decision is equality-style. |
| Not implemented | `SLTU` | No unsigned less-than ALU operation. |
| Not implemented | `SRA`, `SRAI` | No arithmetic-right-shift operation. |
| Not implemented | `LUI`, `AUIPC` | No decode/result path. |
| Not implemented | `LB`, `LH`, `LBU`, `LHU`, `SB`, `SH` | Data memory and controls support word accesses only; there are no byte enables or load extension paths. |

The ALU shift controls do not fully validate legal funct7 encodings. The main decoder accepts the branch opcode generally, but does not distinguish its funct3 variants. These limitations prevent a claim of complete RV32I support.
