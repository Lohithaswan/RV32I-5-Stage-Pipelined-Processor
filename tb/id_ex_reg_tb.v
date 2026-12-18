`timescale 1ns/1ps

module id_ex_reg_tb;

reg clk;
reg rst;

reg reg_write_d;
reg mem_write_d;
reg alu_src_d;
reg branch_d;
reg jump_d;

reg [1:0] result_src_d;
reg [3:0] alu_ctrl_d;

reg [31:0] rd1_d;
reg [31:0] rd2_d;
reg [31:0] imm_ext_d;

reg [4:0] rs1_d;
reg [4:0] rs2_d;
reg [4:0] rd_d;

wire reg_write_e;
wire mem_write_e;
wire alu_src_e;
wire branch_e;
wire jump_e;

wire [1:0] result_src_e;
wire [3:0] alu_ctrl_e;

wire [31:0] rd1_e;
wire [31:0] rd2_e;
wire [31:0] imm_ext_e;

wire [4:0] rs1_e;
wire [4:0] rs2_e;
wire [4:0] rd_e;

id_ex_reg dut(

    .clk(clk),
    .rst(rst),

    .reg_write_d(reg_write_d),
    .mem_write_d(mem_write_d),
    .alu_src_d(alu_src_d),
    .branch_d(branch_d),
    .jump_d(jump_d),

    .result_src_d(result_src_d),
    .alu_ctrl_d(alu_ctrl_d),

    .rd1_d(rd1_d),
    .rd2_d(rd2_d),
    .imm_ext_d(imm_ext_d),

    .rs1_d(rs1_d),
    .rs2_d(rs2_d),
    .rd_d(rd_d),

    .reg_write_e(reg_write_e),
    .mem_write_e(mem_write_e),
    .alu_src_e(alu_src_e),
    .branch_e(branch_e),
    .jump_e(jump_e),

    .result_src_e(result_src_e),
    .alu_ctrl_e(alu_ctrl_e),

    .rd1_e(rd1_e),
    .rd2_e(rd2_e),
    .imm_ext_e(imm_ext_e),

    .rs1_e(rs1_e),
    .rs2_e(rs2_e),
    .rd_e(rd_e)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/id_ex_reg.vcd");
    $dumpvars(0,id_ex_reg_tb);

    clk = 0;
    rst = 1;

    #10;

    rst = 0;

    reg_write_d = 1;
    mem_write_d = 0;
    alu_src_d   = 1;

    branch_d = 0;
    jump_d   = 0;

    result_src_d = 2'b00;
    alu_ctrl_d   = 4'b0000;

    rd1_d = 32'd20;
    rd2_d = 32'd10;
    imm_ext_d = 32'd5;

    rs1_d = 5'd2;
    rs2_d = 5'd3;
    rd_d  = 5'd5;

    #20;

    $finish;

end

initial begin

$monitor(
"T=%0t RD1_E=%d RD2_E=%d IMM_E=%d RD_E=%d CTRL=%b",
$time,
rd1_e,
rd2_e,
imm_ext_e,
rd_e,
alu_ctrl_e
);

end

endmodule