`timescale 1ns/1ps

module if_id_reg_tb;

reg clk;
reg rst;

reg [31:0] pc_f;
reg [31:0] instr_f;

wire [31:0] pc_d;
wire [31:0] instr_d;

if_id_reg dut(

    .clk(clk),
    .rst(rst),

    .pc_f(pc_f),
    .instr_f(instr_f),

    .pc_d(pc_d),
    .instr_d(instr_d)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/if_id_reg.vcd");
    $dumpvars(0,if_id_reg_tb);

    clk = 0;

    rst = 1;

    #10;

    rst = 0;

    pc_f    = 32'd0;
    instr_f = 32'h00500093;
    #10;

    pc_f    = 32'd4;
    instr_f = 32'h00A00113;
    #10;

    pc_f    = 32'd8;
    instr_f = 32'h002081B3;
    #10;

    $finish;

end

initial begin

$monitor(
"T=%0t PC_F=%d PC_D=%d INSTR_D=%h",
$time,
pc_f,
pc_d,
instr_d
);

end

endmodule