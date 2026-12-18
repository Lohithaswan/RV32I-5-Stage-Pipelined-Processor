`timescale 1ns/1ps

module mem_wb_reg_tb;

reg clk;
reg rst;

reg reg_write_m;

reg [1:0] result_src_m;

reg [31:0] alu_result_m;
reg [31:0] read_data_m;

reg [4:0] rd_m;

wire reg_write_w;

wire [1:0] result_src_w;

wire [31:0] alu_result_w;
wire [31:0] read_data_w;

wire [4:0] rd_w;

mem_wb_reg dut(

    .clk(clk),
    .rst(rst),

    .reg_write_m(reg_write_m),
    .result_src_m(result_src_m),

    .alu_result_m(alu_result_m),
    .read_data_m(read_data_m),

    .rd_m(rd_m),

    .reg_write_w(reg_write_w),
    .result_src_w(result_src_w),

    .alu_result_w(alu_result_w),
    .read_data_w(read_data_w),

    .rd_w(rd_w)

);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/mem_wb_reg.vcd");
    $dumpvars(0, mem_wb_reg_tb);

    clk = 0;
    rst = 1;

    #10;

    rst = 0;

    reg_write_m  = 1;
    result_src_m = 2'b01;

    alu_result_m = 32'd30;
    read_data_m  = 32'd456;

    rd_m = 5'd5;

    #20;

    $finish;

end

initial begin

$monitor(
"T=%0t ALU_W=%d MEM_W=%d RD_W=%d",
$time,
alu_result_w,
read_data_w,
rd_w
);

end

endmodule