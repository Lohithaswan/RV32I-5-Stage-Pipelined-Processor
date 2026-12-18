`timescale 1ns/1ps

module alu_tb;

reg [31:0] a;
reg [31:0] b;

reg [3:0] alu_ctrl;

wire [31:0] result;
wire zero;

alu dut(
    .a(a),
    .b(b),
    .alu_ctrl(alu_ctrl),
    .result(result),
    .zero(zero)
);

initial begin

    $dumpfile("sim/alu.vcd");
    $dumpvars(0, alu_tb);

    a = 20;
    b = 10;

    alu_ctrl = 4'b0000; #10; // ADD
    alu_ctrl = 4'b0001; #10; // SUB
    alu_ctrl = 4'b0010; #10; // AND
    alu_ctrl = 4'b0011; #10; // OR
    alu_ctrl = 4'b0100; #10; // XOR
    alu_ctrl = 4'b0101; #10; // SLL
    alu_ctrl = 4'b0110; #10; // SRL
    alu_ctrl = 4'b0111; #10; // SLT

    $finish;

end

initial begin
    $monitor(
    "T=%0t CTRL=%b A=%d B=%d RESULT=%d ZERO=%b",
    $time,
    alu_ctrl,
    a,
    b,
    result,
    zero
    );
end

endmodule