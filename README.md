# RV32I Five-Stage Pipelined Processor

An educational Verilog prototype of a 32-bit processor organized as a five-stage pipeline. The repository demonstrates a modular datapath, selected RV32I-style arithmetic and word-memory operations, forwarding, and load-use hazard control. It is an incomplete prototype and is **not** a complete RV32I implementation.

## Project overview

The top-level module, `rv32i_core`, connects instruction fetch, decode, execute, memory access, and writeback logic. The included `program.mem` exercises selected arithmetic, `LW`, `SW`, and a branch. Module-level testbenches and saved waveform files are provided for observation. See [the limitations](docs/limitations.md) and [verification notes](docs/verification.md) before interpreting the results.

## Architecture

The five stages are separated by IF/ID, ID/EX, EX/MEM, and MEM/WB pipeline registers. The register file is read in ID and written in WB. The ALU and its decoders perform selected arithmetic and logical operations in EX. Forwarding selects values from EX/MEM or MEM/WB for EX operands. The hazard unit stalls fetch and decode for a detected load-use dependency and flushes ID/EX to insert a bubble.

Branch redirection is based on an EX-stage equality comparison and a PC-relative target. The core instance does not connect the IF/ID register's flush input, leaving a wrong-path instruction risk after a taken branch. Jump controls are incomplete; JAL is not functional end-to-end and JALR is not implemented.

See [architecture](docs/architecture.md), [pipeline stages](docs/pipeline-stages.md), and [hazard handling](docs/hazard-handling.md) for details.

## Instruction support

Support is limited to the operations represented by the RTL, and is not a claim of complete ISA compliance.

| Category | Instructions | Status |
|---|---|---|
| Implemented and integrated | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLL`, `SRL`, `SLT`, `ADDI`, `LW`, `SW` | Datapath/control paths exist; operation coverage is not comprehensively verified. Loads/stores are word-only. |
| Partially implemented | `ANDI`, `ORI`, `XORI`, `SLTI`, `SLLI`, `SRLI`, `BEQ`, `JAL` | Decoder or datapath pieces exist, but legality, integration, control-flow behavior, or verification is incomplete. `JAL` is not functional end-to-end. |
| Not implemented | `JALR`, `SLTU`, `SRA`, `SRAI`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`, `LUI`, `AUIPC`, byte/halfword loads and stores | Required decode and/or datapath behavior is absent or branch conditions are not distinguished. |

Additional details are in [instruction support](docs/instruction-support.md).

## Verification

The repository includes module-level testbenches and a processor-level testbench. They use stimulus, `$display`/`$monitor`, and VCD waveform dumping. The processor-level testbench primarily exposes internal signals; automated architectural expected-state checking has not been established. Existing waveforms are observational evidence, not proof that all instructions or hazards pass. See [verification methodology](docs/verification.md).

## Repository structure

```text
.
├── docs/                 # Project and verification documentation
├── rtl/                  # Verilog modules and five-stage core
├── sim/                  # Existing VCDs and Icarus simulation artifacts
├── tb/                   # Module-level and processor-level testbenches
├── wave/                 # Existing waveform screenshots
├── program.mem           # Instruction memory initialization program
├── LICENSE
└── README.md
```

## Tools and simulation

The existing project references Icarus Verilog (`iverilog`, `vvp`) and GTKWave. From the repository root, a Bash-compatible shell can compile and run the processor testbench:

```bash
mkdir -p build
iverilog -g2012 -o build/rv32i_core.vvp rtl/*.v tb/rv32i_core_tb.v
vvp build/rv32i_core.vvp
gtkwave sim/rv32i_core.vcd
```

`instr_mem` loads `program.mem` relative to the simulator's current working directory, so run `vvp` from the repository root. The testbench writes `sim/rv32i_core.vcd`; this can overwrite the existing waveform. Preserve a copy of the repository or waveform before running if you need to retain the supplied artifact unchanged. These commands describe the intended workflow; they have not been independently run as part of this documentation update. See the testbench comments and [verification notes](docs/verification.md) for their limits.

## Known limitations

The IF/ID flush connection is missing in the core; JAL control and link writeback are incomplete; JALR is absent; branch funct3 conditions are not distinguished; and several RV32I operations are missing. Memory is word-only, register and data memory arrays are not initialized by RTL, and processor-level verification lacks automated architectural checks. No FPGA implementation or board validation is documented. See [known limitations](docs/limitations.md).

## Future improvements

- Complete and review control-flow and branch handling, including IF/ID flushing.
- Implement missing instruction and memory-width behavior if broader RV32I support is intended.
- Add automated directed and regression checks against expected architectural state.
- Document simulator versions and provide a repeatable build/run workflow that protects the supplied waveforms.
- Add synthesis constraints, FPGA resource reports, and board results only if those activities are performed.

## License

This project is released under the MIT License. See the LICENSE file for details.
