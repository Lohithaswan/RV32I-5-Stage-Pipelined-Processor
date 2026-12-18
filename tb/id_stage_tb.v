`timescale 1ns/1ps

module id_stage_tb;

reg clk;

reg [31:0] instr;

reg wb_regwrite;
reg [4:0] wb_rd;
reg [31:0] wb_data;

wire [31:0] rd1;
wire [31:0] rd2;

wire [31:0] imm_ext;

wire reg_write;
wire alu_src;
wire mem_write;
wire branch;
wire jump;

wire [1:0] result_src;
wire [3:0] alu_ctrl;

id_stage dut(

    .clk(clk),

    .instr(instr),

    .wb_regwrite(wb_regwrite),
    .wb_rd(wb_rd),
    .wb_data(wb_data),

    .rd1(rd1),
    .rd2(rd2),

    .imm_ext(imm_ext),

    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .branch(branch),
    .jump(jump),

    .result_src(result_src),
    .alu_ctrl(alu_ctrl)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/id_stage.vcd");
    $dumpvars(0,id_stage_tb);

    clk = 0;

    // preload x2=20

    wb_regwrite = 1;
    wb_rd = 5'd2;
    wb_data = 32'd20;

    #10;

    // preload x3=10

    wb_rd = 5'd3;
    wb_data = 32'd10;

    #10;

    wb_regwrite = 0;

    // ADD x5,x2,x3

    instr = 32'h003102B3;

    #20;

    $finish;

end

initial begin

$monitor(
"T=%0t RD1=%d RD2=%d IMM=%d ALUCTRL=%b",
$time,
rd1,
rd2,
imm_ext,
alu_ctrl
);

end

endmodule