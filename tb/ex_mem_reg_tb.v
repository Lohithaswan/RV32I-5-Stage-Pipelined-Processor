`timescale 1ns/1ps

module ex_mem_reg_tb;

reg clk;
reg rst;

reg reg_write_e;
reg mem_write_e;

reg [1:0] result_src_e;

reg [31:0] alu_result_e;
reg [31:0] write_data_e;

reg [4:0] rd_e;

wire reg_write_m;
wire mem_write_m;

wire [1:0] result_src_m;

wire [31:0] alu_result_m;
wire [31:0] write_data_m;

wire [4:0] rd_m;

ex_mem_reg dut(

    .clk(clk),
    .rst(rst),

    .reg_write_e(reg_write_e),
    .mem_write_e(mem_write_e),

    .result_src_e(result_src_e),

    .alu_result_e(alu_result_e),
    .write_data_e(write_data_e),

    .rd_e(rd_e),

    .reg_write_m(reg_write_m),
    .mem_write_m(mem_write_m),

    .result_src_m(result_src_m),

    .alu_result_m(alu_result_m),
    .write_data_m(write_data_m),

    .rd_m(rd_m)

);
always #5 clk = ~clk;
initial begin

    $dumpfile("sim/ex_mem_reg.vcd");
    $dumpvars(0,ex_mem_reg_tb);

    clk = 0;
    rst = 1;

    #10;

    rst = 0;

    reg_write_e = 1;
    mem_write_e = 0;

    result_src_e = 2'b00;

    alu_result_e = 32'd30;
    write_data_e = 32'd10;

    rd_e = 5'd5;

    #20;

    $finish;
end
initial begin
$monitor(
"T=%0t ALU_M=%d WD_M=%d RD_M=%d",
$time,
alu_result_m,
write_data_m,
rd_m
);
end
endmodule
