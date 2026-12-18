# Pipeline stages

The core advances instructions through five stages separated by clocked pipeline registers. The registers carry values and control signals so each instruction's data and control remain associated as it moves forward.

## Instruction Fetch (IF)

`if_stage` combines the PC register, PC+4 adder, PC mux, and instruction memory. Fetch normally advances by four bytes. `stall_f` holds the PC during a detected load-use dependency. The PC mux can accept a branch target from EX.

## Instruction Decode (ID)

`id_stage` decodes instruction fields, reads two register operands, generates an immediate, and obtains controls from the main and ALU decoders. Register-file writes arrive from WB. The design does not perform branch comparison in ID.

## Execute (EX)

`ex_stage` selects forwarded source operands and performs the selected ALU operation. The core computes a PC-relative branch target using the PC carried in ID/EX and the generated immediate. Branch control is equality-based; the implementation does not distinguish branch funct3 conditions.

## Memory Access (MEM)

The EX/MEM values drive the data memory. Writes occur on the rising clock edge. Reads are combinational. The memory uses word addresses and has no byte/halfword access controls or load extension logic.

## Write Back (WB)

MEM/WB carries the ALU result, memory read result, destination register, result selector, and register-write control. The result mux selects the ALU or memory value. A third selector exists for PC+4, but the core connects that input to constant zero; this prevents a correct JAL link value.

## Pipeline registers

- **IF/ID:** Holds fetched PC and instruction. It can hold on a decode stall and has a flush input that inserts a NOP. The core does not connect this flush input.
- **ID/EX:** Carries PC, operands, immediate, source/destination IDs, and decode controls. Reset or `flush_e` clears its outputs, inserting a bubble.
- **EX/MEM:** Carries ALU result, store data, destination, and memory/writeback controls.
- **MEM/WB:** Carries ALU and memory results, destination, result selector, and register-write control.

## Instruction progression

In normal operation, each clock edge moves an instruction's state to the next pipeline register while fetch supplies a later instruction. A load-use hazard holds the PC and IF/ID contents and clears ID/EX for a cycle. A taken branch clears ID/EX and redirects fetch, but because IF/ID flush is unconnected, the instruction already held in IF/ID is not explicitly discarded. This is a known control hazard limitation.
