# Verification

## Module-level testbenches

The `tb/` directory contains testbenches for individual blocks, including the ALU and decoders, memories, register file, PC path, immediate generator, pipeline registers, forwarding unit, hazard unit, stages, result mux, and integrated core. Most use directed input changes and print signals with `$display` or `$monitor`; many also create VCD files.

These testbenches provide stimulus and waveform observation. They do not collectively constitute a regression suite with automated expected-value comparisons for all supported operations and corner cases.

## Processor-level testbench

`tb/rv32i_core_tb.v` resets the core, runs it for a fixed simulation interval, dumps `sim/rv32i_core.vcd`, and prints selected internal signals. It does not assert final register or memory contents against expected architectural values. The presence of a saved VCD or simulation executable is not proof that functional checks passed.

The checked-in `program.mem` contains selected arithmetic, word store/load, and branch instructions. It is an example workload, not comprehensive ISA or hazard coverage.

## Waveforms and running simulations

The testbenches use `$dumpfile` and `$dumpvars` to generate VCD waveforms that can be inspected in GTKWave. Waveforms are useful for tracing signals and timing, but visual inspection is different from automated expected-value checking.

From the repository root in a Bash-compatible shell, the README's processor-level commands are:

```bash
mkdir -p build
iverilog -g2012 -o build/rv32i_core.vvp rtl/*.v tb/rv32i_core_tb.v
vvp build/rv32i_core.vvp
gtkwave sim/rv32i_core.vcd
```

The instruction memory loads `program.mem` relative to the simulator's working directory. The processor testbench writes to `sim/rv32i_core.vcd`, which can overwrite the supplied waveform; preserve a copy before running if that artifact must remain unchanged. Commands have not been independently run as part of this documentation work. No tests are claimed as passing here.

## Verification still needed

Professional confidence would require automated expected-state checks for supported operations, memory behavior, forwarding priority, load-use stalls, taken and not-taken branch behavior, and pipeline flushes. Tests should also cover unsupported encodings and document expected simulator results. No such comprehensive architectural checking has been established in the current repository.
