`timescale 1ns/1ps

module alu_decoder_tb;

reg [1:0] alu_op;
reg [2:0] funct3;
reg [6:0] funct7;

wire [3:0] alu_ctrl;

alu_decoder dut(
    .alu_op(alu_op),
    .funct3(funct3),
    .funct7(funct7),
    .alu_ctrl(alu_ctrl)
);

initial begin

    $dumpfile("sim/alu_decoder.vcd");
    $dumpvars(0, alu_decoder_tb);

    // ADD

    alu_op = 2'b10;
    funct3 = 3'b000;
    funct7 = 7'b0000000;
    #10;

    // SUB

    funct7 = 7'b0100000;
    #10;

    // AND

    funct3 = 3'b111;
    #10;

    // OR

    funct3 = 3'b110;
    #10;

    // XOR

    funct3 = 3'b100;
    #10;

    // SLL

    funct3 = 3'b001;
    #10;

    // SRL

    funct3 = 3'b101;
    #10;

    // SLT

    funct3 = 3'b010;
    #10;

    $finish;

end

initial begin
    $monitor(
    "AO=%b F3=%b F7=%b CTRL=%b",
    alu_op,
    funct3,
    funct7,
    alu_ctrl
    );
end

endmodule