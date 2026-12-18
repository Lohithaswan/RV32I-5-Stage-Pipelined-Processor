`timescale 1ns/1ps

module main_decoder_tb;

reg [6:0] opcode;

wire reg_write;
wire alu_src;
wire mem_write;
wire branch;
wire jump;

wire [1:0] result_src;
wire [1:0] alu_op;

main_decoder dut(
    .opcode(opcode),

    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .branch(branch),
    .jump(jump),

    .result_src(result_src),
    .alu_op(alu_op)
);

initial begin

    $dumpfile("sim/main_decoder.vcd");
    $dumpvars(0, main_decoder_tb);

    opcode = 7'b0110011; #10; // R-Type
    opcode = 7'b0010011; #10; // ADDI
    opcode = 7'b0000011; #10; // LW
    opcode = 7'b0100011; #10; // SW
    opcode = 7'b1100011; #10; // BEQ
    opcode = 7'b1101111; #10; // JAL

    $finish;

end

initial begin
    $monitor(
    "OP=%b RW=%b AS=%b MW=%b BR=%b JP=%b RS=%b AO=%b",
    opcode,
    reg_write,
    alu_src,
    mem_write,
    branch,
    jump,
    result_src,
    alu_op
    );
end

endmodule