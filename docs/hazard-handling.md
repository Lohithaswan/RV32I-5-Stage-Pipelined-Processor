# Hazard handling

## EX/MEM forwarding

`forwarding_unit` compares EX source register IDs with the EX/MEM destination. If that instruction will write a nonzero destination, the control selects the EX/MEM ALU result for the matching EX operand. This is the highest-priority forwarding source.

## MEM/WB forwarding

The unit also compares EX source IDs with the MEM/WB destination. A matching write selects `result_w`, the value selected for register writeback. This path is suppressed when EX/MEM has a matching destination, preserving the newer EX/MEM value. Forwarded `rs2` is also used as store data.

The forwarding unit does not receive a MEM-stage load-data value directly; its WB path uses the result mux. The unit-level testbench stimulates examples of forwarding, but does not establish comprehensive processor-level coverage.

## Load-use detection, stalls, and bubbles

The hazard unit detects an EX instruction with the load result selector whose destination matches either source field of the ID instruction, excluding x0. It asserts `stall_f` and `stall_d`, holding fetch and IF/ID. It also asserts `flush_e`, which clears ID/EX and inserts a bubble while the load continues down the pipeline.

The detector checks both encoded source fields without qualifying whether the current instruction uses each field. This may cause unnecessary stalls. A directed processor-level test with architectural checks would be needed to establish correct behavior across dependency cases.

## Branch handling and flush limitation

Branch decision is made in EX from `branch_e & zero_e`, where the ALU subtracts forwarded operands and `zero_e` indicates equality. The target is `pc_e + imm_ext_e`. On a taken branch, the hazard unit flushes ID/EX and the IF stage redirects the PC.

**Known integration gap:** `if_id_reg` has a `flush_d` input, but `rv32i_core` does not connect it. Therefore a taken branch does not explicitly clear the instruction already in IF/ID. A wrong-path instruction can proceed into decode. Branch funct3 is also not distinguished, so this is not general branch-condition support.

JAL control is not connected to next-PC selection, and the WB PC+4 input is tied to zero. JAL is not functional end-to-end; JALR is not implemented.
